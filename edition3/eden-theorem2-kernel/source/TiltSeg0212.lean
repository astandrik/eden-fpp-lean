import TiltDB
import TiltImport
import Zone0106
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0212

private noncomputable def pk848 : Packet EdenMoment.prices 848 Bundle0106.v0 :=
  witness% EdenMoment.prices 848 Zone106.valid0 Bundle0106.v0
private theorem check848 : test 848 Bundle0106.v0 (EdenMoment.prices 848) pk848.result = true := by decide +kernel
theorem ok848 : Done EdenMoment.prices 848 := ⟨Bundle0106.v0,pk848,check848⟩

private noncomputable def pk849 : Packet EdenMoment.prices 849 Bundle0106.v1 :=
  witness% EdenMoment.prices 849 Zone106.valid1 Bundle0106.v1
private theorem check849 : test 849 Bundle0106.v1 (EdenMoment.prices 849) pk849.result = true := by decide +kernel
theorem ok849 : Done EdenMoment.prices 849 := ⟨Bundle0106.v1,pk849,check849⟩

private noncomputable def pk850 : Packet EdenMoment.prices 850 Bundle0106.v2 :=
  witness% EdenMoment.prices 850 Zone106.valid2 Bundle0106.v2
private theorem check850 : test 850 Bundle0106.v2 (EdenMoment.prices 850) pk850.result = true := by decide +kernel
theorem ok850 : Done EdenMoment.prices 850 := ⟨Bundle0106.v2,pk850,check850⟩

private noncomputable def pk851 : Packet EdenMoment.prices 851 Bundle0106.v3 :=
  witness% EdenMoment.prices 851 Zone106.valid3 Bundle0106.v3
private theorem check851 : test 851 Bundle0106.v3 (EdenMoment.prices 851) pk851.result = true := by decide +kernel
theorem ok851 : Done EdenMoment.prices 851 := ⟨Bundle0106.v3,pk851,check851⟩
theorem ready : Complete prices 848 852 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok848) (EdenMoment.single ok849)) (EdenMoment.merge (EdenMoment.single ok850) (EdenMoment.single ok851)))
end TiltSeg0212
#print axioms TiltSeg0212.ready
