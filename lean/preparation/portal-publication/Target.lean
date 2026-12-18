import Mathlib.FieldTheory.Finite.Trace
import Mathlib.FieldTheory.Finite.GaloisField


/-- The universal sufficiency question in arXiv:2501.04999v3, §5, first bullet.
The prescribed coefficients of degree one and zero are `-a` and `b`. -/
def wishpool_target_prop : Prop :=
  ∀ (K L : Type) [Field K] [Finite K] [Field L] [Finite L] [Algebra K L],
    ∀ q : ℕ, Nat.card K = q → Module.finrank K L = 4 →
      q ^ 4 % 3 = 1 → q % 4 = 1 →
      ∀ a b : K, b ≠ 0 →
        ∃ x : L, orderOf x = (q ^ 4 - 1) / 3 ∧
          Algebra.trace K L x⁻¹ = a * b⁻¹ ∧
          Algebra.norm K x = b ∧
          Module.finrank K
            (Submodule.span K (Set.range fun i : Fin 4 => x ^ (q ^ i.val))) = 3
