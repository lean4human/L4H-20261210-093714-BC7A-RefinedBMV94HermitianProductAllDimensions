-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Analysis.RefinedBMV.NineFour

/- Target is the registered Hermitian product statement for
   L4H-20261210-093714-BC7A-RefinedBMV94HermitianProductAllDimensions.
   The upstream theorem RefinedBMV.product_bound94 is taken from TrureTuring
   revision 5f1bb01d92f79c036c93b564d2a7931573620ef4 (Apache-2.0). -/

private theorem hagele94_words_eq (a b : ℕ) :
    hageleProductWords94 a b = RefinedBMV.balancedWords a b := by
  induction a generalizing b with
  | zero =>
    induction b with
    | zero => simp only [hageleProductWords94, RefinedBMV.balancedWords]
    | succ b ih => simp only [hageleProductWords94, RefinedBMV.balancedWords, ih]
  | succ a ihA =>
    induction b with
    | zero => simp only [hageleProductWords94, RefinedBMV.balancedWords, ihA]
    | succ b ihB => simp only [hageleProductWords94, RefinedBMV.balancedWords, ihA, ihB]

private theorem hagele94_eval_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ)
    (w : List Bool) : hageleProductEval94 A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => simp only [hageleProductEval94, RefinedBMV.evalWord]
  | cons letter w ih =>
    cases letter <;> simp only [hageleProductEval94, RefinedBMV.evalWord, ih]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro d A B hA hB
  simpa only [hagele94_words_eq, hagele94_eval_eq] using
    RefinedBMV.product_bound94 A B hA hB
