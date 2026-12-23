---
name: my-money
description: Use when the user sends a bank statement, records cash spending, or asks about spending. Work with Actual Budget and report results in the user's language.
---

# My money

Use the project guide as the source of truth: `/home/ferry/projects/my-money/README.md`. Read it before doing project work. Do not copy its commands here.

For categorization reviews, rules, and monthly summaries, also read `references/category-learning.md` next to this file.

## Bank statements

1. Trigger on `/my-money`, `/my_money`, `/money`, `траты`, or `budget` when the user sends a statement.
2. Identify the bank and save the original file under `statements/<bank>/`. Preserve every original statement file unchanged.
3. Follow the project guide to convert the statement and run a dry run before importing. Check each account and the expected transaction count.
4. For a bank already described in the guide, import only after the dry run looks right. Report how many transactions were added and skipped. For every month in the file, report spending by category group. Verify the month boundaries in the Actual query: use `.filter({ date: [{ $gte: from }, { $lte: to }] })`, not an object with both date comparisons; check that no later-month transactions appear.
5. Review both outgoing and incoming transactions with no category, not only the CLI's `uncategorized` output, because that command lists spending only. Query the Actual transactions for the statement dates with `category: null` and `transfer_id: null`, group by payee, imported bank text, and account, and total each direction separately.
6. List each uncategorized payee with its bank text, account, transaction count, total, and suggested category. Use only configured categories and write `?` when unclear. Treat incoming credits separately; ask whether ambiguous credits are income, transfers, or refunds, and suggest the matching category for identifiable refunds.
7. Wait for the user's answer before making any rule or assigning categories. Then use short, stable bank-text matches and report the monthly summary.
8. For a new bank, follow the guide's “A new bank” section. Compare converted totals with the statement and show the comparison. Wait for the user's OK before importing.

## Cash spending

1. Treat messages such as `/money наличкой 3000 дин вода` or `rent 1400 eur` as a request to add cash spending.
2. Use the Cash account. Use RSD for `дин` or `rsd`, EUR for `eur` or `евро`. If no currency is clear, ask first.
3. If the category is unclear, ask before adding. Use the historical daily rate from the configured rate source; do not guess.
4. Add the transaction and reply with one short line showing what was added.

## Money questions

Answer from Actual Budget data. Use a monthly summary or an API query when needed. Keep the answer short and include the numbers.

## Transfers and recurring schedules

1. Before adding historical transactions or schedules, check the Actual account list and query transactions over the requested date range; match candidate transfers by source account, payee, date, amount, and transfer_id so existing records are not duplicated.
2. Distinguish an Actual transfer between two budget accounts from a payment to an external person: use an account transfer only when both source and destination accounts exist and the user identifies them as such; otherwise ask whether the requested payment should be recorded as an expense/payee or whether a destination account must be created.
3. Read `actual-cli/money.mjs` and inspect the installed `@actual-app/api` exports and declarations for account creation, starting-balance semantics, transfer creation, and schedules before writing; do not assume this repository CLI supports those operations.
4. For Actual transaction edits or new transactions, follow the user's explicit authorization; ask before editing or deleting existing records, and never infer that a payment is already present solely from an unrelated matching amount.
5. Translate a requested recurring start date into an explicit first occurrence and future recurrence, keeping historical occurrences distinct from the schedule. Use Actual's API `getSchedules`/`createSchedule` when the project CLI has no schedule commands; verify saved transactions, schedule fields, and the next date via readback after sync.

## Safety and language

- Reply in the language the user uses.
- Get the user's OK before editing or deleting an Actual transaction, and get explicit confirmation before adding historical transactions because these alter past financial records.
- When creating an account with an opening balance, use `api.createAccount({name}, cents)` and move its generated `starting_balance_flag` transaction to the requested historical date with `api.updateTransaction`; verify the date and balance because Actual initially dates opening balances today.
- Apply category assignments and new rules only for mappings the user confirmed; leave omitted or explicitly unknown payees unchanged so partial answers do not authorize guesses.
- Keep passwords private. Do not print them or display `.env` contents.
- Keep this work inside the project. Do not change the Actual server, Caddy, or Docker.
- If the project guide is wrong or incomplete, fix it and tell the user what changed.
