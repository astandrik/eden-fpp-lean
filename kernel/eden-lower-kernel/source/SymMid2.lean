import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem mid_2 : midCheck 6 6 19 = true := by decide +kernel
#print axioms EdenReads.mid_2
end EdenReads
