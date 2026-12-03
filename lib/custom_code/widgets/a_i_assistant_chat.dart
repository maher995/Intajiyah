// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:cloud_functions/cloud_functions.dart';

/// Intajiyah AI Personal Assistant chat interface with personalized insights
/// and productivity guidance.
class AIAssistantChat extends StatefulWidget {
  const AIAssistantChat({
    super.key,
    this.width,
    this.height,
    this.initialMessage,
  });

  final double? width;
  final double? height;
  final String? initialMessage;

  @override
  State<AIAssistantChat> createState() => _AIAssistantChatState();
}

class _AIAssistantChatState extends State<AIAssistantChat> {
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final UserProductivityContext _context = UserProductivityContext();
  bool _isThinking = false;
  bool _hasText = false;

  final List<Map<String, dynamic>> _quickActions = const [
    {'label': 'Analyze My Habits', 'icon': Icons.trending_up},
    {'label': "Review Today's Tasks", 'icon': Icons.checklist},
    {'label': 'Create a Study Plan', 'icon': Icons.menu_book},
    {'label': 'Improve Productivity', 'icon': Icons.rocket_launch},
    {'label': 'Focus Recommendations', 'icon': Icons.bolt},
  ];

  @override
  void initState() {
    super.initState();
    _textController.addListener(_onTextChanged);
    _init();
  }

  /// Loads the user's data first, then sends the initial message (if any)
  /// so the greeting and the reply use real data and appear in order.
  Future<void> _init() async {
    // Let the first frame build before any setState call. Without this,
    // a signed-out user triggers setState inside initState and the page
    // renders blank.
    await Future<void>.delayed(Duration.zero);
    if (!mounted) return;
    try {
      await _loadUserContext().timeout(const Duration(seconds: 8));
    } catch (_) {
      if (mounted && _messages.isEmpty) _applyDefaultGreeting();
    }
    if (!mounted) return;
    final initial = widget.initialMessage?.trim();
    if (initial != null && initial.isNotEmpty) {
      _sendMessage(initial);
    }
  }

  void _onTextChanged() {
    final has = _textController.text.trim().isNotEmpty;
    if (has != _hasText) {
      setState(() {
        _hasText = has;
      });
    }
  }

  @override
  void dispose() {
    _textController.removeListener(_onTextChanged);
    _textController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadUserContext() async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null || uid.isEmpty) {
        _applyDefaultGreeting();
        return;
      }

      // 1. Energy logs
      try {
        final energyQuery = await FirebaseFirestore.instance
            .collection('energy_logs')
            .where('user_id', isEqualTo: uid)
            .orderBy('log_date', descending: true)
            .limit(1)
            .get();
        if (energyQuery.docs.isNotEmpty) {
          final data = energyQuery.docs.first.data();
          final rawVal = data['energy_level_value'];
          final rawLvl = data['energy_level'];
          if (rawVal is num) {
            // Supports both 0-1 and 0-100 storage formats
            final pct = rawVal <= 1 ? rawVal * 100 : rawVal;
            _context.energyLevel = pct.round().clamp(0, 100).toInt();
            _context.energyPercent = _context.energyLevel / 100.0;
          } else if (rawLvl is num) {
            final lvl = rawLvl <= 5 ? rawLvl * 20 : rawLvl;
            _context.energyLevel = lvl.round().clamp(0, 100).toInt();
            _context.energyPercent = _context.energyLevel / 100.0;
          }
          if (data['time_of_day'] != null) {
            _context.timeOfDay = data['time_of_day'].toString();
          }
        }
      } catch (_) {}

      // 2. Mood logs
      try {
        final moodQuery = await FirebaseFirestore.instance
            .collection('mood_logs')
            .where('user_id', isEqualTo: uid)
            .orderBy('log_date', descending: true)
            .limit(1)
            .get();
        if (moodQuery.docs.isNotEmpty) {
          final data = moodQuery.docs.first.data();
          if (data['mood'] != null) {
            _context.mood = data['mood'].toString();
          }
          if (data['mood_score'] is num) {
            _context.moodScore = (data['mood_score'] as num).toInt();
          }
        }
      } catch (_) {}

      // 3. Tasks
      try {
        final tasksQuery = await FirebaseFirestore.instance
            .collection('tasks')
            .where('user_id', isEqualTo: uid)
            .get();
        int pending = 0;
        int completed = 0;
        int highFocus = 0;
        int mediumEffort = 0;
        final List<String> topTasks = [];

        for (final doc in tasksQuery.docs) {
          final data = doc.data();
          if (data['is_deleted'] == true) continue;
          final status = data['status']?.toString().toLowerCase() ?? 'pending';
          final priority = data['priority']?.toString() ?? '';
          final title = data['title']?.toString() ?? 'Task';

          if (status == 'completed') {
            completed++;
          } else {
            pending++;
            if (priority.contains('highFocus')) {
              highFocus++;
              topTasks.insert(0, title);
            } else if (priority.contains('mediumEffort')) {
              mediumEffort++;
              topTasks.add(title);
            } else {
              topTasks.add(title);
            }
          }
        }
        _context.totalTasks = pending + completed;
        _context.pendingTasks = pending;
        _context.completedTasks = completed;
        _context.highPriorityTasks = highFocus;
        _context.mediumPriorityTasks = mediumEffort;
        _context.topPendingTasks = topTasks;
      } catch (_) {}

      // 4. Habits
      try {
        final habitsQuery = await FirebaseFirestore.instance
            .collection('habits')
            .where('user_id', isEqualTo: uid)
            .get();
        _context.totalHabits = habitsQuery.docs.length;
        final List<String> hNames = [];
        int completedToday = 0;
        final now = DateTime.now();

        for (final doc in habitsQuery.docs) {
          final data = doc.data();
          final name = data['name']?.toString() ?? 'Habit';
          hNames.add(name);
          final compDate = data['completion_date'];
          if (compDate is Timestamp) {
            final dt = compDate.toDate();
            if (dt.year == now.year &&
                dt.month == now.month &&
                dt.day == now.day) {
              completedToday++;
            }
          }
        }
        _context.habitNames = hNames;
        _context.completedHabitsToday = completedToday;
      } catch (_) {}

      // 5. Streaks
      try {
        final streaksQuery = await FirebaseFirestore.instance
            .collection('streaks')
            .where('user_id', isEqualTo: uid)
            .get();
        int maxCurrent = 0;
        int maxLongest = 0;
        for (final doc in streaksQuery.docs) {
          final data = doc.data();
          final c = data['current_count'];
          final l = data['longest_count'];
          if (c is num && c > maxCurrent) maxCurrent = c.toInt();
          if (l is num && l > maxLongest) maxLongest = l.toInt();
        }
        _context.currentStreak = maxCurrent;
        _context.longestStreak = maxLongest;
      } catch (_) {}
    } catch (_) {}

    _applyDefaultGreeting();
  }

  void _applyDefaultGreeting() {
    if (!mounted) return;
    _context.isLoading = false;
    final energyState = _context.energyLevel >= 70
        ? 'Peak Energy ⚡'
        : _context.energyLevel >= 40
            ? 'Moderate Energy 🔋'
            : 'Restorative Energy 🌙';
    final moodEmoji = _getMoodEmoji(_context.mood);
    final taskSummary = _context.highPriorityTasks > 0
        ? '${_context.highPriorityTasks} high-priority tasks remaining'
        : _context.pendingTasks > 0
            ? '${_context.pendingTasks} tasks remaining'
            : 'all tasks completed!';
    final topTask = _context.topPendingTasks.isNotEmpty
        ? _context.topPendingTasks.first
        : 'your top priority task';
    final streakText = _context.currentStreak > 0
        ? '${_context.currentStreak}-day active streak'
        : 'No active streak yet. Complete a habit today to start one!';
    final recommendation = _context.energyLevel >= 60
        ? "You're currently at **peak energy**! This is the optimal window to start a **high-focus session** on **'$topTask'**."
        : 'Your energy is moderate. I suggest tackling 1-2 lighter items or taking a brisk 10-minute walk before deep work.';

    final greeting = '👋 **Welcome to Intajiyah AI Assistant!**\n\n'
        'Here is your real-time personalized productivity briefing:\n\n'
        '⚡ **Energy Level:** ${_context.energyLevel}% ($energyState)\n'
        '$moodEmoji **Current Mood:** ${_formatMood(_context.mood)}\n'
        '🎯 **Task Progress:** $taskSummary\n'
        '🔥 **Habit Streak:** $streakText\n\n'
        '💡 **Smart Recommendation:**\n'
        '$recommendation\n\n'
        'How can I help you excel today? You can choose a quick action below or type any question!';

    setState(() {
      _messages.add(ChatMessage(
        id: 'greeting_${DateTime.now().millisecondsSinceEpoch}',
        text: greeting,
        isUser: false,
        timestamp: DateTime.now(),
        category: 'greeting',
      ));
    });
    _scrollToBottom();
  }

  String _getMoodEmoji(String mood) {
    switch (mood.toLowerCase()) {
      case 'great':
        return '😊';
      case 'good':
        return '😄';
      case 'neutral':
        return '😐';
      case 'low':
        return '😔';
      case 'very_low':
        return '😣';
      default:
        return '😊';
    }
  }

  String _formatMood(String mood) {
    if (mood.isEmpty) return 'Great';
    return '${mood[0].toUpperCase()}${mood.substring(1).replaceAll('_', ' ')}';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage([String? presetText]) async {
    final text = (presetText ?? _textController.text).trim();
    if (text.isEmpty || _isThinking || !mounted) return;

    if (presetText == null) {
      _textController.clear();
    }

    setState(() {
      _messages.add(ChatMessage(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        text: text,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _isThinking = true;
    });
    _scrollToBottom();

    // DIAGNOSTIC VERSION: never silently fall back to canned responses.
    // Show the Cloud Function error so we can identify the real problem.
    String reply;
    try {
      reply = await _askGemini();
    } on FirebaseFunctionsException catch (error) {
      debugPrint('askGemini Firebase error: ${error.code}: ${error.message}');
      reply = '⚠️ Gemini connection failed (${error.code}): '
          '${error.message ?? 'No error details available'}';
    } catch (error) {
      debugPrint('askGemini unexpected error: $error');
      reply = '⚠️ Gemini connection failed: $error';
    }

    if (!mounted) return;
    setState(() {
      _isThinking = false;
      _messages.add(ChatMessage(
        id: 'ai_${DateTime.now().millisecondsSinceEpoch}',
        text: reply,
        isUser: false,
        timestamp: DateTime.now(),
      ));
    });
    _scrollToBottom();
  }

  /// Calls the `askGemini` Cloud Function. The API key never touches the
  /// app: it lives in Google Cloud Secret Manager and is read server-side.
  Future<String> _askGemini() async {
    final c = _context;
    final contextText = 'energy ${c.energyLevel}%, mood ${c.mood}, '
        '${c.pendingTasks} pending tasks (${c.highPriorityTasks} high focus), '
        'top tasks: ${c.topPendingTasks.take(3).join(", ")}, '
        'habit streak ${c.currentStreak} days';

    final contents = _messages
        .where((m) => m.category != 'greeting')
        .map((m) => {
              'role': m.isUser ? 'user' : 'model',
              'parts': [
                {'text': m.text}
              ],
            })
        .toList();

    final result = await FirebaseFunctions.instance
        .httpsCallable(
      'askGemini',
      options: HttpsCallableOptions(timeout: const Duration(seconds: 60)),
    )
        .call({'context': contextText, 'contents': contents});

    final data = result.data;
    if (data is! Map ||
        data['text'] is! String ||
        (data['text'] as String).trim().isEmpty) {
      throw const FormatException(
          'askGemini returned an empty or invalid reply');
    }
    return (data['text'] as String).trim();
  }

  Future<void> _resetConversation() async {
    setState(() {
      _messages.clear();
      _isThinking = false;
    });
    // Reload fresh data; this also adds a new greeting
    await _loadUserContext();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final media = MediaQuery.of(context).size;
    final w = (widget.width == null || widget.width!.isInfinite)
        ? media.width
        : widget.width!;
    final h = (widget.height == null || widget.height!.isInfinite)
        ? media.height
        : widget.height!;

    return SizedBox(
      width: w,
      height: h,
      child: Scaffold(
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: theme.secondaryBackground,
          automaticallyImplyLeading: false,
          elevation: 1,
          titleSpacing: 0,
          title: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back_ios_new_rounded,
                      color: theme.primaryText, size: 20),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF5B21B6), Color(0xFF7C3AED)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(19),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF7C3AED).withOpacity(0.35),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.auto_awesome,
                      color: Colors.white, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Intajiyah AI Assistant',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.primaryText,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF10B981),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Online • Productivity Coach',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: theme.secondaryText,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.refresh_rounded,
                      color: theme.secondaryText, size: 22),
                  tooltip: 'Reset Conversation',
                  onPressed: _resetConversation,
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Chat message list
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  itemCount: _messages.length + (_isThinking ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == _messages.length) {
                      return _buildThinkingBubble(theme);
                    }
                    final msg = _messages[index];
                    return _buildMessageBubble(msg, theme);
                  },
                ),
              ),

              // Quick actions bar
              _buildQuickActionsRow(theme),

              // Input bar
              _buildInputBar(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionsRow(FlutterFlowTheme theme) {
    return Container(
      height: 44,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _quickActions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final action = _quickActions[index];
          return InkWell(
            onTap: () => _sendMessage(action['label'] as String),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: theme.secondaryBackground,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF7C3AED).withOpacity(0.3),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    action['icon'] as IconData,
                    size: 15,
                    color: const Color(0xFF7C3AED),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    action['label'] as String,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage msg, FlutterFlowTheme theme) {
    final isUser = msg.isUser;
    final timeStr = DateFormat.jm().format(msg.timestamp);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8, top: 4),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5B21B6), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF7C3AED).withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child:
                  const Icon(Icons.auto_awesome, color: Colors.white, size: 16),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: isUser
                    ? const LinearGradient(
                        colors: [Color(0xFF5B21B6), Color(0xFF7C3AED)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isUser ? null : theme.secondaryBackground,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                border: isUser
                    ? null
                    : Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 1,
                      ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment:
                    isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _FormattedMessageText(
                    text: msg.text,
                    isUser: isUser,
                    theme: theme,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    timeStr,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: isUser ? Colors.white70 : theme.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(left: 8, top: 4),
              decoration: BoxDecoration(
                color: theme.primaryText.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.person, color: theme.primaryText, size: 18),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildThinkingBubble(FlutterFlowTheme theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            margin: const EdgeInsets.only(right: 8, top: 4),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF5B21B6), Color(0xFF7C3AED)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child:
                const Icon(Icons.auto_awesome, color: Colors.white, size: 16),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(18),
              ),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Color(0xFF7C3AED)),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Analyzing productivity data...',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: theme.secondaryText,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar(FlutterFlowTheme theme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: theme.primaryBackground,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xFFE2E8F0),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  Icon(Icons.chat_bubble_outline_rounded,
                      size: 18, color: theme.secondaryText),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      focusNode: _focusNode,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: theme.primaryText,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Ask about tasks, habits, focus...',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 14,
                          color: theme.secondaryText,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  if (_hasText)
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      color: theme.secondaryText,
                      onPressed: () => _textController.clear(),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: _hasText
                  ? const LinearGradient(
                      colors: [Color(0xFF5B21B6), Color(0xFF7C3AED)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: _hasText ? null : const Color(0xFFE2E8F0),
              shape: BoxShape.circle,
              boxShadow: _hasText
                  ? [
                      BoxShadow(
                        color: const Color(0xFF7C3AED).withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_upward_rounded,
                color: _hasText ? Colors.white : theme.secondaryText,
                size: 22,
              ),
              onPressed: _hasText ? () => _sendMessage() : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _FormattedMessageText extends StatelessWidget {
  const _FormattedMessageText({
    required this.text,
    required this.isUser,
    required this.theme,
  });

  final String text;
  final bool isUser;
  final FlutterFlowTheme theme;

  @override
  Widget build(BuildContext context) {
    if (isUser) {
      return Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 14,
          height: 1.45,
          color: Colors.white,
          fontWeight: FontWeight.normal,
        ),
      );
    }

    final lines = text.split('\n');
    final List<Widget> widgets = [];

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (line.trim().isEmpty) {
        widgets.add(const SizedBox(height: 6));
        continue;
      }

      // Bullet points
      if (line.trim().startsWith('•') || line.trim().startsWith('* ')) {
        final content =
            line.trim().substring(line.trim().startsWith('•') ? 1 : 2).trim();
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6.0, right: 8.0),
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: Color(0xFF7C3AED),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Expanded(
                  child: _buildRichSpan(content, theme),
                ),
              ],
            ),
          ),
        );
      } else {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: _buildRichSpan(line, theme),
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  Widget _buildRichSpan(String line, FlutterFlowTheme theme) {
    final spans = <TextSpan>[];
    final parts = line.split('**');

    for (var i = 0; i < parts.length; i++) {
      final part = parts[i];
      if (part.isEmpty) continue;
      final isBold = i % 2 == 1;

      spans.add(
        TextSpan(
          text: part,
          style: GoogleFonts.inter(
            fontSize: 14,
            height: 1.45,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: theme.primaryText,
          ),
        ),
      );
    }

    return RichText(
      text: TextSpan(children: spans),
    );
  }
}

// Helper classes moved below the widget so FlutterFlow's parser finds
// AIAssistantChat as the first class in the file.

class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final String? category;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.category,
  });
}

class UserProductivityContext {
  int energyLevel = 75;
  double energyPercent = 0.75;
  String timeOfDay = 'morning';
  String mood = 'great';
  int moodScore = 5;
  int totalTasks = 0;
  int pendingTasks = 0;
  int completedTasks = 0;
  int highPriorityTasks = 0;
  int mediumPriorityTasks = 0;
  List<String> topPendingTasks = [];
  int totalHabits = 0;
  int completedHabitsToday = 0;
  List<String> habitNames = [];
  int currentStreak = 0;
  int longestStreak = 0;
  bool isLoading = true;
}
