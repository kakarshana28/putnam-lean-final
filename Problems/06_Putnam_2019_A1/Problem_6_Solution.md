# Putnam 2019 A1

*Source: 2019 William Lowell Putnam Mathematical Competition, Problem A1.*

## Problem

Determine all possible values of X = A³ + B³ + C³ − 3ABC, where A, B and C are nonnegative integers.

## Proof

We will prove that the possible values are exactly the nonnegative integers that are not congruent to 3 or 6 modulo 9.

**n ≥ 0, n ≢ 3 (mod 9), n ≢ 6 (mod 9)**

### Step 1: Factorization and nonnegativity

Using the sum-of-cubes identity,

X = A³ + B³ + C³ − 3ABC

= (A + B + C)(A² + B² + C² − AB − BC − CA).

Let S = A + B + C and Q = A² + B² + C² − AB − BC − CA. Then X = SQ.

Since A, B and C are nonnegative, S ≥ 0. Also,

2Q = (A − B)² + (B − C)² + (C − A)² ≥ 0.

Thus Q ≥ 0 and X = SQ ≥ 0. Therefore, no negative integer can be attained.

### Step 2: If 3 divides X, then 9 divides X

Suppose 3 \| X. Since X = SQ and 3 is prime, 3 \| S or 3 \| Q.

The key identity connecting S and Q is

S² = Q + 3(AB + BC + CA).

If 3 \| S, then 3 \| S², and the identity gives 3 \| Q.

If 3 \| Q, the identity gives 3 \| S². Since 3 is prime, this implies 3 \| S.

Hence both S and Q are divisible by 3. Write S = 3u and Q = 3v for integers u and v. Then

**X = SQ = (3u)(3v) = 9uv.**

Therefore, whenever 3 \| X, we have 9 \| X.

Consequently, X cannot be congruent to 3 or 6 modulo 9, because either residue is divisible by 3 but not by 9. Combined with X ≥ 0, this proves that every attainable value must satisfy the stated restrictions.

### Step 3: Constructing every permitted value

Now let n be a nonnegative integer with n not congruent to 3 or 6 modulo 9. We give explicit nonnegative integers A, B and C for each possible case.

#### Case n = 0

Choose A = B = C = 0, which gives 0.

The remaining cases cover n > 0.

#### Case 1: n ≡ 1 (mod 3)

Write n = 3k + 1, where k ≥ 0. Choose A = k, B = k and C = k + 1. Then

A³ + B³ + C³ − 3ABC

= k³ + k³ + (k + 1)³ − 3k²(k + 1)

**= 3k + 1 = n.**

#### Case 2: n ≡ 2 (mod 3)

Write n = 3k + 2, where k ≥ 0. Choose A = k, B = k + 1 and C = k + 1. Then

A³ + B³ + C³ − 3ABC

= k³ + (k + 1)³ + (k + 1)³ − 3k(k + 1)²

**= 3k + 2 = n.**

#### Case 3: n ≡ 0 (mod 3)

Since n is not congruent to 3 or 6 modulo 9, a multiple of 3 in this case must be congruent to 0 modulo 9. Since n > 0, we have n = 9k for some k ≥ 1.

Choose A = k − 1, B = k and C = k + 1. These are nonnegative, and

A³ + B³ + C³ − 3ABC

= (k − 1)³ + k³ + (k + 1)³ − 3(k − 1)k(k + 1)

**= 9k = n.**

### Step 4: Conclusion

We have shown that every attainable value is nonnegative and cannot be congruent to 3 or 6 modulo 9. Conversely, the constructions above represent every nonnegative integer in all the remaining residue classes.

**The possible values are exactly n ≥ 0 with n ≢ 3, 6 (mod 9).**

**Q.E.D.**
