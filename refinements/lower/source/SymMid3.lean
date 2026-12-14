import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem mid_3 : midCheck 5 7 19 = true := by decide +kernel
#print axioms EdenReads.mid_3
end EdenReads
