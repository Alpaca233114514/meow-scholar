import Rate
import Mathlib.Analysis.SpecialFunctions.Log.Base

open Finset Matrix Readable
set_option autoImplicit false

namespace SparseExtraction
variable {X Y : Type} [Fintype X] [Fintype Y]

abbrev Edge (C : X → Y → ℚ) := {p : Y × X // C p.2 p.1 ≠ 0}

def supportSize (C : X → Y → ℚ) := Fintype.card (Edge C)

theorem supportPower (C : X → Y → ℚ) (n : ℕ) :
    supportSize (copies n C) = supportSize C ^ n := by
  let split : Edge (copies n C) ≃ (Fin n → Edge C) :=
    { toFun := fun p i => ⟨(p.val.1 i, p.val.2 i),
        prod_ne_zero_iff.mp p.property i (mem_univ i)⟩
      invFun := fun f => ⟨(fun i => (f i).val.1, fun i => (f i).val.2),
        prod_ne_zero_iff.mpr fun i _ => (f i).property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  simpa [supportSize, Fintype.card_fun] using Fintype.card_congr split

private lemma supportedSum (C : X → Y → ℚ) (f : Y × X → ℚ)
    (hz : ∀ p, C p.2 p.1 = 0 → f p = 0) :
    ∑ p : Edge C, f p.val = ∑ y, ∑ x, f (y,x) := by
  rw [← Fintype.sum_prod_type f,
      ← Fintype.sum_subtype_add_sum_subtype (fun p : Y × X => C p.2 p.1 ≠ 0) f]
  have zero : ∀ p : {p : Y × X // ¬ C p.2 p.1 ≠ 0}, f p.val = 0 :=
    fun p => hz _ (not_not.mp p.property)
  simp only [zero, sum_const_zero, add_zero]

-- 只通过非零位置分解单位矩阵。Factor the identity through supported entries only.
theorem sparseBound {C : X → Y → ℚ} {J M N : ℕ} (h : Admits C J M N) :
    M * N ≤ J * supportSize C := by
  obtain ⟨a,b,c,d,eqn⟩ := h
  let A : Matrix (Fin M × Fin N) (Fin J × Edge C) ℚ := Matrix.of fun i t =>
    a t.1 t.2.val.2 i.1 * c t.1 t.2.val.1 i.2
  let B : Matrix (Fin J × Edge C) (Fin M × Fin N) ℚ := Matrix.of fun t i =>
    C t.2.val.2 t.2.val.1 * b t.1 t.2.val.2 i.1 * d t.1 t.2.val.1 i.2
  have iden : A * B = 1 := by
    ext ⟨v,u⟩ ⟨w,z⟩
    simp only [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply, Prod.mk.injEq]
    rw [← eqn, sum_comm (s := (univ : Finset Y))]
    refine sum_congr rfl fun j _ => ?_
    let f : Y × X → ℚ := fun p =>
      C p.2 p.1 * a j p.2 v * b j p.2 w * c j p.1 u * d j p.1 z
    refine Eq.trans ?_ (supportedSum C f (by intro p hp; simp [f,hp]))
    refine sum_congr rfl fun p _ => ?_
    simp only [A,B,of_apply,f]
    ring
  have r := (rank_mul_le_left A B).trans (rank_le_card_width A)
  simpa [iden, supportSize] using r

theorem powerBound {C : X → Y → ℚ} {n J M N : ℕ} (h : Admits (copies n C) J M N) :
    M * N ≤ J * supportSize C ^ n := by
  simpa only [supportPower] using sparseBound h

#print axioms powerBound

abbrev Row (C : X → Y → ℚ) (x : X) := {y : Y // C x y ≠ 0}

def degree (C : X → Y → ℚ) (x : X) := Fintype.card (Row C x)

lemma sumDegree (C : X → Y → ℚ) : ∑ x, degree C x = supportSize C := by
  let e : (Σ x, Row C x) ≃ Edge C :=
    { toFun := fun p => ⟨(p.2.val,p.1),p.2.property⟩
      invFun := fun p => ⟨p.val.2,p.val.1,p.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  simpa [Fintype.card_sigma, degree, supportSize] using Fintype.card_congr e

omit [Fintype X] in
lemma degreePower (C : X → Y → ℚ) {h : ℕ} (w : Words h X) :
    degree (copies h C) w = ∏ i, degree C (w i) := by
  let e : Row (copies h C) w ≃ ((i : Fin h) → Row C (w i)) :=
    { toFun := fun p i => ⟨p.val i, prod_ne_zero_iff.mp p.property i (mem_univ i)⟩
      invFun := fun f => ⟨fun i => (f i).val, prod_ne_zero_iff.mpr fun i _ => (f i).property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  simpa only [Fintype.card_pi,degree] using Fintype.card_congr e

-- 按字母计数分组，最大化边数而非行数。Group by histogram and maximize total support.
theorem regularRows (C : X → Y → ℚ) (h : ℕ) :
    ∃ (S : Finset (Words h X)) (d : ℕ),
      (∀ w ∈ S, degree (copies h C) w = d) ∧
      S.card ≤ Fintype.card X ^ h ∧
      supportSize C ^ h ≤ (h+1)^Fintype.card X * (S.card * d) := by
  classical
  let hist : Words h X → X → Fin (h+1) := fun w x =>
    ⟨(univ.filter fun i => w i = x).card,
     Nat.lt_succ_of_le (by simpa using card_filter_le (univ : Finset (Fin h)) (fun i => w i = x))⟩
  let val := fun t : X → Fin (h+1) => ∏ x, degree C x ^ (t x).val
  have eq (w : Words h X) : degree (copies h C) w = val (hist w) := by
    rw [degreePower, ← prod_fiberwise univ w (fun i => degree C (w i))]
    refine prod_congr rfl fun x _ => ?_
    change _ = degree C x ^ (univ.filter fun i => w i = x).card
    rw [← prod_const]
    exact prod_congr rfl fun i hi => congrArg (degree C) (mem_filter.mp hi).2
  let part := fun t => univ.filter fun w : Words h X => hist w = t
  let mass := fun t => ∑ w ∈ part t, degree (copies h C) w
  obtain ⟨t,_,ht⟩ := exists_max_image univ mass univ_nonempty
  have constant (w) (hw : w ∈ part t) : degree (copies h C) w = val t := by
    rw [eq, (mem_filter.mp hw).2]
  refine ⟨part t, val t, constant, ?_, ?_⟩
  · simpa [Words,Fintype.card_fun] using (card_le_univ (part t))
  calc
    supportSize C ^ h = ∑ w, degree (copies h C) w := by rw [sumDegree, supportPower]
    _ = ∑ i, mass i := (sum_fiberwise univ hist (degree (copies h C))).symm
    _ ≤ ∑ _i : X → Fin (h+1), mass t := sum_le_sum ht
    _ = _ := by
      have mt : mass t = (part t).card * val t := by
        unfold mass
        rw [sum_congr rfl constant, sum_const, smul_eq_mul]
      simp [mt,Fintype.card_fun]

#print axioms regularRows

theorem scoreBound {C : X → Y → ℚ} {n J M N : ℕ} {η : ℝ}
    (hn : 0 < n) (hj : 0 < J) (hm : 0 < M) (hN : 0 < N)
    (budget : (J : ℝ) ≤ (2 : ℝ) ^ (η * n)) (h : Admits (copies n C) J M N) :
    Real.logb 2 ((M : ℝ) * N) / n ≤ Real.logb 2 (supportSize C) + η := by
  have hs : 0 < supportSize C := by
    by_contra! e
    have b := powerBound h
    rw [Nat.eq_zero_of_le_zero e, zero_pow hn.ne', mul_zero] at b
    exact not_le_of_gt (Nat.mul_pos hm hN) b
  have b : (M : ℝ) * N ≤ (J : ℝ) * (supportSize C : ℝ) ^ n := by
    exact_mod_cast powerBound h
  have g := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) b
  rw [Real.logb_mul (x := (J : ℝ)) (by positivity) (by positivity), Real.logb_pow] at g
  have t := (Real.logb_le_iff_le_rpow (by norm_num : (1 : ℝ) < 2) (by positivity)).mpr budget
  apply (div_le_iff₀ (by positivity : (0 : ℝ) < n)).mpr
  linarith

#print axioms scoreBound

abbrev Active (f : X → ℚ) := {x : X // f x ≠ 0}

-- 只在选中的行列上除以非零系数。Invert only at selected nonzero coordinates.
theorem separable (f : X → ℚ) (g : Y → ℚ) :
    ∃ M N, Admits (fun x y => f x * g y) 1 M N ∧ M*N = supportSize (fun x y => f x * g y) := by
  classical
  let u := (Fintype.equivFin (Active f)).symm
  let v := (Fintype.equivFin (Active g)).symm
  refine ⟨Fintype.card (Active f), Fintype.card (Active g), ?_, ?_⟩
  · refine ⟨fun _ x i => if x = (u i).val then (f x)⁻¹ else 0,
            fun _ x j => if x = (u j).val then 1 else 0,
            fun _ y k => if y = (v k).val then (g y)⁻¹ else 0,
            fun _ y l => if y = (v l).val then 1 else 0, ?_⟩
    intro i j k l
    rw [sum_eq_single (v k).val]
    · simp only [Fintype.sum_unique]
      rw [sum_eq_single (u i).val]
      · have hu : (u i).val = (u j).val ↔ i = j := Subtype.val_inj.trans u.injective.eq_iff
        have hv : (v k).val = (v l).val ↔ k = l := Subtype.val_inj.trans v.injective.eq_iff
        by_cases hi : i = j <;> by_cases hk : k = l <;> simp [hu,hv,hi,hk]
        have a := (u j).property
        have b := (v l).property
        field_simp
      · intro x _ hx
        simp [hx]
      · simp
    · intro y _ hy
      simp [hy]
    · simp
  · let e : (Active f × Active g) ≃ Edge (fun x y => f x * g y) :=
      { toFun := fun p => ⟨(p.2.val,p.1.val), mul_ne_zero p.1.property p.2.property⟩
        invFun := fun p => (⟨p.val.2, left_ne_zero_of_mul p.property⟩,
                            ⟨p.val.1, right_ne_zero_of_mul p.property⟩)
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    simpa only [Fintype.card_prod, supportSize] using Fintype.card_congr e

theorem separablePower (f : X → ℚ) (g : Y → ℚ) (n : ℕ) :
    ∃ M N, Admits (copies n (fun x y => f x * g y)) 1 M N ∧
      M*N = supportSize (fun x y => f x * g y) ^ n := by
  rw [← supportPower]
  have eq : copies n (fun x y => f x * g y) =
      fun (x : Words n X) (y : Words n Y) => (∏ i, f (x i)) * ∏ i, g (y i) := by
    funext x y
    exact prod_mul_distrib
  rw [eq]
  exact separable (fun x : Words n X => ∏ i, f (x i)) (fun y : Words n Y => ∏ i, g (y i))

#print axioms separablePower

-- 用一个非零主元把消失的二阶子式转成分离形式。Factor at a nonzero pivot using vanishing minors.
theorem rankOneExact {C : X → Y → ℚ} (nz : ∃ x y, C x y ≠ 0)
    (minors : ∀ x x' y y', C x y * C x' y' = C x y' * C x' y) (n : ℕ) :
    (∃ M N, Admits (copies n C) 1 M N ∧ M*N = supportSize C ^ n) ∧
    (∀ M N, Admits (copies n C) 1 M N → M*N ≤ supportSize C ^ n) := by
  obtain ⟨x₀,y₀,h₀⟩ := nz
  constructor
  · have fact : C = fun x y => C x y₀ * (C x₀ y / C x₀ y₀) := by
      funext x y
      rw [← mul_div_assoc, eq_div_iff h₀]
      exact minors x x₀ y y₀
    rw [fact]
    exact separablePower (fun x => C x y₀) (fun y => C x₀ y / C x₀ y₀) n
  · intro M N h
    simpa only [one_mul] using powerBound h

#print axioms rankOneExact
end SparseExtraction
