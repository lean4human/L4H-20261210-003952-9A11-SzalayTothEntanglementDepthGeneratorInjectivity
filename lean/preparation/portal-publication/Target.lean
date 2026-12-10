import Mathlib

noncomputable def SzalayTothPartitionGenerators.powerSum {n : ℕ}
    (q : ℝ) (ξ : Nat.Partition n) : ℝ :=
  (ξ.parts.map (fun x : ℕ => (x : ℝ) ^ q)).sum

noncomputable def SzalayTothPartitionGenerators.entanglementDimension {n : ℕ}
    (d : ℝ) (ξ : Nat.Partition n) : ℝ :=
  (ξ.parts.map (fun x : ℕ => d ^ x)).sum

def wishpool_target_prop : Prop :=
  (∀ (n : ℕ) (q : ℝ), (∀ k : ℕ, (k : ℝ) ≠ q) →
    Function.Injective (SzalayTothPartitionGenerators.powerSum (n := n) q)) ∨
  (∀ (n : ℕ) (d : ℝ), ((2 : ℕ) : ℝ) ≤ d → (∀ k : ℕ, (k : ℝ) ≠ d) →
    Function.Injective (SzalayTothPartitionGenerators.entanglementDimension (n := n) d))
