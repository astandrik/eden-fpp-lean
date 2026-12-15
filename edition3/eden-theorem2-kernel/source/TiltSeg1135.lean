import TiltDB
import TiltImport
import Zone0567
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1135

private noncomputable def pk4540 : Packet EdenMoment.prices 4540 Bundle0567.v4 :=
  witness% EdenMoment.prices 4540 Zone567.valid4 Bundle0567.v4
private theorem check4540 : test 4540 Bundle0567.v4 (EdenMoment.prices 4540) pk4540.result = true := by decide +kernel
theorem ok4540 : Done EdenMoment.prices 4540 := ⟨Bundle0567.v4,pk4540,check4540⟩

private noncomputable def pk4541 : Packet EdenMoment.prices 4541 Bundle0567.v5 :=
  witness% EdenMoment.prices 4541 Zone567.valid5 Bundle0567.v5
private theorem check4541 : test 4541 Bundle0567.v5 (EdenMoment.prices 4541) pk4541.result = true := by decide +kernel
theorem ok4541 : Done EdenMoment.prices 4541 := ⟨Bundle0567.v5,pk4541,check4541⟩

private noncomputable def pk4542 : Packet EdenMoment.prices 4542 Bundle0567.v6 :=
  witness% EdenMoment.prices 4542 Zone567.valid6 Bundle0567.v6
private theorem check4542 : test 4542 Bundle0567.v6 (EdenMoment.prices 4542) pk4542.result = true := by decide +kernel
theorem ok4542 : Done EdenMoment.prices 4542 := ⟨Bundle0567.v6,pk4542,check4542⟩

private noncomputable def pk4543 : Packet EdenMoment.prices 4543 Bundle0567.v7 :=
  witness% EdenMoment.prices 4543 Zone567.valid7 Bundle0567.v7
private theorem check4543 : test 4543 Bundle0567.v7 (EdenMoment.prices 4543) pk4543.result = true := by decide +kernel
theorem ok4543 : Done EdenMoment.prices 4543 := ⟨Bundle0567.v7,pk4543,check4543⟩
theorem ready : Complete prices 4540 4544 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4540) (EdenMoment.single ok4541)) (EdenMoment.merge (EdenMoment.single ok4542) (EdenMoment.single ok4543)))
end TiltSeg1135
#print axioms TiltSeg1135.ready
