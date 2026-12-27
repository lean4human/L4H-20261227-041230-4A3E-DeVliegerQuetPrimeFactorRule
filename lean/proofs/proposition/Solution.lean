import Target
import Mathlib

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  obtain ⟨m,rfl⟩ : ∃ m, n = m+2 := ⟨n-2,by omega⟩
  let xs := quetPrefix (m+1)
  let S : Set ℕ := {k | 1 ≤ k ∧ k ∉ xs ∧ ∀ r, quetTest xs.sum r → Nat.Coprime r k}
  have key (k : ℕ) :
      (∀ r, quetTest xs.sum r → Nat.Coprime r k) ↔
      (∀ p, Nat.Prime p → p ∣ k → p ∣ xs.sum ∨ xs.sum < p) := by
    constructor
    · intro h p hp d
      by_cases a : p ∣ xs.sum
      · exact Or.inl a
      right
      by_contra! le
      exact hp.coprime_iff_not_dvd.mp (h p ⟨hp.pos,le,hp.coprime_iff_not_dvd.mpr a⟩) d
    · rintro h r ⟨l,u,c⟩
      apply Nat.coprime_of_dvd
      intro p hp a d
      rcases h p hp d with e|e
      · exact Nat.not_coprime_of_dvd_of_dvd hp.one_lt a e c
      · exact (not_lt_of_ge (le_trans (Nat.le_of_dvd l a) u)) e
  have ne : S.Nonempty := by
    obtain ⟨p,hp,pr⟩ := Nat.exists_infinite_primes (xs.sum+1)
    refine ⟨p,pr.pos,?_,(key p).mpr ?_⟩
    · intro h
      have := List.le_sum_of_mem h
      omega
    · intro q hq d
      rw [(Nat.prime_dvd_prime_iff_eq hq pr).mp d]
      exact Or.inr hp
  have e : {k : ℕ | 1 ≤ k ∧ k ∉ xs ∧
      ∀ p, Nat.Prime p → p ∣ k → p ∣ xs.sum ∨ xs.sum < p} = S := by
    ext k
    simp only [S,Set.mem_ofPred_eq,key]
  change IsLeast {k : ℕ | 1 ≤ k ∧ k ∉ xs ∧
      ∀ p, Nat.Prime p → p ∣ k → p ∣ xs.sum ∨ xs.sum < p} (quetTerm (m+2))
  rw [e,quetTerm,quetPrefix]
  exact ⟨Nat.sInf_mem ne,fun _ h => Nat.sInf_le h⟩
