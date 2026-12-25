# Maid Manager — Android app foundation

This folder contains the first Flutter UI foundation for the real Maid Manager app.

## Current status
- Flutter Material 3 project source started.
- Owner and employee dashboard entry screens are present.
- Login, Firebase, employee records, attendance persistence, leave approval and salary calculations are **not connected yet**.
- Do not enter real employee details in this early build.

## Planned implementation
1. Firebase project and Firestore database.
2. Secure Employee ID + PIN sign-in with server-side verification.
3. Owner-only employee and payroll permissions.
4. Employee-only access to their own attendance and leave records.
5. Attendance and leave workflows.
6. Salary calculation using a 30-day basis:
   - Daily rate = monthly salary / 30
   - Unpaid leave deduction = one daily rate
   - Half-day deduction = half daily rate
   - Approved paid leave = no deduction
   - Payable = monthly salary - deductions
7. Automated Android APK build and device testing.

Firebase credentials and service secrets must never be committed to this public repository.
