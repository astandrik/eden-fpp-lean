import TiltDB
import TiltImport
import Zone0614
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1229

private noncomputable def pk4916 : Packet EdenMoment.prices 4916 Bundle0614.v4 :=
  witness% EdenMoment.prices 4916 Zone614.valid4 Bundle0614.v4
private theorem check4916 : test 4916 Bundle0614.v4 (EdenMoment.prices 4916) pk4916.result = true := by decide +kernel
theorem ok4916 : Done EdenMoment.prices 4916 := ⟨Bundle0614.v4,pk4916,check4916⟩

private noncomputable def pk4917 : Packet EdenMoment.prices 4917 Bundle0614.v5 :=
  witness% EdenMoment.prices 4917 Zone614.valid5 Bundle0614.v5
private theorem check4917 : test 4917 Bundle0614.v5 (EdenMoment.prices 4917) pk4917.result = true := by decide +kernel
theorem ok4917 : Done EdenMoment.prices 4917 := ⟨Bundle0614.v5,pk4917,check4917⟩

private noncomputable def pk4918 : Packet EdenMoment.prices 4918 Bundle0614.v6 :=
  witness% EdenMoment.prices 4918 Zone614.valid6 Bundle0614.v6
private theorem check4918 : test 4918 Bundle0614.v6 (EdenMoment.prices 4918) pk4918.result = true := by decide +kernel
theorem ok4918 : Done EdenMoment.prices 4918 := ⟨Bundle0614.v6,pk4918,check4918⟩

private noncomputable def pk4919 : Packet EdenMoment.prices 4919 Bundle0614.v7 :=
  witness% EdenMoment.prices 4919 Zone614.valid7 Bundle0614.v7
private theorem check4919 : test 4919 Bundle0614.v7 (EdenMoment.prices 4919) pk4919.result = true := by decide +kernel
theorem ok4919 : Done EdenMoment.prices 4919 := ⟨Bundle0614.v7,pk4919,check4919⟩
theorem ready : Complete prices 4916 4920 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4916) (EdenMoment.single ok4917)) (EdenMoment.merge (EdenMoment.single ok4918) (EdenMoment.single ok4919)))
end TiltSeg1229
#print axioms TiltSeg1229.ready
