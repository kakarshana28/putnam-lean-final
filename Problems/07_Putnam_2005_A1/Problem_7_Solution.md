# Putnam 2005 A1

*Source: 2005 William Lowell Putnam Mathematical Competition, Problem A1.*

## Problem

Show that every positive integer is a sum of one or more numbers of the form

**2ʳ3ˢ,**

where r and s are nonnegative integers, and no summand divides another. For example, 23 = 9 + 8 + 6.

## Proof

We prove the statement by strong mathematical induction on the positive integer n. We want to show that every positive integer n can be written as

**n = x₁ + x₂ + ⋯ + xₘ,**

where each summand xᵢ has the form 2ʳⁱ3ˢⁱ, with nonnegative integer exponents, and for any two distinct summands xᵢ and xⱼ, neither divides the other.

### Step 1: Base case (n = 1)

We can write

**1 = 2⁰ · 3⁰.**

This is a representation with one summand. Since there is no second summand, the non-divisibility condition is automatically satisfied. Thus, the statement holds for n = 1.

### Step 2: Inductive hypothesis

Assume that the statement holds for every positive integer smaller than n. We will prove that it also holds for n. We consider separately the cases where n is even and where n is odd.

### Step 3: Even n

Suppose n = 2q for some positive integer q. Since q \< n, the inductive hypothesis gives a representation

**q = x₁ + x₂ + ⋯ + xₖ,**

where every xᵢ is of the required form and no summand divides another. Multiplying the equation by 2 gives

**n = 2x₁ + 2x₂ + ⋯ + 2xₖ.**

If xᵢ = 2ʳⁱ3ˢⁱ, then 2xᵢ = 2ʳⁱ⁺¹3ˢⁱ, which is still of the required form.

It remains to check divisibility. If 2xᵢ divided 2xⱼ, cancellation of the common factor 2 would imply xᵢ divides xⱼ, contradicting the inductive hypothesis. The reverse divisibility is ruled out in the same way. Thus, doubling every summand preserves all the required properties, and the result holds when n is even.

### Step 4: Odd n

Suppose n is odd and n \> 1. Then n ≥ 3. Choose the largest nonnegative integer k such that 3ᵏ ≤ n, and put p = 3ᵏ. By the maximality of k,

**3ᵏ ≤ n \< 3ᵏ⁺¹ = 3p.**

Thus, p ≤ n \< 3p. Both n and p are odd, so their difference is even. Consequently, for some nonnegative integer q,

**n − p = 2q, so n = 2q + p.**

We split the argument into two subcases.

#### Subcase A: q = 0

If q = 0, then n = p = 3ᵏ. This is already a valid representation consisting of a single summand. Hence the statement holds in this subcase.

#### Subcase B: q \> 0

Since n = 2q + p and n \< 3p, we have 2q + p \< 3p, and therefore

**0 \< q \< p ≤ n.**

In particular, q is a positive integer smaller than n. By the inductive hypothesis, q has a valid representation

**q = x₁ + x₂ + ⋯ + xₘ,**

where every xᵢ is of the form 2ʳⁱ3ˢⁱ, and no summand divides another. Multiplying by 2 and using n = 2q + p gives

**n = 2x₁ + 2x₂ + ⋯ + 2xₘ + p.**

#### Verification of the representation

**First:** Every summand has the required form. Indeed, 2xᵢ = 2ʳⁱ⁺¹3ˢⁱ, and the new summand p = 3ᵏ = 2⁰3ᵏ. Thus, all summands are of the form 2ʳ3ˢ.

**Second:** No two doubled summands divide one another. This follows from the inductive hypothesis, because if 2xᵢ divided 2xⱼ, cancellation of 2 would imply xᵢ divides xⱼ. The reverse direction is identical.

**Third:** The new summand p is incomparable by divisibility with every doubled summand. For each i, positivity and the fact that xᵢ is one term in a sum equal to q imply 0 \< xᵢ ≤ q. Since q \< p,

**0 \< 2xᵢ ≤ 2q \< 2p.**

Also, 2xᵢ is even, whereas p = 3ᵏ is odd. Therefore, 2xᵢ cannot divide p, because a positive even integer cannot divide an odd integer.

Now suppose, for contradiction, that p divides 2xᵢ. Since 2xᵢ is positive, it would have to be a positive multiple of p. The only positive multiple of p strictly below 2p is p itself. Hence 2xᵢ = p, which is impossible because 2xᵢ is even and p is odd. Thus p does not divide 2xᵢ either.

We have proved that neither 2xᵢ divides p nor p divides 2xᵢ. Therefore, the new summand is incomparable by divisibility with every doubled summand.

### Step 5: Conclusion

The base case n = 1 holds. Assuming the statement for all positive integers smaller than n, we have proved it for n in both the even and odd cases. Therefore, by strong mathematical induction, every positive integer has a representation as a sum of one or more numbers of the form 2ʳ3ˢ, with no summand dividing another.

**Q.E.D.**
