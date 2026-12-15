<img width="3422" height="1348" alt="image" src="https://github.com/user-attachments/assets/3ec14327-5cc5-4f14-a41c-02d3eee4ed22" /># Intajiyah

A Flutter/FlutterFlow productivity app with focus sessions, habits, tasks, journaling, and analytics, backed by Firebase.

## Weekly Contributions: 23 Sep – 30 Sep 2026

This section documents what each team member contributed to the FlutterFlow project during this week.

---

### Maher Abbas

**Backend**
- Established the Firebase database and connected it to the project
- Designed the data models/collections for users, tasks, habits, energy, mood and journal, and set up the project repo and environmenta

**Screens built**
- Onboarding: `Intro1`, `Intro2`, `Intro3`
- `LoginScreen` (UI)
- `HomePage`
- `Journal`
- `Library`
- `Focus Session`
- `Habits`
- `Tasks`
- `Settings`
- `Analytics – Monthly Report`
- `Analytics – Statistics`

---

### Hassan

- Implemented the logic for `LoginScreen`
- Added the `Signup` screen together with its full logic

---

### Mishari

- Made the **Display Name** and **Email** fields in Settings dynamic (pulled from the user's account data)
- Created the **Edit Profile** page

---

### Ahmed

**Password Management & Account Recovery**

- Developed the `ForgotMyPassword` screen to support account recovery.
- Implemented the password reset workflow using email-based authentication.
- Integrated dynamically generated password reset links sent to the user's registered email address.
- Enabled users to recover access to their accounts without requiring their existing password.
- Developed the `ChangePassword` screen to provide password management within the application.
- Added dedicated interfaces for password recovery and password management,improving account accessibility and user experience.
---

### Abdulmalik

- Added the bottom **navigation bar** (navbar)
- Set up navigation between the app's pages

---

## Summary Table

| Member     | Area of Work                                                                 |
|------------|------------------------------------------------------------------------------|
| Maher      | Firebase setup, onboarding, main app screens, analytics screens              |
| Hassan     | Login logic, Signup screen and logic                                         |
| Mishari    | Dynamic Settings profile data, Edit Profile page                             |
| Ahmed      | Password Management (FR-3): Forgot Password, Change Password, email-based account recovery and dynamic password reset links |
| Abdulmalik | Navbar, page-to-page navigation                                              |

---

## Weekly Contributions: 1 Oct – 8 Oct 2026

This section documents what each team member contributed to the FlutterFlow project during this week.

---

### Maher Abbas

**Screens worked on**
- `Tasks`
- `HomePage`

**Details**
- **Task Management (Core), FR-5:**
  - Built the task features on the Firestore `tasks` collection (`user_id`, `title`, `priority`, `effort_level`, `category`, `status`, `due_date`, `completed_at`).
  - Tasks are grouped on the Tasks page by priority (High Focus, Medium Effort, Low Effort) using the `TaskItemCard` component.
- **Tasks page:**
  - Added the due date to each task card as a gray row at the bottom, with a calendar icon and the formatted date.
  - Made task cards load collapsed by default by setting the `isExpanded` state variable's initial value to false.
  - Adjusted the card layout to match the HomePage task card style.
  - Limited the number of characters allowed in the task title in `AddTaskSheet`, and set long titles to truncate with an ellipsis so they don't overflow the card.
- **HomePage:**
  - Replaced the static "Today's Tasks" card with a dynamic ListView connected to the `tasks` collection.
  - Filtered it to tasks due today using two custom functions, `startOfToday` and `startOfTomorrow`, and limited it to 3 tasks.
  - Bound each card's title and priority label to the task data, with enum values shown as readable labels ("High Focus", "Medium Effort", "Low Effort").
  - Made the colored dot on the right of each task dynamic, with red for High, yellow for Medium and teal for Low priority.
  - Added a custom function, `sortTasksByPriority`, to order the tasks High → Medium → Low.
- **Firestore:**
  - Fixed the "missing or insufficient permissions" error on the Home query by adding the `user_id` filter.
  - Kept the existing subtasks security rule by not deploying the rules update that would have overwritten it.

---

### Hassan

**Add Task Sheet (AI task categorization), FR-6** *(implemented by Maher Abbas on Hassan's behalf)*
- Added AI-powered auto-fill to the `AddTaskSheet`: after the user types a task title, the **priority**, **effort level** and **category** dropdowns are filled in automatically.
- Created a Firebase Cloud Function, `categorizeTask`, that sends the task title to the Google Gemini API and returns the three values as structured JSON.
- Stored the Gemini API key in Firebase Secret Manager, so the key is never placed inside the app or the repository.
- Restricted the AI output to the same values used by the app's dropdowns (`highFocus`, `mediumEffort`, `lowEffort`; `low`, `medium`, `high`; `work`, `study`, `personal`, `health`), so the selected options always match.
- Connected the function to the title field in FlutterFlow with an action flow that calls `categorizeTask` and then sets each dropdown from the response. The user can still change the values manually.

---

### Mishari

**Task completion tracking, FR-8**
- Worked on the task completion tracking page

---

### Ahmed

**Voice Task Creation (Speech-to-Text), FR-7**

- Implemented voice-based task creation on the `Tasks` screen, allowing users to enter task titles by speaking instead of typing.
- Configured the microphone action flow to start and stop audio recording.
- Integrated the `prepareAudioForTranscription` custom action to prepare recorded audio for AI processing.
- Connected the voice input workflow to the `transcribeAudio` Firebase Cloud Function for Gemini-powered speech recognition.
- Configured Base64 encoding and MIME type handling for audio transmission.
- Connected the transcription response to the `voiceTaskTest` state variable.
- Integrated the transcription result with `AddTaskSheet` to automatically populate the task title.
- Resolved CORS and API connectivity issues during the integration process.
- Tested voice recognition in both Arabic and English.
- Verified the complete workflow from audio recording to task title population.

---

### Abdulmalik

**Settings, FR-24**
- Established the **Delete Account** feature from the Settings page

---

## Summary Table

| Member     | Area of Work                                                                                                   |
|------------|----------------------------------------------------------------------------------------------------------------|
| Maher      | Tasks page (due dates, collapsed cards, title limit), HomePage (dynamic Today's Tasks, priority labels and dot colors, priority sorting) |
| Hassan     | AI task categorization in AddTaskSheet (Gemini via Firebase Cloud Function), implemented by Maher on Hassan's behalf |
| Mishari    | Task completion tracking page                                                                                  |
| Ahmed      | Voice Task Creation (FR-7): audio recording, custom actions, Gemini speech-to-text integration, Firebase Cloud Function, automatic task title population and bilingual testing                                                        |
| Abdulmalik | Delete Account feature in Settings                                                                             |

---

## Weekly Contributions: 9 Oct – 15 Oct 2026

This section documents what each team member contributed to the FlutterFlow project during this week.

---

### Maher Abbas

**Screens worked on**
- `Focus Session`

**Details**
- **Focus Timer (Pomodoro), FR-12:**
  - Built the working Pomodoro focus timer with start/stop focus sessions and configurable work and break durations.
  - Work options of 15, 25 and 45 minutes and break options of 5, 10 and 15 minutes, adjustable by typing a number or using plus/minus, set from a gear icon that opens the `TimerSettingsSheet` dialog.
  - Stored the durations in the persisted App State variables `workMinutes` (default 25) and `breakMinutes` (default 5).
  - Used two timers, `focusTimer` and `breakTimer`, shown or hidden by the `isBreak` page state, so the break starts automatically after a focus session and the focus session after a break (with the `isRunning` page state tracking the timer).

---

### Hassan

**Mood tracking, FR-10**
- Built the mood tracking feature in FlutterFlow (`MoodTracking` page):
  - Mood selector with emoji options for the user's current feeling ("How are you feeling today?")
  - Optional note field and a **Save Mood** button to record an entry
  - **Mood History** list showing each saved entry's mood and note
  - Line chart visualizing mood over time

**Smart Task Scheduling, FR-11** *(shared with Mishari)*
- Built the smart scheduling feature that suggests optimal task times from the user's energy data, reschedules tasks automatically and prioritizes tasks by pattern.

---

### Mishari

**Smart Task Scheduling, FR-11** *(shared with Hassan)*
- Built the smart scheduling feature that suggests optimal task times from the user's energy data, reschedules tasks automatically and prioritizes tasks by pattern.

---

### Ahmed

**Energy Level Tracking, FR-9**

- Implemented the energy tracking feature, allowing users to record their daily energy levels.
- Developed the energy level input interface in FlutterFlow.
- Configured the energy level selection and data submission workflow.
- Connected energy tracking to the Firestore `energy_logs` collection.
- Configured energy records with user identification, energy level, logging date, and time of day.
- Implemented the storage and retrieval of individual user energy records.
- Connected recorded energy values to the energy level presentation within the application.
- Enabled users to monitor changes in their energy levels over time.
- Provided energy tracking data for subsequent productivity analysis and personalized insights.

---

## Summary Table

| Member     | Area of Work                                                                                                   |
|------------|----------------------------------------------------------------------------------------------------------------|
| Maher      | Focus Timer (Pomodoro, FR-12): configurable work/break durations, automatic switching between focus and break  |
| Hassan     | Mood tracking feature (mood selection, notes, history list and chart); Smart Task Scheduling (FR-11, shared with Mishari) |
| Mishari    | Smart Task Scheduling (FR-11, shared with Hassan)                                                              |
| Ahmed      | Energy Tracking (FR-9): energy level input, Firestore integration, data logging, retrieval and energy level visualization                                                                           |

---

## Weekly Contributions: 16 Oct – 22 Oct 2026

This section documents what each team member contributed to the FlutterFlow project during this week.

---

### Maher Abbas

**Screens worked on**
- `Library`

**Details**
- **Educational Resources Library, FR-20:**
  - Built the resource library screen, where users can browse and open educational resources organized by category.
- **Notifications & Reminders, FR-15:**
  - Built the notification service for task, habit and focus session reminders with configurable timing.
- **Data Synchronization, FR-22 (supervision):**
  - Supervised Mishari's data synchronization work and guided the task steps in FlutterFlow.

---

### Hassan

**Streak System, FR-14**
- Developed the habit streak tracking system to monitor users' consistency in completing their habits.
- Implemented consecutive-day streak calculations based on habit completion records.
- Integrated streak tracking with Firebase Firestore to store and retrieve habit progress.
- Worked on connecting habit completion actions with streak counters and progress indicators.
- Refined streak calculations to account for habits with customized weekly schedules.
- Troubleshot issues related to habit completion states, streak updates, and scheduled days.
- Conducted functional testing of habit completion and streak behavior in FlutterFlow Test Mode.
- Verified habit completion records and streak-related data in Firestore during testing.

---

### Mishari

**Data Synchronization, FR-22 (shared with Maher, supervised by Maher Abbas)**
- Limited the sync to the `tasks` and `users` collections.
- Added `updated_at`, `updated_by_device` and `version` fields to both collections, and set `version = 1` on existing documents.
- Filled the three fields on every save (`version` is 1 on create, old version + 1 on update).
- Added a `loadedVersion` check before saving a task, so an outdated save is blocked and shows "This task was changed on another device."

---

### Ahmed

**Habit Tracking System, FR-13**

- Implemented the habit tracking system, allowing users to create, manage, and monitor their daily habits.
- Developed the habit creation workflow with customizable habit names and repetition frequency.
- Implemented weekday selection to allow users to customize their habit schedules.
- Integrated habit tracking with the Firestore `habits` collection.
- Configured habit records using `user_id`, `name`, `frequency`, `created_at`, and `selected_days`.
- Connected habit records to the authenticated user's account.
- Configured dynamic habit presentation using the `HabitCard` component.
- Implemented the habit management menu for accessing habit-related actions.
- Worked on habit scheduling and completion tracking logic.
- Troubleshot weekday selection and recurring habit behavior.
- Provided habit tracking data for productivity analytics and consistency monitoring.
- Tested and refined the habit tracking workflow in FlutterFlow.

---

## Summary Table

| Member     | Area of Work                                                                                      |
|------------|---------------------------------------------------------------------------------------------------|
| Maher      | Educational Resources Library (FR-20), Notifications & Reminders (FR-15), supervision of Data Synchronization (FR-22) |
| Hassan     | Streak System (FR-14): consecutive-day streak calculations, Firestore integration, scheduled habit tracking, completion-state handling, and functional testing                                                                                               |
| Mishari    | Data Synchronization (FR-22): sync fields and version-based conflict check on `tasks` and `users` |
| Ahmed      | Habit Tracking (FR-13): habit creation, customizable frequency, weekday selection, Firestore integration, dynamic habit cards and habit management |

---

## Weekly Contributions: 23 Oct – 29 Oct 2026

This section documents what each team member contributed to the FlutterFlow project during this week.

---

### Maher Abbas

**Screens worked on**
- `Journal`
- `journalArchive` (new)
- `MobileNamedEditprofilePage` (Edit Profile)
- `AnalyticsMonthlyReport` (Monthly Report tab)
- `HomePage`

**Details**
- **Journaling System, FR-17:**
  - **Journal entry card:**
    - Replaced the static prompt chips with a single-selection `ChoiceChips` widget, stacked vertically, with the prompts "What drained your energy today?", "What boosted your productivity?", "What are you grateful for today?", "What did you learn today?" and "Other".
    - The question shown above the entry field changes with the selected chip.
    - Set a hint text on the entry field ("Start writing or use voice input..."), limited the field to 8 lines with the text scrolling beyond that, and added a character limit with a counter.
  - **Voice journaling:**
    - Connected the mic icon to a Firebase Cloud Function, `transcribeAudio`, which sends the recording to the Google Gemini API and returns the transcript in the original language.
    - The Gemini API key is stored in Firebase Secret Manager, so it is never placed inside the app or the repository.
    - The mic action flow records audio, converts it with the custom action `prepareAudioForTranscription`, calls the function and writes the transcript into the entry field.
    - The mic icon switches to a stop icon while recording, using the `isRecording` page state, and an alert dialog is shown if the transcription fails.
  - **Firebase persistence:**
    - The **Save Entry** button stores the journal entry in the Firestore `journal_entries` collection.
  - **Recent Entries:**
    - Replaced the static cards with a dynamic ListView connected to `journal_entries`, filtered to the signed-in user, sorted from newest to oldest and limited to 3 entries.
    - Added a "No entries yet." message that shows only when the user has no entries.
  - **Full archive:**
    - Added a clickable chevron next to the "Recent Entries" title that opens the new `journalArchive` page.
    - `journalArchive` lists all of the user's entries from newest to oldest, and each card expands to fit long entries.
- **Monthly AI Report, FR-19:**
  - Connected the Monthly Report tab to Firestore (`tasks`, `habits`, `journal_entries`) for the selected month: productivity score, tasks completed, best streak and new habits, each compared with the previous month.
  - Added a Gemini API call, `generateInsights`, that produces the AI Insights (strengths and improvement suggestions) and the closing message from the monthly stats and the user's recent journal entries.
  - The closing message card changes its title and colour depending on whether Gemini rates the month as "great" or "needs work".
  - Added custom functions for the month ranges, stats summary and response parsing, plus a loading state and a fallback message if the AI call fails.
- **Home Dashboard Integration (UI):**
  - Integrated the task, energy and habit widgets into a unified home dashboard on the `HomePage`.
- **Edit Profile page (additions to Mishari's page):**
  - Made the camera icon upload a profile picture to Firebase Storage from the gallery, and show the uploaded picture in the avatar instead of the initial.
  - Applied a CORS configuration to the Firebase Storage bucket so uploaded images load in FlutterFlow Test Mode on Chrome.
  - Limited the **Daily focus time** and **Tasks per day** counters so they cannot go below zero.
  - Made the **Save Change** button store the profile picture, daily focus time, tasks per day, peak energy time and Pomodoro length on the user's Firestore document.

---

### Hassan

**AI Personal Assistant, FR-16**
- Built the AI assistant chat module, which gives productivity suggestions, answers user questions and provides personalized, usage-based insights.
- Worked on integrating Google Gemini AI with the application.
- Configured API calls for communication between the application and the Gemini API.
- Worked on API authentication, request headers, request bodies, and response handling.
- Troubleshot API connectivity and chat generation issues during integration.
- Tested API requests and investigated errors affecting AI-generated responses.
- Worked on improving the integration between the AI assistant interface and the application's backend services.

---

### Mishari

---

### Ahmed

**Analytics Dashboard, FR-18**

- Developed the analytics dashboard to provide users with a comprehensive overview of their productivity.
- Implemented data visualization components within the Analytics Statistics page.
- Developed charts to visualize productivity performance and task completion trends.
- Implemented habit consistency charts to display users' commitment to their habits.
- Developed energy and mood trend visualizations to help users understand their daily performance patterns.
- Worked on retrieving and processing user-specific productivity data from Firestore.
- Configured the presentation of productivity statistics and habit completion rates.
- Organized multiple productivity indicators into a unified analytics interface.
- Enabled users to monitor their progress and identify changes in their productivity over time.
- Established the analytics foundation for subsequent AI-powered weekly insights.

---

## Summary Table

| Member     | Area of Work                                                                                                   |
|------------|----------------------------------------------------------------------------------------------------------------|
| Maher      | Journaling System (FR-17): prompt chips, voice journaling with Gemini transcription, saving to Firebase, Recent Entries (max 3) and full archive page; Monthly AI Report (FR-19): live monthly stats from Firestore, Gemini-generated insights and closing message using journal entries; Home Dashboard Integration; Edit Profile additions (profile picture upload, counter limits, saving profile settings) |
| Hassan     | AI Personal Assistant (FR-16): AI chat module, Google Gemini API integration, request configuration, authentication troubleshooting, and API testing                      |
| Mishari    |                                                                                                                |
| Ahmed      | Analytics Dashboard (FR-18): productivity statistics, task completion charts, habit consistency, energy and mood trend visualization         |

---

## Weekly Contributions: 30 Oct – 5 Nov 2026

This section documents what each team member contributed to the FlutterFlow project during this week.

---

### Maher Abbas

**Details**
- **Backend Integration:**
  - Connected the Task, Energy, Habit and AI modules to the shared Firebase backend.
- **Analytics + Habit + Streak Integration:**
  - Connected the analytics dashboard with the habit and streak data sources.

---

### Hassan

**Auth + Profile + Task Integration**
- Wired the authentication, profile and task screens into one seamless flow.

**Notifications + Focus + Distraction Integration** *(shared with Mishari)*
- Linked notification triggers with the focus timer and distraction management.

---

### Mishari

**Notifications + Focus + Distraction Integration** *(shared with Hassan)*
- Linked notification triggers with the focus timer and distraction management.

---

### Ahmed

**Journal + Resources + AI Assistant Integration**

- Integrated the Journal, Educational Resources Library, and AI Personal Assistant into a connected user experience.
- Implemented contextual navigation from the Journal page to the AI Personal Assistant.
- Configured journal entry content to be passed to the assistant for context-aware interactions.
- Integrated AI assistance into the Educational Resources Library.
- Enabled users to send selected book titles to the AI assistant for further discussion and guidance.
- Configured the `initialMessage` parameter to transfer contextual information between application pages.
- Implemented action flows connecting the Journal and Library interfaces to the AI assistant.
- Configured AI interaction buttons within the relevant application interfaces.
- Worked on dynamic data transfer between pages and the AI chat interface.
- Tested contextual navigation and information transfer between the integrated modules.
- Improved the accessibility of AI assistance across multiple application features.

---

## Summary Table

| Member     | Area of Work                                                                                                   |
|------------|----------------------------------------------------------------------------------------------------------------|
| Maher      | Backend Integration (Task, Energy, Habit and AI modules on the shared Firebase backend); Analytics + Habit + Streak Integration |
| Hassan     | Auth + Profile + Task Integration; Notifications + Focus + Distraction Integration (shared with Mishari)       |
| Mishari    | Notifications + Focus + Distraction Integration (shared with Hassan)                                           |
| Ahmed      |Journal, Resources and AI Assistant Integration: contextual navigation, dynamic data transfer, AI interaction buttons and custom action flows|

## Further Development and Integration (November – December 2026)

### Ahmed

**AI-Powered Daily Journal Insights**

- Developed the `generateJournalInsight` custom action.
- Integrated daily energy and mood records from Firebase Firestore.
- Implemented data aggregation and average calculations for daily user records.
- Designed contextual AI prompts based on recorded energy and mood levels.
- Integrated the `askGemini` Cloud Function to generate personalized recommendations.
- Configured insight generation through the Journal interface.
- Developed the AI insight card and connected it to the generated response.

**AI-Powered Weekly Insights**

- Developed the `generateWeeklyInsight` custom action.
- Integrated weekly energy, mood, task, and habit data.
- Implemented seven-day data filtering and aggregation.
- Designed AI prompts to identify productivity patterns and provide personalized recommendations.
- Optimized Firestore queries for weekly data retrieval.
- Configured the required Firestore composite index.
- Integrated automatic insight generation within the Analytics Statistics page.

**AI Integration and Feature Improvements**

- Troubleshot contextual data transfer to the `AIAssistantChat` widget.
- Resolved custom widget naming and import issues.
- Refined the `initialMessage` parameter configuration.
- Resolved Journal navigation and Save Entry action issues.
- Improved AI interaction buttons and insight card designs.
- Refined energy and mood data normalization for AI analysis.
- Tested daily and weekly AI insight generation.
- Evaluated AI response times and identified performance limitations.

### Maher

**Energy-Based Task Planning with Gemini**

- Designed the energy-based task prioritization feature, where Gemini determines the user's live energy percentage and decides which tasks appear on the Home screen and in what order.
- Developed the `planTasksByEnergy` Cloud Function (Firebase Functions v2) that reads the user's energy entries and today's tasks, sends them to Gemini, and validates the structured JSON response.
- Implemented server-side safeguards: tasks due within three hours are always shown, at least one task is always visible, and the app falls back to the default task order when Gemini fails or no energy was logged.
- Stored Gemini's decisions in Firestore using new `tasks` fields (`ai_decision`, `ai_order`, `ai_reason`, `ai_planned_for`, `ai_suggested_time`) and new `users` fields (`ai_energy`, `ai_energy_updated_at`, `ai_summary`).
- Protected the Gemini API key with Secret Manager and required authentication for the function.
- Created the custom functions `energyPlannedTasks`, `homeEnergyValue`, `needsReplan`, and `tzOffsetMinutes`.

**Journal & Energy and Home Screen Integration**

- Limited energy logging to once per day on the Journal & Energy page using the `todayLogged` page state and a guard on the Save Energy Log button.
- Triggered `planTasksByEnergy` after a new energy log is saved.
- Connected the Home energy card (percentage and progress bar) to Gemini's energy value, with a fallback to the latest energy log.
- Replaced the Home task list source with `energyPlannedTasks`, so displayed tasks are filtered and ordered dynamically instead of by a fixed priority sort.
- Displayed Gemini's daily summary in the Home message banner.
- Added a completed-state indicator to Home task rows.
- Refreshed the plan on Home load when it is older than three hours.

**Smart Schedule and Task Time Improvements**

- Replaced the Smart Schedule logic, which only updated the first task, with a call to `planTasksByEnergy` that moves postponed tasks to Gemini's suggested times and defers others to the next day.
- Added time selection to the task due date picker (Date + Time) and displayed the due time next to the date on task cards.
- Fixed tasks without a due date disappearing from the Tasks page by defaulting the due date to the start of today.
- Re-planned the Home task list after a task is added or edited.

**Testing and Troubleshooting**

- Diagnosed why undated tasks were hidden (Firestore queries ordered by `due_date` exclude documents without that field).
- Resolved Cloud Function argument and deployment issues for `planTasksByEnergy`.
- Tested the Home task list and energy display with different energy levels.
