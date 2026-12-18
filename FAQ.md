# Wallet Watch: Frequently asked questions

## The basics

### What is Wallet Watch?
Wallet Watch is a private spending dashboard. You import your bank statements, and it shows where your money goes: spending by category, month by month and week by week, set against your income. You can also track budgets and savings goals.

### Do I need an account or a subscription?
No. There's no sign-up, no account and no subscription. Wallet Watch is free and works entirely on your phone.

### Does it connect to my bank?
No. Wallet Watch never connects to your bank or to anything else. You download statements from your bank yourself and choose which ones to import.

### Which phones does it run on?
Android 11 or newer. It's installed from the APK file on the project's GitHub releases page, and later versions install as updates without losing your data.

### What does the sample data show?
Until you import your own statements, the dashboard shows made-up figures so you can see how everything works. A "Sample data" badge beside each section's heading reminds you. Importing your own statements replaces the sample data.

---

## Importing your statements

### What files can I import?
- **PDF bank statements**, including password-protected ones.
- **CSV files** downloaded from your bank.
- **Excel files** (.xlsx) downloaded from your bank. An old .xls file needs saving as .xlsx or CSV first.
- **OFX, QFX and QBO files**, the download many banks offer for Quicken, QuickBooks or Microsoft Money. Dates, amounts and money in or out are read exactly from these files.
- **QIF files**, the older Quicken format many banks still offer.

You can pick up to 12 files at a time. Each file can be up to 20 MB.

### How do I import?
Tap **Import** at the top of the dashboard and pick your files. On a computer you can also drop files anywhere on the page. For CSV, OFX or QIF data you can also paste the file's contents into the box under **Use your own data** and tap **Load pasted data**.

### Can I check what's being imported before it's saved?
Yes. Every import opens a review screen listing the transactions found, and nothing is saved until you confirm. On that screen you can:
- untick any transaction you don't want;
- fix a category that was guessed wrong;
- choose which account the transactions go into;
- choose **Add to my data** or **Replace my data**.

### What happens with a password-protected PDF?
Wallet Watch asks for the password. Choose **Open** to read the file, or **Skip this file** to leave it out and carry on with the others. The password is used only to open the file. It's never saved.

### Can I stop an import part-way through?
Yes. Close the "Reading statements" window, or use your phone's Back gesture. Reading stops straight away and nothing from that import is saved.

### What if I import the same statement twice?
Wallet Watch recognises transactions that are already in your data, even ones you've renamed. They're marked on the review screen and left unticked, so nothing is added twice.

### Why can't it read some PDFs?
Statements that are scanned pictures of pages have no text for Wallet Watch to read. Download the statement from your bank as a PDF, CSV, Excel, OFX or QIF file instead.

### What does a CSV or Excel file need?
Each transaction needs a date, a description and an amount:
- a merchant or payee column can stand in for the description;
- a debit column can stand in for the amount;
- if the file has a category column, Wallet Watch uses it; otherwise it guesses each category from the description;
- in an Excel file, every sheet with these columns is read, and rows above the column names are skipped.

### How is income worked out?
Money coming in is sorted into **Salary** and **Side Gig**, or into income categories you create yourself. Some money coming in isn't counted as income:
- **Transfers and card payments** are left out of income.
- **Refunds** aren't income either. Each one reduces spending in the category of what was bought.
- **Savings interest** is left out. Each import tells you how many interest payments it skipped, so you can add them yourself if you want them counted.

### Can I add transactions by hand?
Yes. Under **Use your own data**, **Add spending or income** lets you enter spending, income or a refund. You choose its date, description, category and amount, and the account if you have more than one.

---

## Using the dashboard

### How do I choose which dates are shown?
Use the buttons at the top: **30 days**, **3 months**, **6 months**, **12 months**, **This year** or **All**. You can also type your own start and end dates. Every section of the dashboard updates to match.

### How do I hide or show categories?
Tap the category chips near the top of the dashboard. A hidden category is left out of every chart and total until you tap it again.

### What does each section show?

**Top expenses**
Your top four spending categories for the chosen dates, with each one's share of spending and its weekly figure. Your total spending, your monthly and weekly averages, and your biggest category are shown with **Monthly spending by category**.

**Goals**
Your spending budgets and savings goals, each with its progress. See "Goals and budgets" below.

**Monthly spending by category**
A stacked bar chart for each month:
- Hover over or tap a month to see its breakdown.
- Tap a category above the chart to hide or show it.
- The red dashed line is your income. A switch next to "Income" turns the line on or off.

**Income**
Money coming in against everything you spent:
- four boxes: Income, Spent, Left over, and the share of income kept;
- a circle chart of each income type's share of your income (tap or hover over a slice or a row to highlight it);
- **Show graph**: a month-by-month income graph;
- **Show transactions**: your income payments, where you can change each payment's category or create a new income category.

**Where it went**
Each category's share of your spending. Switch between **Circle**, **Bar** and **Treemap** views, and tap a category to see its transactions.

**Weekly summary**
Week-by-week spending, with your average week and your income marked. It also shows average spending for each day of the week and how much is left over per week. Weeks run Monday to Sunday.

**Week by week**
Your most recent full weeks (up to eight), each split by category and compared with your average week:
- weeks above the average show in red, with how much more you spent;
- weeks below the average show in green, with how much less you spent.

**Transactions**
Every transaction in the chosen dates. You can:
- search the descriptions;
- filter by category;
- change any transaction's category;
- rename a transaction (see below).

### Can I rename a transaction?
Yes. Rename one transaction, or tick **Also rename similar transactions** to rename every transaction whose description contains the text you choose. For example, you could rename all the top-ups for a travel card in one step.

---

## Categories

### Which categories are built in?
**Spending:** Food, Transport, Entertainment, Subscriptions, Shopping, Bills, Health, Housing, Savings, Investments, Loans, Credit cards and Other.
**Income:** Salary and Side Gig.

### Can I make my own categories?
Yes. You can make up to 30, each with its own name, icon and colour. When you create one you choose whether it's for **Spending** or **Income**. You can add a category from any of these places:
- **Settings → Your categories → Add category**;
- the **Add a custom category** link under Where it went;
- the **Add an income category** link above your income payments;
- **New income category…** at the end of an income payment's category list. This moves that payment into the new category.

Your own categories appear in every chart, list and export, just like the built-in ones.

### What happens if I delete one of my categories?
- Its spending moves to **Other**.
- Its income payments move to **Side Gig**.

Before anything is deleted, you're told how many transactions will move.

---

## Goals and budgets

### What kinds of goals can I set?
Tap **Set a Goal** to add either kind:
- **Spending budget:** a limit for a category per week, month or year, one budget per category. It's checked against the week, month or year that contains the end of your selected dates.
- **Savings goal:** a named target amount with a start date and an optional end date. You can have up to three. Money put into Savings between those dates counts towards them. If you have more than one savings goal, the oldest is filled first.

A thin line on each goal's progress bar shows where you'd be at an even pace. You can edit or delete a goal at any time.

---

## Accounts

### Can I keep different bank accounts apart?
Yes. You can have up to 12 accounts:
- add one with the **+** button at the top;
- choose an account when you import, so its statements stay with it;
- name each account in Settings.

### Can I see all my accounts together?
Yes. **Combine accounts** shows them as one, and **Separate accounts** splits them again. You can also show or hide each account. If your accounts are in different currencies, combining them asks you for an exchange rate for each one and shows everything in one currency at those rates. What's saved in each account doesn't change, and **Change rates** lets you update the rates. To see an account in another currency, use the button with two coins and arrows next to its name (**Copy in another currency**): choose the currency, enter the rate, and a copy of the account is made with every amount converted. The original stays as it was.

### What happens if I remove an account?
Its transactions are deleted along with it. You're asked to confirm first.

---

## Making it yours (Settings)

### What can I change in Settings?
Open Settings with the gear button in the menu (three dots) at the top of the dashboard.

| Setting | What you can change |
|---|---|
| **Language** | Any of the app's languages, each shown in its own language with a flag, or **Automatic** to follow your phone. Right-to-left languages such as Arabic are laid out right to left. Dates and amounts follow the language. |
| **Colour scheme** | **Night** (a deep plum background with bright colours) or **Day** (a soft light background, easy to read in daylight). |
| **Interface size** | Small, Default, Large or Extra large text, charts and buttons. |
| **Dashboard layout** | Move sections up or down, hide sections you don't use, or **Reset order**. You can also rearrange sections straight from the dashboard with the **Arrange sections** button. |
| **Category markers** | Show categories as colours, icons or both in the chips, keys, tooltips and transaction list. Charts always use colour. |
| **Your categories** | Add, edit or delete your own categories. |
| **Category colours** | Give any category a new colour, from the swatches, the colour wheel or a colour code. The change applies everywhere, in both schemes. If two categories become hard to tell apart, you're warned. **Reset all colours** goes back to the defaults. |
| **Accounts** | Rename or remove accounts. |
| **App logo** | Four logos: Watchful wallet, Money dial, WW pulse and Spending lens. On the phone, the logo you choose is also your home-screen icon. Each comes in colour and in monochrome. The home-screen icon changes once you leave the app. |
| **App lock** | How you unlock the app (see "Security" below). |
| **Your data** | **Delete all my data** (see below). |
| **Reset App** | Put every setting back to its default and remove the categories you added (their entries move to built-in categories). Your transactions, accounts and goals are kept. |

Any world currency can be used. An import sets it when the file shows which currency it's in (an OFX file, a currency column, a currency in a column name or number format, or symbols such as € or ₹ next to the amounts). You can also choose the **currency** under **Use your own data** on the dashboard. If an import has statements in more than one currency, or in a different currency from your data, the review screen offers to convert them: choose the currency to use and enter the rate for each of the others, for example the one your bank used. Rates aren't looked up online. Converting your data to a new currency also converts your budgets and goals, and the last rate you used is offered next time. If you choose **Don't convert**, the amounts in each other currency go into an account of their own, in that currency, so different currencies are never added together. Budgets and goals stay in your main currency.

### Why are the category colours the ones they are?
The default colours were chosen by a computer search so that every category looks as different as possible from every other one, in both schemes. That includes for people with red-green colour blindness. Categories also carry icons and names, so you never have to rely on colour alone.

---

## Exporting

### Can I get my data out of Wallet Watch?
Yes. Tap **Share or export** and choose:
- **What to include:** transactions, charts and goals;
- **The format:** a PDF report, an image (PNG), a CSV file, an Excel workbook or an OpenDocument spreadsheet.

On the phone, Android asks where to save the file. To send it straight to another app instead, such as email or a messaging app, tap **Share to an app**.

### Are exported files protected?
**No.** An exported file is an ordinary file wherever you save it. It isn't encrypted and it isn't covered by the app lock. Treat it like a paper bank statement: keep it somewhere safe, and delete it when you no longer need it. The same goes for a file you share: the app you share it with gets an ordinary copy.

---

## Data storage and privacy

### Where is my data kept?
Only on your phone, inside Wallet Watch's own private storage, which other apps can't read. Wallet Watch has no servers, and nothing is ever uploaded.

### Can Wallet Watch send my data anywhere?
No. The app doesn't have Android's internet permission, so Android itself blocks every connection the app might try to make. As a second safeguard, the page inside the app has a security policy that blocks network requests too. The app uses your phone's own font, and the PDF reader and the language flags are built into it, so nothing is downloaded while you use it.

### Is my data included in phone backups?
No. Cloud backup and phone-to-phone transfer are turned off for Wallet Watch, so your data can't leave the phone in a backup.

**Keep in mind:** because there's no backup, your data isn't copied anywhere else. If you lose or reset your phone, it's gone. Export a copy if you want one, and keep it safe (see "Are exported files protected?").

### What data does Wallet Watch keep?
- **Imported data:** your transactions, accounts, categories, budgets and goals.
- **Display settings:** language, scheme, size, layout, markers and colours.

Both are stored encrypted (see the next section).

Your statement files themselves aren't kept. Wallet Watch reads the transactions out of them, and the original files stay wherever you picked them from.

### Does Wallet Watch collect analytics or show adverts?
No. There's no tracking, no analytics, no adverts and no crash reporting.

---

## Encryption

### Is my data encrypted?
Yes. Everything Wallet Watch saves is encrypted before it's written to storage: your transactions, accounts, categories, budgets, goals and settings.

### How is it encrypted?
- **The cipher:** AES-256-GCM, a widely used standard. AES-256 keeps the data secret. GCM also detects whether the saved file has been tampered with, so altered data is refused instead of being loaded.
- **The key:** a random 256-bit data key, created on your phone when you set up the app lock.
  - It's never stored as it is. It's kept locked by your code or pattern and by your phone's screen lock, and it's only in memory while the app is unlocked.
  - Those locks use keys held in the Android Keystore, which on most phones is backed by secure hardware kept apart from the rest of the system.
  - The code lock works only while your phone is unlocked. With the phone locked, the data can't be decrypted, even by Wallet Watch.
- **Fresh randomness for every save:** each save is encrypted with a new random value, so saving the same data twice never produces the same encrypted file.

### Could someone read my data if they copied the files off my phone?
No. They would get only encrypted data. Without your code, pattern or screen lock, and keys that can't be taken out of your phone's Keystore, it can't be decrypted.

### Is my app code or pattern stored?
Never. Instead, it's what locks the data key:
- the code or pattern is first run through PBKDF2-SHA256 with a random salt, tuned so each try takes about 0.7 seconds on your phone, which makes guessing slow;
- the result is then sealed with HMAC-SHA256, using a second key that lives in the Android Keystore and can't be exported.

The data key is locked with that result. So guessing can only happen on your phone, one slow try at a time, and without the right code or pattern the data key can't be recovered, even by someone with full control of the phone.

### How does fingerprint or face unlock stay secure?
Your phone's secure hardware checks your fingerprint, face or screen lock itself, and only then releases the key that opens your data, so faking a "success" message on a tampered phone isn't enough. The phone also limits repeated wrong attempts. If you use fingerprint unlock and remove your phone's screen lock, Android erases that key and the data can't be opened again.

### What happens to the encryption when I delete my data?
Deleting your data has two steps:
1. Every copy of the encrypted files is overwritten with random bytes, then deleted.
2. The data key is replaced with a new one.

Phone storage can sometimes keep old fragments after a file is overwritten. Once the key is gone, though, any fragment that's left can never be decrypted. If you chose to keep your settings, they're saved again under a brand-new key.

---

## Security

### How do I lock the app?
Wallet Watch always opens locked. The first time you use it, you choose how to unlock it:
- **Fingerprint or face**, with your phone's screen lock as a fallback;
- **A code** just for Wallet Watch, 6 to 8 digits (easy codes like 123456 are refused);
- **A pattern** just for Wallet Watch, connecting at least 6 dots.

You can change this later in **Settings → App lock**. You'll be asked to confirm it's you first.

### When does it lock again?
As soon as you leave the app: switching apps, going to the home screen or turning off the screen. It stays unlocked for a short moment while you pick files to import or choose where to save an export. The same applies while the share list is open. When you use Back on the dashboard, you're asked whether to **Exit** the app or **Lock** it, which keeps it open behind the lock.

### What if someone keeps guessing my code or pattern?
After 5 wrong tries, each further wrong try brings a wait. The first wait is 30 seconds, and each one after that doubles, up to about 32 minutes. Changing the phone's clock doesn't shorten the wait. Each try also takes deliberate extra work, so guessing stays slow even for someone who gets around the waits.

### I forgot my code or pattern. What now?
Tap **Forgot your code?** or **Forgot your pattern?** on the lock screen:
- **If your phone has a screen lock:** confirm with it, then choose a new way to unlock. Your data is kept.
- **If your phone has no screen lock:** the only way back in is to erase your spending data and start again. This can't be undone.

### Can someone take a screenshot of my finances?
No. Screenshots and screen recording are blocked inside Wallet Watch, and the app shows blank in the recent-apps view. Wallet Watch also hides other apps' floating windows while it's open, so they can't be drawn over it to trick you into tapping something.

### Can other apps or websites get into Wallet Watch?
No. Only Wallet Watch's own built-in page can run inside the app. Links to other pages and access to other files are blocked. Files you pick for import are read by the app's own code and nothing else.

### How do I delete everything?
Go to **Settings → Your data → Delete all my data**. This permanently and securely deletes your transactions, accounts, categories and goals, as described in "What happens to the encryption when I delete my data?" You can tick **Also reset my settings** to clear your scheme, size, layout, markers and category colours too. This can't be undone.

Uninstalling Wallet Watch also deletes all its data and keys.

---

## The web version

### Is there a version that runs in a web browser?
Wallet Watch began as a web page, and that version still works in a browser. However, the phone app's protections don't apply there:
- there's no app lock;
- there's no Keystore encryption;
- there's no screenshot blocking.

In a browser your data stays in that browser's own storage on your computer and isn't sent anywhere, but it isn't encrypted. For real financial data, use the Android app.

---

## Getting help

### Where can I see what changed in each version?
The version number is at the bottom of Settings. The changelog on the project's GitHub page lists every change in each version.

### Is Wallet Watch's source code public?
Yes. The full source code is on GitHub under the PolyForm Noncommercial License 1.0.0. You're free to use, change and share it for personal use, research and other non-commercial purposes, but not to sell it or make money from it in any other way. It uses two third-party libraries, both built into the app, which keep their own licences: Mozilla's pdf.js (Apache License 2.0) for reading PDFs, and flag-icons (MIT License) for the language flags.
