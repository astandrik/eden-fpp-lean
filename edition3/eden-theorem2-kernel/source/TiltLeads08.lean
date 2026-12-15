import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads08
private theorem p128 : leaders 65536 (page 128) = true := by decide +kernel
private theorem p129 : leaders 65536 (page 129) = true := by decide +kernel
private theorem p130 : leaders 65536 (page 130) = true := by decide +kernel
private theorem p131 : leaders 65536 (page 131) = true := by decide +kernel
private theorem p132 : leaders 65536 (page 132) = true := by decide +kernel
private theorem p133 : leaders 65536 (page 133) = true := by decide +kernel
private theorem p134 : leaders 65536 (page 134) = true := by decide +kernel
private theorem p135 : leaders 65536 (page 135) = true := by decide +kernel
private theorem p136 : leaders 65536 (page 136) = true := by decide +kernel
private theorem p137 : leaders 65536 (page 137) = true := by decide +kernel
private theorem p138 : leaders 65536 (page 138) = true := by decide +kernel
private theorem p139 : leaders 65536 (page 139) = true := by decide +kernel
private theorem p140 : leaders 65536 (page 140) = true := by decide +kernel
private theorem p141 : leaders 65536 (page 141) = true := by decide +kernel
private theorem p142 : leaders 65536 (page 142) = true := by decide +kernel
private theorem p143 : leaders 65536 (page 143) = true := by decide +kernel
theorem ready : Led 128 144 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p128) (Led.single p129)) (Led.merge (Led.single p130) (Led.single p131))) (Led.merge (Led.merge (Led.single p132) (Led.single p133)) (Led.merge (Led.single p134) (Led.single p135)))) (Led.merge (Led.merge (Led.merge (Led.single p136) (Led.single p137)) (Led.merge (Led.single p138) (Led.single p139))) (Led.merge (Led.merge (Led.single p140) (Led.single p141)) (Led.merge (Led.single p142) (Led.single p143)))))
end TiltLeads08
#print axioms TiltLeads08.ready
