import TiltDB
import TiltImport
import Zone0595
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1191

private noncomputable def pk4764 : Packet EdenMoment.prices 4764 Bundle0595.v4 :=
  witness% EdenMoment.prices 4764 Zone595.valid4 Bundle0595.v4
private theorem check4764 : test 4764 Bundle0595.v4 (EdenMoment.prices 4764) pk4764.result = true := by decide +kernel
theorem ok4764 : Done EdenMoment.prices 4764 := ⟨Bundle0595.v4,pk4764,check4764⟩

private noncomputable def pk4765 : Packet EdenMoment.prices 4765 Bundle0595.v5 :=
  witness% EdenMoment.prices 4765 Zone595.valid5 Bundle0595.v5
private theorem check4765 : test 4765 Bundle0595.v5 (EdenMoment.prices 4765) pk4765.result = true := by decide +kernel
theorem ok4765 : Done EdenMoment.prices 4765 := ⟨Bundle0595.v5,pk4765,check4765⟩

private noncomputable def pk4766 : Packet EdenMoment.prices 4766 Bundle0595.v6 :=
  witness% EdenMoment.prices 4766 Zone595.valid6 Bundle0595.v6
private theorem check4766 : test 4766 Bundle0595.v6 (EdenMoment.prices 4766) pk4766.result = true := by decide +kernel
theorem ok4766 : Done EdenMoment.prices 4766 := ⟨Bundle0595.v6,pk4766,check4766⟩

private noncomputable def pk4767 : Packet EdenMoment.prices 4767 Bundle0595.v7 :=
  witness% EdenMoment.prices 4767 Zone595.valid7 Bundle0595.v7
private theorem check4767 : test 4767 Bundle0595.v7 (EdenMoment.prices 4767) pk4767.result = true := by decide +kernel
theorem ok4767 : Done EdenMoment.prices 4767 := ⟨Bundle0595.v7,pk4767,check4767⟩
theorem ready : Complete prices 4764 4768 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4764) (EdenMoment.single ok4765)) (EdenMoment.merge (EdenMoment.single ok4766) (EdenMoment.single ok4767)))
end TiltSeg1191
#print axioms TiltSeg1191.ready
