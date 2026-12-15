import TiltDB
import TiltImport
import Zone0627
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1255

private noncomputable def pk5020 : Packet EdenMoment.prices 5020 Bundle0627.v4 :=
  witness% EdenMoment.prices 5020 Zone627.valid4 Bundle0627.v4
private theorem check5020 : test 5020 Bundle0627.v4 (EdenMoment.prices 5020) pk5020.result = true := by decide +kernel
theorem ok5020 : Done EdenMoment.prices 5020 := ⟨Bundle0627.v4,pk5020,check5020⟩

private noncomputable def pk5021 : Packet EdenMoment.prices 5021 Bundle0627.v5 :=
  witness% EdenMoment.prices 5021 Zone627.valid5 Bundle0627.v5
private theorem check5021 : test 5021 Bundle0627.v5 (EdenMoment.prices 5021) pk5021.result = true := by decide +kernel
theorem ok5021 : Done EdenMoment.prices 5021 := ⟨Bundle0627.v5,pk5021,check5021⟩

private noncomputable def pk5022 : Packet EdenMoment.prices 5022 Bundle0627.v6 :=
  witness% EdenMoment.prices 5022 Zone627.valid6 Bundle0627.v6
private theorem check5022 : test 5022 Bundle0627.v6 (EdenMoment.prices 5022) pk5022.result = true := by decide +kernel
theorem ok5022 : Done EdenMoment.prices 5022 := ⟨Bundle0627.v6,pk5022,check5022⟩

private noncomputable def pk5023 : Packet EdenMoment.prices 5023 Bundle0627.v7 :=
  witness% EdenMoment.prices 5023 Zone627.valid7 Bundle0627.v7
private theorem check5023 : test 5023 Bundle0627.v7 (EdenMoment.prices 5023) pk5023.result = true := by decide +kernel
theorem ok5023 : Done EdenMoment.prices 5023 := ⟨Bundle0627.v7,pk5023,check5023⟩
theorem ready : Complete prices 5020 5024 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5020) (EdenMoment.single ok5021)) (EdenMoment.merge (EdenMoment.single ok5022) (EdenMoment.single ok5023)))
end TiltSeg1255
#print axioms TiltSeg1255.ready
