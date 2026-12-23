# Putnam 1988 B1

*Source: 1988 William Lowell Putnam Mathematical Competition, Problem B1.*

## Problem

A composite positive integer is a product ab, where a and b are integers greater than or equal to 2.

Show that every composite positive integer can be expressed as:

**n = xy + xz + yz + 1**

where x, y and z are positive integers.

## Proof

### Step 1: Understand what is given

We know that the number is composite. Therefore, it can be written as:

**n = ab**

where a ≥ 2 and b ≥ 2.

We need to express this same number in the form xy + xz + yz + 1, where x, y and z are positive integers.

### Step 2: Look for an algebraic connection

Start with the expression we already know:

**n = ab**

Rewrite both factors by adding and subtracting 1:

**ab = (a − 1 + 1)(b − 1 + 1)**

Expanding using the distributive property gives:

**ab = (a − 1)(b − 1) + (a − 1) + (b − 1) + 1**

Comparing this with xy + xz + yz + 1, choose:

**x = a − 1**

**y = b − 1**

**z = 1**

### Step 3: Verify the conditions

Since a ≥ 2 and b ≥ 2, we have:

**x = a − 1 ≥ 1**

**y = b − 1 ≥ 1**

**z = 1**

Therefore, x, y and z are all positive integers.

### Step 4: Substitute into the required expression

Using our choices:

xy + xz + yz + 1

= (a − 1)(b − 1) + (a − 1)(1) + (b − 1)(1) + 1

= ab − a − b + 1 + a − 1 + b − 1 + 1

= ab

**= n**

Thus, n = xy + xz + yz + 1, where x, y and z are positive integers.

**Q.E.D.**
