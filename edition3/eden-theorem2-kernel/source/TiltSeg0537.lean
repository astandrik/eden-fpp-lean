import TiltDB
import TiltImport
import Zone0268
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0537

private noncomputable def pk2148 : Packet EdenMoment.prices 2148 Bundle0268.v4 :=
  witness% EdenMoment.prices 2148 Zone268.valid4 Bundle0268.v4
private theorem check2148 : test 2148 Bundle0268.v4 (EdenMoment.prices 2148) pk2148.result = true := by decide +kernel
theorem ok2148 : Done EdenMoment.prices 2148 := ⟨Bundle0268.v4,pk2148,check2148⟩

private noncomputable def pk2149 : Packet EdenMoment.prices 2149 Bundle0268.v5 :=
  witness% EdenMoment.prices 2149 Zone268.valid5 Bundle0268.v5
private theorem check2149 : test 2149 Bundle0268.v5 (EdenMoment.prices 2149) pk2149.result = true := by decide +kernel
theorem ok2149 : Done EdenMoment.prices 2149 := ⟨Bundle0268.v5,pk2149,check2149⟩

private noncomputable def pk2150 : Packet EdenMoment.prices 2150 Bundle0268.v6 :=
  witness% EdenMoment.prices 2150 Zone268.valid6 Bundle0268.v6
private theorem check2150 : test 2150 Bundle0268.v6 (EdenMoment.prices 2150) pk2150.result = true := by decide +kernel
theorem ok2150 : Done EdenMoment.prices 2150 := ⟨Bundle0268.v6,pk2150,check2150⟩

private noncomputable def pk2151 : Packet EdenMoment.prices 2151 Bundle0268.v7 :=
  witness% EdenMoment.prices 2151 Zone268.valid7 Bundle0268.v7
private theorem check2151 : test 2151 Bundle0268.v7 (EdenMoment.prices 2151) pk2151.result = true := by decide +kernel
theorem ok2151 : Done EdenMoment.prices 2151 := ⟨Bundle0268.v7,pk2151,check2151⟩
theorem ready : Complete prices 2148 2152 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2148) (EdenMoment.single ok2149)) (EdenMoment.merge (EdenMoment.single ok2150) (EdenMoment.single ok2151)))
end TiltSeg0537
#print axioms TiltSeg0537.ready
