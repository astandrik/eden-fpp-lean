import TiltDB
import TiltImport
import Zone0095
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0191

private noncomputable def pk764 : Packet EdenMoment.prices 764 Bundle0095.v4 :=
  witness% EdenMoment.prices 764 Zone95.valid4 Bundle0095.v4
private theorem check764 : test 764 Bundle0095.v4 (EdenMoment.prices 764) pk764.result = true := by decide +kernel
theorem ok764 : Done EdenMoment.prices 764 := ⟨Bundle0095.v4,pk764,check764⟩

private noncomputable def pk765 : Packet EdenMoment.prices 765 Bundle0095.v5 :=
  witness% EdenMoment.prices 765 Zone95.valid5 Bundle0095.v5
private theorem check765 : test 765 Bundle0095.v5 (EdenMoment.prices 765) pk765.result = true := by decide +kernel
theorem ok765 : Done EdenMoment.prices 765 := ⟨Bundle0095.v5,pk765,check765⟩

private noncomputable def pk766 : Packet EdenMoment.prices 766 Bundle0095.v6 :=
  witness% EdenMoment.prices 766 Zone95.valid6 Bundle0095.v6
private theorem check766 : test 766 Bundle0095.v6 (EdenMoment.prices 766) pk766.result = true := by decide +kernel
theorem ok766 : Done EdenMoment.prices 766 := ⟨Bundle0095.v6,pk766,check766⟩

private noncomputable def pk767 : Packet EdenMoment.prices 767 Bundle0095.v7 :=
  witness% EdenMoment.prices 767 Zone95.valid7 Bundle0095.v7
private theorem check767 : test 767 Bundle0095.v7 (EdenMoment.prices 767) pk767.result = true := by decide +kernel
theorem ok767 : Done EdenMoment.prices 767 := ⟨Bundle0095.v7,pk767,check767⟩
theorem ready : Complete prices 764 768 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok764) (EdenMoment.single ok765)) (EdenMoment.merge (EdenMoment.single ok766) (EdenMoment.single ok767)))
end TiltSeg0191
#print axioms TiltSeg0191.ready
