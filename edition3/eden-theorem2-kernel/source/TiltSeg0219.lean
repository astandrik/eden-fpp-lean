import TiltDB
import TiltImport
import Zone0109
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0219

private noncomputable def pk876 : Packet EdenMoment.prices 876 Bundle0109.v4 :=
  witness% EdenMoment.prices 876 Zone109.valid4 Bundle0109.v4
private theorem check876 : test 876 Bundle0109.v4 (EdenMoment.prices 876) pk876.result = true := by decide +kernel
theorem ok876 : Done EdenMoment.prices 876 := ⟨Bundle0109.v4,pk876,check876⟩

private noncomputable def pk877 : Packet EdenMoment.prices 877 Bundle0109.v5 :=
  witness% EdenMoment.prices 877 Zone109.valid5 Bundle0109.v5
private theorem check877 : test 877 Bundle0109.v5 (EdenMoment.prices 877) pk877.result = true := by decide +kernel
theorem ok877 : Done EdenMoment.prices 877 := ⟨Bundle0109.v5,pk877,check877⟩

private noncomputable def pk878 : Packet EdenMoment.prices 878 Bundle0109.v6 :=
  witness% EdenMoment.prices 878 Zone109.valid6 Bundle0109.v6
private theorem check878 : test 878 Bundle0109.v6 (EdenMoment.prices 878) pk878.result = true := by decide +kernel
theorem ok878 : Done EdenMoment.prices 878 := ⟨Bundle0109.v6,pk878,check878⟩

private noncomputable def pk879 : Packet EdenMoment.prices 879 Bundle0109.v7 :=
  witness% EdenMoment.prices 879 Zone109.valid7 Bundle0109.v7
private theorem check879 : test 879 Bundle0109.v7 (EdenMoment.prices 879) pk879.result = true := by decide +kernel
theorem ok879 : Done EdenMoment.prices 879 := ⟨Bundle0109.v7,pk879,check879⟩
theorem ready : Complete prices 876 880 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok876) (EdenMoment.single ok877)) (EdenMoment.merge (EdenMoment.single ok878) (EdenMoment.single ok879)))
end TiltSeg0219
#print axioms TiltSeg0219.ready
