import TiltDB
import TiltImport
import Zone0356
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0712

private noncomputable def pk2848 : Packet EdenMoment.prices 2848 Bundle0356.v0 :=
  witness% EdenMoment.prices 2848 Zone356.valid0 Bundle0356.v0
private theorem check2848 : test 2848 Bundle0356.v0 (EdenMoment.prices 2848) pk2848.result = true := by decide +kernel
theorem ok2848 : Done EdenMoment.prices 2848 := ⟨Bundle0356.v0,pk2848,check2848⟩

private noncomputable def pk2849 : Packet EdenMoment.prices 2849 Bundle0356.v1 :=
  witness% EdenMoment.prices 2849 Zone356.valid1 Bundle0356.v1
private theorem check2849 : test 2849 Bundle0356.v1 (EdenMoment.prices 2849) pk2849.result = true := by decide +kernel
theorem ok2849 : Done EdenMoment.prices 2849 := ⟨Bundle0356.v1,pk2849,check2849⟩

private noncomputable def pk2850 : Packet EdenMoment.prices 2850 Bundle0356.v2 :=
  witness% EdenMoment.prices 2850 Zone356.valid2 Bundle0356.v2
private theorem check2850 : test 2850 Bundle0356.v2 (EdenMoment.prices 2850) pk2850.result = true := by decide +kernel
theorem ok2850 : Done EdenMoment.prices 2850 := ⟨Bundle0356.v2,pk2850,check2850⟩

private noncomputable def pk2851 : Packet EdenMoment.prices 2851 Bundle0356.v3 :=
  witness% EdenMoment.prices 2851 Zone356.valid3 Bundle0356.v3
private theorem check2851 : test 2851 Bundle0356.v3 (EdenMoment.prices 2851) pk2851.result = true := by decide +kernel
theorem ok2851 : Done EdenMoment.prices 2851 := ⟨Bundle0356.v3,pk2851,check2851⟩
theorem ready : Complete prices 2848 2852 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2848) (EdenMoment.single ok2849)) (EdenMoment.merge (EdenMoment.single ok2850) (EdenMoment.single ok2851)))
end TiltSeg0712
#print axioms TiltSeg0712.ready
