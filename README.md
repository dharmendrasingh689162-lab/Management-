# Maid Manager — Web Demo

A mobile-friendly interactive concept preview for demonstrating the proposed Maid Manager workflow.

## Publish as a website
1. In this repository, open **Settings → Pages**.
2. Under **Build and deployment**, set **Source** to **GitHub Actions**.
3. Open **Actions → Publish Maid Manager Demo**.
4. Tap **Run workflow** and choose the `main` branch.
5. After the workflow succeeds, open its deployment URL.

If GitHub says Pages is unavailable for this private repository on your plan, keep the repository private. You can still preview the site by downloading `index.html` and opening it in a browser, or choose a static hosting provider that supports private source repositories.

## Demo behavior
- Owner and Maid views can be switched from the top.
- Owner can add/deactivate sample maids, update today's demo attendance, review leave as paid/unpaid, and view calculated salary.
- Maid can mark Present/Half-day once per date, submit leave requests, and view history.
- Salary uses a 30-day month: unpaid leave deducts one daily rate; half-day deducts half; approved paid leave has no deduction.
- Demo changes are saved in this browser only (local storage). They are not synced between devices.

**Not for real operations:** no real authentication, cloud database, role security, or secure employee data storage is included. This is a demonstration prototype only.
