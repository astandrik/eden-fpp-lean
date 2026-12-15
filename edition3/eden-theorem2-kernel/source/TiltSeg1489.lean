import TiltDB
import TiltImport
import Zone0744
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1489

private noncomputable def pk5956 : Packet EdenMoment.prices 5956 Bundle0744.v4 :=
  witness% EdenMoment.prices 5956 Zone744.valid4 Bundle0744.v4
private theorem check5956 : test 5956 Bundle0744.v4 (EdenMoment.prices 5956) pk5956.result = true := by decide +kernel
theorem ok5956 : Done EdenMoment.prices 5956 := ⟨Bundle0744.v4,pk5956,check5956⟩

private noncomputable def pk5957 : Packet EdenMoment.prices 5957 Bundle0744.v5 :=
  witness% EdenMoment.prices 5957 Zone744.valid5 Bundle0744.v5
private theorem check5957 : test 5957 Bundle0744.v5 (EdenMoment.prices 5957) pk5957.result = true := by decide +kernel
theorem ok5957 : Done EdenMoment.prices 5957 := ⟨Bundle0744.v5,pk5957,check5957⟩

private noncomputable def pk5958 : Packet EdenMoment.prices 5958 Bundle0744.v6 :=
  witness% EdenMoment.prices 5958 Zone744.valid6 Bundle0744.v6
private theorem check5958 : test 5958 Bundle0744.v6 (EdenMoment.prices 5958) pk5958.result = true := by decide +kernel
theorem ok5958 : Done EdenMoment.prices 5958 := ⟨Bundle0744.v6,pk5958,check5958⟩

private noncomputable def pk5959 : Packet EdenMoment.prices 5959 Bundle0744.v7 :=
  witness% EdenMoment.prices 5959 Zone744.valid7 Bundle0744.v7
private theorem check5959 : test 5959 Bundle0744.v7 (EdenMoment.prices 5959) pk5959.result = true := by decide +kernel
theorem ok5959 : Done EdenMoment.prices 5959 := ⟨Bundle0744.v7,pk5959,check5959⟩
theorem ready : Complete prices 5956 5960 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5956) (EdenMoment.single ok5957)) (EdenMoment.merge (EdenMoment.single ok5958) (EdenMoment.single ok5959)))
end TiltSeg1489
#print axioms TiltSeg1489.ready
