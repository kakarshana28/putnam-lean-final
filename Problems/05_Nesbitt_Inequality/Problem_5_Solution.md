# Nesbitt’s Inequality

*Source: classical result.*

## Problem

For positive real numbers *a, b, c*, prove that:

**a/(b + c) + b/(c + a) + c/(a + b) ≥ 3/2**

Also prove that equality holds if and only if a = b = c.

## Proof

### Step 1: Apply the Cauchy–Schwarz inequality

Since a, b, and c are positive, we can rewrite the left-hand side as:

**a²/\[a(b + c)\] + b²/\[b(c + a)\] + c²/\[c(a + b)\]**

By the Cauchy–Schwarz inequality (in the Engel or Titu form), for positive y₁, y₂, y₃:

*x₁²/y₁ + x₂²/y₂ + x₃²/y₃ ≥ (x₁ + x₂ + x₃)²/(y₁ + y₂ + y₃)*

Taking x₁ = a, x₂ = b, x₃ = c, and choosing y₁ = a(b + c), y₂ = b(c + a), y₃ = c(a + b), we obtain:

**a/(b + c) + b/(c + a) + c/(a + b) ≥ (a + b + c)²/\[a(b + c) + b(c + a) + c(a + b)\]**

**= (a + b + c)²/\[2(ab + bc + ca)\]**

### Step 2: Apply the square inequality

We use the identity:

**(a + b + c)² − 3(ab + bc + ca) = ½\[(a − b)² + (b − c)² + (c − a)²\]**

Since every square is nonnegative, it follows that:

**(a + b + c)² ≥ 3(ab + bc + ca)**

Because a, b, and c are positive, the quantity 2(ab + bc + ca) is positive. Dividing by it gives:

**(a + b + c)²/\[2(ab + bc + ca)\] ≥ 3/2**

### Step 3: Combine the inequalities

Combining the results from Steps 1 and 2, we get:

**a/(b + c) + b/(c + a) + c/(a + b) ≥ 3/2**

This proves Nesbitt’s inequality.

### Step 4: Equality condition

If equality holds in Nesbitt’s inequality, both inequalities in the chain must be equalities. Equality in the square inequality holds if and only if all three squared differences are zero:

**(a − b)² = 0, (b − c)² = 0, (c − a)² = 0**

Therefore, a = b = c.

Conversely, if a = b = c, then each fraction equals 1/2, so the sum is 1/2 + 1/2 + 1/2 = 3/2. Thus equality is attained.

**Equality holds if and only if a = b = c. Q.E.D.**
