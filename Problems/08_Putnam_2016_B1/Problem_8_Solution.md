# Putnam 2016 B1

*Source: 2016 William Lowell Putnam Mathematical Competition, Problem B1.*

## Problem

Define a sequence of real numbers by the recurrence

x₀ = 1, xₙ₊₁ = ln(eˣⁿ − xₙ) for n ≥ 0.

Prove that the infinite series of its terms converges and evaluate its sum.

**∑ₙ₌₀^∞ xₙ = e − 1**

## Proof

### Step 1: Every term is positive

We prove by induction that xₙ \> 0 for every nonnegative integer n. The base case is immediate because x₀ = 1 \> 0.

For the inductive step, suppose xₙ \> 0. The standard exponential inequality eˣ \> 1 + x holds for every x \> 0. Therefore,

eˣⁿ − xₙ \> 1.

In particular, the argument of the logarithm is positive, so the next term is well-defined. Since eˣⁿ − xₙ \> 1, its logarithm is positive:

xₙ₊₁ = ln(eˣⁿ − xₙ) \> 0.

Thus, by induction, xₙ \> 0 for all n.

### Step 2: The sequence is strictly decreasing

From the positivity established above, eˣⁿ − xₙ is positive. Also, since xₙ \> 0,

eˣⁿ − xₙ \< eˣⁿ.

The natural logarithm is strictly increasing on the positive real numbers. Applying it to this inequality gives

xₙ₊₁ = ln(eˣⁿ − xₙ) \< ln(eˣⁿ) = xₙ.

Hence (xₙ) is strictly decreasing. Since every term is positive, the sequence is bounded below by zero.

### Step 3: The sequence converges to zero

A decreasing sequence that is bounded below converges. Let its limit be L. Because every term is positive, L ≥ 0:

limₙ→∞ xₙ = L, L ≥ 0.

The shifted sequence (xₙ₊₁) has the same limit L. Exponentiating the recurrence gives the identity

eˣⁿ⁺¹ = eˣⁿ − xₙ.

Now take limits on both sides. By continuity of the exponential function, the left-hand side tends to eᴸ, while the right-hand side tends to eᴸ − L. Consequently,

eᴸ = eᴸ − L.

Subtracting eᴸ from both sides yields

L = 0.

Therefore,

**limₙ→∞ xₙ = 0.**

### Step 4: Establish the telescoping identity

Starting again from the recurrence,

xₙ₊₁ = ln(eˣⁿ − xₙ),

exponentiate both sides:

eˣⁿ⁺¹ = eˣⁿ − xₙ.

Rearranging gives the key telescoping identity:

**xₙ = eˣⁿ − eˣⁿ⁺¹.**

### Step 5: Evaluate the partial sums

Let Sₙ denote the partial sum through xₙ:

Sₙ = x₀ + x₁ + ⋯ + xₙ.

Using the telescoping identity term by term, we obtain

Sₙ = (eˣ⁰ − eˣ¹) + (eˣ¹ − eˣ²) + ⋯ + (eˣⁿ − eˣⁿ⁺¹).

All intermediate terms cancel, leaving

Sₙ = eˣ⁰ − eˣⁿ⁺¹.

Since x₀ = 1, this simplifies to

**Sₙ = e − eˣⁿ⁺¹.**

### Step 6: Take the limit

We have already proved that xₙ tends to zero. Hence xₙ₊₁ also tends to zero. By continuity of the exponential function,

limₙ→∞ eˣⁿ⁺¹ = e⁰ = 1.

Taking the limit of the partial sums therefore gives

**limₙ→∞ Sₙ = e − 1.**

### Step 7: Conclusion

The sequence is positive, strictly decreasing, and converges to zero. Its recurrence produces a telescoping identity, allowing the partial sums to be evaluated exactly. Their limit is therefore

**∑ₙ₌₀^∞ xₙ = e − 1.**

Thus the series converges, and its sum is e − 1.

**Q.E.D.**
