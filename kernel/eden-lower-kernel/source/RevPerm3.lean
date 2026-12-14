import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem perm_3 : revCheck 5 8 19 = true := by decide +kernel
#print axioms EdenReads.perm_3
end EdenReads
