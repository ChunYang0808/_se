import Minilib.Logic

set_option autoImplicit false

namespace Week13

-- Adapted from Minilib.imp_refl: expose the steps hidden by `id`.
theorem imp_self (P : Prop) : P → P := by
  intro hP
  exact hP

-- Adapted from the forward direction of Minilib.and_comm.
-- The upstream theorem proves an equivalence; this theorem proves one implication.
theorem and_swap (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro hPQ
  constructor
  · exact hPQ.right
  · exact hPQ.left

-- Adapted from Minilib.imp_trans: name the intermediate proof of Q.
theorem imp_chain (P Q R : Prop) (hPQ : P → Q) (hQR : Q → R) : P → R := by
  intro hP
  have hQ : Q := hPQ hP
  exact hQR hQ

end Week13

-- Check the actual imported upstream declarations and the rewritten declarations.
#check Minilib.imp_refl
#check Minilib.and_comm
#check Minilib.imp_trans

#print axioms Minilib.imp_refl
#print axioms Minilib.and_comm
#print axioms Minilib.imp_trans
#print axioms Week13.imp_self
#print axioms Week13.and_swap
#print axioms Week13.imp_chain
