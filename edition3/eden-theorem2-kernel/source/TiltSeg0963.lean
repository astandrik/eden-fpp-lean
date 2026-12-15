import TiltDB
import TiltImport
import Zone0481
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0963

private noncomputable def pk3852 : Packet EdenMoment.prices 3852 Bundle0481.v4 :=
  witness% EdenMoment.prices 3852 Zone481.valid4 Bundle0481.v4
private theorem check3852 : test 3852 Bundle0481.v4 (EdenMoment.prices 3852) pk3852.result = true := by decide +kernel
theorem ok3852 : Done EdenMoment.prices 3852 := ⟨Bundle0481.v4,pk3852,check3852⟩

private noncomputable def pk3853 : Packet EdenMoment.prices 3853 Bundle0481.v5 :=
  witness% EdenMoment.prices 3853 Zone481.valid5 Bundle0481.v5
private theorem check3853 : test 3853 Bundle0481.v5 (EdenMoment.prices 3853) pk3853.result = true := by decide +kernel
theorem ok3853 : Done EdenMoment.prices 3853 := ⟨Bundle0481.v5,pk3853,check3853⟩

private noncomputable def pk3854 : Packet EdenMoment.prices 3854 Bundle0481.v6 :=
  witness% EdenMoment.prices 3854 Zone481.valid6 Bundle0481.v6
private theorem check3854 : test 3854 Bundle0481.v6 (EdenMoment.prices 3854) pk3854.result = true := by decide +kernel
theorem ok3854 : Done EdenMoment.prices 3854 := ⟨Bundle0481.v6,pk3854,check3854⟩

private noncomputable def pk3855 : Packet EdenMoment.prices 3855 Bundle0481.v7 :=
  witness% EdenMoment.prices 3855 Zone481.valid7 Bundle0481.v7
private theorem check3855 : test 3855 Bundle0481.v7 (EdenMoment.prices 3855) pk3855.result = true := by decide +kernel
theorem ok3855 : Done EdenMoment.prices 3855 := ⟨Bundle0481.v7,pk3855,check3855⟩
theorem ready : Complete prices 3852 3856 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3852) (EdenMoment.single ok3853)) (EdenMoment.merge (EdenMoment.single ok3854) (EdenMoment.single ok3855)))
end TiltSeg0963
#print axioms TiltSeg0963.ready
