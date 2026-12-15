import TiltDB
import TiltImport
import Zone0741
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1482

private noncomputable def pk5928 : Packet EdenMoment.prices 5928 Bundle0741.v0 :=
  witness% EdenMoment.prices 5928 Zone741.valid0 Bundle0741.v0
private theorem check5928 : test 5928 Bundle0741.v0 (EdenMoment.prices 5928) pk5928.result = true := by decide +kernel
theorem ok5928 : Done EdenMoment.prices 5928 := ⟨Bundle0741.v0,pk5928,check5928⟩

private noncomputable def pk5929 : Packet EdenMoment.prices 5929 Bundle0741.v1 :=
  witness% EdenMoment.prices 5929 Zone741.valid1 Bundle0741.v1
private theorem check5929 : test 5929 Bundle0741.v1 (EdenMoment.prices 5929) pk5929.result = true := by decide +kernel
theorem ok5929 : Done EdenMoment.prices 5929 := ⟨Bundle0741.v1,pk5929,check5929⟩

private noncomputable def pk5930 : Packet EdenMoment.prices 5930 Bundle0741.v2 :=
  witness% EdenMoment.prices 5930 Zone741.valid2 Bundle0741.v2
private theorem check5930 : test 5930 Bundle0741.v2 (EdenMoment.prices 5930) pk5930.result = true := by decide +kernel
theorem ok5930 : Done EdenMoment.prices 5930 := ⟨Bundle0741.v2,pk5930,check5930⟩

private noncomputable def pk5931 : Packet EdenMoment.prices 5931 Bundle0741.v3 :=
  witness% EdenMoment.prices 5931 Zone741.valid3 Bundle0741.v3
private theorem check5931 : test 5931 Bundle0741.v3 (EdenMoment.prices 5931) pk5931.result = true := by decide +kernel
theorem ok5931 : Done EdenMoment.prices 5931 := ⟨Bundle0741.v3,pk5931,check5931⟩
theorem ready : Complete prices 5928 5932 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5928) (EdenMoment.single ok5929)) (EdenMoment.merge (EdenMoment.single ok5930) (EdenMoment.single ok5931)))
end TiltSeg1482
#print axioms TiltSeg1482.ready
