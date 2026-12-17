import JoinRows01A
import JoinRows01B
import JoinRows01C
import JoinRows01D
import JoinRows01E
import JoinRows01F

namespace EdenForty.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

theorem window (x y : ℤ) (s t : Fin 4) (hx : -12 ≤ x) (hi : x ≤ 13)
    (hxy : x ≤ y) (hd : y < x + 25) : OK (some (x,s)) (some (y,t)) := by
  let d : Fin 25 := ⟨(y-x).toNat, by omega⟩
  have he : x + (d.val : ℤ) = y := by dsimp [d]; omega
  suffices Cell x d.val s t by
    unfold Cell at this
    rw [he] at this
    exact this
  by_cases hA : x < -6
  · let i : Fin 6 := ⟨(x-(-12)).toNat, by omega⟩
    have e : (-12 : ℤ) + i.val = x := by dsimp [i]; omega
    simpa only [e] using rowsA i d s t
  by_cases hB : x < -1
  · let i : Fin 5 := ⟨(x-(-6)).toNat, by omega⟩
    have e : (-6 : ℤ) + i.val = x := by dsimp [i]; omega
    simpa only [e] using rowsB i d s t
  by_cases hC : x < 3
  · let i : Fin 4 := ⟨(x-(-1)).toNat, by omega⟩
    have e : (-1 : ℤ) + i.val = x := by dsimp [i]; omega
    simpa only [e] using rowsC i d s t
  by_cases hD : x < 7
  · let i : Fin 4 := ⟨(x-(3)).toNat, by omega⟩
    have e : (3 : ℤ) + i.val = x := by dsimp [i]; omega
    simpa only [e] using rowsD i d s t
  by_cases hE : x < 11
  · let i : Fin 4 := ⟨(x-(7)).toNat, by omega⟩
    have e : (7 : ℤ) + i.val = x := by dsimp [i]; omega
    simpa only [e] using rowsE i d s t
  · let i : Fin 3 := ⟨(x-(11)).toNat, by omega⟩
    have e : (11 : ℤ) + i.val = x := by dsimp [i]; omega
    simpa only [e] using rowsF i d s t

end EdenForty.Join
#print axioms EdenForty.Join.window
