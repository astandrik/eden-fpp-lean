import TiltDB
import TiltImport
import Zone0741
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1483

private noncomputable def pk5932 : Packet EdenMoment.prices 5932 Bundle0741.v4 :=
  witness% EdenMoment.prices 5932 Zone741.valid4 Bundle0741.v4
private theorem check5932 : test 5932 Bundle0741.v4 (EdenMoment.prices 5932) pk5932.result = true := by decide +kernel
theorem ok5932 : Done EdenMoment.prices 5932 := ⟨Bundle0741.v4,pk5932,check5932⟩

private noncomputable def pk5933 : Packet EdenMoment.prices 5933 Bundle0741.v5 :=
  witness% EdenMoment.prices 5933 Zone741.valid5 Bundle0741.v5
private theorem check5933 : test 5933 Bundle0741.v5 (EdenMoment.prices 5933) pk5933.result = true := by decide +kernel
theorem ok5933 : Done EdenMoment.prices 5933 := ⟨Bundle0741.v5,pk5933,check5933⟩

private noncomputable def pk5934 : Packet EdenMoment.prices 5934 Bundle0741.v6 :=
  witness% EdenMoment.prices 5934 Zone741.valid6 Bundle0741.v6
private theorem check5934 : test 5934 Bundle0741.v6 (EdenMoment.prices 5934) pk5934.result = true := by decide +kernel
theorem ok5934 : Done EdenMoment.prices 5934 := ⟨Bundle0741.v6,pk5934,check5934⟩

private noncomputable def pk5935 : Packet EdenMoment.prices 5935 Bundle0741.v7 :=
  witness% EdenMoment.prices 5935 Zone741.valid7 Bundle0741.v7
private theorem check5935 : test 5935 Bundle0741.v7 (EdenMoment.prices 5935) pk5935.result = true := by decide +kernel
theorem ok5935 : Done EdenMoment.prices 5935 := ⟨Bundle0741.v7,pk5935,check5935⟩
theorem ready : Complete prices 5932 5936 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5932) (EdenMoment.single ok5933)) (EdenMoment.merge (EdenMoment.single ok5934) (EdenMoment.single ok5935)))
end TiltSeg1483
#print axioms TiltSeg1483.ready
