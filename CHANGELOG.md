# Changelog

Each version of Wallet Watch and what changed in it, newest first.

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
