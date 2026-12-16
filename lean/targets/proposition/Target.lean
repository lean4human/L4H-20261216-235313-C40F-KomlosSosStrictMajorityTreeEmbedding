import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) (G : SimpleGraph (Fin n)),
    n / 2 < ({v : Fin n | k ≤ (G.neighborSet v).ncard} : Set (Fin n)).ncard →
    ∀ (m : ℕ) (T : SimpleGraph (Fin m)),
      T.IsTree → T.edgeSet.ncard = k →
      ∃ f : Fin m ↪ Fin n,
        ∀ u v : Fin m, T.Adj u v → G.Adj (f u) (f v)
