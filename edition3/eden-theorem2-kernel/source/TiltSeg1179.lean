import TiltDB
import TiltImport
import Zone0589
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1179

private noncomputable def pk4716 : Packet EdenMoment.prices 4716 Bundle0589.v4 :=
  witness% EdenMoment.prices 4716 Zone589.valid4 Bundle0589.v4
private theorem check4716 : test 4716 Bundle0589.v4 (EdenMoment.prices 4716) pk4716.result = true := by decide +kernel
theorem ok4716 : Done EdenMoment.prices 4716 := ⟨Bundle0589.v4,pk4716,check4716⟩

private noncomputable def pk4717 : Packet EdenMoment.prices 4717 Bundle0589.v5 :=
  witness% EdenMoment.prices 4717 Zone589.valid5 Bundle0589.v5
private theorem check4717 : test 4717 Bundle0589.v5 (EdenMoment.prices 4717) pk4717.result = true := by decide +kernel
theorem ok4717 : Done EdenMoment.prices 4717 := ⟨Bundle0589.v5,pk4717,check4717⟩

private noncomputable def pk4718 : Packet EdenMoment.prices 4718 Bundle0589.v6 :=
  witness% EdenMoment.prices 4718 Zone589.valid6 Bundle0589.v6
private theorem check4718 : test 4718 Bundle0589.v6 (EdenMoment.prices 4718) pk4718.result = true := by decide +kernel
theorem ok4718 : Done EdenMoment.prices 4718 := ⟨Bundle0589.v6,pk4718,check4718⟩

private noncomputable def pk4719 : Packet EdenMoment.prices 4719 Bundle0589.v7 :=
  witness% EdenMoment.prices 4719 Zone589.valid7 Bundle0589.v7
private theorem check4719 : test 4719 Bundle0589.v7 (EdenMoment.prices 4719) pk4719.result = true := by decide +kernel
theorem ok4719 : Done EdenMoment.prices 4719 := ⟨Bundle0589.v7,pk4719,check4719⟩
theorem ready : Complete prices 4716 4720 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4716) (EdenMoment.single ok4717)) (EdenMoment.merge (EdenMoment.single ok4718) (EdenMoment.single ok4719)))
end TiltSeg1179
#print axioms TiltSeg1179.ready
