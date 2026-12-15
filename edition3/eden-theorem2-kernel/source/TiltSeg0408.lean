import TiltDB
import TiltImport
import Zone0204
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0408

private noncomputable def pk1632 : Packet EdenMoment.prices 1632 Bundle0204.v0 :=
  witness% EdenMoment.prices 1632 Zone204.valid0 Bundle0204.v0
private theorem check1632 : test 1632 Bundle0204.v0 (EdenMoment.prices 1632) pk1632.result = true := by decide +kernel
theorem ok1632 : Done EdenMoment.prices 1632 := ⟨Bundle0204.v0,pk1632,check1632⟩

private noncomputable def pk1633 : Packet EdenMoment.prices 1633 Bundle0204.v1 :=
  witness% EdenMoment.prices 1633 Zone204.valid1 Bundle0204.v1
private theorem check1633 : test 1633 Bundle0204.v1 (EdenMoment.prices 1633) pk1633.result = true := by decide +kernel
theorem ok1633 : Done EdenMoment.prices 1633 := ⟨Bundle0204.v1,pk1633,check1633⟩

private noncomputable def pk1634 : Packet EdenMoment.prices 1634 Bundle0204.v2 :=
  witness% EdenMoment.prices 1634 Zone204.valid2 Bundle0204.v2
private theorem check1634 : test 1634 Bundle0204.v2 (EdenMoment.prices 1634) pk1634.result = true := by decide +kernel
theorem ok1634 : Done EdenMoment.prices 1634 := ⟨Bundle0204.v2,pk1634,check1634⟩

private noncomputable def pk1635 : Packet EdenMoment.prices 1635 Bundle0204.v3 :=
  witness% EdenMoment.prices 1635 Zone204.valid3 Bundle0204.v3
private theorem check1635 : test 1635 Bundle0204.v3 (EdenMoment.prices 1635) pk1635.result = true := by decide +kernel
theorem ok1635 : Done EdenMoment.prices 1635 := ⟨Bundle0204.v3,pk1635,check1635⟩
theorem ready : Complete prices 1632 1636 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1632) (EdenMoment.single ok1633)) (EdenMoment.merge (EdenMoment.single ok1634) (EdenMoment.single ok1635)))
end TiltSeg0408
#print axioms TiltSeg0408.ready
