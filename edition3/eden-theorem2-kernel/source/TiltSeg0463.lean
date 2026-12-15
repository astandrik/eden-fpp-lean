import TiltDB
import TiltImport
import Zone0231
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0463

private noncomputable def pk1852 : Packet EdenMoment.prices 1852 Bundle0231.v4 :=
  witness% EdenMoment.prices 1852 Zone231.valid4 Bundle0231.v4
private theorem check1852 : test 1852 Bundle0231.v4 (EdenMoment.prices 1852) pk1852.result = true := by decide +kernel
theorem ok1852 : Done EdenMoment.prices 1852 := ⟨Bundle0231.v4,pk1852,check1852⟩

private noncomputable def pk1853 : Packet EdenMoment.prices 1853 Bundle0231.v5 :=
  witness% EdenMoment.prices 1853 Zone231.valid5 Bundle0231.v5
private theorem check1853 : test 1853 Bundle0231.v5 (EdenMoment.prices 1853) pk1853.result = true := by decide +kernel
theorem ok1853 : Done EdenMoment.prices 1853 := ⟨Bundle0231.v5,pk1853,check1853⟩

private noncomputable def pk1854 : Packet EdenMoment.prices 1854 Bundle0231.v6 :=
  witness% EdenMoment.prices 1854 Zone231.valid6 Bundle0231.v6
private theorem check1854 : test 1854 Bundle0231.v6 (EdenMoment.prices 1854) pk1854.result = true := by decide +kernel
theorem ok1854 : Done EdenMoment.prices 1854 := ⟨Bundle0231.v6,pk1854,check1854⟩

private noncomputable def pk1855 : Packet EdenMoment.prices 1855 Bundle0231.v7 :=
  witness% EdenMoment.prices 1855 Zone231.valid7 Bundle0231.v7
private theorem check1855 : test 1855 Bundle0231.v7 (EdenMoment.prices 1855) pk1855.result = true := by decide +kernel
theorem ok1855 : Done EdenMoment.prices 1855 := ⟨Bundle0231.v7,pk1855,check1855⟩
theorem ready : Complete prices 1852 1856 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1852) (EdenMoment.single ok1853)) (EdenMoment.merge (EdenMoment.single ok1854) (EdenMoment.single ok1855)))
end TiltSeg0463
#print axioms TiltSeg0463.ready
