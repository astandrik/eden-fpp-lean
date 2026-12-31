import Q7LagPass01
import Q7LagPass02
import Q7LagPass03
import Q7LagPass04
import Q7LagPass05
import Q7LagPass06
import Q7LagPass07
import Q7LagPass08
import Q7LagPass09
import Q7LagPass10
import Q7LagPass11
import Q7LagPass12
import Q7LagPass13
import Q7LagPass14
import Q7LagPass15
import Q7LagPass16
import Q7LagPass17
import Q7LagPass18
import Q7LagPass19
import Q7LagPass20
import Q7LagPass21
import Q7LagPass22
import Q7LagPass23
import Q7LagPass24
import Q7LagPass25
import Q7LagPass26
import Q7LagPass27
import Q7LagPass28
import Q7LagPass29
import Q7LagPass30
import Q7LagPass31
import Q7LagPass32
import Q7LagPass33
import Q7LagPass34
import Q7LagPass35
import Q7LagPass36
import Q7LagPass37
import Q7LagPass38
import Q7LagPass39
import Q7LagPass40
import Q7LagPass41
import Q7LagPass42
import Q7LagPass43
import Q7LagPass44
import Q7LagPass45
import Q7LagPass46
import Q7LagPass47
import Q7LagPass48
import Q7LagPass49
import Q7LagPass50
import Q7LagPass51
import Q7LagPass52
import Q7LagPass53
import Q7LagPass54
import Q7LagPass55

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

def table (t : ℕ) : Tape := [a00, a01, a02, a03, a04, a05, a06, a07, a08, a09, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55].getD t a00
theorem stages (t : ℕ) (h : t<55) : Step t (table t) (table (t+1)) := by
  interval_cases t
  · exact step01
  · exact step02
  · exact step03
  · exact step04
  · exact step05
  · exact step06
  · exact step07
  · exact step08
  · exact step09
  · exact step10
  · exact step11
  · exact step12
  · exact step13
  · exact step14
  · exact step15
  · exact step16
  · exact step17
  · exact step18
  · exact step19
  · exact step20
  · exact step21
  · exact step22
  · exact step23
  · exact step24
  · exact step25
  · exact step26
  · exact step27
  · exact step28
  · exact step29
  · exact step30
  · exact step31
  · exact step32
  · exact step33
  · exact step34
  · exact step35
  · exact step36
  · exact step37
  · exact step38
  · exact step39
  · exact step40
  · exact step41
  · exact step42
  · exact step43
  · exact step44
  · exact step45
  · exact step46
  · exact step47
  · exact step48
  · exact step49
  · exact step50
  · exact step51
  · exact step52
  · exact step53
  · exact step54
  · exact step55

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.stages
