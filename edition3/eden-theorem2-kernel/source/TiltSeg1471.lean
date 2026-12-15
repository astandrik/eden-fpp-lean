import TiltDB
import TiltImport
import Zone0735
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1471

private noncomputable def pk5884 : Packet EdenMoment.prices 5884 Bundle0735.v4 :=
  witness% EdenMoment.prices 5884 Zone735.valid4 Bundle0735.v4
private theorem check5884 : test 5884 Bundle0735.v4 (EdenMoment.prices 5884) pk5884.result = true := by decide +kernel
theorem ok5884 : Done EdenMoment.prices 5884 := ⟨Bundle0735.v4,pk5884,check5884⟩

private noncomputable def pk5885 : Packet EdenMoment.prices 5885 Bundle0735.v5 :=
  witness% EdenMoment.prices 5885 Zone735.valid5 Bundle0735.v5
private theorem check5885 : test 5885 Bundle0735.v5 (EdenMoment.prices 5885) pk5885.result = true := by decide +kernel
theorem ok5885 : Done EdenMoment.prices 5885 := ⟨Bundle0735.v5,pk5885,check5885⟩

private noncomputable def pk5886 : Packet EdenMoment.prices 5886 Bundle0735.v6 :=
  witness% EdenMoment.prices 5886 Zone735.valid6 Bundle0735.v6
private theorem check5886 : test 5886 Bundle0735.v6 (EdenMoment.prices 5886) pk5886.result = true := by decide +kernel
theorem ok5886 : Done EdenMoment.prices 5886 := ⟨Bundle0735.v6,pk5886,check5886⟩

private noncomputable def pk5887 : Packet EdenMoment.prices 5887 Bundle0735.v7 :=
  witness% EdenMoment.prices 5887 Zone735.valid7 Bundle0735.v7
private theorem check5887 : test 5887 Bundle0735.v7 (EdenMoment.prices 5887) pk5887.result = true := by decide +kernel
theorem ok5887 : Done EdenMoment.prices 5887 := ⟨Bundle0735.v7,pk5887,check5887⟩
theorem ready : Complete prices 5884 5888 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5884) (EdenMoment.single ok5885)) (EdenMoment.merge (EdenMoment.single ok5886) (EdenMoment.single ok5887)))
end TiltSeg1471
#print axioms TiltSeg1471.ready
