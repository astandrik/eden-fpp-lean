import TiltDB
import TiltImport
import Zone0582
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1165

private noncomputable def pk4660 : Packet EdenMoment.prices 4660 Bundle0582.v4 :=
  witness% EdenMoment.prices 4660 Zone582.valid4 Bundle0582.v4
private theorem check4660 : test 4660 Bundle0582.v4 (EdenMoment.prices 4660) pk4660.result = true := by decide +kernel
theorem ok4660 : Done EdenMoment.prices 4660 := ⟨Bundle0582.v4,pk4660,check4660⟩

private noncomputable def pk4661 : Packet EdenMoment.prices 4661 Bundle0582.v5 :=
  witness% EdenMoment.prices 4661 Zone582.valid5 Bundle0582.v5
private theorem check4661 : test 4661 Bundle0582.v5 (EdenMoment.prices 4661) pk4661.result = true := by decide +kernel
theorem ok4661 : Done EdenMoment.prices 4661 := ⟨Bundle0582.v5,pk4661,check4661⟩

private noncomputable def pk4662 : Packet EdenMoment.prices 4662 Bundle0582.v6 :=
  witness% EdenMoment.prices 4662 Zone582.valid6 Bundle0582.v6
private theorem check4662 : test 4662 Bundle0582.v6 (EdenMoment.prices 4662) pk4662.result = true := by decide +kernel
theorem ok4662 : Done EdenMoment.prices 4662 := ⟨Bundle0582.v6,pk4662,check4662⟩

private noncomputable def pk4663 : Packet EdenMoment.prices 4663 Bundle0582.v7 :=
  witness% EdenMoment.prices 4663 Zone582.valid7 Bundle0582.v7
private theorem check4663 : test 4663 Bundle0582.v7 (EdenMoment.prices 4663) pk4663.result = true := by decide +kernel
theorem ok4663 : Done EdenMoment.prices 4663 := ⟨Bundle0582.v7,pk4663,check4663⟩
theorem ready : Complete prices 4660 4664 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4660) (EdenMoment.single ok4661)) (EdenMoment.merge (EdenMoment.single ok4662) (EdenMoment.single ok4663)))
end TiltSeg1165
#print axioms TiltSeg1165.ready
