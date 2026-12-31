import MarkRead7

noncomputable section
namespace Scheduled7
open IndependentAxis MeasureTheory V7Front
open V7Anytime (lowerRate upperRate over)
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 40000
set_option exponentiation.threshold 20000000

theorem test0 : validRow 1000 (263) (690) := by
  apply verify (k:=13) (p:=20215056864171/1000000000000)
    (t:=1498932688931/500000000000) (r:=178587583191/500000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test1 : validRow 10000 (3545) (4933) := by
  apply verify (k:=17) (p:=63925622720599/1000000000000)
    (t:=3360029234281/1000000000000) (r:=117914634813/1000000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test2 : validRow 100000 (38611) (43573) := by
  apply verify (k:=20) (p:=202150568641701/1000000000000)
    (t:=18433913883/5000000000) (r:=2424669589/62500000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test3 : validRow 1000000 (396579) (417489) := by
  apply verify (k:=23) (p:=19976757100187/31250000000)
    (t:=15947389557/4000000000) (r:=397707563/31250000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test4 : validRow 10000000 (4000188) (4115452) := by
  apply verify (k:=27) (p:=505376421604251/250000000000)
    (t:=2132929746059/500000000000) (r:=520564531/125000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test5 : validRow 100000000 (40114550) (40959676) := by
  apply verify (k:=30) (p:=1598140568014959/250000000000)
    (t:=565963264951/125000000000) (r:=67988289/50000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test6 : validRow 1594 (462) (1000) := by
  apply verify (k:=14) (p:=25522259839021/1000000000000)
    (t:=3074645270543/1000000000000) (r:=285465033827/1000000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test7 : validRow 3127 (100001/100) (1758) := by
  apply verify (k:=15) (p:=4468367876347/125000000000)
    (t:=3182337368879/1000000000000) (r:=41285772981/200000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test8 : validRow 21440 (7910) (10000) := by
  apply verify (k:=18) (p:=18720496099221/200000000000)
    (t:=1735832675453/500000000000) (r:=40810907953/500000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test9 : validRow 26858 (1000001/100) (12364) := by
  apply verify (k:=18) (p:=104763934911653/1000000000000)
    (t:=1751981776461/500000000000) (r:=73211702451/1000000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test10 : validRow 234452 (91758) (100000) := by
  apply verify (k:=21) (p:=77382355770679/250000000000)
    (t:=237536573683/62500000000) (r:=5138211219/200000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test11 : validRow 255240 (10000001/100) (108682) := by
  apply verify (k:=21) (p:=322960445366427/1000000000000)
    (t:=95293628803/25000000000) (r:=12328132713/500000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test12 : validRow 2413028 (961245) (1000000) := by
  apply verify (k:=25) (p:=99301577561631/100000000000)
    (t:=4095835182801/1000000000000) (r:=2075748419/250000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test13 : validRow 2509917 (100000001/100) (1039880) := by
  apply verify (k:=25) (p:=1012755586243193/1000000000000)
    (t:=2050318315521/500000000000) (r:=8145951737/1000000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test14 : validRow 24358762 (9758272) (10000000) := by
  apply verify (k:=28) (p:=3155023318185481/1000000000000)
    (t:=546120471893/125000000000) (r:=1351099127/500000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test15 : validRow 24961368 (1000000001/100) (10246835) := by
  apply verify (k:=28) (p:=399226325823631/125000000000)
    (t:=2185879793357/500000000000) (r:=267029423/100000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test16 : validRow 244341664 (98063620) (100000000) := by
  apply verify (k:=31) (p:=124906127470911/12500000000)
    (t:=2312656460403/500000000000) (r:=880293609/1000000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

theorem test17 : validRow 249164394 (10000000001/100) (101972318) := by
  apply verify (k:=31) (p:=2522655617683023/250000000000)
    (t:=4627425310321/1000000000000) (r:=435978329/500000000000)
  norm_num [conditions,over,EdenFitted.Rate.odd3,lowerRate,upperRate,EdenDistance.bend,Finset.sum_range_succ]

def schedule : Finset ℕ := {
  1000, 10000, 100000, 1000000, 10000000, 100000000,
  1594, 3127, 21440, 26858, 234452, 255240,
  2413028, 2509917, 24358762, 24961368, 244341664, 249164394}

theorem frequency : schedule.card = 18 := by decide +kernel
theorem positive : ∀ n ∈ schedule, 0<n := by decide +kernel

def table (w : IndependentAxis.Field) : Prop :=
  onTime 1000 263 690 w ∧
  onTime 10000 3545 4933 w ∧
  onTime 100000 38611 43573 w ∧
  onTime 1000000 396579 417489 w ∧
  onTime 10000000 4000188 4115452 w ∧
  onTime 100000000 40114550 40959676 w ∧
  atTime 1000 1594 3126 w ∧
  atTime 10000 21440 26857 w ∧
  atTime 100000 234452 255239 w ∧
  atTime 1000000 2413028 2509916 w ∧
  atTime 10000000 24358762 24961367 w ∧
  atTime 100000000 244341664 249164393 w

theorem table_ok {s : Finset ℕ} {w : IndependentAxis.Field} (sub : schedule ⊆ s)
    (h : w ∈ marks lowerRate upperRate s) (grid : Grid w) : table w :=
  ⟨observed h (sub (by decide +kernel)) test0,
   observed h (sub (by decide +kernel)) test1,
   observed h (sub (by decide +kernel)) test2,
   observed h (sub (by decide +kernel)) test3,
   observed h (sub (by decide +kernel)) test4,
   observed h (sub (by decide +kernel)) test5,
   located (p:=1594) (q:=3126) h grid
     (sub (by decide +kernel)) (sub (by decide +kernel)) test6 test7
     (by norm_num) (by norm_num) (by norm_num),
   located (p:=21440) (q:=26857) h grid
     (sub (by decide +kernel)) (sub (by decide +kernel)) test8 test9
     (by norm_num) (by norm_num) (by norm_num),
   located (p:=234452) (q:=255239) h grid
     (sub (by decide +kernel)) (sub (by decide +kernel)) test10 test11
     (by norm_num) (by norm_num) (by norm_num),
   located (p:=2413028) (q:=2509916) h grid
     (sub (by decide +kernel)) (sub (by decide +kernel)) test12 test13
     (by norm_num) (by norm_num) (by norm_num),
   located (p:=24358762) (q:=24961367) h grid
     (sub (by decide +kernel)) (sub (by decide +kernel)) test14 test15
     (by norm_num) (by norm_num) (by norm_num),
   located (p:=244341664) (q:=249164393) h grid
     (sub (by decide +kernel)) (sub (by decide +kernel)) test16 test17
     (by norm_num) (by norm_num) (by norm_num)⟩

#print axioms test0
#print axioms test1
#print axioms test2
#print axioms test3
#print axioms test4
#print axioms test5
#print axioms test6
#print axioms test7
#print axioms test8
#print axioms test9
#print axioms test10
#print axioms test11
#print axioms test12
#print axioms test13
#print axioms test14
#print axioms test15
#print axioms test16
#print axioms test17
#print axioms frequency
#print axioms positive
#print axioms table_ok
end Scheduled7
