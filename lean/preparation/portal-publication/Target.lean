import Mathlib

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/- The word functions are adapted from TrureTuring, Apache-2.0.
   D5/S3/Quantum/Analysis/RefinedBMVWords.lean at 1161e97e2525bf5f234321685d4420c8c52f30a4. -/

/-- List words with the given counts of the first and second letters. -/
def hageleProductWords94 : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hageleProductWords94 0 b).map (false :: ·)
  | a + 1, 0 => (hageleProductWords94 a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (hageleProductWords94 a (b + 1)).map (true :: ·) ++
      (hageleProductWords94 (a + 1) b).map (false :: ·)

/-- Multiply in the listed order, with true denoting the first factor. -/
noncomputable def hageleProductEval94 {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hageleProductEval94 A B w
  | false :: w => B * hageleProductEval94 A B w

/-- The product trace inequality with the average multiplied by 715. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (A B : Matrix (Fin d) (Fin d) ℂ),
    A.PosSemidef → B.IsHermitian →
      715 * (Matrix.trace (((A ^ (9 / 4 : ℝ)) * B) ^ (4 : ℕ))).re ≤
        ((hageleProductWords94 9 4).map fun w =>
          (Matrix.trace (hageleProductEval94 A B w)).re).sum
