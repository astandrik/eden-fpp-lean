import TiltDB
import TiltImport
import Zone0591
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1183

private noncomputable def pk4732 : Packet EdenMoment.prices 4732 Bundle0591.v4 :=
  witness% EdenMoment.prices 4732 Zone591.valid4 Bundle0591.v4
private theorem check4732 : test 4732 Bundle0591.v4 (EdenMoment.prices 4732) pk4732.result = true := by decide +kernel
theorem ok4732 : Done EdenMoment.prices 4732 := ⟨Bundle0591.v4,pk4732,check4732⟩

private noncomputable def pk4733 : Packet EdenMoment.prices 4733 Bundle0591.v5 :=
  witness% EdenMoment.prices 4733 Zone591.valid5 Bundle0591.v5
private theorem check4733 : test 4733 Bundle0591.v5 (EdenMoment.prices 4733) pk4733.result = true := by decide +kernel
theorem ok4733 : Done EdenMoment.prices 4733 := ⟨Bundle0591.v5,pk4733,check4733⟩

private noncomputable def pk4734 : Packet EdenMoment.prices 4734 Bundle0591.v6 :=
  witness% EdenMoment.prices 4734 Zone591.valid6 Bundle0591.v6
private theorem check4734 : test 4734 Bundle0591.v6 (EdenMoment.prices 4734) pk4734.result = true := by decide +kernel
theorem ok4734 : Done EdenMoment.prices 4734 := ⟨Bundle0591.v6,pk4734,check4734⟩

private noncomputable def pk4735 : Packet EdenMoment.prices 4735 Bundle0591.v7 :=
  witness% EdenMoment.prices 4735 Zone591.valid7 Bundle0591.v7
private theorem check4735 : test 4735 Bundle0591.v7 (EdenMoment.prices 4735) pk4735.result = true := by decide +kernel
theorem ok4735 : Done EdenMoment.prices 4735 := ⟨Bundle0591.v7,pk4735,check4735⟩
theorem ready : Complete prices 4732 4736 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4732) (EdenMoment.single ok4733)) (EdenMoment.merge (EdenMoment.single ok4734) (EdenMoment.single ok4735)))
end TiltSeg1183
#print axioms TiltSeg1183.ready
