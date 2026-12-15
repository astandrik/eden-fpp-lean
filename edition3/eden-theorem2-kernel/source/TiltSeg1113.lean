import TiltDB
import TiltImport
import Zone0556
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1113

private noncomputable def pk4452 : Packet EdenMoment.prices 4452 Bundle0556.v4 :=
  witness% EdenMoment.prices 4452 Zone556.valid4 Bundle0556.v4
private theorem check4452 : test 4452 Bundle0556.v4 (EdenMoment.prices 4452) pk4452.result = true := by decide +kernel
theorem ok4452 : Done EdenMoment.prices 4452 := ⟨Bundle0556.v4,pk4452,check4452⟩

private noncomputable def pk4453 : Packet EdenMoment.prices 4453 Bundle0556.v5 :=
  witness% EdenMoment.prices 4453 Zone556.valid5 Bundle0556.v5
private theorem check4453 : test 4453 Bundle0556.v5 (EdenMoment.prices 4453) pk4453.result = true := by decide +kernel
theorem ok4453 : Done EdenMoment.prices 4453 := ⟨Bundle0556.v5,pk4453,check4453⟩

private noncomputable def pk4454 : Packet EdenMoment.prices 4454 Bundle0556.v6 :=
  witness% EdenMoment.prices 4454 Zone556.valid6 Bundle0556.v6
private theorem check4454 : test 4454 Bundle0556.v6 (EdenMoment.prices 4454) pk4454.result = true := by decide +kernel
theorem ok4454 : Done EdenMoment.prices 4454 := ⟨Bundle0556.v6,pk4454,check4454⟩

private noncomputable def pk4455 : Packet EdenMoment.prices 4455 Bundle0556.v7 :=
  witness% EdenMoment.prices 4455 Zone556.valid7 Bundle0556.v7
private theorem check4455 : test 4455 Bundle0556.v7 (EdenMoment.prices 4455) pk4455.result = true := by decide +kernel
theorem ok4455 : Done EdenMoment.prices 4455 := ⟨Bundle0556.v7,pk4455,check4455⟩
theorem ready : Complete prices 4452 4456 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4452) (EdenMoment.single ok4453)) (EdenMoment.merge (EdenMoment.single ok4454) (EdenMoment.single ok4455)))
end TiltSeg1113
#print axioms TiltSeg1113.ready
