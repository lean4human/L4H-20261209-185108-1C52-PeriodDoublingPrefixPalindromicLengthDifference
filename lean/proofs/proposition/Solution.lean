-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Words.Palindromes.PeriodDoubling.PrefixPalindromicLengthNotAutomatic

open D5.S1.Words.Palindromes.PeriodDoubling (pdMorphism pdBlock u_pd twoKernel)
open D5.S1.Words.FridPrefix (PL)

theorem wishpool_solution : wishpool_target_prop := by
  have substitution_eq : periodDoublingSubstitution = pdMorphism := rfl
  have iterate_eq (e : ℕ) :
      periodDoublingIterate periodDoublingSubstitution e [false] =
        TrureTuring.Raney.morphismPower pdMorphism e [false] := by
    induction e with
    | zero => rfl
    | succ e ih =>
        rw [periodDoublingIterate, TrureTuring.Raney.morphismPower, ih, substitution_eq]
  have letter_eq (n : ℕ) : periodDoublingLetter n = u_pd n := by
    rw [periodDoublingLetter, u_pd, pdBlock, iterate_eq]
  have length_eq (word : List Bool) : periodDoublingPalLength word = PL word := by
    unfold periodDoublingPalLength PL
    rfl
  simpa only [wishpool_target_prop, D5.S1.Words.Palindromes.PeriodDoubling.claim,
    periodDoublingTwoKernel, twoKernel, letter_eq, length_eq] using
    D5.S1.Words.Palindromes.PeriodDoubling.result
