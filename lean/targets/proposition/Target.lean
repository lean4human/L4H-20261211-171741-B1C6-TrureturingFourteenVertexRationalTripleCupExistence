import Mathlib

abbrev RationalTripleCupFourteenVertex.Complex := Finset (Finset (Fin 14))
abbrev RationalTripleCupFourteenVertex.Cochain := List (Fin 14) → ℚ

/-- A downward closed family of faces with every vertex present. -/
def RationalTripleCupFourteenVertex.IsComplex (K : RationalTripleCupFourteenVertex.Complex) : Prop :=
  ∅ ∈ K ∧
  (∀ v : Fin 14, {v} ∈ K) ∧
  (∀ s ∈ K, ∀ t : Finset (Fin 14), t ⊆ s → t ∈ K)

/-- Increasing vertex lists represent the chosen orientations of the simplices. -/
def RationalTripleCupFourteenVertex.IsSimplex (K : RationalTripleCupFourteenVertex.Complex) (d : ℕ) (vertices : List (Fin 14)) : Prop :=
  vertices.length = d + 1 ∧
  vertices.Pairwise (fun v w => v < w) ∧
  vertices.toFinset ∈ K

def RationalTripleCupFourteenVertex.coboundary (f : RationalTripleCupFourteenVertex.Cochain) (vertices : List (Fin 14)) : ℚ :=
  (Finset.range vertices.length).sum (fun i =>
    (-1 : ℚ) ^ i * f (vertices.eraseIdx i))

def RationalTripleCupFourteenVertex.IsOneCocycle (K : RationalTripleCupFourteenVertex.Complex) (f : RationalTripleCupFourteenVertex.Cochain) : Prop :=
  ∀ vertices, RationalTripleCupFourteenVertex.IsSimplex K 2 vertices → RationalTripleCupFourteenVertex.coboundary f vertices = 0

/-- Alexander–Whitney product of three degree-one cochains evaluated on a tetrahedron. -/
def RationalTripleCupFourteenVertex.tripleCup (a b c : RationalTripleCupFourteenVertex.Cochain) : RationalTripleCupFourteenVertex.Cochain
  | [v₀, v₁, v₂, v₃] => a [v₀, v₁] * b [v₁, v₂] * c [v₂, v₃]
  | _ => 0

def RationalTripleCupFourteenVertex.HasNonzeroTripleCup (K : RationalTripleCupFourteenVertex.Complex) : Prop :=
  ∃ a b c : RationalTripleCupFourteenVertex.Cochain,
    RationalTripleCupFourteenVertex.IsOneCocycle K a ∧ RationalTripleCupFourteenVertex.IsOneCocycle K b ∧ RationalTripleCupFourteenVertex.IsOneCocycle K c ∧
    ¬ (∃ f : RationalTripleCupFourteenVertex.Cochain, ∀ vertices, RationalTripleCupFourteenVertex.IsSimplex K 3 vertices →
      RationalTripleCupFourteenVertex.tripleCup a b c vertices = RationalTripleCupFourteenVertex.coboundary f vertices)


/-- The existence question posed in Trureturing Requests issue 1120. -/
def wishpool_target_prop : Prop :=
  ∃ K : RationalTripleCupFourteenVertex.Complex,
    RationalTripleCupFourteenVertex.IsComplex K ∧
    RationalTripleCupFourteenVertex.HasNonzeroTripleCup K
