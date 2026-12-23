# Putnam 2001 A1

*Source: 2001 William Lowell Putnam Mathematical Competition, Problem A1.*

## Problem

Consider a set S and a binary operation \* on S. This means that for every a, b in S, the result a \* b also belongs to S.

Assume that the operation satisfies the following identity for all a and b in S:

**(a \* b) \* a = b**

Prove that:

**a \* (b \* a) = b**

for all a, b in S.

## Proof

### Step 1: Understand what is given

We are given a binary operation \* that follows this rule:

**(a \* b) \* a = b**

This identity works for every pair of elements in the set.

We need to prove:

**a \* (b \* a) = b**

The given identity and the required identity look similar, but their brackets and the positions of the elements are different. The key is to use the given identity with carefully chosen substitutions.

### Step 2: Apply the given identity with a different substitution

Write the given identity using general elements x and y:

**(x \* y) \* x = y**

Choose:

**x = b \* a**

**y = b**

Substituting these values gives:

**((b \* a) \* b) \* (b \* a) = b**

This expression is close to what we need.

### Step 3: Simplify the inner expression

Recall the original identity:

**(a \* b) \* a = b**

Now apply this identity with the roles of a and b swapped. We get:

**(b \* a) \* b = a**

Substitute this result into the expression from Step 2:

**a \* (b \* a) = b**

### Step 4: Conclusion

We have established the required identity:

**a \* (b \* a) = b**

Hence, the result holds for all a and b in S.

**Q.E.D.**
