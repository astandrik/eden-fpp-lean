import TiltDB
import TiltImport
import Zone0233
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0466

private noncomputable def pk1864 : Packet EdenMoment.prices 1864 Bundle0233.v0 :=
  witness% EdenMoment.prices 1864 Zone233.valid0 Bundle0233.v0
private theorem check1864 : test 1864 Bundle0233.v0 (EdenMoment.prices 1864) pk1864.result = true := by decide +kernel
theorem ok1864 : Done EdenMoment.prices 1864 := ⟨Bundle0233.v0,pk1864,check1864⟩

private noncomputable def pk1865 : Packet EdenMoment.prices 1865 Bundle0233.v1 :=
  witness% EdenMoment.prices 1865 Zone233.valid1 Bundle0233.v1
private theorem check1865 : test 1865 Bundle0233.v1 (EdenMoment.prices 1865) pk1865.result = true := by decide +kernel
theorem ok1865 : Done EdenMoment.prices 1865 := ⟨Bundle0233.v1,pk1865,check1865⟩

private noncomputable def pk1866 : Packet EdenMoment.prices 1866 Bundle0233.v2 :=
  witness% EdenMoment.prices 1866 Zone233.valid2 Bundle0233.v2
private theorem check1866 : test 1866 Bundle0233.v2 (EdenMoment.prices 1866) pk1866.result = true := by decide +kernel
theorem ok1866 : Done EdenMoment.prices 1866 := ⟨Bundle0233.v2,pk1866,check1866⟩

private noncomputable def pk1867 : Packet EdenMoment.prices 1867 Bundle0233.v3 :=
  witness% EdenMoment.prices 1867 Zone233.valid3 Bundle0233.v3
private theorem check1867 : test 1867 Bundle0233.v3 (EdenMoment.prices 1867) pk1867.result = true := by decide +kernel
theorem ok1867 : Done EdenMoment.prices 1867 := ⟨Bundle0233.v3,pk1867,check1867⟩
theorem ready : Complete prices 1864 1868 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1864) (EdenMoment.single ok1865)) (EdenMoment.merge (EdenMoment.single ok1866) (EdenMoment.single ok1867)))
end TiltSeg0466
#print axioms TiltSeg0466.ready
