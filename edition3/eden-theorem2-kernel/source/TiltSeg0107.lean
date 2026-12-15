import TiltDB
import TiltImport
import Zone0053
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0107

private noncomputable def pk428 : Packet EdenMoment.prices 428 Bundle0053.v4 :=
  witness% EdenMoment.prices 428 Zone53.valid4 Bundle0053.v4
private theorem check428 : test 428 Bundle0053.v4 (EdenMoment.prices 428) pk428.result = true := by decide +kernel
theorem ok428 : Done EdenMoment.prices 428 := ⟨Bundle0053.v4,pk428,check428⟩

private noncomputable def pk429 : Packet EdenMoment.prices 429 Bundle0053.v5 :=
  witness% EdenMoment.prices 429 Zone53.valid5 Bundle0053.v5
private theorem check429 : test 429 Bundle0053.v5 (EdenMoment.prices 429) pk429.result = true := by decide +kernel
theorem ok429 : Done EdenMoment.prices 429 := ⟨Bundle0053.v5,pk429,check429⟩

private noncomputable def pk430 : Packet EdenMoment.prices 430 Bundle0053.v6 :=
  witness% EdenMoment.prices 430 Zone53.valid6 Bundle0053.v6
private theorem check430 : test 430 Bundle0053.v6 (EdenMoment.prices 430) pk430.result = true := by decide +kernel
theorem ok430 : Done EdenMoment.prices 430 := ⟨Bundle0053.v6,pk430,check430⟩

private noncomputable def pk431 : Packet EdenMoment.prices 431 Bundle0053.v7 :=
  witness% EdenMoment.prices 431 Zone53.valid7 Bundle0053.v7
private theorem check431 : test 431 Bundle0053.v7 (EdenMoment.prices 431) pk431.result = true := by decide +kernel
theorem ok431 : Done EdenMoment.prices 431 := ⟨Bundle0053.v7,pk431,check431⟩
theorem ready : Complete prices 428 432 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok428) (EdenMoment.single ok429)) (EdenMoment.merge (EdenMoment.single ok430) (EdenMoment.single ok431)))
end TiltSeg0107
#print axioms TiltSeg0107.ready
