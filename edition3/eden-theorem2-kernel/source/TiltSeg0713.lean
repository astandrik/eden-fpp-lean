import TiltDB
import TiltImport
import Zone0356
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0713

private noncomputable def pk2852 : Packet EdenMoment.prices 2852 Bundle0356.v4 :=
  witness% EdenMoment.prices 2852 Zone356.valid4 Bundle0356.v4
private theorem check2852 : test 2852 Bundle0356.v4 (EdenMoment.prices 2852) pk2852.result = true := by decide +kernel
theorem ok2852 : Done EdenMoment.prices 2852 := ⟨Bundle0356.v4,pk2852,check2852⟩

private noncomputable def pk2853 : Packet EdenMoment.prices 2853 Bundle0356.v5 :=
  witness% EdenMoment.prices 2853 Zone356.valid5 Bundle0356.v5
private theorem check2853 : test 2853 Bundle0356.v5 (EdenMoment.prices 2853) pk2853.result = true := by decide +kernel
theorem ok2853 : Done EdenMoment.prices 2853 := ⟨Bundle0356.v5,pk2853,check2853⟩

private noncomputable def pk2854 : Packet EdenMoment.prices 2854 Bundle0356.v6 :=
  witness% EdenMoment.prices 2854 Zone356.valid6 Bundle0356.v6
private theorem check2854 : test 2854 Bundle0356.v6 (EdenMoment.prices 2854) pk2854.result = true := by decide +kernel
theorem ok2854 : Done EdenMoment.prices 2854 := ⟨Bundle0356.v6,pk2854,check2854⟩

private noncomputable def pk2855 : Packet EdenMoment.prices 2855 Bundle0356.v7 :=
  witness% EdenMoment.prices 2855 Zone356.valid7 Bundle0356.v7
private theorem check2855 : test 2855 Bundle0356.v7 (EdenMoment.prices 2855) pk2855.result = true := by decide +kernel
theorem ok2855 : Done EdenMoment.prices 2855 := ⟨Bundle0356.v7,pk2855,check2855⟩
theorem ready : Complete prices 2852 2856 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2852) (EdenMoment.single ok2853)) (EdenMoment.merge (EdenMoment.single ok2854) (EdenMoment.single ok2855)))
end TiltSeg0713
#print axioms TiltSeg0713.ready
