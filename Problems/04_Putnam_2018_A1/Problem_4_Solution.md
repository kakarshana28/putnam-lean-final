# Putnam 2018 A1

*Source: 2018 William Lowell Putnam Mathematical Competition, Problem A1.*

## Problem

Find all ordered pairs of positive integers (a, b) satisfying:

**1/a + 1/b = 3/2018**

## Proof

### Step 1: Combine the fractions and factor

Combining the fractions gives:

**2018(a + b) = 3ab.**

Rearranging this equation gives the equivalent factorization:

**(3a − 2018)(3b − 2018) = 2018².**

Expanding the product and simplifying recovers 2018(a + b) = 3ab, so the two equations are equivalent.

### Step 2: Show that both factors are positive

The equation 2018(a + b) = 3ab can be rearranged to give

**2018a = b(3a − 2018)** and **2018b = a(3b − 2018).**

In the first identity, the left side is positive and b > 0, so 3a − 2018 > 0. In the second, the left side is positive and a > 0, so 3b − 2018 > 0. Thus both 3a − 2018 and 3b − 2018 are positive integers.

### Step 3: Introduce two positive integer factors

Let d = 3a − 2018 and e = 3b − 2018. Then

**de = 2018².**

Furthermore, d = 3a − 2018 and 2018 ≡ 2 (mod 3), so d ≡ 1 (mod 3). Similarly, e ≡ 1 (mod 3).

### Step 4: Classify the possible values of d

Since 2018 = 2 × 1009 and 1009 is prime,

**2018² = 2² × 1009².**

Its positive divisors are therefore

**1, 2, 4, 1009, 2018, 4036, 1009², 2 × 1009², 4 × 1009².**

We know d ≡ 1 (mod 3). The divisors 2, 2018 and 2 × 1009² are each 2 (mod 3), so we discard them. The other six are all 1 (mod 3).

The six possible values of d are therefore:

**1, 4, 1009, 4036, 1018081, 4072324.**

### Step 5: Recover a and b

From the definitions of d and e, we have a = (d + 2018)/3 and b = (e + 2018)/3. Since de = 2018², each value of d determines e = 2018²/d.

| **d**   | **e = 2018²/d** | **a**   | **b**   |
|---------|-----------------|---------|---------|
| 1       | 4072324         | 673     | 1358114 |
| 4       | 1018081         | 674     | 340033  |
| 1009    | 4036            | 1009    | 2018    |
| 4036    | 1009            | 2018    | 1009    |
| 1018081 | 4               | 340033  | 674     |
| 4072324 | 1               | 1358114 | 673     |

### Step 6: Verify and conclude

Every row in the table gives positive integers and satisfies d = 3a − 2018, e = 3b − 2018, and de = 2018². Hence (3a − 2018)(3b − 2018) = 2018². By Step 1, this is equivalent to 2018(a + b) = 3ab, and therefore to the original equation. All six pairs are solutions.

Conversely, any positive integer solution must give a positive divisor d with d ≡ 1 (mod 3). Step 4 shows that only the six displayed values are possible. Each fixes e uniquely through de = 2018², and then fixes a and b. Thus there are no other solutions.

**Final Answer**

**{(673, 1358114), (674, 340033), (1009, 2018), (2018, 1009), (340033, 674), (1358114, 673)}**

**Q.E.D.**
