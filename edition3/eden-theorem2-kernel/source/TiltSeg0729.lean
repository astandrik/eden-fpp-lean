import TiltDB
import TiltImport
import Zone0364
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0729

private noncomputable def pk2916 : Packet EdenMoment.prices 2916 Bundle0364.v4 :=
  witness% EdenMoment.prices 2916 Zone364.valid4 Bundle0364.v4
private theorem check2916 : test 2916 Bundle0364.v4 (EdenMoment.prices 2916) pk2916.result = true := by decide +kernel
theorem ok2916 : Done EdenMoment.prices 2916 := ⟨Bundle0364.v4,pk2916,check2916⟩

private noncomputable def pk2917 : Packet EdenMoment.prices 2917 Bundle0364.v5 :=
  witness% EdenMoment.prices 2917 Zone364.valid5 Bundle0364.v5
private theorem check2917 : test 2917 Bundle0364.v5 (EdenMoment.prices 2917) pk2917.result = true := by decide +kernel
theorem ok2917 : Done EdenMoment.prices 2917 := ⟨Bundle0364.v5,pk2917,check2917⟩

private noncomputable def pk2918 : Packet EdenMoment.prices 2918 Bundle0364.v6 :=
  witness% EdenMoment.prices 2918 Zone364.valid6 Bundle0364.v6
private theorem check2918 : test 2918 Bundle0364.v6 (EdenMoment.prices 2918) pk2918.result = true := by decide +kernel
theorem ok2918 : Done EdenMoment.prices 2918 := ⟨Bundle0364.v6,pk2918,check2918⟩

private noncomputable def pk2919 : Packet EdenMoment.prices 2919 Bundle0364.v7 :=
  witness% EdenMoment.prices 2919 Zone364.valid7 Bundle0364.v7
private theorem check2919 : test 2919 Bundle0364.v7 (EdenMoment.prices 2919) pk2919.result = true := by decide +kernel
theorem ok2919 : Done EdenMoment.prices 2919 := ⟨Bundle0364.v7,pk2919,check2919⟩
theorem ready : Complete prices 2916 2920 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2916) (EdenMoment.single ok2917)) (EdenMoment.merge (EdenMoment.single ok2918) (EdenMoment.single ok2919)))
end TiltSeg0729
#print axioms TiltSeg0729.ready
