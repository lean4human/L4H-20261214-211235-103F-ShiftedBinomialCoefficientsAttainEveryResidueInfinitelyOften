# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guo and Krattenthaler’s conjecture on shifted binomial residues

## Original statement

    Let $a,b,\alpha,\beta\in\mathbb{Z}$ satisfy $0<b<a$, and let $p$ be a prime with $p\nmid a$. Is it true that for every $r\in\{0,1,\ldots,p-1\}$ there are infinitely many positive integers $n$ such that
    
    $$
    \binom{an+\alpha}{bn+\beta}\equiv r\pmod p \,?
    $$

## Source or original work

    Victor J. W. Guo and Christian Krattenthaler, Some divisibility properties of binomial and q-binomial coefficients, 2014, Conjecture Seven dot One. Yuqing He and Pingzhi Yuan quote it as Conjecture One dot Five in Results on some conjectures about binomial coefficients, 2024, printed page 430.

## Definitions and assumptions

    For nonnegative integers $m$ and $k$, use $\binom{m}{k}=\frac{m!}{k!(m-k)!}$ when $k\le m$ and $\binom{m}{k}=0$ when $k>m$. Count positive integers $n$ for which both shifted indices are nonnegative. For every choice of the parameters above, both indices are nonnegative for all sufficiently large $n$.

## Source attribution

Authors: Victor J. W. Guo, Christian Krattenthaler

Location: Guo and Krattenthaler’s Conjecture Seven dot One, quoted as Conjecture One dot Five on printed page 430 of He and Yuan’s article. The counterexamples appear at the start of printed page 431.
Guo 与 Krattenthaler 的猜想七点一，由 He 与 Yuan 在论文印刷第 430 页引为猜想一点五。反例见印刷第 431 页开头。

Registration kind: `open-question`

Victor J. W. Guo and Christian Krattenthaler proposed the conjecture. M. Vsemirnov disproved it. He and Yuan quote the conjecture and report that with multipliers four and two, both shifts zero, and prime five, the only possible residues are zero, one, and four.
Victor J. W. Guo 与 Christian Krattenthaler 提出该猜想。M. Vsemirnov 给出了否证。He 与 Yuan 引用了猜想，并转述了两乘数为四和二、两平移量均为零、素数为五时只可能得到零、一和四这三个剩余类的结果。

Previous manuscript commit: `cc932c140cca74e99d0d2dc6d7e450f13ee84227`

## 中文题面

设 $a,b,\alpha,\beta\in\mathbb{Z}$ 且 $0<b<a$，设 $p$ 为不整除 $a$ 的素数。对于每个 $r\in\{0,1,\ldots,p-1\}$，是否都有无穷多个正整数 $n$ 满足

$$
\binom{an+\alpha}{bn+\beta}\equiv r\pmod p \,?
$$
