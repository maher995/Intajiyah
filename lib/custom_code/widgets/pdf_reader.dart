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

import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfReader extends StatefulWidget {
  const PdfReader({
    Key? key,
    this.width,
    this.height,
    required this.pdfUrl,
  }) : super(key: key);

  final double? width;
  final double? height;
  final String pdfUrl;

  @override
  _PdfReaderState createState() => _PdfReaderState();
}

class _PdfReaderState extends State<PdfReader> {
  final PdfViewerController _controller = PdfViewerController();
  final TextEditingController _pageField = TextEditingController(text: '1');
  int _current = 1;
  int _total = 0;
  String? _error;

  @override
  void dispose() {
    _pageField.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    if (_total == 0) return;
    final target = page.clamp(1, _total);
    _controller.jumpToPage(target);
    _pageField.text = '$target';
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Theme.of(context).colorScheme.surface,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: _current > 1 ? () => _goTo(_current - 1) : null,
                ),
                SizedBox(
                  width: 64,
                  child: TextField(
                    controller: _pageField,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    ),
                    onSubmitted: (v) {
                      final n = int.tryParse(v);
                      if (n != null) _goTo(n);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('/ $_total'),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed:
                      _current < _total ? () => _goTo(_current + 1) : null,
                ),
              ],
            ),
          ),
          Expanded(
            child: _error != null
                ? Center(child: Text(_error!))
                : SfPdfViewer.network(
                    widget.pdfUrl,
                    controller: _controller,
                    canShowScrollHead: true,
                    canShowScrollStatus: true,
                    enableDoubleTapZooming: true,
                    pageLayoutMode: PdfPageLayoutMode.continuous,
                    onDocumentLoaded: (details) {
                      setState(() => _total = details.document.pages.count);
                    },
                    onPageChanged: (details) {
                      setState(() => _current = details.newPageNumber);
                      _pageField.text = '${details.newPageNumber}';
                    },
                    onDocumentLoadFailed: (details) {
                      setState(() => _error = 'Could not load PDF');
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the `</>` button on the right!
