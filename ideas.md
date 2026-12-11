# King Crab House dashboard: 200 ideas

F1–F100 change how the app works. D1–D100 change how it looks and reads. Each idea says the screen, the change, and who it helps.

## How it works (F1–F100)

### Order
- **F1.** Order (staff): when a table that already has an open bill is picked, a line under the floor plan lists what is on its bill and the amount so far, so nobody sends the same dish twice.
- **F2.** Order (staff): the order being built (table, dishes, notes, weights) is kept on the phone until it is sent, so a reload, the 60-second refresh or a dropped connection doesn't lose it.
- **F3.** Order (staff): when a busy table is picked, an "Another round" button adds one more of each drink already on its bill to the order.
- **F4.** Order (staff): a "Clear order" button in the checkout bar empties the order in one tap, with Undo.
- **F5.** Order (staff): on a phone, picking a table scrolls the page down to the menu.
- **F6.** Order (staff): for per-kg dishes, the price appears beside the weight box as it is typed ("1.2 kg = ₱1,800").
- **F7.** Order (staff): when an order uses the last portions of a dish, the "Sent" message says so ("That was the last Crab Rice"), so the next table can be told.
- **F8.** Order (both): a busy table can be moved to another table; moving it onto a busy table merges the two bills. Needs a new database function.
- **F9.** Order (both): after Send to kitchen, a "Print ticket" button prints a kitchen slip with the table, time, dishes and notes in large type.
- **F10.** New Kitchen tab (both): today's orders not yet served, oldest first, notes in large type, each with a Served button, so waiters see what is still cooking. Needs a new column and function.

### Billing
- **F11.** Billing (staff): each bill card shows the amount with the 10% service charge under the subtotal ("₱1,210 with service"), so staff quote the right figure.
- **F12.** Billing (both): voiding a dish needs a second tap ("Tap again to void"), the same way removing a staff account does.
- **F13.** Billing (owner): voiding asks for a reason (Wrong dish, Changed mind, Kitchen mistake) and saves it with the void. Needs a new column and function.
- **F14.** Billing (staff): an "Add items" button on each bill card opens Order with that table already picked.
- **F15.** Billing (both): a "Print bill" button on each open bill prints a bill-out slip with the dishes, service charge and total.
- **F16.** Order and Billing (both): while either tab is open, the page refreshes every 20 seconds instead of every 60, so orders from other phones show sooner.
- **F17.** Tabs (both): the Billing tab shows how many tables are open, and the Inventory tab shows how many items need reordering.

### Taking payment
- **F18.** Pay pop-up (staff): the payment method is three buttons (Cash, GCash, Card) instead of a dropdown.
- **F19.** Pay pop-up (both): a "Service charge" on/off choice, on by default, for takeout or when the owner waives it. The database already accepts a 0% rate.
- **F20.** Pay pop-up (staff): the guest count is a row of buttons 1–8, plus a box for bigger groups, instead of a typed number.
- **F21.** Pay pop-up (staff): "Split by dish" lets each person tick the dishes they had, and their amounts fill in, with the service charge and discount shared in proportion.
- **F22.** Pay pop-up (owner): GCash and card payments get an optional reference number box, saved with the payment, so the owner can match them with the GCash app. Needs a new table and function.
- **F23.** Pay pop-up (owner): Senior/PWD bills record each senior's or PWD's name and ID number for the discount records. Needs a new table and function.
- **F24.** Pay pop-up (staff): "Close bill" stays greyed out until the payments add up to the total and the cash received covers each cash amount.
- **F100.** Pay pop-up (staff): when the change due is more than ₱1,000, the change line asks staff to check the cash received, to catch a typed extra zero.

### Bill summary
- **F25.** Bill summary (both): a "Print" button prints the receipt with the payments and change.
- **F26.** Bill summary, printed bill and History (owner): the bill number is shown, so a bill can be found later.
- **F27.** Bill summary and printed bill (both): a line shows the 12% VAT included in the total.

### Dashboard
- **F28.** Dashboard (owner): under the Sales figure, a line compares with the same time on the same weekday last week ("₱9,800 by now last Friday").
- **F29.** Dashboard (owner): the summary sentence says how many tables are open and how much they owe.
- **F30.** Dashboard (owner): a "This month so far" line shows sales and net profit after expenses, month to date.
- **F31.** Dashboard (owner): yesterday's closing result (balanced, short or over) is shown, or a warning if yesterday had sales and was never closed.
- **F32.** Dashboard (owner): Today's takings shows how many dishes were voided today and their value.
- **F33.** Dashboard (owner): a "Share" button on the shopping list sends it as plain text through the phone's share sheet, or copies it on a computer.
- **F34.** Dashboard (owner): tapping an item on the shopping list opens Add stock for it with the suggested amount filled in.
- **F35.** Dashboard (owner): the shopping list shows what each item should cost at the average price paid, and the total.
- **F36.** Dashboard (owner): tapping the Running low number scrolls to the shopping list.
- **F37.** Dashboard (owner): a "Prep for tomorrow" list shows the expected portions of each dish and the expected sales, from the forecast.
- **F38.** Dashboard (owner): when the oldest crabs on hand are 2 or more days old, a line says how many and to use or sell them first.
- **F39.** Dashboard (owner): each dish tile shows how many were sold today.
- **F40.** Dashboard (owner): each dish tile says whether stock covers a usual day for today's weekday ("Enough for today" or "Short ~4").
- **F41.** Dashboard (owner): tapping a day in the Last 7 days table opens History at that day.
- **F42.** Dashboard (owner): "See more" stays open across the 60-second refresh. Today it snaps shut.

### Close the day
- **F43.** Close the day (owner): the pop-up warns when tables are still open and how much they owe, since that money isn't in the drawer yet.
- **F44.** Close the day (owner): the drawer count is kept on this device until it is saved, so closing the pop-up by mistake doesn't lose it.
- **F45.** Close the day (owner): a "Starting float" box, remembered on this device, is taken off the drawer count before it is compared with the cash expected.
- **F46.** Dashboard (owner): after closing, a "Share" button sends the day's closing (sales, cash, GCash, card, short or over) as text.
- **F47.** Reports and Close the day (owner): a "Paid from the cash drawer" tick on an expense, and Close the day takes today's drawer payouts off the cash expected. Needs a new column and function.

### Inventory
- **F48.** Add stock (owner): a "Same as last time" button fills in the amount and total paid from the last purchase.
- **F49.** Add stock (owner): a warning appears when the price per unit is more than 25% above or below the average paid, to catch typos and price jumps.
- **F50.** Add stock (owner): a switch lets the owner type the price per kg, piece or litre instead of the total paid.
- **F51.** Inventory (owner): the Stock title shows the value of everything on hand (stock × average price).
- **F52.** Inventory (owner): ingredients that need reordering are listed first.
- **F53.** Inventory (owner): a "Count stock" pop-up lists every ingredient with one box each and saves all the changed counts together.
- **F54.** Inventory (owner): each stock row shows when it was last bought ("bought 2 days ago").
- **F55.** Inventory (owner): a "Log waste" box takes the amount thrown out, instead of making the owner work out the new count.
- **F56.** Inventory and Portions (owner): prices that are still guesses, never confirmed by a purchase, are marked "estimate".
- **F57.** Add stock (owner): the pop-up lists the dishes that use the ingredient.
- **F58.** Add stock (owner): logging dead crabs shows the peso value lost in the message.
- **F59.** Inventory (owner): Purchase history is grouped by day, with each day's total spent in the heading.
- **F60.** Inventory (owner): Purchase history shows the last 14 days, with a "Show older" button.
- **F61.** Inventory (owner): the Purchase history title shows this month's total spent on stock.
- **F62.** Inventory (owner): an ingredient can be renamed from its Edit pop-up. Needs a new database permission.
- **F63.** Inventory (owner): each ingredient gets its own delivery time in days, set in the Edit pop-up and used by Running low. Needs a new column.

### Portions
- **F64.** Portions (owner): each dish's summary shows food cost as a % of the price beside the markup, in red above 40%.
- **F65.** Portions (owner): each ingredient line shows its cost per portion, so the owner sees what drives a dish's cost.
- **F66.** Portions (owner): the New menu item form has a "Start from" choice that copies another dish's ingredients.
- **F67.** Portions (owner): a dish can be renamed or moved to another category. Needs a new database permission.
- **F68.** Portions (owner): each dish's summary shows how many sold in the last 30 days.
- **F69.** Portions (owner): each fixed-price dish shows the price that would bring its food cost to 33%.

### History
- **F70.** History (owner): each day heading shows that day's sales total.
- **F71.** History (owner): tapping a paid order shows its bill: discounts, service charge, payments and who took the payment.
- **F72.** History (owner): table buttons 1–8 filter the list to one table.
- **F73.** History (owner): a "Show older" button loads the 30 days before.
- **F74.** History (owner): each order shows who placed it. Needs a new column on orders.

### Reports
- **F75.** Reports (owner): a Voids list for the month shows the date, table, dish, amount and who voided it.
- **F76.** Reports (owner): a Cash closings list shows each day's counted and expected cash, and the month's total short or over.
- **F77.** Reports (owner): the month's takings by payment method (cash, GCash, card).
- **F78.** Reports (owner): the month's average bill and average spend per guest.
- **F79.** Reports (owner): Profit & loss shows the change from last month beside each line.
- **F80.** Reports (owner): a "Download" button saves the month's bills, purchases and expenses as CSV files for the accountant.
- **F81.** Reports (owner): a Dishes table for the month shows each dish's portions sold, sales and gross profit.
- **F82.** Reports (owner): a "Repeat last month" button adds last month's rent, wages, electricity and water again, dated this month.
- **F83.** Reports (owner): a bar chart shows sales for each day of the month.
- **F84.** Reports (owner): crabs lost are shown by days held (same day, 1, 2, 3, 4+), from data the report already returns.
- **F85.** Reports (owner): an expense's amount, date or note can be edited instead of deleted and added again. Needs a new database permission.
- **F86.** Reports (owner): Ingredient prices compares each ingredient's last purchase price with 30 days earlier, biggest rises first.
- **F87.** Reports (owner): a Senior/PWD discounts list for the month shows the date, table, guests, seniors and discount.
- **F88.** Reports (owner): the service charge collected this month and the share per staff member.
- **F89.** Reports (owner): the average time a table stays, from first order to payment.
- **F90.** Reports (owner): Days of cover gets a "Show all" button to list every ingredient, not only the first 8.
- **F91.** Reports (owner): Staff activity shows, for each person this month, bills closed, money taken and voids.
- **F97.** Reports (owner): a "Download backup" button saves all the restaurant's records as one file.
- **F98.** Reports (owner): a "Print" button prints the month's report cleanly, without the tabs and buttons.

### Everywhere
- **F92.** Header (both): when the connection drops, a red line says "No connection. Orders won't send." and the page retries every 10 seconds.
- **F93.** Header (owner): tapping "Updated 10:32" refreshes the page data right away.
- **F94.** Tabs (both): switching tabs scrolls to the top of the page.
- **F95.** Search (both): Search also finds "Take payment · table N" for open bills and, for the owner, "Add expense" and "Mark … sold out".
- **F96.** Sign-in (both): a "Show" button next to the password reveals what was typed.
- **F99.** Order note pop-up (staff): the last 5 notes typed on this phone come back as extra quick-note buttons.

## How it looks and reads (D1–D100)

### Everywhere
- **D1.** All screens (both): amber text (Open, Low, Test version) uses a darker amber that is easy to read on the peach; amber fills stay as they are.
- **D2.** Pop-ups (both): the dimmed backdrop and the pop-up shadow use the brown ink instead of black.
- **D3.** All screens (both): whole-peso menu and unit prices drop ".00" (₱650, ₱250/pc); bills, payments and totals keep centavos.
- **D4.** Inventory, Dashboard and dish pop-ups (owner): 1,000 g or more shows as kg and 1,000 mL or more as L ("2.5 kg").
- **D5.** Inventory and Dashboard (owner): one piece reads "1 pc", not "1 pcs".
- **D6.** Messages (both): success messages show the app's check icon and error messages an alert icon in the same line style.
- **D7.** All tabs (both): a quiet "Loading…" line shows until the data arrives, instead of a blank page.
- **D8.** Billing, Reports and Portions (both): the void and remove buttons are square, like every other button.
- **D9.** Header (owner): "Updated 10:32:15 AM" drops the seconds.
- **D10.** All screens on phones (both): section titles take less room, with a 32px icon tile and less space above.
- **D11.** All screens on a computer (owner): text buttons such as Edit and Reset password underline on hover.
- **D12.** All screens (both): selected text is highlighted in a light tint of the brand red.
- **D13.** Tabs on a computer (owner): a tab's label darkens to ink on hover.
- **D14.** Header on phones (both): the title row hides when scrolling down and comes back when scrolling up, while the tabs stay pinned.
- **D15.** Header on phones (both): the Search button shows only its magnifier icon.
- **D16.** Pop-ups (both): a long title stays on one line and ends with "…".
- **D17.** Pop-ups on phones (both): pop-ups with a Save button also get a full-width one at the bottom, within thumb reach.
- **D18.** Pop-ups (both): money boxes align their amounts to the right, like the ledger rows.
- **D19.** Inventory, History and Purchase history on a computer (owner): a row gets a light tint on hover.
- **D20.** Sign-in (both): the title gets the red full stop used in the header.
- **D21.** Search (both): results are grouped under small headings: Tabs, Tables, Dishes, Ingredients.
- **D22.** Bill cards, History and the order read-back (both): quantities such as "2×" are bold.

### Dashboard
- **D23.** Dashboard (owner): a dish tile's top rule turns red when it is low and grey when it is out.
- **D24.** Dashboard (owner): out-of-stock tiles show an "Out of stock" tag, like sold-out tiles.
- **D25.** Dashboard (owner): tiles are sorted fewest portions first within each category.
- **D26.** Dashboard (owner): the Last 7 days table gets a thin ink bar under each day's sales, scaled to the best day.
- **D27.** Dashboard (owner): Today's takings gets one bar split into cash, GCash and card.
- **D28.** Dashboard (owner): once the day is closed, "Close the day again" becomes an outline button.
- **D29.** Dashboard (owner): a closing that is over shows in ink, not green; green is kept for balanced.
- **D30.** Dashboard (owner): tomorrow's "your estimate" and "forecast" sit side by side in one list.
- **D31.** Dashboard on phones (owner): the Last 7 days and Dishes tables drop one column each so they fit without sideways scrolling.
- **D32.** Dashboard (owner): shopping list and forecast rows get the ingredient icons used on Inventory.
- **D33.** Dashboard (owner): when nothing is running low, the stat reads "None" in grey instead of "0 items".
- **D34.** Dish pop-up (owner): the whole limiting ingredient row is red, not only its Makes number.
- **D35.** Dashboard (owner): the "See more" line shows today's total taken, so it can be read without opening it.
- **D36.** Dashboard (owner): on the shopping list, "~0.5 days left" turns red when under one day.

### Order
- **D37.** Order (staff): "N more available" becomes "Only N left" in red when 3 or fewer portions remain.
- **D38.** Order (staff): sold-out and out-of-stock rows are dimmed.
- **D39.** Order (staff): the number between − and + is larger and bold once it is above 0.
- **D40.** Order (staff): rows in the order show their line total under the price ("2 × ₱650 = ₱1,300").
- **D41.** Order (staff): the checkout bar says "Pick a table" in red when no table is picked.
- **D42.** Order on phones (staff): the table numbers on the floor plan are larger.
- **D43.** Order (staff): the floor plan legend reads "Free · Open bill", and the ring is explained in a "?" note.
- **D44.** Order (staff): on the floor plan, an hour or more shows as "1h 35m" instead of "95m".
- **D45.** Order and History (both): section titles stay pinned under the header while scrolling.
- **D46.** Order (staff): dish names are 17px semi-bold.
- **D47.** Order on wide screens (both): above 900px the floor plan and the menu sit side by side.
- **D48.** Read-back and bill cards (both): kitchen notes are in red ink instead of grey italics.
- **D49.** Note pop-up (staff): quick notes already in the note show as pressed.
- **D50.** Order (staff): the Crab, Platters and Drinks titles show how many of each are in the order ("Drinks · 3").
- **D51.** Order (staff): the order total in the checkout bar is larger.
- **D52.** Read-back (staff): the table number is shown large at the top.
- **D53.** Order (staff): the weight box of per-kg dishes is wider and has "kg" after it.
- **D54.** Order (staff): with nothing in the order, the button reads "Add items" instead of a greyed "Finish Order".

### Billing and payment
- **D55.** Billing (both): the open tables total moves to the top of the screen.
- **D56.** Billing (staff): each bill card's header shows the minutes open in a tag, amber and then red after 60, matching the floor plan.
- **D57.** Billing (staff): dishes ordered more than once show their unit price under the name ("₱650 each").
- **D58.** Billing (staff): the bill card total is 28px.
- **D59.** Pay pop-up (staff): the Total is shown in large type.
- **D60.** Pay pop-up (staff): the change due shows in large type as soon as the cash received is typed.
- **D61.** Pay pop-up (staff): "Split between" is hidden behind a "Split the bill" button until it is needed.
- **D62.** Pay pop-up (staff): "Paying ₱X in full" is green with a check icon when the payments add up.
- **D63.** Pay pop-up (staff): the VAT exemption and discount lines are indented under the subtotal, as in Profit & loss.
- **D64.** Pay pop-up (staff): when the bill is split, each person's block starts with a ruled line and "Person 1" in bold.

### History
- **D65.** History (owner): each order's table number sits in a bold square on the left.

### Inventory
- **D66.** Inventory (owner): the stock amount turns red when the item is low.
- **D67.** Inventory (owner): a "?" note on the Stock title explains the ring beside each ingredient.
- **D68.** Inventory (owner): each ring shows the days left as a small number inside it.
- **D69.** Inventory (owner): Purchase history shows the price per unit beside each total paid.
- **D70.** Add stock (owner): the preview shows "Stock 12 → 36 pcs" and "Average ₱250 → ₱262/pc" on two lines.
- **D71.** Edit pop-up (owner): the line "A lower count is logged as waste." moves into a "?" note.
- **D72.** Add stock (owner): a batch's age turns red at 3 days (the holding limit) and stays amber at 2.
- **D73.** Inventory on a computer (owner): column headings (Stock, Average price) sit above the stock list.
- **D74.** Inventory (owner): ingredients no dish uses are shown in grey.
- **D75.** Purchase history (owner): the Edit link becomes the pencil button used on stock rows.
- **D76.** Edit pop-up (owner): the low-stock row reads "Reorder below ~12 pcs".

### Portions
- **D77.** Portions on a computer (owner): the cost, price and markup in each dish's summary line up as columns.
- **D78.** Portions (owner): a saved change shows the word "Saved" in green for a moment instead of a lone tick.
- **D79.** Portions (owner): a dish with no ingredients yet shows a red "No ingredients" tag in its summary.
- **D80.** Portions (owner): the "Add ingredient…" row at the end of each dish gets a + icon.

### Close the day
- **D81.** Close the day (owner): the line "Sales cash only, not your starting float." moves into a "?" note.
- **D82.** Close the day (owner): Expected and Counted are two big numbers side by side, with Balanced, Short or Over under them.
- **D83.** Close the day (owner): the drawer count is split under "Notes" and "Coins" subheads.
- **D84.** Close the day (owner): the Cash counted total stays pinned at the bottom of the pop-up while counting.
- **D85.** Close the day (owner): the count boxes start empty instead of showing 0, so typing doesn't need a delete first.

### Reports
- **D86.** Reports (owner): Net profit is a big number at the top of Profit & loss.
- **D87.** Reports (owner): section titles name the month ("Profit & loss · Oct 2026").
- **D88.** Reports (owner): the Break-even tile gets a thin bar filling up to the % reached.
- **D89.** Reports on phones (owner): the weekday column of the busiest-hours table stays put when scrolling sideways.
- **D90.** Reports (owner): each cost line in Profit & loss shows its share of what was collected.
- **D91.** Reports (owner): weekends are lightly shaded in the days-of-cover calendar.
- **D92.** Reports (owner): KPI tiles with no value show a smaller grey "—".
- **D93.** Reports on phones (owner): the month buttons wrap neatly and the month box is full width.
- **D94.** Reports (owner): the busiest cell in the busiest-hours table gets an ink outline.
- **D95.** Reports (owner): "Other month" reads "Pick a month".

### Sign-in, staff and messages
- **D96.** Sign-in on phones (both): the form sits in the top third of the screen, so the keyboard doesn't cover the Sign in button.
- **D97.** Staff accounts on phones (owner): the Add an account fields stack full width.
- **D98.** Messages (both): error messages stay up 5 seconds instead of 3.
- **D99.** Tabs on phones (both): the current tab's icon is red.
- **D100.** Help notes on phones (both): the "?" marks are 24px instead of 22px, so they are easier to hit.

## Scores

Scored by a separate agent that saw only this file and the code. Each score is 1–10: Function (help with the job), Feasibility (how safely it fits this code), Appearance (5 = no visible change, lower = more clutter, higher = clearer), Value (how much better the app is with it). Average is the mean of the four. Ideas averaging 5 or more are built, except where two ideas overlap: then only the higher scorer is built.

Passed: 162 · To build: 153 · Skipped as overlaps: 9 · Below 5: 38

| ID | Function | Feasibility | Appearance | Value | Average | Status | Scorer's reason |
|---|---|---|---|---|---|---|---|
| F1 | 8 | 9 | 6 | 8 | 7.75 | To build | Stops waiters resending dishes; openBills already builds the lines and staff can read open orders. |
| F2 | 6 | 8 | 5 | 6 | 6.25 | To build | A reload or the phone killing the tab loses the order; the 60-second refresh already keeps it. |
| F3 | 4 | 8 | 4 | 4 | 5.00 | To build | Handy for refills, but the menu has four sodas; adding them by hand is two taps. |
| F4 | 3 | 9 | 4 | 3 | 4.75 | Not built: average under 5 | Orders are short and the minus button already has Undo. Rarely needed. |
| F5 | 5 | 9 | 5 | 5 | 6.00 | To build | Saves a scroll on every phone order; the checkout bar still shows which table is picked. |
| F6 | 4 | 9 | 6 | 4 | 5.75 | Skipped: overlaps D53, which scored higher (6.25) | The checkout bar total already updates as the weight is typed; an inline price is a small comfort. Flag: overlaps D53. |
| F7 | 4 | 8 | 5 | 4 | 5.25 | Skipped: overlaps D37, which scored higher (7.25) | 'N more available' already shows on each row; a warning after sending is rarely acted on. Flag: overlaps D37. |
| F8 | 7 | 6 | 4 | 7 | 6.00 | To build | Guests moving tables is common and now needs voids and re-orders; one update of table_no does it. |
| F9 | 5 | 5 | 4 | 4 | 4.50 | Not built: average under 5 | Print CSS is easy, but phones printing to a kitchen printer is unreliable and no printer is known. Flag: overlaps F10. |
| F10 | 6 | 4 | 4 | 5 | 4.75 | Not built: average under 5 | The kitchen gets nothing from the app today, but this needs a device there, a column, a function and a tab. |
| F11 | 6 | 10 | 6 | 6 | 7.00 | To build | Guests ask the total before paying; one line from billTotals with no seniors. |
| F12 | 3 | 9 | 5 | 3 | 5.00 | To build | Undo already restores a voided dish; a second tap slows the common case. |
| F13 | 5 | 6 | 4 | 5 | 5.00 | To build | Helps spot void patterns, but staff do most voids and the idea asks only the owner. |
| F14 | 6 | 10 | 5 | 6 | 6.75 | To build | Common path from Billing to add dishes; reuses go() and pickTable() that Search already uses. |
| F15 | 5 | 5 | 4 | 4 | 4.50 | Not built: average under 5 | Bill-out slips are normal here, but printing from phones needs a printer the app knows nothing about. Flag: overlaps F25. |
| F16 | 5 | 9 | 5 | 5 | 6.00 | To build | One number in setInterval; staff phones see other orders sooner. A full reload every 20 s is heavier but fine. |
| F17 | 5 | 9 | 6 | 5 | 6.25 | To build | Open-table count on Billing helps staff at a glance; the reorder count matters less. |
| F18 | 5 | 8 | 6 | 6 | 6.25 | To build | Every payment needs a method; chip buttons exist and beat a dropdown on phones. |
| F19 | 5 | 9 | 5 | 6 | 6.25 | To build | Takeout and waived charges happen; close_table already accepts 0. The receipt's fixed 10% line must change too. |
| F20 | 4 | 9 | 6 | 5 | 6.00 | To build | Avoids the phone keyboard on every bill; the chip pattern exists. |
| F21 | 4 | 4 | 4 | 4 | 4.00 | Not built: average under 5 | Even split and typed amounts already work; per-dish ticking is a lot of screen for an occasional need. |
| F22 | 5 | 5 | 4 | 5 | 4.75 | Not built: average under 5 | Helps match GCash to the app, but changes close_table, the core money function, and adds a box to fill. |
| F23 | 5 | 4 | 4 | 5 | 4.50 | Not built: average under 5 | Records help discount claims, but adds a table, a function, ID numbers to protect and typing at the till. |
| F24 | 3 | 9 | 5 | 3 | 5.00 | To build | The pay-check line and the save checks already catch this; a greyed button hides the reason. |
| F25 | 4 | 5 | 4 | 3 | 4.00 | Not built: average under 5 | Same printing problem as F15, after payment instead of before. Pick one. Flag: duplicates F15. |
| F26 | 4 | 8 | 5 | 4 | 5.25 | To build | close_table already returns bill_id and orders store it; helps find a bill in a dispute. |
| F27 | 3 | 10 | 4 | 3 | 5.00 | To build | Easy math, but only right if the restaurant is VAT-registered; not needed day to day. |
| F28 | 5 | 9 | 6 | 6 | 6.50 | To build | Shows the pace against last week; data.orders already holds 30 days. |
| F29 | 5 | 10 | 4 | 5 | 6.00 | To build | Open tables and amount owed are already in memory; the sentence gets longer. |
| F30 | 6 | 7 | 5 | 6 | 6.00 | To build | Month-to-date net profit on the home screen is useful; needs monthly_report on each refresh. |
| F31 | 6 | 8 | 5 | 6 | 6.25 | To build | Catches a forgotten closing the next morning; one more day_closings query. |
| F32 | 5 | 9 | 5 | 5 | 6.00 | To build | The voids table is owner-readable; a daily count is an easy loss signal. |
| F33 | 7 | 9 | 5 | 7 | 7.00 | To build | The owner sends the list to the market or supplier daily; share sheet plus clipboard is a few lines. |
| F34 | 6 | 9 | 5 | 6 | 6.50 | To build | Fast path from the list to Add stock; openBuy exists. The suggested amount still gets corrected. |
| F35 | 5 | 10 | 6 | 6 | 6.75 | To build | Tells the owner how much cash to bring; cost and buy amount are already in memory. |
| F36 | 2 | 10 | 5 | 2 | 4.75 | Not built: average under 5 | The stat already says 'see the list below'; a scroll link saves almost nothing. |
| F37 | 5 | 8 | 4 | 5 | 5.50 | To build | forecastBuy already gives dishes; useful for prep, but adds another list to a busy dashboard. |
| F38 | 7 | 7 | 5 | 7 | 6.50 | To build | Dead crab is the main loss; batchesOnHand and the batch queries exist but aren't on the dashboard. |
| F39 | 4 | 9 | 4 | 4 | 5.25 | To build | Tiles are about stock; sold-today crowds them and the sentence already names the best seller. |
| F40 | 5 | 6 | 4 | 5 | 5.00 | Skipped: overlaps F37, which scored higher (5.50) | The per-dish forecast exists inside forecastBuy, but tiles get busier and it repeats F37. Flag: overlaps F37. |
| F41 | 3 | 7 | 5 | 3 | 4.50 | Not built: average under 5 | History is one long list by day; jumping there is a minor convenience. |
| F42 | 6 | 10 | 6 | 7 | 7.25 | To build | Real bug: renderProfit rebuilds the See more block without 'open'. One attribute fixes it. |
| F43 | 7 | 9 | 6 | 7 | 7.25 | To build | Closing with tables still open gives a wrong drawer result; openBills is already in memory. |
| F44 | 5 | 8 | 5 | 5 | 5.75 | To build | Tapping outside the pop-up wipes an 11-row count; localStorage keeps it. |
| F45 | 7 | 8 | 5 | 7 | 6.75 | To build | Today the float must come out before counting; a remembered float box removes daily mental math. |
| F46 | 5 | 9 | 5 | 5 | 6.00 | To build | Easy share of the closing; useful if someone else checks the books. |
| F47 | 7 | 5 | 5 | 7 | 6.00 | To build | Drawer payouts for ice or gas make closings look short; needs a column, a close_day change and UI. |
| F48 | 6 | 9 | 5 | 6 | 6.50 | To build | Daily repeat buys; the last purchase is already fetched for Recent purchases. |
| F49 | 6 | 9 | 6 | 6 | 6.75 | To build | A typo poisons the average price and every dish cost; the preview already works out the unit price. |
| F50 | 5 | 7 | 4 | 5 | 5.25 | To build | Market prices are quoted per kg; a switch saves math but adds a mode to the form. |
| F51 | 4 | 10 | 5 | 4 | 5.75 | To build | Stock and average price are in memory; nice to know, rarely acted on. |
| F52 | 4 | 10 | 5 | 4 | 5.75 | To build | The shopping list already lists low items; reordering breaks finding things alphabetically. |
| F53 | 7 | 6 | 5 | 7 | 6.25 | To build | Weekly counts take one pop-up per item now; batch saving needs care because lower counts log as waste. |
| F54 | 4 | 8 | 4 | 4 | 5.00 | To build | Purchases are already loaded; mildly useful, adds text to every row. |
| F55 | 5 | 9 | 5 | 5 | 6.00 | To build | Typing the amount thrown out beats working out the new count; same edit_inventory call. |
| F56 | 4 | 9 | 4 | 4 | 5.25 | To build | The estimated flag exists in the database but isn't fetched; one select change, modest benefit. |
| F57 | 3 | 9 | 4 | 3 | 4.75 | Not built: average under 5 | Portions already shows which dishes use what; little help while buying. |
| F58 | 3 | 10 | 5 | 3 | 5.25 | To build | Peso losses already show in Reports; adding it to the message is a small nudge. |
| F59 | 5 | 9 | 6 | 5 | 6.25 | To build | Grouping up to 200 rows by day with totals makes the list readable; render change only. |
| F60 | 4 | 9 | 6 | 4 | 5.75 | To build | A shorter list, but grouping by day helps more; 200 rows is not slow. |
| F61 | 4 | 9 | 5 | 4 | 5.50 | To build | Easy sum, but Reports is where monthly spending belongs. |
| F62 | 3 | 8 | 5 | 3 | 4.75 | Not built: average under 5 | Typos in ingredient names are rare; needs an update grant and a box. |
| F63 | 5 | 6 | 5 | 5 | 5.25 | To build | The code already marks this shortcut; useful if suppliers differ, needs a column and an edit box. |
| F64 | 6 | 10 | 5 | 7 | 7.00 | To build | Food cost % is the standard pricing number; cost and price are right there. |
| F65 | 5 | 9 | 4 | 5 | 5.75 | To build | Shows what drives a dish's cost; simple amount times cost per line. |
| F66 | 3 | 7 | 5 | 3 | 4.50 | Not built: average under 5 | New dishes are rare; copying lines saves a few taps now and then. |
| F67 | 3 | 8 | 5 | 3 | 4.75 | Not built: average under 5 | Rare need; needs update grants on name and category. |
| F68 | 3 | 9 | 4 | 2 | 4.50 | Not built: average under 5 | The Dashboard's Dishes table already shows portions sold in the last 30 days. Flag: duplicates the Dashboard Dishes table; overlaps F81. |
| F69 | 5 | 10 | 4 | 5 | 6.00 | Skipped: overlaps F64, which scored higher (7.00) | A helpful price target, but beside markup and F64 the summary gets crowded. Flag: overlaps F64. |
| F70 | 5 | 10 | 6 | 5 | 6.50 | To build | dailyTotals already computes each day's sales; fits the heading's right side. |
| F71 | 5 | 6 | 5 | 5 | 5.25 | To build | Useful for disputes; needs bills and payments fetched and names from the staff function. |
| F72 | 3 | 9 | 4 | 3 | 4.75 | Not built: average under 5 | Eight tables and 30 days; filtering by table is rarely needed. |
| F73 | 3 | 7 | 5 | 3 | 4.50 | Not built: average under 5 | Reports covers older months; older order lists are seldom needed. |
| F74 | 5 | 8 | 5 | 5 | 5.75 | To build | A created_by default on orders is one line; names come from the existing staff function. |
| F75 | 6 | 8 | 5 | 6 | 6.25 | To build | The voids table already records who and when; a monthly list is a key theft check. |
| F76 | 5 | 9 | 5 | 5 | 6.00 | To build | day_closings is owner-readable; a monthly short-or-over trend is easy and useful. |
| F77 | 5 | 8 | 5 | 5 | 5.75 | To build | Helps match GCash and card statements; the payments table has it. |
| F78 | 4 | 9 | 5 | 4 | 5.50 | To build | bills stores guests and totals; a nice number that rarely changes decisions. |
| F79 | 5 | 8 | 4 | 5 | 5.50 | To build | A second monthly_report call gives the comparison; helps spot costs creeping up. |
| F80 | 6 | 7 | 5 | 6 | 6.00 | To build | The accountant needs the records; CSV built on the page from owner-readable tables is moderate work. |
| F81 | 5 | 6 | 5 | 4 | 5.00 | To build | The Dashboard already shows dishes for 30 days; a calendar-month version needs report SQL changes. Flag: overlaps F68. |
| F82 | 4 | 8 | 5 | 4 | 5.25 | To build | Saves typing fixed bills, but wages and utilities change monthly, so amounts still need checking. |
| F83 | 4 | 7 | 6 | 4 | 5.25 | To build | A pleasant chart; the heatmap and Last 7 days already show the pattern. |
| F84 | 5 | 10 | 6 | 6 | 6.75 | To build | monthly_report already returns dead_by_age unused; it is what HOLD_DAYS should be set from. |
| F85 | 3 | 7 | 5 | 3 | 4.50 | Not built: average under 5 | Delete with Undo, then add again, already works; needs an update grant. |
| F86 | 5 | 7 | 5 | 5 | 5.50 | To build | Spotting supplier price rises protects margins; needs a purchases query and a comparison. |
| F87 | 5 | 9 | 5 | 5 | 6.00 | To build | bills stores seniors and discount; a monthly list supports discount claims. Flag: overlaps F23. |
| F88 | 4 | 7 | 5 | 4 | 5.00 | To build | The service charge total is already in Profit & loss; a per-person share needs the staff list. |
| F89 | 2 | 7 | 5 | 2 | 4.00 | Not built: average under 5 | Table time matters little with eight tables; open bills already show minutes. |
| F90 | 3 | 10 | 4 | 3 | 5.00 | To build | Inventory rings already cover every ingredient; the first 8 are the urgent ones. |
| F91 | 5 | 6 | 5 | 5 | 5.25 | Skipped: overlaps F75, which scored higher (6.25) | Per-person accountability; needs created_by joins and names from the staff function. Flag: overlaps F75. |
| F92 | 5 | 9 | 6 | 5 | 6.25 | To build | load() already shows a no-connection line; red and faster retry are small upgrades. |
| F93 | 4 | 10 | 5 | 4 | 5.75 | To build | Trivial, and handy right after another phone sends an order. |
| F94 | 5 | 10 | 6 | 5 | 6.50 | To build | Sections are hidden, so the old scroll position carries over to the new tab; one scrollTo fixes it. |
| F95 | 3 | 8 | 5 | 3 | 4.75 | Not built: average under 5 | Staff rarely use search on phones; nice for the owner on a computer. |
| F96 | 4 | 10 | 5 | 4 | 5.75 | To build | Common sign-in help on phones; tiny change. |
| F97 | 5 | 7 | 5 | 5 | 5.50 | Skipped: overlaps F80, which scored higher (6.00) | A one-file backup guards against losing the database; overlaps the CSV export. Flag: overlaps F80. |
| F98 | 3 | 8 | 5 | 3 | 4.75 | Not built: average under 5 | Print CSS is easy, but the owner rarely needs paper reports. |
| F99 | 3 | 9 | 5 | 3 | 5.00 | To build | Quick notes already cover the common cases; recent notes add a few chips. |
| F100 | 4 | 9 | 5 | 4 | 5.50 | To build | Quick cash buttons already cut typing errors; a warning helps now and then. |
| D1 | 5 | 10 | 7 | 7 | 7.25 | To build | Amber #C98500 on peach is about 2.8:1, too faint for Open and Low tags; one colour variable. |
| D2 | 1 | 10 | 6 | 3 | 5.00 | To build | A warmer backdrop matches the palette; few will notice. |
| D3 | 3 | 8 | 7 | 6 | 6.00 | To build | '.00' is noise on menu and unit prices; needs a second formatter at several call sites. |
| D4 | 4 | 6 | 7 | 5 | 5.50 | To build | Easier to read, but many display spots change while edit boxes stay in grams, which can confuse. |
| D5 | 2 | 8 | 6 | 3 | 4.75 | Not built: average under 5 | Correct and small; units are stored raw, so every display needs a helper. |
| D6 | 2 | 9 | 6 | 4 | 5.25 | To build | Icons tell errors from success at a glance; needs a new alert icon. |
| D7 | 3 | 9 | 6 | 4 | 5.50 | To build | The header already says Loading; the blank page is brief except on slow Wi-Fi. |
| D8 | 2 | 10 | 7 | 5 | 6.00 | To build | Round void and remove buttons break the square-corner look; two selectors. |
| D9 | 2 | 10 | 6 | 4 | 5.50 | To build | Seconds add noise; one options argument. |
| D10 | 2 | 9 | 6 | 5 | 5.50 | To build | Big titles with 44px gaps take much of a phone screen; CSS only. |
| D11 | 1 | 10 | 6 | 3 | 5.00 | To build | A small desktop cue; CSS only. |
| D12 | 1 | 10 | 6 | 2 | 4.75 | Not built: average under 5 | On-brand but rarely seen. |
| D13 | 1 | 10 | 6 | 2 | 4.75 | Not built: average under 5 | Slight desktop polish; CSS only. |
| D14 | 3 | 7 | 6 | 4 | 5.00 | To build | Frees space on phones, but a moving header can confuse staff mid-service. Flag: conflicts with D45. |
| D15 | 2 | 9 | 6 | 4 | 5.25 | To build | Frees header room on phones; needs an aria-label. |
| D16 | 1 | 10 | 5 | 2 | 4.50 | Not built: average under 5 | Pop-up titles are short dish and ingredient names; rarely matters. |
| D17 | 6 | 8 | 6 | 6 | 6.50 | To build | Close bill sits top-right, hard to reach one-handed; Close the day already has a bottom button. |
| D18 | 2 | 10 | 6 | 3 | 5.25 | To build | Matches the ledger rows; minor. |
| D19 | 1 | 10 | 6 | 3 | 5.00 | To build | Helps follow rows on a computer; CSS only. |
| D20 | 1 | 10 | 6 | 3 | 5.00 | To build | Consistent brand mark; one span. |
| D21 | 2 | 7 | 6 | 3 | 4.50 | Not built: average under 5 | Only 8 results show, each with an icon and hint; headings add little. |
| D22 | 3 | 10 | 6 | 4 | 5.75 | To build | The read-back already bolds quantities; bills and History would scan faster. |
| D23 | 3 | 10 | 6 | 4 | 5.75 | To build | Low counts are already red, and a red rule clashes with the red hover rule. |
| D24 | 3 | 10 | 6 | 4 | 5.75 | To build | Grey '0 portions' is fairly clear; a tag matches the sold-out tiles. |
| D25 | 3 | 10 | 5 | 3 | 5.25 | To build | Tiles that move break muscle memory; low ones are already red. |
| D26 | 3 | 9 | 7 | 4 | 5.75 | To build | A quick picture of the week in the Swiss style; small render change. |
| D27 | 2 | 9 | 6 | 3 | 5.00 | To build | Three rows already show the split; a bar adds little. |
| D28 | 2 | 10 | 7 | 5 | 6.00 | To build | Shows the day is done while keeping redo possible; the quiet button style exists. |
| D29 | 3 | 10 | 6 | 5 | 6.00 | To build | Over is a mistake too, and green reads as good. Two class changes. |
| D30 | 1 | 9 | 5 | 2 | 4.25 | Not built: average under 5 | Showing the forecast beside the box biases the estimate that the forecast-vs-estimate report measures. |
| D31 | 3 | 9 | 6 | 5 | 5.75 | To build | Sideways-scrolling tables are awkward on phones; drop Cost and Sales on narrow screens. |
| D32 | 2 | 10 | 6 | 3 | 5.25 | To build | The icons exist; they help scanning a little. |
| D33 | 2 | 10 | 6 | 3 | 5.25 | To build | '0 items' with 'nothing to buy' is already clear. |
| D34 | 2 | 10 | 5 | 3 | 5.00 | To build | Badge, bar and number already mark the limiting line; more red adds alarm. |
| D35 | 4 | 10 | 6 | 5 | 6.25 | To build | Seeing the total taken without opening See more is handy; text in the summary. |
| D36 | 3 | 10 | 6 | 4 | 5.75 | To build | Highlights the most urgent buy, but the whole list is already a buy list. |
| D37 | 6 | 10 | 7 | 6 | 7.25 | To build | Staff can warn guests before the last portions go; one condition in renderOrder. Flag: overlaps F7. |
| D38 | 4 | 10 | 7 | 5 | 6.50 | To build | Faster scanning of what can be ordered; CSS on a row class. |
| D39 | 2 | 10 | 6 | 3 | 5.25 | To build | The count is already bold above 0; only the size would change. |
| D40 | 2 | 9 | 4 | 3 | 4.50 | Not built: average under 5 | The read-back already shows line totals; an extra line clutters every menu row. |
| D41 | 4 | 10 | 6 | 4 | 6.00 | To build | Finish already warns and scrolls to the floor plan; an earlier prompt helps a bit. |
| D42 | 5 | 9 | 7 | 6 | 6.75 | To build | The 15px numbers shrink to about 10px on a phone-width floor plan; easy CSS. |
| D43 | 4 | 10 | 7 | 6 | 6.75 | To build | The legend is a long sentence; the house rule puts help in '?' notes. |
| D44 | 2 | 9 | 5 | 4 | 5.00 | To build | Clearer for long stays, but wider text inside a small table circle. |
| D45 | 3 | 6 | 6 | 4 | 4.75 | Not built: average under 5 | Header height varies, so pinned offsets are fiddly. Flag: conflicts with D14. |
| D46 | 3 | 10 | 6 | 4 | 5.75 | To build | Names easier to read during service; CSS only. |
| D47 | 3 | 6 | 6 | 4 | 4.75 | Not built: average under 5 | Ordering is mostly on phones; layout work for little use. |
| D48 | 5 | 10 | 6 | 5 | 6.50 | To build | Allergy and 'no onions' notes should stand out; red is the attention colour. |
| D49 | 2 | 9 | 6 | 3 | 5.00 | To build | Avoids doubled notes; the pressed chip style exists. |
| D50 | 2 | 9 | 5 | 3 | 4.75 | Not built: average under 5 | The checkout bar already counts items; titles get noisier. |
| D51 | 3 | 10 | 6 | 4 | 5.75 | To build | The total is the key number in the bar; CSS only. |
| D52 | 1 | 10 | 5 | 2 | 4.50 | Not built: average under 5 | The title already says 'Table N' and the sentence bolds the table. |
| D53 | 4 | 10 | 6 | 5 | 6.25 | To build | The 'kg' placeholder vanishes once typed; a visible unit prevents grams-versus-kg mistakes. Flag: overlaps F6. |
| D54 | 1 | 10 | 4 | 2 | 4.25 | Not built: average under 5 | A button that does nothing yet is confusing, and the label clashes with F14's Add items. Flag: conflicts with F14. |
| D55 | 3 | 10 | 6 | 4 | 5.75 | To build | The open-tables total matters more than where it sits; a small move. |
| D56 | 4 | 9 | 6 | 5 | 6.00 | To build | Matches the floor plan's minutes; helps spot slow tables. |
| D57 | 3 | 9 | 5 | 4 | 5.25 | To build | Helps explain totals to guests; adds a line per item. |
| D58 | 2 | 10 | 6 | 3 | 5.25 | To build | 22px is already prominent. |
| D59 | 4 | 10 | 7 | 5 | 6.50 | To build | The amount to collect should be the biggest number in the pop-up; CSS only. |
| D60 | 4 | 10 | 6 | 5 | 6.25 | Skipped: overlaps D59, which scored higher (6.50) | Change already appears at 17px as cash is typed; only the size changes. Flag: competes with D59. |
| D61 | 4 | 9 | 7 | 5 | 6.25 | To build | Most bills aren't split; hiding it shortens the pop-up. |
| D62 | 2 | 9 | 6 | 4 | 5.25 | To build | A clear ready-to-close signal; small. |
| D63 | 2 | 10 | 6 | 3 | 5.25 | To build | The indented line style exists; consistency only. |
| D64 | 2 | 10 | 6 | 3 | 5.25 | To build | Helps on split bills; minor. |
| D65 | 2 | 10 | 6 | 3 | 5.25 | To build | The table is already bold; a square adds style, little clarity. |
| D66 | 3 | 10 | 6 | 4 | 5.75 | To build | The ring and Low tag already flag it. |
| D67 | 3 | 10 | 6 | 5 | 6.00 | To build | The ring is unexplained; a '?' note fits the house rule. |
| D68 | 4 | 8 | 5 | 4 | 5.25 | To build | A useful number, but tiny inside a 32px ring. |
| D69 | 5 | 10 | 6 | 5 | 6.50 | To build | Unit price makes price jumps visible; Recent purchases already shows it. |
| D70 | 3 | 10 | 7 | 4 | 6.00 | To build | Matches the Edit preview's arrows; easier to scan. |
| D71 | 2 | 10 | 6 | 4 | 5.50 | To build | Follows the no-footnotes rule, but hides a consequence the owner should see before saving. |
| D72 | 5 | 10 | 6 | 6 | 6.75 | To build | Matches the 3-day holding limit, so crab to sell today stands out; one class. |
| D73 | 2 | 9 | 6 | 4 | 5.25 | To build | Headings help on a computer where the columns line up. |
| D74 | 2 | 10 | 6 | 3 | 5.25 | To build | The ring already says 'Not used yet'. |
| D75 | 1 | 10 | 6 | 4 | 5.25 | To build | Consistent with the stock rows; small. |
| D76 | 3 | 10 | 6 | 5 | 6.00 | To build | Plain words beat 'Low-stock level'; a text change. |
| D77 | 2 | 8 | 7 | 4 | 5.25 | To build | Tidier scanning on a computer; grid CSS. |
| D78 | 2 | 9 | 6 | 4 | 5.25 | To build | A word is clearer than a tick but needs a wider slot. |
| D79 | 4 | 10 | 6 | 5 | 6.25 | To build | A dish with no ingredients shows 0 portions and can't be ordered; flags setup gaps. |
| D80 | 1 | 10 | 5 | 2 | 4.50 | Not built: average under 5 | Decorative. |
| D81 | 2 | 10 | 6 | 3 | 5.25 | Skipped: overlaps F45, which scored higher (6.75) | Follows the no-footnotes rule, but F45's float box would remove the line entirely. Flag: superseded by F45. |
| D82 | 5 | 9 | 7 | 6 | 6.75 | To build | The key comparison of the day reads at a glance. |
| D83 | 2 | 10 | 6 | 3 | 5.25 | To build | The pictures already show notes versus coins. |
| D84 | 5 | 8 | 7 | 6 | 6.50 | To build | Eleven rows push the total off screen; a pinned total keeps it in view. |
| D85 | 4 | 10 | 6 | 5 | 6.25 | To build | Saves a delete in 11 boxes every night; an empty box already counts as 0. |
| D86 | 4 | 10 | 7 | 6 | 6.75 | To build | Net profit is the number the owner looks for; it sits at the bottom now. |
| D87 | 2 | 9 | 6 | 4 | 5.25 | To build | Clarifies the month, but folded sections are remembered by title text and would reset monthly. |
| D88 | 3 | 10 | 7 | 5 | 6.25 | To build | Shows progress toward break-even at a glance. |
| D89 | 2 | 9 | 6 | 3 | 5.00 | To build | A small pinned-column fix for phones. |
| D90 | 4 | 10 | 6 | 5 | 6.25 | Skipped: overlaps F64, which scored higher (7.00) | Cost shares are what owners compare; the ingredient share is food cost %. Flag: overlaps F64. |
| D91 | 2 | 9 | 6 | 3 | 5.00 | To build | A minor orientation aid. |
| D92 | 1 | 10 | 6 | 2 | 4.75 | Not built: average under 5 | Cosmetic. |
| D93 | 2 | 10 | 6 | 4 | 5.50 | To build | Tidier phone layout; CSS only. |
| D94 | 1 | 10 | 6 | 2 | 4.75 | Not built: average under 5 | The note under the table already names the busiest hour. |
| D95 | 1 | 10 | 6 | 3 | 5.00 | To build | Clearer wording; a one-word change. |
| D96 | 3 | 9 | 6 | 4 | 5.50 | To build | Stops the keyboard covering Sign in on small phones. |
| D97 | 1 | 10 | 5 | 2 | 4.50 | Not built: average under 5 | The fields already wrap to full width on phones. |
| D98 | 4 | 10 | 5 | 5 | 6.00 | To build | Errors like 'Could not close that bill' need reading time; one number. |
| D99 | 1 | 10 | 6 | 3 | 5.00 | To build | The red underline already marks the current tab. |
| D100 | 1 | 10 | 5 | 2 | 4.50 | Not built: average under 5 | The tap area is already 44px; only the mark looks bigger. |
