// Exporting all screens with organized names

// 1. Authentication & Welcome
export '/features/authentication/Login_And_Signup/authentication_widget.dart' show AuthenticationWidget;
export '/features/authentication/Welcome_Screen/welcome_widget.dart' show WelcomeWidget;

// 2. Dashboards & Progress
export '/features/dashboard/Student_Dashboard/student_home_widget.dart' show StudentHomeWidget;
export '/features/dashboard/Teacher_Dashboard/teacher_home_widget.dart' show TeacherHomeWidget;
export '/features/dashboard/Leaderboard/leaderboard_widget.dart' show LeaderboardWidget;

// 3. Classes & Communities
export '/features/classes/My_Classes/communities_widget.dart' show CommunitiesWidget;
export '/features/classes/Join_Or_Create_Class/add_community_widget.dart' show AddCommunityWidget;
export '/features/classes/Join_Or_Create_Class/join_by_link_widget.dart' show JoinByLinkWidget;

// 4. Learning (Lessons & Assignments)
export '/features/learning/Lessons_List/lessons_widget.dart' show LessonsWidget;
export '/features/learning/Lesson_Details/view_lesson_widget.dart' show ViewLessonWidget;
export '/features/learning/Assignments_List/tasks_widget.dart' show TasksWidget;
export '/features/learning/Assignment_Details/view_task_widget.dart' show ViewTaskWidget;
export '/features/learning/Create_Assignment/publish_task_widget.dart' show PublishTaskWidget;

// 5. Community Features (Chat, Schedule, FAQ)
export '/features/community/Class_Chat/media_widget.dart' show MediaWidget;
export '/features/community/Class_Schedule/calendar_insyte_widget.dart' show CalendarInsyteWidget;
export '/features/community/Create_Event/make_event_widget.dart' show MakeEventWidget;
export '/features/community/Help_FAQ/most_asked_questions_widget.dart' show MostAskedQuestionsWidget;

// 6. User Profile
export '/features/profile/Settings/settingspage_widget.dart' show SettingspageWidget;
export '/features/profile/My_Locker/avatar_selction_widget.dart' show AvatarSelctionWidget;
