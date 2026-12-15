import TiltDB
import TiltImport
import Zone0616
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1233

private noncomputable def pk4932 : Packet EdenMoment.prices 4932 Bundle0616.v4 :=
  witness% EdenMoment.prices 4932 Zone616.valid4 Bundle0616.v4
private theorem check4932 : test 4932 Bundle0616.v4 (EdenMoment.prices 4932) pk4932.result = true := by decide +kernel
theorem ok4932 : Done EdenMoment.prices 4932 := ⟨Bundle0616.v4,pk4932,check4932⟩

private noncomputable def pk4933 : Packet EdenMoment.prices 4933 Bundle0616.v5 :=
  witness% EdenMoment.prices 4933 Zone616.valid5 Bundle0616.v5
private theorem check4933 : test 4933 Bundle0616.v5 (EdenMoment.prices 4933) pk4933.result = true := by decide +kernel
theorem ok4933 : Done EdenMoment.prices 4933 := ⟨Bundle0616.v5,pk4933,check4933⟩

private noncomputable def pk4934 : Packet EdenMoment.prices 4934 Bundle0616.v6 :=
  witness% EdenMoment.prices 4934 Zone616.valid6 Bundle0616.v6
private theorem check4934 : test 4934 Bundle0616.v6 (EdenMoment.prices 4934) pk4934.result = true := by decide +kernel
theorem ok4934 : Done EdenMoment.prices 4934 := ⟨Bundle0616.v6,pk4934,check4934⟩

private noncomputable def pk4935 : Packet EdenMoment.prices 4935 Bundle0616.v7 :=
  witness% EdenMoment.prices 4935 Zone616.valid7 Bundle0616.v7
private theorem check4935 : test 4935 Bundle0616.v7 (EdenMoment.prices 4935) pk4935.result = true := by decide +kernel
theorem ok4935 : Done EdenMoment.prices 4935 := ⟨Bundle0616.v7,pk4935,check4935⟩
theorem ready : Complete prices 4932 4936 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4932) (EdenMoment.single ok4933)) (EdenMoment.merge (EdenMoment.single ok4934) (EdenMoment.single ok4935)))
end TiltSeg1233
#print axioms TiltSeg1233.ready
