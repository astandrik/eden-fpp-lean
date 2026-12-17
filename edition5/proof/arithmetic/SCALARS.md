# Arithmetic accompanying the v5 bounds

Run the single file with **Python 3.12**.

~~~sh
python3.12 -IB scalars.py
~~~

It reads no files and uses only integers and rational numbers. Each output line gives a name, a tab and an exact integer or reduced fraction. An assertion failure means that a numerical check did not pass. The script refuses to run with assertions disabled.

This checks the arithmetic given the inequalities in the Lean proofs. The marked transition law, the local and end certificates, coverage, the corrected moment drift, the comparison with first-passage percolation, the probability law, and the convergence theorems require the separate Lean development. This calculation gives no independent verification of those hypotheses.

## Inputs to the lower estimate

The G01 velocity is $v=249838716420216616426559656/10^{26}$. For $d=0,\ldots,16$ the matrix scale is $Q=2^{72}$ and the input scale is $T=2^{53}$. The cap and the charge for both input masses satisfy

\[
 b_d = \left(4718592-\frac{(134+d)134}{2}\right)T^2,\qquad
 \frac{2b_d+(134+d)134T^2}{2QT^2}
 =\frac{576}{2^{59}}<\eta'=\frac1{1000799917193443}.
\]

The denominator is the quotient of $2^{59}$ by 576 with remainder 320. Increasing it by one would violate this cap comparison. The separate check of the half-unit multiplier uses $2Q\cdot 2^{87}5^{156}=16\cdot10^{156}$.

Use $L=98\,000\,000\,000$, $W=2L+1$, $s=1/26760$. The corrected quantity is $10000(\mathrm{ht}-4)_+^2+c$ with $c=0$ on the empty state and $(17,-17,-995,995)$ on the four tags in G01 order. Given the one-step upper bound 16980, the excess second moment is at most $J=(16980W+995)/10000$. Completing the square at $a=576994$ gives the price cap

\[
 6+\frac{J+a^2}{2a}=\frac{266294799986319}{461595200}<B_0=576902.
\]

Here 6 includes both the height shift of 4 and the price increment of 2. Decreasing $B_0$ by one fails this comparison. Increasing it by one loses the reported lower decimal with the same rational estimates.

Write $A_j(x)=2\sum_{i=0}^{j-1}(x/(x+2))^{2i+1}/(2i+1)$ for $x\ge0$. These are lower bounds for $\log(1+x)$. For $\log 2$ the geometric remainder after nine terms is at most $2(1/3)^{19}/[19(1-1/9)]$, giving the upper bound $c_2=0.6931471808$. The lower calculation uses

\[
 g=\frac{3736850956134}{10^{17}}\le A_3(s),\qquad
 40c_2-A_3(2^{40}/(8L)-1)\le f=\frac{27387676}{10^6}.
\]

With $r=v+(W+1)\eta'/4$, the rational lower value is

\[
 \frac{g(2L-B_0)/(2r)-f}{sL}
 =0.40023424170528633836\ldots>m=\frac{400234241705}{10^{12}} .
\]

## Inputs to the upper estimate

The eight signed shift coefficients in the script are the integers divided by $10^{28}$ in the upper witness of Left to Solve candidate 12926 by lettuceclashroyale-dev. Let $N$ be their integer sum weighted by the indices 1 through 8. One obtains

\[
 N=24395186016480318590202839368,\quad
 36N=878226696593291469247302217248 .
\]

The second normalization in the Lean arithmetic uses $36N$ with denominator $36000000000000000\cdot10^{13}$. Thus the exact upper endpoint is $u=10^{28}/N=0.40991693989315917636\ldots$. The conclusions have the directions $m<\mu\le u<0.409916939894$ and $N/10^{28}\le1/\mu<10^{12}/400234241705$.

## One million steps

With $n=10^6$, $\tau=122/10000$, $g_0=12126179797/10^{12}$ and $f_0=15201805/10^6$, the point mean satisfies

\[
 nm<\mathbb E T_n\le\frac{u\tau n+2f_0}{g_0}
 =414919.64995779634584\ldots<M=414919.65.
\]

Use $A_3(\tau)$ and $22c_2-A_3(2^{22}/(4n)-1)$ for the two logarithms. The square here has radius $n/2$. The early line tail below uses radius $n$.

| Event | Tilt times $10^5$ | Log floor times $10^{12}$ | $q$ | $k$ |
|---|---:|---:|---:|---:|
| $L_n<395000$ | 1325 | 13162986526 | $8/7$ | 50 |
| $T_n>418000$ | 737 | −7397292954 | $1501/1000$ | 17 |
| $L_n<389600$ | 2730 | 26934001240 | $10/7$ | 208 |
| $T_n>425250$ | 2429 | −24589868162 | $10/7$ | 183 |

For an early threshold $a$ use the floor $g\le A_3(t)$ and exponent $w=at-nmg$. For a late threshold $b$ use $g\le A_9(1-2t)-c_2$ and $w=-bt-Mg$. In each row $w<A_3(q-1)-kc_2$, so $\exp(w)<q/2^k$. Multiply only the two early bounds by $8n$.

Subtracting the first pair of failure bounds from one gives $0.99998854015832018\ldots>0.99998854$. Adding the second pair gives $1.44304612276139463\ldots\cdot10^{-55}<145/10^{57}$. On the same field $L_n\le T_n$. Each joint event $a\le L_n\le T_n\le b$ implies each of the two individual window events. No independence between the times is needed.

The one-unit tests in the script concern rational enclosures and the chosen proof parameters. Failure to support a stronger rounding is not a disproof of the corresponding assertion about the model.
