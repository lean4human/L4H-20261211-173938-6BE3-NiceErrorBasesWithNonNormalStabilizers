import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

open Matrix

variable {G : Type} [Group G] {d : ℕ}

def IsProjRep (π : G → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ x, π x ∈ Matrix.unitaryGroup (Fin d) ℂ) ∧
    ∀ x y, ∃ c : ℂ, ‖c‖ = 1 ∧ π x * π y = c • π (x * y)

def ProjFaithful (π : G → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ x y, (∃ c : ℂ, π x = c • π y) → x = y

def IrredProj (π : G → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ U : Submodule ℂ (EuclideanSpace ℂ (Fin d)),
    (∀ x, ∀ v ∈ U, Matrix.toEuclideanLin (π x) v ∈ U) → U = ⊥ ∨ U = ⊤

def IsPEM (π : G → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  IsProjRep π ∧ ProjFaithful π ∧ IrredProj π

noncomputable def logicalOps (π : G → Matrix (Fin d) (Fin d) ℂ)
    (W : Submodule ℂ (EuclideanSpace ℂ (Fin d))) : Set G :=
  {x | ∀ v, W.starProjection (Matrix.toEuclideanLin (π x) v) =
    Matrix.toEuclideanLin (π x) (W.starProjection v)}

noncomputable def stabilizers (π : G → Matrix (Fin d) (Fin d) ℂ)
    (W : Submodule ℂ (EuclideanSpace ℂ (Fin d))) : Set G :=
  {x | ∃ c : ℂ, ‖c‖ = 1 ∧ ∀ v,
    W.starProjection (Matrix.toEuclideanLin (π x) (W.starProjection v)) = c • W.starProjection v}

def claim : Prop :=
  ∀ (d : ℕ) (G : Type) [Group G] [Fintype G] (π : G → Matrix (Fin d) (Fin d) ℂ)
    (W : Submodule ℂ (EuclideanSpace ℂ (Fin d))),
    IsPEM π → Fintype.card G = d ^ 2 →
    (logicalOps π W).ncard * (stabilizers π W).ncard = Fintype.card G →
    ∀ g : G, ∀ s ∈ stabilizers π W, g * s * g⁻¹ ∈ stabilizers π W

def wishpool_target_prop : Prop := claim
