import TiltDB
import TiltImport
import Zone0105
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0210

private noncomputable def pk840 : Packet EdenMoment.prices 840 Bundle0105.v0 :=
  witness% EdenMoment.prices 840 Zone105.valid0 Bundle0105.v0
private theorem check840 : test 840 Bundle0105.v0 (EdenMoment.prices 840) pk840.result = true := by decide +kernel
theorem ok840 : Done EdenMoment.prices 840 := ⟨Bundle0105.v0,pk840,check840⟩

private noncomputable def pk841 : Packet EdenMoment.prices 841 Bundle0105.v1 :=
  witness% EdenMoment.prices 841 Zone105.valid1 Bundle0105.v1
private theorem check841 : test 841 Bundle0105.v1 (EdenMoment.prices 841) pk841.result = true := by decide +kernel
theorem ok841 : Done EdenMoment.prices 841 := ⟨Bundle0105.v1,pk841,check841⟩

private noncomputable def pk842 : Packet EdenMoment.prices 842 Bundle0105.v2 :=
  witness% EdenMoment.prices 842 Zone105.valid2 Bundle0105.v2
private theorem check842 : test 842 Bundle0105.v2 (EdenMoment.prices 842) pk842.result = true := by decide +kernel
theorem ok842 : Done EdenMoment.prices 842 := ⟨Bundle0105.v2,pk842,check842⟩

private noncomputable def pk843 : Packet EdenMoment.prices 843 Bundle0105.v3 :=
  witness% EdenMoment.prices 843 Zone105.valid3 Bundle0105.v3
private theorem check843 : test 843 Bundle0105.v3 (EdenMoment.prices 843) pk843.result = true := by decide +kernel
theorem ok843 : Done EdenMoment.prices 843 := ⟨Bundle0105.v3,pk843,check843⟩
theorem ready : Complete prices 840 844 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok840) (EdenMoment.single ok841)) (EdenMoment.merge (EdenMoment.single ok842) (EdenMoment.single ok843)))
end TiltSeg0210
#print axioms TiltSeg0210.ready
