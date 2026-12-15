import TiltDB
import TiltImport
import Zone0116
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0233

private noncomputable def pk932 : Packet EdenMoment.prices 932 Bundle0116.v4 :=
  witness% EdenMoment.prices 932 Zone116.valid4 Bundle0116.v4
private theorem check932 : test 932 Bundle0116.v4 (EdenMoment.prices 932) pk932.result = true := by decide +kernel
theorem ok932 : Done EdenMoment.prices 932 := ⟨Bundle0116.v4,pk932,check932⟩

private noncomputable def pk933 : Packet EdenMoment.prices 933 Bundle0116.v5 :=
  witness% EdenMoment.prices 933 Zone116.valid5 Bundle0116.v5
private theorem check933 : test 933 Bundle0116.v5 (EdenMoment.prices 933) pk933.result = true := by decide +kernel
theorem ok933 : Done EdenMoment.prices 933 := ⟨Bundle0116.v5,pk933,check933⟩

private noncomputable def pk934 : Packet EdenMoment.prices 934 Bundle0116.v6 :=
  witness% EdenMoment.prices 934 Zone116.valid6 Bundle0116.v6
private theorem check934 : test 934 Bundle0116.v6 (EdenMoment.prices 934) pk934.result = true := by decide +kernel
theorem ok934 : Done EdenMoment.prices 934 := ⟨Bundle0116.v6,pk934,check934⟩

private noncomputable def pk935 : Packet EdenMoment.prices 935 Bundle0116.v7 :=
  witness% EdenMoment.prices 935 Zone116.valid7 Bundle0116.v7
private theorem check935 : test 935 Bundle0116.v7 (EdenMoment.prices 935) pk935.result = true := by decide +kernel
theorem ok935 : Done EdenMoment.prices 935 := ⟨Bundle0116.v7,pk935,check935⟩
theorem ready : Complete prices 932 936 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok932) (EdenMoment.single ok933)) (EdenMoment.merge (EdenMoment.single ok934) (EdenMoment.single ok935)))
end TiltSeg0233
#print axioms TiltSeg0233.ready
