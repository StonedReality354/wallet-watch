# Changelog

Each version of Wallet Watch and what changed in it, newest first.

## 1.5.1 (build 8) - 2026-12-17

- Fix, importing: closing the Reading statements window while files are still being read (Back, or Escape on a keyboard) now stops the reading straight away. Before, reading carried on in the background after the window was closed, and a password prompt for a protected PDF could appear afterwards.
- Fix, importing: in the password prompt for a protected PDF, Skip this file and Open now take effect immediately instead of waiting for the window to report that it has closed. In testing, the old way could leave an import stuck on "Reading..." after Skip; Back or Escape in the prompt still counts as Skip.
- Fix, phone app: the build no longer rewrites text inside the page's translation table. It used to replace the sentence "Your data stays in this browser." everywhere in the page, which gave "Your data is encrypted and stays on this phone." a second translation row with the browser wording in nine languages. The right wording showed only because the correct row came later; the page already chooses the right sentence for the phone itself.
- Update: the language flags come from flag-icons 7.9.0, the latest release, downloaded from the official package registry and checked against its published checksum. The 10 flags the app uses are identical to 7.8.0, so nothing looks different.
- Update, Android: the app's manifest now names Android 17 (API 37), the version the app targets, so Android's build checks apply the right rules.
- Audit, libraries: every third-party library was checked against its latest release. AndroidX core-ktx 1.20.0, appcompat 1.8.0, activity-ktx 1.13.0, biometric 1.4.0 and webkit 1.18.0, the Android Gradle Plugin 9.5.3, Gradle 9.9.4 and Mozilla pdf.js 6.5.438 are all on their latest stable versions; newer AndroidX versions exist only as alpha or release-candidate builds, which aren't used in a security app.
- Audit, Android 17 and security guidance: the app was checked against Android 17's changes for apps that target it and Google's current WebView security guidance. Local network rules and certificate transparency don't apply because the app has no network access at all; it doesn't lock orientation, which Android 17 ignores on large screens; it creates only a handful of Keystore keys, far below the new limit; and it doesn't share files through other apps, so the coming change to file-sharing permissions doesn't affect it.
- Audit, web view: the page is served only from the app's own files, under a content security policy that blocks every network request, outside script, frame and form, and every other request is refused. File and content access are off, and the encrypted storage and app controls can only be reached by Wallet Watch's own page.
- Audit, Android code: all of the app's Kotlin code was read through: unlocking, the code and pattern lock with its waits after wrong attempts, encrypted storage and secure deletion, file import and export, the Back gesture, and locking when the app is left. It compiles with no warnings and Android lint reports no issues.
- Audit, dashboard code: the parts that handle your data were reviewed by hand. Everything taken from your files (descriptions, names, file names) is escaped before it is shown, dates are handled in local time, saved data is checked as it loads, and CSV exports stop a description from running as a spreadsheet formula.
- Audit, testing: every import format (12 CSV and 12 PDF monthly statements, plus UK, multi-page and password-protected test PDFs), all date presets, all 10 languages, every Settings and dashboard button, the Back gesture and all 5 export formats (PNG, PDF, CSV, Excel, OpenDocument) were run at phone and desktop widths with no script errors and nothing overflowing the screen.

## 1.5.0 (build 7) - 2026-12-17

- Security: fingerprint, face and screen-lock unlocking is now confirmed by the phone's secure hardware. Each prompt releases a one-time key that only a real fingerprint, face or screen lock can unlock, so a faked "success" on a tampered phone can no longer open the app. This covers unlocking, switching to fingerprint unlock, confirming before changing the app lock, and resetting a forgotten code with the screen lock. It fixes the "Insecure local authentication" warning from GitHub code scanning.
- Security: if the phone's secure hardware can't check a fingerprint or screen lock, the app stays locked and says so.
- Importing: up to 12 files can be imported at once, up from 6, on the phone and in the browser. The Import button's tooltip, the import help and the drop banner say 12 in every language.
- Top expenses: shows the top 4 categories instead of 3, as one column on phones, two by two on medium screens and four across on wide screens.
- Week by week: a new Average week row at the top shows the average of the weeks listed, with its bar and text in white, and a dashed line on every week's bar marks the average.
- Week by week: a new column shows each week's spending in dollars above (+, red) or below (−, green) the average week, next to the percentage. Narrow screens show short amounts such as +$1.2K.
- Week by week: only full weeks are listed. The list covers the last 8 weeks of your date range; a partial week among them is left out and not replaced by an older week, so you see 7 weeks when the current week is unfinished.
- Week by week: the average and every difference are now worked out from just the weeks listed, so they match what you see. The Weekly summary's Average week box still covers every full week in your range.

## 1.4.0 (build 6) - 2026-12-17

- Weekly summary: a new Left over per week box shows average weekly income minus the average week's spending, in green when money is left and red when spending is higher.
- Use your own data: the import help is rewritten as short lists for PDF statements and CSV files, mentions the 6-file limit, and no longer tells phone users to drop files on the page.
- Use your own data: a Hide help link next to the heading hides the import help, and the choice is remembered.

## 1.3.0 (build 5) - 2026-12-17

- Monthly spending by category: a switch next to the Income key shows or hides the income line, and the choice is remembered.
- Monthly spending by category and Weekly summary: the income line is a plain red dashed line, without the dark outline.
- Weekly summary: the chart key fits on one line and reads Income and Weekly average.
- The example in the CSV paste box uses a made-up name instead of a real company.

## 1.2.1 (build 4) - 2026-12-17

- Week by week: increases over the average week are shown in red.

## 1.2.0 (build 3) - 2026-12-17

- Refunds are no longer income: they offset spending in the category of what was bought. Refunds saved as income by earlier versions are moved over when the app opens.
- New Refund type when adding a transaction by hand; refunds show as money back in transaction lists.
- Importing the same statements again never adds duplicates, and renamed transactions are still recognised.
- The import review marks rows that are already in your data and leaves them unticked.
- Imports warn that savings interest is left out and needs adding by hand.
- Back gesture: closes dialogs and Settings, and on the dashboard asks whether to exit or lock the app.
- Sections can be hidden from the dashboard in Settings.
- New default section order, which Reset order goes back to.
- The date range sits above the date buttons and is sized to the screen.
- Goals help text is behind an info button next to the Goals heading.
- Interface size choices are shown at their own size.
- The "Add a custom category" link sits below all categories in Where it went.
- After deleting all data the page opens at the top, so the confirmation is visible.
- The app version is shown at the bottom of Settings.

## 1.1.0 (build 2)

- Versions up to this one weren't recorded in this file.
