import EqK0S0E2
import EqK0S3E4
import EqK0S5E6
import EqK0S7E8
import EqK0S9E10
import EqK0S11E11
import EqK0S12E12
import EqK0S13E13
import EqK1S0E3
import EqK1S4E6
import EqK1S7E8
import EqK2S0E5
import EqK3S0E4
import EqK4S0E3
import EqK5S0E3
namespace EdenStencil

theorem full_0 : ∀ t < 14, ∀ a < t+1, equalClosed 0 a t = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun t ↦ ∀ a < t+1, equalClosed 0 a t = true)) same_0_0) same_0_1) same_0_2) same_0_3) same_0_4) same_0_5) same_0_6) same_0_7) same_0_8) same_0_9) same_0_10) same_0_11) same_0_12) same_0_13)
#print axioms EdenStencil.full_0


theorem full_1 : ∀ t < 9, ∀ a < t+1, equalClosed 1 a t = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun t ↦ ∀ a < t+1, equalClosed 1 a t = true)) same_1_0) same_1_1) same_1_2) same_1_3) same_1_4) same_1_5) same_1_6) same_1_7) same_1_8)
#print axioms EdenStencil.full_1


theorem full_2 : ∀ t < 6, ∀ a < t+1, equalClosed 2 a t = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun t ↦ ∀ a < t+1, equalClosed 2 a t = true)) same_2_0) same_2_1) same_2_2) same_2_3) same_2_4) same_2_5)
#print axioms EdenStencil.full_2


theorem full_3 : ∀ t < 5, ∀ a < t+1, equalClosed 3 a t = true :=
  (add_below (add_below (add_below (add_below (add_below (none_below (fun t ↦ ∀ a < t+1, equalClosed 3 a t = true)) same_3_0) same_3_1) same_3_2) same_3_3) same_3_4)
#print axioms EdenStencil.full_3


theorem full_4 : ∀ t < 4, ∀ a < t+1, equalClosed 4 a t = true :=
  (add_below (add_below (add_below (add_below (none_below (fun t ↦ ∀ a < t+1, equalClosed 4 a t = true)) same_4_0) same_4_1) same_4_2) same_4_3)
#print axioms EdenStencil.full_4

theorem full_5 : ∀ t < 4, ∀ a < t+1, equalClosed 5 a t = true :=
  (add_below (add_below (add_below (add_below (none_below (fun t ↦ ∀ a < t+1, equalClosed 5 a t = true)) same_5_0) same_5_1) same_5_2) same_5_3)
#print axioms EdenStencil.full_5

end EdenStencil
