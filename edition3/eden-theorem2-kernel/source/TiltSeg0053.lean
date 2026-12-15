import TiltDB
import TiltImport
import Zone0026
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0053

private noncomputable def pk212 : Packet EdenMoment.prices 212 Bundle0026.v4 :=
  witness% EdenMoment.prices 212 Zone26.valid4 Bundle0026.v4
private theorem check212 : test 212 Bundle0026.v4 (EdenMoment.prices 212) pk212.result = true := by decide +kernel
theorem ok212 : Done EdenMoment.prices 212 := ⟨Bundle0026.v4,pk212,check212⟩

private noncomputable def pk213 : Packet EdenMoment.prices 213 Bundle0026.v5 :=
  witness% EdenMoment.prices 213 Zone26.valid5 Bundle0026.v5
private theorem check213 : test 213 Bundle0026.v5 (EdenMoment.prices 213) pk213.result = true := by decide +kernel
theorem ok213 : Done EdenMoment.prices 213 := ⟨Bundle0026.v5,pk213,check213⟩

private noncomputable def pk214 : Packet EdenMoment.prices 214 Bundle0026.v6 :=
  witness% EdenMoment.prices 214 Zone26.valid6 Bundle0026.v6
private theorem check214 : test 214 Bundle0026.v6 (EdenMoment.prices 214) pk214.result = true := by decide +kernel
theorem ok214 : Done EdenMoment.prices 214 := ⟨Bundle0026.v6,pk214,check214⟩

private noncomputable def pk215 : Packet EdenMoment.prices 215 Bundle0026.v7 :=
  witness% EdenMoment.prices 215 Zone26.valid7 Bundle0026.v7
private theorem check215 : test 215 Bundle0026.v7 (EdenMoment.prices 215) pk215.result = true := by decide +kernel
theorem ok215 : Done EdenMoment.prices 215 := ⟨Bundle0026.v7,pk215,check215⟩
theorem ready : Complete prices 212 216 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok212) (EdenMoment.single ok213)) (EdenMoment.merge (EdenMoment.single ok214) (EdenMoment.single ok215)))
end TiltSeg0053
#print axioms TiltSeg0053.ready
