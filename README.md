# Wallet Watch

*** This is a vibe coded app using Claude Opus 5.5 ***

Wallet Watch is a private spending dashboard. Import your bank statements and it shows where your money goes: spending by category, month by month and week by week, set against your income, with budgets and savings goals to track.

It's built as a single web page and runs as a secure Android app with no internet access. Your statements are read on the device, and the data never leaves it.

## Use at your own risk

Wallet Watch is a free, personal project. It is provided "as is", without any warranty, and you install and use it entirely at your own risk.

- **There may be bugs.** The app is tested before each release, but it may still have bugs we don't know about. Calculations, imports, currency conversions or charts could be wrong in some cases, and a statement may be read incorrectly or only in part.
- **Check the figures that matter.** Wallet Watch is a tool to help you see where your money goes. It is not financial, tax or legal advice. Before you rely on a total, a budget or a converted amount, check it against your bank's own statements. Exchange rates are the ones you type in; they are never looked up.
- **Keep your own copies.** Your data is stored only on your device, with no cloud backup. Uninstalling the app, clearing its data, resetting your phone or using Delete all my data removes it for good, and nobody, including us, can recover it. Keep your original statements, and use Export to save a copy of anything you want to keep.
- **Security has limits.** Your data is encrypted, the app is locked, and the app has no internet access. Even so, no software can promise to be free of security flaws, and a phone that is rooted, infected or unlocked by someone else may not keep your data safe.
- **Updates.** Later versions are built to keep your data, but we can't guarantee that every update will work on every device.

By installing or using Wallet Watch you accept these risks. If you find a bug, please [open an issue](../../issues) so it can be fixed.

## Features

### Import your statements

- **PDF, CSV, Excel, OFX and QIF statements.** Pick one or many files at once. PDF statements are read on the device with Mozilla pdf.js, and password-protected PDFs are supported.
- **OFX, QFX and QBO files.** The download many banks offer for Quicken, QuickBooks or Microsoft Money is read exactly: dates, amounts, money in or out and the currency come straight from the file. Both the older SGML files and the newer XML ones work, for bank and credit card accounts. The transaction type helps sort income, so interest is left out and a direct deposit counts as pay.
- **Excel and QIF files.** Excel workbooks (.xlsx) are opened on the device and every sheet of transactions is read, even with an account name or period above the column names. Files banks call .xls that are really a web page table or Excel 2003 XML work too. QIF, the older Quicken format, is read with money in and out taken straight from the file, and its categories are used.
- **Check before saving.** Every import opens a review screen listing the transactions found. Untick anything you don't want, fix a category guess, and choose which account the rows go into.
- **No duplicates.** Importing the same statement twice never adds a transaction twice. Rows already in your data are marked on the review screen and left unticked, and renamed transactions are still recognised.
- **Income detected automatically.** Money coming in is sorted into Salary and Side Gig, or into income categories you create. Transfers, card payments and similar money-in items are left out of income.
- **Refunds offset spending.** A refund isn't counted as income. It reduces spending in the category of what was bought.
- **Savings interest.** Interest isn't counted as income. Each import says how many interest payments it left out, so you can add them by hand if you want to.
- **Add by hand.** Enter spending, income or a refund yourself.

### See where your money goes

- **Top expenses.** Your biggest spending categories for the dates you choose, with each one's share of spending and a weekly figure. Totals and averages per month and per week sit beside the monthly chart.
- **Monthly spending by category.** A stacked bar chart, with income drawn as a dashed line. Hover or tap a month for its breakdown.
- **Where it went.** Each category's share of spending, shown as a circle, bars or a treemap. Tap a category to see its transactions.
- **Weekly summary.** Week-by-week spending with your average week marked, and your busiest days of the week.
- **Week by week.** Recent weeks against your average. Weeks above average show in red and weeks below in green.
- **Income.** Money in against everything you spent, what was left over and the share of income spent, in green while you spend less than you earn and red once you reach 100%. A circle chart shows each income type's share of your income, and a month-by-month graph shows income over time.
- **Date ranges.** 30 days, 3, 6 or 12 months, this year, all time, or any dates you choose.
- **Category filters.** Show or hide categories across the whole dashboard.

### Organise your data

- **Categories.** Food, Transport, Entertainment, Subscriptions, Shopping, Bills, Health, Housing, Savings, Investments, Loans, Credit cards and Other for spending, and Salary and Side Gig for income, plus up to 30 categories of your own for either.
- **Rename transactions.** Rename one transaction, or every similar one in a single step, for example all the top-ups for a travel card.
- **Search and filter.** Search the full transaction list, filter it by category and change any transaction's category.
- **Several accounts.** Keep up to 12 accounts apart, or view them together. Each account has its own currency; accounts in different currencies are combined at exchange rates you enter, without changing what's saved in them. Any account can be copied into another currency at a rate you enter, to see it in that currency. On phones with three or more accounts, one account button opens a panel listing them all, with the account actions underneath.
- **Goals.** Set spending budgets for a category by week, month or year, and savings goals with a target and dates.

### Make it yours

- **Dashboard layout.** Reorder the sections, hide the ones you don't use, and reset to the default order at any time.
- **Reset App.** One button puts every setting back to its default and removes the categories you added, keeping your transactions, accounts and goals.
- **Look and feel.** Dark or light theme, four interface sizes, markers shown as colours, icons or both, and four app logos, each in colour or monochrome; the one you choose is also the home-screen icon. Settings opens on a short menu that shows what each setting is set to, with a search box; on a tablet the chosen page opens beside the menu.
- **Category colours.** The default colours were chosen by a computer search so every category looks as different as possible from every other, in both themes and for red-green colour blindness. You can change any of them, and Settings warns you if two become hard to tell apart.
- **Forty languages.** UK English, US English, Spanish, French, German, Italian, Portuguese, Dutch, Swedish, Arabic, Hindi, Chinese (Simplified), Bengali, Russian, Urdu, Indonesian, Japanese, Marathi, Telugu, Turkish, Tamil, Vietnamese, Korean, Persian, Swahili, Filipino, Malay, Thai, Gujarati, Punjabi, Polish, Ukrainian, Romanian, Greek, Hungarian, Czech, Hebrew, Danish, Finnish and Norwegian Bokmål. Arabic, Urdu, Persian and Hebrew read right to left, and each language writes dates, numbers and amounts its own way.
- **Every currency.** All 160-plus currencies in use worldwide, each named in the app's language and shown with its own sign and decimal places. Imports set the currency when the file shows it: an OFX file, a currency column, a currency in a column name or a spreadsheet's number format, or symbols and codes next to the amounts.
- **Currency conversion.** When an import has statements in more than one currency, or in a different currency from your data, the review screen offers to convert them. Choose the currency to use and type the rate for each of the others; rates are never looked up online. Converting your data to a new currency also converts its budgets and goals, and the last rate used for each pair is remembered. Choose not to convert and each currency goes into an account of its own, so different currencies are never added together.
- **Share and export.** Save your dashboard and transactions as a PDF report, an image (PNG), a CSV file, an Excel workbook or an OpenDocument spreadsheet, or share the file straight to another app, such as email or a messaging app.
- **Built-in FAQ.** The ? button in the top-right menu opens 51 questions and answers in 13 sections, covering every part of the app and how your data is stored, encrypted and protected, in all forty languages.

### Private and secure

The Android app is designed so your financial data stays yours:

- **No internet.** The app doesn't ask for internet access, so Android blocks every connection.
- **App lock.** It opens with your fingerprint or face, the phone's screen lock, or a code or pattern just for this app. It locks again when you leave it. For a code, the keypad can shuffle its digits each time it appears, so nobody watching can learn the code from where you tap.
- **Encrypted storage.** Your data is encrypted with AES-256-GCM. The key is locked by your app lock and the phone's screen lock, using keys held in the Android Keystore, and is only in memory while the app is unlocked.
- **No screenshots.** Screenshots and screen recording are blocked, and the app is blanked in the recent-apps view.
- **No backups.** Cloud backup and device-to-device transfer are turned off, so your data can't leave in a backup.
- **Delete everything.** Settings has one button to wipe all your data.

See [android/README.md](android/README.md) for the full security details.

## Install

Download the APK from the latest [release](../../releases) on the phone and open it. It needs Android 11 or newer. Android asks you to allow installs from that source the first time. Each release is a signed, release-ready build, and later releases install as updates without losing your data.

## Build from source

You need the Android SDK and Java. Gradle comes through the Gradle wrapper, which fetches the pinned version (9.9.4) and checks its SHA-256 before using it. The dashboard is [index.html](index.html); the Android app is in [android](android).

```powershell
powershell -ExecutionPolicy Bypass -File android\sync-web.ps1
.\android\gradlew.bat -p android assembleDebug
```

`sync-web.ps1` builds the page (embedding pdf.js and the flag images from [vendor](vendor)), hardens it for offline use and copies it into the app. The APK is written to `android/app/build/outputs/apk/`.

Code checks, none of which runs during a normal build: `.\android\gradlew.bat -p android lintRelease :app:detektRelease` (Android lint and detekt, a Kotlin code analyser; detekt reports only findings not already in `android/app/detekt-baseline-release.xml`), `dependencyUpdates` (newer library and plugin releases) and `dependencyCheckAggregate` (known vulnerabilities in the app's libraries).

## FAQ text

The FAQ's English text is in [FAQ.md](FAQ.md) and its translations are in [faq](faq), one file per language. After changing any of them, run this to put them into the page; it checks that every language has the same questions and sections:

```powershell
powershell -ExecutionPolicy Bypass -File tools\faq-to-html.ps1
```

## Versions

The version is set in [version.properties](version.properties) and shown at the bottom of Settings. Each release gets a new version, made with `tools/bump-version.ps1` and covering every change since the release before, and [CHANGELOG.md](CHANGELOG.md) lists what changed in each one.

## Test data

[sample-data](sample-data) has 12 months of made-up bank statements (October 2025 to September 2026), each as a CSV, a PDF, an OFX, a QIF and an Excel file, for trying the app out. `tools/make-dummy-statements.ps1` makes them. Every name in them is fictional.

## Licence

Wallet Watch is released under the [PolyForm Noncommercial License 1.0.0](LICENSE). You're free to use, copy, change and share the code, including in forks, for personal use, research, study, hobby projects and other non-commercial purposes. Charities, schools and other non-commercial organisations may use it too.

You may not sell Wallet Watch or any version of it, or use it to make money in any other way, for example by charging for it, putting adverts in it or using it in a paid product or service. Anyone who shares the code must pass on the licence and its copyright notice, which credits this project.

The licence comes with no warranty; see [Use at your own risk](#use-at-your-own-risk). It covers every version of Wallet Watch, including those released before 1.8.0, and every release on GitHub has the licence attached.

The third-party code below keeps its own licences.

## Third-party code

- [pdf.js](https://github.com/mozilla/pdf.js) by Mozilla, Apache License 2.0
- [flag-icons](https://github.com/lipis/flag-icons), MIT License

Both are bundled in [vendor](vendor) with their licences, so the app never loads anything from the internet.
