import TiltDB
import TiltImport
import Zone0107
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0215

private noncomputable def pk860 : Packet EdenMoment.prices 860 Bundle0107.v4 :=
  witness% EdenMoment.prices 860 Zone107.valid4 Bundle0107.v4
private theorem check860 : test 860 Bundle0107.v4 (EdenMoment.prices 860) pk860.result = true := by decide +kernel
theorem ok860 : Done EdenMoment.prices 860 := ⟨Bundle0107.v4,pk860,check860⟩

private noncomputable def pk861 : Packet EdenMoment.prices 861 Bundle0107.v5 :=
  witness% EdenMoment.prices 861 Zone107.valid5 Bundle0107.v5
private theorem check861 : test 861 Bundle0107.v5 (EdenMoment.prices 861) pk861.result = true := by decide +kernel
theorem ok861 : Done EdenMoment.prices 861 := ⟨Bundle0107.v5,pk861,check861⟩

private noncomputable def pk862 : Packet EdenMoment.prices 862 Bundle0107.v6 :=
  witness% EdenMoment.prices 862 Zone107.valid6 Bundle0107.v6
private theorem check862 : test 862 Bundle0107.v6 (EdenMoment.prices 862) pk862.result = true := by decide +kernel
theorem ok862 : Done EdenMoment.prices 862 := ⟨Bundle0107.v6,pk862,check862⟩

private noncomputable def pk863 : Packet EdenMoment.prices 863 Bundle0107.v7 :=
  witness% EdenMoment.prices 863 Zone107.valid7 Bundle0107.v7
private theorem check863 : test 863 Bundle0107.v7 (EdenMoment.prices 863) pk863.result = true := by decide +kernel
theorem ok863 : Done EdenMoment.prices 863 := ⟨Bundle0107.v7,pk863,check863⟩
theorem ready : Complete prices 860 864 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok860) (EdenMoment.single ok861)) (EdenMoment.merge (EdenMoment.single ok862) (EdenMoment.single ok863)))
end TiltSeg0215
#print axioms TiltSeg0215.ready
