/-
Problem: Putnam 2001 A1. Given a binary operation satisfying
op (op a b) a = b for all a,b, prove op a (op b a) = b.

Formal statement: `op : S -> S -> S` is an arbitrary binary operation on an
arbitrary type S, and the universal hypothesis is exactly the problem's identity.
No associativity, identity element, or other algebraic structure is assumed.

Proof idea: Apply the identity first with (b*a,b), then use it with (b,a) to
replace (b*a)*b by a.
Formalization focus: preserve the parentheses and substitution order; no algebraic
properties of the operation may be assumed.
-/


import Mathlib

theorem putnam_2001_a1 {S : Type*} (op : S → S → S)
    (h : ∀ a b : S, op (op a b) a = b) (a b : S) :
    op a (op b a) = b := by
 -- Using the given identity with b * a and b.
  calc
    op a (op b a) = op (op (op b a) b) (op b a) := by
      rw [h b a]
    _ = b := h (op b a) b

#print axioms putnam_2001_a1
