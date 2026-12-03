# Simple Interest Calculator

This project calculates simple interest from an initial principal, an annual interest rate, and a time period in years. It is a small command-line application written in Bash.

## Formula

```text
Simple interest = principal × annual rate × time / 100
Total amount = principal + simple interest
```

For example, a principal of 1,000 at 5% per year for 3 years earns 150 in simple interest, for a total of 1,150.

## How to use

Run the script in a Bash environment with `awk` available:

```sh
bash simple-interest.sh
```

Enter the principal, annual interest rate as a percentage, and duration in years when prompted. Values must be nonnegative numbers. The result is displayed to two decimal places.

This calculator uses simple interest: it does not compound interest or account for taxes and fees.

