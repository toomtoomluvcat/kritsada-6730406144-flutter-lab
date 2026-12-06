AI REVIEW CHANGE SUMMARY
Date: 2026-12-06

PROJECT STRUCTURE
- Created this Flutter project folder with package name
  kritsada_widgets_exercises.
- Kept the three lab entrypoints together under lib/ and the quote image under
  assets/images/.
- Moved the previous project scaffold to archive/legacy_root_project/ so the
  project files at the lab_2 root are no longer duplicated.

PROBLEM 1 - STUDENT PROFILE
- Placed the StudentProfile screen in lib/main_student_profile.dart.
- Added the Material 3 theme, amber color seed, and matching AppBarTheme.
- Kept the student's name and ID in separate Text widgets with their required
  styles and order.
- Added comments to explain the entrypoint, theme, and layout.

PROBLEM 2 - QUOTE CARD
- Kept the GitHub version as the base for lib/main_quote_card.dart.
- Added const to the outer padding and kept the Material import recommended by
  the installed Flutter SDK analyzer.
- Kept the author Row at its natural height so the Expanded image uses the
  flexible space above it.
- Displayed the author's first name and surname in separate Text widgets.
- Added the required AI Help Note, author/date documentation, and comments for
  the image constraints, asset registration, and author row.

PROBLEM 3 - STYLED CONTAINER
- Added lib/main_quote_container_card.dart with the QuoteContainerCard class.
- Wrapped the author Row in a Container with symmetric margin, padding, and a
  BoxDecoration containing a background color, border, and rounded corners.
- Kept the card at its natural height so the Expanded image uses the flexible
  space above it.
- Kept the author's first name and surname in separate Text widgets inside
  the Container.
- Added the required AI Help Note, author/date documentation, and comments for
  the layout and styling.

SHARED NOTES
- Added the requested humorous cat comment before the displayed author name in
  Problems 2 and 3.
- Updated the VS Code and Neovim launch settings to use the new project path and
  lab entrypoints.

VERIFICATION
- Flutter analyzer reported no issues for the three lab files.
- Web builds succeeded for Problem 1, Problem 2, and Problem 3.
- Problem 1's screenshot still needs to be captured at outputs/lab2/
  6144-name-app.png. Problem 2 and Problem 3 screenshots are currently at
  outputs/lab2/6144-img-name-app.png and outputs/lab2/6144-box-name-app.png;
  recapture them to show the final source after the layout and author-name
  adjustments.
- This file records the changes included in the post-review version.
