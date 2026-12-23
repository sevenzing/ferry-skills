# Category learning and reports

## Who assigns categories

1. Treat Actual rules as the primary automation. Existing rules match bank text and assign a category or transfer when transactions are imported.
2. Before saying manual categorization will teach Actual, inspect the user's Category learning setting in Settings → Payees → Category learning settings. If it is off or unknown, explain that only existing rules are guaranteed to categorize future imports.
3. Do not imply that an LLM categorizes imports automatically. Offer category suggestions for review, and create rules only after the user confirms them.

## Categorization review

1. Review uncategorized expenses and incoming transactions separately. Refunds and transfers need different handling from spending.
2. Inspect transaction bank text, account, date, amount, and relevant notes before suggesting a category. Use only categories in `money.config.json`; use `?` when evidence is insufficient.
3. For transfer decisions, verify the matching account and classify as a transfer only when the user confirms the source.
4. After the user approves categories, create short, stable matching rules. Prefer exact matches when similar bank text represents different category types.
5. Run `node actual-cli/money.mjs uncategorized --month YYYY-MM` and check that only intentionally unresolved payees remain.

## Verify date-bounded summaries

Actual's AQL filter requires separate comparison objects for a bounded date range. Use `.filter({ date: [{ $gte: from }, { $lte: to }] })`, not an object containing both operators. The object form can silently return transactions beyond the requested month.

When a monthly summary looks inconsistent, inspect the returned transaction dates and compare month totals with each account's statement before reporting. Include only dates from the requested month and exclude linked transfer transactions.
