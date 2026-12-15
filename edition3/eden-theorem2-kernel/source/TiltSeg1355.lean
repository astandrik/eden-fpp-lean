import TiltDB
import TiltImport
import Zone0677
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1355

private noncomputable def pk5420 : Packet EdenMoment.prices 5420 Bundle0677.v4 :=
  witness% EdenMoment.prices 5420 Zone677.valid4 Bundle0677.v4
private theorem check5420 : test 5420 Bundle0677.v4 (EdenMoment.prices 5420) pk5420.result = true := by decide +kernel
theorem ok5420 : Done EdenMoment.prices 5420 := ⟨Bundle0677.v4,pk5420,check5420⟩

private noncomputable def pk5421 : Packet EdenMoment.prices 5421 Bundle0677.v5 :=
  witness% EdenMoment.prices 5421 Zone677.valid5 Bundle0677.v5
private theorem check5421 : test 5421 Bundle0677.v5 (EdenMoment.prices 5421) pk5421.result = true := by decide +kernel
theorem ok5421 : Done EdenMoment.prices 5421 := ⟨Bundle0677.v5,pk5421,check5421⟩

private noncomputable def pk5422 : Packet EdenMoment.prices 5422 Bundle0677.v6 :=
  witness% EdenMoment.prices 5422 Zone677.valid6 Bundle0677.v6
private theorem check5422 : test 5422 Bundle0677.v6 (EdenMoment.prices 5422) pk5422.result = true := by decide +kernel
theorem ok5422 : Done EdenMoment.prices 5422 := ⟨Bundle0677.v6,pk5422,check5422⟩

private noncomputable def pk5423 : Packet EdenMoment.prices 5423 Bundle0677.v7 :=
  witness% EdenMoment.prices 5423 Zone677.valid7 Bundle0677.v7
private theorem check5423 : test 5423 Bundle0677.v7 (EdenMoment.prices 5423) pk5423.result = true := by decide +kernel
theorem ok5423 : Done EdenMoment.prices 5423 := ⟨Bundle0677.v7,pk5423,check5423⟩
theorem ready : Complete prices 5420 5424 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5420) (EdenMoment.single ok5421)) (EdenMoment.merge (EdenMoment.single ok5422) (EdenMoment.single ok5423)))
end TiltSeg1355
#print axioms TiltSeg1355.ready
