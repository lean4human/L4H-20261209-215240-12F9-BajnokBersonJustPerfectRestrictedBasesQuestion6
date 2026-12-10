-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.FiniteGroups.BajnokBersonJustPerfectRestrictedBasis

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hexists
  unfold wishpool_target_prop at hexists
  rcases hexists with ⟨G, groupInst, finiteInst, decEqInst, s, A, hs, hA, hbasis, hnoncyclic⟩
  exact hnoncyclic
    (@D5.S3.FiniteGroups.BajnokBersonJustPerfectRestrictedBasis.result
      G groupInst finiteInst decEqInst s A hs hA hbasis)
