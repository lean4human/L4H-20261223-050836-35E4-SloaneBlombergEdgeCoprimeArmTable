import Target
import Mathlib.Tactic

def placeIndex (p : ℤ × ℤ) : ℕ :=
  let r := max (max p.1 (-1-p.1)) (max (-p.2) (p.2-1))
  let k := r.toNat
  let side := if p.2 = -r ∧ -r ≤ p.1 then 0 else if p.1 = r then 1 else if p.2 = r+1 then 2 else 3
  let t := if side = 0 then (p.1+r).toNat else if side = 1 then (p.2+r-1).toNat else if side=2 then (r-1-p.1).toNat else (r-p.2).toNat
  4*(k*k+t)+(side+4-k%4)%4

theorem sqrt_range (k : ℕ) : (Nat.sqrt k)^2 ≤ k ∧ k < (Nat.sqrt k+1)^2 := by
  have h1 := Nat.sqrt_le k
  have h2 := Nat.lt_succ_sqrt k
  exact ⟨by simpa [pow_two] using h1,by simpa [pow_two] using h2⟩

theorem arm_place_roundtrip (j : ℕ) : placeIndex (edgeArmPlace j) = j := by
  let k := j/4
  let r := Nat.sqrt k
  let t := k-r*r
  let side := (j%4+r)%4
  obtain ⟨h1,h2⟩ := sqrt_range k
  have h1' : r*r ≤ k := by simpa [pow_two,r] using h1
  have h2' : k < r*r+2*r+1 := by
    change k < (r+1)^2 at h2
    have hh : (r+1)^2 = r*r+2*r+1 := by ring
    rw [hh] at h2
    exact h2
  have ht : t ≤ 2*r := by dsimp [t]; omega
  have hkt : r*r+t=k := by dsimp [t]; omega
  have hside : side < 4 := Nat.mod_lt _ (by decide)
  have hj : 4*k+j%4=j := by dsimp [k]; omega
  have hside' : (side+4-r%4)%4=j%4 := by dsimp [side]; omega
  have hti : (t : ℤ) ≤ 2*(r : ℤ) := by exact_mod_cast ht
  have htn : (0 : ℤ) ≤ t := by positivity
  have hz : (k : ℤ) - (r : ℤ)*(r : ℤ) = (t : ℤ) := by
    dsimp [t]
    rw [Int.natCast_sub h1', Nat.cast_mul]
  unfold edgeArmPlace
  change placeIndex (match (j%4+r)%4 with
    | 0 => (-(r : ℤ)+((k : ℤ)-(r : ℤ)*(r : ℤ)),-(r : ℤ))
    | 1 => ((r : ℤ),1-(r : ℤ)+((k : ℤ)-(r : ℤ)*(r : ℤ)))
    | 2 => (-1+(r : ℤ)-((k : ℤ)-(r : ℤ)*(r : ℤ)),1+(r : ℤ))
    | _ => (-1-(r : ℤ),(r : ℤ)-((k : ℤ)-(r : ℤ)*(r : ℤ)))) = j
  rw [hz]
  let f : ℕ → ℤ × ℤ := fun u => match u with
    | 0 => (-(r : ℤ)+(t : ℤ),-(r : ℤ))
    | 1 => ((r : ℤ),1-(r : ℤ)+(t : ℤ))
    | 2 => (-1+(r : ℤ)-(t : ℤ),1+(r : ℤ))
    | _ => (-1-(r : ℤ),(r : ℤ)-(t : ℤ))
  change placeIndex (f side) = j
  have hR : (0 : ℤ) ≤ r := by positivity
  have hcases : side = 0 ∨ side = 1 ∨ side = 2 ∨ side = 3 := by omega
  rcases hcases with hs | hs | hs | hs
  · rw [hs]
    dsimp only [f]
    change placeIndex (-(r : ℤ)+(t : ℤ),-(r : ℤ)) = j
    have hm : max (max (-(r : ℤ)+t) (-1-(-(r : ℤ)+t))) (max (r : ℤ) (-(r : ℤ)-1)) = r := by omega
    simp only [placeIndex,neg_neg,hm,Int.toNat_natCast]
    have hs0 : -(r : ℤ) ≤ -(r : ℤ)+t := by omega
    simp [hs0]
    omega
  · rw [hs]
    change placeIndex ((r : ℤ),1-(r : ℤ)+t) = j
    have hm : max (max (r : ℤ) (-1-(r : ℤ))) (max (-(1-(r : ℤ)+t)) ((1-(r : ℤ)+t)-1)) = r := by omega
    unfold placeIndex
    dsimp only [Prod.fst,Prod.snd]
    rw [hm]
    simp only [Int.toNat_natCast]
    have hnot : ¬ (1-(r : ℤ)+t = -(r : ℤ) ∧ -(r : ℤ) ≤ r) := by omega
    have hy : 1-(r : ℤ)+t ≠ -(r : ℤ) := by omega
    simp [hy]
    omega
  · rw [hs]
    change placeIndex (-1+(r : ℤ)-t,1+(r : ℤ)) = j
    have hm : max (max (-1+(r : ℤ)-t) (-1-(-1+(r : ℤ)-t))) (max (-(1+(r : ℤ))) ((1+(r : ℤ))-1)) = r := by omega
    unfold placeIndex
    dsimp only [Prod.fst,Prod.snd]
    rw [hm]
    simp only [Int.toNat_natCast]
    have hn1 : ¬ ((1+(r : ℤ)) = -(r : ℤ) ∧ -(r : ℤ) ≤ -1+(r : ℤ)-t) := by omega
    have hn2 : -1+(r : ℤ)-t ≠ (r : ℤ) := by omega
    have hn3 : 1+(r : ℤ)=(r : ℤ)+1 := by omega
    have hy : (r : ℤ)+1 ≠ -(r : ℤ) := by omega
    simp [hn2,hn3,hy]
    omega
  · rw [hs]
    change placeIndex (-1-(r : ℤ),(r : ℤ)-t) = j
    have hm : max (max (-1-(r : ℤ)) (-1-(-1-(r : ℤ)))) (max (-((r : ℤ)-t)) (((r : ℤ)-t)-1)) = r := by omega
    unfold placeIndex
    dsimp only [Prod.fst,Prod.snd]
    rw [hm]
    simp only [Int.toNat_natCast]
    have hn1 : ¬ ((r : ℤ)-t = -(r : ℤ) ∧ -(r : ℤ) ≤ -1-(r : ℤ)) := by omega
    have hn2 : -1-(r : ℤ) ≠ (r : ℤ) := by omega
    have hn3 : (r : ℤ)-t ≠ (r : ℤ)+1 := by omega
    simp [hn2,hn3]
    omega

def offsets (p : ℤ × ℤ) : List (ℤ × ℤ) :=
  [(p.1-1,p.2),(p.1+1,p.2),(p.1,p.2-1),(p.1,p.2+1)]

instance : DecidableRel edgeArmNear := fun i j => by unfold edgeArmNear; infer_instance

def armEarlier (j : ℕ) : List ℕ :=
  ((offsets (edgeArmPlace j)).map placeIndex).filter (fun i => decide (i < j ∧ edgeArmNear i j))

theorem earlier_complete {i j : ℕ} (hij : i < j) (hn : edgeArmNear i j) : i ∈ armEarlier j := by
  let p := edgeArmPlace i
  let q := edgeArmPlace j
  change (p.1-q.1).natAbs+(p.2-q.2).natAbs=1 at hn
  have hcases : (p.1=q.1-1 ∧ p.2=q.2) ∨ (p.1=q.1+1 ∧ p.2=q.2) ∨
      (p.1=q.1 ∧ p.2=q.2-1) ∨ (p.1=q.1 ∧ p.2=q.2+1) := by omega
  have hm : p ∈ offsets q := by
    rcases hcases with ⟨x,y⟩|⟨x,y⟩|⟨x,y⟩|⟨x,y⟩ <;>
      simp [offsets,Prod.ext_iff,x,y]
  apply List.mem_filter.mpr
  exact ⟨List.mem_map.mpr ⟨p,hm,arm_place_roundtrip i⟩,by simp [hij,show edgeArmNear i j from hn]⟩

theorem earlier_sound {i j : ℕ} (h : i ∈ armEarlier j) : i < j ∧ edgeArmNear i j :=
  of_decide_eq_true (List.mem_filter.mp h).2
