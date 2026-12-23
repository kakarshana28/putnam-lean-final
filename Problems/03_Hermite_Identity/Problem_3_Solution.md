# Hermite’s Identity

*Source: classical result.*

## Problem

Prove that for every real number x:

**⌊x⌋ + ⌊x + 1/2⌋ = ⌊2x⌋**

Here, ⌊x⌋ represents the greatest integer less than or equal to x.

## Proof

### Step 1: Understand the floor function

Every real number x can be expressed as x = n + f, where n = ⌊x⌋ is an integer and f is the fractional part of x.

**0 ≤ f \< 1**

Our objective is to prove:

**⌊x⌋ + ⌊x + 1/2⌋ = ⌊2x⌋**

### Step 2: Substitute the representation of x

Since x = n + f, we have:

**⌊x⌋ = n**

**⌊x + 1/2⌋ = ⌊n + f + 1/2⌋**

**= n + ⌊f + 1/2⌋**

Therefore, the left-hand side becomes:

**2n + ⌊f + 1/2⌋**

Similarly, the right-hand side is:

**⌊2x⌋ = ⌊2n + 2f⌋**

**= 2n + ⌊2f⌋**

Thus, it is sufficient to prove:

**⌊f + 1/2⌋ = ⌊2f⌋**

### Step 3: Consider two cases

We know that 0 ≤ f \< 1. Therefore, we consider two possibilities.

#### Case 1: When 0 ≤ f \< 1/2

Adding one-half gives:

**1/2 ≤ f + 1/2 \< 1**

Therefore:

**⌊f + 1/2⌋ = 0**

Also, multiplying by two gives:

**0 ≤ 2f \< 1**

Hence:

**⌊2f⌋ = 0**

Both expressions are equal.

#### Case 2: When 1/2 ≤ f \< 1

Adding one-half gives:

**1 ≤ f + 1/2 \< 3/2**

Therefore:

**⌊f + 1/2⌋ = 1**

Also, multiplying by two gives:

**1 ≤ 2f \< 2**

Hence:

**⌊2f⌋ = 1**

Again, both expressions are equal.

### Step 4: Conclusion

Both cases establish that:

**⌊f + 1/2⌋ = ⌊2f⌋**

Returning to the original expressions:

**⌊x⌋ + ⌊x + 1/2⌋ = ⌊2x⌋**

Therefore, the identity holds for every real number x.

**Q.E.D.**
