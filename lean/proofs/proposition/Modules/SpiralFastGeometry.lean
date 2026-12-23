import SpiralGeometry

def searchRoot (k lo hi : ℕ) : ℕ → ℕ
  | 0 => lo
  | t+1 =>
    let mid := (lo+hi)/2
    if mid*mid ≤ k then searchRoot k mid hi t else searchRoot k lo mid t

theorem search_root_correct (k lo hi t : ℕ) (hl : lo*lo ≤ k) (hh : k < hi*hi)
    (hw : hi-lo ≤ 2^t) : searchRoot k lo hi t = Nat.sqrt k := by
  have hpos : lo < hi := by nlinarith
  induction t generalizing lo hi with
  | zero =>
    simp only [searchRoot]
    have hsucc : hi=lo+1 := by simpa using (show hi=lo+1 from by omega)
    have h1 : lo ≤ Nat.sqrt k := by exact Nat.le_sqrt.mpr hl
    have h2 : Nat.sqrt k ≤ lo := by
      by_contra! h
      have h3 := Nat.sqrt_le k
      rw [hsucc] at hh
      nlinarith
    omega
  | succ t ih =>
    simp only [searchRoot]
    let mid := (lo+hi)/2
    have hw' : hi-lo ≤ 2^t*2 := by simpa [pow_succ] using hw
    split
    · next h => exact ih mid hi h hh (by dsimp [mid]; omega) (by dsimp [mid]; omega)
    · next h => exact ih lo mid hl (by dsimp [mid]; omega) (by dsimp [mid]; omega) (by
      by_contra! hm
      have he : mid = lo := by dsimp [mid] at *; omega
      change ¬ mid*mid ≤ k at h
      exact h (he.symm ▸ hl))

def fastRoot (k : ℕ) : ℕ := if k < 16384 then searchRoot k 0 128 7 else Nat.sqrt k

theorem fastRoot_eq (k : ℕ) : fastRoot k = Nat.sqrt k := by
  unfold fastRoot
  split
  · exact search_root_correct k 0 128 7 (by omega) (by omega) (by decide)
  · rfl

def fastPlace (step : ℕ) : ℤ × ℤ :=
  let k := step/4
  let ring := fastRoot k
  let r : ℤ := ring
  let t : ℤ := k-ring*ring
  match (step%4+ring)%4 with
  | 0 => (-r+t,-r)
  | 1 => (r,1-r+t)
  | 2 => (-1+r-t,1+r)
  | _ => (-1-r,r-t)

theorem fastPlace_eq (j : ℕ) : fastPlace j = edgeArmPlace j := by
  unfold fastPlace edgeArmPlace
  dsimp only
  rw [fastRoot_eq]
  generalize (j % 4 + (j / 4).sqrt) % 4 = v
  cases v with
  | zero => rfl
  | succ x => cases x with
    | zero => rfl
    | succ y => cases y <;> rfl

def fastNear (i j : ℕ) : Bool :=
  let p := fastPlace i
  let q := fastPlace j
  decide ((p.1-q.1).natAbs+(p.2-q.2).natAbs=1)

def fastEarlier (j : ℕ) : List ℕ :=
  ((offsets (fastPlace j)).map placeIndex).filter (fun i => decide (i < j) && fastNear i j)

theorem fastEarlier_eq (j : ℕ) : fastEarlier j = armEarlier j := by
  simp only [fastEarlier,armEarlier,fastPlace_eq,fastNear]
  apply congrArg (fun pred => List.filter pred ((offsets (edgeArmPlace j)).map placeIndex))
  funext i
  change (decide (i < j) && decide (edgeArmNear i j)) = decide (i < j ∧ edgeArmNear i j)
  by_cases h1 : i < j <;> by_cases h2 : edgeArmNear i j <;> simp [h1,h2]
