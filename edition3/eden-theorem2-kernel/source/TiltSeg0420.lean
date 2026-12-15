import TiltDB
import TiltImport
import Zone0210
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0420

private noncomputable def pk1680 : Packet EdenMoment.prices 1680 Bundle0210.v0 :=
  witness% EdenMoment.prices 1680 Zone210.valid0 Bundle0210.v0
private theorem check1680 : test 1680 Bundle0210.v0 (EdenMoment.prices 1680) pk1680.result = true := by decide +kernel
theorem ok1680 : Done EdenMoment.prices 1680 := ⟨Bundle0210.v0,pk1680,check1680⟩

private noncomputable def pk1681 : Packet EdenMoment.prices 1681 Bundle0210.v1 :=
  witness% EdenMoment.prices 1681 Zone210.valid1 Bundle0210.v1
private theorem check1681 : test 1681 Bundle0210.v1 (EdenMoment.prices 1681) pk1681.result = true := by decide +kernel
theorem ok1681 : Done EdenMoment.prices 1681 := ⟨Bundle0210.v1,pk1681,check1681⟩

private noncomputable def pk1682 : Packet EdenMoment.prices 1682 Bundle0210.v2 :=
  witness% EdenMoment.prices 1682 Zone210.valid2 Bundle0210.v2
private theorem check1682 : test 1682 Bundle0210.v2 (EdenMoment.prices 1682) pk1682.result = true := by decide +kernel
theorem ok1682 : Done EdenMoment.prices 1682 := ⟨Bundle0210.v2,pk1682,check1682⟩

private noncomputable def pk1683 : Packet EdenMoment.prices 1683 Bundle0210.v3 :=
  witness% EdenMoment.prices 1683 Zone210.valid3 Bundle0210.v3
private theorem check1683 : test 1683 Bundle0210.v3 (EdenMoment.prices 1683) pk1683.result = true := by decide +kernel
theorem ok1683 : Done EdenMoment.prices 1683 := ⟨Bundle0210.v3,pk1683,check1683⟩
theorem ready : Complete prices 1680 1684 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1680) (EdenMoment.single ok1681)) (EdenMoment.merge (EdenMoment.single ok1682) (EdenMoment.single ok1683)))
end TiltSeg0420
#print axioms TiltSeg0420.ready
