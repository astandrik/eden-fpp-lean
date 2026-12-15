import TiltDB
import TiltImport
import Zone0357
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0715

private noncomputable def pk2860 : Packet EdenMoment.prices 2860 Bundle0357.v4 :=
  witness% EdenMoment.prices 2860 Zone357.valid4 Bundle0357.v4
private theorem check2860 : test 2860 Bundle0357.v4 (EdenMoment.prices 2860) pk2860.result = true := by decide +kernel
theorem ok2860 : Done EdenMoment.prices 2860 := ⟨Bundle0357.v4,pk2860,check2860⟩

private noncomputable def pk2861 : Packet EdenMoment.prices 2861 Bundle0357.v5 :=
  witness% EdenMoment.prices 2861 Zone357.valid5 Bundle0357.v5
private theorem check2861 : test 2861 Bundle0357.v5 (EdenMoment.prices 2861) pk2861.result = true := by decide +kernel
theorem ok2861 : Done EdenMoment.prices 2861 := ⟨Bundle0357.v5,pk2861,check2861⟩

private noncomputable def pk2862 : Packet EdenMoment.prices 2862 Bundle0357.v6 :=
  witness% EdenMoment.prices 2862 Zone357.valid6 Bundle0357.v6
private theorem check2862 : test 2862 Bundle0357.v6 (EdenMoment.prices 2862) pk2862.result = true := by decide +kernel
theorem ok2862 : Done EdenMoment.prices 2862 := ⟨Bundle0357.v6,pk2862,check2862⟩

private noncomputable def pk2863 : Packet EdenMoment.prices 2863 Bundle0357.v7 :=
  witness% EdenMoment.prices 2863 Zone357.valid7 Bundle0357.v7
private theorem check2863 : test 2863 Bundle0357.v7 (EdenMoment.prices 2863) pk2863.result = true := by decide +kernel
theorem ok2863 : Done EdenMoment.prices 2863 := ⟨Bundle0357.v7,pk2863,check2863⟩
theorem ready : Complete prices 2860 2864 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2860) (EdenMoment.single ok2861)) (EdenMoment.merge (EdenMoment.single ok2862) (EdenMoment.single ok2863)))
end TiltSeg0715
#print axioms TiltSeg0715.ready
