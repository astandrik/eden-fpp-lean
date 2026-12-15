import TiltDB
import TiltImport
import Zone0224
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0448

private noncomputable def pk1792 : Packet EdenMoment.prices 1792 Bundle0224.v0 :=
  witness% EdenMoment.prices 1792 Zone224.valid0 Bundle0224.v0
private theorem check1792 : test 1792 Bundle0224.v0 (EdenMoment.prices 1792) pk1792.result = true := by decide +kernel
theorem ok1792 : Done EdenMoment.prices 1792 := ⟨Bundle0224.v0,pk1792,check1792⟩

private noncomputable def pk1793 : Packet EdenMoment.prices 1793 Bundle0224.v1 :=
  witness% EdenMoment.prices 1793 Zone224.valid1 Bundle0224.v1
private theorem check1793 : test 1793 Bundle0224.v1 (EdenMoment.prices 1793) pk1793.result = true := by decide +kernel
theorem ok1793 : Done EdenMoment.prices 1793 := ⟨Bundle0224.v1,pk1793,check1793⟩

private noncomputable def pk1794 : Packet EdenMoment.prices 1794 Bundle0224.v2 :=
  witness% EdenMoment.prices 1794 Zone224.valid2 Bundle0224.v2
private theorem check1794 : test 1794 Bundle0224.v2 (EdenMoment.prices 1794) pk1794.result = true := by decide +kernel
theorem ok1794 : Done EdenMoment.prices 1794 := ⟨Bundle0224.v2,pk1794,check1794⟩

private noncomputable def pk1795 : Packet EdenMoment.prices 1795 Bundle0224.v3 :=
  witness% EdenMoment.prices 1795 Zone224.valid3 Bundle0224.v3
private theorem check1795 : test 1795 Bundle0224.v3 (EdenMoment.prices 1795) pk1795.result = true := by decide +kernel
theorem ok1795 : Done EdenMoment.prices 1795 := ⟨Bundle0224.v3,pk1795,check1795⟩
theorem ready : Complete prices 1792 1796 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1792) (EdenMoment.single ok1793)) (EdenMoment.merge (EdenMoment.single ok1794) (EdenMoment.single ok1795)))
end TiltSeg0448
#print axioms TiltSeg0448.ready
