import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let degree {n : ℕ} (G : SimpleGraph (Fin n)) (x : Fin n) : ℕ :=
      (Finset.univ.filter (fun y : Fin n => G.Adj x y)).card
    let walkMatrix {n : ℕ} (G : SimpleGraph (Fin n)) :
        Matrix (Fin n) (Fin n) ℚ :=
      fun x y => if G.Adj x y then 1 / (degree G x : ℚ) else 0
    let isStar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
      ∃ c : Fin n, ∀ x y : Fin n, G.Adj x y ↔ x ≠ y ∧ (x = c ∨ y = c)
    let observationMass {n : ℕ} (G : SimpleGraph (Fin n))
        (u : Fin n) (ε : ℝ) (t : ℕ) (accepted : Finset (Fin t → Bool)) : ℝ :=
      Finset.univ.sum (fun path : Fin (t + 1) → Fin n → Bool =>
        if (fun k : Fin t => path k.succ u) ∈ accepted then
          (1 / 2 : ℝ) ^ n *
            Finset.univ.prod (fun k : Fin t =>
              Finset.univ.prod (fun x : Fin n =>
                let copies := Finset.univ.sum (fun y : Fin n =>
                  if G.Adj x y ∧ path k.castSucc y = path k.succ x then (1 : ℝ) else 0)
                ε / 2 + (1 - ε) * (copies / (degree G x : ℝ))))
        else 0)
    ∀ (n m : ℕ) (G : SimpleGraph (Fin n)) (H : SimpleGraph (Fin m))
      (u : Fin n) (v : Fin m) (ε : ℝ),
      G.Connected → H.Connected →
      (∀ x : Fin n, ∃ y : Fin n, G.Adj x y) →
      (∀ x : Fin m, ∃ y : Fin m, H.Adj x y) →
      (¬ isStar G) → (¬ isStar H) →
      (¬ ∃ f : SimpleGraph.Iso G H, f u = v) →
      Matrix.charpoly (walkMatrix G) = Matrix.charpoly (walkMatrix H) →
      0 < ε → ε < 1 →
      ∃ accepted : (t : ℕ) → Finset (Fin t → Bool),
        Filter.Tendsto (fun t => observationMass G u ε t (accepted t))
          Filter.atTop (nhds 1) ∧
        Filter.Tendsto (fun t => observationMass H v ε t (accepted t))
          Filter.atTop (nhds 0)
