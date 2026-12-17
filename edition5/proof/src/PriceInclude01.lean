import PriceTree01
import EnvelopeMono01

/-! Every assigned singleton interval lies inside its selected node. -/

namespace EdenPrice.Cover01
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 90000000

abbrev Inside (S : Shapes) (a b i : ℕ) : Prop :=
  |S.mid a i - g01Nodes.mid b i| + S.rad a i ≤ g01Nodes.rad b i

theorem leaf_checked (x : Label) (u : Fin 69) :
    0 ≤ g01.rad x.val u.val ∧ Inside g01 x.val (leaf x).val u.val := by
  revert x u
  decide +kernel

theorem edges_checked (n : Node) (u : Fin 69) :
    left n ≠ n →
      Inside g01Nodes (left n).val n.val u.val ∧ Inside g01Nodes (right n).val n.val u.val := by
  revert n u
  decide +kernel

private theorem inside_trans {x a b j : ℕ} (h : Inside g01 x a j)
    (e : Inside g01Nodes a b j) : Inside g01 x b j := by
  unfold Inside at *
  refine le_trans (add_le_add (abs_sub_le _ (g01Nodes.mid a j) _) le_rfl) ?_
  rw [add_right_comm, add_comm]
  exact (add_le_add le_rfl h).trans e

theorem assigned (x : Label) (n : Node) (h : has n x) (u : Fin 69) :
    Inside g01 x.val n.val u.val := by
  by_cases eq : left n = n
  · rw [terminal n x eq h]
    exact (leaf_checked x u).2
  have smaller := (progress n).resolve_left eq
  obtain ⟨a,b⟩ := edges_checked n u eq
  rcases children n x h with hl | hr
  · exact inside_trans (assigned x (left n) hl u) a
  · exact inside_trans (assigned x (right n) hr u) b
termination_by 175 - n.val
decreasing_by all_goals omega

theorem enclosed (x : Label) (n : Node) (h : has n x) (lo z : ℤ) (i : ℕ) :
    0 ≤ placed g01.rad 0 lo z x.val i ∧
    |placed g01.mid scaleT lo z x.val i - placed g01Nodes.mid scaleT lo z n.val i| +
      placed g01.rad 0 lo z x.val i ≤ placed g01Nodes.rad 0 lo z n.val i := by
  unfold placed
  simp only
  split
  · simp
  · split
    · simp
    · let u : Fin 69 := ⟨3 * (lo + ((i/3 : ℕ) : ℤ) - z + 14).toNat + i%3, by omega⟩
      exact ⟨(leaf_checked x u).1, assigned x n h u⟩

def LeafBound (d : ℕ) (A : ℕ → ℕ → ℤ) (h : ℕ) (x : Label) (k : ℕ) (y : Label) : Prop :=
  envelope (Finset.range (3*(133+d))) (Finset.range 399) A
    (placed g01.mid scaleT (-(d:ℤ)-61) ((h:ℤ)-d-70) x.val)
    (placed g01.rad 0 (-(d:ℤ)-61) ((h:ℤ)-d-70) x.val)
    (placed g01.mid scaleT (-61) ((k:ℤ)-70) y.val)
    (placed g01.rad 0 (-61) ((k:ℤ)-70) y.val) ≤ cap d

theorem descend (d : ℕ) (A : ℕ → ℕ → ℤ) (h k : ℕ) (a b : Node) (x y : Label)
    (hx : has a x) (hy : has b y) (ok : BlockBound d A h a.val k b.val) :
    LeafBound d A h x k y := by
  unfold LeafBound
  unfold BlockBound at ok
  refine le_trans ?_ ok
  apply envelope_mono01
  · exact fun i _ ↦ (enclosed x a hx _ _ i).1
  · exact fun j _ ↦ (enclosed y b hy _ _ j).1
  · exact fun i _ ↦ (enclosed x a hx _ _ i).2
  · exact fun j _ ↦ (enclosed y b hy _ _ j).2

end EdenPrice.Cover01

#print axioms EdenPrice.Cover01.leaf_checked
#print axioms EdenPrice.Cover01.edges_checked
#print axioms EdenPrice.Cover01.assigned
#print axioms EdenPrice.Cover01.descend
