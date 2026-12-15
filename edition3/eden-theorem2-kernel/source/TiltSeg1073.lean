import TiltDB
import TiltImport
import Zone0536
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1073

private noncomputable def pk4292 : Packet EdenMoment.prices 4292 Bundle0536.v4 :=
  witness% EdenMoment.prices 4292 Zone536.valid4 Bundle0536.v4
private theorem check4292 : test 4292 Bundle0536.v4 (EdenMoment.prices 4292) pk4292.result = true := by decide +kernel
theorem ok4292 : Done EdenMoment.prices 4292 := ⟨Bundle0536.v4,pk4292,check4292⟩

private noncomputable def pk4293 : Packet EdenMoment.prices 4293 Bundle0536.v5 :=
  witness% EdenMoment.prices 4293 Zone536.valid5 Bundle0536.v5
private theorem check4293 : test 4293 Bundle0536.v5 (EdenMoment.prices 4293) pk4293.result = true := by decide +kernel
theorem ok4293 : Done EdenMoment.prices 4293 := ⟨Bundle0536.v5,pk4293,check4293⟩

private noncomputable def pk4294 : Packet EdenMoment.prices 4294 Bundle0536.v6 :=
  witness% EdenMoment.prices 4294 Zone536.valid6 Bundle0536.v6
private theorem check4294 : test 4294 Bundle0536.v6 (EdenMoment.prices 4294) pk4294.result = true := by decide +kernel
theorem ok4294 : Done EdenMoment.prices 4294 := ⟨Bundle0536.v6,pk4294,check4294⟩

private noncomputable def pk4295 : Packet EdenMoment.prices 4295 Bundle0536.v7 :=
  witness% EdenMoment.prices 4295 Zone536.valid7 Bundle0536.v7
private theorem check4295 : test 4295 Bundle0536.v7 (EdenMoment.prices 4295) pk4295.result = true := by decide +kernel
theorem ok4295 : Done EdenMoment.prices 4295 := ⟨Bundle0536.v7,pk4295,check4295⟩
theorem ready : Complete prices 4292 4296 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4292) (EdenMoment.single ok4293)) (EdenMoment.merge (EdenMoment.single ok4294) (EdenMoment.single ok4295)))
end TiltSeg1073
#print axioms TiltSeg1073.ready
