import TiltDB
import TiltImport
import Zone0623
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1247

private noncomputable def pk4988 : Packet EdenMoment.prices 4988 Bundle0623.v4 :=
  witness% EdenMoment.prices 4988 Zone623.valid4 Bundle0623.v4
private theorem check4988 : test 4988 Bundle0623.v4 (EdenMoment.prices 4988) pk4988.result = true := by decide +kernel
theorem ok4988 : Done EdenMoment.prices 4988 := ⟨Bundle0623.v4,pk4988,check4988⟩

private noncomputable def pk4989 : Packet EdenMoment.prices 4989 Bundle0623.v5 :=
  witness% EdenMoment.prices 4989 Zone623.valid5 Bundle0623.v5
private theorem check4989 : test 4989 Bundle0623.v5 (EdenMoment.prices 4989) pk4989.result = true := by decide +kernel
theorem ok4989 : Done EdenMoment.prices 4989 := ⟨Bundle0623.v5,pk4989,check4989⟩

private noncomputable def pk4990 : Packet EdenMoment.prices 4990 Bundle0623.v6 :=
  witness% EdenMoment.prices 4990 Zone623.valid6 Bundle0623.v6
private theorem check4990 : test 4990 Bundle0623.v6 (EdenMoment.prices 4990) pk4990.result = true := by decide +kernel
theorem ok4990 : Done EdenMoment.prices 4990 := ⟨Bundle0623.v6,pk4990,check4990⟩

private noncomputable def pk4991 : Packet EdenMoment.prices 4991 Bundle0623.v7 :=
  witness% EdenMoment.prices 4991 Zone623.valid7 Bundle0623.v7
private theorem check4991 : test 4991 Bundle0623.v7 (EdenMoment.prices 4991) pk4991.result = true := by decide +kernel
theorem ok4991 : Done EdenMoment.prices 4991 := ⟨Bundle0623.v7,pk4991,check4991⟩
theorem ready : Complete prices 4988 4992 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4988) (EdenMoment.single ok4989)) (EdenMoment.merge (EdenMoment.single ok4990) (EdenMoment.single ok4991)))
end TiltSeg1247
#print axioms TiltSeg1247.ready
