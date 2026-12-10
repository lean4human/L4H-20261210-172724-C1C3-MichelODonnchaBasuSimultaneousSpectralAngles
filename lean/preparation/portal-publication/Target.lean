import Mathlib

/-- A target list occurs in the spectrum of one real matrix compatible with the arc table.
The entry in row dst and column src corresponds to the arc from src to dst. -/
def MichelSimultaneousAngles.realizes {N k : ℕ} (G : Fin N → Fin N → Bool)
    (θ : Fin k → ℝ) : Prop :=
  ∃ A : Matrix (Fin N) (Fin N) ℝ,
    (∀ src dst, G src dst = false → A dst src = 0) ∧
    ∀ j : Fin k, ∃ r : ℝ, 0 < r ∧
      (r : ℂ) * Complex.exp ((θ j : ℂ) * Complex.I) ∈
        spectrum ℂ (A.map (fun a => (a : ℂ)))

/-- Each clause is a conjunction, and the formula is the disjunction of its clauses.
The Boolean selects strict positivity when true and equality to zero when false. -/
def MichelSimultaneousAngles.formulaHolds {k : ℕ} (x : Fin k → ℝ)
    (formula : List (List (Bool × MvPolynomial (Fin k) ℤ))) : Prop :=
  ∃ clause ∈ formula, ∀ test ∈ clause,
    let value := test.2.eval₂ (Int.castRingHom ℝ) x
    if test.1 then 0 < value else value = 0

/-- Supply a polynomial sign formula from the graph and the number of target angles. -/
def wishpool_target_prop : Prop :=
  ∃ classify : (N k : ℕ) → (Fin N → Fin N → Bool) →
      List (List (Bool × MvPolynomial (Fin k) ℤ)),
    ∀ (N k : ℕ) (G : Fin N → Fin N → Bool) (θ : Fin k → ℝ),
      0 < N → Function.Injective θ → (∀ j, 0 < θ j ∧ θ j < Real.pi) →
      (MichelSimultaneousAngles.realizes G θ ↔
        MichelSimultaneousAngles.formulaHolds
          (fun j => Real.cos (θ j) / Real.sin (θ j)) (classify N k G))
