import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Order.Lattice.Nat

def quetTest (s r : ℕ) : Prop :=
  1 ≤ r ∧ r ≤ s ∧ Nat.Coprime r s

noncomputable def quetNext (xs : List ℕ) : ℕ :=
  let s := xs.sum
  sInf {k : ℕ | 1 ≤ k ∧ k ∉ xs ∧ ∀ r : ℕ, quetTest s r → Nat.Coprime r k}

noncomputable def quetPrefix : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | n + 2 =>
    let xs := quetPrefix (n + 1)
    quetNext xs :: xs

noncomputable def quetTerm (n : ℕ) : ℕ :=
  (quetPrefix n).headD 0

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n → 1 ≤ quetTerm n) ∧
    ∀ k : ℕ, 1 ≤ k → ∃! n : ℕ, 1 ≤ n ∧ quetTerm n = k
