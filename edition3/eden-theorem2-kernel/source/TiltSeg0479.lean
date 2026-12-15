import TiltDB
import TiltImport
import Zone0239
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0479

private noncomputable def pk1916 : Packet EdenMoment.prices 1916 Bundle0239.v4 :=
  witness% EdenMoment.prices 1916 Zone239.valid4 Bundle0239.v4
private theorem check1916 : test 1916 Bundle0239.v4 (EdenMoment.prices 1916) pk1916.result = true := by decide +kernel
theorem ok1916 : Done EdenMoment.prices 1916 := ⟨Bundle0239.v4,pk1916,check1916⟩

private noncomputable def pk1917 : Packet EdenMoment.prices 1917 Bundle0239.v5 :=
  witness% EdenMoment.prices 1917 Zone239.valid5 Bundle0239.v5
private theorem check1917 : test 1917 Bundle0239.v5 (EdenMoment.prices 1917) pk1917.result = true := by decide +kernel
theorem ok1917 : Done EdenMoment.prices 1917 := ⟨Bundle0239.v5,pk1917,check1917⟩

private noncomputable def pk1918 : Packet EdenMoment.prices 1918 Bundle0239.v6 :=
  witness% EdenMoment.prices 1918 Zone239.valid6 Bundle0239.v6
private theorem check1918 : test 1918 Bundle0239.v6 (EdenMoment.prices 1918) pk1918.result = true := by decide +kernel
theorem ok1918 : Done EdenMoment.prices 1918 := ⟨Bundle0239.v6,pk1918,check1918⟩

private noncomputable def pk1919 : Packet EdenMoment.prices 1919 Bundle0239.v7 :=
  witness% EdenMoment.prices 1919 Zone239.valid7 Bundle0239.v7
private theorem check1919 : test 1919 Bundle0239.v7 (EdenMoment.prices 1919) pk1919.result = true := by decide +kernel
theorem ok1919 : Done EdenMoment.prices 1919 := ⟨Bundle0239.v7,pk1919,check1919⟩
theorem ready : Complete prices 1916 1920 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1916) (EdenMoment.single ok1917)) (EdenMoment.merge (EdenMoment.single ok1918) (EdenMoment.single ok1919)))
end TiltSeg0479
#print axioms TiltSeg0479.ready
