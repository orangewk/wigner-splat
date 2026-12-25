# 一般 c block-frame program (GC) — authoring document

日付: 2026-08-18 / 著者: 本線 / status: **wip(査読の場は PR #178。検証は複数 LLM の
fixed-SHA 査読 + 数値診断のみ — 人間による査読は未実施。外部査読体制は現存しない)**

親文書: [閉包定理](2026-08-02-gaussian-border-rank-closure--wip.md)(§4.3.7 = router、
§10 台帳 G1′ 行が本 program の消費者)。c=3 資産:
[FR 文書](2026-08-10-three-atom-block-frame-preparation--wip.md)(全 packet accepted)、
[補題 W](2026-08-11-three-atom-wronskian-valuation-W--wip.md)(R-W PASS `1b3e337`)。

## 1. 目的と非目的

**目的**: G1′(一般 c の補題 N 枠 = 閉包定理の主 blocker)を、c=3 で完結した FR 方式の
一般化で閉じる。**route 決定記録(2026-08-18)**: Sol consult #7 の推奨
「一般 FR 主軸 + Prepared Binary Kernel(PBK)層、c=4 pathfinder、GC-4 go/no-go」を
orange が採用(AskUserQuestion 確認済み)。執筆場所 = 本新文書 + closure §4.3.7 router
(accepted 済み c=3 FR 文書へは継ぎ足さない)。

**route 決定記録(2026-12-25)**: 閉包定理の主定理(一般の k)・系 C1・系 C3 は
[消去作用素による直接証明](2026-12-25-gaussian-closure-direct-proof--wip.md)で扱う(提案 = 担当 Claude、承認 = orange)。
同証明は G1′ と本 program の成果を使わないので、§4 の open 行はこれらの主張の critical path から外れる。
受理済みの本文と受理記録は変えない。open 行は撤回も中止もしていない(再開の判断は orange)。下の go/no-go 規則が
発動したかどうかは決めていない。

**route の要点**:
- 純粋な「全節点 binary 化 + K2 拡張一本」は**不成立**(Sol 反例: 周波数微分 0, M, 2M の
  等間隔 3 点は「子内部幅 ≪ 子間 gap」の安定 2 分割層を持たない — 組合せ的 binary 化は
  常に可能だが解析的 binary 化は不可能な配置がある)。
- しかし多 block B2 一般形も回避できる: 非相殺原理を「**prepared child 同士の binary
  node kernel(PBK)**」へ縮小する。既知 base = `1|1`(K2)、`2|1`(QR5/RF)。
  **新規 gate = c=4 の `2|2` と `3|1`**。
- **go/no-go 規則(v0.11.1 改訂 — 二段階化)**: (第一次)**最小判定集合 =
  {GC-4A.0, A.1, A.2, A.3, GC-4B.0, GC-4C.0}**(§4 台帳)。この集合のいずれかが blocking
  counterexample を受けた時点で本 route への投資を停止し、K_c 本体(closure §4.3.5)へ
  戻る。最小集合の全受理は「**次段へ進む判定**」であり route 成功の宣言ではない。
  (第二次・fail-closed 継続)**それ以降の GC-4 系 packet(A.4–A.6、B 本体、C 本体)の
  いずれかが blocking counterexample を受けた場合も同じ撤退規則が発動する** — route 成功は
  GC-4 全 packet + GC-6 coverage の受理まで宣言しない。(履歴: v0.1 = GC-4A/4B、
  v0.5 = GC-4C 追加、v0.11 = 最小集合、v0.11.1 = 二段階化で「go 確定」表現を撤回。)

**非目的・非主張**: flat K_c(B2/S4)の閉鎖はここでは主張しない。一般 k の L2b/L3
(閉包文書側 NC 相当の一般化)は本 program の消費者だが別 packet。人間による査読は未実施。
D_W(c) の sharpness は主張しない(上界のみ消費)。

## 2. 三層アーキテクチャ(Sol consult #7)

- **Frame 層**: rate tree(深さ ≤ c−1)、compactified chart、J^{D_W(c)}-SVD、exact span、
  Gram、confluent/generalized limit。c=3 の FR-S1′/S1″ の一般化。
- **PBK 層(Prepared Binary Kernel)**: exact child functions A, B と child certificate を
  入力し、node envelope U_H = max(log|A|, log|B|) に対する composite unit-step kernel を
  返す。入力型は `(w_L, w_R, child certificate)` の一般形で固定し、instance として
  `1|1`=K2、`2|1`=QR5/RF(c=3 資産)、`2|2`・`3|1`(c=4 新規)を証明する。
  PBK の位相分離 case は**binary 化された B2** — B2 型非相殺原理はここに縮小されて残る。
- **Assembly 層**: public ledger は root step だけを一回積算し、child kernel cost は
  provenance に畳む(c=3 の M1/W3 原則、FR §10.8)。**T² budget の深さ重複消費の禁止**が
  本層の核心規約(リスク台帳 R2)。

## 3. 一般補題 W target(GC-1)

**上界(証明 target)**: p_j = A_j z²/2 + B_j z 相異、u_j = e^{p_j} に対し
u_j^{(r)} = e^{p_j} H_r(A_j z + B_j, A_j)、deg_z H_r ≤ r。よって
  Wr(u_1,…,u_c) = e^{Σp_j} V_c(z)、deg V_c ≤ C(c,2) = c(c−1)/2。
相異パラメタの entire 独立性から V_c ≢ 0。adapted valuation profile v_1 < ⋯ < v_c に
c=3 恒等式(補題 W 文書)の一般形 ord₀ Wr = Σv_i − C(c,2) を適用し、v_i ≥ i−1 と併せ
  **v_c ≤ D_W(c) := c(c+1)/2 − 1**(c=2: 2、c=3: 5 を再現。FR 文書 §7 の旧候補
  D(w) = (w−1)(w+2)/2 と同値)。
**記法**: D_W(c) は本 program が下流(J^{D_W(c)}-SVD 等)で消費する**証明対象の上界値**。
到達可能な sharp 最大値は D_W*(c) と書き分ける(D_W*(c) ≤ D_W(c)。D_W*(2)=2、D_W*(3)=5
は既知、c≥4 の値は非主張 — 下の診断は D_W*(4)=8 を示唆)。
GC-1 の受理条件: この勘定の自己完結証明(恒等式の一般 c 版・constant-gauge rank drop
込み・c=2/3 の復元)。

**sharpness(非主張・診断)**: 数値診断(scratchpad `wgen_static_contact.py`、Newton 探索、
スケールゲージ β₁=1 固定、各 120 初期点)では c=3: ord 5 到達・ord 6 解なし(補題 W と
整合 — 手法検証)、**c=4: ord 8 到達・ord 9/10 解なし**。moduli 勘定(ゲージ後 3(c−1)−1 =
3c−4 個)と一致し、sharp 値は D_W*(c) = 3c−4 < D_W(c)(c≥4)の可能性がある。下流は
上界 D_W(c) のみ消費するので、GC-1 は一般式 c(c+1)/2−1 で閉じてよい。**衝突極限でも valuation 5 は到達**(F3′ — 具体配置・profile・極限式の
正本は FR 文書 §7。本文書は消費値のみ参照)— 「静的接触のみの現象」ではない。

**confluent 昇格義務(GC-9)**: finite-m の plain W 上界だけでは衝突境界での一様 SVD floor
は出ない。一般 rate-tree face の generalized P e^q 系に対する confluent W(または
flat-limit jet injectivity)が別途必要 — c=3 で FR-S1″ が果たした役割の一般化。

### 3.1 補題 W_c(一般 valuation 上界 — accepted、R-GC1 R3 PASS、fixed SHA `957b252`)

**設定**: c ≥ 1、パラメタ対 ξ_j = (A_j, B_j) ∈ ℂ²(j = 1..c)は**相異**
(constant-gauge quotient 済み — 一致対は閉包文書 §4.3.6 N-pre の exact 合算で先に併合し、
併合後の本数を c と読む)。p_j(z) := A_j z²/2 + B_j z、u_j := e^{p_j}。|A_j| < 1 は本補題では
不要(純代数的 — 全て entire)。W := span{u_1, …, u_c}。

**statement(W_c)**: dim W = c であり、任意の z₀ ∈ ℂ と任意の f ∈ W∖{0} に対し
  ord_{z₀} f ≤ D_W(c) = c(c+1)/2 − 1(D_W の記法は §3 — 証明対象の上界値であり、
  sharp 最大値 D_W*(c) の決定は非主張)。
特に z₀ = 0 の adapted valuation profile v_1 < ⋯ < v_c は v_1 = 0、
Σᵢ v_i ≤ c(c−1)、v_c ≤ D_W(c) を満たす。c=2: D_W = 2、c=3: D_W = 5(既存
[補題 W](2026-08-11-three-atom-wronskian-valuation-W--wip.md) の (W2)(W3) と一致)。

**(W_c-1) 導関数の構造**: u_j^{(r)} = H_{r,j}(z)·u_j、H_{0,j} = 1、
H_{r+1,j} = H_{r,j}′ + (A_j z + B_j)H_{r,j}。帰納で deg H_{r,j} ≤ r。∎

**(W_c-2) Wronskian の因数分解**: Wr(u_1,…,u_c) = det(u_j^{(r)})_{r=0..c−1, j=1..c}
= e^{Σ_j p_j} · V_c(z)、V_c := det(H_{r,j})。行 r の各成分の次数 ≤ r なので、
det の多重線形展開の各項の次数 ≤ Σ_{r=0}^{c−1} r = C(c,2)。よって
**deg V_c ≤ C(c,2) = c(c−1)/2**。∎

**(W_c-3) 独立性と Wr ≢ 0**:
(i) *独立性*: 相異対の差 p_i − p_j は非定数(A_i = A_j なら B_i ≠ B_j で 1 次、
A_i ≠ A_j なら 2 次)。閉包文書 §2 の L0(指数多項式独立性 — accepted 資産、定数係数の
場合)より {u_j} は線形独立、dim W = c。
(ii) *解析的 Wronskian 判定(自己完結)*: entire な f_1,…,f_n が線形独立なら
Wr(f_1,…,f_n) ≢ 0。*帰納*: n = 1 自明。f_1,…,f_{n−1} が従属なら f_1,…,f_n も従属で
前提に反するから、f_1,…,f_{n−1} 独立、帰納法の仮定で Wr_{n−1} := Wr(f_1,…,f_{n−1}) ≢ 0。
Wr_n ≡ 0 と仮定する。U := {Wr_{n−1} ≠ 0} は非空開集合。**連結成分を一つ選び C ⊂ U と
する**。C 上で y ↦ Wr(f_1,…,f_{n−1}, y) = 0 は最高階係数 Wr_{n−1} ≠ 0 の (n−1) 階線形
ODE であり、f_1,…,f_{n−1} は C 上の解、かつ C 上でも線形独立(依存関係は一致の定理で
ℂ 全体へ延びるため)なので **C 上の解空間(次元 n−1)を張る**。Wr_n ≡ 0 より f_n も
C 上の解 ⇒ f_n = Σ aᵢfᵢ(定数係数、この成分 C 上)⇒ f_n − Σaᵢfᵢ は C(内点を持つ)で
消える entire 関数 ⇒ 一致の定理で ℂ 全体で 0 ⇒ 従属 — 矛盾(係数 aᵢ が別成分で異なり
得ることは問題にならない: 一つの成分で十分)。∎
(i)(ii) より Wr(u_1,…,u_c) ≢ 0、したがって **V_c ≢ 0** かつ
**ord₀ V_c ≤ deg V_c ≤ C(c,2)**。∎

**(W_c-4) valuation identity(一般 c 版)**: z = 0 の adapted basis を取る:
W の任意の基底の Taylor 係数行列を z-次数の昇順に行簡約すれば、先頭次数が相異なる基底
g_i = c_i z^{v_i} + O(z^{v_i+1})(c_i ≠ 0、v_1 < ⋯ < v_c)が得られる(pivot 次数の集合
= profile は基底の取り方に依らない)。**任意の f = Σ b_i g_i ∈ W∖{0} について
ord₀ f = min{v_i : b_i ≠ 0}** — 先頭項の次数 v_i は相異なので相殺しない。よって
f の valuation は必ず profile の値のいずれかである。基底変換で Wronskian は
非零定数倍しか変わらない。先頭項を代入すると falling-factorial 一般 Vandermonde により
  Wr(g_1,…,g_c) = (Π c_i)·Π_{i<j}(v_j − v_i)·z^{Σv_i − C(c,2)} + higher。
higher が先頭位数へ戻らないこと: det の多重線形展開において各項の位数は
「c 列の次数和 − C(c,2)」以上であり、いずれかの列を v_i より高次の Taylor 項に置き換えると
次数和は狭義に増える。次数が重複する組の determinant は零。よって表示した係数
(相異 v_i で非零)が最低位数に残り、
  **ord₀ Wr(u_1,…,u_c) = Σᵢ v_i − C(c,2)**。∎

**(W_c-5) 上界の組み立て**: (W_c-2)(W_c-3)(W_c-4) より
  Σᵢ v_i = C(c,2) + ord₀ V_c ≤ 2·C(c,2) = c(c−1)。
u_j(0) = 1 ≠ 0 より W の z=0 評価汎関数は非零で **v_1 = 0**。profile は非負整数の狭義増加列
なので v_i ≥ i−1、よって
  v_c ≤ c(c−1) − Σ_{i=1}^{c−1}(i−1) = c(c−1) − (c−1)(c−2)/2 = (c−1)(c+2)/2 = c(c+1)/2 − 1。
f ∈ W∖{0} の ord₀ f は profile の値のいずれか((W_c-4))なので ord₀ f ≤ v_c ≤ D_W(c)。∎

**(W_c-6) 任意中心**: 平行移動 z ↦ z + z₀ は
u_j(z + z₀) = e^{p_j(z₀)} · exp(A_j z²/2 + (A_j z₀ + B_j)z) と、同じ族(A 不変、
B ↦ B + A z₀、非零定数吸収)への写像。相異性は保たれる(A_i = A_j なら B 差不変、
A_i ≠ A_j はそのまま)。よって z₀ における valuation にも同じ上界。∎

**c=2/3 の復元**: c=2: D_W = 2(閉包文書 W2/K2 資産と整合)。c=3: D_W = 5 —
既存補題 W の (W1)〜(W3) はそれぞれ (W_c-2/3)、(W_c-4) の c=3 特殊化(既存文書は
V ≢ 0 を L0 非依存の場合分けで示しており、本補題の (W_c-3)(i) は L0 を引く — 依存は
より広いが L0 は accepted 資産であり循環はない)。F3′(正本: FR 文書 §7)は c=3 上界の到達例。∎

**scope(非主張)**: sharpness(§3 の 3c−4 診断は非主張)。衝突境界での一様 SVD floor
(confluent 版 — GC-9)。|A| < 1 での norm 評価。人間による査読は未実施。

## 4. GC packet 台帳(state は fail-closed)

> **注記 2026-12-25**: open 行の位置づけは §1 の route 決定記録(2026-12-25)を参照。
> 下の表には、あとの記録で変わった記述が残っている。行は書き換えず、ここに読み替えを書く。
> - GC-4A.2c-Z の行の「core 受理を待って確定」: core は受理済みで、トップレベル A.2c は確定した(GC-4A.2c-core の行)。
> - GC-5-T3a(集約)の行の「4 分割」: 子行は T3a-1〜T3a-6 と T2a-rd・T2b-iii まで増え、全て受理済み(GC-5-T3a-6 の行)。ROUTE-PROD の行の未解決と、T3 集約の open は残る。
> - GC-5-SIGMA0 の行の「上表」は §8.38 の P0–P7 の表を指す。同じ行で「実施中」とある 2 件は終わった(C0-COORD は下の GC-5-C0-COORD の行、CENTRE-COVER は §8.47 の追記)。
> - 「go/no-go 最小集合」の印: §1 の A.2・A.3 を分割したあとの集合は {A.0, A.1, A.2a, A.3a, A.2b, A.2c(core + Z), B.0, C.0}(§11 の v0.26.8)。

| packet | 依存 | 出力・受理条件 | state |
|---|---|---|---|
| GC-0 consumer audit | なし | 一般 N/NC/L2b/L3 が必要とする外部 target の列挙。最終出力は (E-w) 形で足りるか、(E-d) 多項式形は内部需要のみかを決定 | **accepted**(R-GC0 R1 PASS、fixed SHA `b8167d1`、findings なし) |
| GC-1 W_c | GC-0 | v_c ≤ D_W(c) = c(c+1)/2−1 の自己完結証明(本文書 §3.1)。c=2/3 復元 | **accepted**(R-GC1 R3 PASS、fixed SHA `957b252`) |
| GC-2 SPLIT4 | GC-0 | c=4 の全 tree topology・同時分裂の列挙。「安定 binary gap が常に存在」は反例つきで棄却または修正版を証明 | **accepted**(R-GC2 R3 PASS、fixed SHA `5bbf183`) |
| GC-3 PBK-SPEC | GC-1/2 | exact child・node envelope・reserve・uniform/graded cost・common-zero 規約の型付き interface(proof claim なし) | **accepted**(R-GC3 R4 PASS、fixed SHA `dc6cac9`) |
| GC-4A.0 PBK22-BRF | GC-3 | simultaneous RECENTER・共通 cell cover・bi-graded ray ledger(held 自動性の正式棄却と graded held 化 — consult #8)。**go/no-go 最小集合** | **accepted**(R-GC4A0 R4 PASS、fixed SHA `742c96a`) |
| GC-4A.1 PBK22-F2 | A.0 | held cell 上の double F2、case (a)/(b)/(c) 骨格、divisor/common-zero stratification。**go/no-go 最小集合** | **accepted**(R-GC4A1 R2 PASS、fixed SHA `50a4e45`) |
| GC-4A.2a JF9-EXACT | A.1 | exact bridge(p = T₂u、v = u − p、Φ_p := B₁ + e^p B₂、ord Φ_p ≥ d₀ + N + 1)、d₀ := ord_{t₀}D と N = 9 − d₀ の予算(**次数でなく局所消滅次数** — consult #9 訂正)、二次比枝(v ≡ 0 → deg≤2 route)の分岐、jet の exact recurrence。**go/no-go 最小集合** | **accepted**(R-GC4A2A R2 PASS、fixed SHA `5bb69af`) |
| GC-4A.3a PBK22-ZF | A.1 | reduced zero-free collar(numerator/denominator/common-zero)のみ先行(A.2 への循環依存を解消 — QR5 の P4 collar 部と同配置)。10 階上界は非主張。**go/no-go 最小集合** | **accepted**(R-GC4A3A R2 PASS、fixed SHA `926093c`) |
| GC-4A.2b JF9-NORM | A.2a/A.3a | **有限 chart atlas 方式(consult #10 で v1 の大域 X̄ 路線を撤回)**: merge-first 前処理、ChartSpec 8 家族、決定的 selector + 部分列網羅性補題、chart-local κ_C、chart 別 exact jet map、confluent prefactor 次数 gate | **accepted(R-GC4A2B R9 ACCEPTED、fixed SHA `a2302f3` — v1 大域路線の撤回から R2–R8 の 8 round を経て受理。8 責務 8/8)** |
| GC-4A.2c-core | A.2b、**主張域は GCRouteRecord-v3 条件付き(充足可能性は GC-5/GC-6 送り)** | W_CONFL(2,2) v2 消去法(正本 §8.7 (FL-2)、B = 6)/混合消去 ≤ 8/regular・C collapse/Z/G 以外の strata 床(consult #12 で component 分割) | **accepted(R-GC4A2CCORE R4 ACCEPTED、fixed SHA `c0c9e05`。A.2c-Z `5ea87ec` と併せトップレベル A.2c 確定)** |
| GC-4A.2c-Z ZG-NF | A.2c-core | Z/G 床: 同時 matching + projectivized defect の有限層別還元(consult #12 骨格)+ 全 box 最終合成 c_J | **accepted(R-GC4A2CZ R3 ACCEPTED、fixed SHA `5ea87ec`)**(トップレベル A.2c は core 受理を待って確定) |
| GC-4A.3b PBK22-D10 | A.1/A.2a/A.3a/A.2b | 10 階上界・scale cap(WE₉ の純入力)— collar unit 両側 bound、u′ 明示 bound 経由の Cauchy 10 階、正規化剰余 R̂(θ) ≤ C·θ¹⁰ | **accepted(§8.12、R-GC4A3B R2 PASS、fixed SHA `b75aa85`)** |
| GC-4A.4 PBK22-WE9 | A.0/A.1/A.2a/A.2b/A.2c/A.3a/A.3b | 局所窓外挿(JF₉/d10 の純 consumer)— Chebyshev 係数補題、κ 上界式(深平坦 ⇒ 定量的 near-QR)、二次比枝の kernel 不等式 ρ⁻² | **accepted(§8.13、R-GC4A4 R2 PASS、fixed SHA `9f1a18d`)** |
| GC-4A.5a0 PBK22-QRG | A.2a/A.4 | exact QR(v ≡ 0)の大域化 — 恒等定理で Φ_p ≡ 0 を entire 恒等式へ、WE-3 の分枝接続条件を無条件供給(consult #14) | **accepted(§8.14、R-GC4A5A0 R4 PASS、fixed SHA `68d114a`)** |
| GC-4A.5a1 PBK22-PTN-SPEC | consult #15、GC-2、GC-3(D-PBK-22)、GC-4C.0、A.2a/A.2b/A.3a/A.3b/A.4/A.5a0 | BORD-22/PTN-22 の **interface 型固定(proof claim なし)** — raw projective pair・stratum record・t3 witness・window contract(zf 条件必須 — §9 BORD22-PROBE F1b が裏付け)・projective common-zero 拡張・exact QR exit・(PTN-22) statement 登録・ptn22_witness-v1 | **accepted(§8.16、R-GC4A5A1 R4 PASS、fixed SHA `5d7400a`)** |
| GC-4A.5a PBK22-COND9 | **BORD-22/PTN-22(blocking obligation — consult #15)**、A.2a/A.2b/A.2c/A.3a/A.3b/A.4/A.5a0 | projective one-hop conditioning — **定理 draft は R1 で撤回**。再設計: PTN-SPEC(interface — A.5a1、§8.16 accepted `5d7400a`)+ BORD-22(GC-5-T2)+ PTN-22(GC-5-T3)。COND9 は PTN-22 からの reduction packet に降格。**A.5a は PTN-22 受理まで open** | **withdrawn → 再設計中(§8.15 追記)** |
| GC-4A.5b PBK22-RESTART | A.5a/A.3a | g-small ⇒ 実 root/pole 排除 ⇒ zf_witness 再選択(ZF-2 再実行)⇒ fresh principal branch。cell 境界 handoff | open |
| GC-4A.5c PBK22-CHAIN | A.5a/A.5b | 閾値二分岐(σ ≥ τρ⁹/D_ch → (c-ii) 型 / σ < → chain)、初回のみ ρ⁻⁹、D_ch = C_init·B^{N_hop+1} ledger、深平坦 kernel 完成(QR5 P3 ledger 移植) | open(**注記 2026-11-10**: §8.51 追記 2、§8.53 (C29-1)、§8.56 UNITSTEP-NOGO(accepted `2ec9a0e`)を参照; statement の形の裁定待ち) |
| GC-4A.6 PBK22-ASM | A.5(:= 集約 {A.5a0, A.5a, A.5b, A.5c} — 本行で正式定義。§8.3/§8.4/§8.12 等の accepted 本文中の「A.5」参照はこの集約を指す)| 全場合合成・最終 γ・cost spec・GCRouteSpec 昇格・fail-closed tests | open |
| GC-4B.0 ADAPT31 | GC-3、c=3 FR、A.2b atlas | triple divisor adapter の feasibility(chart 付き Weierstrass certificate — 接触次数 ≤ 5 だけでは足りず collar 内総零点数/valency が必要。**供給源 2 系統(prepared tree triple / radial 混成 3 原子和)の両方を scope に含む** — GC-4C.0 (3) 表。失敗は 3|1 の重大 no-go 信号)。**go/no-go 最小集合** | **accepted(§8.9、R-GC4B0 R8 PASS、fixed SHA `eee39bf`。受理時は TN-3 条件付き go — TN-3 は GC-5-T1(`906bd1a`)で解消し、条件解除 = feasibility go)** |
| GC-4B PBK-31 | B.0、GC-4A 系 | `3|1` kernel 本体。c=3 child certificate を消費し、旧 U_F/SVD 係数へ戻らない | open |
| GC-4C.0 SIG-AUDIT | GC-2/3 | 原子レベル radial signature の完全列挙(8)・margin 安定性・A/B/C dispatch 表・irreducible endpoint 特定・transition 有界性。**go/no-go 最小集合** | **accepted**(R-GC4C0 R3 PASS、fixed SHA `aa95124`) |
| GC-4C PBK-M4 | C.0、GC-4A/B | 多分岐 node kernel 本体(`[4]` held + separated compact + dispatch 接続) | open |
| GC-5-T0 BORD-3 | c=3 資産(補題 W_c/W′、FR-S1′ §8.4/A′-4 (L-d)、FR-S1″ §9.3–9.5 (L-d)、Fock RKHS 評価、2 原子 confluent 補題 (B3-4a)) | 3 原子 border 極限の**点一様 ord ≤ 5**(moving-center sequence 形 — TN-3 の消費補題。consult #13 で独立 packet 先行と裁定) | **accepted(§8.10、R-BORD3 R6 PASS、fixed SHA `87863cc`)** |
| GC-5-T1 TN-3 | GC-5-T0 | 比較補題 TN-3 本体 — **BORD-3 の (B3-2)–(B3-4) が任意列に対して証明されたため curve selection は不要化**(consult #13 α′ の部分解析幾何は消滅)。列の対偶だけの短い系 | **accepted(§8.11、R-TN3 R2 PASS、fixed SHA `906bd1a`)** |
| GC-5-T2a BORD22-ATLAS | GC-5-T0/T1 資産、A.5a1(interface — accepted `5d7400a`)、GC-2/GC-3 | **有限 chart coverage theorem**(consult #16 で T2 を 3 分割): within-child merge/prune 反復 + cross-child matching(合算禁止 — 相殺記録のみ)、support rank routing、root/child 3-scale rate atlas(比の再帰 blow-up で有限)、QR/outer-inner common-zero/denominator chart、**W_zf 静的被覆(W ∖ Σ の被覆 + 移管領域 Σ の帰属排反 — bubble-routing 被覆補題)**。受理条件 = 「任意の admissible T3 列が lower-rank / QR exit / 有限 chart のいずれかへ必ず入る」の一主張のみ | **accepted(§8.17、R-T2A R9 PASS、fixed SHA `08c2d0e`)**(A.5a blocking obligation — T2b/T2c/T3 受理まで A.5a open) |
| GC-5-T2b BORD22-FRAME | —(集約行: T2b := {T2b-0, T2b-i, T2b-ii} — consult #17 で 3 分割)| **tree-Newton 経路は R-T2B R1(blocking 6)で撤回** — 再設計 = **J⁹-SVD/graph frame + framed \| overflow 二択**(§8.18 追記)。構造原理(carrier 成分直交 block 対角・二段正規化)は存置し下位 packet が再消費 | **withdrawn → 再設計(3 分割 — 下 3 行)**(A.5a blocking obligation) |
| GC-5-T2b-0 GAUGE-SCALE-ADAPTER | GC-5-T2a(accepted `08c2d0e`)、FR §8.4 gauge section、§8.9 追記 | **atlas_witness-v1 → frame_input-v2 の前処理補題** — common_gauge_record-v1(pivot leaf・同一 U_n の pair 両成分適用・scalar 吸収表・全 4 原子の K_{δ_ℱ,R_ℱ} 所属 evidence・strong section evidence)+ **node_scale_bridge**(d_parabolic / t_increment の型分離 — d²/2 ≤ t ≤ (√5/2)d、統一しない)+ **TR3(root_far \| root_collapse) versioned sublabel**(T2a 非改変の下流拡張) | **accepted(§8.19、R-T2B0 R3 PASS、fixed SHA `7103b2e` — 箱前提の供給は §8.22 (CC-5) で解消(frame_input-v2.1)[R-T2BII R1-05])** |
| GC-5-T2b-i HEAD9-ACTUAL(旧 HEAD9-FRAME は §8.20 で撤回)| T2b-0(accepted `7103b2e`)、(B3-4) RKHS 規約 | **実 defect 限定の moving-center 二択**(consult #18 — full-span V_n 単位球の strong compactness は PTN-22 が消費しない過剰目標として非目標化): β_n := ‖J⁹_{ζ_n}f_n‖ の **head_good(weak/compact-open 極限 f_* ≠ 0・ord_{ζ_*} ≤ 9)\| head_overflow(typed candidate — PS-9 detected は生成しない、橋は T2c-ov)** | **accepted(§8.21、R-T2BIA R1 PASS、fixed SHA `e5de2f6`)** |
| GC-5-T2b-ii CARRIER-CHART(旧 CHART-FRAME を consult #18 で再定義 — defect 側 chart 消費表の義務は削除(defect は weak 化))| T2b-i(accepted `e5de2f6`)、T2b-0(accepted `7103b2e`)、§8.10 (B3-4a)/(B3-3)/(B3-4)、FR §8.4 | **carrier 側の完結**: 成分別 1/2 原子 strong frame(分離原子・(B3-4a))、⊕ block 対角 Gram の一様床(閉 compact chart constructor 上の下半連続 inf)、**箱供給補題**((CC-5) Möbius margin — T2b-0 の箱前提 obligation を standard box + frame_input-v2.1 で解消 [R-T2BII R1-05])、**raw 再主張系**(gauge の pointwise 移送禁止 — EW-B) | **accepted(§8.22、R-T2BII R3 PASS、fixed SHA `ccb1b6d`)** |
| GC-5-T2c BORD22-FLOOR | T2b 完結(T2b-0 `7103b2e` / T2b-i `e5de2f6` / T2b-ii `ccb1b6d`)| moving-center **projective order ν_ζ = ord(f_*) − min_i ord(B̂_{i,*}) ≤ 9(defect-order 形 — 和の極限は経由しない)**(主張値は予算 9 — D_W*(4) = 8 の sharp 化は別 packet、consult #16)+ 量的連鎖((χ, c₀) ごと — defect: **eventual** ‖J⁹f_n‖ ≥ σ₀(χ,c₀)/2 ≥ (σ₀(χ,c₀)/(2C_R))sup、carrier: 十分先の n で min_{W_core,n(ρ)} max_i\|B̂_i\| ≥ m_C(χ,c₀,ρ)/2 — eventual、上界 M_C = C_R は全 n pointwise)+ 対偶(eventual 形)。ここで BORD-22 を accepted 化。**+ 3+1 mixed-span valuation lemma**(consult #17)。**消費は head_good 枝のみ・floor_input-v1 経由で vanish_flag = none 限定・ρ ≤ r_{S,n} eventual evidence 必須**(head_overflow は T2c-ov へ — 循環なし、consult #18 / R-T2C R7)| **accepted(§8.23、R-T2C R8 受理 SHA `15b272e`、8R)** — **BORD-22(T2 chain)完成**(A.5a blocking obligation は T3 PTN-22 受理まで維持)。**注記(SIGMA0 P7)**: (FL22-1) の pair ごとの床は §8.45 (FB-3)(i)、chart 水準は (U_chart) 付き((FB-3)(ii)); **open item**: (U_chart)/L8・(FL22-2)(c) の閉じ方 — §8.46 (RU-3)(iii)、§8.47、§8.49 (C27-2)(C27-5)(有界中心列は L8-SEQUENCE-FLOOR(b)、逃避列は FAR-WINDOW 候補; orange 裁定待ち) |
| GC-5-T2c-ov OVERFLOW-PS9-BRIDGE(集約 — **consult #22 で 2 分割**、下 2 行) | T2c、§8.16 (PS-9) | **head_overflow_candidate → PS-9 detected の変換**(実 raw defect の window/carrier/denominator を結合し、同一 raw data で ‖g‖_S/((s/L)⁹‖g‖_W) → 0 またはその既証明同値量を示す)。**返り値は detected \| not_proven** — 橋が閉じない場合は `unresolved_head_overflow` で止め、detected を生成しない(consult #18)。**consult #22(Sol)裁定**: 読みは (a) no-go 検出器であって contradiction lane ではない — β_n → 0 は違反(R_n ŝ_n⁹ → ∞)と**同じ向き**で、L9/L13/L20/L27 を矛盾で吸収しない。countersequence 起源の overflow から detected を生成することは (RC-4) により循環(仮定の言い直し)なので禁止。配置 = T2c 後・T3 前 | **入力なし(型付き入力について)— critical path 外(SIGMA0 P7、§8.46 (RU-1)(RU-3)(i)(RU-6))**; 全 countersequence の coverage は非主張((RU-1) scope、§8.47); 条件付き橋と not_proven 記録は保持 |
| GC-5-T2c-ov-1 OVERFLOW-SOURCE-SPEC | T2c-ov、§8.21 (HA-4)、§8.23 (FL22-1)、§8.29 (RC-4)、§8.33 L9/L13/L20/L27 | **型・source authority・provenance のみ**: source constructor `realized_diagonal((FL22-1) σ₀ = 0 の対角列 ref — 実現族)\| countersequence_lane(L9 \| L13 \| L20 \| L27, selector ref)`、出力 `overflow_resolution-v1 := detected(ps9_evidence, realized_family_ref) \| unresolved_head_overflow(COUNTERSEQUENCE_ORIGIN \| RATE_MISSING \| DENOMINATOR_CONTROL_MISSING \| PROVENANCE_MISSING)`(not_proven は PS-9 の第三 variant にしない — router の unresolved 作業状態)。countersequence_lane は現状 **COUNTERSEQUENCE_ORIGIN で終端** | **accepted(§8.34、luna `7788dca` R-T2COV1 R4、4R)**(見積 2–3R → 実績 4R)。**注記(SIGMA0 P7)**: 型付き入力については 2 系統とも入力なし — §8.46 (RU-1)(RU-3)(i) |
| GC-5-T2c-ov-2 OVERFLOW-RATIO-BRIDGE | T2c-ov-1 | D_n(t) := max_i \|B̂_{i,n}(t)\| に対し δ の exact 相殺と ‖g_n‖_S/(ŝ_n⁹‖g_n‖_W) ≤ (sup_W D_n / inf_S D_n)·‖f_n‖_S/(ŝ_n⁹‖f_n‖_W) を証明し、sup_W D_n / inf_S D_n = O(1) と ‖f_n‖_S/(ŝ_n⁹‖f_n‖_W) → 0(≈ β_n = o(ŝ_n⁹‖f_n‖_W) の scaled-jet 制御 + Taylor 剰余の相対評価)を realized family 上で示す。**stop/go gate**: R1–R2 で rate / denominator 制御が供給不能と判明したら not_proven で終了し closure 工程を止めて再設計(Sol #22: 全 closure の**単一最高リスク** — consult #18 で撤回した full-span compactness の代替数学が未存在の可能性) | **accepted(§8.35、luna `f1c7c3b` R-T2COV2 R3、3R)— gate 判定 = not_proven**: 比較不等式と Taylor–Cauchy 還元は受理、denominator / rate / limit-realization の 3 evidence とも現行 (FL22-1) record では供給不能。**stop/go 裁定(orange 2026-09-03)= (α)**: fl22_1_record-v1.1(rate 付き対角列)を試す。**Sol consult #23 の判定**: σ₀′ := inf liminf β_n/‖f_n‖_W 案は**採択不可**(window_mass を消したのではなく未制御の s_n/‖f_n‖_W に移しただけ; 負枝に必要な量は β_n/(a_n·min(a_n, h_n)⁹) → 0、a_n := ‖f_n‖_W、h_n := 許容窓幅)。(α) は v1.1 一枚では閉じず **5 packet 15–26R**(①centered-subwindow closure((PS-4) の zf/we9/d10/W_zf 継承、3–5R)②scale-feasibility dichotomy(h_n 込み、3–5R)③realized diagonal + core producer(3–5R)④positive branch consumers の再証明(4–7R)⑤overflow bridge integration(2–4R))。①②が閉じるまで §8.35 の not_proven を維持。**規模の再裁定(orange 2026-09-03)= ①②まで着手して再評価**(③–⑤の GO は①②受理後に改めて)。**Sol #24(2026-10-16)**: ①には (PS-4)-v1.1 の spec packet の先行が必要。α 全体には「小さい jet を持つ実現列が許容 source 中心と十分な余白を持つ」という中心選択の数学的不足(consult #19 追記 (iv) の既知 obligation)が別に残り、4 packet(9–16R)を通しても閉じない — not_proven 維持、次の一手は orange 裁定。**注記(SIGMA0 P7)**: realized_input は居住せず(型付き候補について)、not_proven 記録は空虚な条件付き橋として保持 — §8.46 (RU-3)(i)(RU-6) |
| GC-5-α1 SOURCE-WINDOW-CLOSURE(consult #23 ①、旧名 SUBWINDOW-CLOSURE) | §8.5 (ZF-3)、§8.12 d10、§8.13 we9、§8.16 (PS-4)、§8.17 (AT-3)、§8.27 [R-T3A2 R2-02] | **(PS-4) の source 窓 S(閉、契約ごとのパラメータ)と zf 窓 S_zf(半開 ρ/13)の区別を正しく読み、同一 zf/d10/we9 witness の下で source 窓を S′ = [c′ − s′/2, c′ + s′/2] ⊂ S_zf(flag = contained)に取り直す constructor** を登録(出力は (PS-4) v1 の instance — versioned 型なし)。R1 版(zf 窓の部分窓を source 窓に昇格)は撤回。**副産物(型の事実)**: S′ ⊂ S_zf ⊂ collar かつ W_core ⊂ W_reg = W ∖ (collar ∪ …) ⟹ S′ ∩ W_core = ∅ — §8.35 (OB-2) の source_in_core は (PS-4)-valid な source 窓では構成不能、分母制御は collar 上の床(③の義務)に置き換える必要 | **drafted(§8.36、R-A1 R2 差し戻し blocking 3 — (PS-4) の source 窓/zf 窓の関係が受理済み本文で未定義、(PS-4)-v1.1 の先行が必要)**、見積 3–5R(Sol #23)→ Sol #24: v1.1 受理後 1–2R。**注記(SIGMA0 P7、§8.46 (RU-5)(RU-6))**: 型付き入力(compact 中心域を持つ列)については overflow 候補が構成不能(§8.46 (RU-1)(RU-3)(i)); 全 countersequence の coverage と中心非有界の残余ケースは未解決(§8.46 (RU-3)(ii)、§8.47)。状態は drafted(R-A1 R2 差し戻し)のまま — 撤回・凍結継続は orange 判断 |
| GC-5-α2 SCALE-FEASIBILITY(consult #23 ②) | α1、§8.23 (FL22-1)(FL22-2)、§8.35 | 許容窓幅 h_n(zf 窓 S 内・core 内の ζ_n の量的余白)込みの二択: β_n/(a_n·min(a_n, h_n)⁹) → 0 型の量の inf-liminf 二分と、負枝の rate 付き対角列 | open(α1 受理後 — Sol #24: 「与えられた中心・余白・mass・分母制御の下で scale を選べる条件」の条件付き lemma に再定義。中心族の確保は含まない)、見積 3–5R(Sol #23/#24)。**§9 CENTRE-PROBE(2026-10-23)**: 純指数 model の compact box に overflow instance なし(inf β ≈ 6e-7 > 0、角由来)— α の前提(実現 overflow 列)に instance が無い。継続可否は orange 裁定。**注記(SIGMA0 P7、§8.46 (RU-6))**: 型付き候補については α1 行の注記と同じ(§8.46 (RU-1)(RU-3)(i)); 残余ケースは未解決((RU-3)(ii))。状態は open のまま |
| **(PS-4)-v1.1 WINDOW-ANCHOR-SPEC(候補 — Sol #24 Q3)** | §8.16 (PS-4)、§8.5 (ZF-3)、§8.12 d10、§8.13 we9、§8.24 window_contract_r、§8.27 [R-T3A2 R2-02]、consult #19 追記 (iv) | source 窓 S / zf_scope(A := closure(S_zf)、C_zf := {dist(z, A) ≤ r_S})/ jet_anchor(we9/d10 が同一 zf witness を参照する証拠、t₀・λ・ℓ_ext は anchor 側)を分離し、flag の意味を固定(identical = S = A の区間幾何一致、contained = S ⊊ A、disjoint-forbidden = 部分重複も含め有効 instance を生成しない)。v1 instance の無条件埋め込みは不可 — (AE-4) 型の読み依存・証拠依存 adapter。consumer 対応表(ZF-3/D10/WE9 は数学維持+anchor 結合、AT-3/FL22-2 の collar 参照先は S_zf 固定、PS-7/PS-9 は identical instance のみ to_v1 経由・contained への C₂₂ 自動適用禁止、§8.34/§8.35 overflow は v1 専用(再型付け義務の登録のみ)、α は v1.1 上で再起草、window_contract_r は再型付け、RS-1 は既存 countersequence の窓を差し替えない)。α と独立に consult #19 追記 (iv) の中心不一致 obligation の前提整備 | **受理(§8.37、R-PS4V11 R4 ACCEPT、fixed SHA `ee547d7`、4R、blocking 計 5 件)**(orange GO 2026-10-22、見積 3–5R(Sol #24)どおり) |
| **GC-5-SIGMA0 HEAD-FLOOR(candidate — consult #25、§8.38)** | §8.20 追記(ℱ_γ compact embedding)、§8.21 (HA-1)(HA-2)、§8.22 (CC-5)(CC-6a)、§3.1 (W_c-4)、§8.23 (FL22-1)、§8.33 L9/L13/L20/L27、§9 CENTRE-PROBE | per-chart jet 床 **σ₀ > 0**(原子箱と中心域に依存、c₀ 非依存)で head_overflow 枝を型で空にする。経路 ④: L = T₄⁸T₃⁴T₂²T₁ の一括消去 → 三角一階系の放射線評価 → ℱ_γ 有界 → compact embedding で強 compactness → 正規直交基底の Wronskian e^{Σq}P_n(deg ≤ C(r,2))の極限保存 → (W_c-4) で ord ≤ D_W(r) ≤ 9 → σ₀ > 0。packet P0–P7(上表) | orange GO(2026-10-23: P0 → P1–P4、P0 後に再評価)。**P0 受理(§8.39、R-P0 R4 ACCEPT、fixed SHA `f1252ea`、4R、blocking 計 4 件)** — 判定: 入力族は多項式商族 sigma0_family = {F/D}(D は係数球面で正規化、零点位置の制限なし、枝別因子 P_i の共通因子; 純 4 原子和は D = 定数の層)、P5 は必要に確定。**P0 後の再評価: orange 裁定 (a)(2026-11-05)— P1–P4 を純原子族(sigma0_family の D = 定数層)で固め、P5 で商族 sigma0_family へ持ち上げる**(推奨根拠は §8.40 (AN-5) を参照; 正規化のずれ ‖F‖_ℱ = 1 / ‖F̃‖_ℱ = 1 は (IC-6)(d) として既に義務化)。**P1 受理(§8.40、R-P1 R3 ACCEPT、fixed SHA `d6b5284`)**。**P2 受理(§8.41、R-P2 R2 ACCEPT、fixed SHA `b1540e0`、同一 SHA で 2R)**。**P3 受理(§8.42、R-P3 R1 ACCEPT、fixed SHA `801767b`、1R)**。**P4 受理(§8.43、R-P4 R2 ACCEPT、fixed SHA `51ee349`、2R)**。**P1–P4(純原子層 = sigma0_family の D = 定数層)完了 — orange GO 範囲(P0 → P1–P4)の終端。実績 8R(P1 3 + P2 2 + P3 1 + P4 2、見積 6–11R 内; blocking 計 4 件のうち数学的 1 件 (AN-5)、定義整合 1 件 (JF-2)、手続き 2 件)。P5(商族 sigma0_family への継承)は orange GO(2026-11-05)— **P5 受理(§8.44、R-P5 R2 ACCEPT、fixed SHA `b0f1fee`、2R、blocking 計 1 件)**; **P6・P7 は orange GO(2026-11-05「先へ進んで」)— P6 受理(§8.45、R-P6 R2 ACCEPT、fixed SHA `78c9e70`、2R)**(現行利用範囲は §8.54 P6-CENTRE-RESCOPE — accepted `603567b`); **P7 受理(§8.46、R-P7 R3 ACCEPT、fixed SHA `6590fe1`、3R、blocking 計 6 件 = すべて手続き; 現行の読みは §8.55 P7-CONSUMER-CORRECTION — accepted `79a55ef`)— overflow lane L9/L13/L20/L27 は型付き入力について空、realized_diagonal は型付き候補なし(橋の仮定下)、(U_chart)/L8・(FL22-2)(c) は open item。SIGMA0 P0–P7 完了 — 「先へ進んで」の GO 範囲の終端。並列 session(orange 許可 2026-11-05): CENTRE-COVER 監査(read-only)と C0-COORD 起草(別 branch)を実施中; ROUTE-PROD / T3b / T3c / (U_chart) の閉じ方は orange 裁定・新たな GO 待ち**。; **consult #26(Sol、2026-11-05)→ §8.47 設計記録 + **CENTRE-COVER 監査追記(2026-11-06)**(次の GO 候補は同節)**; **座標規約: luna 裁定 = 本文で未確定(§8.47 追記 2)→ orange 裁定 B(絶対)、Sol #27 送付、CENTRE-COVER-1 は Sol 回答まで保留 → **consult #27(Sol、2026-11-06、§8.49)**: 規約 α(= B)、絶対床は有界中心列に有効・逃避列は未解決(FAR-WINDOW 候補、§8.49 (C27-4))、訂正 packet 4 本(CONVENTION-NOTE / T3a0-BOX-CORRECTION / P6-CENTRE-RESCOPE / P7-CONSUMER-CORRECTION)→ CENTRE-COVER(v2.2 基底、§8.47 追記 1 の CENTRE-COVER-1 案を置換)→ L8(b) の順、暫定 23–38R(FAR-WINDOW 込み 29–50R); 本線の現状 = 有界中心列についての結果; 次の GO は orange**; **consult #28(Astra、2026-11-06、§8.51)**: 遠方窓で支配交代・完全相殺・高速振動が起こる、bubble 族で違反度が発散(typed 反例かは未照合 → FW-WITNESS-AUDIT 2–3R; **照合済み 2026-11-10、§8.51 追記 2** — 型で排除済みとも typed 反例とも認定できず; q_band 判定は §8.53 (C29-1) で訂正)、(E-w) への別出口 EW4-DIRECT 候補(1–2R + 2–3R)— packet 選択は orange; **consult #29(Astra、2026-11-10、§8.53)**: (PS-7)・単位 step の statement の形、量化域、(E-w) への出口の設計記録 — orange 裁定 2026-11-10: EW4 を先に確かめる・単位 step の no-go は査読 packet に(§8.53 追記; §8.56・§8.57 は accepted、frame 側の依存の監査は同追記 FRAME-DEP-AUDIT; route 決定記録の改訂は未決)**。** 見積 P1–P4 6–11R、接続込み 14–25R(Sol #25) |
| GC-5-C0-COORD C0-COORDINATE-IDENTITY(候補 — Sol #22 は「今やる」推奨) | §8.22 (CC-3)、§8.19 scalar absorption、§8.24 c0_witness-v1、§8.30 (AT-2) coef_vector、§8.33 L23 | 3 つの係数 vector の**等式ではなく可換な変換記録** c^{AT}_n →(diagonal nonzero absorption)→ c̃_n →(ℓ²-normalization)→ ĉ̃_n を型化し、compact chart 上で absorption scalar が上下一様に離れることを示して AT-2 interior と ĉ̃ の非退化を対応付け、(CC-3) と c0_witness-v2 が**同一の canonical ĉ̃ object** を参照するようにする ⟹ interior_floor.present(c₀^{seq} > 0) ⟹ c₀(config_n) ≥ c₀^{seq} eventually ⟹ L23 が型上空。単一 authoring location と identity ref の整備込み | **accepted(§8.48、R-C0 R2 ACCEPT、fixed SHA `6300dcb`)**(見積 3–5R(Sol #22)→ 実績 2R) |
| GC-5-T3 PTN-22 | GC-5-T2c | **projective/weighted 二窓比較** ‖g‖_W ≤ C₂₂(L_C/s)⁹‖g‖_S(interval-scale Remez + denominator floor の合成 — statement 登録 = §8.16 (PS-7)、出力 = (PS-9) valid \| nogo)。**consult #19(Sol)で 3+1 分割**: T3a0 → T3a → T3b → T3c(下 4 行)— 本行は集約。**指数 9 は全経路一回払い**(hop ごと Remez は (L/s)^{9N} を生むため禁止 — Sol 裁定) | open(集約 — **A.5a blocking obligation**、受理まで A.5a/A.5b/A.5c/A.6 open) |
| GC-5-T3a0 PTN-LOWER-FACE | (AT-2) exit 行および chart 枝の非 exit config(synthetic_face の親 — GC-5-T2a)、BORD-3 `87863cc`/TN-3 `906bd1a`、**GC-5-T2b-ii (CC-3) の c₀ witness 構成・GC-5-T2c の c₀ 固定量化規約**(face_approach の c₀ evidence 消費 [R-T3S R3-04])(GC-5-T3 行は親 = 包含であって依存ではない [R-T3S R1-05]) | support rank ≤ 3 の **projective 二窓比較 base**(well-founded support-rank induction の底 — window_contract 継承・projective denominator・rank-4 近傍の摂動安定性。statement = §8.24 (TS-1) — **登録 accepted `dfc572b`(R-T3S 7R)**。**c₀→0 循環切断の要**: atlas lower-rank exit ⇒ 解決済みとしない — consult #19) | **accepted(§8.25、R-T3A0 R8 受理 SHA `ca11257`、8R — 見積 3–5R 超過: R3〜R7 は synthetic face の型全域化)**(A.5a blocking obligation は T3 集約の受理まで維持)。**注記(2026-11-06)**: §8.25 (LF-2) from_standard_box_premise と (LF-0)「T₀ 撤廃」は luna 座標裁定で versioned 訂正対象(§8.47 追記 2)— **訂正の正本は §8.52 T3a0-BOX-CORRECTION(撤回・限定の範囲、型の一覧、査読状態は GC-5-T3A0-BOX 行と §8.52); 受理状態は維持** |
| GC-5-CONV-NOTE CONVENTION-NOTE(consult #27 訂正列 ①、§8.49 (C27-5)) | §8.9 追記、§8.10 (B3-1)、§8.22 (CC-5)、§8.39 (IC-3)、K2 §3 設定、§8.47 追記 2(luna 裁定 Q1/Q4(a)) | standing 束縛の座標規約を**絶対 Fock 変数**に確定(orange 裁定 B、Sol α)、受理済み 12 箇所の読み表(1 行 1 主張)、B_j^{(t₀)} = B_j + A_j t₀ の正本、型 box_coordinate-v1 / centred_coefficient-v1(登録のみ)。不等式・撤回なし(撤回は T3a0-BOX-CORRECTION / P6-CENTRE-RESCOPE) | **accepted(§8.50、R-CONV R2 ACCEPT、fixed SHA `43e4846`、2R、blocking 計 2 件 = (CN-2) の閾値の例示誤り 1・注記の再記述 1)— 座標規約 = 絶対 Fock 変数で確定、B_j^{(t₀)} = B_j + A_j t₀ の正本、読み表 12 行** |
| GC-5-T3A0-BOX T3a0-BOX-CORRECTION(consult #27 訂正列 ②、§8.49 (C27-3)(C27-5)) | §8.50 (CN-1)(CN-2)(CN-4)、§8.25 (LF-0)(LF-1)(LF-2)(LF-4)(LF-6)、§8.32 [R5-01][R5-02](RS2-1)、§8.33 (RC2-2)(RC2-3)(RC2-7)、§8.34 (OV-4)、§8.46 (RU-2)、§8.48 (C0-0)(C0-1)、§8.47 追記 2(luna 裁定 Q2/Q4(d)) | 受理済み T3a0 の部分撤回: (LF-2) from_standard_box_premise は box_fit の evidence を構成しない(撤回)、(LF-0)「T₀ 撤廃」は box_fit 付き要素限定、(LF-6) (α) の現行利用は approach_ratio_bound-v1 付き要素限定(根拠と数値例は §8.52 (BX-1)・受理記録); versioned 型 box_fit-v1.1(explicit のみ)/ face_hypotheses-v1.1 / lower_face_input-v2.1 / ptn_lower_face-v2.1 / approach_ratio_bound-v1 / face_approach_witness-v2.2 / absorb_via_t3a0-v1.3 / lane 表 v2.1(L1-v2.1 / L10-v2.1 / L21-v2.1)/ remez_ready-v1.3 / t3_gate-v1.4 / route_closure-v2.2; evidence 不成立要素は L21-v2.1(REF-MISSING / CTX-MISSING)(型の事実; 遠方窓の coverage 修復ではない)。不等式なし | **accepted(§8.52、R-T3A0BOX R3 ACCEPT、fixed SHA `9534c93`、3R、blocking 計 2 件 = 型の接続; 訂正列 ② 完了)** |
| GC-5-P6-RESCOPE P6-CENTRE-RESCOPE(consult #27 訂正列 ③、§8.49 (C27-3)(C27-5)) | §8.45 (FB-0)–(FB-8)、§8.44 (QI-6)、§8.21 (HA-1)(HA-2)、§8.23 (FL22-1)、§8.39 (IC-4)、§8.50 (CN-1)、§8.47 追記 1・追記 2(luna 裁定 Q3/Q4(b)(d)) | 受理済み P6 の現行利用範囲の限定: 列共通床 β_n ≥ σ₀^𝒢 と head_good の確定は centre_bound_evidence-v1 付きの列(index 集合 N′ 上)に限る; 所属 (FB-1)・条件 (U) 付きの (FB-3)(ii)・c₀ 非依存は維持; versioned 型 centre_bound_evidence-v1(common_disc \| bounded_centres、producer 非主張)/ head_floor_certificate-v1.1 / good_witness-v1.3 / head_outcome-v1.3 / beta_floor_link-v1.1。新しい不等式なし | **accepted(§8.54、R-P6RESCOPE R1 ACCEPT、fixed SHA `603567b`、1R、blocking 0; 訂正列 ③ 完了)** |
| GC-5-P7-CONSUMER P7-CONSUMER-CORRECTION(consult #27 訂正列 ④、§8.49 (C27-3)(C27-5)) | §8.46 (RU-0)–(RU-9)、§8.54 (PR-1)(PR-2)(PR-3)、§8.52 (BX-2)(BX-4)、§8.21 (HA-1)(HA-4)、§8.33 (RC2-2)(RC2-6) | 受理済み P7 の P6 参照を列単位の中心 evidence 付きの現行契約へ接続: lane L9/L13/L20/L27 の空性と (RU-3)(i) は型付き入力・型付き候補について維持、「(U_seq) は型から自動」は型の前提の意味に限定; versioned 型 lane_emptiness-v1.1 / head_outcome_adapter-v1.3 / route_closure-v2.3 / remez_ready-v1.4 / t3_gate-v1.5 / route_update-v1.1。新しい不等式なし | **accepted(§8.55、R-P7CONS R1 ACCEPT、fixed SHA `79a55ef`、1R、blocking 0; 訂正列 ④ 完了 — 訂正列 ①–④ は全て受理)** |
| GC-4A-UNITSTEP UNITSTEP-NOGO(§8.53 (C29-1)(C29-5)、orange 裁定 2026-11-10) | §8.2 (BRF-1)–(BRF-5)・§8.2.5、§8.3 (F2²-2)–(F2²-4)、§8.1 (1)(3)(5)、§6.3、§7.1、FR §10.3、§8.4 (EX-4)、§8.6 (N-0)(N-6)、§8.7 (v-a)、§8.15 追記 | unitstep_nogo-v1(§8.56 (UN-9)): 4 原子族の補題 (UN-2)、§8.2・§8.3 の設定との照合表 (UN-3)、帰結 (UN-4)、signature と dispatch の注意 (UN-5)、q_band 座標の計算の記録 (UN-6)。受理済み主張の撤回なし | **accepted(§8.56、R-UNITSTEP R3 ACCEPT、fixed SHA `2ec9a0e`、3R、blocking 計 3 件 = 照合表の網羅 1・記述 2)** |
| GC-7-EW4 EW4-RAW(§8.51 (C28-2)(D)、§8.53 (C29-3) ⑦、orange 裁定 2026-11-10) | §8.40 (AN-0)(AN-1)、§8.41 (RC-0)(RC-1)(iii)、§8.50 (CN-1)(CN-4)、FR §10.2 (E-w)・§10.8 補題 EW、§7.2 | ew4_raw-v1(§8.57 (EW-8)): 受理済み §8.40・§8.41 の系 (EW-1)、(E-w) 形との対応 (EW-2)、入力と出力の型 (EW-3)(producer 非主張)。c = 4 の (E-w) は非主張 | **accepted(§8.57、R-EW4RAW R2 ACCEPT、fixed SHA `83c1850`、2R、blocking 計 1 件 = 記述)** |
| GC-5-T3a PTN22-ROUTE(集約) | T3a0 `ca11257`、**T3a-1 / T3a-2 / T3a-3 / T3a-4(下 4 行 — 集約の受理は全子行の受理を要する blocking dependency)** | 境界 routing 完備化。**consult #20(Sol)で 4 分割**(下 4 行)。consult #19 の「one_sided ⇒ c₀→0 吸収補題」は**撤回**(CONF chart の反例: C₂ = c(e^{q_a} − e^{q_b}) は \|c\| ≥ c₀ でも ‖C₂‖_ℱ ≍ \|c\|t → 0 — CC-3/CC-7 の欠陥ではなく #19 下流推論の誤り)。one_sided は独立 routing(block_dominant \| inner_window → T3b)、deep-flat は HEAD9 exact norm 正規化を消費、violation_sequence-v1 の前に floor 非依存の ptn22_countersequence-v1 を置く | open(集約 — A.5a blocking obligation — T3 集約経由)、見積 14–24R(#19 の 2–4R は撤回) |
| GC-5-T3a-1 PTN22-ROUTE-SPEC | T3a0 `ca11257`、§8.17 atlas_witness-v1(T2a `08c2d0e`)、§8.21 head_outcome-v1(T2b-i `e5de2f6`)、§8.22 carrier_witness-v1(T2b-ii `ccb1b6d`)、§8.23 消費契約(T2c `15b272e`)、§8.24/§8.25 v2 型群 | raw countersequence 型・決定順(排他・網羅は T3a-4 の証明義務)・t3_gate-v1・floor_certificate・既存型への adapter — **登録のみ**(PTN-SPEC 方式) | **accepted(§8.26、R-T3A1 R6 受理 SHA `6557d6b`、6R)**(A.5a blocking obligation は T3 集約の受理まで維持) |
| GC-5-T3a-2 ONE-SIDED-INNER | T3a-1 `6557d6b`、§8.22 (CC-2)(CC-4)(CC-7)、§8.3 (F2²-2)(F2²-3)、§8.10 (B3-4a) | 固定 c₀ での one_sided 反例の反映・block_dominant 証明(3.2)・inner_window の localization(窓中心 → 生存成分の零点)・T3b handoff | **accepted(§8.27、luna `61a14c1` R-T3A2 R8、8R)**(A.5a blocking obligation — T3 集約経由。見積 4–7R → 実績 8R) |
| GC-5-T3a-3 DEEP-FLAT-HEAD | T3a-1 `6557d6b`(§8.26 (N7)(N8)(RS-3)・route_context 段階型・restrict_carrier_witness)、T3a-2 `61a14c1`(§8.27 (OS-3a))、§8.17 atlas_witness-v1(chart label の閉世界)、§8.19 (AD22-0)(AD22-2)(AD22-3)(common_gauge_record・pivot 規約・strong section・sublabel)、§8.21 (HA-1)–(HA-6)、§8.22 (CC-2)(CC-3)(frame・d₀・λ_χ)(CC-6a)(CC-6b)(CC-7)、§8.23 (FL22-2)(a)(b)・(FL22-3)(逐語再利用)、(FL22-4)(one_sided 拡張 = (DF-4) 独立登録) | macro/micro cut(固定 geometry witness)・exact-norm HEAD9 adapter・deep_flat_floor-v1 の証明(選択部分列上・c₀ 非依存 — T2c 床の c₀→0 使用は循環なので新規床)・overflow handoff | **accepted(§8.28、luna `6b7133c` R-T3A3 R9、9R)**(A.5a blocking obligation — T3 集約経由。見積 5–8R → 実績 9R) |
| GC-5-T3a-4 ROUTE-CLOSE | T3a-1 `6557d6b`(§8.26 (RS-1)–(RS-5))、T3a0 `ca11257`(§8.25 (LF-4)(LF-6)(LF-7))、T3a-2 `61a14c1`(§8.27 (OS-1)(OS-2))、T3a-3 `6b7133c`(§8.28 (DF-0′)(DF-0″)(DF-6))、§8.21 (HA-2)、§8.22 (CC-7)、§8.16 (PS-9)、§8.15 追記(no-go 判定基準) | 全 node の排他・網羅証明(部分列規約)・t3_gate-v1.1(8 constructor — t3c_handoff 追加)の terminal への落着・absorb_via_t3a0-v1.1 と block_dominant の違反度矛盾導出(exact rank drop のみ、非 exact は LR-EXIT)・nogo → detected 変換 adapter(realized family 必須、不能なら unresolved)・violation_sequence-v2.deep_flat の identity 組立・countersequence 矛盾への統合(条件付き閉包 statement) | **accepted(§8.29、luna `104105e` R-T3A4 R6、6R)**(A.5a blocking obligation — T3 集約経由。見積 2–4R → 実績 6R。**open: LR-EXIT**(非 exact lower-rank exit の routing — Sol consult #21 で要素粒度案を採択、下 4 packet)) |
| GC-5-T2a-rd ATLAS-EXACT-EXIT | T2a `08c2d0e`(§8.17 (AT-2)(AT-4))、T3a-4 `104105e`(LR-EXIT 観察)、consult #21 | **atlas_witness-v2**(versioned): lower_rank exit を**要素ごとの exact rank drop**(step0 の exact merge/prune 後の Σm_i ≤ 3 または child 恒等零 — 極限退化を含まない)に限定し、係数退化 flag と退化集合 D は全 variant 共通の top-level metadata(atlas_witness-v1.1 で露出した (AT-2) 内部の係数 vector・flag への identity ref — v2 は再構成しない)に保持、極限でのみ退化する chart 列は **boundary chart** — §8.17 の安定化列 exit 読みを silently 上書きせず v2 で明示 | **accepted(§8.30、luna `62c150f` R-T2ARD R9、9R)**(A.5a blocking obligation — T3 集約経由。見積 2–4R → 実績 9R) |
| GC-5-T2b-iii C0-BOUNDARY-CARRIER | T2a-rd、T2b-0/i/ii、§8.22 (CC-3)(CC-6)、§8.27 (OS-3a) | **carrier_witness-v2**: 共通 c₀ を前提にしない geometric 部分(frame・strong section・Gram 床 λ_χ — (OS-3a) の c₀ 非依存 reading を producer 化)と、固定 c₀ を使う interior floor 部分の分離。(CC-3) の「chart 枝 ⇒ liminf|c_a| > 0」を「stabilized interior-chart context ⇒ …」へ限定する versioned 注記 | **accepted(§8.31、luna `b21b0fc` R-T2BIII R3、3R)**(見積 4–7R → 実績 3R) |
| GC-5-T3a-5 C0-BOUNDARY-ROUTE-SPEC | T2a-rd、T2b-iii、T3a0/T3a-2/T3a-3 | **route_context-v2**: chart_context_pre は config-level c₀(config_n) > 0 の列のみ要求(sequence-level 下界なし)、(N2) 後にのみ bounded(共通 c* > 0)/ vanishing(c₀ → 0)context を構成。既存 synthetic_face・(LF-6)・one_sided・deep_flat への adapter | **accepted(§8.32、luna `d632026` R-T3A5 R6、6R)**(見積 3–5R → 実績 6R) |
| GC-5-T3a-6 ROUTE-CLOSE-v2 | T3a-5 `d632026`、T3a-4 | lane 表の再証明(§8.32 (N5)-v2 の 3 分岐を lane 化、unresolved_tag-v1.1、terminal は t3_gate-v1.2)、**route_closure-v2 の構成**(remez_ready-v1.2 の全 route closure ref — §8.32 [R5-01][R5-02])、absorb_via_t3a0-v1.2 の (RC-3) 再証明、(RC-5) identity 組立の v2.1 版、**v2 lane 表で LR-EXIT record を生成しない**(tag union には後方互換で残す; CTX/REF 欠落は fail-closed 維持) | **accepted(§8.33、luna `71f5415` R-T3A6 R4、4R)**(見積 2–4R → 実績 4R)— **T3a 完了**(T3a0/T3a-1〜6 + T2a-rd/T2b-iii) |
| **ROUTE-PROD ATLAS-OUTER-ROUTING(open obligation 候補)** | §8.16 追記(設計記録)、§8.17 (AT-*)、§8.22 (CC-7)、§8.27 (OS-0)(b)、§8.31 carrier_witness-v2 | atlas outer routing([1:0]/[0:1] の成分射影 routing)の **typed producer**、または (OS-0)(b) の一致検証を norm 極限による side 決定へ置換する versioned 改訂。producer が無い現状では **interior・boundary 双方の one_sided lane が unresolved(ROUTING-PENDING)** のまま(§8.32 [R-T3A5 R1-02][R2-02]) | **候補(orange 裁定待ち — 登録は §8.32 R2 で追加、着手は未決)**。**Sol #22 推奨 = (ii)**(one_sided_norm_checked-v1(side, vanishing_norm_ref, surviving_norm_ref) の versioned constructor — (OS-1)–(OS-3) は norm 極限しか使わず、§8.16 の outer chart は零点近傍の空間 chart で別概念なので (i) は二種の outer を人工結合する危険; vacuous 化・deep-flat との二重計上なし、既存 decision order と selector provenance は維持)、見積 3–4R |
| GC-5-T3b PTN22-SCALE-HOP | T3a | **scale-covariant 床**: s_n→0 で固定 ρ が消える主縮小 regime(consult #19 の最危険点 1 位)— ρ_n ≍ s_n の core/bubble 分解・rescaled inner chart の carrier floor(s_n 非依存)・bounded-overlap で scale-neutral な有限被覆。statement = §8.24 (TS-2) — **登録 accepted `dfc572b`(R-T3S 7R)** | open(statement 登録済み・証明未着手 — A.5a blocking obligation — T3 集約経由)、見積 5–8R(Sol #22 再見積 6–10R — 従来見積はやや楽観)|
| GC-5-T3c PTN22-REMEZ-CLOSE | T3b、T3a-1(§8.26 violation_sequence-v2 — T3a-5 以降は **violation_sequence-v2.1**(§8.32 [R-T3A5 R1-03])を読む) | **violation_sequence-v2(fixed_chart \| deep_flat \| scale — §8.26 (RS-3))の各 variant で列-矛盾 schema を実行**(deep_flat / scale の adapter 義務込み)・δ 相殺・**interval-scale Remez 一回払い**(ν ≤ 9 は最終不等式でのみ使用)・C₂₂ = max_{finite routes}[C_geom·(2M_C/m̄_C)·C_Rem]・(PS-9) 出力 | open(A.5a blocking obligation — T3 集約経由)、見積 3–5R(Sol #22 再見積 4–7R)。**注記(2026-11-06)**: 窓位置一様の C₂₂ は未証明で、bubble 族の反証候補あり — §8.51 (C28-2)(C28-3); FW-WITNESS-AUDIT 照合済み(2026-11-10、§8.51 追記 2 — 判定は (PS-3) pairing margin の定義に依存し未確定; statement の形の裁定待ち; consult #29 = §8.53 — q_band 判定の訂正と出口候補の設計記録; packet は §8.56 UNITSTEP-NOGO(accepted `2ec9a0e`)・§8.57 EW4-RAW(accepted `83c1850`)) |
| GC-5 FR4-S1 | GC-1/2 | c=4 全 topology の exact J^{D_W(4)}-SVD frame、compact floor、tail、Gram、**TN-3(§8.9 比較補題)— GC-5-T1 で解消済み(`906bd1a`)** | open(**注記 2026-11-10**: frame 側の依存の監査は §8.53 追記 FRAME-DEP-AUDIT; SVD frame の要否についての consult #30 の設計記録は §8.58 — 採否は orange) |
| GC-6 ROUTE4 | GC-4A/B/5 | 全 unit interval がちょうど一つの resolved root route を持つ closed-world coverage | open |
| GC-7 ENV4/N4 | GC-6 | root-only assembly、T² budget、c=4 補題 N。**c=4 pathfinder 完結点** | open(**注記 2026-11-10**: (E-w) の形の norm 参照の評価は §8.57 EW4-RAW — accepted `83c1850`; frame 側の入力は未供給、経路の裁定は §8.53; 補題 N の直接の供給経路についての consult #30 の設計記録は §8.58 — 採否は orange) |
| GC-8 IND | GC-7 | 一般帰納の離散指標と定数 budget(leaf weight・support・valuation/flag の well-foundedness) | open |
| GC-9 CONFL | GC-8 | 全 rate-tree face の confluent injectivity、multi-scale exact factorization、tail | open |
| GC-10 PBK-IND | GC-4A/B/8/9 | (w_L, w_R) に関する prepared binary kernel 帰納 | open |
| GC-11 ASM | GC-10 | 全 tree の root-only route coverage と envelope assembly(child 二重積算なし) | open |
| GC-12 G1′ | GC-9/11 | 一般補題 N → NC → L2b/L3 → G1′ の接続監査(閉包文書側) | open |

工程見積り(Sol、2026-08-18): GC-0〜GC-4 go/no-go = 5–8 作業日、c=4 完結 = 2–3 週、
一般帰納込み全体 = fixed-SHA 査読込み 5–8 週。PBK 失敗で K_c 回帰なら +3–6 週。

## 5. GC-0 consumer audit(accepted — R-GC0 R1 PASS、fixed SHA `b8167d1`)

一般 c の枠(補題 N 一般版)を消費するのは閉包文書の次の 4 系統である。c≤3 の NC program
(閉包 §4.4.1、accepted)の依存構造を一般 c/一般 k に引き直す。

| 消費者 | 必要とする target(一般 c 版) | 形の決定 |
|---|---|---|
| 補題 N(一般 c)量化(閉包 §4.3.6 の一般化) | (N1) 部分列上の norm 収束(枠 → P_ℓΦ(ξ*)、deg P_ℓ ≤ D_W(c))/(N2) Gram 最小固有値の m 一様下界(部分列依存可)/(N3′) 元座標枠の遠方包絡/(N4) 定数の係数非依存(m₀ 存在のみ) | (N3′) は **(E-w) 形(exp((1−δ/2)|z|²/2 + C_lin(c)|z|))で足りる** — c=3 の実績と同型。多項式形 (E-d) は枠**内部**(再帰の子 certificate)にのみ現れ、外部 target ではない |
| L2a′(一般 c)束ね(NC-1 の一般化) | 反証部分列スキーム + (N3′)/(N4)。枠係数 ≤ λ^{−1/2}√r·S、log⁺ 分割 | (E-w) 形で足りる。D_W(c) = O(c²) の悪化は定数 C(c) に入るのみ(log⁺ 構造不変 — Sol 検討済み) |
| L2b/L3(一般 k)(NC-2/NC-3 の一般化) | cluster ごとの一般補題 N + G8(closed `dc76258`)+ L1-b。極限空間 V = span 導来原子、dim 保存(L0 + jet 独立性) | (N1)(N2) を直接消費(c≤3 と同型)。**cluster 数・cluster 内 c の合計 ≤ k で有限** — 帰納は c 単独でよい |
| 主定理 T / 系 C1(全 k) | T: 閉包(G_k) の指数多項式分類、deg P_c ≤ D_W(c)。C1: 半直線台 ∉ 閉包(G_k) ∀k | deg 上界は D_W(c) の**上界のみ**消費(sharp 不要)。C1 は実解析性のみ使うので次数値に非依存 |

**audit 帰結**:
1. **外部 target は (E-w) 形で閉じる**(c=3 と同じ弱形)。(E-d) 多項式形は PBK/Frame 層の
   内部 certificate 語彙としてのみ必要 — 外部 API に出さない。これにより NC 系の一般化は
   c≤3 の証明骨格の置換で済む見込み(量化スキーム不変)。
2. 系 C1(全 k)= 本 program 完結(GC-12)+ 既存 NC 骨格の一般 k 置換で従う —
   G6/G8 は closed 済みなので追加の G 条件は発生しない。
3. 工程上の含意: GC-1(一般 W)と GC-2(SPLIT4)は独立に着工可能。GC-0 の決定
   「外部 = (E-w)」により GC-7 の受理条件が固定される。

**非主張**: 本 audit は proof claim を含まない(依存グラフと形の決定のみ)。

## 6. GC-2 SPLIT4(c=4 tree topology と node 分割二分法 — accepted、R-GC2 R3 PASS、fixed SHA `5bbf183`)

**入力規約**: 共通 gauge 後の weighted metric d_w = max(|ΔA|^{1/2}, |ΔB|)(FR 文書 §2 —
snowflake 三角不等式で metric)。constant-gauge quotient 済み(重複原子は exact 合算、
w = 残存本数 ≤ 4)、有限 m では原子は相異。**注**: FR §2 は c=3 で「各 active node の
非零 pair-distance ratio が正の下限を持つ」を規約として置いたが、本節ではこれを仮定せず
**補題 SPLIT4 が生入力列から木を構成して導出する**(規約から結論への循環を避ける)。

### 6.1 c=4 tree topology の完全列挙

再帰定義(T(1) = leaf、T(2) = {(1|1)}、T(3) = {(1|1|1), (2|1)})より、w=4 の cluster tree
shape は置換を除いて次の **5 種**:

| # | shape | 深さ | 内部 node 全列挙(個数) |
|---|---|---|---|
| T1 | (1\|1\|1\|1) | 1 | root(arity 4)— 計 1 |
| T2 | (2\|1\|1) | 2 | root(arity 3)+ pair node(1\|1)— 計 2 |
| T3 | (2\|2) | 2 | root(arity 2)+ pair node(1\|1)× **2** — 計 3 |
| T4 | ((1\|1\|1)\|1) | 2 | root(arity 2)+ triple node(1\|1\|1)— 計 2 |
| T5 | ((2\|1)\|1) | 3 | root(arity 2)+ triple node(2\|1)+ pair node(1\|1)— 計 3 |

c=3 の「single-scale triple または 2+1、深さ ≤ 2」(FR §2)の一般化。深さ ≤ 3 = c−1 ✓。

### 6.2 node 型の在庫と kernel 義務クラス

各 topology の内部 node を「children の型(prepared block の重み)」で分類する:

| node 型 | 出現箇所 | kernel 義務 | 資産状態 |
|---|---|---|---|
| 1\|1 | T2/T3/T5 の pair node(T3 は 2 個) | K2 | c=2 資産(accepted) |
| 2\|1 | T5 の triple node | c=3 **nested FR program 複合**(FR-S1″ 枠 + S4 route: QR5/RF/K2 の chart routing)— 単一 kernel ではなく child 準備 certificate として消費 | c=3 資産(accepted) |
| 1\|1\|1 | T4 の triple node | c=3 **plain FR program 複合**(FR-S1′ 枠 + S4 route — RF の一次記述は binary root `2|1` であり、**単独の 3-ary kernel は c=3 資産に存在しない**。plain triple は one-transition chart の pair 形成を経由する S4 複合で処理された) | c=3 資産(accepted、複合として) |
| **2\|2** | T3 root | **新規(binary PBK)** | GC-4A |
| **3\|1** | T4/T5 root(triple = prepared) | **新規(binary PBK)** | GC-4B |
| **2\|1\|1** | T2 root(3 block、うち 1 つ prepared) | **新規(多分岐)** | GC-4C(本 packet で新設) |
| **1\|1\|1\|1** | T1 root(4 singleton) | **新規(4 項。c=3 plain と同様の chart routing 複合になる見込み — 設計は GC-3)** | GC-4C |

**帰結(正直な在庫)**: c=4 の新規 kernel 義務は Sol consult の binary 2 種(`2|2`/`3|1`)
に**多分岐 2 種(`2|1|1`/`1|1|1|1`)が加わる**。多分岐側の設計出発点は「c=3 plain triple が
単独 3-ary kernel なしに chart routing 複合で閉じた」前例の w=4 拡張であり、GC-4C として
台帳に追加した。go/no-go 判定は GC-4A/B/C のいずれかの blocking 反例で発動(§1 の
改訂規則)。

### 6.3 「安定 binary gap」の棄却と修正版二分法

**反例(棄却)**: node の children 位置(周波数勾配)x = (0, M, 2M)(等間隔)では、
**閾値(区間)binary 分割**は {0}|{M,2M}(gap M / 内部幅 M)と {0,M}|{2M}(同)の 2 通り
のみで、cross-gap / max(内部幅)は**いずれも = 1**(最大値 1)— split-scale Taylor の
小パラメタが存在しない(Sol consult #7。kernel 分割は周波数順序を respect する閾値分割に
限る)。さらに interleaved pair 型 x = (0, a, 1, 1+a)(a ≈ 0.62)では最良の閾値分割でも
同比 ≈ **0.62 < 1**、ランダム c=4 配置の約 61% で同比 < 2(数値診断: scratchpad
`split_eq.py` — 診断であり証明の代替ではない)。よって「解析的 binary 分割が常に存在」は
**偽**。

**修正版(補題 SPLIT4 — 生入力からの木構成)**: constant-gauge quotient 済みの衝突
入力列 {ξ_{j,m}}(有限 m で相異、残存本数 w)。**w=1 は leaf(木・scale とも不要)、
w=2/3 は c≤3 の既知 shape(FR §2: (1|1)、(1|1|1)/(2|1))へ dispatch — 以下 w=4 の場合を
述べる**。全体 scale s_m := max_{i,j} d_w(ξ_{i,m}, ξ_{j,m}) とする。部分列が存在して
次が同時に成立する:
(i) 正規化距離 r_{ij,m} := d_w(ξ_{i,m}, ξ_{j,m})/s_m ∈ [0,1] が全対で収束し、
関係 i ~ j :⟺ lim r_{ij,m} = 0 は同値関係。同値類を root の children とし、
サイズ ≥ 2 の類には類内 scale(類内 max 距離)で同じ構成を再帰すると、**木が構成され**、
その shape は §6.1 の 5 種のいずれか(pivot permutation 込みで固定)。
(ii) 構成上、各 node の相異 children 間の正規化距離の極限は正 ⇒ **下限 η > 0**
(有限個の対、η は部分列依存)。すなわちスケール分離(比 → 0)は全て木の辺に吸収され、
node は常に **comparable-gap 多分岐** — 「node 内 binary スケール分割」は構成の後には
存在しない。
(iii) node 内の周波数勾配クラスタリングが必要な場面(radial kernel 適用時)では、
子数 q ∈ {2,3,4} の各 node に対し **Q ≥ 2 を固定し、M* := 16、B := qQ(補題 G を
c = q で適用)** と選べば補題 G(閉包文書 §4.3.5.1、乗法窓鳩ノ巣 — 証明済み資産)の
前提(M* ≥ 16、Q ≥ 2、B = cQ)が各 q ≤ 4 で満たされ、閾値 M₀ ∈ [M*B, M*B^q] で
クラスタ内径 ≤ M₀/Q・クラスタ間隙 ≥ M₀ を同時に確保できる(binary ではなく
**多分岐クラスタ分割**が正しい原始操作。適用位置 x_j = θ′_j(t₀))。

*証明*: (i) **部分列抽出は有限回の入れ子で行う**(深さ ≤ 3・node 数 ≤ 3(§6.1 表)・
各 node の対数 ≤ 6 なので、抽出は有限回 — 対角線法は不要)。手順: (step-1) root で
s_m を実現する対は m ごとに変わり得るが、対は有限個(≤ 6)なので鳩ノ巣で、ある固定対
(i₀,j₀) が無限回最大を実現する部分列を取る(以後 r_{i₀j₀,m} = 1)。(step-2) 同部分列上で
r_{ij,m} ∈ [0,1] の全対収束を Bolzano–Weierstrass(有限対の逐次抽出)で確保。~ の推移性:
d_w は metric(FR §2 — snowflake 三角不等式)なので r_{ik,m} ≤ r_{ij,m} + r_{jk,m} → 0。
root で類が 1 つに潰れないこと: r_{i₀j₀,m} = 1 ↛ 0 より i₀ ≁ j₀ ⇒ 類は ≥ 2 個。
(step-3) サイズ ≥ 2 の各類(≤ 3 本)について、**現在の部分列の上でさらに**類内 scale
s^{(ν)}_m(類内 max 距離 — 有限 m では正)への正規化距離に (step-1)(step-2) を繰り返す。
繰り返し回数は node 数 ≤ 3 で有界なので全 node に共通の部分列が有限回で得られる。
各類のサイズは真に減る(root で ≥ 2 分割)ので再帰は深さ ≤ 3 で終端し、到達可能な
shape は「サイズ 4 の ≥2 分割 × 各部分の再帰形」= §6.1 の 5 種で尽きる。shape・pivot
permutation は有限個なので最後に部分列で固定。(ii) 各 node で相異 children i ≁ j の
定義より lim r_{ij} > 0。全 node の正極限の最小値を η_* とし、**η := η_*/2** と置けば、
ある m₁ 以降の全 m で正規化距離 ≥ η(有限個の収束列なので m₁ は一様に取れる)。
(iii) は補題 G の前提充足の確認のみ(上記の q ごとの選択で直接)。∎

**FR §2 との整合**: c=3 で FR §2 が規約として置いた「非零 pair-distance ratio の正下限」は、
本補題 (ii) の c=3 特殊化として**導出**される(規約は構成の出力を先取りしていた —
循環はない)。

**scope(非主張)**: 本補題は分割の**構造**のみを与える。各 node kernel の存在
(GC-4A/B/C)、(E-w) 包絡、Gram floor は別 packet。radial kernel 側のクラスタ幅と
node scale の整合(補題 G の window と d_w-tree の window の突き合わせ)は GC-3
(PBK-SPEC)の interface 設計に送る。人間による査読は未実施。

## 7. GC-3 PBK-SPEC(prepared node kernel の型付き interface — accepted、R-GC3 R4 PASS、fixed SHA `dc6cac9`。proof claim なし)

本節は仕様であり証明主張を含まない。c=3 の FR-S4-0(FR 文書 §10 — accepted)の契約群を
w=4 の node 在庫(§6.2)へ拡張する。**継承原則**: FR §10.3(two-level segmentation・
(S4-step-u/w)・acceptance 条件 1–8)、§10.4(RouteKind/RouteRecord・source_ref・
cost spec・A_ledger_kind・FR7 許可語彙)、§10.5(exact zero-pruning・RouteSpec 唯一
authoring 原則)、§10.6(coefficient-free constants)は**逐語で継承**し、本節は
**closed-world の差分 enum・差分型のみ**を新設する。FR 側 enum の既存 entry・row は
一切変更しない。

**記法の分離(同名異型の解消)**: FR の `η := q₂ − q₁`(exact exponent difference)は
そのまま。SPLIT4 (ii) の正規化距離下限(accepted §6.3 で η と書いた量 — 本文は不変)は
**本節以後 `η_dw` と表記**する(異なる対象の同名衝突を避ける)。区間対は FR の `(I_k, J_k, ε_chain)` を用い、本 spec 独自の記号
(旧 draft の (E,I)・ρ)は廃止する。

### 7.1 GC 拡張 enum(closed-world)

FR の enum への追加 entry を次で固定する(追加のみ — 既存 entry 不変):

  GCCategoryEnum := CategoryEnum ∪ {PBK-22-w, PBK-31-w, PBK-M-w}
  GCMissingObligationEnum := MissingObligationEnum ∪ {M-PBK-22, M-PBK-31, M-PBK-M}
  GCDomainSchemaEnum := DomainSchemaEnum ∪ {D-PBK-22, D-PBK-31, D-PBK-M}
  GCArityEnum := {unary, binary, ternary, quaternary}(FR の expected_arity を拡張)

**現時点の registry 状態(fail-closed)**: 新設 3 category は全て
`unresolved(route_id, expected_arity, missing_obligation_id)` として登録される
(PBK-22-w: binary/M-PBK-22、PBK-31-w: binary/M-PBK-31、PBK-M-w:
ternary または quaternary/M-PBK-M)。**resolved 化(RouteSpec 行の新設 — mode・
cost spec・γ・κ̄・inequality・source_ref の確定)は GC-4A/B/C の受理と同時にのみ行う**。
それまで S4b-α 相当の registry closure は成立せず、GC-6(ROUTE4)へ進めない —
FR §10.3 acceptance 条件 7 の継承。cost spec の新 variant が必要になる場合
(graded-root の PBK 版等)も、GC-4 受理時に本節を先に改訂してから使う
(FR §10.4「RouteSpec 表が唯一の authoring location」原則の継承)。

**GC 側 authoring 構造(FR 側不変と両立する新設)**:
- **GCRouteSpec 表**(新設 3 category の唯一の authoring location — FR §10.5 表は不変。
  列定義は FR RouteSpec と同一。**現時点で resolved 行は 0 行** — 行の追加は GC-4A/B/C の
  受理と同時にのみ行い、それ以外の方法での resolved 化を禁止する):

  | route_id | arity | mode | domain schema | cost spec | γ | κ̄ | inequality | source rule | assembly rule |
  |---|---|---|---|---|---|---|---|---|---|
  | *(resolved 行なし — GC-4A/B/C 受理待ち)* | | | | | | | | | |

- **GCRouteRecord**: FR §10.4 RouteRecord の全 field を継承し、次の差分を持つ拡張型:
  (a) `node_functions` は arity で判別 — unary `(H)` / binary `(A,B)` / ternary `(A,B,C)` /
  quaternary `(A,B,C,D)`(全て exact 関数)、(b) `reserve_witness`(§7.4)、
  (c) `deep_vanishing_witness`(§7.3 — 条件付き必須 field。条件と検証規則は §7.3 で固定)。
- **GCCoverageManifest** := `(GCCategoryEnum, entries)`: 各 category が
  resolved/unresolved/excluded の**ちょうど一つ**として現れる(FR §10.4 の
  registry-level manifest 規則を GC enum に適用)。ray ごとの interval 被覆は
  FR §10.5.5 `RayCoverageManifest` 形式を GC-6 で instantiate する。

**domain schema の required keys**(witness 型は FR §10.4 の規約に従い式または
identity ref、自由文禁止。各 schema の key set を完全列挙する):

| schema | required keys(完全列挙) |
|---|---|
| `D-PBK-22` | `active_children_nonzero`、`certificate_ref(C_1)`(w=2 variant)、`certificate_ref(C_2)`(w=2 variant)、`nonconstant(q_{C_1} − q_{C_2})`(child 代表指数の exact 差 — constant-gauge quotient witness)、collision-scale witness `(|ΔA| ≤ s_m², |ΔB| ≤ s_m)`、`η_dw` witness(SPLIT4 (ii) の m₁・η_dw 値)、補題 G window witness `(Q, M₀, q=2)` |
| `D-PBK-31` | `active_children_nonzero`、`certificate_ref(C_1)`(w=3 variant: triple-plain または triple-nested)、`certificate_ref(C_2)`(w=1 atom)、`nonconstant(q_{C_1} − q_{C_2})`、collision-scale witness `(|ΔA| ≤ s_m², |ΔB| ≤ s_m)`、`η_dw` witness(SPLIT4 (ii) の m₁・η_dw 値)、補題 G window witness `(Q, M₀, q=2)` |
| `D-PBK-M` | `arity ∈ {ternary, quaternary}`、`active_children_nonzero`、全 child の `certificate_ref`(ternary: w 型 (2,1,1)、quaternary: w 型 (1,1,1,1))、**全 pair (i,j) の** `nonconstant(q_{C_i} − q_{C_j})`、collision-scale witness `(|ΔA| ≤ s_m², |ΔB| ≤ s_m)`、`η_dw` witness(SPLIT4 (ii) の m₁・η_dw 値)、補題 G window witness `(Q, M₀, q = arity)` |

**zero-pruning の継承(明示)**: 任意の child が恒等零(`C_i ≡ 0`)なら削除し、残る
exact span で rank・tree を再固定して lower-arity/lower-w へ redispatch する(§10.5 継承。
tree 再固定は SPLIT4 の再適用)。active node は全 child が `C_i ≢ 0` かつ有限 m で
`‖C_i‖ > 0` — witness `active_children_nonzero` を必須 field とする。

### 7.2 ChildCertificate 型(実在資産と 1:1)

`Child` は `w(C) ∈ {1,2,3}` の discriminated union。**exact 有限原子結合のみ**
(`P e^q` は衝突極限の chart face であり child の型ではない — Sol consult #7 の規約化)。

各 variant の field と source_ref(**FR §10.4 の external/intrinsic 5 要素 tuple
`(kernel_name, canonical_file, anchor, fixed_SHA, PASS)` で 1:1 に指定** — 効力は各
canonical 文書の現行 status ledger に当該 SHA の acceptance 記録が存在する場合に限る):

| variant | fields(全て必須) | source_ref(5 要素 tuple) |
|---|---|---|
| `atom`(w=1) | 係数非零 witness、gauge 後パラメタ | certificate 不要 |
| `pair`(w=2) | divided-difference 0–2 jet frame ref、強形 envelope `(1+t)² E_{δ,R} ‖C‖`(C₂(R))ref、`‖C‖ > 0`、`m₀`、相対 valuation label | jet frame = `(N-P3-pair-frame, docs/2026-08-02-gaussian-border-rank-closure--wip.md, §4.3.6.3, f86acae, PASS)`; 強形 = `(W2, docs/2026-08-10-three-atom-block-frame-preparation--wip.md, 補題 W2(§10.8), a0fcd10, PASS)`; kernel 用 = `(K2, docs/2026-08-08-quadratic-phase-turan-K2.md, 主定理, eb1804a, PASS)`。**J^{D_W(2)}-SVD certificate ではない** — 実在するのは jet frame + 強形包絡 |
| `triple-plain`(w=3) | FR-S1′ 正規化枠(SVD floor = Gram floor を含む)ref、(S4-Ew)/N3′/N4 acceptance ref、chart label(相対 valuation/flag — F3 制約)、`m₀` | 枠 = `(FR-S1′, docs/2026-08-10-three-atom-block-frame-preparation--wip.md, §8, ed25401, PASS)`; envelope/N3′/N4 = `(FR-S4c, 同文書, §10.9, b6bbe01, PASS)` |
| `triple-nested`(w=3) | FR-S1″ `(ν̂,t)`-chart 枠(SVD floor 込み)ref、(S4-Ew)/N3′/N4 acceptance ref、chart label、`m₀` | 枠 = `(FR-S1″, 同文書, §9, 61111cc, PASS)`; envelope/N3′/N4 = `(FR-S4c, 同文書, §10.9, b6bbe01, PASS)` |

**provenance 分離(FR7 継承・fail-closed)**: certificate の内部量(`1/t_m`、SVD 係数、
raw 原子係数、旧 `U_F`、旧 DC discount)は **internal provenance にのみ**現れてよく、
kernel の最終出力・global comparison の入力には使えない。合成式に現れてよい量は
FR §10.4 の許可列挙 {RootStep provenance fields, node functions, U_H, compact-class
envelope, Fock norm, named constants} に **{child certificate の named constants
(有限個の実定数として named_constants 経由)}** を加えた集合に限る(未列挙 identifier の
追加は本節の先行改訂を要する)。`certificate constants` は各 variant の field 列挙に
現れる ref の定数のみ — 無制限の定数持ち込みは禁止。

### 7.3 node envelope と common-zero 規約

- `U_H := max_i log|C_i|`(**q-ary 拡張** — FR §10.4 の binary 定義
  `U_H = max(log|A|, log|B|)` の一般化。これは差分定義であり FR 側の binary 定義は不変。
  零点では log 0 := −∞)。unweighted の `A_{H,k}` 定義も同形で継承。
- **common-zero 規約(c=4 新規 — PBK22-ADV fixture)**: **訂正された前提**: c=3 の
  root 2+1 で存在した床は「accepted C0 の terminal window `I_N ⊂ [0,2]` における相対的
  下界」であり一般的・一様な床ではない(旧 draft の「c=3 では床が自動」は不正確 —
  撤回)。`2|2` 以降は全 children が同一点で同時に零になり得る。契約(typed field と検証規則):
  **`deep_vanishing_witness := (t₀, {ord_i, lead_i}_{i≤q}, σ_dv, switch_witness_id)`** —
  (a) `t₀ ∈ I_k`: 同時深消滅の中心。(b) `ord_i`: child C_i の t₀ における消滅次数、
  検証規則 `ord_i ≤ D_W(w_i)`(child ごと — node 全体の `D_W(4) = 9` と区別。GC-1 消費)。
  (c) `lead_i`: C_i の t₀ での先頭係数(次数 `ord_i` の Taylor 係数)の**非零 witness** —
  下界は `certificate_ref(C_i)` の named constants から供給し、raw 係数の直接持ち込みは
  禁止(§7.2 provenance 分離)。(d) `σ_dv`: 切替閾値 — record は
  `sup_{I_k}|C_i| ≤ σ_dv · (certificate envelope 値)` が**全 i** で成立する場合に限り
  深消滅 record として有効(そうでない区間は通常 route)。(e) `switch_witness_id ∈
  GCSwitchWitnessEnum := {SW-DEEP-VANISH}`(closed enum — 他値は fail-close で
  `uncertified`)。**結合規則**: `deep_vanishing_witness` は 3 schema(D-PBK-22/31/M)
  全てで**条件付き必須** — 条件 (d) が成立する interval の record では必須、不成立なら
  field 自体を置かない(placeholder 禁止)。**この区間で必要になる Remez 型評価は GC-1 が
  供給しない**(GC-1 は valuation 上界のみ)— 当該評価は GC-4A/B/C の証明義務であり、
  PBK22-ADV 実験(§8 — 未実施)がその feasibility 入力である。no-return 継承。

### 7.4 cost の位置づけと reserve

**graded cost 参考表(spec ではない — 非主張の target 注記)**: 既知値は
`1|1`: γ=2(K2)、`2|1` root: γ=5(QR5-w/root-far)。新設 3 category の γ は**未定**で、
RouteSpec 行の新設(= GC-4 受理)まで台帳に値を置かない(γ₂₂ ≥ 5 の「見込み」は §9
リスク台帳の情報であり spec ではない)。

**reserve(typed witness として新設)**: GC 版 RouteRecord は FR §10.4 RouteRecord の
全 field に **`reserve_witness := (node_path, taylor_scope = child-split-scale,
remainder_bound_ref)`** を追加した拡張型とする(FR RouteRecord 自体への field 追加では
ない — GC 側の拡張 record)。意味: split-scale Taylor の剰余評価は child の split scale
までしか使わない(長区間剰余の回避)。設計出所は閉包 §4.3.5.3 の Sol 案 1 —
**historical design 参照であり active proof ではない**(受理済み reserve 実装は
FR §10.8 の W1/C0/W3 + root-only assembly が正)。**public ledger は root step 一回のみ**
(FR §10.3 acceptance 条件 6 の継承。T² budget の深さ重複消費の禁止 — 検証は
BUDGET-TREE 実験 + GC-11)。

### 7.5 非主張

kernel の存在(新設 category の resolved 化・γ の有限性・深消滅区間の Remez 型評価)は
本 spec では主張しない — GC-4A/B/C の証明対象であり、blocking 反例が出れば §1 の
go/no-go 規則が発動する。(E-w) 包絡の組み立て(GC-7)、confluent 枠(GC-9)も範囲外。
本節の enum 拡張は FR 文書の accepted 面を変更しない(FR 側 enum・RouteSpec 行は不変)。
人間による査読は未実施。

## 8. GC-4 packet 本文

**設計記録(Sol consult #9、2026-08-18 — JF₉ の target 修正)**: 生の JF₉
(max_{3≤n≤9}|u⁽ⁿ⁾|/(κλⁿ) ≥ c_J、λ = pair 成分 max)は**偽** — 反例 =
**二次比枝**: B₁ = −e^{Q(t)}B₂(Q 二次。例: η = ε²t、Q = εt — 真正な階層的 2|2・
held・collar 付きで u = Q ⇒ u⁽ⁿ⁾ = 0(n ≥ 3))。**route no-go ではなく分岐不足**。
修正 target(A.2a/c の受理形): **p := T₂u、v := u − p として「v ≡ 0(二次比枝 —
deg≤2 Chebyshev/Remez route へ)または max_{3≤n≤9−d₀}|v⁽ⁿ⁾(t₀)|/(κλⁿ) ≥ c_J**」。
κ = 二次比 locus からの adapted 横断残差、λ = Φ_p := B₁ + e^p B₂ の 4 位相の共通
gauge 後 weighted 座標 max(F2 分解の成分別正規化は人工特異面を作るため禁止 —
child log は log(e^{z_i}−1) に再結合)。橋: v の 0..N 消滅 ⇒ ord Φ_p ≥ d₀ + N + 1
(Φ_p = D e^p C₂(1 − e^v))⇒ N = 9 − d₀ で ord ≥ 10 ⇒ 真正 4 原子面では W_c(4) に
矛盾。**confluent 面(正規化極限が P e^q 型 — 例 z_ε = ε(1+t): E → 1・零点 collar 外・
(e^{z_ε}−1)/ε → 1+t)は主境界として残り、plain W_c では閉じない** ⇒ 限定版
**W_CONFL(2,2)** が A.2c の新義務(s_i → 0 が入力なので内部衝突は例外でなく主経路)。
退化極限の三分岐: exact merge → W_c(c′<4)(有利)/ Φ_p ≡ 0 → 二次比枝 /
P e^q → W_CONFL。A.2/A.3 は循環(JF が collar を仮定・collar が A.2 に依存)のため
**A.2a / A.3a / A.2b / A.2c / A.3b に再分解**(§4 台帳 v0.15)。

**設計記録(Sol consult #8、2026-08-18)**: GC-4A の単一 packet 化は不可(一 packet
一 claim の cadence 違反 + QR5 で実際に循環が発生した箇所の分離)。分解 = §4 台帳の
A.0–A.6 / B.0 / C.0。骨格: simultaneous RECENTER/cell 化 → double F2 → two-sided
divisor stratification → quantitative JF₉ → two-sided P4 → WE₉/bootstrap。
**held 自動性は棄却済み**(反例 AUTO-HELD-22: s_m = m⁻¹、pair 内部 scale m⁻²、
q₂ − q₁ = m⁻⁴t²/2 は t_c = m⁴ 付近の単位区間で recenter 後も sup ≈ 1/2 > 1/8 —
木構成と両立。c=3 の root-far と同機構)。修復 = bi-RF: Λ_{i,k} := sup_{I_k}|η_i′|、
共通 cell cover 上で両 pair を独立に exact RECENTER、cost は
log C_step,k ≲ 1 + Λ_{1,k} + Λ_{2,k}、ray-wide は Σ_k Λ_{i,k} ≲ s_i² T² + s_i T。

### 8.1 GC-4C.0 SIG-AUDIT(q-ary radial signature coverage — accepted、R-GC4C0 R3 PASS、fixed SHA `aa95124`)

**目的**: GC-4C(多分岐 node)の設計監査。radial 周波数クラスタ signature の完全列挙、
GC-4A/B への dispatch 条件の固定、irreducible endpoint の特定、transition 有界性。
**proof claim は (1) の margin 安定性と (5) の初等計数のみ** — kernel の存在は主張しない。

**記号**(本節と A.0 で共用。GCRouteRecord への型付き組み込みは A.0 の spec 改訂で行う):
node の children blocks C_1..C_q(重み w_i、Σw_i ≤ 4)。s_i := child C_i の内部
collision scale。η 系: 各 child 内部の exact exponent 差(pair child なら η_i =
q_{i,2} − q_{i,1})。Λ_{i,k} := sup_{I_k}|η_i′|。x_j(t) := Im q_j′(t) = **原子** j の
radial 周波数勾配(block でなく原子ごと — 集約は (2))。
**η̃_i := η_i − η_i(t_c)**(cell 中心 t_c での RECENTER 後の exponent 差 — FR の
`η^C(t) = η(t) − η(t_c)` と同一対象。held witness は sup_cell|η̃_i| ≤ 1/8 の値条件)。

**(1) signature の完全列挙と margin 安定性**: cell 上で原子勾配の weak ordering を固定
([GC4C0-07] 対応: tie-break は **(a) 恒等一致 x_i ≡ x_j は index 順で単一関数扱い、
(b) 孤立交差点 x_i(t*) = x_j(t*) では t* を cell 境界に採り、境界点の帰属は左閉右開
規約 + index 順、**で決定的に固定)。補題 G を cell 中心
t₀ で適用すると、隣接 gap(順序付き原子 4 個で 3 個)は t₀ で **< L = M₀/B か ≥ M₀ の
二択**(補題 G の乗法窓性質 — 中間帯 [L, M₀) の gap は存在しない)。raw signature :=
cut(≥ M₀)部分集合 = **2^{4−1} = 8 通り**(原子レベルで統一 — 節点 arity 依存の
「12」勘定は撤回し、q=3 節点も原子 4 個の signature で読む)。**margin 安定性(証明)**:
区間上の勾配 drift は |x_j(t) − x_j(t₀)| ≤ 2·|t − t₀| ≤ 2(class 正規化 |Im q″| ≤ 2、
単位 cell)なので gap の drift ≤ 4。M₀ ≥ M*B ≥ 16·8 = 128 より
L + 4 = M₀/B + 4 < M₀/2 < M₀ − 8 — cut/uncut の二分類は区間全体で分離を保ち
(internal ≤ M₀/Q + 4、cross ≥ M₀ − 8 ≥ M₀/2)、中間帯への漂着は起きない。∎
([GC4C0-01] 対応 — signature は t₀ で定義し margin で区間へ延ばす。)

**(2) 重み付き集約**: signature は原子集合の順序付き分割を与える。各 group は原子の
exact 部分和(tree child と一致するとは限らない — 混成可)。**outcome 型 = group の
原子数 multiset**: [4]、3|1、2|2、2|1|1、1|1|1|1 の **5 型**。group の内部構造
(prepared tree child を丸ごと含む/混成)は route ID でなく **witness**(ordering・
cut 部分集合・帰属表)に持たせる。

**(3) dispatch 表(条件の固定 — 可否の証明はしない)**:

| outcome 型 | dispatch 先 | 条件・注記 |
|---|---|---|
| 2\|2 | GC-4A | 両 group とも「tree pair と一致」の場合が主経路(certificate 供給可)。**一致は RECENTER 後の値-held witness(sup_cell|η̃_i| ≤ 1/8、η̃ は本節冒頭の定義 — FR の held は値条件であり勾配条件ではない。[GC4C0-06])が両 pair で成立する cell に限る** ⇒ dispatch は GC-4A.0(bi-RF held 化)の成立に条件付く。混成 2\|2 の group は K2 型 exact pair として扱う |
| 3\|1 | GC-4B | 「3」= prepared tree triple(certificate 供給)または radial 混成 3 原子和(certificate なし — c=3 kernel 資産で内部処理)。**GC-4B.0 の adapter は両供給源を scope に含む必要**(本監査で B.0 の受理条件へ追記) |
| [4] | GC-4C 本体 | 全原子 comparable — held endpoint。内部構造 {2,2}/{3,1}/{2,1,1}/{1,1,1,1} は witness |
| 2\|1\|1 | GC-4C 本体 | **irreducible 多分岐 endpoint**(§6.2 のとおり GC-4C — [GC4C0-02] 対応で復元) |
| 1\|1\|1\|1 | GC-4C 本体 | 全 gap ≥ M₀ − 8。乗法窓により gap 比有界 ⇒ 再スケールでコンパクト族(縮小の証明は GC-4C 本体の義務) |

**深消滅床の供給源の訂正([GC4C0-03])**: W_c(GC-1)が供給するのは **ord の上界**のみ
であり、GC-3 §7.3 の `lead_i` 非零**下界**や Remez 型評価は供給**しない**。混成 group
(certificate なし)の深消滅 record に必要な quantitative lead 下界は**現時点で供給源が
存在しない open obligation** であり、GC-4A.1/A.2 が新規 interface として author する
(その際 GC-3 §7.3 の供給源規定の改訂を先行させる — FR「spec を先に改訂してから使う」
原則)。本監査はこの gap を隠さず記録する。

**(4) irreducible endpoint**: GC-4C 本体の証明対象 = **[4](held endpoint)・2|1|1・
1|1|1|1 の 3 型**(2|2 → A、3|1 → B)。1|1|1|1 は「B2 多 block 一般形」の
「コンパクト族非相殺(S3/Łojasiewicz 型)」への縮小候補 — 縮小の証明自体は GC-4C 本体の
義務であり本監査は主張しない。

**(5) transition 有界性(証明)**: x_j(t) は affine(class 正規化 |Im q_j″| ≤ 2 —
閉包 §4.3.4)。単位区間上: (i) weak ordering の交差 — 相異なる affine 2 本は高々 1 回
交わる(恒等一致は tie-break で単一関数扱い)ので交差 ≤ C(4,2) = 6。(ii) gap 閾値横断 —
x_i − x_j は affine なので |x_i − x_j| は折れ点 ≤ 1 の区分 affine、水平線 M₀ を高々
2 回横断、計 ≤ 12。∴ signature/ordering event の分割は **≤ 19 cell**。
**勘定の位置づけ([GC4C0-04])**: 19 は signature event のみの分割数である。kernel が
実際に使う cell 系は「signature 分割 × 両 pair の RF held 分割」の**共通細分**であり、
区間分割の細分は breakpoint の和で押さえられるので
  N_cell,k ≤ 18 + (4 + 8Λ_{1,k}) + (4 + 8Λ_{2,k}) + 1 = 27 + 8(Λ_{1,k} + Λ_{2,k})
の **graded 形**になる。FR §10.3 条件 2(graded 側: N_cell,k ≤ C_cell(1+Λ) + ray-wide
ledger)の充足検証は **GC-4A.0 の義務**であり本監査は主張しない — 本監査が確定するのは
「signature 起因の因子は一様(≤ 19)で、graded 性は bi-RF 側からのみ入る」という
分離まで。M4-MULTITRANSITION(無限/非有界 transition)は棄却。∎

**(6) 帰結**: GC-4C 本体の義務 = [4] held + 2|1|1 + separated compact(1|1|1|1)+
(A.0 条件付き)dispatch 接続。8 signature は (1) で網羅・margin 安定、集約 5 型の
dispatch は (3) 表で固定、transition は (5) で有限 cell 化。**scope(非主張)**:
kernel の存在・γ・compact 族非相殺・FR 条件 2 充足・深消滅 lead 下界の供給。
人間による査読は未実施。

### 8.2 GC-4A.0 PBK22-BRF(bi-RF: simultaneous RECENTER と graded cell ledger — accepted、R-GC4A0 R4 PASS、fixed SHA `742c96a`)

**目的**: AUTO-HELD-22(§8 設計記録 — held 自動性の反例)の正式修復。2|2 node の
両 pair を同時に held 化する cell cover の構成、bi-graded cost 勘定、ray-wide ledger、
および必要な spec 追補(§8.2.5)。**kernel 不等式そのものは主張しない**(A.1 以降)。

**設定**: T3 node、exact children B_1(原子 1,2)・B_2(原子 3,4)。η_i = pair i の
exact exponent 差。**s_i := child B_i の内部 collision scale**(pair 内 d_w 距離の最大値 —
child ごとに定義)とし、**pair 別 collision witness |ΔB_i| ≤ s_i、|ΔA_i| ≤ s_i²** を
用いる(ΔA_i, ΔB_i は **§6 の共通 gauge 後の parameter 座標**での pair i 内差分 —
[GC4A0R2-03] 対応。D-PBK-22 の従来 key は全体 s_m のみだったため、§8.2.5 で schema へ
`child_collision_witness_i` を追加する — [GC4A0-03] 対応)。
ray z = te^{iθ}、区間系 I_k = [a_k, a_k+1](FR §10.3 S4b-β を逐語継承)、
Λ_{i,k} := sup_{I_k}|η_i′|。η̃_i は §8.1 の定義(cell 中心 recenter 後)。
**入力仮定(閾値の非空性の根拠 — [GC4A0R3-03])**: 入力は GC-2 SPLIT4 の衝突列
(全体 scale s_m → 0)であり、proper child cluster の内部 scale は
s_i ≤ s_m · (正規化距離比 → 0) → 0(SPLIT4 (i) の child 形成の定義)。よって
**s_i(m) → 0** が入力から従い、以下の eventual 閾値 m_BRF0/m_BRF1 は非空。

**(BRF-1) 勾配の明示評価**: radial 制限で η_i(t) = ΔB_i e^{iθ} t + ΔA_i e^{2iθ} t²/2
なので η_i′(t) = ΔB_i e^{iθ} + ΔA_i e^{2iθ} t、よって
  Λ_{i,k} ≤ s_i + s_i²(a_k + 1)、  |η_i″| = |ΔA_i| ≤ s_i²。∎

**(BRF-2) held 化 cell cover**: m_BRF0 := min{M : ∀m ≥ M, max_i s_i(m)² ≤ 1/16}(eventual 量化 — [GC4A0-02]。§6.3 の SPLIT4 閾値 m₁ とは別記号 — [GC4A0R2-05])とし m ≥ m_BRF0。
h_k := min(1, 1/(16Λ_{1,k}), 1/(16Λ_{2,k})) と置き、I_k を長さ ≤ h_k の半開 cell に
等分割(左閉右開、境界帰属は §8.1 の規約)。cell 数は
  N^{RF}_{cell,k} ≤ ⌈1/h_k⌉ ≤ 1 + 16(Λ_{1,k} + Λ_{2,k})。
各 cell の中心 t_c で**両 pair を独立に exact RECENTER**(FR §10.5 の RECENTER(C,t_c) を
pair ごとに適用 — e^{η_i(t_c)} を係数へ吸収する exact transition。損失なし)。
**held 検証**: cell 上 |t − t_c| ≤ h_k/2 なので
  sup_cell|η̃_i| ≤ Λ_{i,k}·(h_k/2) + |η_i″|·(h_k/2)²/2 ≤ 1/32 + s_i²/8 ≤ 1/32 + 1/128 < 1/8。
よって各 cell で両 pair とも値-held(§8.1 dispatch 表の witness が成立)。∎

**(BRF-3) 共通細分の graded 勘定**: kernel が使う cell 系 = signature 分割(§8.1(5)、
breakpoint ≤ 18)と本節 RF 分割の共通細分。breakpoint の和より
  N_{cell,k} ≤ 19 + 16(Λ_{1,k} + Λ_{2,k}) ≤ 19·(1 + Λ_{1,k} + Λ_{2,k})
— **graded 形 N_{cell,k} ≤ C_cell(1 + Λ_{1,k} + Λ_{2,k})、C_cell = 19**。∎
(FR §10.3 条件 2 の graded 側の N_cell 要件はこの形で供給する。条件 2 の**完全充足**
(RF-2/RF-3 型の局所・大域 ledger を含む)の最終検証は cost spec が resolved 行に載る
A.6 の義務 — 本 packet は勘定の supply のみ。)

**(BRF-4) ray-wide ledger**: N ≤ 2T + 1、a_k + 1 ≤ T(FR §10.3 の区間系)と (BRF-1) より
  Σ_{k∈K_T} Λ_{i,k} ≤ s_i·(2T+1) + s_i²·T·(2T+1) ≤ 3(s_i T + s_i² T²)  (T ≥ 3)。
よって Σ_k N_{cell,k} ≤ 19(2T+1) + 3·16·Σ_i(s_i T + s_i² T²) — **一次項 O(T) +
collision-scale 減衰つき二次項 O(s²T²)**。∎

**(BRF-5) budget 吸収**: (E-w) 系の組み立て(GC-7)が消費する指数予算に対し、
ray-wide の log 総 cost は bi-graded template より
  Σ_k log C_step,k ≤ C_BRF·Σ_k(1 + Λ_{1,k} + Λ_{2,k}) ≤ C_BRF[(2T+1) + 3Σ_i(s_iT + s_i²T²)]
((BRF-4))。その二次成分は **C_led := 3·C_BRF**(bi-graded template 定数から導出、
0 < C_led < ∞ — [GC4A0R2-04])を用いて ≤ C_led·Σ_{i=1}^{2} s_i²T²。これは pair 数 2 を
織り込んだ閾値
m_BRF1 := min{M : ∀m ≥ M, max_i s_i(m)² ≤ δ/(32 C_led)}([GC4A0-01][GC4A0-02] 対応)以降
  C_led·Σ_i s_i²T² ≤ 2·C_led·(δ/(32C_led))·T² = δT²/16
に吸収され、(E-w) の指数 (1−δ/2)T²/2 + δT²/16 ≤ (1−δ/4)T²/2 を保つ
((1−δ/2)/2 + δ/16 ≤ (1−δ/4)/2 ⟺ δ/16 ≤ δ/8 ✓)。m_BRF := max(m_BRF0, m_BRF1) の
存在のみ要求(N4 量化と整合 — c=3 の m̃_RF と同型)。∎

#### 8.2.5 spec 追補(§7 への packet 発行改訂 — GC-3 の authoring 原則に従う。
本追補は §7 の closed-world schema への**明示的結合**であり、accepted 本文は不変)

- **GCCostSpecEnum の新設(closed-world)**: `GCCostSpecEnum := CostSpecEnum ∪
  {bi-graded}`(FR の CostSpecEnum = {uniform, graded-root} は不変)。
  `bi-graded(C_BRF, (Λ_{1,k}, Λ_{2,k}), N_cell,k, ray_ledger_ref)` —
  **0 < C_BRF < ∞ の interval-independent template**([GC4A0R3-02]。FR の
  uniform/graded-root と同じ正値性拘束)。各 record が両 Λ を instantiation し
  log C_step,k ≤ C_BRF(1 + Λ_{1,k} + Λ_{2,k})。
  **PBK-22-w 専用**(他 route への流用禁止 — graded-root の規律を継承)。
  ray_ledger_ref は (BRF-4) 型の ray-wide 上界の accepted ref を必須とする
  (局所値のみでの (E-w) 進行を禁止)。GCRouteSpec 表(§7.1)の cost spec 列は以後
  GCCostSpecEnum から取る(resolved 行新設時 — 現在 0 行のまま)。
- **versioned schema extension(accepted §7.1 は逐語凍結 — [GC4A0R3-01] 対応)**:
  新 schema ID を closed-world で追加する:
  `GCDomainSchemaEnum-v2 := GCDomainSchemaEnum ∪ {D-PBK-22v2, D-PBK-31v2, D-PBK-Mv2}`。
  各 v2 schema の required keys := **対応する v1 schema の全 key(§7.1 の accepted 表を
  逐語参照)+ `child_collision_witness_i`(全非 atom child i)**。
  `child_collision_witness_i := (s_i, {(|A_u − A_v| ≤ s_i², |B_u − B_v| ≤ s_i)}_{u<v ∈ J_i})`
  — J_i = child C_i の内部原子集合(w_i = |J_i| ≥ 2)、
  **s_i := max_{u<v ∈ J_i} d_w(ξ_u, ξ_v)**(child 内部 d_w 最大距離)、差分は
  **§6 の共通 gauge 後の parameter 座標**で取る(d_w = max(|ΔA|^{1/2}, |ΔB|) ≤ s_i ⟺
  |ΔA| ≤ s_i² かつ |ΔB| ≤ s_i)。w_i = 2 は対 1 組、w_i = 3 は全 3 組を列挙
  ([GC4A0R2-02] — 一般形)。**GCRouteSpec の resolved 行(GC-4 受理時に新設)は
  domain schema 列に v2 ID を用いる** — v1 ID は歴史的参照として凍結され、record 生成には
  以後使わない(fail-closed: v1 での record 生成を禁止)。
- **GCRouteRecord への field 追加**: `recenter_witness :=
  { cell_id ↦ (cell 端点(左閉右開), t_c(cell), exact transition ref(pair 1),
  exact transition ref(pair 2), sup_cell|η̃_1| ≤ 1/8 の式 witness,
  sup_cell|η̃_2| ≤ 1/8 の式 witness) }` — **interval 内の全 cell を走る有限 map 型**
  ([GC4A0-04] 対応。record は interval 単位、witness は cell 粒度)。
- **二重計上禁止(GRADED-BUDGET-DOUBLE 対応)**: bi-RF cost は root ledger の
  N_cell/step_cost にのみ現れる。child certificate は cost を持たない(frame 層の
  データであり、kernel cost の供給源に使わない)。

**scope(非主張)**: kernel 不等式(A.1–A.3)、深消滅 lead 下界(A.1/A.2 — §8.1 (3) の
open obligation)、FR §10.3 条件 2 の完全充足(A.6)、(E-w) 組み立て(GC-7)。
人間による査読は未実施。

### 8.3 GC-4A.1 PBK22-F2(double F2・対称正規化・case 骨格・divisor 層別 — accepted、R-GC4A1 R2 PASS、fixed SHA `50a4e45`)

**設定**: §8.2 の出力(m ≥ m_BRF、held 化 cell cover — 各 cell で両 pair とも
sup|η̃_i| ≤ 1/8)。F = B₁ + B₂、U_H = max(log|B₁|, log|B₂|)。区間対 (I_k, J_k)、
ρ := ε_chain(FR §10.3)。zero-pruning 済み(B_i ≢ 0 — §7.1 継承)。

**(F2²-1) double F2(cell ごと)**: 各 cell 上で held なので補題 F2(K2p1 §2 —
accepted 資産)を各 pair に適用でき、
  B_i = P_i(t) · V_i(t) · e^{r_i(t)}  (cell 上)
を得る。branch は pair ごと独立に D1/D2(P_i = 定数、|V_i| ∈ [0.84, 1.16])または
D3(P_i = 真正 deg ≤ 2 多項式で **P_i の零点 = B_i の零点**、|V_i| ∈ [0.27, 3.5])。
r_i = 基準二次位相。branch 判別(ν_i = Re w_i の三分岐)は cell witness に記録。∎
(F2 の前提 β ≤ 1/8 は A.0 の held witness がそのまま供給する。)

**(F2²-2) 対称正規化と g の定義([GC4A1-01] 対応)**: B₂ ≢ 0 より H := B₁/B₂ は
**ℂP¹ 値の有理型関数**として区間全体で well-defined(B₂ のみの零点では H = ∞、
共通零点では正則化商の値 — 有理型関数として除去可能〔[R-T3A2 R2-03]
**訂正**(reviewer 指示・in-place): スカラー商 B₁/B₂ としては除去可能で
**ない**(直下の例 B₁ = t、B₂ = t²)。正しくは ℂP¹ 写像 [B₁ : B₂] の連続
延長 — 「有理型関数として除去可能」は「ℂP¹ 写像として連続延長可能」と
読み替える〕)〔[R-T3A2 R1-02]
reviewer 指示による annotation(in-place、前例 [R-T2BII R1-02][R-T2C R7-01]
[R-T3A0 R7-01]): 連続延長されるのは **ℂP¹ 写像 [B₁ : B₂]** であって
スカラー商 B₁/B₂ ではない(例: B₁ = t、B₂ = t² では商 1/t は極を持つが
[t : t²] = [1 : t] は連続)。G は ℂP¹ 上連続なので g = G([B₁ : B₂]) は
well-defined — 以後の H は ℂP¹ 値として読む〕。
  G(w) := |1 + w| / max(1, |w|)  は **ℂP¹ 上の連続関数**(G(∞) := 1 — |w| → ∞ で
  |1+w|/|w| → 1)であり、**g := G(H(t)) と定義する**。
B₁, B₂ が同時に零でない点では F = B₂(1+H)、U_H = log|B₂| + log max(|H|,1) より
**g = e^{−U_H}|F| の exact 恒等式**が成立。共通零点(U_H = −∞、e^{−U_H}|F| は
∞·0 型で未定義)では g は上の定義による**連続延長**であり、これが以後の kernel の
対象量である(検算例: B₁ = B₂ = t ⇒ H ≡ 1 ⇒ g ≡ 2、B₁ = t, B₂ = −t ⇒ H ≡ −1 ⇒
g ≡ 0 — 各 ord・先頭係数比 λ の場合は g(t₀) = G(λ)、次数差がある場合は G(0) = G(∞) = 1)。
**天井 g ≤ 2 は ℂP¹ 全体で exact に成立**(G ≤ 2)。G(w) = G(1/w) の対称性より
以後 WLOG の index 交換が合法。∎

**(F2²-3) case 骨格と (a)/(b)/(c-ii) の完結**: σ := sup_{J_k}|1 + H|。
- **(a) source 上の block 支配**: ある t* ∈ J_k で max(|H(t*)|, 1/|H(t*)|) ≥ e のとき、
  WLOG |H(t*)| ≥ e(対称性)で g(t*) = |1+H|/|H| ≥ 1 − 1/e ≥ 0.63。天井より
  **‖g‖_{I_k} ≤ 2 ≤ 3.2 ‖g‖_{J_k}** ✓(QR5 (a) の 2|2 版 — singleton 不要のため
  §3.2 移植すら不要の初等閉鎖)。
- **(b) 比較可能・非深相殺**: (a) 否(J_k 全体で e^{−1} ≤ |H| ≤ e〔[R-T3A2
  R1-01] 境界規約 annotation: D := max(|H|, 1/|H|) として (a) は D ≥ e、
  (a) 否は **D < e**(本文の「≤ e」は < e と読む — 排他化。D = e は (a) 側
  で評価 0.63 は成立)〕)かつ σ ≥ 1/10:
  t* = argmax|1+H| で g(t*) ≥ σ/e ≥ 1/(10e) ⇒ **‖g‖_{I_k} ≤ 2 ≤ 20e·‖g‖_{J_k}** ✓。
- **(c-ii) 中間深度**: (a) 否かつ c₁ρ⁹ ≤ σ < 1/10: 同様に ‖g‖_{J_k} ≥ σ/e ≥ c₁ρ⁹/e ⇒
  **‖g‖_{I_k} ≤ (2e/c₁)·ρ⁻⁹·‖g‖_{J_k}** ✓。**c₁ の menu 規約([GC4A1-02] 対応)**:
  本 packet は **standing ceiling c₁ ∈ (0, 10⁻²]** を先に固定する(QR5 の menu は
  ρ⁵ 用で流用不可のため、PBK22 用の制約を独立に宣言)。最終値は A.4/A.5 の menu が
  この ceiling 内で確定する。上の場合分けは任意の c₁ ∈ (0, 10⁻²] について排反・網羅
  ((a) 否の下で σ の三分割 [0, c₁ρ⁹) / [c₁ρ⁹, 1/10) / [1/10, ∞) — ρ ≤ 1 より
  c₁ρ⁹ ≤ 10⁻² < 1/10 ✓)。
- **(c-i) 深平坦**: (a) 否かつ σ < c₁ρ⁹ — 以下の層別の後、JF₉(A.2)・two-sided
  P4(A.3)・WE₉(A.4)へ。**本 packet はここを閉じない**。∎

**(F2²-4) divisor 層別(deep-flat 域の前処理)**:
- **共通因子の exact 相殺(cell 局所 — [GC4A1-03])**: 各 cell 上で
  D := gcd(P₁, P₂)(モニック代表、deg D =: d_common ≤ 2)、P_i = D·P̃_i
  (P̃₁, P̃₂ 互いに素)。**divisor データは cell 局所**であり(P_i は cell ごとの F2
  出力 — J_k 全体の単一 D は存在しない)、A.2 へは
  `divisor_record := {cell_id ↦ (branch 対, P₁, P₂, D, P̃₁, P̃₂)}` を渡す。cell 境界の
  帰属は §8.1 の左閉右開規約。D1/D2 branch の P_i は定数なので、非自明な D は
  **D3–D3 cell に限る**。
  F = D·F̃(F̃ := P̃₁V₁e^{r₁} + P̃₂V₂e^{r₂})かつ
  U_H = log|D| + Ũ_H(Ũ_H := max(log|P̃₁V₁e^{r₁}|, log|P̃₂V₂e^{r₂}|))なので
  **g = e^{−Ũ_H}|F̃| = g̃ — 共通因子は weighted ratio から exact に消える**。
  深平坦解析は互いに素な reduced pair (P̃₁, P̃₂) に帰着し、A.2 の次数予算は
  9 − 2·d_common … ではなく **W_c の ord F = ord D + ord F̃ 分解により
  ord F̃ ≤ 9 − (D の消滅次数)** の形で消費する(正確な予算勘定は A.2 の義務)。
- **片側零点の非深平坦性(観察)**: t₀ が P̃₁ のみの零点なら近傍で |H| 小 ⇒
  |1+H| ≈ 1 — 深平坦集合から自動排除。P̃₂ のみの零点(H の極)も対称に排除
  (g → 1)。**定量的 tube(排除近傍の幅と定数)は A.3 の義務** — 本 packet は
  層別(numerator-only / denominator-only / common)の三分岐と各分岐の行き先のみを
  固定する。
- **lead 下界 obligation の候補解消経路(§8.1 (3) の送り事項 — [GC4A1-04] で表現を
  訂正: obligation は A.2 受理まで open のまま)**: F2 により block は **exact 多項式
  因子 P_i** を持つので、深平坦比較を |P̃₁| vs |P̃₂| の直接比較に置き換える経路が
  開ける — ただし F2 は P̃_i の先頭係数の**一様下界を与えない**ため、これは
  「候補経路」であり解消ではない。定量比較の成立可否は A.2(JF₉)の証明義務。
  A.2 が受理された場合に限り、GC-3 §7.3 の lead_i field を「P̃_i の係数 witness」へ
  差し替える spec 改訂(versioned 方式)を行う。∎

**(F2²-5) 深平坦窓の u-形**: (c-i) の J_k 上(σ < c₁ρ⁹ ≤ 10⁻²(c₁ ceiling と ρ ≤ 1
より)・|H| ∈ [e^{−1}, e])では
−H が 1 近傍にあり、u := Log(−H)(principal)が定義され |u| ≤ 2|1 + H| ≤ 2c₁ρ⁹、
  u = log(P̃₁/P̃₂) + log(V₁/V₂) + (r₁ − r₂) − iπ (mod 2πi、cell 上の分枝固定)
— 「deg ≤ 2 有理 log + 有界単位 log + 二次多項式」の形。全窓への分枝接続は
A.5(bootstrap)の義務(QR5 P3 と同配置)。∎

**scope(非主張)**: (c-i) の閉鎖(JF₉/P4/WE₉/BOOT/ASM)、γ の確定、
V_i の複素 collar 評価(A.3 — COLLAR-POLE 対応)、FR 条件の最終充足(A.6)。
人間による査読は未実施。

### 8.4 GC-4A.2a JF9-EXACT(exact bridge と有限 m 二分岐 — accepted、R-GC4A2A R2 PASS、fixed SHA `5bb69af`)

**設定**: A.1 の (c-i) 深平坦窓 W ⊂ J_k(σ = sup|1+H| < c₁ρ⁹、|H| ∈ [e⁻¹, e]、
u = Log(−H) 解析的、|u| ≤ 2c₁ρ⁹)、cell 局所 divisor_record(D、P̃_i、C_i := B_i/D)。
t₀ ∈ W。**入力仮定**: node の 4 原子は constant-gauge quotient 済みで相異
(全対の指数差が非定数 — SPLIT4/§7.1 の quotient 規約)。本 packet は
**有限 m の exact 主張のみ**を行う — 一様定数(κ、λ、c_J)は A.2b/A.2c の義務。

**(EX-1) Taylor gauge**: p := T_{2,t₀}u(u の t₀ における 2 次 Taylor 多項式)、
v := u − p。構成より v(t₀) = v′(t₀) = v″(t₀) = 0 が exact に成立。v は W 上解析的。∎

**(EX-2) 橋の恒等式**: Φ_p := B₁ + e^{p} B₂ と置く。W 上で e^{u} = −H = −B₁/B₂
(u の定義)より B₁ = −e^{u}B₂、よって
  Φ_p = (−e^{u} + e^{p})B₂ = e^{p}B₂(1 − e^{v}) = **D · e^{p} · C₂ · (1 − e^{v})**。∎

**(EX-3) 消滅次数の橋**: v ≢ 0 かつ v⁽ⁿ⁾(t₀) = 0(n = 0..N)なら
ord_{t₀}(1 − e^{v}) = ord_{t₀} v ≥ N + 1(1 − e^{w} の w = 0 での単純零 × 合成)。
d₀ := ord_{t₀} D、ord C₂ ≥ 0 より
  **ord_{t₀} Φ_p ≥ d₀ + N + 1**。∎

**(EX-4) 有限 m 二分岐(本 packet の主定理)**: N := 9 − d₀ とする。次のいずれかが
成立する:
  **(i) v ≡ 0(W 上)** — このとき u = p(二次)、B₁ = −e^{p}B₂、Φ_p ≡ 0。
  **二次比枝**として deg≤2 route(A.4 系で処理する Chebyshev/Remez 枝)へ dispatch。
  **(ii) (v⁽³⁾, …, v⁽ᴺ⁾)(t₀) ≠ (0, …, 0)** — jet 床の有限 m 形。
*証明*: (i) 否(v ≢ 0)とし、v⁽ⁿ⁾(t₀) = 0(n = 3..N — 0..2 は (EX-1) で自動)と仮定
して矛盾を導く。(EX-3) より ord Φ_p ≥ d₀ + N + 1 = 10。Φ_p は 4 つの二次位相
{g_{1,1}, g_{1,2}, p + g_{2,1}, p + g_{2,2}}(g_{i,j} = pair i の原子指数)の指数結合で、
係数は元の原子係数(非零 — zero-pruning 済み)。場合分け:
- **(a) shifted 4 位相の全対差が非定数**: Φ_p は真正 4 原子結合(≢ 0 — 相異
  指数系の非零係数結合は L0 で非零)なので **W_c(4)(§3.1、任意中心)より
  ord ≤ D_W(4) = 9** — 10 と矛盾。
- **(b) shifted 位相のある対の差が定数**(c = 0 の exact 一致を含む —
  g_{1,j} − (p + g_{2,l}) ≡ c ∈ ℂ の場合、指数は定数倍で比例。[GC4A2A-01] 対応:
  pair 内は η_i 非定数なので pair 間対のみ起き得る): 定数差対を e^{c} の係数吸収で
  exact に合算(constant-gauge equivalence — 閉包 §4.3.6 N-pre と同じ操作)し、
  全対差が非定数な c′ < 4 本の系に帰着。
  - 合算後も非零項が残るなら W_c(c′) より ord ≤ D_W(c′) ≤ D_W(3) = 5 < 10 — 矛盾。
  - 合算で全係数が消えるなら Φ_p ≡ 0 ⇒ (EX-2) より 1 − e^{v} ≡ 0(D, e^{p}, C₂ ≢ 0)
    ⇒ v は 2πiℤ 値の局所定数 ⇒ **W は区間(連結)**なので v は定数、v(t₀) = 0 より
  **v ≡ 0** — (i) 否に矛盾([GC4A2A-03]: 連結性を明記)。
いずれの枝でも矛盾するので (ii) が成立。∎
(注: 一致の判定・合算は**有限 m の exact 操作**であり、衝突「極限」の confluent 現象は
ここでは生じない — それは A.2b/c の一様性解析の対象。)

**(EX-5) jet の exact recurrence(authoring location)**: u の jets は
log-微分の三角再帰で exact に計算する: L_i := (log B_i)′ = B_i′/B_i とし、
B_i の Taylor 係数 {b_{i,n}}(原子指数の指数級数 — E 型再帰で exact)から、
B_i′ = L_i · B_i の Taylor 展開
  **(n+1)·b_{i,n+1} = Σ_{j=0}^{n} ℓ_{i,j} · b_{i,n−j}**  (ℓ_{i,j} = L_i の j 次係数)
を ℓ_{i,·} について三角に解く([GC4A2A-02] 訂正 — 検算: B = e^s なら b_n = 1/n!、
ℓ₀ = 1、ℓ_{j≥1} = 0 で両辺 (n+1)/(n+1)! = Σ 1/(n−j)!·[j=0] ✓。b_{i,0} = B_i(t₀) ≠ 0 の
chart — 零点 chart では divisor_record 経由で C_i に対し同じ再帰)。
u′ = L₁ − L₂ より **u の (n+1) 次 Taylor 係数 = (ℓ_{1,n} − ℓ_{2,n})/(n+1)**(n ≥ 0)、
u(t₀) = Log(−H(t₀))。
数値検証(JF-NONCOMPACT fixture)はこの再帰を唯一の jet 計算法とする
(finite difference 禁止 — consult #9)。∎

**scope(非主張)**: 一様 jet 床(κ・λ・c_J — A.2b/A.2c)、collar(A.3a)、
deg≤2 枝の処理(A.4 系)、10 階上界(A.3b)。人間による査読は未実施。

### 8.5 GC-4A.3a PBK22-ZF(reduced zero-free collar と窓再配置 — accepted、R-GC4A3A R2 PASS、fixed SHA `926093c`)

**設定**: A.1 の cell(両 pair held、F2 branch 固定、divisor_record)と (c-i) 深平坦
状況。reduced 零点 = P̃₁ の零点(≤ 2)∪ P̃₂ の零点(≤ 2)、計 ≤ 4 個(cell 局所)。
V_i = E(z_i(t))(E(z) = (e^z − 1)/z)。**依存は A.1 のみ**(A.2 系への循環なし)。
10 階上界・Cauchy 評価は A.3b の義務(本 packet は collar の幾何のみ)。

**(ZF-1) V 単位の零点自由複素 collar(graded)**: E の零点は z ∈ 2πiℤ∖{0}。
F2(D3 branch)より実軸上 z_i(t) ∈ B* = [−17/8, 17/8] × i[−(π+1/4), π+1/4]、
特に |Im z_i| ≤ π + 1/4 で 2π までの余白 ≥ 2π − (π+1/4) = π − 1/4 > 5/2。
複素方向 |y| ≤ h ≤ 1 の帯での drift は、η̃_i が二次(η̃_i″ = η_i″ 定数)なので
Taylor 展開が exact に
  z_i(t+iy) − z_i(t) = iy·η̃_i′(t) − y²·η̃_i″/2
となり([GC4A3A-02] — 帯上評価の根拠)、(BRF-1) の |η_i″| = |ΔA_i| ≤ s_i² ≤ 1/16
(m ≥ m_BRF0)と |η̃_i′(t)| ≤ Λ_{i,k} より
  |z_i(t+iy) − z_i(t)| ≤ |y|·(Λ_{i,k} + s_i²·h/2) ≤ (Λ_{i,k} + 2)|y|。よって
  **h_V := min(1, 1/(Λ_{1,k} + 2), 1/(Λ_{2,k} + 2))**
の複素 collar 上で drift ≤ 1、すなわち |Im z_i| ≤ π + 1/4 + 1 < 2π。
**E の零点は純虚(2πiℤ∖{0})なので |Im z_i| < 2π だけで除外される**(実部の
B* 逸脱 ≤ 17/8 + 1 は無関係 — [GC4A3A-01] の表現修正)。
**D1/D2 branch([GC4A3A-01] 閉鎖)**: V_i = 1 − e^{∓z} の零点は z ∈ 2πiℤ(z = 0
込み)。z ≠ 0 の零点は上と同じ |Im| 勘定で除外。z = 0 は F2 の D1: Re z ≥ 15/8
(D2: ≤ −15/8)と drift ≤ 1 より collar 上 **Re z ≥ 7/8 > 0(D2: ≤ −7/8 < 0)** で
除外。**V₁, V₂ は collar 上零点なし**。∎

**(ZF-2) SN-2|2: 窓再配置の鳩ノ巣**: N_A := 13 とし、J_k(長さ ρ = ε_chain)を
等分した部分窓 S_1, …, S_{13}(長さ ℓ := ρ/13、半開)を考える。排除判定を**狭義**で
  S_j 排除 :⟺ ∃ reduced 零点 z: dist(Re z, S_j) < ℓ
と置く。**各零点が排除する部分窓は高々 3 個**: Re z を含む(または最近接の)窓 S_j に
対し、S_{j±2} 以遠は dist ≥ ℓ(隣窓 1 本分)なので排除されない(境界配置でも
dist = ℓ は狭義判定で非排除)。零点 ≤ 4 個で排除 ≤ 12 < 13 — **少なくとも 1 個の
部分窓 S が残り、dist(Re z, S) ≥ ℓ = ρ/13(全 reduced 零点 z)**。
S の複素 collar 半径を **r_S := min(ρ/26, h_V)** と取れば、collar 内の任意の点と
零点の実部距離 ≥ ρ/13 − ρ/26 = ρ/26 > 0 — collar は全 reduced 零点と全 V 零点
((ZF-1))を含まない。**零点自由複素 collar 付き source 窓 S の存在**。∎
(注: 排除判定は Re z のみで行う — Im z ≠ 0 の複素零点は実部が S から遠ければ
collar(幅 r_S ≤ ρ/26)に入らない。Im 方向は r_S ≤ h_V が V 側を、多項式零点は
実部距離が押さえる。)

**(ZF-3) 出力契約(型付き — [GC4A3A-03])**: A.2b/A.3b が消費する interface:
  `zf_witness := (cell_id, S = [a_S, b_S)(半開・端点は ℝ、b_S − a_S = ρ/13),
   r_S ∈ (0, min(ρ/26, h_V)], h_V ∈ (0, 1],
   zeros_P̃₁ / zeros_P̃₂ : ℂ 値リスト(重複度込み、各 ≤ 2),
   invariants: (i) ∀z ∈ zeros_P̃₁ ∪ zeros_P̃₂: dist(Re z, S) ≥ ρ/13、
   (ii) collar(S, r_S) 上 V₁V₂ ≠ 0((ZF-1))、
   (iii) S ⊂ J_k)`
— invariants は record 生成時の検証条件(fail-closed: 不成立なら record を作らない)。
divisor_record と同じ cell 粒度。深平坦判定(A.1 の σ)は S 上で再評価する
(J_k 深平坦 ⇒ S ⊂ J_k でも深平坦 — sup の部分集合単調性)。d₀ = ord_{t₀}D は
S の中心 t₀ で読み直す(divisor_record から exact)。
**scope 明記([GC4A3A-04])**: 本 collar が除外するのは **reduced 零点(P̃₁/P̃₂)と
V 零点のみ** — 共通因子 D の零点は除外せず、d₀ = ord_{t₀}D として A.2a の予算
N = 9 − d₀ に保持される(common-zero は §8.3 (F2²-4) の exact 相殺で g から消えて
おり、collar の対象ではない)。∎

**scope(非主張)**: collar 上の導関数上界(10 階 — A.3b)、一様定数の compactification
(A.2b/c)、S 上の kernel 不等式。人間による査読は未実施。

### 8.6 GC-4A.2b JF9-NORM(有限 chart atlas と正規化 — **R-GC4A2B R9 ACCEPTED、fixed SHA `a2302f3`**)

**設計裁定(consult #10 — R1 の 6 blocking への回答)**: v1 の大域 X̄・大域 metric・
大域連続 J は**撤回**(それらの修理は GC-9 級の compactification 本体に膨張する)。
QR5 P2 と同じ**有限 chart 方式**を採る: 各 chart の閉座標箱のみ compact とし、
大域貼り合わせを要求しない。**本 packet は正の床を主張しない**(床 = A.2c)。

**(N-0) 前処理(exact — chart 選択より先)**:
(0a) 中心化 x := t − t₀、各位相 q_j(x) = A_jx²/2 + B_jx + γ_j の γ_j を係数へ吸収。
(0b) **merge-first**: (A_j, B_j) が一致する原子を constant-gauge class として exact 合算、
零係数 class を削除。残存 class 数 r:
  r = 0 ⇒ Φ_p ≡ 0 = QR exit(v ≡ 0)。r = 1 ⇒ 単原子 exit(低 arity)。
  2 ≤ r ≤ 4 ⇒ このとき初めて **λ := max_{a<b} max(|B_a − B_b|, |A_a − A_b|^{1/2}) > 0**
  (merge 後は全対の (A,B) 差非零 — [GC4A2B-02] 解消)。
(0c) **gauge section の明示([GC4A2BR3-05]、[GC4A2BR4-04] で決定的に)**:
ℂ 上の全順序 z ≺ w :⟺ Re z < Re w ∨ (Re z = Re w ∧ Im z < Im w)、class (A,B) には
(A, B) の辞書式でこの ≺ を適用。merge 後の class は (A,B) が相異なる((0b))ので
この順序は strict — **anchor := ≺-最小 class(一意・計算可能)**、q̄ := その位相。
残る class の絶対座標 = anchor との差(減算 — 除算でないので発散しない)。
|A_a − A_anchor| ≤ λ²、|B_a − B_anchor| ≤ λ(λ の定義 = 対差の weighted max)なので
λ-正規化座標 ((A_a−A_anchor)/λ², (B_a−B_anchor)/λ) は閉単位円板に入る
(部分列コンパクト性の前提が成立)。
共通 gauge は **Φ_p = e^{q̄}·Σ c_j e^{q_j − q̄} の非零共通因子 quotient**
([GC4A2B-07] — 「係数不変」表現を撤回)+ 係数の **sup-norm 正規化 ‖c‖_∞ = 1**
([GC4A2BR2-01] — lexicographic pivot = 1 は非コンパクト((ε,1) ↦ (1,ε⁻¹) の発散)の
ため撤回。‖c‖_∞ = 1 の球面はコンパクト)。
**座標値域表(閉箱)**: merge 後 class 位相 **((A_a − A_anchor)/λ², (B_a − B_anchor)/λ)**
∈ 閉単位円板((0c) の anchor 差 — |A_a − A_anchor| ≤ λ²、|B_a − B_anchor| ≤ λ)、
係数 ∈ {‖c‖_∞ = 1} 球面、θ ∈ S¹、rate flag 比 ∈ [0,1]、
E_i chart 座標 ∈ 各 F2 branch の**閉**領域(D3: 閉単位円板 — 中心 0 は除かず、
E_i = 0 は boundary_routes で D_{i,0} chart へ送る面。D1/D2: 閉単位円板)、δ_i ∈ [0,1]、
τ ∈ [0,1]、ζ ∈ 閉円板 ∪ {∞}(ζ⁻¹ chart で被覆)。**band 境界は半開(左閉右開)+
優先順位で一意**(selector の各判定は「≥ ε(inner)」で発火、「< ε」で次段 — 決定的)。

**(N-1) ChartSpec 型**:
  `ChartSpec := (chart_id, domain_predicate, centered_coordinates, gauge_section,
   coefficient_pivot, λ, small_parameters, rate_flag,
   diagnostic_generators R_C(床契約には不使用 — (N-6)(6e)), κ_C := κ∘param_C, R_Q,
   normalized_jet_map 𝒥_C, boundary_routes, overlap_certificates)`

**GCRouteRecordEnum-v2([GC4A2BR5-B06] — versioned 拡張、accepted §7.1 は不変)**:
A.2b を消費する record は
  `GCRouteRecord-v2 := GCRouteRecord(§7.1) + (chart_id, q_band_witness,
   zero_flag_witness, boundary_route_chain)`
を必須とする。field 型([GC4A2BR7-B04] で有限型を完備化):
- `chart_id ∈ GCChartIdEnum := {M_0, M_1, M_2, M_3, M_4, R, D_{1,0}, D_{1,∞},
  D_{2,0}, D_{2,∞}, S_{1≺2}, S_{2≺1}, C_1, C_2, C_1^{(2)}, C_2^{(2)}, C_12,
  C_12^{(2)}, Z, G, Q_C}`(有限 enum — 21 値。列挙外は record 生成禁止)。
- `face_id ∈ FaceIdEnum := {coeff-zero-a (a = 1..4), E_i-zero, E_i-infty (i = 1,2),
  tau-zero, gcd-exact, kappa-zero, zeta-collision, zeta-infty}`(有限 enum —
  (N-5) route 表と 1:1。zeta-collision/zeta-infty は [GC4A2CR2-03] で追加)。
- `target_chart_id ∈ GCChartIdEnum ∪ {exit-v0, exit-low-arity}`。
- `rank_before ∈ {0..4} × {0..9}`(rank = (r, 9−d₀))、
  `rank_after ∈ ({0..4} × {0..9}) ∪ {exit}`([GC4A2BR8-B04] — union 型)。
  **非終端 entry**(target_chart_id ∈ GCChartIdEnum)は verified flag
  `rank_after <_lex rank_before` 必須(strict 降下 — flag 不成立は record 生成禁止)。
  **終端 entry**(target_chart_id ∈ {exit-v0, exit-low-arity})は rank_after = exit
  で chain はそこで終端(以降の entry を持つ record は生成禁止)。
- `q_band_witness := (α₀, α₁, α₂ ∈ ℂ の実値, verified flags |α_k| ≤ R_Q (k=0,1,2))`
  ((6a) の p ∈ 𝒬_band 保証 — 欠落・violation flag は record 生成禁止)。
- `zero_flag_witness := (min_i |B_i(t₀)| の実値, ≥ ε_Z の verified flag)`(structural
  chart のみ — Z/G 行きは flag 不成立で記録)。
- `boundary_route_chain := 有限列 [(face_id, target_chart_id, rank_before, rank_after)]`
  ((N-5) の rank strict 降下の検証列)。
**v1 GCRouteRecord による A.2b 消費は禁止(fail-closed)** — D-PBK-22v2 と同じ
versioned 拡張様式。

**(N-2) 基本 chart 表**(交差は新 chart でなく **ordered rate flag** で表す):

| chart | 主座標・小パラメタ | chart 上の床(A.2c の証明対象 — ここでは宣言) |
|---|---|---|
| M_r(merge/低 arity) | merge 後 class 位相 ((A_a−A_anchor)/λ², (B_a−B_anchor)/λ)((0c) anchor 差)、projective 係数(r ≤ 3) | r=0: v≡0 exit。r=1: 単原子 exit(jet・overlap 契約対象外)。r∈{2,3}: W_c(r) 系 |
| R(regular) | 位相 pivot・係数 pivot・E_i が {0,1,∞} から離隔・scale 比下方離隔 | max|𝒥_{R,n}| ≥ c_R·κ(非消滅 = W_c(4)) |
| D_{i,0}/D_{i,∞} | E_i = rω / ω/r(r ↓ 0、|ω| = 1) | QR5 P2 の E→0,∞ 型明示計算(片 pair 単原子化) |
| S_{1≺2}/S_{2≺1} | τ = λ₁/λ₂(または逆数)、支配側 λ = 1 正規化、劣位側は 0/1 次 divided-difference moment | surviving moment 通常 ⇒ 低 arity floor、退化 ⇒ C_i へ |
| C_i / C_i^{(2)}(片側 confluent、affine / 二次退化) | δ_i = s_i/λ、方向 h_i、係数 (a_i, b_i)(C_i^{(2)} は (a_i, b_i, c_i) — deg ≤ 2)。**flag 判定: |β_i| ≥ ε_C·|ΔA_i|·w(affine)/ < (quadratic — 半開)**、β_i = ΔB_i + ΔA_i t₀、w = 窓幅 | 極限 (a_i + b_i h_i (+ c_i h_i²))e^{q_i} — 低 arity/混合 floor |
| C_12 / C_12^{(2)}(両側 confluent) | (δ₁, δ₂) + 両 divided-difference 座標(deg ≤ 2 まで — 閉箱: 係数 ∈ ‖·‖_∞ = 1 球面) | 極限 P₁e^{q₁} + P₂e^{q₂}(**deg ≤ 2**)⇒ **W_CONFL(2,2) v2(B_CONFL = 6 目標)** |
| Z/G(zero・gcd) | reduced 零点の正規化座標 **ζ := λ(z − t₀)**(と ζ⁻¹ chart)、分子/分母 root separation | 非共通 root = log principal part floor、両側近接 = gcd divided-difference、exact 一致 = D 再取得 |
| Q_C(QR blow-up) | 統一 κ((N-6))の blow-up: 0 < κ < ε_Q 帯、**座標 = structural 座標 + κ のみ**(κ は連続 — (6b))。Q₀ の α は座標でなく record 注記([GC4A2BR7-B03]) | max|𝒥_{C,n}|/κ ≥ c_{Q,C}(A.2c の主 transversality 義務) |

**(N-3) collar scaling の訂正([GC4A2B-04] 解消)**: 正規化変数は y = λ(t − t₀) なので
零点座標は **ζ = λ(z − t₀)**(v1 の「零点位置/λ」は逆 — 撤回)。zf_witness invariant
(i) は **|ζ| ≥ λρ/13** となり、**λ → ∞ では零点は無限遠へ出る**(collar 侵入なし)。
λρ → 0 の場合のみ Z chart に入る。分子・分母零点の同時近接は G chart、exact 一致は
D の再取得(gcd-transition)。「侵入は生じない」の v1 宣言は撤回し、Z/G chart が吸収。

**(N-4) gcd-transition([GC4A2B-03] の d₀ 問題)**: d₀ は位相座標にしない。record に
  `(source_d₀, target_d₀ ≥ source_d₀, gcd_transition_ref)`
を持たせ、境界で d₀ が増える場合は **jet range 埋め込み**
  {3, …, 9 − d₀⁺} ⊆ {3, …, 9 − d₀}
により、境界 floor(短い range)が元の max(長い range)へそのまま埋め込まれる
(max の単調性 — 証明は自明)。∎

**(N-5) selector と部分列網羅性**: 固定小定数列
0 < ε_Q ≪ ε_G ≪ ε_Z ≪ ε_C ≪ ε_S ≪ ε_D < 1([GC4A2BR5-B08] で ε_Z を追加)
と inner/outer band で、優先順位
  (1) exact exit →(2) pivot 固定 →(3) QR-near →(4) zero/gcd →(5) confluent
  →(6) scale 分離 →(7) D1/D2 →(8) regular
の **first-match selector**([GC4A2BR7-B05] で述語を完備化)を定義する。
**各段の domain predicate(上から評価し最初に成立した段が chart を割り当てる —
決定性は述語の計算可能性と評価順、網羅性は段 (8) が補集合であることから従う)**:

| 段 | predicate(すべて computable、半開規約: 「< ε」で発火・「≥ ε」で次段) | 割当 |
|---|---|---|
| (1) | merge 後 r ≤ 1(exact)、または κ = 0(exact — (6d)) | exit(v≡0 / 単原子) |
| (2) | 常に成立(anchor := ≺-最小 class — (0c)。割当でなく gauge 固定) | — |
| (3) | 0 < κ < ε_Q | Q_C |
| (4) | **段内順序([GC4A2BR8-B05]): (4a) 零点 exact 一致(→ D 再取得)→ (4b) min_i |B_i(t₀)| < ε_Z(→ Z)→ (4c) 分子分母零点の ζ 距離 < ε_G(→ G)**。段内も first-match。witness = `zero_flag_witness` | D / Z / G |
| (5) | δ_i = s_i/λ < ε_C(片側 → C_i、両側 → C_12。sub-chart は N-8 の β 比 flag で ^{(2)} 系へ — 半開) | C 系 |
| (6) | τ := min(λ₁,λ₂)/max(λ₁,λ₂) < ε_S。**λ_i の定義([GC4A2BR8-B05]): λ_i := max(|ΔB_i|, |ΔA_i|^{1/2})(side i の pair 内差 — child_collision_witness の s_i と同じ configuration データ。global λ とは別物)**。S_{1≺2} は λ₁ ≤ λ₂(半開: 等号は 1≺2 側) | S_{1≺2}/S_{2≺1} |
| (7) | |E_i| < ε_D または |E_i| > 1/ε_D。**両 i 成立時は最小 index i = 1 を chart に採用し、他方は ordered rate flag に記録([GC4A2BR8-B05] — index tie-break)** | D_{i,0}/D_{i,∞} |
| (8) | 上記いずれも不成立(補集合) | R |

よって任意の admissible 配置は**ちょうど 1 つ**の割当を受ける(first-match +
段 (8) 補集合)。structural chart((5) 以降と M_r)では |B_i(t₀)| ≥ ε_Z が
routing による定義的下限。複数退化の同時発生は **ordered rate flag**(最初の pivot 退化量
ε_{π₁} を選び ε_{π₂}/ε_{π₁}, … ∈ [0,1] を記録 — 有限 permutation)で表す。
**網羅性補題(A.2b の主証明 — [GC4A2BR4-05] で境界処理を補完)**: 任意の
admissible 配置列は、merge-first exit に入るか、有限部分列上で
(chart_id, pivot, rate flag, d₀-transition type) が固定され、その chart の
**閉座標箱内で収束部分列を持ち、極限は boundary_routes の有限鎖の後にある chart の
domain 内点に対応する**。
*証明*: (i) 選択肢(chart_id ≤ 8 家族・pivot ≤ 有限・flag permutation ≤ 有限・
d₀-transition ≤ 有限)は全て有限なので鳩ノ巣で部分列固定。固定後の座標は各 chart の
定義により**閉**箱に値を取る((N-2) — D3 も閉円板に修正済み)ので
Bolzano–Weierstrass で極限が閉箱内に存在。
(ii) **境界の処理**: band 境界は半開 + 優先順位なので、任意の極限配置は selector で
**ちょうど 1 つ**の chart に割り当てられる(述語の分割 — ping-pong なし)。極限が
固定 chart の domain 内点ならそこで終了。境界面(座標箱の閉包にのみ属す点)なら
boundary_routes が送り先を与える。**boundary_routes の全列挙
([GC4A2BR5-B05])**:

| face | 送り先 | rank への作用 |
|---|---|---|
| band 境界(ε_Q/ε_G/ε_Z/ε_C/ε_S/ε_D、E_i band)| route ではない — 半開分割で selector が一意割当 | 不変(遷移なし) |
| κ = 0(exact QR — [GC4A2BR7-B02]) | v ≡ 0 exit((6c)(6d)) | 終端(rank_after = exit — [GC4A2BR8-B04]) |
| 係数消滅面 c_a = 0(任意 chart) | M_{r−1} 家族(r−1 ≤ 1 なら exit-v0/exit-low-arity の終端 entry) | r 減(終端時は rank_after = exit) |
| E_i = 0 / ∞(D3 中心・ζ⁻¹ chart の 0) | D_{i,0} / D_{i,∞}(単原子化) | r 減 |
| τ = 0(S) | 劣位側消滅 → M_{r′} | r 減 |
| 零点 exact 一致(G)(face_id = gcd-exact) | D 再取得((N-4) gcd-transition) | d₀ 増 |
| 零点衝突(Z 内、分子同士/分母同士 — face_id = zeta-collision) | 重複度統合後の Z(零点個数減 — 座標次元減の sub-box)または gcd-exact 経由で D | 不変(座標簿記)/ d₀ 増 |
| ζ → ∞(Z の ζ⁻¹ chart 原点 — face_id = zeta-infty) | 零点が collar 外へ = 零点個数減の Z sub-box | 不変(座標簿記) |
| δ_i = 0(C の極限面) | 遷移なし — C chart の domain 内点(limit object) | 不変 |

**真の遷移は離散 rank rank := (r, 9 − d₀) の辞書式を strict に下げ、鎖に沿って
r は非増加・d₀ は非減少(表の全行で単調)**。
r ∈ {0..4}、d₀ ∈ {0..9} なので鎖長 ≤ 4 + 9 = 13 で必ず domain 内点に到達
(r = 0/1 は merge/低 arity exit)。∎(大域 X̄ の compact 性をこれで**置換**。)

**(N-6) 統一 κ([GC4A2BR4-01][02] — 親定義を実体化し chart-local を恒等写像に還元)**:

**(6a) 𝒬_band の明示定義**: λ-正規化変数 y = λ(t − t₀) 上の二次多項式
  𝒬_band := { Q(y) = α₂y² + α₁y + α₀ : (α₂, α₁, α₀) ∈ ℂ³, |α_k| ≤ R_Q }
(閉 polydisc — compact)。**R_Q は global 宣言定数**(全 chart 共通 —
[GC4A2BR5-B01]: chart 別にすると overlap 上で κ の値が一致しない。ChartSpec の
R_Q 欄は global 定数への参照)。
**座標接続([GC4A2BR5-B02])**: p = T₂u は t 座標の二次多項式
p(t) = p₀ + p₁(t−t₀) + p₂(t−t₀)²。y = λ(t−t₀) との同一視は
**Q(y) := p(t)、α_k := p_k/λᵏ**(k = 0,1,2)。よって
  **p ∈ 𝒬_band ⟺ |p_k|/λᵏ ≤ R_Q (k = 0,1,2)**
であり、`q_band_witness` の α 座標はこの λ-正規化係数(型は (N-1)
GCRouteRecord-v2)。witness が欠落・違反する record は生成禁止(unresolved)。
「p が探索集合に入る」ことは受理済み record の**型的保証**であり、証明義務は
witness 検査に還元される。

**(6b) κ の親定義と連続性([GC4A2BR5-B03] — 係数ベクトルを撤回し C⁰ ノルムへ)**:
共通 gauge((0c))の y 座標で Φ_Q := B₁ + e^Q B₂(side 関数は y 座標表示)とし、
  **κ(x) := min_{Q ∈ 𝒬_band} sup_{|y| ≤ 1} |Φ_Q(x)(y)|**。
merge・係数ベクトルは**定義に使わない**(Q の変動で q₁ と q₂ + Q が一致し class 数が
変わる問題 — B03 — は sup ノルムでは生じない: 次元概念そのものが不要)。
連続性: (x, Q) ↦ Φ_Q(x) は閉円板上一様収束位相で連続(整関数、係数は閉箱座標と
α の連続関数、compact 上一様)、sup ノルムは C⁰(D̄) 上連続、compact な 𝒬_band 上の
min は Weierstrass で**到達**し、κ は chart 閉箱上**連続**(compact 族上の min の
一様連続性)。**κ = 0 ⟺ ∃Q₀: Φ_{Q₀} ≡ 0 on |y| ≤ 1 ⟺ Φ_{Q₀} ≡ 0**(整関数の
一致定理 — 閉円板上の零は全域零)。
**Q₀ の決定的選択([GC4A2BR6-07]、役割は [GC4A2BR7-B03] で record 注記に限定)**:
argmin 集合は compact(κ を実現する Q の集合 = 連続関数の水準集合 ∩ 𝒬_band —
閉かつ有界)。その上で (Re α₂, Im α₂, Re α₁, Im α₁, Re α₀, Im α₀) の
**辞書式最小元**(compact 集合上の逐次座標最小化 — 各段で非空 compact に絞られ、
6 段で一意)を Q₀ と定める。**α(Q₀) は chart 座標ではなく record の決定的注記**
(argmin の極限跳びによる選択写像の不連続は網羅性補題に影響しない — 補題の
compactness は structural 座標 + κ(いずれも連続)のみで走り、選択写像の連続性を
要求しない)。overlap 上の record 同一性は同一 configuration に同一 tie-break を
適用することで従う(点ごとの一意性のみ使用)。

**(6c) κ = 0 ⟺ v ≡ 0**:
(⇐) v ≡ 0 ⇒ Φ_p ≡ 0(A.2a (EX-4))、p ∈ 𝒬_band((6a) の witness)⇒ κ ≤ 0、
ノルムの非負性から **κ = 0**。
(⇒)([GC4A2BR8-B01] — R7 版の 4 項恒等式論法は Φ_Q の向きを取り違えており
撤回。(6b) の sup ノルム化により、そもそも**指数多項式の独立性論法自体が不要**に
なっていたことを明記し、以下の直接論法に全面置換):
κ = 0 ⇒ min の到達点 Q₀ で **Φ_{Q₀} = B₁ + e^{Q₀}B₂ ≡ 0(関数として — (6b) の
一致定理)**。よって {B₂ ≠ 0}(B₂ ≢ 0 なので開稠密)上で
  −B₁/B₂ = e^{Q₀}、すなわち −H = e^{Q₀}
⇒ u := Log(−H) = Q₀ + 2πik(接続成分ごとに局所定数)⇒ T₂u = Q₀ + 定数
⇒ **v = u − T₂u ≡ 0**(定数と 2πik は T₂ 減算で消える)。∎
この論法は side 関数の内部構造(P_i、V_i = E(z_i)、confluent か否か)に
**一切依存しない** — chart 場合分け・class 独立性(L0)・有理性はいずれも不要
(いずれも κ が係数ベクトル norm だった旧版((6b) v0.19.3 以前)の遺物)。
(補題 EL は本節では不要になったが、A.2c の W_CONFL 証明が参照するため定義は
保持する。)
**補題 EL(有理・指数排除)**: r 非定数多項式なら e^r は有理式でない。
*証明*: e^r = R 有理なら r′ = R′/R。R′/R は |x| → ∞ で → 0(単純極の和)、
r′ は非零多項式で減衰しない。矛盾。∎

**(6d) QR-near 述語と ε_Q([GC4A2BR4-02]、[GC4A2BR7-B02] で κ = 0 を分離)**:
**κ = 0 は exact QR exit**((6c) より v ≡ 0 — merge-first (0b) の r = 0 exit と同種の
exact exit であり、Q_C を含むどの chart にも入らない)。
QR-near flag := (**0 < κ(x) < ε_Q**)。Q_C の適用域は κ > 0 に限られ、床の式
max|𝒥_n|/κ ≥ c_{Q,C} は常に well-defined(0/0 は生じない — κ → 0 での商の挙動は
A.2c の transversality 義務)。
ε_Q は (N-5) の宣言定数列の最小元。**structural chart 上で κ ≥ ε_Q は selector の
routing 規則による定義的事実**(κ < ε_Q の配置は優先順位 (3) で Q_C へ送られ、
structural chart には入らない)— 下限の「証明」は不要で、κ の計算可能性
((6b) の到達 min)だけが必要。

**(6e) chart-local κ_C は恒等**: **κ_C := κ ∘ param_C**(chart parametrization との
合成 — 親 κ と同一関数の座標表示)。overlap 上で κ_C = κ_{C′}(同一 configuration の
同一関数値)は**定義から恒等**。旧 R_C tuple(支配側係数・moment・零点間隔等)は
**diagnostic generators に降格**し、床契約には使わない(床は κ のみ参照)。
κ_C = 0 ⟺ v ≡ 0 は (6c) を各 chart の class 構造で読むだけで全 8 家族に成立。

**(N-6′) λ の統一と overlap 移送([GC4A2BR4-03] — 損失を 1 に潰す)**:
**λ_C := λ(global、(N-0))を全 chart で共通とする** — D/Z の zoom 座標(ζ 等)は
chart 内部座標であり、**jet の正規化は常に global λ で行う**(chart 別スケールを
導入しない)。**normalized jet の定義は一本化([GC4A2BR5-B04])**:
  **𝒥_n := v⁽ⁿ⁾(t₀)/λⁿ**(raw — κ を含めない。κ-正規化は床の式の側に置く:
  structural 床は max|𝒥_n| ≥ c_C·κ、Q_C 床は両辺を κ で割った表示
  max|𝒥_n|/κ ≥ c_{Q,C} — 同一量の同値表示)。
λ・v とも chart 非依存なので 𝒥_n は **chart 非依存の内在量**。一般遷移式
  𝒥_{C′,n} = 𝒥_{C,n}·(λ_C/λ_{C′})ⁿ、床の移送損失 ≤ K_λ⁹·K_κ = K^{10}
(n ≤ 9 — 床の式が κ を 1 回含むため)は保持するが、統一により
**K_λ = K_κ = 1、global K = 1**(移送は無損失)。overlap_certificates の実値表
(**対象は structural chart 対のみ — r ≤ 1 exit は jet・overlap 契約対象外**
([GC4A2BR5-B05]: λ は r ≥ 2 でのみ定義。exit の床は W_c(1) 以下の直接評価)):

| 隣接対(優先段) | K_λ | K_κ | 根拠 |
|---|---|---|---|
| (Q_C, Z/G), (Z/G, C), (C, S), (S, D), (D, R), (M_r(r≥2), 近接 chart) 全対 | 1 | 1 | λ 統一((N-6′))・κ 統一((6e) 恒等) |

A.2c の床合成は c_J = min_C c_C / K^{10} = min_C c_C(K = 1)。

**(N-7) normalized jet map**: 各 chart で 𝒥_{C,n} := v⁽ⁿ⁾(t₀)/λⁿ(λ は global —
(N-6′))の **exact 式**:
- **M_r chart([GC4A2BR4-05] — 供給)**: (EX-5) 再帰そのもの(b₀ = B_i(t₀))。
  M_r の閉箱上では selector により |B_i(t₀)| ≥ ε_Z(これ未満は Z chart へ)なので
  分母は ε_Z で下に有界 — jet map は閉箱上連続。
- R/D/S chart: (EX-5) の log-微分再帰(b₀ = B_i(t₀) ≠ 0 の通常 Taylor chart —
  下限 ε_Z は M_r と同じ selector 規則)。
- **Z/G chart([GC4A2BR2-04] — 供給)**: t₀ 自身は零点でない(zf invariant (i):
  reduced 零点は t 座標で S から ≥ ρ/13 — 有限 m で C_i(t₀) ≠ 0 exact)ので、
  divisor 除去後の C_i に (EX-5) 再帰を適用(b₀ = C_i(t₀) ≠ 0)。有理 log 部は
  exact 公式 dⁿ/dyⁿ log(y − ζ_j) = −(n−1)!/(ζ_j − y)ⁿ で principal part を分離した
  合成式(u = Σ_j ±log(y − ζ_j) + 単位 log + 二次、jets は各項の和)。gcd 遷移では
  D の再取得後に C_i を読み直す(divisor_record の gcd_transition_ref)。
- C_i/C_12: divided-difference 座標での jets(多項式 × 指数の Leibniz 展開 — exact)。
- Q_C: jet map は raw 𝒥_n をそのまま使う(**再定義しない** — [GC4A2BR6-04])。κ での
  除算は床の式 max|𝒥_n|/κ ≥ c_{Q,C} の側にのみ現れる(κ → 0 での商の挙動は A.2c の
  transversality 義務として宣言のみ)。
([GC4A2B-06] 解消 — 「EX-5 のみ参照」を撤回し chart ごとに供給。)

**(N-8) confluent prefactor 次数 gate v2([GC4A2BR2-05] — deg ≤ 1 主張を撤回し
二分岐に弱める)**: pair i の t₀ 中心展開で affine 係数 β_i := ΔB_i + ΔA_i t₀、
二次係数 ΔA_i/2。**rate flag `affine-dominant` vs `quadratic-degenerate`** を
|β_i| と |ΔA_i|·(窓幅) の比で定義(band 定数 ε_C、半開規約)。
- **affine-dominant**: 正規化極限方向 h_i は affine(二次項は weighted witness
  |ΔA_i| ≤ s_i² と δ_i = s_i/λ から O(δ_i) で消える — v2 でもこの計算は有効)。
  prefactor deg ≤ 1。
- **quadratic-degenerate**(luna の反例 β_i ≈ 0 — 例: ΔB_i = −ΔA_i t₀): 正規化
  極限方向は y² 成分が支配し得る — **prefactor deg ≤ 2 を上限として認める**。
  この corner は rate flag で C_i^{(2)}/C_12^{(2)} sub-chart に route する。
**W_CONFL(2,2) の statement v2(A.2c で証明)**: q₁ − q₂ 非定数二次、**deg P_i ≤ 2**、
F = P₁e^{q₁} + P₂e^{q₂} ≢ 0 ⇒ ord_{t₀}F ≤ **B_CONFL**。数値診断(scratchpad、
Newton 探索): **deg ≤ 2 で genuine ord は 6 で頭打ち**(ord 6 = 200/200、≥ 7 解なし)
— sharp 目標 B_CONFL = 6。deg ≤ 1 部分形は sharp 4(consult #10 の消去骨格)。
**警告(A.2c の難度上方修正)**: deg ≤ 2 では crude Wronskian 勘定(6 関数系)の
上界は 9 を超えるため不十分 — **消去法による sharp 型証明が A.2c の必須義務**
(fallback なし。失敗すれば go/no-go の no-go 信号)。予算整合: B_CONFL = 6 ≤ 9 で
橋(ord Φ_p ≥ 10)と矛盾可能 ✓。

**scope(非主張)**: 床(c_J・c_{Q,C} — A.2c)、W_CONFL(2,2) の証明(A.2c)、
QR5 明示計算の移植(A.2c)、10 階上界(A.3b)。人間による査読は未実施。

### 8.7 GC-4A.2c CONFL22(chart 床の証明 — **A.2c-core: R-GC4A2CCORE R4 ACCEPTED、fixed SHA `c0c9e05`**。A.2c-Z: §8.8 受理済み `5ea87ec`。**トップレベル A.2c は両 component 受理により確定**)

**設計記録(Sol consult #12、2026-08-18 — Z/G 床の裁定)**: R11–R14 の 4 round で
Z/G 零点近接の incremental 設計(band 分割→3 分割→cluster 評価→摂動補題)が
連続差し戻しとなったため Sol に裁定を求めた。裁定:
(i) **正規形路線は条件付き採用** — ただし逐次摂動除去でなく「small-root の
**同時最大 matching** → exact 因子除去 / **projectivized defect** → 正規形」+
EX-4 零集合一致 + defect strata 横断性。
(ii) 技術骨格: **§8.8 (NF-1)〜(NF-7) を参照**(唯一の authoring location —
[GC4A2CZR2-m2] で純 pointer 化)。
(iii) **component 分割**: A.2c-core(W_CONFL・mixed 消去・regular/C collapse・
Z/G 以外の strata — 本節の現内容から Z/G 固有部を除いたもの)と A.2c-Z
(§8.8: ZG-NF 補題・Z/G frontier 横断性・全 box 最終合成)に分け、component
acceptance とする。「Z/G 条件付きで A.2c 受理」とは記録しない。
(iv) no-go 評価: **amber 維持(中低 → 中)** — 1/4 反例・κ 乗法式誤り・
first-match 干渉は設計欠陥であり定理の反例ではない。実質的未解決義務は
δ/ζ^{n+1} 型摂動と 2 対同時 defect kernel。kernel に非 QR 方向が見つかれば red。
(v) 見積り: きれいに書き直して 3–4 round。
**本節(A.2c-core)の scope から Z/G strata の床・Z/G frontier・最終合成
最終合成(現 (NF-7))は除外され A.2c-Z へ移管** — (v-d′) の Z/G 分岐・(FL-4) の Z/G 帰着の
Z 固有部・[R12][R13] 系の零点近接ブロックは A.2c-Z の起草時に ZG-NF 形式で
全面書き直しとなる(現テキストは設計履歴として残置、効力は A.2c-Z に従う)。

**目的(core — [GC4A2CCORE-R2-02] で縮小)**: **非 Z/G の各 proof box** で
相対床 φ ≥ c·κ を証明し、per-box 床定数を供給する(global 合成 c_J は
§8.8 (NF-7) の義務)。**A.2c(core + Z)が GC-4A 系の go/no-go の本丸**である。

**設計記録(Sol consult #11、2026-08-18 — confluent-QR 角の裁定)**:
R2 併行で自己検出した 2 つのギャップ(FL-2 の床変換は「係数全零」でなく
「非零 QR 対象 ⇒ κ = 0」しか出ない/QR stratum の線形化で prefactor deg が
4 に上がる)に対し Sol 裁定:
(i) **一般の deg ≤ 4 二指数族に次数低下はない**(Π₂ + PΠ₂ = Π₄ — 多項式除法。
数値の sharp 10 は正しい)— 大域消去路線 (a) は不採用。
(ii) **exact QR 上では QR 恒等式(補題 EL ⇒ 指数差定数・prefactor 比例)が
二指数を一指数へ collapse させ、線形化は δΦ = e^qR、R ∈ Π₂ + PΠ₂ ⊆ Π₄ ⇒
ord δΦ ≤ 4(sharp)**。予算衝突は QR 横断線形化には現れない。
(iii) 採用路線 = **(b) proof atlas の selector からの分離 + stratified
transversality**。rescaling は T Z_QR に**含まれる**(⊕ は二重計上)。微分は
‖c‖₂ slice 上で行い、有限次元 norm 同値(‖c‖₂/‖c‖_∞ ∈ [1,2])で sup 正規化へ
戻す。(iv) no-go 評価 = **amber・中低**。真の no-go 信号は「refined stratum 上で
T Z_QR でない核方向」か「singular frontier(gcd-jump/degree-drop/Q-band 境界)
への列で φ/κ → 0 が再分類不能」の 2 つのみ。child-QR の pipeline 排除 (c) は
根拠なし、jet 拡張 (d) は不要、K_c 回帰 (e) は no-go test 失敗時のみ。

**(FL-0) proof cover と床の統一形式(consult #11 (iii) の採用 —
[GC4A2CR2-01] の Q_C 混在問題を根本解消)**:
**proof atlas は selector から分離する**。A.2b の selector・chart(受理済み —
不変)は record 簿記に使い、床の証明は **proof box の有限 cover** 上で行う:
各 structural chart の閉箱 K_C を **d₀ 分枝**で有限細分した閉集合族
  **K_{C,k} := closure{x ∈ K_C : d₀(x) = k}(k ∈ {0, 1, 2})**
(d₀(x) := ord_{t₀} gcd(P₁, P₂) は x の関数 — 上半連続なので各分枝の閉包は閉。
record chart の追加ではなく A.2c 内部の証明用 cover)。QR pairing 型 σ は
**box の添字ではなく**、box 内部の Z_QR の stratification((6-ii))の label で
ある([GC4A2CR4-03] — box 所属を σ で決める必要はない)。
**Q_C は record/帯域簿記専用に降格し、proof cover は structural chart のみ**。
**被覆補題([GC4A2CR4-03] — 写像でなく被覆で十分)**: 任意の admissible 配置
x は、selector の段 (3) を飛ばした first-match(段 (4)–(8) の述語は全域 —
段 (8) は補集合)で定まる structural chart C(x) の閉箱に属し、さらに自分の
d₀(x) 分枝 K_{C(x),d₀(x)} に属す。よって有限閉被覆 {K_{C,k}} は admissible
配置全体を覆う。**床は各 box 上の主張**なので、合成(§8.8 (NF-7))は
「x を含むいずれかの box の床」を適用すればよく、box への一意割当は不要。∎
高 d₀ 点が低 d₀ 分枝の閉包に入る場合の jet range は (N-4) の埋め込みが処理。
各 proof box 上で
  床関数 φ(x) := max_{3 ≤ n ≤ 9 − d₀} |𝒥_n(x)|(𝒥_n = v⁽ⁿ⁾(t₀)/λⁿ、
  添字範囲は box ごとに固定 ⇒ φ 連続)
に対し **∃c > 0: φ(x) ≥ c·κ(x)(∀x ∈ box)** を主張する。証明の共通骨格:
  (i) φ と κ の連続性(§8.6 (N-7) exact jet map と (6b))、
  (ii) **零集合一致**: 各 box で φ = 0 ⟹(EX-3 橋 + box の ord 上界補題
    W_c / W_CONFL / 混合消去)⟹ Φ_p ≡ 0 ⟹ κ = 0(§8.6 (6c))。
    逆向きは自明(κ = 0 ⇒ v ≡ 0 ⇒ φ = 0)— **{φ = 0} = {κ = 0} = Z_QR ∩ box**。
  (iii) **QR 近傍の相対床**: (FL-6) の stratified transversality が
    φ ≥ a·dist(x, Z_QR) と κ ≤ b·dist(x, Z_QR) から φ/κ ≥ a/b を与える。
  (iv) **QR から離れた閉領域**: {dist ≥ h₀} ∩ box は compact で φ > 0
    (零集合一致)⇒ inf φ =: c′ > 0、κ ≤ C_box ⇒ φ/κ ≥ c′/C_box。
frontier(gcd-jump・degree-drop・低 rank 面)は rank/次数の低い box から
**帰納的に処理**する((N-5) の rank 降下 — 有限鎖)。有限 cover 上の global min の
合成は §8.8 (NF-7) が行う。

**(FL-1) genuine 配置 chart(R、M_r(r ∈ {2,3,4})、S の非退化部)**:
φ_C(x) = 0 とは jets 3..9−d₀ の全消滅。x は admissible な有限 r-class 配置なので、
A.2a (EX-3) の橋 ord_{t₀}Φ_p ≥ d₀ + N + 1(N = 9 − d₀)により ord ≥ 10 の
deep vanishing が起こるが、(EX-4) の場合分け(r = 4)または同型の W_c(r) 勘定
(r ∈ {2,3}: Φ_p は r-class 指数結合、GC-1 補題 W_c より ord ≤ D_W(r) ≤ 5 < 10)
により Φ_p ≢ 0 では不可能。Φ_p ≡ 0 ⟺ v ≡ 0 ⟺ κ = 0(§8.6 (6c))は
κ > 0 と矛盾。∎(新しい解析は不要 — 受理済み A.2a/GC-1/A.2b の合成。)

**(FL-2) 補題 W_CONFL(2,2) v2 の証明(両側 confluent — C_12/C_12^{(2)})**:
*主張*: F = P₁e^{q₁} + P₂e^{q₂}、deg P_i ≤ 2、r := q₂ − q₁ 非定数(deg ≤ 2)、
F ≢ 0 ⇒ ord_{t₀} F ≤ 6。deg P_i ≤ 1 部分形では ord ≤ 4。
*証明*(消去法 — e^{q₁} で割り q₁ = 0、t₀ = 0 に正規化し、ord₀F ≥ 7 と仮定):
**Step 1(e^r の消去)**: P₂e^r = F − P₁ を微分して (P₂′ + P₂r′)e^r = F′ − P₁′。
2 式から e^r を交差消去:
  (P₂′ + P₂r′)·F − P₂·F′ = (P₂′ + P₂r′)·P₁ − P₂·P₁′  … (★)
**Step 2(次数勘定)**: (★) 右辺は多項式で deg ≤ max(3 + 2, 2 + 1) = 5
(deg(P₂′ + P₂r′) ≤ max(1, 2+1) = 3)。左辺の ord₀ ≥ min(ord F, ord F′) ≥ 6。
非零多項式 deg ≤ 5 の零位数は ≤ 5 なので **右辺 ≡ 0**:
  r′P₁P₂ = P₁′P₂ − P₁P₂′  … (†)
**Step 3(両者非零の排除)**: P₁, P₂ ≢ 0 とする。h := (P₂/P₁)e^r は {P₁ ≠ 0} 上で
h′ = e^r·[P₂′P₁ − P₂P₁′ + r′P₁P₂]/P₁² = 0((†))。よって接続成分ごとに定数、
P₂e^r − C·P₁ は整関数で開集合上 0 なので一致定理より **P₂e^r = C·P₁(全域)**。
C = 0 なら P₂ ≡ 0 で矛盾。C ≠ 0 なら e^r = C·P₁/P₂ は有理式 — **補題 EL**
(§8.6 (6c)。r 非定数多項式なら e^r は有理式でない)に矛盾。
**Step 4(片側零)**: P₂ ≡ 0 ⇒ F = P₁、deg ≤ 2 < 7 ⇒ F ≡ 0(仮定に矛盾)。
P₁ ≡ 0 ⇒ ord F = ord P₂ ≤ 2 < 7 で矛盾。∎
deg ≤ 1 部分形: (★) 右辺 deg ≤ max(2+1, 1+0) = 3、ord F ≥ 5 で同勘定 ⇒ ord ≤ 4。∎
*数値整合*: §9 JF-NONCOMPACT fixture ⑥(deg≤1: 150/150 が ord 4・≥5 なし、
deg≤2: 200/200 が ord 6・≥7 なし)と bound が一致(sharp)。
*床への変換*: C_12 系 chart の limit object は係数球面 ‖·‖_∞ = 1 上(§8.6 (N-2))。
まず **d₀ ≤ 2 は構造的上界([GC4A2CR1-03] で記号を A.1 に整合)**:
A.1 divisor_record の定義どおり **D = gcd(P₁, P₂)**(P_i は生の prefactor、
deg P_i ≤ 2)、reduced prefactor **P̃_i := P_i/D は互いに素**。
deg D ≤ 2 ⇒ d₀ = ord_{t₀}D ≤ deg D ≤ 2、かつ **deg P̃_i ≤ 2 − deg D ≤ 2 − d₀**。
C chart では prefactor は divided-difference 極限として現れるが、divisor データは
divisor_record の gcd_transition_ref で遷移する(§8.6 (N-4))— 以下の場合分けは
この reduced 次数 2 − d₀ を使う。
φ = 0 ⇒(EX-3 の橋)reduced part の ord ≥ 10 − d₀。**d₀ 場合分け**(gcd を
除くと reduced prefactor の次数が d₀ だけ下がることを使う — D の因子は両
prefactor から exact に割れる):
  - d₀ = 0: deg P̃ ≤ 2、W_CONFL bound 6 < 10 ✓
  - d₀ = 1: deg P̃ ≤ 1、W_CONFL(deg ≤ 1)bound 4 < 9 ✓
  - d₀ = 2: deg P̃ = 0(定数)⇒ 2-class 指数結合、W_c(2) = 2 < 8 ✓
いずれの d₀ でも reduced ord ≥ 10 − d₀ は該当 bound を超えるため
**Φ_p ≡ 0 が強制される** ⟹ v ≡ 0 ⟹ **κ = 0**(零集合一致 — (FL-0)(ii))。
(R1 版の「係数全零 ⇒ 球面と矛盾」は誤り(consult #11 で確認): 球面上の
**非零 QR 対象**(P̃₁ ∝ P̃₂ ∧ 位相差 = 二次 + 定数)は φ = 0 を実現するが、
それは κ = 0 の点であり相対床 φ ≥ c·κ と整合する。W_CONFL の役割は零集合の
**分類**(nonlinear zero set = QR 対象のみ)であって係数排除ではない。)∎

**(FL-2b) 片側 confluent の混合系(C_i/C_i^{(2)})**:
*主張*: F = P e^{q₀} + c₃e^{q₃} + c₄e^{q₄}(deg P ≤ 2、q₀/q₃/q₄ の差は
pairwise 非定数、c₃c₄ ≠ 0 または片方零)⇒ F ≢ 0 なら ord_{t₀}F ≤ 8。
*証明*(逐次消去): D := d/dy とする。
(a) F₁ := (D − q₃′)F は c₃e^{q₃} を exact に消し、
  F₁ = (P′ + PΔ₀₃′)e^{q₀} + c₄Δ₄₃′e^{q₄}、ord F₁ ≥ ord F − 1。
  ここで Δ_{ab}′ := q_a′ − q_b′(affine、非零 — 位相差非定数)。prefactor deg:
  side-0 は ≤ 3、side-4 は ≤ 1。
(b) F₂ := (D − q₄′)²F₁ は (affine)e^{q₄} を exact に消し(各 (D − q₄′) が
  prefactor 次数を 1 ずつ下げる)、F₂ = R e^{q₀}、deg R ≤ 3 + 2 = 5、
  ord F₂ ≥ ord F − 3。
(c) R ≢ 0 なら ord F₂ = ord R ≤ 5 ⇒ ord F ≤ 8。
(d) R ≡ 0 の場合: (D − q₄′)² の e^{q₀} 成分への作用は多項式写像
  T: G ↦ G″ + 2G′Δ₀₄′ + G(Δ₀₄′² + Δ₀₄″)。Δ₀₄′ = ay + b(a = A₀ − A₄、
  b = B₀ − B₄)とすると([GC4A2CR1-06] で場合分けを補完):
  a ≠ 0 なら T は deg d ↦ deg d + 2、leading 係数 ×a² ≠ 0 で単射。
  a = 0 なら b ≠ 0(位相差非定数)で T = G″ + 2bG′ + b²G は deg d ↦ deg d、
  leading 係数 ×b² ≠ 0 で単射。いずれも **T 単射**。
  よって R ≡ 0 ⇒ side-0 prefactor (P′ + PΔ₀₃′) ≡ 0 ⇒(同じ leading 勘定で)
  P ≡ 0 ⇒ F₁ = c₄Δ₄₃′e^{q₄} ⇒ ord F₁ ≤ 1 ⇒ ord F ≤ 2。いずれでも ord F ≤ 8。∎
(c₄ = 0 かつ R ≡ 0 の枝では P ≡ 0 から F = c₃e^{q₃}、ord F = 0 ≤ 8 —
[GC4A2CR1-06] の訂正: F ≡ 0 ではない。)予算整合: 8 ≤ 9 ✓。
*床への変換*: (FL-2) と同じ compactness + 球面正規化 + d₀ 場合分け(d₀ ≤ 2 は
(FL-2) と同じ構造的上界):
  - d₀ = 0: 本 bound 8 < 10 ✓
  - d₀ = 1: reduced prefactor deg ≤ 1 — 消去勘定を再実行すると (a) の side-0
    deg ≤ max(0, 1+1) = 2、(b) の R deg ≤ 2 + 2 = 4 ⇒ bound ≤ 3 + 4 = 7 < 9 ✓
  - d₀ = 2: reduced prefactor 定数 ⇒ 3-class 指数結合、W_c(3) = 5 < 8 ✓
いずれの d₀ でも bound 超過により Φ_p ≡ 0 ⟹ κ = 0(零集合一致 —
(FL-2) と同じ訂正が適用される)。∎

**(FL-3) M_r(r ∈ {2,3})の limit-object 床**: 極限対象は r-class 指数結合
(prefactor なし)。GC-1 W_c(r): ord ≤ D_W(r) = r(r+1)/2 − 1 ≤ 5 < 7。
(FL-2) と同じ変換で床が出る。∎(r = 4 内部点は (FL-1) が処理。)

**(FL-4) Z/G chart【[GC4A2CCORE-R2-03]: 本 block の Z/G 固有主張は
non-operative(正本 = §8.8 ZG-NF)— 以下は「Z/G 内点 = genuine 配置」の
観察のみ core の active claim として残る】**:
*鍵となる観察*: Z/G chart の domain 内点は **genuine な有限 2|2 配置の
座標表示に過ぎない**(零点座標 ζ_j + unit データは §8.6 (N-7) の
再パラメタ化であり、対象クラスは変わらない)。よって零点排除 (iii) は
**(FL-1) がそのまま適用される**(EX-3 橋 + EX-4 二分法は B_i(t₀) の大小や
零点の位置に依存しない有限配置の定理)。Z/G 固有の「新しい極限対象クラス」は
存在しない: 閉箱の境界面(ζ 衝突 = G/D、ζ → ∞ = ζ⁻¹ chart、係数消滅・
confluence 等)はすべて boundary_routes((N-5))で他 chart に送られ、鎖の
終端対象は genuine 配置((FL-1))か confluent prefactor 対象((FL-2)/(FL-2b))の
いずれかに分類される。∎
**d₀ ≥ 3 の record は生成禁止(fail-closed — (FL-2) の構造的上界 d₀ ≤ 2 により
空虚に真)**。

**(FL-5) D/S chart([GC4A2CR1-04] — exact 極限写像を供給)**:
- **D_{i,0}/D_{i,∞}**: domain 内点(E_i band 内)は genuine 配置 ⇒ (FL-1)。
  **E_i の型付き定義([GC4A2CR2-02] — §8.3 には無いためここで定義し、§8.6 (N-2) の
  「D3: 閉単位円板」と整合させる)**: pair i の 2 原子を係数絶対値の pivot 順
  (|c_{ia}| ≥ |c_{ib}|、等号は ≺ で tie-break)に取り、
    **E_i := c_{ib}/c_{ia} ∈ 閉単位円板**。
  **exact 極限写像**: この pivot 表示で pair i の side 関数は
    B_i = c_{ia}(e^{q_{ia}} + E_i·e^{q_{ib}})。
  E_i → 0 で **B_i → c_i e^{q_{ia}}·(unit) を係数ごと exact に収束**(E_i は
  線形パラメタ — 差は |E_i|·sup|e^{q_{ib}}·unit| で閉箱上一様)。極限対象 =
  3-class genuine 配置 ⇒ (FL-1) の W_c(3) 勘定(D_W(3) = 5 < 10 − d₀ ∀d₀ ≤ 2)。
  E_i → ∞ は ζ⁻¹ 側で同型(役割交換)。∎
- **S_{1≺2}/S_{2≺1}**: domain 内点は genuine 配置 ⇒ (FL-1)。**τ = 0 面の exact
  極限写像(moment 座標の型付き定義 — [GC4A2CR2-02])**: 劣位 pair(scale
  λ_sub := min(λ₁, λ₂))の side 関数を pair 平均位相 q̄ := (q_a + q_b)/2 と
  半差 Δ := (q_a − q_b)/2 で書くと恒等式
    c_ae^{q_a} + c_be^{q_b} = e^{q̄}[(c_a + c_b)cosh Δ + (c_a − c_b)sinh Δ]。
  Δ = (ΔB·y + ΔA·y²/2)/2 は τ → 0 で weighted witness(|ΔB| ≤ λ_sub、
  |ΔA| ≤ λ_sub²)により閉箱上一様に 0 へ(cosh/sinh の Taylor 剰余は
  |Δ| ≤ 1 で絶対収束級数の尾 — 一様)。**moment 座標**: Δ̂ := Δ/λ_sub
  (正規化方向 — 閉箱値)、劣位 side の λ_sub-展開係数
    m₀ := c_a + c_b、m₁ := (c_a − c_b)、m₂ := (c_a + c_b)/2
  を用いた exact 展開 e^{q̄}[m₀ + m₁·(Δ̂λ_sub) + m₂·(Δ̂λ_sub)² + O(λ_sub³)]
  の λ_sub-次数ごとの主要項を projective 正規化(‖(m₀, m₁λ_sub, m₂λ_sub²)‖∞
  で割る — S chart の閉箱座標)したもの。正規化極限は
  **deg ≤ 2 prefactor 対象** — (FL-2b) の混合系 F = P e^{q̄} +
  (支配 pair の 2 class)そのもの(N-8 の affine/quadratic 二分岐とも整合)。
  床は (FL-2b) の bound 8 と d₀ 場合分けで閉じる。moment 全退化
  (m₀ = m₁ = m₂ = 0 方向)は係数消滅面 = boundary_routes の c_a = 0 行で
  M 系へ(rank 降下)。∎
  (QR5 P2 の kernel 指数計算は本 packet では消費しない — ord 上界はすべて
  W_c(r)/W_CONFL/混合消去で自給。[GC4A2CR1-04] の「外部参照」問題は解消。)

**(FL-6) stratified transversality(consult #11 の骨格 — **scope 限定
([GC4A2CCORE-R1-02]): 本節の主張は非 Z/G strata に対する generic collapse/
tube 補題であり、Z/G strata(零点近接・Taylor/pole 分割)への適用は §8.8
ZG-NF が本補題を消費する形で行う(依存方向: core → ZG-NF、循環なし)**)**:
*主張*: 各 proof box で φ(x) ≥ a·dist(x, Z_QR ∩ box)(a > 0 は box 定数)。
*証明*(6 段):
**(6-i) QR incidence の定義と接空間(consult #11 Q3、[GC4A2CR3-03] で適用域を
限定)**:
  Z̃ := {(x, Q) : Φ_Q(x) ≡ 0}、Z_QR := x-射影。**各 smooth stratum の内部
(Q-band 内部・射影が非特異な branch 上)** で接空間は
  **T_x Z_QR = {ξ : ∃Q̇ ∈ Π₂, δ_ξB₁ + e^Q(δ_ξB₂ + Q̇B₂) = 0}**。
Q-band 境界では Q̇ は tangent cone に制限され、射影特異点では branch union と
なるが、**そうした点はすべて (6-ii) の frontier stratum に分類され、(6-v) の
法束論法はそこでは使わない**((6-vi) の tube 帰納が処理)。
  side rescaling (δB₁, δB₂) = (aB₁, bB₂) は QR 点で Q̇ = a − b を選べば
  この式を満たすので **rescaling は T Z_QR に含まれる**(R1–R2 版の
  「⊕ rescaling」は二重計上 — 撤回)。
**(6-ii) stratum 分類(proof box ごと)**:
  - **regular stratum**(4 class 分離 band 内): W_c(4) 独立性により QR は
    位相の完全対形成 {q₁a, q₁b} = {Q + q₂a, Q + q₂b} + 係数対条件。明示
    パラメタ化(side-2 データ, Q, 定数差対)で smooth。
  - **C stratum**(confluent box): 補題 EL により P₁ ∝ P₂ ∧ fitted Q 後の
    指数差 = 定数。パラメタ化(片側 prefactor, 共通位相データ)で smooth。
  - **mixed / gcd-jump / degree-drop / Q-band 境界**: 別 stratum とし、
    QR 恒等式の成立が追加の confluence/係数消滅を強制する場合は frontier
    stratum(より低い rank/次数の box)へ送る — (FL-0) の帰納処理。
  これで「Z_QR 全体を単一 manifold と扱う」誤りを避ける。
**(6-iii) 核の特徴づけ = T Z_QR(collapse 論法 — [GC4A2CR3-01] で stratum
別に修正)**: QR 点 x* で δ𝒥(ξ) = 0 とすると δv の jets 3..(9−d₀) が全零。
橋の微分は v = 0 上で
  **δΦ_p = −De^pC₂·δv** ⇒ ord δΦ_p ≥ 10。
一方 QR 点では fitted Q による **pair ごとの collapse** が働く:
- **regular stratum**(2|2 対形成 {q₁a, q₁b} = {Q+q₂a, Q+q₂b}): 各対が
  1 指数に collapse し、線形化は **2 指数系**
    δΦ_p = e^{q₁a}R_a + e^{q₁b}R_b、R_a, R_b ∈ Π₂
  (係数摂動 deg 0 + 位相・gauge 摂動 deg ≤ 2 — prefactor は定数なので
  P·δq 型の次数上昇はない)。q₁a − q₁b 非定数なので **W_CONFL v2 の bound 6**
  が適用され、ord ≥ 10 > 6 ⇒ δΦ_p ≡ 0。
- **C stratum**(confluent — P₁ ∝ P₂ ∧ fitted 指数差定数): 全体が 1 指数に
  collapse し δΦ_p = e^q·R、R ∈ Π₂ + PΠ₂ ⊆ Π₄ ⇒ ord ≤ 4(sharp 4 —
  consult #11 Q1)。10 > 4 ⇒ δΦ_p ≡ 0。
いずれの stratum でも δΦ_p ≡ 0、すなわち ξ は (6-i) の incidence 式を満たし
**ker δ𝒥 = T Z_QR**。一般の deg ≤ 4 二指数族(sharp 10 — §9 DEG4-SHARP)は
いずれの stratum の線形化にも現れない(regular では prefactor 定数、C では
一指数)。
**(6-iv) 滑らかな正規化 slice**: ‖c‖_∞ = 1 球面は tie 点で非滑らか。微分は
**‖c‖₂ = 1 slice** 上で行い、norm 同値で sup 正規化へ戻す。
**変換式([GC4A2CR12-05]、[GC4A2CR13-08] で記号を整理)**: slice の取り替えは
全係数の一斉 rescale c ↦ sc(s ∈ [1, s_max])。**φ は不変**(v = log 比の
jets — side scale は T₂ が殺す)、**κ は 1 次同次**(Φ_Q は係数に線形)。
ℓ² slice 上の床を **φ ≥ a·κ|_{ℓ² slice}** と書くと(a は ℓ² 正規化での床
定数 — 線形床)、sup 正規化点 x では ℓ² 正規化点 x_ℓ = s⁻¹x に対し
κ(x) = s·κ(x_ℓ)、φ(x) = φ(x_ℓ) なので
  **φ(x) = φ(x_ℓ) ≥ a·κ(x_ℓ) = (a/s)·κ(x) ≥ (a/s_max)·κ(x)**
— 線形床が線形床に移り、損失は s_max の 1 乗(4 係数: 2、joint: √6)。
旧「(定数)^9」は撤回済み。
**(6-v) 法束の最小特異値と Taylor([GC4A2CR3-02]、[GC4A2CR4-01][02] で
順序と frontier 横断性を精密化)**:
**(v-a) 内在的 witness と Q-band 境界 strata の排除([GC4A2CR7-B1] で定義域と
supply を A.2a/GCRouteRecord の実 interface に接続)**:
**主張域の明示([GC4A2CR10-B1] で v3 に統一)**: 本 packet の床は
**A.2a-admissible 窓上の非終端配置**(u = Log(−H) が A.2a の branch 決定
(§8.4 — 窓上の固定 branch)で定義され、**GCRouteRecord-v3**((v-a))の
witness 群が全て verified の record が生成し得る配置)に対する主張である — 床の消費元(JF₉ target)もこの窓上でのみ κ-正規化 jet を
要求するため、これは制限ではなく contract の一致。**u の branch は A.2a の
決定で固定**されるので p(x) := T₂u(x) は一価・滑らか(円筒 quotient は不要 —
R6 版の ℂ/2πiℤ 記述は撤回し、𝒬_band は §8.6 の ℂ³ polydisc のまま)。
  **Z_QR := {x ∈ 主張域 : Φ_{p(x)}(x) ≡ 0}**(witness は p(x) 一意 —
  min 選択・canonical strip とも不要)。
κ = 0 ⟺ x ∈ Z_QR は q_band_witness(p(x) ∈ 𝒬_band — typed fail-closed)の
下で (6c) と同値。
**band 所属は定義的([GC4A2CR8-B1] — 解析的 supply 主張を撤回)**:
p(x) ∈ 𝒬_band は **q_band_witness(fail-closed)の verified flag そのもの**
であり、主張域(witness 全 verified の record が生成し得る配置)では
**定義により成立**する — record ごとの log-jet 上界を global 定数に集約する
解析的評価は床の証明には**不要**(R7 版の C_p supply chain 主張は撤回)。
witness の**充足可能性**(実際の PBK-22 route record が flag を満たすこと)は
record 生成側の義務であり、**GC-5/GC-6 への明示的送り**とする(scope 参照)。
**境界 stratum の排除 — GCRouteRecord-v3 の正式宣言([GC4A2CR9-B1])**:
  `GCRouteRecord-v3 := GCRouteRecord-v2(§8.6 (N-1) — 不変) +
   q_band_witness-v3`、
  `q_band_witness-v3 := (α₀, α₁, α₂ の実値 — **α_k := p_k/λᵏ**(p(x) = T₂u の
   t₀ 中心係数 p_k、k = 0,1,2), verified flags **|α_k| ≤ R_Q/2**)`。
v2 の q_band_witness(|α_k| ≤ R_Q)は不変のまま、v3 は flag を強める方向の
versioned 拡張。**型不変条件([GC4A2CR10-B1])**: v3 の α field は v2 の
α field と**同一値**でなければならない(α_k = p_k/λᵏ、p = T₂u、λ = §8.6 (N-0)
の global λ — 重複 witness が別値を持つ record は生成禁止(fail-closed))。
**A.2c の床は v3 record のみを消費**し、主張域を
  **「GCRouteRecord-v3 が生成し得る(全 flag verified の)配置」**
と厳密に定義する(v2-のみの record は本 packet の主張域外)。この域では p(x) ∈ 𝒬_band 内部(margin 2 倍)が**型的に**
成立 ⇒ **Q-band 境界 stratum は内在的 incidence に対して空(定義的)**。
(FL-0)(ii) の Φ_p ≡ 0 ⇒ κ = 0 は κ ≤ sup|Φ_{p(x)}| = 0 で直ちに閉じる。
**(v-b) stratum poset の順序 = 次元([GC4A2CR4-01]、[GC4A2CR5-B2] で型別
次元表を供給 — §8.6 の rank (r, 9−d₀) とは別の A.2c 内部順序)**: Z_QR の
strata は (6-ii) の明示パラメタ化で各々局所閉・有限個。frontier 型ごとの
追加閉条件とそれが拘束する**自由パラメタ**:

**stratification は raw 係数の固定 ambient で取る([GC4A2CR6-B2]、
[GC4A2CR7-B2] で次元勘定を実体化)**:
**固定 ambient([GC4A2CR8-B2]、[GC4A2CR9-B2] で box 家族別に分離)**:
(0c) gauge 固定後の生データを **box 家族別の compact ambient** に載せる:
  - **plain 家族(M/R/S/D/Z/G — prefactor 座標なし)**:
    X_amb := {(c_j) : ‖c‖₂ = 1} × {anchor 差 ∈ 閉円板 ⊂ ℂ⁶}
    (実次元 7 + 12 = 19)。
  - **C 家族(prefactor 対象 — [GC4A2CR10-B2] で joint 球面に統一)**:
    全 class の scale データを**単一の joint ℓ² 球面**に載せる:
    C_12 型は {(P₁, P₂) ∈ ℂ³×ℂ³ : ‖(P₁,P₂)‖₂ = 1}(実次元 11)、
    C_i 型は {(c₃, c₄, P) ∈ ℂ²×ℂ³ : ‖(c₃,c₄,P)‖₂ = 1}(実次元 9)—
    plain 係数と prefactor 係数を**同じ球面**で正規化するので、
    **P_i = 0 面と c_a = 0 面は同種の「class scale 消滅」face** になり
    ([R10-B2c] の別座標問題を解消)、effective coefficient の別定義は不要。
    X_amb := {joint 球面} × {anchor 差閉円板}(実次元 11+12 = 23 / 9+12 = 21)。
**境界 strata の訂正([R10-B2a])**: 球面に境界面はない — X_amb の境界は
anchor 差閉円板の球面のみ(λ 正規化で max = 1 が常時成立するため、この面は
内部点の再表示)。
**P_i = 0 face の routing([R10-B2b])**: joint 球面上の P_i = 0 は当該
confluent class の消滅 = **support-drop frontier** で、送り先は当該 class を
除いた **plain / 低 support の C 家族 box**(残る class の joint 球面へ再正規化
— 球面上 ‖残り‖₂ = 1 に rescale する連続写像)。jet range は不変(d₀ は残存
class 対の divisor データ — 死んだ class の d₀/deg label は drop)。
各 ambient は compact。帰納は stratum の実次元(家族横断で有限個・上界 23)に
関して行う。
**局所閉有限分割**: 離散 label(support pattern ⊆ {1..4}、d₀ ∈ {0,1,2}、
raw deg 対 ∈ {0,1,2}²、QR pairing 型)の各値組合せに対し、
  stratum := {label の等式条件} ∖ {より深い label の条件}
は「解析的等式系 ∖ 閉集合」= **局所閉**。label 組合せは有限なので分割は有限。
**境界 strata の列挙([GC4A2CR11-B2] — 旧「P 閉箱の面」の列挙を撤回)**:
X_amb 自体の境界は **anchor 差閉円板の球面のみ**(ℓ² 球面と joint 球面に
境界はない)。この面は §8.6 (N-0) の λ 正規化により内部点の再表示(max = 1 は
定義で常時成立)。degree branch の境界 = raw 先頭係数消滅(下表)、d₀ branch
の境界 = 下表の消滅条件、class scale 消滅(P_i = 0 / c_a = 0 — joint 球面上の
同種 face)= support-drop routing(上記 — 残存 class の球面再正規化 +
label drop。**C_i の c_a = 0 面も同じ routing** — joint 球面上で対称)。
**limit object の正規化との同値**: §8.6 (N-2) の C 系 limit object は
‖·‖_∞ = 1 球面で受理済み(不変)。proof cover 側の joint ℓ² 球面とは
(6-iv) の norm 同値(定数 ∈ [1, √6])で相互変換され、床定数の有限損失のみ —
両正規化の併存は矛盾ではなく slice の取り替え。
**frontier の余次元 ≥ 1(型別)**:

| frontier 型 | 追加方程式(X_amb 上の解析関数) | 余次元根拠 |
|---|---|---|
| support 減 | c_a = 0 | c_a は X_amb の自由座標(球面 slice 上で局所自由)— 1 複素条件で実余次元 2 |
| confluence 到達 | (ΔA, ΔB)_pair = (0,0) | 位相差は自由座標 — 実余次元 4 |
| gcd-jump(ord_{t₀}: k → k+1) | **座標消滅条件そのもの([GC4A2CR8-B2] — d₀ は「点 t₀ での ord」なので subresultant は不要)**: t₀ 中心座標で d₀ ≥ 1 ⟺ P₁(t₀) = P₂(t₀) = 0(2 複素条件)、d₀ ≥ 2 ⟺ さらに P₁′(t₀) = P₂′(t₀) = 0(計 4 複素条件) | 各条件は raw 係数の**線形**関数で、stratum {d₀ = k} 内部では次の条件が非零(d₀ = k の定義)⇒ 零集合は proper(線形部分空間との交差)= 実次元 strict 減 |
| degree-drop | raw 先頭係数 = 0 | 先頭係数は自由座標 — 実余次元 2 |

connected 解析的 stratum 上で恒等零でない解析関数の零集合は**実次元を strictly
下げる**(解析集合の次元論)ので、frontier 関係は dim を strictly 下げ、
帰納は **dim に関して** well-founded(strata 有限個・dim ≤ N_amb)。
**(v-c) 全 stratum 型での collapse([GC4A2CR5-B3] — mixed の空性で完備化)**:
(6-iii) の二分法(regular = 2 指数 deg ≤ 2 → W_CONFL 6 / C = 1 指数 Π₄ →
ord ≤ 4)の適用範囲:
- **mixed(C_i 型 — 片側 confluent・片側 2 class)の内部に QR 点は存在しない**:
  QR 恒等式 P₁e^{q₀} + e^Q c₃e^{q₃} + e^Q c₄e^{q₄} ≡ 0 は **3 相異 class の
  指数多項式恒等式**であり、多項式 prefactor 付き独立性((FL-2b)(d) と同じ
  T 単射性の逐次消去、または W_c 系)により全係数零を強制 — stratum 内部
  (class 相異・係数非零)と矛盾。よって mixed box の Z_QR は frontier
  (C_12 型 confluence または support 減)にのみ現れ、**mixed 型の線形化
  collapse は不要**(各 frontier 型が処理)。d₀ = 2 の FL-2b 比較懸念も同時に
  消滅(mixed の QR 線形化そのものが空)。
- gcd-jump: jet range が {3..9−d₀} に縮むが d₀ ≤ 2 で 10 − d₀ ≥ 8 > 6 > 4 は
  保たれ、regular / C の二分法がそのまま成立。
- degree-drop・support-drop: prefactor / 指数が減るだけで同じ二分法のより
  簡単なインスタンス(support が「片側全滅」に達する面は (v-d′) — Z_QR が
  接近しない)。
よって **QR 点を持つ各 stratum で ker δ𝒥 = T S**((6-iii) の論法)。
**(v-d) 帰納法**:
*基底*(dim 最小の strata — frontier なし・閉): 法単位球面束 compact、
σ(x*, ξ) := max_n |δ𝒥(ξ)| は連続・(v-c) より各点正 ⇒ σ₀ > 0。
*帰納段*: dim = D の stratum S_σ の frontier strata S_τ(dim < D)には tube 床
(半径 h_τ の管状近傍 N_τ で φ ≥ a_τ·dist(·, Z_QR))が確立済み。
**S_σ ∖ ∪_τ N_τ は compact**(閉包から frontier の開近傍を除いた閉集合 —
closure(S_σ) ∖ S_σ ⊆ ∪_τ N_τ)。その上の法単位球面束は compact ⇒
σ₀(σ) > 0 ⇒ tube 半径 h_σ := σ₀(σ)/(2C₂)。
**(v-e) 一様 Taylor 定数**: C₂ := sup_box ‖Hess_x (𝒥_n)_n‖(exact jet 式は
閉箱の正規化座標で解析的、compact 上で有限)。tube 内で
φ(x) ≥ σ₀(σ)·h − C₂h² ≥ (σ₀(σ)/2)·h(h := dist ≤ h_σ)。
**(v-d′) 定義域と面延長([GC4A2CR6-B4]、[GC4A2CR7-B4] — 「終端 box」方式を
撤回し、面延長補題で置換)**: 床の主張域は (v-a) の A.2a-admissible 窓上の
**非終端配置(merge 後 r ≥ 2)**。R7-B4 の指摘どおり「終端 box への routing で
退化が解消される」は selector から導出できないため**撤回**し、代わりに:
**面延長補題(box 家族別 — [GC4A2CR8-B4])**: 各 proof box の φ と κ は
**box の閉座標域全体(全ての面を含む)へ連続に延長する**。
*証明*: (a) φ = max_n |𝒥_n|: 𝒥_n は v の jets。side の log の発散し得る成分は
**定数(log スケール — 例: log c₂)と二次以下(位相)のみ**であり、いずれも
T₂ 減算が exact に消すため、v の jets 3..9−d₀ は係数消滅面・side 縮退面まで
含めて box データの連続関数。分母の一様下界は **box 家族別**:
  - M/R/S/D 系 box: b₀ = B_i(t₀)、selector の ε_Z 下限((N-5) 段 (4) —
    これらの box は |B_i(t₀)| ≥ ε_Z の領域)。
  - **Z/G 系 box【[GC4A2CCORE-R3-02]: 本項目は historical / non-operative —
    正本 = §8.8 ZG-NF】**([GC4A2CR9-B4]、[GC4A2CR10-B4] の設計履歴):
    (N-7) の Z/G jet map を **log 微分形** u′ = C₁′/C₁ − C₂′/C₂ +
    (divisor・二次項)で評価する。比 C_i′/C_i は係数 scalar に**不変**
    (scalar の log は定数で T₂ が殺す)。正規化は先頭係数でなく
    **C̃_i := C_i/‖C_i‖₂(係数ベクトルの ℓ² 正規化 — [R10-B4b]:
    degree-drop 面でも定義される。C_i ≡ 0 は class 死 = routed frontier)**
    とし、C̃_i′/C̃_i = C_i′/C_i(scale-free)。
    【以下の零点近接ブロックは **historical / non-operative**
    ([GC4A2CCORE-R2-03] — 正本は §8.8 ZG-NF。設計履歴として残置し、
    active claim surface から除外する】
    **零点近接の分割([GC4A2CR13-01][02][03] — 全面再構成)**:
    **前提となる構造的事実**: (ZF-1) により V-unit の零点は collar に入らない
    ので、**collar 内の零点は P̃_i 由来のみ = 各 side 高々 2 個・計 ≤ 4 個**
    (deg P̃_i ≤ 2)。よって「cluster」は高々 2 元であり、多重スケール階層は
    生じない。
    **first-match 順序([R13-01] — §8.6 (N-5) 段 (4) の内部順序に整合)**:
    (4a) 零点 exact 一致(cross-side)→ D、(4b) same-side 近接 → Z sub-box、
    (4c) cross-side 近接(ε_G 帯)→ G — 同時成立時はこの順の first-match
    (排他性は半開 band + 順序評価)。
    **same-side 2 元 cluster の下界([R13-02] — 「強め合い」三角不等式を撤回し
    連続 2 指数評価に置換)**: same-side 零点は同符号 σ・高々 2 個。
    x := ζ₁/ζ₂(|x| ≤ 1 に取る)に対し、任意の n で
      max(|xⁿ + 1|, |x^{n+1} + 1|) ≥ 1/4
    (両方 < 1/4 なら |xⁿ| ≥ 3/4 かつ x = x^{n+1}/xⁿ は B(−1,1/4) の 2 元の比
    で |x − 1| ≤ 2/3 — すると xⁿ は 1 の近傍冪の回転で偏角が π に届くには
    |x| ≤ 1 との併用で |xⁿ + 1| ≥ 1/4 に矛盾 — 初等算術)。よって
      max_{n, n+1} |σ(ζ₁^{−n} + ζ₂^{−n})| ≥ |ζ₂|^{−n}/4
    が **どの連続 2 指数の組でも**成立し、jets 範囲 {3..9−d₀}(長さ ≥ 5 ≥ 2)
    内で発散が genuine。単独零点(cluster サイズ 1)は自明に |ζ|^{−n}。
    **定量的発散と M の有限性([R13-03])**: 小零点集合
    S_small := {j : |ζ_j| < r_pole} は上記 first-match の後、(i) 空、(ii) 単独、
    (iii) same-side 2 元 cluster、のいずれか(cross-side 小対は (4a)(4c) で
    routed 済み、same-side 3 個以上は零点数上限 ≤ 2/side で不可能)。
    残余 M := sup(S_small 外の零点 principal part + unit log-jet + 二次項)は、
    S_small 外の零点が定義により |ζ| ≥ r_pole、unit log-jets(≤ 9 階のみ必要)
    が (ZF-1) collar 零点自由 + compact 両側有界の Cauchy 評価で有界、なので
    **有限(box 定数)**。**r_pole := min((2·(1+4M))^{−1/3}, ε_G-band/2)**
    (band 上限により S_small の要素は互いに collision 帯内 = (ii)(iii) の形に
    限られることが幾何的に保証される)。(ii)(iii) いずれも上の下界から
    |ζ| < r_pole ⇒ φ ≥ (1/4)|ζ|^{−3} − M ≥ 1。
    **cross-side 近接(G box)と η ≳ κ 帯([R13-05])**: 下の摂動補題は
    η ≤ κ·c_lower/(2(1+c_lower)C_pert) の帯でのみ使い、**η がそれより大きく
    δ < ε_G のままの領域は gcd-jump stratum の tube((v-d) の大域次元帰納 —
    d₀-jump strata は帰納の正式な一員でありその tube 床が近傍を覆う)が
    処理する** — 摂動補題単独での被覆主張は撤回。
    **G-box 摂動補題([GC4A2CR12-03]、[GC4A2CR13-04][06] で定量化と帰納を
    完備化)**: cross-side 近接対 (ζ_a 分子側, ζ_b 分母側)(δ := ζ_b − ζ_a、
    |δ| < ε_G band)。**x∖pair の定義**: 分子から因子 (y − ζ_a)、分母から
    (y − ζ_b) を除いた配置 — P̃ の deg が両側 1 ずつ下がる **同じ Z/G 家族の
    低 deg-branch box** の点(raw ambient では因子除去は係数の多項式写像)。
    u の差は exact に log(1 + w)、w := δ/(y − ζ_b)、collar 上
    |w| ≤ η := |δ|/d_collar(d_collar := collar 距離下限 — box 定数)。
    **jets 摂動**: |dⁿ/dyⁿ log(1+w)|_{y=0}| ≤ n!·η/(d_collar·(1−η))ⁿ(Cauchy —
    log(1+w(y)) は |w| < 1 の帯で解析的)⇒ |φ(x) − φ(x∖pair)| ≤ C_jet·η、
    C_jet := 9!/(d_collar(1−η₀))⁹(η₀ < 1/2 の band 上限)。
    **κ 摂動**: Φ_Q(x) = (y − ζ_a)/(y − ζ_b)·Φ_Q(x∖pair) 型の乗法摂動で、
    collar 上 |(y−ζ_a)/(y−ζ_b) − 1| ≤ η ⇒ sup-norm の差 ≤ η·sup|Φ_Q| ≤
    η·C_box ⇒ |κ(x) − κ(x∖pair)| ≤ C_box·η。**C_pert := max(C_jet, C_box)**
    (明示 — [R13-04])。
    **帰納([R13-06])**: 零点個数 ≤ 4(構造的上限)に関する有限帰納。
    **base case = collar 内零点 0 個**: jet map は解析的で principal part 項
    なし — plain box の compact 勘定((FL-1) 型)が床を与える。帰納段: 上の
    摂動評価で
      φ(x) ≥ c_lower·κ(x) − (1 + c_lower)C_pert·η
    となり、η ≤ κ(x)·c_lower/(2(1+c_lower)C_pert) の帯では床が定数半分で移送。
    それ以外の帯は [R13-05](gcd-jump stratum tube)。exact 一致(δ = 0)は
    D 再取得((N-4))。
    **pole zone / Taylor zone の分離([GC4A2CR12-04]、[GC4A2CR13-07] で
    proof box を正式に再構成)**: Z/G 系の proof box 集合を次で**置き換える**:
      - **Taylor box** := {∀j: |ζ_j| ≥ r_pole} ∩ (元の box 閉域)
        — compact(compact の閉部分集合)。この box 上で jets は解析的、
        **C₂ := sup_{Taylor box} ‖Hess (𝒥_n)‖ < ∞**(compact 上の連続関数)。
        (v-d)(v-e) の tube 帰納・FL-6 の C² 論法は **Taylor box を proof box
        として**走る(有限 cover の再構成 — Z/G 系の cover 要素は Taylor box)。
      - **pole zone** {∃j: |ζ_j| < r_pole} は proof box に**含めない**:
        そこでは上の定量的発散が **直接床 φ ≥ 1 ≥ (1/C_box)·κ** を与える
        (Taylor・tube 論法は不使用 — [R12-04] の衝突は proof box の再定義で
        消滅)。
    C̃_i(t₀) = 0(t₀ 自身が零)の面は divisor/d₀ 簿記の routed 面。
(b) κ = min_Q sup|Φ_Q|: Φ_Q は box データの連続関数族(compact 一様)なので
min-sup も連続 — 全域で定義済み。∎
**帰結(core scope — [GC4A2CCORE-R3-02] で範囲を明示)**: **非 Z/G の**各
box の床 φ ≥ c·κ は**閉座標域全体**で証明される(tube 帰納 + compactness —
(v-d)。Z_QR に属す面点は strata として tube が覆い、属さない面点は零集合一致で
φ > 0 の compact 勘定に入る)。被覆((FL-0))は有限個の compact box の和で、
「終端 box」選択や side 全滅面の κ 下界(R6 撤回済み)は不要。renormalize
座標間の比較不等式も不要 — φ・κ・λ は intrinsic(§8.6 (N-6′))。
**Z/G 系 box の同型の勘定は §8.8 ZG-NF が正本として遂行する。**
*被覆*: Z_QR ∩ (box 閉域) ⊆ ∪_σ N_σ(各点は自分の stratum の tube か、より
低次元 frontier の tube に入る)、tube の外 {dist(·, Z_QR) ≥ min_σ h_σ} ∩
(box 閉域)は compact((v-d′) 面延長補題により φ・κ は閉域全体で連続)で
零集合一致から φ > 0 ⇒ inf =: c′ > 0。床定数は **有限個の (a_σ, h_σ, c′) の
min** — 移送は明示的([GC4A2CR7-B3a]: R6 撤回済みの c_side への依存を除去)。
**(6-vi) 相対床への変換([GC4A2CR7-B3b] で Lipschitz を supply)**:
*κ の Lipschitz 性(各 box 閉域上)*: Φ_Q(x)(y) は box 座標 x と Q の各成分に
ついて多項式 × 指数の有限合成で、compact な (box) × 𝒬_band × {|y| ≤ 1} 上で
一階偏導関数が有界 ⇒ x ↦ sup_{|y|≤1}|Φ_Q(x)| は Q に一様に Lipschitz
(定数 = 導関数上界)。min_Q は Lipschitz を保存(min の 1-Lipschitz 性)。
よって **κ は各 box 閉域上 Lipschitz(定数 C_L は box 定数)**。
κ|_{Z_QR} = 0 と併せ κ(x) ≤ C_L·dist(x, Z_QR)(**下界は不要**)。
よって tube 内で φ/κ ≥ a_σ/C_L、tube 外で φ/κ ≥ c′/C_box。
∎(SING-FRONTIER(§9)はこの帰納の**数値検証(診断)**であり、証明上の
open 義務ではない — [GC4A2CR3-02] の「open のまま床を主張」状態を解消。)
*数値診断*: §9 QC-TRANSV 行を参照(数値結果・件数・統計は §9 のみに記載 —
[GC4A2CR5-m1]。診断であり証明の代替ではない)。

**(FL-7′) core 側の供給([GC4A2CCORE-R1-01] — 全体合成は §8.8 (NF-7) が
唯一の authoring location)**: 本節(core)は **非 Z/G の各 structural proof
box の床定数 c > 0** を供給する(Q_C は簿記専用・r ≤ 1 exit は対象外 —
従前どおり)。**全体の c_J = min の合成は §8.8 (NF-7) に一本化**し、core 側
では主張しない(二重主張の解消)。

**scope(非主張)**: kernel 指数(GC-5)、10 階上界(A.3b)、**dispatch 経路
B(3|1)・C(多分割)の床(= GC-4B/GC-4C 系 packet — §8.7 の「C chart」の床とは
別物。[GC4A2CR1-07] の表記衝突を解消)**、c_J の数値評価(存在のみ主張 —
有効定数は非主張)、**q_band_witness-v3 の充足可能性(実 route record が
margin flag を満たすこと — record 生成側 = GC-5/GC-6 の義務、[GC4A2CR8-B1])**。
**status 注記([GC4A2CR13-minor])**: §8.6 の「B_CONFL = 6 目標」「sharp 目標」は
受理時点(a2302f3)の status 表記であり不変のまま残る — W_CONFL の証明の正本は
本 §8.7 (FL-2) で、その効力は本 packet の受理時に確定する(§4 の state 列が
唯一の status pointer)。人間による査読は未実施。


### 8.8 GC-4A.2c-Z ZG-NF(Z/G 床の正規形還元 — **R-GC4A2CZ R3 ACCEPTED、fixed SHA `5ea87ec`**)

**目的**: Z/G 系 proof box の床 φ ≥ c·κ を、consult #12 の裁定骨格
「同時 matching + projectivized defect の有限層別還元」で証明し、
最終合成 c_J = min c > 0((NF-7))を完成させる。§8.7 の [R12][R13] 系零点近接ブロックは
本節が正本として**置換**する(旧文は設計履歴)。

**(NF-1) 固定閾値(循環の解消、[GC4A2CZR1-B1] で annulus gap を排除)**:
r₀ < min(ε_G/4, 1/4) を固定。**small-root zone の閾値は r₀ に統一**:
S_i := {side i の零点 : |ζ| < r₀}(各 ≤ 2)。
M₀ := sup_{box 閉域}(**|ζ| ≥ r₀** の零点項 + unit log-jets(≤ 9 階)+
二次項)— r_pole に依存しない box 定数で、(ZF-1) collar 零点自由 + compact
両側有界の Cauchy 評価により有限。**S_i(< r₀)と M₀(≥ r₀)で全零点が
過不足なく分担され、[r_pole, r₀) の gap は生じない**(small zone 内の複数零点
は (NF-5) が**結合して**評価する — 個別に M へ逃がさない)。その後
  **r_pole := min(r₀, [24(M₀ + 1)]^{−1/3})**。

**(NF-2) 同時最大 matching([GC4A2CZR1-B2] で目的関数と型を修正)**:
matching の対象は **ラベル付き root occurrence**([GC4A2CZR2-B2]):
occurrence := (side i, 根の値 ζ, 重複 index k ∈ {1, 2})(double root は
k = 1, 2 の 2 occurrence — (NF-6) の対称係数座標と整合)。edge 集合の順序は
(重み降順, side-1 occurrence の ≺ 辞書式(値 → index), side-2 の同)で固定し、
**辞書式最大の max-weight matching** を取る — 完全に決定的。2r₀ < ε_G/2 より
S₁ × S₂ の全 cross 対は G-band 内。bipartite graph(S₁, S₂; 全 cross 対)の
**max-weight matching**(重み: exact 一致対 = 2、approximate 対 = 1 —
**exact 対の除去を最優先する目的関数**。同重みの tie は ≺ 辞書式で決定的)を
一度に取る。exact 一致対は共通因子として除去((NF-3))、approximate 対は
defect 座標へ((NF-4))、unmatched occurrence は片 side のみに 0/1/2 個残る
((NF-5))。first-match の順序干渉は matching の同時性により生じない。

**(NF-3) exact 共通因子の除去**: 線形因子は projective 正規化
ℓ_ζ(y) = αy + β、|α|² + |β|² = 1(ζ = ∞ も同一 compact 族)。共通因子 A を
除いた配置を x′ とすると B_i(x) = sA·B_i(x′)(s = scale)、
  **u(x) = u(x′)、φ(x) = φ(x′)**(log の完全 cancel — d₀ 再中心化不要)、
  **Φ_Q(x) = sA·Φ_Q(x′) ⇒ κ(x) ≤ |s|‖A‖_∞·κ(x′) ≤ L_A·κ(x′)**。
床の移送は**この片側評価のみで足りる**(reduced 床 φ(x′) ≥ c′κ(x′) ⇒
φ(x) = φ(x′) ≥ c′κ(x′) ≥ (c′/L_A)κ(x) — Remez 型逆向き比較は不要)。
s の上限は次数 ≤ 2 の係数ノルム同値。

**(NF-4) approximate 対の同時 defect**: matching が k ≤ 2 対のとき
A₁ := Π_j ℓ_{ζ_{1j}}、A₂ := Π_j ℓ_{ζ_{2j}}、reduced 配置 x′ に対し**正しい恒等式**
  **Φ_Q(x) = A₂·Φ_Q(x′) + (A₁ − A₂)·B₁(x′)**
⇒ κ(x) ≤ L₀κ(x′) + L₁‖A₁ − A₂‖_∞。jet 側は近似でなく **exact defect**
  J(x) − J(x′) = (−(n−1)!·Σ_j(ζ_{1j}^{−n} − ζ_{2j}^{−n}))_{n=3..9−d₀}
(摂動量は |δ| でなく **この weighted jet defect そのもの**で測る — R14 の
d_collar 定数化の誤りの訂正)。defect ノルム
  **Δ_ZG := ‖A₁ − A₂‖_∞ + ‖J(x) − J(x′)‖_∞**
で二分する:
- **転送帯** Δ_ZG ≤ c_tr·κ(x): reduced 床 + 上の片側 κ 評価 + jet defect の
  三角不等式で床が定数損失つきで移る。
- **defect 帯**(補集合): Δ_ZG を **projectivize** し、defect-normal stratum
  上の横断性として扱う((NF-6))。
2 対の誤差を逐次処理しないため、proximity 組合せと誤差蓄積は同時に消える。

**(NF-5) unmatched pole face(same-side 補題)**: unmatched 小零点は片 side
のみ・0/1/2 個。2 個(same-side cluster)の場合、x := ζ₁/ζ₂(|x| ≤ 1)に対する
**補題 SS**: max(|xⁿ + 1|, |x^{n+1} + 1|) ≥ **1/12**(|x| ≤ 1、**3 ≤ n ≤ 8**)。
*証明*: 両方 ≤ 1/12 なら |xⁿ| ≥ 11/12、
|x − 1| = |x^{n+1} − xⁿ|/|xⁿ| ≤ (2/12)/(11/12) = 2/11、
|xⁿ − 1| ≤ n|x − 1| ≤ 8·2/11 = 16/11(|x| ≤ 1)、
∴ |xⁿ + 1| ≥ 2 − 16/11 = 6/11 > 1/12 — 矛盾。∎
役割: 単独/same-side 2 元の unmatched pole face で **projectivized jet が
非零**であることの保証(任意の近接配置への直接適用ではない)。
**pole-face 床の結合評価([GC4A2CZR1-B1])**: reduced 配置 x′(matched 対は
除去/defect 処理済み)の unmatched 零点(≤ 2、同 side)について:
単独(ρ := |ζ|): |𝒥_n| ≥ ρ^{−n} − M₀(定数は M₀ に統一 —
[GC4A2CZR2-m1])。**[r_pole, r₀) の帯は pole face ではなく §8.7 の Taylor box
が担当**(jets 有界の compact 勘定)。2 元(ρ₁ ≤ ρ₂ < r₀): ζ₁^{−n} を括り
出して補題 SS を (1 + xⁿ)(x = ζ₁/ζ₂、|x| ≤ 1)に適用 —
  max_{n, n+1}|ζ₁^{−n} + ζ₂^{−n}| ≥ ρ₁^{−n}/12
(**小さい方の零点の冪で下界 — ρ₂ の位置に依存しない結合評価**)。
いずれも ρ₁ < r_pole ⇒ max_n|𝒥_n| ≥ r_pole^{−3}/12 − M₀ ≥ 1
(r_pole の定義から)。jets 範囲は長さ ≥ 5 ≥ 2 なので連続 2 指数の組が取れる。

**(NF-6) defect strata の横断性と frontier**: Z/G の strata を明示列挙:
exact 共通因子数 k ∈ {0,1,2}/matched-pair defect の support と ordered rate/
unmatched side と個数 {0,1,2}/same-side double root/degree-drop/support-drop/
gcd-jump/confluence label。double root の局所座標は根順序でなく**対称係数**
(中心・判別式)。exact-factor stratum の接空間は
  δB_i = (δA)B_i′ + A·δB_i′(共通 δA は QR incidence の接方向)、
法方向 = reduced 配置の法方向 + cross-side imbalance defect。
**defect-kernel 補題([GC4A2CZR1-B3] — consult #12 の未解決義務の証明)**:
defect 方向 = 対ごとの根摂動 (δζ_{1j}, δζ_{2j})(j ≤ 2、方向数 ≤ 4 複素)。
jet defect の全微分は exact 式の微分
  ∂/∂ζ [−(n−1)!·ζ^{−n}] = n!·ζ^{−(n+1)}
により、行列 **V := [n!·ζ_{ij}^{−(n+1)}]_{n=3..9−d₀; (i,j)}**(±符号は side)。
列は節点 ζ_{ij} の冪 (ζ^{−4}, …, ζ^{−(10−d₀)})ᵀ。**double root の扱い
([GC4A2CZR2-B3])**: same-side double root(節点一致)では素朴な列が一致して
しまうため、**対称係数座標(中心 e₁・判別式方向 e₂ — (NF-6))での微分列**を
使う: 一致節点 ζ の defect 方向は
  中心方向 = ζ^{−(n+1)} 列、判別式方向 = (n+1)·ζ^{−(n+2)} 列(冪の微分)
の **confluent(Hermite)Vandermonde 対**となる。相異なる base 節点 +
重複度込み総列数 ≤ 4 ≤ 行数 7 − d₀ ≥ 5 の **confluent Vandermonde は
非特異**(Hermite 補間節点の標準事実 — minor は Π n! · Π w^{冪} ·
Π_{a<b}(w_b − w_a)^{m_am_b} 型で base 節点相異により非零)。
単根のみの場合は通常の generalized Vandermonde(共通冪 ζ^{−4} を括った
minor が節点相異により非零)。いずれも**単射**。
**unit・二次項は defect 微分に現れない**(defect は exact principal-part 差
のみ — 旧 FL-4 の Vandermonde が失敗した unit 干渉問題はここでは構造的に
不在)。よって **defect-normal 方向に kernel はない**。
一般の Q での δΦ_Q から fitted p = T₂u での δΦ_p への移行は §8.7 (6-iii) の
gauge 最小化(jets 0..2 の吸収)と同じ — jet kernel に入れば橋により
ord δΦ_p ≥ 10 ⇒ 既存 collapse(regular: 2 指数 deg ≤ 2 → W_CONFL 6/
confluent: 1 指数 Π₄ → 4)で **δΦ_p ≡ 0 ⇒ kernel = incidence tangent ⊕ 0
(defect 成分なし)**。
**compactness**: projectivized defect-normal 球面束は stratum の frontier
tube を除いた compact core 上で取り((§8.7 (v-d) の次元帰納をそのまま適用 —
strata は (NF-6) の列挙で有限・次元順)、最小特異値正。same-side/unmatched
pole face が kernel に入らないことは補題 SS + (NF-5) の結合評価が保証。
**依存方向([GC4A2CCORE-R2-01] で一方向に統一)**: ZG-NF が core の generic
(FL-6) 補題(非 Z/G collapse/tube)を**消費する**(core → ZG-NF の一方向。
(FL-4)/(FL-6) が本補題を参照するのではない)。証明の重複記載はしない。

**(NF-7) 合成([GC4A2CZR1-m2] で状態整合)**: 本節は ZG component の床定数を
供給する。**global c_J = min c > 0(全 structural proof box の有限 min、
K = 1)の合成は、A.2c-core の受理を前提に本節が authoring location として
宣言する**(core 未受理の間は条件付き — トップレベル A.2c の受理条件)。

**scope(非主張)**: §8.7 core の非主張項目に同じ + ZG-NF の数値検証
(SING-FRONTIER — 診断)。人間による査読は未実施。


### 8.9 GC-4B.0 ADAPT31(triple divisor adapter の feasibility — **accepted(条件付き go)、R-GC4B0 R8 PASS、fixed SHA `eee39bf`**。TN-3 は §4 GC-5 受理条件の blocking downstream obligation)

**目的**: 3|1 dispatch の「3」側(3 原子和)に対する **chart 付き Weierstrass
certificate** の型と構成可能性を確立する。接触次数 ≤ 5(W_c(3))は点での ord
上界であり collar 内の**総零点数**を制御しない — 後者が divisor 抽出の前提。
失敗は 3|1 経路の重大 no-go 信号(§4 台帳)。

**(AD-1) certificate 型(typed・fail-closed — [GC4B0R1-04][GC4B0R2-04] で
§7.1 規約(式または identity ref、自由文禁止)に完全整合)**:
  `TripleWeierstrassCert := (s, P, V, r, witnesses)`。
  field 型: s ∈ ℂ*(値域 witness 付き)/ P = Π_j(y − ζ_j)^{m_j}(monic、
  重複度付き根リスト (ζ_j, m_j) から**構成的に定義**、Σm_j = deg P ≤ N_T)/
  r ∈ Π₂(係数 3 組 ∈ ℂ³ 閉箱)/ **V := B/(s·P·e^{r})(商としての定義式 —
  identity B ≡ sPVe^r は定義により恒等成立)**。
  **root-coincidence witness の型([GC4B0R3-04]、[GC4B0R4-03] で領域・相異
  条件を追加 — 外部根の反例(例: 根 3 ∉ D(t₀,2))を排除)**:
  `(root_list (ζ_j, m_j)_j — **∀j: ζ_j ∈ D(t₀, R_col) の内部 ∧ ζ_j 相異** ∧
   B は D̄(t₀, R_out) 上解析的(R_col > 0 は chart 固定の正定数);
    (a) ord-一致: ∀j, B の ζ_j での 0..m_j−1 階 jet 消滅 ∧ m_j 階 jet 非零
        の検証値(有限個の等式/不等式),
    (b) 計数一致: 偏角原理の輪郭積分 N(B; D̄(t₀, R_col)) の整数値 = Σ_j m_j,
    (c) 境界非零: inf_{|z−t₀|=R_col} |B| > 0 の検証値)`
  — (a)(b)(c) が全て成立するとき、かつそのときに限り V は D̄(t₀, R_col) 上
  **正則かつ零点自由な unit** として well-defined(可除性は (a)、他零点の
  不在は (b)(c))。
  witnesses: `(zero_count ≤ N_T 検証値, R_col, sup|V|・inf|V| 両側 bound,
  重複度付き根リスト(A.3a zf_witness 同形式), s 値域, P 係数域,
  root-coincidence witness)` — 欠落・不一致 = record 生成禁止(fail-closed)。

**(AD-2) counting 補題(N_T の存在 — [GC4B0R1-01][02] で mini-atlas と
Rouché 論法に全面改稿)**: 主張([GC4B0R7-01] で定理文自体を条件付きに訂正)— **比較補題 TN-3 が
成立すれば、正規化 triple 族の collar 内零点数は一様上界 N_T < ∞ を持つ**
((2c) 段 1 は無条件に成立、段 2 が TN-3 を消費 — TN-3 は blocking downstream
obligation として §4 GC-5 受理条件に登録 [GC4B0R6-01])。
*(2a) 3-class mini-atlas*(A.2b の pair atlas からの「導出」主張は撤回 —
本 packet が同じ設計 pattern で **3-class 専用の有限 chart 族**を定義する):
  (i) **plain**(3 class 相異・分離 ≥ band): 係数 ℓ² 球面 × anchor 差閉円板。
  (ii) **片側 confluent**(1 対が band 内): 対を divided-difference 再正規化
    した deg ≤ 1 prefactor 対象 + 独立 1 class — (prefactor 係数, 残 class
    係数) の joint ℓ² 球面 × 閉円板。
  (iii) **全 confluent(chain 込み・直径 < 2ε_T)**: 入力は **merge-first /
    zero-prune 後に class 数がちょうど 3**(対距離すべて > 0・係数すべて非零)
    の triple に限る([GC4B0R5-01] — W_c(3) の適用前提を型に昇格。型付き
    witness: 相異検証値(min 対距離 > 0)+ prune 済み flag。exact merge・
    係数零で class 数が 3 未満に落ちる入力は **lower-arity route**(2 class =
    pair 側 A.2b 系 certificate、単一 class = 自明 P = 1)へ exit し (iii) に
    入らない)。z_c := cluster の ≺-最小 class の位相 B(tie は ≺ の Re/Im
    辞書式で一意)— 型 [GC4B0R6-02]: **z_c : K → (class 位相の閉 chart 箱)
    ⊆ D̄(t₀, R_col)**(chart 制約として class 位相箱 ⊆ D̄(t₀, R_col) を課す —
    cluster 中心は collar 内の複素点。選択は決定的だが**連続とは主張しない**)。
    正規化([GC4B0R4-01] — 旧「deg ≤ 2 prefactor」は F3′ 反例(正本: FR 文書
    §7)により撤回済み): g := f/‖J⁵f(z_c)‖₂(J⁵ = 0..5 階 jet ベクトル)。
    上記前提下で **GC-1 W_c(3)(D_W(3) = 5)により ord_{z_c} f ≤ 5、すなわち
    J⁵f(z_c) ≠ 0** — g は well-defined。jet cap 5 の根拠 = D_W(3) と F3′ の
    sharp 性。**raw exact merge(直径 0 の実入力)と、counting 閉包の直径 0
    面(jets 正規化極限対象 = 球面 jet の deg ≤ 5 多項式 × e^q が張る blow-up
    face — F3′ 型極限を含む)は別物**([GC4B0R5-02]): 前者は selector 以前に
    lower-arity へ route され (iii) に現れない。後者は (2c) 段 2 の compact 化
    にのみ現れる極限対象で、その非零性は jet ノルム 1 の継承で保証される。
**3-class selector 述語表([GC4B0R2-02])**: 対距離 d_{ab} :=
max(|B_a − B_b|, |A_a − A_b|^{1/2})、d_min := min 対(tie は ≺)。
  | 段 | predicate(半開: < で発火) | chart |
  |---|---|---|
  | (1) | d_min ≥ ε_T | (i) plain |
  | (2) | d_min < ε_T ∧ 第三 class の両対距離 ≥ ε_T | (ii)(pair = d_min 対) |
  | (3) | それ以外(補集合 — **chain cluster を含む**: 三角不等式により **cluster 直径 < 2ε_T**。(iii) の jet 正規化は直径・valuation に依らず一様) | (iii) |
first-match で全域一意(段 (3) は補集合 — 網羅的・排他的)。
**chain cluster の処理([GC4B0R3-01][GC4B0R4-01][GC4B0R5-01])**:
段 (3) の入力は「全対 < ε_T」とは限らない(chain 例: d₁₂ < ε_T、d₂₃ < ε_T、
d₁₃ ∈ [ε_T, 2ε_T))が、merge/prune 後の相異 3 class で直径 ∈ (0, 2ε_T) なので
(iii) の jet 正規化族が一様に覆う(直径 0 の実入力は lower-arity route)。
**compact 性の分離([GC4B0R2-01]、[GC4B0R5-03] で対象を関数族に変更)**:
半開 band は **record 割当専用**。counting の証明は chart metadata の閉包 box
ではなく、(2c) の **パラメタ空間 K 上の関数族**(連続写像 p ↦ f_p の像と
その極限)に対して行う — metadata(jets 球面・直径・中心)は g を一意に
定めず、その compact 性は関数族の compact 性を意味しない(R5 指摘)。
*(2b) 各 chart 閉包上の非零性([GC4B0R2-03] — 球面 face の場合分け)*:
(i) 球面は**係数ベクトル全体の非零**を与える(個別係数の零面を含む)—
not-all-zero 係数の相異 3 指数結合は GC-1 W_c(3) 独立性で f ≢ 0 ✓。
(ii) joint 球面 ⇒ (P₁, c₃) ≠ (0, 0)。場合分け: 両方非零 → q₁ − q₃ 非定数
(chart 前提: 第三 class は対から band 分離)の prefactor 付き混合系 —
§8.7 (FL-2b)(d) 型の逐次消去で ≢ 0。P₁ = 0(c₃ ≠ 0)→ 単一指数 ≢ 0 ✓。
c₃ = 0(P₁ ≠ 0)→ 多項式 × 指数 ≢ 0 ✓。
(iii) ‖P‖ = 1 の多項式 × 指数で自明に ≢ 0 ✓。
**luna 反例 f_ε = (e^{−εz} − 2 + e^{εz})/√6 の処理**: ε → 0 で生データは
一様に 0 へ退化するが、この列は (ii)→(iii) の band で再正規化され、
**零点集合は scalar 倍で不変**(f と f/ε² は同じ零点)なので、零点数の評価は
再正規化代表(非零)に対して行えばよい — 生データの 0 退化は counting に
影響しない。
*(2c) counting の 2 段分解と Rouché([R1-02] 撤回、[GC4B0R3-02] 半径分離、
[GC4B0R5-03] で関数族ベースに全面改稿)*: 計数対象は certificate の複素
collar D̄(t₀, R_col)。外側 buffer 半径 **R_out := 2R_col**(chart 定数)。
- **パラメタ空間 K**(chart ごと): 係数 c ∈ ℓ² 単位球面 ⊂ ℂ³ × class データ
  (B_j, A_j) ∈ 閉 chart 箱 × 定数 gauge 固定(§8.6 規約)。z_c は K の型付き
  関数。**p ↦ f_p は K → C(D̄(t₀, R_out)) の連続写像**(明示的指数和公式・
  データ有界 — F3′ 型(正本: FR 文書 §7)の係数発散は divided-difference
  座標の産物であり、
  raw 係数球面を使う K では起きない)。
- **Z₀ := {p ∈ K : f_p ≡ 0}**(閉 — 具体的には exact 一致 class の合併後に
  全合併係数が零、という実代数的条件)。
- **(段 1: Z₀ 外 — 無条件)**: 任意の開近傍 U ⊇ Z₀ に対し K∖U は compact で
  各 f_p ≢ 0。p₀ ごとに R′ ∈ (R_col, R_out) を |z−t₀| = R′ 上 f_{p₀} ≠ 0 に
  選べば、Rouché により p₀ の近傍で
  N(f_p, D̄(t₀, R_col)) ≤ N(f_{p₀}, D̄(t₀, R′)) < ∞ — 有限被覆で一様上界。
- **(段 2: Z₀ 近傍 — TN-3 に条件付き)**: g_p := f_p/‖J⁵f_p(z_c)‖₂
  (K∖Z₀ 上 well-defined — (2a)(iii))。**比較補題 TN-3**:
  ∃ c_TN > 0: ∀p ∈ K∖Z₀: ‖J⁵f_p(z_c)‖₂ ≥ c_TN · sup_{D̄(t₀,R_out)} |f_p|。
  TN-3 が成立すれば {g_p} は一様有界 ⇒ 正規族(Montel)⇒ 任意の局所一様
  極限 g* は jet ノルム 1 を継承 — 詳細 [GC4B0R6-02]: 点列 pₙ に対し
  z_c(pₙ) は閉箱 ⊆ D̄(t₀, R_col) 内なので部分列で z* へ収束し、局所一様収束は
  全階導関数の局所一様収束を与える(Weierstrass)から
  ‖J⁵g*(z*)‖₂ = lim ‖J⁵g_{pₙ}(z_c(pₙ))‖₂ = 1(**z_c の連続性は不要** —
  compact 選択 + 部分列で足りる)⇒ **g* ≢ 0** ⇒ 段 1 と同じ Rouché 有限
  被覆が {g_p} の閉包上で成立。零点集合は
  scalar 不変(N(g_p) = N(f_p))なので、両段合わせて chart ごとの
  N_T(chart) < ∞、chart 有限個 ⇒ **N_T := max < ∞**。∎(TN-3 条件付き)
  **TN-3 の状態([GC4B0R6-01] で位置付けを訂正)**: 未証明の **blocking
  downstream obligation**(§4 GC-5 受理条件に登録)。q_band_witness-v3 充足
  可能性(witness 生成義務)と同列とした R5 時点の扱いは**撤回** — TN-3 は
  N_T 存在そのものを支える counting の核心であり、解消まで counting 主張は
  条件付きに留まる。支持: (a) 1-パラメタ解析弧上では divided-difference
  leading 項 h_v ≢ 0 への収束から比が正極限を持つ(h_v の ord_{z_c} 上界には
  c=3 閉包資産の contact bound の消費を想定 — 適用条件の確認込みで義務に
  含める)、(b) §9 TRIPLE-VALENCY 診断(正規化 scale で max 5 — 証明の代替
  ではない)。候補経路: (α) 実解析族の curve selection / Łojasiewicz、
  (β) ≤3 項二次位相指数和への Turán–Nazarov 型 doubling、(γ) 多項式係数線形
  ODE の零点計数評価。
(生データでの零点数は位相スケールとともに増大する(§9 TRIPLE-VALENCY 診断)
ため、**正規化座標での主張が本質** — 「接触次数だけでは足りない」の正体。)

**(AD-3) 供給源 2 系統の被覆(GC-4C.0 (3) 表の要件 — [GC4B0R1-03] で
membership witness を型として要求)**: SPLIT4 の node witness(gap/scale)や
SIG-AUDIT の signature witness は、それ自体では正規化 triple 族への所属を
供給**しない**(R1 指摘どおり)。そこで adapter の入力型として
  `triple_membership_witness := chart family label で判別する tagged union
   ([GC4B0R2-04]、[GC4B0R3-03] で型を閉鎖): (i) plain ⇒ (係数 ℓ² 球面値
   ∈ ℂ³, anchor 差 ∈ 閉円板², d_min ≥ ε_T 検証値) / (ii) ⇒ (**joint 球面値
   ∈ ℂ³**(deg ≤ 1 prefactor の 2 係数 + 独立 class 係数 1 — ℂ⁴ は誤記で
   訂正), divided-difference 内部座標 ∈ **閉円板**, 第三 class 分離検証値) /
   (iii) ⇒ (**jets 0..5 の球面値 ∈ ℂ⁶**, cluster 直径 ∈ **(0, 2ε_T)**,
   cluster 中心 ∈ 閉円板, 相異検証値・prune flag)`([GC4B0R4-02][GC4B0R5-01]
   — record は merge/prune 後の相異 3 class のみ。直径 0 は lower-arity route
   で本 variant に入らない。counting 閉包の直径 0 blow-up face は record 型
   ではなく (2c) 段 2 の証明対象 [GC4B0R5-02])
— 各 variant は有限次元型(**record 割当専用 — compact 性は主張しない**
[GC4B0R6-03]: (iii) の直径 (0, 2ε_T) は開区間であり compact でない。counting
用の compact 空間は (2c) の K とその閉包(直径 0・merge/prune 境界面を含む)
で、record domain とは分離される)。**fail-closed で要求**(欠落 = adapter
適用不可 = record 生成禁止)。
- **prepared tree triple**(SPLIT4 経由): witness の導出義務は record 生成側
  (tree node データ → 正規化)にあり、**GC-5/GC-6 送り**(q_band_witness-v3
  の充足可能性と同じ規約)。
- **radial 混成 3 原子和**(SIG-AUDIT 経由): 同上(signature データ →
  正規化の導出義務を record 生成側に送る)。
両系統とも witness が供給されれば (AD-2) の族に入り、**同一の certificate 型
が適用可能**(feasibility はこの型レベルで閉じ、witness 充足は生成側義務)。∎

**(AD-4) feasibility 判定(条件付き — [GC4B0R6-01] で降格)**: (AD-1) の
型は (AD-2) の N_T(型付き定数)と A.1/A.3a の既存 witness 規約のみで構成
可能であり、型レベルで構成を妨げる障害は存在しない。ただし **N_T の存在は
TN-3 に条件付き**であり、TN-3 は witness 生成可能性と同列ではなく counting の
核心を支える **blocking downstream obligation**(§4 GC-5 受理条件に登録)。
よって B.0 の判定は **条件付き go — TN-3 未解消の間、3|1 経路の counting は
未確立**。TN-3 の反例(比較定数 c_TN の非存在)が出れば B.0 は撤回され GC-4
の no-go 信号となる。数値診断は **§9 TRIPLE-VALENCY 行を参照**(数値の
authoring location は §9 のみ — [GC4B0R3-minor]。診断であり証明の代替では
ない)。

**scope(非主張)**: 3|1 kernel 指数の本体(GC-4B)、N_T の有効値、
**比較補題 TN-3**(多パラメタ一様性は未証明 — GC-5 blocking downstream
obligation。解消まで N_T 存在・counting 主張は条件付き)、triple の
deep-flat 解析(GC-4B 系)、人間による査読は未実施。

**§8.9 追記(2026-08-19、[R-TN3 R1-01] — accepted 本文(`eee39bf`)は不変。
chart 箱定数の指定)**: (2c) の K の「閉 chart 箱」は、受理時点で数値を固定
していない chart 定数である。これを **Fock 可容箱 |A_j| ≤ 1 − δ_ℱ、
|B_j| ≤ R_ℱ**(δ_ℱ > 0、R_ℱ — FR 文書の compact class K_{δ,R} と同じ束縛、
§8.10 (B3-1) と同一)**に固定する**。これは未指定だった箱定数の指定であり、
受理済み主張の変更ではない(受理済み主張はすべて chart 定数に相対的)。
以後 §8.9 (2c)・§8.10・§8.11 の K は同一の型を指す。

**§8.9 追記 2(2026-08-19 — TN-3 解消)**: 比較補題 TN-3 は GC-5-T1
(§8.11、R-TN3 R2 PASS、fixed SHA `906bd1a`)で証明された。これにより
(AD-2) の N_T < ∞ は**無条件**に成立し、(AD-4) の「条件付き go」の条件は
**充足済み**(= B.0 は feasibility go)。本文の条件付き文言は受理時
(`eee39bf`)の歴史的記録として不変のまま残す。

### 8.10 GC-5-T0 BORD-3(3 原子 border 極限の点一様 ord 上界 — **accepted、R-BORD3 R6 PASS、fixed SHA `87863cc`**)

**目的**: §8.9 (2c) の比較補題 TN-3(§4 GC-5 受理条件の blocking downstream
obligation)が消費する境界 ord 上界を、sequence/moving-center 形の補題として
閉じる(consult #13(Sol)の裁定: BORD-3 を独立 packet として先行)。
**証明様式([GCBORD3R1-02][03] で全面改稿)**: 極限 h を正規形へ変換する
reduction(R1 版 — h(ζ) = 0 のとき rescale が h を殺す欠陥)は**撤回**し、
**列の各項に対する compact chart 上の定量的不等式(moving-center head floor)
を張り、対偶で閉じる**。これにより (i) 極限の Fock 所属・limit span 所属は
一切不要(compact-open 収束と Cauchy 積分による jet 収束のみ)、(ii) 係数
退化(support-drop・λ_n の射影的発散との組合せ — R1 反例
f_n = e^p − e^{p+s_nq} + s_ne^{q₀})は **単位 ℱ-球面正規化**で自動的に
処理される([GCBORD3R2-03] で frame 係数正規化から変更)。

**(B3-1) statement(sequence/moving-center 形 — [GCBORD3R1-05] で型を自己
完結に)**: K は §8.9 (2c) のパラメタ空間そのもの(‖c‖₂ = 1 の raw 係数球面
× class データ (B_j, A_j) の閉 chart 箱 × 定数 gauge(§8.6 規約)。
**Fock 入力条件 [GCBORD3R3-03]**: 閉 chart 箱は |A_j| ≤ 1 − δ_ℱ、
|B_j| ≤ R_ℱ(δ_ℱ > 0、R_ℱ は chart 定数 — FR 文書の compact class
K_{δ,R} と同じ束縛)を満たすとする。これにより各原子 e^{q_j} は ℱ に属し、
その ℱ-norm は箱上で両側有界 — **merge/
prune 前処理は課さない**: f_p = Σ c_j e^{q_j} は raw 公式として K 全体で定義
され、本 statement は K∖Z₀ の列を量化する)。Z₀ := {p ∈ K : f_p ≡ 0}。
z_c : K → 閉 chart 箱 ⊆ D̄(t₀, R_col) は §8.9 (iii) の型(≺-最小 class の
位相 B — 決定的・連続性は主張しない)。p_n ∈ K∖Z₀、λ_n ∈ ℂ*、
ζ_n := z_c(p_n) とし、
  λ_n f_{p_n} → h  (D̄(t₀, R_out) 上一様 = compact-open)、 h ≢ 0、
  ζ_n → ζ ∈ D̄(t₀, R_col)
とする。このとき **ord_ζ(h) ≤ 5**。
(収束は compact-open で**定義**する。「W̄₃ の元」という集合名は使わない。)

**(B3-2) step 0: exact-merge routing と pattern 分類([GCBORD3R2-01] で
lower-arity route を復元)**: raw K は exact merge(q_a = q_b)・係数零を含む
ので、まず部分列上で **exact 一致 pattern を固定**し、一致 class を合併
(f は不変 — 係数は和)。**合併係数が零になる面(c_a + c_b = 0 — 個々の
係数が非零でも起こる [GCBORD3R3-04])も部分列上で pattern として固定**し、
零係数 class を prune → 再度一致 pattern を確認、と**反復して安定化**させる
(class 数は単調減少するので反復は ≤ 2 回で停止)。安定表現の相異 class 数を
m ∈ {1, 2, 3} とする(この表現では対距離 > 0・係数非零が各 n で成立 —
以下の d/s 比・Newton frame が well-defined)。
- m = 1: f_n = c e^{q}、ord ≤ 0 — 自明。
- m = 2: 下の (B3-3)〜(B3-5) の 2 class 版(pattern は分離/collapse の 2 つ、
  極限 span は plain 2 class または span{e^p, L e^p}(L 非定数 deg ≤ 2 —
  (A″1) の 2 原子版)、span の任意中心 ord ≤ 2)。
- m = 3: 対距離 d_{ab}(n)、s(n) := max d_{ab}(n) > 0 を取り、部分列上で各
  d_{ab}、比 d_{ab}/s、s を収束させる。**三角不等式により o(s) の対は高々
  1 つ**(2 対が o(s) なら第 3 対も o(s) となり s = max と矛盾)。pattern:
  (P1) **1|1|1**(全対距離下界 > 0)/(P2) **2|1**(1 対のみ → 0、第 3 は
  下界 > 0)/(P3) **coarse 3・plain**(s → 0、全比に下界 > 0)/
  (P4) **coarse 3・nested 2+1**(s → 0、ちょうど 1 対が o(s))。
係数の相対退化・λ_n の射影的発散は分類に関与しない(以下の unit-sphere
論法が吸収)。

**(B3-3) Fock 正規化と RKHS 評価([GCBORD3R2-02][03] で座標 dilation を
全廃)**: R1–R2 版の w/x 再正規化は**撤回**(dilation の向きが逆で分離下界が
出ず、正しい向きでは raw jet に s⁵ 重みが残り raw frame 係数ノルムでは床が
張れない — R2 反例 ‖J⁵f_n(0)‖ ≍ s² 参照)。代わりに **FR 資産と同じ Fock
空間 ℱ のノルムで正規化する**(R2 反例では ‖f_n‖_ℱ ≍ s² で jets と同率 —
比は一様)。box パラメタでは各原子の ℱ-norm は両側有界で、
  **(i) RKHS 評価**: ℱ は再生核 Hilbert 空間 — 点評価・0..5 階微分汎関数は
  中心 ∈ D̄(t₀, R_out) の compact 範囲で一様有界。特に
  sup_{D̄(t₀,R_out)} |f| ≤ C_R ‖f‖_ℱ(C_R は box 定数)。
V_{p} := span{e^{q_j}} ⊆ ℱ(merge/prune 後の m 次元部分空間)。

**(B3-4a) 2 原子 confluent 補題([GCBORD3R3-02] — P2/m=2 の frame を
自前で閉じる: FR-S1″ (A″1) は root-normalized 資産なので raw scale には
引用だけで流用しない)**: 対 (q_a, q_b) が raw scale で合流(δq := q_b − q_a、
ν_n := (δB, δA/2) → 0、t_n := ‖ν_n‖₂ > 0)するとき、Newton frame
  {e^{q_a}, (e^{q_b} − e^{q_a})/t_n} = {e^{q_a}, e^{q_a}·L_{ν̂_n}∫₀¹
   exp(u t_n L_{ν̂_n}) du}
((A″1) と同じ積分表示 — ここでは raw 変数 z、L_{ν̂}(z) = ν̂₁z + ν̂₂z²)は
ν̂_n ∈ S³ の部分列収束 ν̂_n → ν̂* の下で **ℱ-strong に
{e^{q_a*}, L_{ν̂*}(z) e^{q_a*}} へ収束**する。証明: 被積分関数
exp(q_a + u t L_{ν̂}) は指数の二次係数が |A_a|/2 + u t|ν̂₂| ≤ (1 − δ_ℱ)/2 +
t_n → (1 − δ_ℱ)/2 < 1/2 なので(t_n 十分小で)一様に ℱ の compact 部分に
入り、パラメタ (u, t, ν̂, q_a) に ℱ-norm 連続 — 積分の連続性で結論。∎
極限 frame は独立(L_{ν̂*} ≠ 0 非定数 deg ≤ 2)。

**(B3-4) 単位 ℱ-球面上の moving-center jet floor([GCBORD3R2-03]、
[GCBORD3R3-01][02] で P3/P4 を (L-d) 引用に再構成)**: 主張 —
  **∃σ₀ > 0(pattern chart 定数): ∀n, ∀v ∈ V_{p_n}, ∀ζ' ∈ D̄(t₀,R_col):
  ‖J⁵_z v(ζ')‖ ≥ σ₀ ‖v‖_ℱ**(部分列の pattern を固定した上で)。
証明(背理法 + strong limit 分類): 反例列 v_n ∈ V_{p_n}(‖v_n‖_ℱ = 1)、
ζ'_n → ζ'、‖J⁵v_n(ζ'_n)‖ → 0 を取る。各 pattern で **ℱ-strong 収束する
正規直交(または一様可逆 Gram の)frame** と、その極限 span の任意中心 ord
上界を与える:
  (P1) frame = 分離原子(ℱ-連続)。極限 span = plain 3 class ⇒ **GC-1
    W_c(3)**(任意中心)⇒ ord ≤ 5。
  (P2) frame = (B3-4a) の 2 原子 Newton frame + 分離 singleton。極限 span =
    span{e^p, P e^p, e^q}(P = L_{ν̂*} 非定数 deg ≤ 2、r = q − p 非定数 —
    **P2 では singleton が raw 距離で分離**するので r ≢ const は真)⇒
    **static W′**(任意中心 — 平行移動で P, r の非定数性は不変)⇒ ord ≤ 4。
  (P3)(P4) coarse 3([GCBORD3R3-01] — W′ は適用不能: raw 極限で全 class が
    一致し r ≡ 0。代わりに **FR の raw-gauge (L-d) 分類を消費**): P3 は
    FR-S1′ の single-scale plain chart(比の下界 — 部分列極限で chart の
    compact 集合に入る)、P4 は FR-S1″ の 𝒦_{η,t₀} chart への包含を明示
    ([GCBORD3R4-03]): 「o(s) の対はちょうど 1 つ」なので singleton 側の
    root-normalized 分離 max(|Ā|^{1/2}, |B̄|) は部分列極限で下界 η > 0 を
    持ち((N0) 充足)、t₀ := min(1/4, η²/8) と固定すると pair の
    root-normalized scale は **0 < t_m ≤ C·(τ_m/s_m) → 0**([GCBORD3R5-01] —
    ≍ は純二次差分 δB = 0 で偽: t_m = ε²/2。上界だけで包含には十分)なので
    十分大きい n で t_m ≤ t₀ — よって列は 𝒦_{η,t₀} に入る。いずれも SVD frame v_{ℓ,m} が strong-continuous
    unitary section で raw gauge へ戻り(FR 文書 §8.4/§9.3–§9.5、A′-4 —
    accepted)、**raw ℱ-strong 極限 U_*^{-1}P_ℓ = Q_ℓΦ(ξ*)、deg Q_ℓ ≤ 5**
    を持つ。よって極限 span の非零元は(deg ≤ 5 多項式)× Φ(ξ*)(非零
    entire)であり、**任意中心で ord ≤ deg Q ≤ 5**(多項式因子の重複度)。
  (m = 2) (B3-4a) の frame ⇒ span{e^p, L e^p}(または分離 2 class)⇒
    非零元 (α + βL)e^p の任意中心 ord ≤ deg L ≤ 2。
**係数有界性の鎖([GCBORD3R4-02])**: 各 pattern の frame を w_{ℓ,n}
(ℱ-strong 収束、極限 w_{ℓ,*} は独立 — P1/P2/m=2 は W′ の Wronskian 非零・
分離性、P3/P4 は正規直交の strong 極限)とし、v_n = Σ_ℓ b_{ℓ,n} w_{ℓ,n} と
書く。Gram 行列 G_n := (⟨w_{ℓ,n}, w_{ℓ',n}⟩) は G_* := (⟨w_{ℓ,*}, w_{ℓ',*}⟩)
へ収束し、極限 frame の独立性から G_* > 0(P3/P4 では G_* = I)。
1 = ‖v_n‖² = b_n^* G_n b_n ≥ λ_min(G_n)‖b_n‖² と λ_min(G_n) → λ_min(G_*) > 0
から **b_n は有界** — 部分列で b_n → b_*、
v_n → v := Σb_{ℓ,*}w_{ℓ,*} ∈ ℱ strong、‖v‖² = b_*^*G_*b_* = lim b_n^*G_nb_n
= **1 ≠ 0**、v ∈ 極限 span。(P3/P4 の raw-gauge frame は **w_{ℓ,n} := U_n^{-1}v_{ℓ,n}**(v_{ℓ,n} =
gauged 空間の SVD frame、U_n = gauge unitary — w_{ℓ,n} は V_{p_n} を張る)で、
strong unitary section U_n → U_* により
**w_{ℓ,n} = U_n^{-1}v_{ℓ,n} → U_*^{-1}P_ℓ = Q_ℓΦ(ξ*)** — FR §8.4 の鎖
[GCBORD3R5-02]。)
**moving-center RKHS 連続性([GCBORD3R4-03])**: ℱ の k 階微分評価汎関数の
核 K^{(k)}_ζ は ζ に norm 連続(Fock 核の正則性)で、ζ ∈ D̄(t₀,R_col) の
compact 範囲上 norm 有界。よって
  |J^k v_n(ζ'_n) − J^k v(ζ')| ≤ ‖v_n − v‖_ℱ·‖K^{(k)}_{ζ'_n}‖ +
   ‖v‖_ℱ·‖K^{(k)}_{ζ'_n} − K^{(k)}_{ζ'}‖ → 0
— J⁵v(ζ') = lim J⁵v_n(ζ'_n) = 0 ⇒ ord_{ζ'}(v) ≥ 6 — 各行の上界 ≤ 5 と
矛盾。∎
(J⁵ の中心は D̄(t₀,R_col) の任意点で floor が張れる — z_c の値も含む。)

**(B3-5) 定量鎖と対偶([GCBORD3R1-02][03] — 極限は動かさない)**: (B3-3)(i)
と (B3-4) の合成(v = f_{p_n}、ζ' = ζ_n)で、部分列の pattern chart 上
  **‖J⁵_z f_{p_n}(ζ_n)‖ ≥ σ₀ ‖f_{p_n}‖_ℱ ≥ (σ₀/C_R)·sup_{D̄(t₀,R_out)}
  |f_{p_n}|**。
対偶: ord_ζ(h) ≥ 6 と仮定すると J⁵h(ζ) = 0。compact-open 収束は Cauchy 積分
により全階導関数の内部一様収束を与え、移動中心 ζ_n → ζ でも
‖J⁵_z (λ_n f_{p_n})(ζ_n)‖ = |λ_n|·‖J⁵_z f_{p_n}(ζ_n)‖ → ‖J⁵h(ζ)‖ = 0
([GCBORD3R3-05] — 以下すべて |λ_n|)。上の一様比較から
|λ_n| sup|f_{p_n}| → 0、すなわち h ≡ 0 — 矛盾。よって ord_ζ(h) ≤ 5。∎
(|λ_n|‖a‖ 型の有界性仮定は不要 — R2 で確認された対偶の論理。この鎖は各
pattern chart 上の **TN-3 型不等式そのもの**であり、GC-5-T1 は K の退化近傍を
これらの chart で覆う被覆論法を担う。)

**(B3-6) sharp 性**: 5 は sharp — F3′(正本: FR 文書 §7)の witness を
(B3-1) の形に移すと: p_n = F3′ の node 列(係数は ‖c‖₂ = 1 に正規化 —
定数倍は λ_n 側へ)、λ_n := (正規化係数での ‖h_β‖)⁻¹。**z_c との接続
([GCBORD3R4-01])**: F3′ の class 位相は β の 3 乗根配置なので
ζ_n = z_c(p_n) ∈ {βω^j}(≺-最小の 1 点)であり |ζ_n| = β → 0、すなわち
ζ = 0。極限は z⁵ 方向(正規化定数倍)で **ord_ζ(h) = ord_0(z⁵) = 5** —
(B3-1) の形のまま上界 5 が到達される。

**scope(非主張)**: c ≥ 4 の border ord 上界(GC-9 の confluent 昇格義務は
別)、有効定数(存在のみ)、TN-3 本体(GC-5-T1)、人間による査読は未実施。

**注記(2026-11-06 — CONVENTION-NOTE、本文は不変)**: (B3-1) の standing 束縛の座標規約と、閉 chart 箱・
z_c の包含の読みは §8.50 (CN-1)(CN-3) を参照。

### 8.11 GC-5-T1 TN-3(比較補題本体 — **accepted、R-TN3 R2 PASS、fixed SHA `906bd1a`**)

**目的**: §8.9 (2c) の比較補題 TN-3(§4 GC-5 受理条件の blocking downstream
obligation)を BORD-3(§8.10、accepted `87863cc`)の系として閉じる。
consult #13 の α′ 設計(curve selection + 弧 leading-term)は、BORD-3 の
(B3-2)–(B3-4) が**任意の列**に対して証明されたことで不要化された — 残るのは
列の対偶のみ。

**(T1-1) statement(§8.9 (2c) の TN-3 そのもの)**: K, Z₀, z_c は §8.9 (2c)
= §8.10 (B3-1) の型 — **§8.9 追記(chart 箱定数の指定)により両者の K は
同一**([R-TN3 R1-01] で接続を明示。Fock 入力条件は未固定だった箱定数の
指定であり、§8.9 の受理済み主張と矛盾しない)。
  **∃ c_TN > 0: ∀p ∈ K∖Z₀: ‖J⁵f_p(z_c(p))‖₂ ≥ c_TN · sup_{D̄(t₀,R_out)}
  |f_p|**。

**(T1-2) 証明**: 背理法 — 反例列 p_n ∈ K∖Z₀ を
R(p_n) := ‖J⁵f_{p_n}(z_c(p_n))‖ / sup_{D̄(t₀,R_out)}|f_{p_n}| → 0 と取る
(inf = 0 なら存在)。§8.10 step 0(反復 merge/prune の pattern 固定)と (B3-2) の分類で
部分列の pattern を固定する(m ∈ {1,2,3}、m = 3 は P1–P4 — 分類は係数・
正規化に依らず任意の K∖Z₀ 列に適用可能)。ζ_n := z_c(p_n) ∈ 閉箱 ⊆
D̄(t₀, R_col) は部分列で収束。すると (B3-4) の単位 ℱ-球面 jet floor
(moving center 込み — v = f_{p_n}/‖f_{p_n}‖_ℱ、ζ' = ζ_n)と (B3-3)(i) の
RKHS 評価により、その部分列上
  ‖J⁵f_{p_n}(ζ_n)‖ ≥ σ₀‖f_{p_n}‖_ℱ ≥ (σ₀/C_R)·sup_{D̄(t₀,R_out)}|f_{p_n}|
— すなわち R(p_n) ≥ σ₀/C_R > 0。R(p_n) → 0 と矛盾。∎
(「全ての部分列がさらに正の下界を持つ部分列を含む」ので liminf R > 0、
よって inf R =: c_TN > 0。c_TN の有効値は非主張(存在のみ)。)

**(T1-3) 消費関係**: (B3-4) の floor は pattern chart 定数 σ₀、RKHS 定数
C_R はいずれも §8.10 で確立済み。本節は新しい解析を含まない(系)。

**(T1-4) 帰結(TN-3 obligation の解消 — 受理後に §4/§8.9 の状態表面を
annotation で更新する予定。accepted 本文は不変)**: TN-3 の解消により
§8.9 (AD-2) の N_T < ∞ は無条件化し、(AD-4) の B.0 条件付き go は
feasibility go に昇格する。§9 TN3-RATIO 診断(plateau・c_TN > 0 整合)は
本補題と整合。

**scope(非主張)**: c_TN・N_T の有効値、c ≥ 4 版、GC-5 本体(FR4-S1)、
人間による査読は未実施。

### 8.12 GC-4A.3b PBK22-D10(collar 10 階上界と scale cap — **accepted、R-GC4A3B R2 PASS、fixed SHA `b75aa85`**)

**目的**: A.3a の zf_witness collar(§8.5 (ZF-3))上で、WE₉(A.4)が消費する
**u の 10 階導関数上界と正規化剰余の scale cap** を明示定数で閉じる(QR5 の
two-sided P4 と同配置の 2|2 版)。**依存は A.1(divisor_record)・A.2a(u の
分解・分枝)・A.3a(collar)・A.2b((N-0) λ)のみ** — A.2c/A.4 以降への循環
なし。log の分枝定数は使わない(u′ 経由で回避 — (D10-3))。

**(D10-1) collar 上の unit 両側 bound**: (ZF-1) より collar 上
z_i ∈ B** := [−25/8, 25/8] × i[−(π + 5/4), π + 5/4](B* + drift ≤ 1)。
- **D3/E branch(V_i = E(z_i)、E(z) = (e^z − 1)/z)**: B** 上 **|E| ∈
  [1/25, 48]**。証明: |z| ≤ 1/2 では |E − 1| ≤ Σ_{k≥1}(1/2)^k/(k+1)! ≤ 0.3
  ⇒ |E| ∈ [0.7, 1.3]。|z| ≥ 1/2 では |z| ≤ √((25/8)² + (π+5/4)²) ≤ 5.4 と
  |e^z| ≤ e^{25/8} ≤ 22.8 から上界 |E| ≤ 23.8/0.5 ≤ 48。下界は
  |e^z − 1| ≥ 0.22 の場合分け: (i) |Re z| ≥ 1/4 ⇒ |e^z − 1| ≥
  ||e^{Re z}| − 1| ≥ 1 − e^{−1/4} ≥ 0.22。(ii) |Re z| < 1/4(このとき
  |Im z| ≥ √(1/4 − 1/16) ≥ 0.43)で |Im z| ∈ [0.43, π − 0.43] ⇒
  |Im e^z| = e^{Re z}|sin Im z| ≥ e^{−1/4}·sin 0.43 ≥ 0.31。(iii) |Re z| < 1/4
  で |Im z| ∈ (π − 0.43, π + 5/4] ⇒ cos(Im z) ≤ −cos(5/4) ≤ −0.31 ⇒
  Re e^z ≤ −0.31e^{−1/4} ≤ −0.24 ⇒ |e^z − 1| ≥ 1.24(Im z < 0 は共役対称)。
  よって |E| ≥ 0.22/5.4 ≥ 1/25。∎
- **D1/D2 branch(V_i = 1 − e^{∓z_i}、collar 上 |Re z_i| ≥ 7/8 — (ZF-1))**:
  |e^{∓z}| = e^{∓Re z} ≤ e^{−7/8} = 0.41686…([GC4A3BR1-02] — 丸めは厳密値で)
  ⇒ **|V_i| ∈ [1 − e^{−7/8}, 1 + e^{−7/8}] ⊆ [0.58, 1.42]**。∎
- **log 微分の bound**: E′(z) = (e^z(z−1) + 1)/z² は B** 上 |E′| ≤ 600
  (|z| ≥ 1/2: ≤ (22.8·6.4 + 1)·4 ≤ 600、|z| < 1/2: 級数で ≤ 0.75)⇒
  **|E′/E| ≤ 600·25 = 1.5×10⁴**。D1/D2: |V′/V| = |e^{∓z}/(1 − e^{∓z})| ≤
  e^{−7/8}/(1 − e^{−7/8}) = 0.7148… ≤ 0.72([GC4A3BR1-02] — 0.42/0.58 =
  0.724 では出ないため厳密値で評価)。(数値診断: B** 格子 801² で実測 |E| ∈ [0.19, 7.0]、
  |E′/E| ≤ 0.9 — 主張は証明可能な安全側。診断であり証明の代替ではない。)

**(D10-2) reduced 多項式の bound**: zf_witness invariant (i)(実部距離
≥ ρ/13)と r_S ≤ ρ/26 により、collar 点 w と各 reduced 零点 ζ は
|w − ζ| ≥ |Re w − Re ζ| ≥ ρ/13 − ρ/26 = **ρ/26**。よって
  |(log(P̃₁/P̃₂))′(w)| ≤ Σ_{ζ ∈ zeros(P̃₁)∪zeros(P̃₂)} 1/|w − ζ| ≤ 4·26/ρ
  = **104/ρ**
(零点は計 ≤ 4 — (ZF 前提)。P̃ の値そのものの両側 bound は本 packet では
不要 — u′ 経由(D10-3)のため。)

**(D10-3) u′ の明示 bound と Cauchy 10 階([設計注] |u| の bound は log の
分枝・偏角定数を要するため使わない — u′ は分枝に依らない)**: A.2a の分解
  u′ = (log(P̃₁/P̃₂))′ + (V₁′/V₁ − V₂′/V₂)·(z の連鎖) + (r₁ − r₂)′
において、d/dt log V_i = (E′/E または V′/V)(z_i)·z_i′(t)、collar 上
|z_i′| ≤ Λ_{i,k} + 1((ZF-1) の drift 計算と |η̃_i″| ≤ 1/16、|y| ≤ r_S ≤ 1)。
(r₁ − r₂)′ は affine: (r₁ − r₂)′(w) = δa·w + δb、係数
(δa, δb) は cell record の r 係数から **exact 減算**で得る([GC4A3BR1-03] —
未定義入力の解消)。T_C := sup_{w ∈ collar(S, r_S)} |w|(zf_witness の S・r_S
から計算可能な検証値)として
  **M_r′ := |δa|·T_C + |δb|**(検証式付きの型 — 自由文でない)。
branch は **pair ごとに独立**([GC4A3BR1-04])なので、pair i の branch_i ∈
{D1, D2, D3} に応じ M_{logV,i}′ := 1.5×10⁴(D3)/ 0.72(D1/D2)。合成:
  **M₁ := 104/ρ + Σ_{i=1,2} M_{logV,i}′·(Λ_{i,k} + 1) + M_r′**
(旧式の 1.5×10⁴(Λ₁+Λ₂+2) は D3/D3 の worst case — per-branch 式が正)。
が collar(S, r_S) 上の |u′| の上界。t ∈ S に対し D̄(t, r_S) ⊆ collar なので
Cauchy 積分により
  **M₁₀ := sup_S |u^{(10)}| = sup_S |(u′)⁽⁹⁾| ≤ 9!·M₁·r_S^{−9}**。
v := u − T₂u は v⁽¹⁰⁾ = u⁽¹⁰⁾(T₂ は二次)なので同じ上界。∎

**(D10-4) scale cap と正規化剰余([GC4A3BR1-01] で λ の向きを訂正、
[GC4A3BR1-05] で適用域を契約化)**: A.2b は y = λ(t − t₀)・𝒥_n = v⁽ⁿ⁾/λⁿ と
定義する(λ は周波数次元 — 長さの逆)ので、正規化座標の単位球 |y| ≤ θ に
対応する t-半径は θ/λ。外挿半径を
  **ℓ_ext := min(r_S/2, 1/λ)**(λ = §8.6 (N-0) の global λ。**前提: (N-0)
  の merge/prune 後 r ≥ 2** — r ≤ 1 は低 arity/exact exit で本 packet の
  適用外(λ 未定義))
に cap する。**適用域の契約**: t₀ := center(S)(実数)、外挿点は **実軸上**
x ∈ ℝ、|x − t₀| ≤ θ·ℓ_ext(θ ∈ (0, 1])。ℓ_ext ≤ r_S/2 ≤ ρ/52 < |S|/2 =
ρ/26 なので **Taylor 線分 [t₀ − θℓ_ext, t₀ + θℓ_ext] ⊂ S** — M₁₀ =
sup_S|u⁽¹⁰⁾| の適用域と整合(複素外挿は非主張 — WE₉ が必要とすれば collar
全体の 10 階 bound は同じ Cauchy で r_S/2-collar 上に出るが、契約は実軸に
限定する)。9 次 Taylor 剰余:
  |R₉(x)| ≤ M₁₀·(θℓ_ext)¹⁰/10! ≤ (9!·M₁/r_S⁹)·(θ·r_S/2)¹⁰/10!
  = **(M₁·r_S/10240)·θ¹⁰ =: R̂(θ)**
— **θ¹⁰ 減衰の正規化剰余 bound**(WE₉ は θ を小さく取って JF₉ の jet 床に
勝たせる — その不等式自体は A.4 の義務)。ℓ_ext ≤ 1/λ の cap により外挿点の
正規化座標は |y| = λ|x − t₀| ≤ θ ≤ 1 — 𝒥_n との整合。∎

**(D10-5) 出力契約(型付き — fail-closed)**: A.4 が消費する interface:
  `d10_witness-v1 := (cell_id, zf_witness 参照,
   **branch_1, branch_2 ∈ {D1, D2, D3}(pair ごとに独立 — [GC4A3BR1-04])**,
   pair 別 unit 両側 bound((D10-1) の表値 × 2), (δa, δb)(r 係数の exact
   減算), T_C, M_r′ = |δa|T_C + |δb|, M₁(per-branch 式),
   M₁₀ ≤ 9!·M₁·r_S^{−9}, **ℓ_ext = min(r_S/2, 1/λ)**, t₀ = center(S),
   R̂(θ) = (M₁·r_S/10240)·θ¹⁰, 適用域 flag(実軸・線分 ⊂ S))`
— 欠落 = record 生成禁止。divisor_record・zf_witness と同じ cell 粒度。
**versioned 消費**: A.4(WE₉)の消費条件は d10_witness-v1 を指名して結合する
(A.4 起草時に消費契約を versioned で宣言 — 本 packet は供給側のみ)。

**scope(非主張)**: WE₉ の外挿不等式本体(A.4)、γ・kernel 指数(A.5/A.6/
GC-5)、u の値の bound(分枝定数 — A.5 bootstrap の義務と同配置)、人間に
よる査読は未実施。

### 8.13 GC-4A.4 PBK22-WE9(局所窓外挿 — **accepted、R-GC4A4 R2 PASS、fixed SHA `9f1a18d`**。非 blocking 注: (WE-3) の g = |1+H|/|H| は §8.3 正規定義 |1+H|/max(1,|H|) の上界表現 — 結論不変)

**目的**: 深平坦 (c-i)(§8.3 (F2²-3))で、JF₉ target(consult #9 受理形 —
「v ≡ 0(二次比枝)または max_{3≤n≤9−d₀}|v⁽ⁿ⁾(t₀)|/(κλⁿ) ≥ c_J」、床は
A.2b/A.2c、claim 域は GCRouteRecord-v4([R-GC4A5A0 R3-01] で v3 から置換 — §8.14))と d10_witness-v1(§8.12)を消費し、
**局所窓外挿の不等式群**を明示定数で閉じる。**純 consumer** — 新しい床・
collar 解析は含まない。分岐合成・γ 確定は A.5/A.6 の義務。

**(WE-0) 前提と記号**: cell(A.0/A.1)・(c-i)(σ := sup_{J_k}|1 + H| <
c₁ρ⁹、(a) 否により J_k 上 |H| ∈ [e^{−1}, e])・zf_witness(S、r_S)・
d10_witness-v1(t₀ = center(S)、ℓ_ext = min(r_S/2, 1/λ)、R̂(θ))・
GCRouteRecord-v4 全 verified([R-GC4A5A0 R3-01] で v3 から置換 — v4 = §8.14。A.2c の claim 域は v3 部分で不変)。A.2a より J_k 上
u = Log(−H) は principal で **|u| ≤ 2|1 + H| ≤ 2σ**。u = p + v(p = T₂u)。

**(WE-1) Chebyshev 係数補題(初等・自己完結)**: q を deg ≤ 9 の多項式、
sup_{[−1,1]}|q| ≤ M とする。q = Σ_{k≤9} c_k T_k(Chebyshev 展開 — 係数は
c_k = (2/π)∫₀^π q(cos φ)cos(kφ)dφ(k ≥ 1)、c₀ は 1/π)で |c_k| ≤ 2M。
T_k の単項係数の絶対値和は
  ‖T_k‖₁ = 1, 1, 3, 7, 17, 41, 99, 239, 577, 1393(k = 0..9、直接検算可能、
  Σ_{k≤9} ‖T_k‖₁ = 2378)
なので、q の単項係数 a_j は |a_j| ≤ 2M·2378 ≤ **C₉·M、C₉ := 4756**。
半径 r・**任意中心 c** の実区間 [c − r, c + r] へは y = (x − c)/r の置換で
**|a_n|·rⁿ ≤ C₉·sup_{|x−c|≤r}|q|**([GC4A4R1-02] — a_n は **(x − c)ⁿ 中心
Taylor 係数**。通常の単項係数ではない)。deg ≤ 2 版は
**C₂ := 2(1 + 1 + 3) = 10**。∎

**(WE-2) κ 上界(深平坦 ⇒ 定量的 near-QR — v ≢ 0 枝)**: JF₉ target の
v ≢ 0 枝で、ある n ∈ [3, 9 − d₀] が |v⁽ⁿ⁾(t₀)| ≥ c_J·κ·λⁿ。u の t₀ での
Taylor 係数は次数 3..9 で v のそれと一致(p = T₂u は次数 ≤ 2)。半径
r := θ·ℓ_ext(θ ∈ (0, 1]、Taylor 線分 ⊂ S — d10 の適用域契約)の実区間で
(WE-1) を T⁹u = u − R₉ に適用:
  (c_J κ λⁿ/n!)·rⁿ = |a_n|rⁿ ≤ C₉·sup_{ball}|T⁹u| ≤ C₉·(2σ + R̂(θ))。
λr ≤ λℓ_ext ≤ 1 より (λr)ⁿ/n! ≥ (λr)⁹/9!。整理して **∀θ ∈ (0, 1]:
  κ ≤ κ_WE(θ; σ) := 9!·C₉·(2σ + R̂(θ)) / (c_J·(λθℓ_ext)⁹)**
— 深平坦度 σ が κ(QR locus からの横断残差)を上から抑える = **配置は
定量的に二次比枝近傍**。θ の最適化・near-QR 合成は A.5/A.6 の義務(menu
規約 — (F2²-3) の c₁ ceiling と同配置)。∎

**(WE-3) 二次比枝の kernel 不等式(v ≡ 0 枝)**: u = p(deg ≤ 2)とする。
**分枝接続条件(A.5 供給 — 型付き消費)**: u = p が I_k 全体で有効
(bootstrap witness)。**展開中心は c_k := center(J_k)**([GC4A4R1-01] —
t₀ = center(S) は一般に center(J_k) でないため、WE-3 は t₀ を使わない。
p は大域二次式なので任意中心の Taylor 展開が exact)。J_k = [c_k − ρ/2,
c_k + ρ/2] 上 |p| ≤ 2σ に (WE-1) の C₂ 版(中心 c_k・半径 ρ/2):
|b_j|(ρ/2)^j ≤ 10·2σ = 20σ(b_j は (x − c_k)ʲ 中心係数、j = 0, 1, 2)。
I_k 上 |x − c_k| ≤ 1 なので
  sup_{I_k}|p| ≤ Σ_j 20σ·(2/ρ)^j ≤ 140σρ⁻²(ρ ≤ 1)。
(c-i) では σ < c₁ρ⁹ ≤ 10⁻²ρ⁹ なので sup_{I_k}|p| ≤ 1.4ρ⁷ ≤ 1.4、
|1 − e^p| ≤ |p|e^{|p|} ≤ 4.1·140σρ⁻²、|H| = e^{Re p} ≥ e^{−1.4} ⇒
  g = |1 + H|/|H| ≤ e^{1.4}·574σρ⁻² ≤ 2400σρ⁻²(I_k 上)。
‖g‖_{J_k} ≥ σ/e((c-i) の argmax 点 — (F2²-3) と同計算)と合わせ
  **‖g‖_{I_k} ≤ 2400σρ⁻² ≤ 2400e·ρ⁻²·‖g‖_{J_k} ≤ 6600·ρ⁻²·‖g‖_{J_k}**
— 二次比枝の kernel 指数は **2**(ρ⁻⁹ 予算に対し余裕)。∎

**(WE-4) 出力契約(型付き — fail-closed)**: A.5/A.6 が消費する interface:
  `we9_witness-v1 := (cell_id, d10_witness-v1 参照, GCRouteRecord-v4 参照([R-GC4A5A0 R3-01] で v3 から置換),
   **d₀ = ord_{t₀}D(divisor_record 参照 — (ZF-3) の規約どおり S 中心 t₀ で
   exact に読み直した値。gcd transition 後は current rank の record を指名)**
   ([GC4A4R1-03]),
   branch flag(v ≡ 0 / v ≢ 0 — JF₉ target の二分岐),
   v ≢ 0 ⇒ κ_WE(θ; σ) の式(θ は自由パラメタ — A.5/A.6 の menu),
   v ≡ 0 ⇒ kernel 定数 6600ρ⁻²(分枝接続 witness を A.5 から要求 —
   欠落時は record 生成禁止))`
— divisor_record・zf_witness・d10_witness と同じ cell 粒度。

**scope(非主張)**: near-QR(κ ≤ κ_WE)からの kernel 合成・θ menu・
γ 確定(A.5/A.6)、分枝接続(A.5)、床 c_J の供給(A.2b/A.2c — 消費のみ)、
人間による査読は未実施。

**§8.13 追記(2026-08-19、[R-GC4A5A0 R2-01][R3-01])**: WE-0/WE-4 の record
参照は **GCRouteRecord-v4**(§8.14 — v3 不変 + JF₉ 分岐 flag + flag = v≡0 の
とき qr_global_witness required)へ**本文置換済み**(R2 の宣言のみの追記では
consumer 型が閉じないという R3 指摘に従い、reviewer 明示指示による accepted
本文中の参照 2 箇所の置換を実施 — inline marker と版履歴 v0.28.9 に監査痕跡。
数学的内容は不変: v4 は v3 の versioned 拡張で、WE-2(v ≢ 0 枝)の消費内容は
不変、WE-3(v ≡ 0 枝)は v4 の qr_global_witness を分枝接続条件として消費)。

### 8.14 GC-4A.5a0 PBK22-QRG(exact QR の大域化 — **accepted、R-GC4A5A0 R4 PASS、fixed SHA `68d114a`**)

**目的**: JF₉ target の **v ≡ 0 枝**(二次比枝)を大域化し、WE-3(§8.13)の
分枝接続条件を**無条件で**供給する(consult #14 の A.5 再分解 — 最軽量の
base face を先に閉じる)。

**(QRG-1) 恒等定理による大域化([GC4A5A0R1-01] — 成立域は実区間)**:
A.2a が supplies するのは**実区間 W 上**の v := u − T₂u ≡ 0(JF₉ target の
第一枝 — 複素 collar 上の主張は仮定しない)。p := T₂u(二次)とおくと
W 上 u = p、すなわち −H = e^p、すなわち
  **Φ_p := B₁ + e^p B₂ = 0 が実区間 W の各点で成立**。
B₁、B₂、e^p はいずれも entire(B_i = 有限指数和 × 多項式構造 — A.0/A.1 の
cell データ、p は二次多項式)なので Φ_p も entire。W は非退化実区間 =
**集積点を持つ零集合** ⟹ 恒等定理により **Φ_p ≡ 0 on ℂ**。∎

**(QRG-2) 帰結(大域二次比 witness)**: B₁ = −e^p B₂ が ℂ 上成立。
- **H = −e^p として大域延長**: B₂ の零点では B₁ も同時に零(恒等式)なので
  H = B₁/B₂ の特異点は除去可能 — **I_k 上 H は解析的で pole なし**、
  1 + H = 1 − e^p(**Log・分枝は一切不要** — WE-3 の「u = p が I_k 全体で
  有効」より強い形で分枝接続条件が充足)。
- **g の評価は WE-3 がそのまま適用可能**: sup_{J_k}|1 − e^p| = σ から
  C₂-Markov(中心 c_k = center(J_k))で ‖g‖_{I_k} ≤ 6600ρ⁻²‖g‖_{J_k} —
  **(c-i) の v ≡ 0 枝の kernel はこれで閉鎖**(chain・conditioning 不要 —
  consult #14「chain より先に閉じられる」)。

**(QRG-3) 出力契約(型付き — versioned schema、[GC4A5A0R1-02][03])**:
  `qr_global_witness := (cell_id,
   α 参照: **q_band_witness-v3 の (α₀, α₁, α₂) と同一オブジェクト参照**
   (raw 係数は p_k = α_k·λᵏ の導出値 — λ = §8.6 (N-0)。独立に値を持たない
   ので一致検証は参照同一性で閉じる),
   恒等式 ref: Φ_p ≡ 0((QRG-1) — §7.1 の identity ref 規約),
   **source 一致 field**: W 上 u = p の検証値(v ≡ 0 判定の source =
   JF₉ target 第一枝 + T₂u = p の定義的一致),
   **I_k 接続 field**: 1 + H = 1 − e^p が I_k 上恒等((QRG-2) の導出 ref —
   WE-3 の要求『u = p が I_k 全体で有効』を **Log/branch 不要の強い形**で
   充足する: WE-3 の証明が使うのは |1 − e^p| と |H| = e^{Re p} のみ))`
**schema 拡張**: `GCRouteRecord-v4 := GCRouteRecord-v3(不変)+
(JF₉ 分岐 flag; flag = v≡0 のとき qr_global_witness を **required field**)`
— v3 は in-place 変更しない(versioned 拡張規約)。v4 で flag = v≡0 かつ
qr_global_witness 欠落 = **record 生成禁止(closed-world fail-closed)**。
WE-3 の消費は v4 record を指名する。cell 粒度。

**scope(非主張)**: v ≢ 0 枝(A.5a COND9)、chain・ledger(A.5c)、
restart(A.5b)、人間による査読は未実施。

### 8.15 GC-4A.5a PBK22-COND9(projective one-hop conditioning — **定理 draft 撤回**(R-GC4A5A R1 blocking 7 + consult #15)。(C9-1)(C9-2) の初等評価のみ存置、(C9-3)〜(C9-5) は**失敗した候補経路の記録**(効力なし)。再設計 = PTN-SPEC + BORD-22/PTN-22 — 下記追記)

**目的**: consult #14 の主エンジン — **一 hop の projective conditioning**
  **(C9) ‖g‖_W ≤ B_C·(L_C/s)⁹·‖g‖_S**
(g := |1 + H|/max(1, |H|)、H = reduced ratio(§8.3 (F2²-4) — P̃₁, P̃₂ 互いに
素)、S = [t_c − s/2, t_c + s/2] ⊂ W(長さ L_C ≤ 1、W ⊂ cell 窓)、B_C は
chart 定数、s ∈ (0, L_C/2])を確立する。A.5c(CHAIN)がこれを反復消費する。
係数への線形性より **σ-方向の一様性は自動**(g は config の scalar 倍で
不変)— 危険は指数側のみ(§9 COND9-PROBE: slope ≈ 1 ≪ 9、反証材料)。

**(C9-1) g の三分法(初等)**: 任意の t で
  |H(t)| ≥ 2 ⇒ g(t) ≥ 1 − 1/|H| ≥ 1/2、
  |H(t)| ≤ 1/2 ⇒ g(t) = |1 + H| ≥ 1/2、
  |H(t)| ∈ (1/2, 2) ⇒ g(t) = |1 + H|/max(1, |H|) ∈ [|1+H|/2, |1+H|]。
よって **g < 1/2 の点では |H| ∈ (1/2, 2) かつ g ≍ |1 + H|(factor 2)**。
また常に g ≤ 2。H の pole(P̃₂ 零点)・零点(P̃₁ 零点)では g = 1 —
g は (t, config) の**連続関数**(reduced H は meromorphic、g は H = 0, ∞ を
通して連続延長 — 互いに素 + (ZF-1) の V 非零により分母消滅は H = ∞ のみ)。

**(C9-2) 自明 case**: sup_S g ≥ 1/2 なら ‖g‖_W ≤ 2 ≤ 4·‖g‖_S ≤
B_C(L_C/s)⁹‖g‖_S(B_C ≥ 4)✓。以下 sup_S g < 1/2 とする — S 上
|H| ∈ (1/2, 2)、g ≍ |1 + H|、u = Log(−H) が S 上 principal で |u| ≤ 2·sup_S g
(A.2a と同計算)。

**(C9-3) 列コンパクト性の骨格(BORD-3/TN-3 と同型)**: (C9) の否定 —
配置列 θ_n(compact chart 箱、‖·‖ 正規化)、scale s_n、比
Q_n := ‖g_n‖_S/((s_n/L_C)⁹‖g_n‖_W) → 0 — を取り、部分列で θ_n → θ*、
s_n → s* ∈ [0, L_C/2] とする。
- **(C9-3a) 固定 scale(s* > 0)**: (t, θ) ↦ g は compact 上一様連続なので
  g_n → g_* 一様。Q_n → 0 と ‖g_n‖_W ≤ 2 から ‖g_*‖_{S*} = 0、すなわち
  S* 上 1 + H_* ≡ 0。H_* は meromorphic なので**恒等定理により W 全体で
  H_* ≡ −1**、よって g_* ≡ 0 on W。このとき ‖g_n‖_W → 0 なので比の分母も
  退化 — 正規化列 ĝ_n := g_n/‖g_n‖_W を **(C9-4) の blow-up** で処理する
  (H_* ≡ −1 の locus = p ≡ 0 ∧ v ≡ 0 の完全平坦面)。‖g_*‖_W > 0 の場合は
  Q_n → Q_* = ‖g_*‖_{S*}/((s*/L)⁹‖g_*‖_W) > 0(分子 > 0 — 前段)で矛盾 ✓。
- **(C9-3b) 縮小 scale(s* = 0)**: (C9-4) の jets 床が (s_n/L)⁹ の指数を
  ちょうど供給する — 以下。
**(C9-4) blow-up と ord ≤ 9 床(strata 被覆 — 全て accepted 資産の消費)**:
(C9-2) 後の flat 域では g ≍ |1 + H| = |F|/|B₂-reduced 相当|(F := 数え上げ
前の分子 — 1 + H は S 近傍で解析的、|H| ∈ (1/2, 2) により分母は
max(|B₁|, |B₂|) と factor 3 で同値)。1 + H = 1 − e^{p + v}(A.2a 分解)で、
両窓比較は **(p, v) の二成分**に分解される:
  - **p 成分(deg ≤ 2)**: C₂-Markov(§8.13 (WE-1)、中心 t_c・半径 s/2)で
    |p 係数|(s/2)^k ≤ 20·sup_S|u| ⇒ sup_W|p| ≤ C_p·(L_C/s)²·sup_S|u|。
  - **v 成分**: JF₉ target の二分岐(GCRouteRecord-v4):
    (i) **v ≡ 0**: A.5a0 の大域恒等式 — v 寄与なし。
    (ii) **v ≢ 0**: S 中心の jets 3..9−d₀ は上に C₉-Markov(≤ C₉(2 sup_S|u|
    + R̂)/rⁿ)、下に A.2c 床(max ≥ c_Jκλⁿ)で挟まれ、v の W 上の値は
    **有限次元極限族の norm 比較**で評価する: 正規化列 v̂_n :=
    v_n/‖v_n‖_{C⁰(W)} の極限は、A.2b atlas の chart 極限族(plain 4 class /
    confluent / Z/G / QR-collapse)に属し、その **S-消滅次数は ≤ 9**:
      plain 4 class = GC-1 W_c(4)(ord ≤ 9、任意中心)/
      2 指数 confluent = §8.7 W_CONFL(2,2)(≤ 6)・混合消去(≤ 8)/
      1 指数 collapse = Π₄(≤ 4)/ Z/G = §8.8 ZG-NF の床 /
      exact QR face = (i) へ retract(A.5a0)。
    S-消滅次数 ≤ 9 の非零極限は sup_S ≥ c·(s/L)⁹·sup_W を満たす(deg ≤ 9
    Taylor 主部 + Markov — §8.13 (WE-1) の逆向き適用、剰余は d10 の R̂ 型)
    ⇒ 極限族の一様定数 c_* > 0(compact 上の下半連続 inf — TN-3 の
    (B3-4)→(T1-2) と同じ論理)⇒ 十分大きい n で
    **sup_S|v_n| ≥ (c_*/2)(s_n/L)⁹ sup_W|v_n|**。
  - **合成**: sup_W|u| ≤ sup_W|p| + sup_W|v| ≤ C_p(L/s)²·sup_S|u| +
    (2/c_*)(L/s)⁹·sup_S|v| ≤ B′·(L/s)⁹·sup_S|u|(sup_S|v| ≤ sup_S|u| +
    sup_S|p| ≤ (1 + 2C₂·10)sup_S|u| — S 上の p 係数評価から)。
  - **u → g の変換**: flat 域では g ≍ |1 − e^u| ≍ |u|(|u| ≤ 1/2 圏 —
    W 上 |u| が 1/2 を超える場合はその点で g ≥ c₀(初等下界)となり
    (C9-2) 型の自明化で吸収)。∎(骨格 — chart 別定数の勘定は (C9-5))
**(C9-5) chart 別定数と fail-closed**: (C9-4)(ii) の極限族所属・床消費は
GCRouteRecord-v4 の verified witness 群(q_band_witness-v3・zf・d10・
qr_global(分岐時))を要求する — 欠落 = record 生成禁止。B_C は
  B_C := max(4, B′·(u→g 変換定数)²)
の chart 定数(有効値は非主張 — 存在のみ)。出力契約:
  `cond9_witness := (cell_id, we9_witness-v1 参照, hop 幾何(t_c, s, W),
   B_C ref, (C9-2)/(C9-4) の分岐 flag)` — cell 粒度、A.5c が反復消費。

**scope(非主張)**: B_C の有効値、hop の反復・ledger(A.5c)、restart
(A.5b)、c ≥ 4 一般(GC-5)、人間による査読は未実施。

**§8.15 追記(2026-08-19 — 定理 draft の撤回と再設計、consult #15)**:
R-GC4A5A R1(blocking 7)により (C9-3)〜(C9-5) の証明経路は**成立しない**
(gcd 遷移で reduced g の config 連続性が偽 — 反例 B₁ = t, B₂ = t + ε の
inner bubble [ξ : ξ+1]/ metadata compactness の流用 / Taylor 剰余の W-norm
流用 = consult #14 の棄却した罠の移転 / W 上 branch 未定義)。consult #15
(Sol)の裁定:
- **必要資産は plain TN-4 でなく PTN-22**(分母込み projective/weighted
  Remez 比較 — ‖(B₁+B₂)/max(|B₁|,|B₂|)‖ の二窓比較)。
- **full FR4 の前倒しは不要** — T3 = 2|2 専用の **BORD-22**(2|2 限定
  border 分類: exact merge/support drop・child confluence・二層 blow-up・
  係数退化・QR transverse blow-up・gcd inner bubble・projective 分母)を
  最小 packet として先行し、その系として PTN-22。T3 閉包が他 topology を
  要求した時点でのみ full BORD-4/TN-4 へ昇格。
- **gcd 遷移は raw projective pair (B₁, B₂) で扱う**(gcd を取らない —
  共通零点は最初の非零 jet pair [a_k : b_k] の projective 値 + outer/inner
  chart 被覆。reduced g の大域連続関数化は放棄)。
- **COND9 は「PTN-22 を入力とすれば従う」reduction/interface packet まで
  しか受理対象にならない** — BORD-22/PTN-22 は A.5a の **blocking
  obligation**(GC-5 側に置いても A.5 は受理まで open のまま — 「送り」で
  resolved 化しない)。
- リスク: 現 C9-3〜5 経路 = 赤(死)/ COND9 定理自体 = 黄〜橙(反例なし)/
  PTN-22 = 橙。見積り: 2|2 限定で 3–4 proof packet・6–12 round、full FR4 は
  8–10 packet・20+ round。
- **no-go 判定基準の明文化**: exponent > 9 の bubble、または exponent 9 でも
  定数が 0 へ落ちる列が出れば PBK22 の明確な no-go 信号。

### 8.16 GC-4A.5a1 PBK22-PTN-SPEC(BORD-22/PTN-22 interface — **accepted、R-GC4A5A1 R4 PASS、fixed SHA `5d7400a`**)

**目的**: consult #15 の再設計に基づき、A.5a の blocking obligation である
BORD-22(GC-5-T2)/ PTN-22(GC-5-T3)の **interface 型を proof claim なしで
固定**する。両 packet と COND9 reduction(A.5a 本体)はこの型のみを消費する。
本 packet は**いかなる不等式・分類の成立も主張しない** — 型・witness 契約・
statement 登録のみ。

**(PS-1) 対象 pair(raw projective 処理 — gcd 大域連続化の放棄)
[R-GC4A5A1 R1-01]**: 型は **2 層**とする — 一次対象は cell 局所の raw
analytic pair **𝐁 := (B₁, B₂)**(§8.3 (F2²-1) の記号のまま —
B_i = P_iV_ie^{r_i}、**未約分**)、二次対象は divisor_record(§8.3 (F2²-4))
経由の reduced pair **𝐁̃ := (P̃₁V₁e^{r₁}, P̃₂V₂e^{r₂})**(P̃₁, P̃₂ 互いに素)。
weighted ratio g := |B₁ + B₂|/max(|B₁|, |B₂|)((F2²-2) と同一)は**共通
scalar gauge 不変**(𝐁 → (cΨB₁, cΨB₂)、c ∈ ℂ*、Ψ 非零解析)であり、
(F2²-4) の exact 相殺により **g(𝐁) = g(𝐁̃)**。(PTN-22) の比較対象は g
(gauge 不変量)、BORD-22 の正規化・分類対象は **𝐁̃ の common gauge
quotient**。reduced ratio H = B̃₁/B̃₂ を **config 大域の連続関数として扱わ
ない**(R-GC4A5A R1 反例: B₁ = t, B₂ = t + ε の inner bubble [ξ : ξ+1])。

**(PS-2) stratum record(divisor/gcd 層別の witness 化)**:
  `stratum_record := (cell_id, divisor_record 参照(§8.3 (F2²-4)),
   d₀ := ord_{t₀}D(divisor_record から exact — **未約分 pair 𝐁 の共通因子
   D の消滅次数**。A.2a の予算 N = 9 − d₀・A.3a (ZF-3) の読み直しと
   **同一オブジェクト** [R-GC4A5A1 R1-01]),
   𝐁̃ の近接共通零点ごとの消滅次数対 (ord B̃₁, ord B̃₂)(退化列で発生する
   **reduced pair の共通零点 — D の零点とは別物**),
   gcd-jump provenance(外側 config との次数差))`
— fail-closed: field 欠落 = record 生成禁止(R-GC4A5A R1 finding 6 の d₀
interface 不一致の解消枠)。

**(PS-3) t3 witness(2|2 topology の型)[R-GC4A5A1 R1-03]**:
  `t3_witness := (cell_id, SPLIT4 分割 witness(GC-2 — 4 原子の 2|2 pairing),
   **D-PBK-22 record 参照**(GC-3 §7.3 の required keys 完全列挙 —
   **active_children_nonzero**(消費条件: 両 child C_i ≢ 0 — 不成立なら
   zero-pruning 継承で redispatch、t3_witness 生成禁止 [R-GC4A5A1 R2-01])、
   certificate_ref(C₁)/certificate_ref(C₂)(w=2 variant)、
   nonconstant(q_{C₁} − q_{C₂})、collision-scale witness、η_dw witness、
   補題 G window witness — を **identity ref で消費**。自由 flag での代替
   禁止), pairing margin(GC-4C.0 dispatch 表参照))`
— BORD-22 の分類対象は**この witness が指す 2|2 限定族のみ**(他 topology =
scope 外。T3 閉包が他 topology を要求した時点で full BORD-4/TN-4 へ昇格 —
consult #15)。

**(PS-4) window contract(窓幾何の同一性 + zf 条件 — 型必須)
[R-GC4A5A1 R1-02]**:
  `window_contract := (W(cell 窓、|W| = L_C ≤ 1), S = [t_c − s/2, t_c + s/2]
   ⊂ W, s ∈ (0, L_C/2],
   zf_scope := (zf_witness 参照(A.3a (ZF-3) — 保証域は **S と
   collar(S, r_S) のみ**), **W_zf 被覆 witness**(W ∖ collar(S, r_S) 上の
   reduced 零点・V 零点の排除、または当該零点近傍の (PS-5) chart への
   routing 済み証明 — **A.3a は供給しない**。供給は BORD-22/A.5b の証明
   義務であり本 packet は型のみ)),
   we9 同一性: we9_witness-v1 参照(§8.13)+ d10_witness-v1 参照(§8.12)
   — source 窓 S の**同一オブジェクト参照**、関係 flag ∈ {identical,
   contained, disjoint-forbidden},
   λ(A.2b chart scale、y = λ(t − t₀)— 同一オブジェクト参照)と
   ℓ_ext = min(r_S/2, 1/λ)(§8.12 — 同一オブジェクト参照)の整合 field)`
— **zf/stratum 条件は省略不能**(設計根拠: R-GC4A5A R1 finding 5・
consult #15。数値裏付けは §9 BORD22-PROBE — **診断ポインタ、結果の正本は
§9**であり本節は再記述しない [R-GC4A5A1 R1-06])。W_zf 被覆 field の欠落 =
witness 不成立(fail-closed)。物理 scale s と chart scale λ の換算は record
内で完結させる(暗黙換算の禁止 — R-GC4A5A R1 finding 6)。

**(PS-5) projective common-zero 拡張**: 𝐁 の共通零点 t₀(P̃ 互いに素でも
V/e^r 込み pair の近接零は退化列で発生し得る)では
k := min(ord_{t₀}B₁, ord_{t₀}B₂)、projective 値 = 最初の非零 jet 対
[a_k : b_k]。被覆は **outer chart(|t − t₀| ≥ δ)+ inner chart
(t − t₀ = δξ、ξ compact)の 2 枚** — chart 間で連続極限の一致は**要求
しない**。要求は「任意の退化列が有限枚の outer/inner chart のどれかに入る」
(被覆完備性 — BORD-22 の証明義務)。

**(PS-6) exact QR exit**: JF₉ 分岐 flag(GCRouteRecord-v4)= v ≡ 0 の場合、
二窓比較に入る前に A.5a0 QRG(§8.14)へ retract — qr_global_witness 必須
(fail-closed)。PTN-22 の対象は v ≢ 0 枝のみ — **この排他は (PS-9) の
discriminated union が型強制する** [R-GC4A5A1 R1-04]。

**(PS-7) (PTN-22) statement の登録(証明なし)**:
  **(PTN-22) ‖g‖_W ≤ C₂₂ · (L_C/s)⁹ · ‖g‖_S**
(g は (PS-1)、窓と条件は (PS-4)、C₂₂ は chart 定数 — 有効値非主張・存在
のみ、指数 9 = D_W(4) 予算)。**本 packet はこの不等式を主張しない** — 型の
固定と statement の登録のみ。証明は BORD-22(先行)の系として行う
(consult #15 の順序)。

**(PS-8) BORD-22 coverage checklist(分類義務の正本化 — 証明なし)**:
BORD-22 は少なくとも次を chart 被覆に含む: ① exact merge/support drop
② child pair の confluence(片側・両側)③ root scale/child scale の二層
blow-up ④ 係数退化 ⑤ exact QR locus への transverse blow-up ⑥ gcd inner
bubble((PS-5))⑦ projective 分母の一様処理。§8.15 追記(consult #15)の
checklist を本 (PS-8) が正本化する。

**(PS-9) 出力契約(discriminated union)[R-GC4A5A1 R1-04][R1-05]
[R2-02][R3-01]**:
  `ptn22_witness-v1 := valid | nogo`(ちょうど一方 — closed-world)。
  **相互排他は branch constructor で型表現する**: valid の scan field は
  checked_clear constructor 専用、nogo の scan field は detected constructor
  専用 — detected を持つ record を valid として構成することは**型上不可能**
(prose 制約でなく constructor 分離 [R-GC4A5A1 R3-01]):
  - `valid := (cell_id, stratum_record, t3_witness, window_contract,
     JF₉ 分岐 flag = **v ≢ 0 必須**(GCRouteRecord-v4 参照 — v ≡ 0 では
     valid の生成を**禁止**し、(PS-6) の retract 先 qr_global_witness
     (§8.14)の ref を消費側が代わりに要求する), C₂₂ ref,
     scan = **checked_clear(evidence ref)**(no-go 検査済み・検出なしの
     evidence — この constructor 以外は型に存在しない。未検査 = scan field
     を構成できない = valid 生成禁止))`
  - `nogo := (cell_id, scan = **detected(evidence ref)**(この constructor
     以外は型に存在しない — evidence = exponent > 9 bubble の族 witness /
     定数 → 0 列の witness(§8.15 追記の判定基準と同一物)))`
  **消費規則**: COND9 reduction(A.5a)・A.5c が消費できるのは **valid
  のみ** — nogo の証明経路での消費は禁止し、§4 の go/no-go 判定へ送付する。
  fail-closed: 未検証 field の欠落 = witness 不成立。

**scope(非主張)**: (PTN-22) の証明、BORD-22 の分類・floor・被覆完備性の
証明、C₂₂ の有効値、COND9 reduction 本体、A.5b/A.5c/A.6、人間による査読は
未実施。

**§8.16 追記(2026-08-22 — BORD-22 骨格、consult #16)**: Sol 裁定
(`sol-bord22-consult.md`)の設計記録:
- **二段正規化**: 単一 λ_n 𝐁̃_n では QR 極限 (H, −H) で分子が消えるため不十分。
  gauge section U_n(FR と同じ strong-continuous unitary — PS-1 の一般解析
  gauge は g には無害だが Fock 等長性を与えない)を先に固定し、
  **carrier 𝐂_n := ρ_n⁻¹U_n𝐁̃_n**(ρ_n = ‖·‖_⊕ = Hilbert 直和 norm — 成分別
  正規化は相対振幅を壊すため不採用)と **defect f_n := δ_n⁻¹(C₁,n + C₂,n)**
  の二段 frame に分ける。
- **分母処理は chart atlas の一軸**(付録でない): W_zf 上の carrier 床
  m_C ≤ max(|C₁|, |C₂|) ≤ M_C が projective 版で新たに必要な床。片側
  ℱ-strong 零 → outer chart [1:0]/[0:1](g → 1、生存成分の零点近傍のみ
  inner へ)/ 両側関数零 = frame compactness の失敗(起きない事が証明義務)
  / 一点共倒れ = common-zero bubble(最初の非零 jet pair + inner chart)。
- **step 0**: within-child は BORD-3 と同じ merge/prune 反復。**cross-child
  は合算禁止** — exact exponent 一致は matching(0/1/2 本)として記録し、
  matched 項の係数相殺(全相殺 = exact QR / 部分相殺 = lower-support face)
  のみ扱う。child 恒等零 = active_children_nonzero 失敗 → redispatch。
- **rate atlas**: root scale s₀ + child scales s₁, s₂ の比を再帰 blow-up して
  有限列挙(個別関数形 s^α, e^{−1/s} の列挙はしない)。真正 crux = root も
  合流する場合の iterated divided-difference/SVD frame(span{Q_ℓ e^q},
  deg Q_ℓ ≤ 9)。A.2b の 21 chart は metadata/jet-floor atlas であり
  Fock-strong frame・carrier 床は未供給 — 流用不可。
- **床の主張形**: moving-center 二段 statement。projective order
  ν_ζ = ord_ζ(F) − min(ord_ζC₁, ord_ζC₂) **≤ 9(予算)** — D_W*(4) = 8 は
  診断仮説のまま(sharp 化を critical path に入れない)。
- **W_zf の帰属分割**: BORD-22(T2a)= 静的有限被覆の証明
  (T2a R4 で「W ∖ Σ の被覆 + 移管領域 Σ の帰属排反」に精密化
  [R-T2A-R5-01] — Σ = 境界 margin、被覆は受け手 cell の義務)/
  A.5b = chain 上の選択の witness 化(被覆の再証明はしない)。A.3a の W 全域単純拡張は不採用
  (§9 BORD22-PROBE の無条件反例が否定)。
- **packet 分割**: T2a ATLAS(被覆完備性のみ)→ T2b FRAME → T2c FLOOR →
  T3 PTN-22 の 4 packet(consult #15 の見積から 1 本増)。最初の着工 =
  **T2a、受理条件は被覆完備性の一主張のみ**。
- **no-go 監視点**: 最危険 = **carrier 床 m_C の消失**(指数自体より)。
  次点 = QR transverse × common-zero bubble の同時退化(合成交差での
  defect Gram 潰れ)。追加 fixture 5 種(QR×BUBBLE / DOUBLE-BUBBLE /
  CARRIER-SWITCH / TWO-LEVEL-SVD / PROJECTIVE-FLOOR)— weighted ratio の
  横ばいだけでは床の定数崩壊を見逃すため、床そのものの傾きを測る。

### 8.17 GC-5-T2a BORD22-ATLAS(T3 = 2|2 有限 chart coverage — **accepted、R-T2A R9 PASS、fixed SHA `08c2d0e`**)

**目的**: BORD-22 の第一 packet(consult #16 の 4 分割)。主張は一つ:

**(AT) 被覆完備性**: 任意の admissible T3 列 {θ_n}(各 θ_n は §8.16 の
t3_witness(D-PBK-22 record 込み)と **window_geometry** を持つ配置)に
対し、ここで **window_geometry := (PS-4) window_contract から W_zf 被覆
witness field を除いた部分型**(W, S, s, zf_witness(S/collar 域),
we9/d10/λ/ℓ_ext 参照)— **W_zf 被覆は本 packet の出力であって入力に仮定
しない**(循環排除 [R-T2A-R4-01]: 完全な window_contract は
window_geometry + 本 packet の wzf_cover を合成して下流(T3/A.5c)が
構成する)。このとき、
部分列 {θ_{n_k}} が存在して次の**ちょうど一つ**が成立する:
  (i) **lower-rank exit** — step-0 で child 恒等零(active_children_nonzero
      失敗)または support rank ≤ 3(rank 3 = BORD-3 資産 / rank ≤ 2 = pair
      資産へ redispatch — GC-3 zero-pruning 継承)。
  (ii) **exact-QR exit** — cross-child 全 matched 項の係数相殺(§8.16
      (PS-6) へ retract)。
  (iii) **有限 pattern chart 族 𝒜₂₂ のある chart に入る** — chart 族 =
      {PL4, CF1, CF2, XC1, XC2, TR3, RTC, QRT, CZB}((AT-2) の決定 list が
      正本 — cross-child cluster 類 XC1/XC2・3 点類 TR3 を含む [R-T2A-02])。
frame 収束・limit span の解析・Gram・床は**非主張**(T2b/T2c の義務)。

**(AT-0) step-0 routing(constant-gauge 同値と matching の型
[R-T2A-01])**: 原子 occurrence は t3_witness の label a ∈ {11, 12, 21, 22}
(child i の第 j 原子)で固定する。指数の **constant-gauge 同値**:
q_a ≃ q_b :⟺ q_a − q_b ≡ γ_ab(定数)— 定数は係数側へ exact に移る
(c_b e^{q_b} = (c_b e^{γ_ab})e^{q_a})〔[R-T2ARD R3-02] reviewer 指示による
符号訂正 annotation(in-place、前例 [R-T3A2 R2-03]): q_a − q_b = γ_ab の
とき e^{q_b} = e^{−γ_ab} e^{q_a} なので正しくは **c_b e^{q_b} = (c_b
e^{−γ_ab}) e^{q_a}**、merge 値は **c_a + c_b e^{−γ_ab}**。以下の記述と
step0_record の exact 値は「代表原子 a₀ の指数へ移した係数の和 Σ_a c_a
e^{q_a − q_{a₀}}」という**同一の量**を指し、記号 γ の向きだけの誤記 —
§8.30 (AE-0) の terminal_ledger-v1 は γ_{a,a₀} := q_a − q_{a₀} と向きを
明示して同じ量を定義する〕。**within-child merge** は ≃ 同値類
ごとの係数の exact 合算 c_a + c_b e^{γ_ab}(訂正: e^{−γ_ab} — 上の
annotation)、prune は合算値 0 の類の消去 —
child 内原子数(≤ 2)を厳減させるので反復 ≤ 3 で安定 ✓。child ≡ 0(全類
prune)→ active_children_nonzero 失敗 → (i)。**cross-child matching**
(合算禁止 — consult #16): 安定化後、各 child 内の指数は ≃ 非同値なので
  M := {(a, b) : a ∈ child1, b ∈ child2, q_a ≃ q_b}
は**部分 matching**(μ := |M| ∈ {0, 1, 2} — well-defined ✓)。各 edge は
**係数 witness** (c_a, c_b, γ_ab) と相殺値 c_a + c_b e^{γ_ab}(exact)を
持つ〔[R-T2ARD R4-01] reviewer 指示による符号訂正 annotation(in-place、
[R-T2ARD R3-02] と同じ誤記): γ_ab = q_a − q_b の下で q_a 基準(代表元 =
child 1 側の原子 a)の相殺値は **c_a + c_b e^{−γ_ab}**(c_a e^{q_a} +
c_b e^{q_b} = (c_a + c_b e^{−γ_ab}) e^{q_a} — 例 γ = log 2、c_a = 1、
c_b = −2 で正しい値 0、旧記述では −3)。exact cancellation flag・exact-QR
判定(行 2)が参照する相殺値はこの正しい量であり、記号の向きの誤記は
判定の定義(「代表元へ移した係数の exact 和が 0」)を変えない〕。全 edge 相殺かつ M が両 child の全原子を被覆 → exact QR — この分岐は
(PS-6) の retract であり **exit record に qr_global_witness(§8.14)の
ref を必須で持つ**(欠落 = exit 不成立 — fail-closed)。部分相殺 = 分子の
lower-support face label。出力型:
`step0_record := (原子 label 集合, ≃ 類 + gauge 定数 γ_ab, 合算係数
(exact 値 ref), M と各 edge の係数 witness・相殺 flag, face label)`。
〔[R-T3A0 R7-01] reviewer 指示による追記(in-place、前例 [R-T2BII R1-02]
[R-T2C R7-01]): 合算係数 field の表現を明示する — **全類 ledger**: 反復
merge/prune の各段で合算値を持つ全類(prune で消去された類も (類 id,
child label, 合算値 0 exact, 元係数 ref) の entry として保持)を記録し、
**active 類集合**(合算値 ≠ 0 の生存類 — 上の「原子 label 集合」「≃ 類」
はこちら)と分離する。prune = active 類集合からの除去であって ledger からの
削除ではない。§8.24 の prune_record-v1・lower_rank_record-v1 はこの
ledger から導出される。〕

**(AT-1) rate 座標(4 点 cluster tree — child 割当と独立 [R-T2A-02])**:
安定化後の全原子対 (a, b)(within/cross の別を問わず ≤ 6 対)に
**pairwise collision scale**
  s_ab := d_w(q_a, q_b) = max(|ΔA_ab|^{1/2}, |ΔB_ab|)
(**§6 の d_w と同一物** [R-T2A-R2-01]。A = 指数の二次係数、B = 一次係数、
Δ は constant-gauge 除去後。D-PBK-22 collision-scale witness の
|ΔA| ≤ s_m², |ΔB| ≤ s_m は「s_m ≥ s_ab」と同値 — 型接続 ✓)を与える。
s_ab = 0 ⟺ q_a ≃ q_b であり、within-child は安定化済みで ≃ 非同値、
cross-child の ≃ は matching edge として (AT-0) が記録済みなので、
**未 matched 対の s_ab は正**。root 正規化 s₀ := max_{ab} s_ab とし、比
s_ab/s₀ ∈ [0, 1](compact — 分母正)の部分列極限を取り、極限 0 の cluster
内で再帰的に同じ正規化を繰り返す(各段で未確定比が厳減 → 有限深さ)。
階層 clustering により
**rooted cluster tree**(葉 = 原子 label、internal node = 分離 scale 水準、
全 internal node に scale を割当)が定まる。**child 割当(2|2 labeling)は
木と独立の葉 label** — 木が child 境界と揃う保証はない(例:
q₁₁ = 0, q₁₂ = δt, q₂₁ = δεt, q₂₂ = δ(1+ε)t では cross-child 対 {11,21},
{12,22} が細 scale δε で cluster し、child 内距離は粗 scale δ —
[R-T2A-02] の反例をそのまま XC2 類に収容)。4 葉 rooted tree × 2|2
labeling は有限個 ✓。node scale 比の再帰 blow-up は各段で未確定比の個数を
厳減させるので有限深さで停止 ✓。root scale s₀ = root node の scale、
s₀ → s* > 0 / 0 の二分岐を重ねる。

**(AT-2) compact 化と割当決定 list(全域性・排反性 [R-T2A-03])**:
部分列安定化の対象量を型で固定する — 各量は compact 距離空間に値を取る:
- 係数 vector (c_a): common gauge quotient 後**単位球に正規化**(compact。
  成分 → 0 = 係数退化 flag)。
- scale 比: [0, ∞](compact)。
- P̃ 零点: **ℂP¹ 値**(degree drop の無限遠逃避を含めて compact)、位置は
  W̄ 相対で記録。
- matched face の相殺残差: 正規化係数の連続関数(消滅 flag)。
- **零点対距離は chordal(ℂP¹)距離 d_c で測る [R-T2A-R4-02]**(通常距離
  は不可: P̃₁ = 1 + εt² は判別式 −4ε → 0 だが根距離 2/√ε → ∞ — これは
  重根化でなく両根の無限遠逃避 = **degree-drop**(先頭係数退化 flag の
  一種)であり、ℂP¹ では両根が ∞ に収束する)。「discriminant → 0 と
  同値」の旧主張は撤回([R-T2A-R3-02] の表現を本項で置換)。
- cross-side 零点対の d_c: [0, diam ℂP¹](compact)— **消滅 flag は極限点
  が有限 affine chart(W-relevant 域)にある場合のみ CZB として発火**。
  極限点 = ∞ は degree-drop flag へ。
- **same-side 零点対の d_c(成分 i ごと)**: 同様 — 消滅 + 有限極限点 =
  **重根化 flag**(係数退化と独立: P̃₁ = (t−2)² − ε², P̃₂ = 1 は係数非退化
  のまま重根化)、消滅 + 極限 ∞ = degree-drop flag。
よって対角部分列で**全 flag が同時に安定**する ✓。**割当は決定 list**
(上から順に最初に該当する行 — 排反は判定順序で強制、全行の条件は安定化
済み flag のみで判定可能):
  1. child 恒等零、または総 support rank ≤ 3 → **(i)**。**support rank :=
     within-child 安定化後の ≃ 類の総数 Σm_i(cross-child 相殺は数えない —
     carrier の次元 [R-T2A-R2-02])**。よって exact-QR(両 child 非零・
     μ = 2 で全相殺)は rank 4 のまま本行に該当しない — 行 1/2 は排反 ✓。
     **再判定の well-founded measure は Σm_i 自身であり、再判定を発火させる
     のは within-child pruning のみ**(係数退化 flag により正規化係数成分
     → 0 となった原子を極限配置から除く操作 — Σm_i を必ず ≥ 1 減らす)。
     部分的 cross-child 相殺は Σm_i を変えないため**再判定を発火させない**
     (face label として行 3 以降に流れる — [R-T2A-R3-01])。よって再判定は
     高々 3 回で終端 ✓(旧 SD label は本行に吸収)。
  2. 全 matched edge 相殺 + qr_global_witness ref → **(ii)**。
  3. QR 近接 flag(相殺残差 → 0、exact 相殺でない)→ **QRT**。
  4. **cross-side 零点対の d_c 消滅 flag(有限極限点)** → **CZB**
     (outer/inner — (PS-5))。極限点 ∞ の消滅は degree-drop flag として
     行 5–9 へ([R-T2A-R4-02])。**same-side 重根化 flag は本行に該当しない**((PS-5) は
     両側 common zero 用 — P̃₁ = (t−a)², P̃₂ = 1 は互いに素のまま
     [R-T2A-R2-03])。**same-side の routing predicate([R-T2A-R3-02]
     明示)**: 重根化 flag = true は chart 割当を変えず(判定は行 5–9 の
     木型へそのまま進む)、効果は wzf_cover 側のみ — 当該 2 零点を
     **重複度 2 の単一零点として記録**する(Re 投影 clustering の一 case
     として同一 cluster に落ちる — U・radii は cluster 単位 [R-T2A-R8-01])。
  5. 木 = 全分離 → **PL4**。
  6. within-child 対のみ合流(1 child / 2 child)→ **CF1 / CF2**。
  7. cross-child 対の合流(1 対 / 2 対)→ **XC1 / XC2**。
  8. 3 原子 cluster → **TR3**。
  9. 全 4 原子合流(root)→ **RTC**(T2b の crux 送り)。
**全域性**: 行 5–9 は 4 葉 rooted tree の cluster 型 {全分離, 対 1(within/
cross), 対 2(within×2 / cross×2 / 混在 → 対の label で 6–7 に分配), 3 点,
4 点} を尽くす(有限列挙 ✓)。行 1–4 は flag による事前分岐。よって
安定化済み部分列は必ずちょうど一つの行に落ちる — leftover なし ∎。
(各 chart の limit span の解析は T2b — 本 packet は割当の全域性のみ。)

**(AT-3) W_zf 被覆(固定配置 + 部分列一様化 [R-T2A-04])**: 固定配置では
§8.3 (F2²-1) の全 branch |V_i| ≥ 0.27(cell 全域)より 𝐁̃ 成分の零点は
P̃_i の零点に限られ **各 ≤ 2・計 ≤ 4 個**、P̃₁, P̃₂ 互いに素より exact 共通
零点なし。**W-relevance の定義([R-T2A-R3-03][R-T2A-R4-02][R-T2A-R8-01])**: 被覆に
関与するのは **W-relevant 零点**(ℂP¹ の有限 affine chart に属し、かつ
dist(Re z_j, W) < r_S のもの — ∞ 近傍の零点は有界集合を離れるので
W-relevant になり得ず、Re は有限 chart でのみ使う)のみ — それ以外の零点は
被覆簿記から除外する(W 上の下界は距離が直接供給、exclusion 不要)。
  **atlas cluster 集合の定義([R-T2A-R8-03])**: C = 全 Re 投影 cluster、
**C_atlas := C ∖ dom(handoff.transfer_clusters)** — **U_c・r_c・cluster 表
の radii・(α)(δ)(γ) の domain はすべて C_atlas に限定**する(transfer
cluster は U も r も持たない — r_c → 0 の型参照は発生しない)。除外域 U は
**C_atlas の cluster 単位**で構成する([R-T2A-R6-01] — 下記分離極限
分岐): **U_c := {t ∈ W : |t − x_c| < r_c}**(c ∈ C_atlas。W との交わり
として定義 — **U_c ⊂ W は構成から自明** ✓)。**W_reg の定義
([R-T2A-R4-03][R-T2A-R7-01])**:
**W_reg := W ∖ (collar(S, r_S) ∪ ⋃_{c ∈ C_atlas} U_c ∪ Σ)**
(補集合として定義 — 分割恒等式は自明。実質の主張は「W_reg 上に
W-relevant 零点がない」= 下記 (δ))。**Σ は移管領域**
(atlas 時点で本 cell が被覆しない領域と明示 — (AT) の被覆主張は
「W ∖ Σ の被覆 + Σ の帰属排反」であり、Σ の被覆は受け手 cell の義務
(chain 接続時に receiver_check で検証 — A.5b/A.5c)。Σ = ∅ の場合は
従来どおり全被覆)。**部分列一様化**: 零点
位置は ℂP¹ compact なので部分列で z_{j,n} → z_j* が収束し、次の排反分岐が
安定する:
- **分離極限** → **Re 投影 cluster 統合と radii([R-T2A-R6-01])**:
  被覆は実区間 W 上で行うため、まず W-relevant 零点を **Re 投影の
  clustering** で統合する — pairwise |Re z_j − Re z_k| の部分列極限が 0 の
  対を同一 cluster に(複素平面で相異なる零点でも投影が衝突し得る — 例
  P̃₁ = t(t − i) の零点 0, i は Re 共に 0 → **1 cluster に統合**、CZB や
  重根化 flag とは独立の純被覆簿記)。cluster c の代表点 x_c = 投影の
  中点、**重複度 = 構成零点の個数和**、
  **r_c := (min cluster 間 Re 距離 ∧ dist(x_c, ∂W) ∧ r_S)/3**
  (**空集合規約** = min の対象が空なら当該項は +∞(項が落ちる)
  [R-T2A-R5-03])。cluster 間距離は安定化後**正**(距離 → 0 の対は同一
  cluster に統合済み — 構成から)⇒ r_c は **n によらず下に正** ⇒ 被覆が
  **n 一様半径**で成立 ✓(U は cluster 単位: U_c := {t ∈ W :
  |t − x_c| < r_c})。**x_c ∉ W の cluster**(実部投影が W 外・r_S 未満)と
  **dist(x_c, ∂W) → 0 の cluster** は分離極限分岐でなく **handoff の
  transfer_clusters へ routing**(下記 — U を作らない)[R-T2A-R5-03]
  [R-T2A-R6-02][R-T2A-R7-03]。排反は極限値で判定。
- **零点対の衝突**(|z_{j,n} − z_{k,n}| → 0)→ (AT-2) 行 4 CZB に該当し
  bubble chart へ routed(当該近傍の被覆役は inner chart が引き継ぐ —
  W_reg から除外)✓。
- **∂W への接近・外部投影** → **handoff record(単一 record 型 —
  R6 の 2 branch union を置換 [R-T2A-R7-02])**:
  `handoff := (Σ := {t ∈ W : dist(t, ∂W) < ρ_b}(witnessed ρ_b > 0 —
  **record レベルで束縛**、全 field が同一 Σ を参照),
  target cell_id(§8.1 左閉右開規約による帰属),
  receiver_check(receiver_geometry_ref, evidence: Σ ⊂ W′ の検証記録),
  **transfer_clusters: {c ↦ evidence((B(x_c, ρ_c^tr) ∩ W) ⊂ Σ)}**(map —
  複数 cluster 可 [R-T2A-R7-02]。対象 = **外部投影 cluster(x_c ∉ W)と
  境界接近 cluster(dist(x_c, ∂W) → 0)の両方** [R-T2A-R7-03] —
  後者は r_c → 0 で (γ) と矛盾するため U を作らず Σ へ移管する。
  ρ_c^tr = witnessed 影響半径、evidence が Σ の十分な広さを検証 —
  不足 = 構成不能))`
  (W′ = 受け手 cell の window geometry。receiver_check は atlas 生成時
  **pending 可**だが、pending の間 **(δ) checked_zero_free は「W ∖ Σ」域
  のみを証書し、Σ を被覆済みに数えることは構成上不可能**
  ([R-T2A-R4-03])。A.5c は receiver_check が埋まるまで witness を消費
  禁止(fail-closed))。**transfer_clusters の cluster は (α)/(γ) の
  index 集合から型上除外される**(下記結合条件 — evidence なしの除外は
  構成不能)。**handoff は option 型**([R-T2A-R8-02]):
  `handoff := None | Some(上記 record)` — **total accessor を型で定義**:
  Σ(None) := ∅、transfer_clusters(None) := ∅(absent 側でも field
  projection が常に定義され、(α)/(γ) の index 式 C ∖ dom(transfer_clusters)
  は全 case で well-defined)。**receiver_check は discriminated union**:
  `receiver_check := pending | checked(evidence: Σ ⊂ W′ の検証記録)`
  (pending の効果は (δ) の Σ 対象外規約と A.5c 消費禁止 — 上記)。
  routing の動的選択は A.5b、**本 packet は margin の型と帰属の排反
  のみ**。
- **S̄ への接近** → zf_witness(A.3a (ZF-3))の invariant (i)
  (dist(Re z, S) ≥ ρ/13)の検証で排除(fail-closed — ref 必須)。
one-sided 零点近傍での g の極限挙動は**主張しない**(T2b/T2c [R-T2A-05])。
`wzf_cover record := (零点リスト(ℂP¹・重複度), **cluster 表
{c ↦ (構成零点, x_c, 重複度和)}**, radii **r_c**(正値 witness — index は
cluster [R-T2A-R7-01]), zf_witness 参照, handoff record(transfer 時 —
上記), invariants)`
**invariant の typed constructor([R-T2A-R3-04][R-T2A-R4-04] — §8.16
(PS-9) の branch constructor と同方式。引数型・結合条件込みで固定し、
任意 ref の差し込みを排除する)**:
  (α) `checked_subset(defs: {c ↦ U_c 定義 record})` — **結合条件**:
      index 集合 = **Re 投影 cluster の集合から handoff.transfer_clusters
      を除いたもの**と 1:1(過不足 = 構成不能 [R-T2A-R6-02]
      [R-T2A-R7-02]。除外は transfer evidence がある cluster のみ —
      evidence なしの除外は型上不可能)。包含は定義 U_c := B(x_c, r_c) ∩ W
      から構成的。
  (δ) `checked_zero_free(table: 端点表 record)` — 端点表 = W ∖ Σ を有限個
      の区間端点で分割し各小区間の帰属(W_reg / collar / U_c)を列挙
      [R-T2A-R7-01]、
      **各 W-relevant 零点 j(c(j) ∈ C_atlas)について
      |Re z_j − x_{c(j)}| < r_{c(j)}(= Re z_j ∈ U_{c(j)} の membership)の
      検証行を含む**(distance-to-W_reg 形は cluster 中点からの偏差で
      破れ得るため membership 形に変更 [R-T2A-R8-01] — 零点が自 cluster の
      U に入っていれば W_reg = W ∖ (… ∪ U ∪ Σ) の零点自由性が従う。
      c(j) ∈ dom(transfer_clusters) の零点は evidence(影響域 ⊂ Σ)により
      Σ 側 — 検証行の対象外 [R-T2A-R6-02][R-T2A-R7-03])。
      **結合条件**: 零点行は零点リストと 1:1、区間列は W ∖ Σ を尽くす
      (端点の全順序検証)。証書内容 = 「W_reg 上に W-relevant 零点なし」
      (**Σ は対象外 — 移管領域**。旧 (β) checked_cover は本 constructor
      に置換: 分割恒等式は W_reg の定義から自明のため、証書すべきは
      零点自由性 [R-T2A-R4-03])。
  (γ) `checked_positive(bounds: {c ↦ 有理下界 q_c > 0})` — **結合条件**:
      (α) と同一 index 集合(= cluster − transfer_clusters)、r_c ≥ q_c の
      検証値 ref(境界接近 cluster は transfer 側に居るため r_c → 0 との
      矛盾は生じない [R-T2A-R7-03])。
— invariant は **record 生成時の検証条件**(constructor が組めない =
record 生成禁止 — (ZF-3) と同型)。この record は **(PS-4) zf_scope の W_zf 被覆 witness の
静的成分を instantiate** する(動的選択 = A.5b — consult #16 帰属分割)。

**(AT-4) 出力契約 [R-T2A-05][R-T2A-R2-05]**: `atlas_witness-v1 :=
(cell_id, t3_witness 参照, **window_geometry 参照([R-T2A-R4-01] —
入力は W_zf field を除いた部分型。完全な (PS-4) window_contract は本
witness の wzf_cover と合成して下流が構成する)**, step0_record,
cluster tree 型(node scale 付き),
wzf_cover record((AT-3) — (PS-4) W_zf 静的成分),
exit = **lower_rank(redispatch record)| exact_qr(qr_global_witness
ref)| chart(chart label)** の discriminated union — exact_qr 側は
qr_global_witness ref を **constructor 引数**として持ち、ref なしの
exact_qr は型上構成不能((PS-9) の valid | nogo と同じ branch
constructor 方式))`
— fail-closed は **field の存在 + checked invariant**((AT-3) の
(α)(δ)(γ) — 旧 (β) は (δ) checked_zero_free に置換済み [R-T2A-R5-02]。
invariant 不成立 = witness 生成禁止)。T2b はこの
witness の chart label ごとに frame を建てる。
∎(被覆完備性のみ — 各 chart の解析は T2b/T2c)

**scope(非主張)**: 各 chart の limit span の正しさ・Fock-strong 収束・
Gram 床・carrier 床 m_C の一様性・ord/projective order 床・(PTN-22)・
A.5b 動的 restart・有効定数、人間による査読は未実施。

### 8.18 GC-5-T2b BORD22-FRAME(chart 別 strong frame — **tree-Newton 経路撤回**(R-T2B R1 blocking 6 + consult #17)。(B22-0) 二段正規化・(B22-1) 成分直交 block 対角・(B22-2a) は T2b-0/i/ii が再消費、**(B22-2b)〜(B22-5) は失敗経路の記録**(効力なし [R-T2B0 R1-01] — tree-Newton とその派生 claim(chart 別 frame 族・Gram 鎖の適用・span 表(TR3 deg ≤ 4 を含む)・frame_witness-v1)は全て撤回。span 表の正は consult #17: TR3-root_far deg ≤ 5 / root_collapse deg ≤ 9)。再設計 = §8.18 追記)

**目的**: T2a atlas_witness(chart label 確定済みの部分列)上で、consult #16
の二段正規化 — **carrier pair 𝐂_n ∈ ℱ⊕ℱ** と **defect f_n ∈ ℱ** — の
Fock-strong 収束 frame・exact limit span・Gram 床を chart ごとに建てる。
**ord 上界・carrier 床 m_C の値・moving-center 床は非主張**(T2c の義務)。

**(B22-0) 入力と二段正規化**: 入力は atlas_witness-v1(§8.17 — exit =
chart(label) の枝のみ。lower_rank/exact_qr は T2b に入らない)と
window_geometry。chart 箱は Fock-admissible(|A| ≤ 1 − δ_ℱ、|B| ≤ R_ℱ —
§8.9 追記の chart box 定数、(B3-1) と同一の束縛)とする。gauge section
**U_n** は FR §8.4 の strong-continuous unitary gauge section(accepted 資産
— recenter/rescale を chart 箱 K_{δ_ℱ,R_ℱ} 内へ写す)を pair の両成分に
**共通に**適用する(common gauge quotient の代表選択 — 成分別 gauge は
(PS-1) の相対振幅を壊すため禁止、consult #16)。正規化:
  ρ_n := ‖U_n𝐁̃_n‖_⊕(‖(u, v)‖_⊕² := ‖u‖_ℱ² + ‖v‖_ℱ²)、
  **𝐂_n := ρ_n⁻¹U_n𝐁̃_n**(‖𝐂_n‖_⊕ = 1)、
  δ_n := ‖C_{1,n} + C_{2,n}‖_ℱ、**f_n := δ_n⁻¹(C_{1,n} + C_{2,n})**
(δ_n = 0 は exact QR で atlas が (ii) に routing 済み — T2b の定義域では
δ_n > 0 ✓)。step-0 安定化(AT-0)後の各成分は **≤ 2 原子**:
C_{i,n} = Σ_{j≤m_i} c_{ij,n} e^{q_{ij,n}}(m_i ∈ {1, 2})。

**(B22-1) carrier frame(成分直交 ⟹ Gram block 対角)**: ℱ⊕ℱ で
⟨(u, 0), (0, v)⟩_⊕ = 0 — **成分をまたぐ Gram 交差項は恒等的に零**であり、
carrier の joint Gram は **G_⊕ = diag(G₁, G₂) と block 対角**になる
(cross-child の解析は carrier 側には現れない — 現れるのは defect 側のみ。
これが本 packet の構造原理)。各成分の frame は m_i で分岐:
- **m_i = 1**: 単原子 e^{q}/‖e^{q}‖ — chart 箱で ℱ-norm 連続、strong 収束
  ((B3-1) と同じ box 束縛)。G_i = 1。
- **m_i = 2・分離**(within-child 合流 flag なし): 2 原子、対距離下界 > 0
  ⟹ 極限原子は相異なり独立 — G_i → G_{i,*} > 0。
- **m_i = 2・合流**(CF/RTC 等で当該 child が合流): **(B3-4a) の 2 原子
  Newton frame をそのまま消費**(§8.10 accepted — 積分表示、ℱ-strong 極限
  {e^{q*}, L_{ν̂*}e^{q*}}、L_{ν̂*} ≢ 0 非定数 ⟹ 独立)。
いずれも child frame の strong 極限は独立 ⟹ G_{i,*} > 0 ⟹
**G_{⊕,*} = diag(G_{1,*}, G_{2,*}) > 0**(chart 定数の床 — 有効値非主張)。
(B3-4) の Gram 鎖(G_n → G_* > 0 ⟹ 単位球係数有界 ⟹ strong 極限・norm 1)
を ‖𝐂_n‖_⊕ = 1 に適用し **𝐂_n → 𝐂_* strong、‖𝐂_*‖_⊕ = 1** ✓。成分消滅
flag(‖C_{i,*}‖ = 0 の側)は部分列で安定し、atlas の outer routing
([1:0]/[0:1])と整合する(消滅側の極限挙動の解析は T2c — 本 packet は
flag の安定化のみ)。

**(B22-2) defect frame(≤ 4 原子 cluster — child label は無関係)**:
f_n は**和**なので ℱ 内の ≤ 4 原子系であり、child 割当は frame 構成に
関与しない(atlas の cluster tree(AT-1 — child 独立)だけが構造を決める。
XC 系 chart が CF 系と同じ frame 族に落ちるのはこのため)。安定化済み
cluster tree T に沿って frame を建てる:
- **(B22-2a) 対 cluster**: (B3-4a) の Newton frame(引用 — 再証明しない)。
**【以下 (B22-2b)〜(B22-5) は撤回済み・効力なし(R-T2B R1 + consult #17
[R-T2B0 R1-01][R2-01])— tree-Newton とその派生 claim の全体。新設計
(J⁹-SVD/graph frame・frame_outcome-v2)は T2b-i/ii が §8.20 以降で
与える。以下は失敗経路の記録のみ】**

- **(B22-2b) tree-Newton frame(k ≤ 4 原子、深さ ≥ 2 の木 — 撤回済み
  記録)**: 木 T の内部 node を細 scale から粗 scale の順に処理し、
  **反復差分商 frame** を作る: 各 node で、その子 cluster の代表元
  (処理済み frame の第 0 ベクトル = 当該 cluster の基準原子)の対に
  (B3-4a) と同じ正規化差分商
    D_node := (代表₂ − 代表₁)/t_node(t_node = node scale の正規化距離)
  を割当て、frame := {基準原子} ∪ {各 node の D_node を、その node より細の
  frame ベクトルに乗る形で展開したもの}(k 原子 → k 本 — 次元勘定 ✓)。
  **積分表示の帰納**: (B3-4a) の表示を node ごとに適用すると、各 frame
  ベクトルは
    (Π_{node ∈ path} L_{ν̂_node} の主部 + 高次補正)· e^{q_基準} の形の
  ℱ-値積分で書け、chart 箱束縛(二次係数 < 1/2 一様)の下でパラメタに
  ℱ-norm 連続 — **部分列で ℱ-strong 極限 {Q_ℓ e^{q*}} を持つ**(Q_ℓ =
  差分方向の極限多項式の積、**deg Q_ℓ ≤ 2 × (path 上の node 数) ≤ 6**)。
  **独立性(方向非衝突時)**: 各 L_{ν̂*} は非零・非定数(ν̂ ∈ S³ 正規化)
  なので、path の node 集合が異なる frame ベクトル同士は Q_ℓ の**次数が
  厳増**し独立 ✓ — ただし異 path で同次数となる場合(例: 木 (12)(34) の
  2 対方向)は L 同士の比例が起こり得る。
  **方向衝突 sub-recursion([B22-2b-r])**: 極限方向対が比例
  (ν̂*_a ∥ ν̂*_b)で {Q_ℓ} が従属になる場合、当該対の**次階差分商**
  (D_a − κ_n D_b)/t′_n(κ_n = 比例係数の n 実現値、t′_n = 正規化残差
  scale)を frame ベクトルに置換して再収束させる。**停止性**: 各再帰は
  正規化方向データ(node ごとの ν̂ ∈ S³ — 有限次元)の**追加の exact 一致を
  極限で強制**し、未一致パラメタの実次元を厳減させる ⟹ 再帰深さ ≤ 4
  (有限次元の厳減)✓。各再帰は Q の次数を高々 +2 する — k ≤ 4 で総次数
  ≤ 6 + 2·(再帰) だが、**T2c の消費は deg ≤ 9 予算内であることのみ要求**
  し、超過が起こる場合は当該 chart を **RTC-deep sub-chart** として記録
  (T2c が予算判定 — 本 packet は frame の存在と次数の上界記録のみ)。
- **(B22-2c) chart 別 frame 族**(atlas label → frame): PL4 = 4 分離原子 /
  CF1 = (B3-4a) 対 + 2 分離 / CF2 = (B3-4a) 対 × 2 / XC1・XC2 = 同上
  (対の child 所属のみ異なる — defect frame は同形)/ TR3 = (B22-2b)
  3 原子木 + 1 分離 / RTC = (B22-2b) 4 原子木 / QRT・CZB = **下部の木
  pattern の frame を継承**(これらの chart label の役割は T2c の中心選択・
  分母処理であり、frame は木構造のみで決まる)。

**(B22-3) Gram 床と strong 極限の鎖**: (B3-4) の鎖をそのまま適用する —
各 chart の frame w_{ℓ,n}((B22-1)(B22-2))は ℱ-strong 収束し極限は独立
⟹ G_n → G_* > 0 ⟹ 単位球の係数有界 ⟹ **V_n := span{w_{ℓ,n}} の任意の単位
ベクトル列は部分列で ℱ-strong 極限(norm 1・極限 span 所属)を持つ**。
f_n(‖f_n‖_ℱ = 1、f_n ∈ V_n^{defect})と 𝐂_n(‖·‖_⊕ = 1)の双方に適用 ✓。
moving-center RKHS 連続性((B3-4) 末尾)も chart 箱ごと不変に成立 —
**J^9 版**(k ≤ 9 階微分評価汎関数の norm 連続・compact 一様有界)を同文で
記録する(T2c が消費)。

**(B22-4) exact limit span 表(ord 上界は非主張 — T2c)**:
  | chart | defect 極限 span |
  | PL4 | plain 4 class {e^{q_j*}} |
  | CF1/XC1 | {e^{p}, L e^{p}, e^{q}, e^{r}}(L 非定数 deg ≤ 2) |
  | CF2/XC2 | {e^{p}, L₁e^{p}, e^{q}, L₂e^{q}}(= {P₁e^{p}, P₂e^{q}} 形) |
  | TR3 | {Q₀e^{p}, Q₁e^{p}, Q₂e^{p}, e^{q}}(deg Q ≤ 4) |
  | RTC | {Q_ℓ e^{q*}}(ℓ ≤ 3、deg Q_ℓ ≤ 6 + sub-recursion 加算・記録付き) |
  | QRT/CZB | 下部木 pattern の span を継承 |
carrier 極限は成分ごとに {原子} / {e^{q*}, L e^{q*}}(m_i 別)。

**(B22-5) 出力契約**: `frame_witness-v1 := (atlas_witness 参照(chart 枝),
gauge section record(U_n — FR §8.4 型), carrier frame record(成分別
m_i・frame 型・G_{i,*} > 0 witness), defect frame record(木 T、frame 型
(分離 / (B3-4a) / tree-Newton + sub-recursion 深さと次数記録), G_* > 0
witness), limit span label((B22-4) の行 — 生成元の型付き記述),
J⁹ RKHS record((B22-3)))` — fail-closed(field 欠落・invariant 不成立 =
witness 生成禁止)。T2c はこの witness のみを消費して床を張る。∎

**scope(非主張)**: 各 span の ord/projective order 上界(T2c — W_c(4)/
W_CONFL/W′/混合消去の消費先)、carrier 床 m_C の値と一様性(T2c)、
moving-center 床・量的連鎖・対偶(T2c)、(PTN-22)(T3)、有効定数、
人間による査読は未実施。

**§8.18 追記(2026-08-22 — tree-Newton 撤回と再設計、consult #17)**:
R-T2B R1(blocking 6)の核心 = (B22-2b) の独立性論法が偽(次数厳増は
L₁ = z, L₂ = z², L₃ = z + z² の三者従属を排除しない — pairwise 比例検出の
sub-recursion では rank drop を捕捉不能)+ 停止測度未定義。consult #17
(Sol、`sol-t2b-consult.md`)の裁定:
- **証明エンジンの交換**: tree-Newton(組合せ的独立性)を撤回し、
  **J⁹-rank-revealing SVD/graph frame** に置換 —
  α_n := inf{‖P₉v‖ : v ∈ V_n, ‖v‖_ℱ = 1}(P₉ = 0..9 次 jet への直交射影)
  を正本とする(基底不変・多者従属を最小特異値で一括検出 — greedy pivot の
  順序依存も排除)。W_n := P₉V_n の正規直交基底 p_ℓ を持上げ
  w_ℓ := (P₉|_{V_n})⁻¹p_ℓ = p_ℓ + A_np_ℓ(graph operator
  A_n := (I−P₉)(P₉|_{V_n})⁻¹)とすれば **G_n = I + A_n*A_n ≥ I** —
  独立性を次数・方向の組合せから証明する必要が消滅する。
- **framed | overflow の型付き二択**: liminf α_n > 0 = non-overflow(frame
  成立)/ α_n → 0 = **overflow**(単位ベクトルの 0..9 jet 質量消滅 —
  §8.15 追記の no-go 基準「指数 9 の定数 → 0」への **bridge evidence 付き
  witness** として出力)。**循環の切り方**: non-overflow 列のみ T2c の床が
  frame を消費、overflow 列は frame を消費せず no-go 判定へ —
  「T2c で overflow の空性を証明」はしない(それは循環)。出力型 =
  `frame_outcome-v2 := framed(frame_witness) | overflow(overflow_witness
  := (exact 単位ベクトル列と係数, gauge 後中心と moving center の対応,
  ‖P₉v_n‖ → 0 の記録, 潰れる床定数の特定, PS-9 detected(evidence) への
  変換証明))`。
- **残る証明義務**: strong compactness は「低 grade に質量が残る」だけでは
  出ない — **tail-tightness 補題**(α ≥ ε の chart 列で A_n が有限 rank
  同一化後 operator-norm precompact — Gaussian Taylor remainder / 係数
  recurrence から)が T2b-i の実質。
- **正規化子は統一しない**: d_w = max(|ΔB|, |ΔA|^{1/2})(parabolic rate
  atlas 用 — T2a 不変)と t = ‖(ΔB, ΔA/2)‖₂(差分商の除数 — B3-4a と
  同一)を型分離し、**node_scale_bridge**(d²/2 ≤ t ≤ (√5/2)d — 二側
  t ≍ d は偽: 純二次差分で d = ε, t = ε²/2)で接続。差分商は常に t 割り
  (純二次差分でも極限方向 z² が生存)。
- **TR3 は二分岐**: root_far(3 原子 cluster と singleton の root 距離が
  正極限)= BORD-3 の E₃ = span{Q₀e^p, Q₁e^p, Q₂e^p}(**deg ≤ 5** —
  R1 指摘どおり deg ≤ 4 は撤回)+ span{e^q}(q − p ≢ const)/
  root_collapse(root scale → 0 — singleton も合流、e^p ∈ E₃ の危険で
  4 本目を失い得る)= nested 3+1 の 4 原子 J⁹ frame(deg ≤ 9)。
  sublabel は T2a 非改変の versioned 下流拡張(T2b-0)。T2c には
  **3+1 mixed-span valuation lemma** が別途必要(義務登録済み — §4)。
- **common gauge 契約**: frame_input-v2 := (atlas_witness-v1 ref,
  common_gauge_record-v1(pivot leaf・section id・U_n・scalar 吸収表・
  変換後原子表・全 4 原子 box 所属 evidence・strong section evidence・
  node_scale_bridge 表))— accepted atlas を書き換えず **T2b-0 の前処理
  補題**として構成。「全原子を原点へ」は RTC/TR3-collapse 限定(root-far
  は pivot のみ原点・分離原子は box 内)。
- **chart 一様 Gram floor**: 閉 compact K_χ(rate・pivot・permutation・
  boundary strata 込み)+ support rank 一定 + strong frame 収束 + 全境界点
  で極限独立 + strong section ⟹ λ_min G は下半連続、compact 上 inf > 0。
  **overflow locus を除いた集合は非 compact** — α ≥ ε_χ の閉 subchart 分割
  で扱う(または空性の独立証明 — T2c の床とは別経路)。
- **packet 3 分割**(consult #16 の 4 分割を改訂 — T2b := {T2b-0
  GAUGE-SCALE-ADAPTER(1–2R), T2b-i HEAD9-FRAME(3–5R), T2b-ii
  CHART-FRAME(2–3R)})。T2b 全体 6–10 round、T2c 3–5 round 見込み。

### 8.19 GC-5-T2b-0 GAUGE-SCALE-ADAPTER(atlas → frame の前処理補題 — **accepted、R-T2B0 R3 PASS、fixed SHA `7103b2e`**。半箱前提の供給は T2b-ii obligation — それまで条件付き constructor)

**目的**: consult #17 の 3 分割の第 1 packet。accepted な atlas_witness-v1
(§8.17)を書き換えずに、T2b-i/ii が消費する **frame_input-v2** を構成する
前処理補題と型を固定する。frame 収束・α_n・overflow・span・Gram・床は
**非主張**(T2b-i/ii)。

**(AD22-0) 型定義**:
  `frame_input-v2 := (atlas_witness-v1 参照(chart 枝),
   chart_sublabel((AD22-3) — root_scale_limit constructor からのみ生成),
   common_gauge_record-v1)`
  `common_gauge_record-v1 := (pivot_leaf(決定的規約 — 下記), section_id,
   U_n(FR §8.4 gauge section — 消費条件付き), scalar_absorption_table
   (gauge が各原子に生む非零 scalar の exact 係数吸収 — 原子 label ごと),
   transformed_atom_table(変換後の (B, A) パラメタ — exact),
   half_box_premise evidence(raw 原子の半箱所属 — (AD22-2) [R-T2B0
   R1-03]), section_param_bound_ref(FR §8.4 のパラメタ作用有界性 —
   消費条件), all_atoms_in_K evidence(変換後 4 原子すべての K_{δ_ℱ,R_ℱ}
   所属検証), strong_section evidence(U_n → U_* strongly の検証 ref),
   root_scale_limit((AD22-3) [R-T2B0 R1-05]),
   node_scale_bridge 表(合流 node ごと — 下記))`
  `node_scale_bridge := (対象 node(**合流 node のみ** — 分離 node は
   差分商を取らないため bridge 不要、型で除外 [R-T2B0 R1-02]),
   代表葉対(決定的規約 — (AD22-2) [R-T2B0 R1-04]),
   d_parabolic(= (AT-1) の s_ab — rate atlas 側の参考値。**gauge 前後の
   保存は主張しない**(EW-B: full metaplectic covariance なし)
   [R-T2B0 R2-02]),
   **d_frame := max(|ΔB′|, |ΔA′|^{1/2})**(transformed_atom_table の
   **変換後差分から再計算** — bridge 不等式の d は常にこちら),
   t_increment := ‖(ΔB′, ΔA′/2)‖₂(**同じ変換後差分** — (B3-4a) と同一),
   ν̂ := (ΔB′, ΔA′/2)/t ∈ S³, exact_difference_ref,
   verified: **d_frame ≤ 1**(合流 node は d_frame → 0 なので十分先の
   部分列で成立 — 不成立の有限先頭部は record 生成禁止 = 部分列規約),
   verified: d_frame²/2 ≤ t ≤ (√5/2)d_frame(**同一座標系の対なので
   (AD22-1) がそのまま適用** [R-T2B0 R2-02]))`
— fail-closed: field 欠落・verified 不成立 = record 生成禁止。

**(AD22-1) bridge 不等式(初等)**: d := max(|ΔB|, |ΔA|^{1/2}) ≤ 1、
t := (|ΔB|² + |ΔA|²/4)^{1/2} に対し **d²/2 ≤ t ≤ (√5/2)d**。
証明: (下界)d = |ΔB| なら t ≥ |ΔB| = d ≥ d²(d ≤ 1)≥ d²/2。
d = |ΔA|^{1/2} なら t ≥ |ΔA|/2 = d²/2。(上界)|ΔB| ≤ d、|ΔA| ≤ d² ≤ d
より t ≤ (d² + d⁴/4)^{1/2} ≤ d(1 + 1/4)^{1/2} = (√5/2)d。∎
**二側比較 t ≍ d は主張しない**(偽 — 純二次差分 ΔB = 0, ΔA = ε² で
d = ε, t = ε²/2。consult #17)。差分商は常に **t で割る**(純二次差分でも
極限方向 ν̂ → (0, 1)、L_ν̂ → z² が生存 — (B3-4a) の正規化と同一)。

**(AD22-2) pivot 規約と gauge の共通適用(前処理補題)**: 主張 — atlas の
chart 枝 witness(安定化済み部分列)に対し frame_input-v2 が構成できる。
- **pivot_leaf の決定的規約([R-T2B0 R1-04] — tie-break 込み)**:
  chart label で分岐 — 全原子合流系(RTC / TR3-root_collapse)は root
  cluster の label 最小原子、それ以外は**最細 scale cluster の label 最小
  原子**。**tie-break**: 最細 scale cluster が複数(例: (12)(34) の 2 対)
  なら「構成原子の最小 label が最小の cluster」を選ぶ(label 全順序による
  決定的規約 — 「部分列で固定」に依存しない well-definedness)。cluster が
  自明なら label 最小原子。permutation も同時に固定。
  **node 代表葉対の規約**: 各 internal node の差分は「左子 cluster の
  label 最小葉、右子 cluster の label 最小葉」の対で取る(左右 = 最小
  label 側を左とする決定的順序)— (B3-4a) の t は二原子差分の量なので、
  node 単位の (ΔA, ΔB) はこの代表葉対の transformed_atom_table 値から
  exact に読む(exact_difference_ref = 代表葉対 ref)。
- **U_n の消費条件**: FR §8.4 の gauge section を pivot の (B, A) 中心で
  適用する。消費条件 = pivot パラメタが chart 箱(Fock-admissible
  K_{δ_ℱ,R_ℱ} — §8.9 追記)に属すこと(atlas の chart 箱束縛から充足 —
  verified field)。**同一 U_n を pair 両成分の全 4 原子に適用**する:
  gauge の作用は指数パラメタの exact affine 変換 + 原子ごとの非零 scalar
  であり、scalar は係数へ exact に吸収(scalar_absorption_table —
  g は共通 scalar gauge 不変なので (PS-1) と整合、成分別 gauge は使わない
  ✓)。変換後パラメタは transformed_atom_table に exact 記録。
- **全原子の box 所属([R-T2B0 R1-03] — FR §8.4 だけからは導けない)**:
  前提を型に置く: **半箱前提** — raw 原子パラメタが半サイズ箱
  |A_j| ≤ (1 − δ_ℱ)/2、|B_j| ≤ R_ℱ/2 に属すこと(evidence ref 必須、
  欠落 = record 生成禁止)。**供給源は本 packet では未確定** — F2²/A.0 の
  held witness は sup_cell|η̃_i| ≤ 1/8 のみで半箱を供給しない(旧記述は
  撤回 [R-T2B0 R2-03])。**半箱前提の供給(chart 正規化層での証明)は
  GC-5-T2b-ii の chart 箱定義に obligation として登録**(§4 台帳 —
  T2b-ii 受理まで adapter は条件付き constructor: premise が埋まった
  record のみ生成可能で、それまでは fail-closed に閉じる)。このとき pivot 相対
  差分は |ΔA| ≤ 1 − δ_ℱ、|ΔB| ≤ R_ℱ を満たし、FR §8.4 section の
  パラメタ作用の有界性(**消費条件として section_param_bound_ref を型に
  追加** — section が指数パラメタに exact affine 変換 + scalar を与え、
  変換後パラメタが pivot 相対差分の連続有界像であること)と併せて
  **変換後 4 原子すべてが閉 Fock-admissible 箱 K_{δ_ℱ,R_ℱ} に属す**。
  RTC/TR3-collapse では全差分 → 0 なので変換後原子は原点近傍(自動)✓、
  root-far の分離原子は半箱前提が直接効く ✓。検証は record 生成時
  (fail-closed)。
  **「全原子を原点へ」は RTC / TR3-root_collapse 限定**(全差分 → 0 なので
  変換後全原子 → 原点)。root-far 系では pivot のみ原点、分離原子は箱内に
  残る(consult #17)✓。
- **strong section**: U_n のパラメタ(pivot の (B, A))は部分列で収束
  (chart 箱 compact)し、FR §8.4 の section は strong-continuous(accepted
  資産)— よって **U_n → U_* strongly**(evidence = パラメタ収束 ref +
  section の strong-continuity ref)✓。∎
**(AD22-3) TR3 sublabel(versioned 下流拡張 — T2a 非改変)
[R-T2B0 R1-05]**: adapter は typed constructor
  `root_scale_limit := far(evidence ref) | collapse(evidence ref)`
を common_gauge_record-v1 の field として持つ — evidence = atlas_witness の
cluster tree 型 field(node scale 付き — (AT-1) の安定化記録)の root node
scale 極限の ref(**判定不能 = record 生成禁止** — fail-closed。新しい判定
は導入しない — coverage theorem の再開不要、consult #17)。sublabel は
  `chart_sublabel := TR3(root_far) | TR3(root_collapse) | none`
として **frame_input-v2 の明示 field** に置き(型に追加)、root_scale_limit
constructor からのみ生成可能とする(atlas_witness 本体は不変)。

**scope(非主張)**: frame の strong 収束・α_n と overflow・exact span・
Gram 床・chart 一様床(T2b-i/ii)、ord 上界・量的連鎖(T2c)、有効定数、
人間による査読は未実施。

### 8.20 GC-5-T2b-i HEAD9-FRAME(**撤回 — R-T2BI R1 blocking 5 + consult #18**。full-span tail-tightness は「修正で閉じる規模ではない」と裁定(recurrence の反例 e^{ηz²}・multiplier 型未定義・block Gram 不足・PS-9 bridge 不成立)。**本節全体は失敗経路の記録(効力なし)** — 再設計 = §8.20 追記 + §8.21 HEAD9-ACTUAL)

**目的**: consult #17 の第 2 packet(crux)。frame_input-v2(T2b-0
`7103b2e` — 条件付き constructor)の defect 空間
V_n := span{変換後 4 原子} ⊂ ℱ に対し、**J⁹-rank-revealing frame** を建て、
出力を **frame_outcome-v2 := framed | overflow の型付き二択**で与える。
chart 別の消費表・一様 Gram 床・span の ord 上界は非主張(T2b-ii/T2c)。

**(H9-0) 設定**: gauge 後座標(T2b-0)で J⁹ := span{z^k : k ≤ 9} ⊂ ℱ
(Fock 単項式は直交 — P₉ = Taylor 級数の次数 ≤ 9 切断 = 直交射影 ✓)。
V_n = span{e^{q′_{j,n}} : j ≤ 4}(変換後原子 — transformed_atom_table、
全原子 K_{δ_ℱ,R_ℱ} 所属(T2b-0 evidence)、step-0 安定化済みで相異なる)。
  **α_n := inf{‖P₉v‖_ℱ : v ∈ V_n, ‖v‖_ℱ = 1}**
(= P₉|_{V_n} の最小特異値 — 基底不変。多者従属・rank drop を一括検出)。

**(H9-1) 有限 n での単射性(GC-1 の消費)**: v ∈ V_n ∖ {0} が P₉v = 0 を
満たすと、v は非零 4 原子指数和で ord₀(v) ≥ 10 — **GC-1 W_c(4)**
(ord ≤ D_W(4) = 9、任意中心 — accepted `957b252`)に矛盾。よって
P₉|_{V_n} は単射で **α_n > 0(各 n)** ✓。

**(H9-2) 二択(部分列安定化)**: α_n ∈ (0, 1] の部分列極限で
  **(framed) liminf α_n =: ε > 0** / **(overflow) α_n → 0**
のちょうど一方が成立(compact — [0, 1] の部分列収束)。以下 framed 枝で
frame を構成し、overflow 枝は (H9-5) の witness を出力する。

**(H9-3) framed 枝の frame 構成(graph operator — 独立性の組合せ論証を
消去)**: W_n := P₉V_n ⊂ J⁹ は 4 次元(単射性)。J⁹ は **10 次元** なので
W_n の正規直交基底 p_{ℓ,n}(ℓ ≤ 4)は部分列で p_{ℓ,n} → p_{ℓ,*} に収束
(有限次元 compact ✓ — Grassmann 極限も 4 次元: 正規直交性の極限保存)。
持上げ
  **w_{ℓ,n} := (P₉|_{V_n})⁻¹p_{ℓ,n} = p_{ℓ,n} + A_n p_{ℓ,n}**、
  A_n := (I − P₉)(P₉|_{V_n})⁻¹(graph operator、rank ≤ 4、
  ‖A_n‖ ≤ ‖(P₉|_{V_n})⁻¹‖ ≤ 1/α_n ≤ 2/ε(十分先))
とすると {w_{ℓ,n}} は V_n の基底で、**Gram G_n = I + (A_np_ℓ, A_np_{ℓ'})
≥ I**(unnormalized — 下界が構成から自動)✓。strong 収束は (H9-4)。

**(H9-4) tail-tightness 補題(本 packet の実質)**: 主張 — framed 枝
(α_n ≥ ε/2)の chart 列上、‖v_n‖_ℱ ≤ M の任意の v_n ∈ V_n は
**一様 tail 減衰** Σ_{k>K}|⟨v_n, z^k⟩|²/‖z^k‖² ≤ τ(K) → 0(K → ∞、
τ は box・M のみ依存)を持つ。従って {A_np_{ℓ,n}} は相対 compact で、
部分列により **w_{ℓ,n} → w_{ℓ,*} ℱ-strong、G_* ≥ I、極限 span は 4 次元**。
証明:
- **(i) 分離 cluster の角度下界**: 原子を atlas cluster(d_frame 極限 > 0
  の対は別 cluster)で分け v = Σ_c v_c(cluster 部分)と書く。相異 cluster
  の正規化原子対の Gram は、pairwise d_frame ≥ d₀ > 0 の **compact 配置
  集合上で連続かつ < 1** — compactness で一様 < 1 − c(d₀)。よって
  cluster 分解は有界: ‖v_c‖ ≤ C(d₀)‖v‖(有限次元 frame の角度論法)。
- **(ii) cluster 内の定数係数化**: cluster c 内は ΔA → 0(d_frame → 0 は
  |ΔA|^{1/2} → 0 を含む)。cluster 代表の A_c で
  u_c := e^{−A_c z²} v_c と置くと(乗算作用素 e^{±A_cz²} は
  |2A_c| ≤ 1 − δ_ℱ により **δ_ℱ margin 付きの weighted Fock 間で有界** —
  tail 減衰は margin を消費して両方向に移送可能)、u_c は
  **線形指数 e^{μ_j z} + 小二次補正**(|補正指数| ≤ |ΔA| → 0)の ≤ 4 項和。
- **(iii) 係数 recurrence(annihilator ODE)**: 補正なしの主部は定数係数
  作用素 **L_c := Π_j(D − μ_j)**(可換 — 係数 = μ の基本対称式、box 有界)
  で消える: L_c u_c = E_c u_c(E_c = 二次補正から生じる摂動項 —
  係数 O(|ΔA|)·(z·低階))。Taylor 係数(Fock 正規化 â_k := a_k√(k!))への
  recurrence は、k ≥ K₀(box) で
    |â_{k+4}| ≤ (C_box/√k)·max(|â_k|, …, |â_{k+3}|)
  の形(D は次数を 1 下げ z 乗算は √k 重み — 主部・摂動とも同型で摂動は
  さらに |ΔA| 小)⟹ 窓 max が幾何減衰 ⟹ **‖v_c‖ ≤ C‖v‖ のみに依存する
  一様 tail 減衰**(係数 b_j の大きさに依存しない — v_c が ODE の解空間に
  属す事実だけを使う)✓。
- **(iv) 合成**: (i) の有界分解 + (iii) の cluster 別 tail + (ii) の margin
  移送で v の一様 tail。相対 compact 性(有界 + 一様 tail = ℱ で
  precompact)から strong 収束部分列 ✓。G_n → G_* ≥ I(内積の strong
  連続)、極限 span 次元 = 4(G_* ≥ I ⟹ 独立)∎。
**J⁹ の中心規約**: P₉ は gauge 後の原点中心 — moving-center 版は T2c が
(B22-3) 型 RKHS 連続性(J⁹ 汎関数の norm 連続・compact 一様有界 —
(B3-4) 末尾と同文)で消費する(本 packet は原点中心の二択のみ)。

**(H9-5) overflow witness(no-go への bridge — 循環なし)**: α_n → 0 の
枝では単位ベクトル v_n ∈ V_n(‖v_n‖ = 1、‖P₉v_n‖ = α_n → 0)を取り、
  `overflow_witness := (v_n の exact 係数列(原子基底)、gauge 後中心と
   元 moving center の対応(T2b-0 の U_n record)、‖P₉v_n‖ → 0 の記録、
   潰れる床の特定(T2c の σ₀ 型 jet 床 — J⁹ 質量消滅はその定数 → 0 と
   同値)、PS-9 detected(evidence ref) への変換証明(J⁹ 質量消滅 =
   「指数 9 でも定数が 0 へ落ちる列」(§8.15 追記の no-go 基準)の witness
   化 — 変換は同一対象の記録形式の書換えのみで数学的内容は同一))`
**消費規則(循環の切断 — consult #17)**: framed のみ T2c の床が消費する。
overflow は frame を消費せず **§4 go/no-go 判定へ送付**(T2c で overflow の
空性を証明することはしない — それは循環。overflow が実在すれば PBK22 の
正式 no-go outcome)。**出力**:
  `frame_outcome-v2 := framed(frame_witness-v2) | overflow
   (overflow_witness)`
  `frame_witness-v2 := (frame_input-v2 参照, {p_{ℓ,*}}, {w_{ℓ,n}} の
   strong 収束記録, G_* ≥ I witness, 極限 span 生成元(型付き — 各
   w_{ℓ,*} = p_{ℓ,*} + (I−P₉) 成分), tail-tightness record(K₀, τ),
   α 下界 ref)` — fail-closed。

**scope(非主張)**: chart 別の exact span 消費表・一様 Gram 床(subchart
分割込み — T2b-ii)、span の ord/projective order 上界・moving-center 床・
量的連鎖(T2c)、overflow の空性(主張しない — 二択の型のみ)、有効定数、
人間による査読は未実施。

**§8.20 追記(2026-08-22 — 撤回と再設計、consult #18)**: R-T2BI R1 の
blocking 5(核心 = tail-tightness の recurrence が二次補正で破れる —
u = e^{ηz²/1} 型で â の減衰は 1/√k 型でなく幾何比型・摂動扱いは |ΔA|√k
非有界で不可)を受けた consult #18(Sol、`sol-t2bi-consult.md`)の裁定:
- **主張の弱体化が正道**: PTN-22 が消費するのは実 defect の jet 床と
  carrier 床であり、「4 次元 defect span 全体の strong compactness」は
  消費されない過剰目標 — critical path から外す(full-span 定理は将来の
  一般 FR4 資産として独立可)。
- **再設計 = 実 defect 限定の weak compactness**: f_n(実 defect、単位
  norm)と moving center ζ_n に対し **β_n := ‖J⁹_{ζ_n}f_n‖** を正本とし、
  head_good(liminf β ≥ ε — weak 極限 f_* ≠ 0、ord_{ζ_*} ≤ 9、compact-open
  収束で T2c の有限窓比較に十分)| head_overflow(typed candidate)の
  二択。撤回対象: 4 次元 limit span / defect Gram floor / graph operator
  precompactness / 全 v ∈ V_n の tail-tightness。
- **full-span を維持する場合の正道**(不採用 — 参考記録): J⁹-relative
  confluent secant compactification(configuration × secant plane の graph
  closure + collision blow-up + 一般化差分商列 + 強 weighted Fock の
  compact embedding)。heat relation 2∂_AΦ = ∂_B²Φ により単純な Hilb⁴ では
  jet image が rank drop するため追加 blow-up が必要。Wronskian ODE 正規化
  単独は衝突面の pivot 交代・次数落ちで一様化不能。
- **PS-9 bridge は独立 packet**(T2c-ov OVERFLOW-PS9-BRIDGE — T2c 後・
  T3 前): α/β の jet witness は PS-9 detected の要求(raw pair・window・
  zf・実二窓比の定数崩壊)と同値でない。実 defect 化 + 変換証明で
  detected | not_proven を返し、閉じなければ unresolved_head_overflow で
  止める(detected の勝手な生成禁止)。
- **係数規約の正本**: q(A, B; z) = (A/2)z² + Bz(Fock 可容 |A| < 1、
  (B3-4a) の ν = (ΔB, ΔA/2) と整合)。§8.20 撤回稿の e^{−A_cz²} は係数 2
  の誤り。e^{Az²/2} の Fock 係数幾何率は √|A|。weighted Fock ℱ_γ
  (‖f‖²_γ = Σ|a_k|²k!γ^{−k}、γ_s < γ_t で compact embedding、
  e^{Cz²/2}: ℱ_{γ_s} → ℱ_{γ_t}(γ_t ≥ γ_s + |C|)有界)は補助道具。
- **packet 再編**: T2b-i HEAD9-ACTUAL(2–3R)/ T2b-ii CARRIER-CHART
  (2–3R — defect 側義務を削除し carrier 完結 + 半箱供給)/ T2c FLOOR
  (3–5R — head_good のみ消費)/ **T2c-ov OVERFLOW-PS9-BRIDGE(2–4R —
  新設)**。合計 8–13 round 見込み。

### 8.21 GC-5-T2b-i HEAD9-ACTUAL(実 defect の moving-center J⁹ 二択 — **accepted、R-T2BIA R1 PASS、fixed SHA `e5de2f6`**)

**目的**: consult #18 の再設計。対象は **実 defect のみ** —
  f_n := (C_{1,n} + C_{2,n})/δ_n
(frame_input-v2.1([R-T2BII R1-02] で v2 から置換 — §8.22 (CC-5)。T2b-0 `7103b2e` の条件は同補題で充足)の変換後原子
から exact に構成、‖f_n‖_ℱ = 1、δ_n > 0(exact QR は atlas が exit 済み)。
f_n ∈ V_n は **finite-n exact membership** としてのみ記録する)。full-span
(V_n 単位球全体)の strong compactness・4 次元 limit span・defect Gram
床は**非目標**(§8.20 追記 — PTN-22 が消費しない)。

**(HA-1) 正本量**: 中心列 ζ_n ∈ D̄(t₀, R_col)(T2c の chain が供給する
moving center — window_geometry の compact 中心域)に対し
  **β_n := ‖J⁹_{ζ_n} f_n‖**
(J⁹_ζ := 0..9 階微分評価汎関数 vector。Fock 再生核の正則性により ζ ↦
J⁹_ζ は norm 連続・compact 中心域で一様有界 — (B3-4) 末尾の RKHS 規約と
同文、上界 C_R)。β_n ∈ [0, C_R]。

**(HA-2) 二択(部分列)**: 部分列上で
  **head_good: liminf β_n =: ε > 0** / **head_overflow: β_n → 0**
のちょうど一方(compact — [0, C_R])。ε は列ごとの存在のみ(chart 一様
下界は T2c の義務 — 本 packet は sequence 形)。

**(HA-3) head_good 枝(weak/compact-open 極限)**: ℱ の閉単位球は weak
compact — 部分列で f_n ⇀ f_*(weak)、ζ_n → ζ_*。J⁹ 評価汎関数は有限個の
norm 連続汎関数なので weak 収束と中心収束の合成で
  **J⁹_{ζ_n}f_n → J⁹_{ζ_*}f_***
(|⟨f_n, K_{ζ_n}^{(k)}⟩ − ⟨f_*, K_{ζ_*}^{(k)}⟩| ≤ |⟨f_n − f_*,
K_{ζ_*}^{(k)}⟩| + ‖f_n‖·‖K_{ζ_n}^{(k)} − K_{ζ_*}^{(k)}‖ → 0 — 第 1 項は
weak 収束、第 2 項は核の norm 連続性)。よって ‖J⁹_{ζ_*}f_*‖ ≥ ε > 0 ⟹
**f_* ≢ 0 かつ ord_{ζ_*}(f_*) ≤ 9** ✓。さらに単位球の weak 収束は、再生核
の局所一様有界性(compact 集合上 sup|f_n(z)| ≤ C_K)と正規族論法により
**compact-open 収束(全階導関数の内部一様収束込み)**へ移る — T2c の
有限窓上の jet/Taylor 比較にはこれで十分(norm 1 の strong 極限・span
所属は不要 — consult #18)✓。

**(HA-4) head_overflow 枝(typed candidate — 橋は別 packet)**:
  `head_overflow_candidate := (frame_input-v2.1 ref([R-T2BII R1-02] で
   v2 から置換)(実 raw defect の provenance — minimizer 実現問題は生じ
   ない: f_n 自体が raw pair 由来),
   ζ_n 列 ref, β_n → 0 の記録, weak 極限の記録(f_* = 0 か否かを含む))`
— **PS-9 detected はここでは生成しない**(jet witness と PTN-22 定数崩壊
の同値は未証明 — 変換は GC-5-T2c-ov の義務。橋が閉じるまで
`unresolved_head_overflow` で止まる — fail-closed)。

**(HA-5) 係数規約(正本化)**: q(A, B; z) = (A/2)z² + Bz、Fock 可容
|A| < 1(chart 箱は |A| ≤ 1 − δ_ℱ)。(B3-4a) の ν = (ΔB, ΔA/2)・T2b-0 の
d_frame/t と整合。weighted Fock ℱ_γ の型(§8.20 追記)は**登録のみ**
(本 packet では消費しない)。

**(HA-6) 出力契約**: `head_outcome-v1 := head_good(good_witness) |
head_overflow(head_overflow_candidate)`(branch constructor — (PS-9)
方式)、
  `good_witness := (frame_input-v2.1 ref([R-T2BII R1-02] で v2 から置換), ζ 列 ref, ε 下界 ref(列ごとの
   存在のみ), weak/compact-open 極限記録, ord_{ζ_*} ≤ 9 の記録)`
— fail-closed(field 欠落 = witness 不成立)。**T2c は head_good のみ
消費**(head_overflow は T2c-ov へ — 循環なし)。∎

**scope(非主張)**: full-span strong compactness・limit span・defect
Gram(非目標 — §8.20 追記)、carrier frame・半箱供給(T2b-ii)、chart
一様 jet 床・jet-to-window 定量鎖・projective order・carrier 床(T2c)、
overflow → PS-9 bridge(T2c-ov)、有効定数、人間による査読は未実施。

**注記(2026-11-05 — SIGMA0 P7、本文は不変)**: §8.45 (FB-1)(FB-2) により、§8.39
(IC-5) の入力(実 raw defect f_n^{raw}、ζ_n ∈ D̄(t₀, R_col))に対しては (HA-2) の二択は
常に head_good で、ε = liminf β_n ≥ σ₀^𝒢(a, b, t₀, R_col) > 0(列一様・c₀ 非依存 —
本節が「T2c の義務」とした下界の供給; 等号は非主張)。(HA-4) の head_overflow_
candidate はこの入力からは構成不能(field「β_n → 0 の記録」が充足できない)。
型は §8.46 (RU-4) head_outcome_adapter-v1.2。

**注記(2026-11-10 — P7-CONSUMER-CORRECTION、本文は不変)**: 上の注記(2026-11-05 — SIGMA0 P7)が引く §8.45 (FB-1)(FB-2) と
adapter の現行の読み・現行の型は §8.54 (PR-1)(PR-2)、§8.55 (PC-1)(PC-2)。

### 8.22 GC-5-T2b-ii CARRIER-CHART(carrier 側の完結と箱供給 — **accepted、R-T2BII R3 PASS、fixed SHA `ccb1b6d`**)

**目的**: consult #18 再編の第 3 packet。**carrier 側を完結**させる:
成分別 strong frame、⊕ block 対角 Gram の chart 一様床、**T2b-0 の箱前提の
供給(obligation 解消)**、中心・scale mapping。defect 側は T2b-i
(head_outcome-v1、`e5de2f6`)が既に閉じており本 packet は関与しない。

**(CC-1) 成分直交(再掲・消費)**: ℱ⊕ℱ で ⟨(u, 0), (0, v)⟩_⊕ = 0 —
carrier の joint Gram は **G_⊕ = diag(G₁, G₂) の block 対角**(§8.18
(B22-1) の存置部分を本 packet が正式に消費 — cross-child 項は carrier 側に
現れない)。

**(CC-2) 成分別 frame**: 各成分 C_{i,n}(step-0 安定化後 m_i ∈ {1, 2}
原子)に対し:
- **m_i = 1**: 正規化単原子 — chart 箱で ℱ-norm 連続、strong 収束
  (パラメタ収束 ⟹ 原子の ℱ-連続性 — (B3-3) の box 束縛と同文)。
  G_i = 1。
- **m_i = 2・分離**(within-child 合流 flag なし): 対距離下界 d₀ > 0 の
  閉 chart 上、正規化 2 原子の Gram は連続で対角外 |⟨φ_a, φ_b⟩| < 1 —
  compact 上一様 < 1 − c(d₀) ⟹ **G_i 一様可逆**。strong 収束は原子の
  ℱ-連続性から ✓。
- **m_i = 2・合流**: **(B3-4a) の 2 原子 Newton frame をそのまま消費**
  (accepted `87863cc` — 積分表示、ℱ-strong 極限 {e^{q*}, L_{ν̂*}e^{q*}}、
  L_{ν̂*} ≢ 0 非定数 ⟹ 極限独立。除数 t は T2b-0 node_scale_bridge の
  t_increment と同一物 — 座標整合は T2b-0 R2-02 で確定済み)。
極限独立 ⟹ G_{i,*} > 0(各境界点)。

**(CC-3) chart 一様 Gram 床(compact chart constructor 込み
[R-T2BII R1-01])**: carrier chart の **constructor を型で固定**する。
成分 i ごとに 2 型:
  `SEP_i(d₀) := {成分 i の 2 原子対: 変換後対距離 d_frame ≥ d₀、パラメタ
   ∈ K_{δ_ℱ²/2, C_B}((CC-5) の箱)}`(閉 — 距離下界・閉箱の共通部分)、
  `CONF_i(d₀) := {同: d_frame ≤ 2d₀、正規化方向 (t, ν̂) ∈ [0, t₀] × S³ に
   compact 化((B3-4a) の座標)}`(閉)
(m_i = 1 は単原子 chart — 閉箱のみ)。**d₀ は t₀/√5 以下に取る**
(bridge t ≤ (√5/2)d_frame と d_frame ≤ 2d₀ から t ≤ √5·d₀ ≤ t₀ —
CONF の (B3-4a) 適用域 t ≤ t₀ が帯全体で保証される [R-T2BII R2-01])。
帯 d_frame ∈ [d₀, 2d₀] は両 chart が重複被覆する(どちらの
frame も有効: SEP は d ≥ d₀ の一様 Gram、CONF は t ≤ t₀ の Newton frame —
境界遷移は被覆重複で処理し、単一 chart 内の frame 切替は行わない)。
K_χ(c₀) := (成分別 chart 型の積)×(係数単位球の閉部分集合
{|c_a| ≥ c₀ ∀a})— **c₀ > 0 ごとに閉 compact の有限積 ✓**
([R-T2BII R2-02] — 係数消滅面を「除外」するのでなく、**閉集合族
{K_χ(c₀)}_{c₀>0} で覆う**: atlas chart 枝(係数退化 flag = false)の部分列
は正規化係数の極限が非零なので liminf|c_a| > 0 — **c₀ witness**(有理
下界 ref)を chart 割当 record に持ち、当該列は十分先で K_χ(c₀) に入る。
rank-drop 極限列(flag = true)は atlas (AT-2) 行 1 が (i) へ exit 済みで
本 packet の定義域に入らない — 「境界で frame 次元が変わる」case は
どの K_χ(c₀) にも現れない ✓)。**support rank 一定**: chart 枝の部分列
では step-0 安定化で各 n の原子数が固定 ✓。以上で consult #17
§5 の (a)(b) が実体化し、(c) frame map の ℱ-norm 連続 / strong 収束
((CC-2))、(d) 全境界点の極限独立((CC-2))、(e) strong section
(T2b-0)と併せ、x ↦ λ_min G_⊕(x) は下半連続 — compact 上の inf が各点
正値から **inf_{K_χ(c₀)} λ_min G_⊕ > 0**(c₀ ごとの chart 定数 — 有効値
非主張。背理法
版: λ_min → 0 の列 → strong frame 収束で G → G_* > 0 と矛盾 — (B3-4) の
Gram 鎖と同文)✓。**carrier に overflow locus は存在しない**(成分 ≤ 2
原子で全境界点の frame が strong に閉じ独立 — defect 側の α/β の様な
質量逃避機構が生じない。consult #17 §5 の「α ≥ ε_χ subchart 分割」は
carrier には不要)。

**(CC-4) carrier strong 極限と成分消滅 flag**: ‖𝐂_n‖_⊕ = 1 と (CC-3) の
Gram 床 ⟹ 係数有界 ⟹ 部分列で **𝐂_n → 𝐂_* strong、‖𝐂_*‖_⊕ = 1**。
成分消滅 flag(‖C_{i,*}‖ = 0 の側)は部分列で安定し、atlas の outer
routing([1:0]/[0:1])と整合(消滅側の g への影響の解析は T2c の分母床の
義務 — 本 packet は flag の安定化のみ)。

**(CC-5) 箱供給補題(T2b-0 obligation の解消 — Möbius margin)**:
T2b-0(`7103b2e`)の半箱前提(|A_j| ≤ (1−δ_ℱ)/2)は**不要に強い**。
正しくは: raw 標準箱 **|A_j| ≤ 1 − δ_ℱ、|B_j| ≤ R_ℱ**((B3-1)/§8.9 追記
の standing 束縛)から、pivot の metaplectic 正規化(squeeze で
A_pivot → 0、Weyl で B_pivot → 0 — FR §8.4 の normal form 化)後の
変換後係数が
  **1 − |A′_j| ≥ (1 − |A_j|)(1 − |A_p|)/(1 + |A_j||A_p|) ≥ δ_ℱ²/2**
(disk の Möbius 縮小率 — 初等: squeeze の A への作用は単位円板の Möbius
変換 A ↦ (A − A_p)/(1 − Ā_pA)、|A′| ≤ (|A| + |A_p|)/(1 + |A||A_p|) と
1 − その右辺 = (1−|A|)(1−|A_p|)/(1+|A||A_p|))、
**|B′_j| ≤ C_B := R_ℱ/Δ + 2R_ℱ/√Δ**(Δ := δ_ℱ(2 − δ_ℱ) — FR G8-b/c の
squeeze/Weyl 作用式からの明示 bound [R-T2BII R1-02]: squeeze の分母
1 − |A_p|² ≥ Δ と Weyl 混合項の √ 重み)を満たす — すなわち**変換後 4
原子は K_{δ_ℱ²/2, C_B} に属す**(Fock-admissible ✓)。
**versioned 置換(完全型 — GCRouteRecord v3→v4 前例と同方式
[R-T2BII R1-02])**:
  `frame_input-v2.1 := (atlas_witness-v1 参照(chart 枝),
   chart_sublabel((AD22-3)), common_gauge_record-v1.1)`
  `common_gauge_record-v1.1 := common_gauge_record-v1 の
   half_box_premise field を
   standard_box_premise(検証規則: record 生成時に各原子の
   |A_j| ≤ 1 − δ_ℱ、|B_j| ≤ R_ℱ を verified — evidence = (B3-1)/§8.9
   追記の standing 束縛 ref)+ box_supply_ref(本 (CC-5) 補題)で置換した
   もの — **他 field(pivot_leaf・section_id・U_n・scalar 吸収表・変換後
   原子表・**section_param_bound_ref**(T2b-0 の section 消費条件 —
   [R-T2BII R2-03] で列挙に明示)・all_atoms_in_K・strong_section・
   root_scale_limit・node_scale_bridge)はすべて不変(型不変条件)**`
(v2 定義本文は不変 — 下流の正本は v2.1。**consumer の完全置換**: §8.21
(HA-1)/(HA-6) と本 §8.22 の frame_input-v2 参照は v2.1 に置換
[R-T2BII R1-02 — reviewer 指示による versioned 置換、[R-GC4A5A0 R3-01]
前例]。T2b-0 の条件付き constructor の条件は standard box(standing
束縛)+ 本補題で充足される — obligation 解消)。

**(CC-6) raw 再主張系(pointwise gauge 移送の禁止 — EW-B 準拠
[R-T2BII R1-03])**: gauge unitary は pointwise growth を保存しないため、
**空間座標の対応写像は定義しない**(旧 center_scale_map 案は撤回 —
FR §8.4 が与えるのは (A, B) パラメタ作用と Fock unitary であり座標 affine
map ではない)。代わりに **raw 再主張**で接続する:
- **(CC-6a) defect の raw 系**: §8.21 (HA-1)–(HA-3) の論証は f の
  provenance(原子構造・箱・gauge)を一切使わない(単位 norm・weak
  compact・核 norm 連続のみ)。よって **raw defect
  f_n^{raw} := (B̃₁ + B̃₂)/‖B̃₁ + B̃₂‖_ℱ と raw 中心 ζ_n ∈ D̄(t₀, R_col)
  に対しても同文で成立**(本 packet が系として主張 — 証明は (HA-3) の
  逐語適用。**T2c はこの raw 版のみを消費**し、gauge 後版との pointwise
  同一視は行わない)。
- **(CC-6b) carrier frame の raw 引き戻し**: (CC-2) の frame は gauge 後
  空間で構成されるが、strong section U_n → U_*((AD22-2))により
  **w^{raw}_{ℓ,n} := U_n^{-1}w_{ℓ,n} は raw 空間で ℱ-strong 収束し、Gram
  は unitary 不変で (CC-3) の床がそのまま移る**((B3-4) の
  w = U^{-1}v 鎖 [GCBORD3R5-02] と同文 — pointwise 移送は不要、strong
  収束と Gram のみを運ぶ)。
- 型: `raw_restatement := (raw defect 定義 ref, (CC-6a) 系 ref,
  引き戻し frame 記録((CC-6b)), 検証: 「T2c の全消費は raw 座標」flag)`
(暗黙換算の禁止 — R-GC4A5A R1 finding 6 の系譜)。

**(CC-7) 出力契約(typed constructor — [R-T2BII R1-04])**:
`carrier_witness-v1 := (frame_input-v2.1 ref,
 成分別 frame 記録(m_i・chart 型(SEP/CONF/単原子)・strong 収束 ref),
 floor_checked(chart ref, (CC-3) の下半連続 inf 論証 ref — evidence なし
 では構成不能),
 vanish_flag := **none(evidence: 両成分の norm 極限が正である検証 ref +
 atlas outer routing 不在の検証)**| one_sided(side ∈ {[1:0], [0:1]},
 evidence: 消滅側成分の norm 極限 ref + **atlas outer routing との一致
 検証**(不一致 = 構成不能))— 全 variant が checked
 [R-T2BII R2-04],
 raw_restatement((CC-6) — 検証 flag 込み))`
— fail-closed は **checked constructor 方式**(evidence 引数なしの
constructor は型に存在しない — (PS-9) 方式)。**T2c の消費 branch を型で
明示**: T2c は (head_outcome-v1 = head_good) × (carrier_witness-v1 の
raw_restatement 検証済み)の対のみを消費する(head_overflow × 任意は
T2c-ov へ)。〔[R-T2C R7-01] reviewer 指示による追記(in-place、前例
[R-T2BII R1-02]): T2c の消費はさらに **floor_input-v1(§8.23)経由で
vanish_flag = none に限定** — one_sided variant の routing は T3 の明示
義務(§8.23 消費契約)。〕∎

**scope(非主張)**: 分母床 m_C の値と一様性・jet-to-window 定量鎖・
projective order(T2c)、overflow bridge(T2c-ov)、有効定数、人間による
査読は未実施。

**注記(2026-11-06 — CONVENTION-NOTE、本文は不変)**: (CC-5) standard_box_premise の係数の座標規約は
§8.50 (CN-1)(CN-3) を参照。

### 8.23 GC-5-T2c BORD22-FLOOR(chart 床・量的連鎖・projective order — **accepted、R-T2C R8 受理 SHA `15b272e`**)

**目的**: consult #18 再編の最終 proof packet。head_outcome-v1(T2b-i
`e5de2f6` — (CC-6a) の raw 版)と carrier_witness-v1(T2b-ii `ccb1b6d`)を
消費し、chart ごとの **defect jet 床 σ₀ / carrier 床 m_C の存在(または
overflow candidate の構成)**、**projective order ν ≤ 9**、量的連鎖を張る。
本 packet の受理で **BORD-22(T2 chain)完成**。(PTN-22) の二窓 Remez
合成は T3、overflow → PS-9 bridge は T2c-ov(非主張)。

**入力バンドル型** [R-T2C R5-02]: 上流の accepted 型(atlas_witness-v1 /
frame_input-v2.1 / carrier_witness-v1)は c₀ を field として保持しない
ため、本 packet の chart 参照は次のバンドル型で行う(上流型は不変更 —
c₀ の evidence 実体は §8.22 (CC-3) の coefficient lower-bound c₀ witness
構成):
  **floor_input-v1 := (provenance := (θ 列 ref, ζ 列 ref, 部分列
  selector), atlas_witness-v1 ref(chart 枝), c₀ witness((CC-3) の
  K_χ(c₀) 族所属 evidence — 下界値 c₀ 込み), frame_input-v2.1 ref,
  carrier_witness-v1 ref(raw_restatement 検証済み、**vanish_flag = none
  限定** — one_sided variant は K_χ(c₀) の係数下界との両立が未証明のため
  本 packet の消費対象外で、one_sided pair の routing(lower-rank 面接近
  の atlas exit 等)は T3 の明示義務 [R-T2C R6-03]), head_outcome-v1 ref,
  **checked_same_provenance**(全 ref が同一 provenance — 同一 chart・
  同一 raw pair 列・同一 ζ 列・同一部分列 — から導出されたことの検証
  constructor [R-T2C R6-01]))`。
以下「chart ref(c₀ witness 込み)」はすべて floor_input-v1 への参照 —
FL22-3/FL22-4 の分子(jet 床)と分母(carrier 床)は
checked_same_provenance により**同一列で消費される**ことが型で保証される。

**(FL22-1) chart 別 defect jet 床の二択([R-T2C R1-01] で量化を型固定)**:
**量化の型**: `admissible pair := (θ 列(実 config — 各 θ_n は
t3_witness/window_geometry 持ち、atlas chart 枝 χ・c₀ witness 付き —
**枝が χ で一定の列(全要素が χ witness を持つ)**), ζ 列(compact
中心域 D̄(t₀, R_col) 内))`。**c₀ は量化の固定パラメータ** [R-T2C
R4-02]: admissible pair は **c₀ witness が固定値 c₀ 以上のもの**に限る
(σ₀(χ, c₀)・m_C(χ, c₀, ρ) は (χ, c₀) ごとの主張 — これで両対角列は
threshold 以降**単一の compact K_χ(c₀) 内**に留まり、(CC-3) の閉性・
Gram 床・strong compactness が適用可能。pair ごとに c₀^{(k)} → 0 となる
列は本量化の対象外 — その routing は消費契約の violation_sequence 型で
T3 義務として扱う)。**inf は chart
点(閉包点)ではなく admissible pair 全体を走る** — 閉包の非実現点
(t = 0 面等)は量化に現れない(稠密性論法は不要):
  **σ₀(χ, c₀) := inf{liminf_n β_n^{raw}(θ, ζ) : admissible pair}**。
二択:
- **σ₀ > 0(床成立)**: chart 定数として登録(有効値非主張)。
- **σ₀ = 0**: 各 k で liminf < 1/k の pair (θ^{(k)}, ζ^{(k)}) を取り、
  各々から β < 1/k を実現する添字を選ぶ**対角列**(θ^{(k)}_{n_k},
  ζ^{(k)}_{n_k})を作る — **添字は各 pair の K_χ(c₀) 所属 eventual
  threshold N^{(k)}((CC-3) の「十分先で K_χ(c₀)」)より後から選ぶ**:
  liminf < 1/k は「β < 1/k を実現する添字が無限個ある」ことなので
  N^{(k)} 以降にも必ず存在する [R-T2C R3-03] — 対角列は**実 config の admissible T3 列**
  (各要素が実 config — 元 pair の要素だから)で β → 0。**全要素が χ 枝の
  実現 config**(量化が χ の admissible pair に限られ、枝は構成上一定 —
  **atlas 再通過は不要**で lower-rank / exact-QR への exit は起こり得ない
  [R-T2C R2-05])。したがって各要素の χ atlas witness・c₀/box data が
  **frame_input-v2.1 の型をそのまま満たし**、T2b-i の **head_overflow 枝の
  実現**として head_overflow_candidate を χ 内で構成、T2c-ov へ送付(**本 packet はここで
  停止し床を主張しない** — fail-closed。overflow の空性証明はしない、
  consult #18 の循環切断)。
以下 (FL22-2)–(FL22-5) は σ₀ > 0 の chart(または head_good 部分列)上の
主張。

**(FL22-2) carrier 床 m_C(raw 側・ρ-erosion core + 移動円板 Hurwitz
[R-T2C R1-02][R1-03][R2-01][R2-02])**: 対象は **raw 正規化 pair
𝐁̂_n := 𝐁̃_n/‖𝐁̃_n‖_⊕**(gauge 側 𝐂_* への (AT-3) 適用はしない — EW-B)。

**(a) core の定義(ρ-erosion)**: pair の各 n と ρ > 0 に対し。m_C の
量化域は型で固定する [R-T2C R6-02][R7-02]:
  **admissible_pair_ρ := admissible pair((FL22-1) の型 — χ 枝一定・
  c₀ 固定)+ eventual ρ ≤ r_{S,n} evidence(十分先で ρ ≤ r_{S,n})**
— r_S は window witness の pair ごとの量なので共通下界は仮定せず、
eventual 条件を型の field として束縛する。(b) の margin min(ρ, r_{S,n})
= ρ は threshold 以降で成立
  **W_core,n(ρ) := closure{t ∈ W_reg,n : dist(t, ⋃_c U_{c,n} ∪ Σ_n) ≥ ρ}**
— W̄ 内の有界閉集合なので **compact、min は達成される**(W の左閉右開
規約は closure で処理 — 追加される極限点も dist ≥ ρ を保つ [R-T2C
R2-02])。空なら min := +∞(当該 n は寄与しない)。**core の非空性と
帯域 W_reg ∖ W_core(ρ) の処理(bubble 近傍 routing)は T3 の hop 幾何の
義務**として witness に記録(本 packet は ρ ごとの床のみ主張)。

**(b) 点ごとの円板 zero-freeness**: t ∈ W_core,n(ρ) と B̂_{i,n} の任意の
零点 z_j について、(AT-3) の checked_zero_free membership より
Re z_j ∈ ⋃_c U_{c,n} ∪ Σ_n(W-relevant — **U_c membership しか与えないが
t の側が集合 ⋃U ∪ Σ から距離 ≥ ρ にいる**ので十分 [R-T2C R2-01])または
dist(Re z_j, W) ≥ r_S(非 W-relevant)。いずれでも
  **|z_j − t| ≥ |Re z_j − t| ≥ min(ρ, r_{S,n}) = ρ**(threshold 以降
  [R-T2C R6-02])
— 実部距離が複素距離の下界(Im 方向は無条件)なので、**B̂_{i,n} は複素
円板 D(t, ρ) 上 zero-free**。

**(c) sequence-inf と移動円板矛盾論法**:
  **m_C(χ, c₀, ρ) := inf{liminf_n min_{W_core,n(ρ)} max_i|B̂_{i,n}| :
  admissible_pair_ρ}**([R-T2C R7-02] — 量化は evidence 付き pair のみ。
  evidence を持たない pair は m_C の量化外で、その消費は T3 の routing
  義務)。
これが 0 と仮定する。対角列(実 config — 全要素 χ 枝、atlas 再通過不要。
**添字は各 pair の K_χ(c₀) 所属 threshold 以降から選ぶ** — liminf の低値
実現添字は無限個あるので threshold 後にも選べる [R-T2C R3-03])で min
達成点 t_m ∈ W_core,m(ρ) を取り max_i|B̂_{i,m}(t_m)| → 0。**raw
strong 極限**: (CC-6b) の引き戻し frame の raw ℱ-strong 収束と Gram 床は
K_χ(c₀) 所属の**要素ごと一様性質**なので対角列にそのまま適用でき、部分列
で 𝐁̂_m → 𝐁̂_* strong(‖𝐁̂_*‖_⊕ = 1)、t_m → t_*(W̄ compact)。十分先で
D(t_*, ρ/2) ⊂ D(t_m, ρ) なので各 B̂_{i,m} は**固定円板 D(t_*, ρ/2) 上
zero-free**、strong ⟹ 局所一様収束(RKHS)⟹ **Hurwitz**: 各成分極限は
D(t_*, ρ/2) 上 zero-free か恒等零。両成分は t_* で消える(max → 0 の
極限値)から zero-free 側は不可能 ⟹ 両成分とも円板上恒等零 ⟹ entire 関数
の一致定理で全平面恒等零 ⟹ ‖𝐁̂_*‖_⊕ = 0 ≠ 1 **矛盾** ⟹
**m_C(χ, c₀, ρ) > 0**(各 ρ で・無条件 — carrier に overflow 機構がない
ため二択不要 ✓。可変 W_reg,n 上の Hurwitz や固定領域の下半連続は不使用
[R-T2C R2-02])。上界 M_C は box の RKHS 評価(sup ≤ C_R‖·‖_ℱ)から ✓。

**(FL22-3) 量的連鎖(raw 座標・eventual 形 [R-T2C R1-04])**: σ₀ > 0 の
chart 上、任意の admissible pair は liminf β_n ≥ σ₀ を満たすので、
**十分大きい n で**
  **‖J⁹f_n^{raw}(ζ_n)‖ = β_n ≥ σ₀/2 ≥ (σ₀/(2C_R))・sup_{D̄(t₀,R_out)}
  |f_n^{raw}|**
(消費可能な床は σ₀/2 — 「全 n で ≥ σ₀」は liminf からは出ない(反例
β_n = σ₀ − 1/n)。eventual 形は T3 の対偶/chain 消費に十分)。
**g への正確な接続(δ の消去)**: 恒等式
  **g_n(t) = δ_n・|f_n^{raw}(t)| / max_i|B̂_{i,n}(t)|**、
  δ_n := ‖B̃₁+B̃₂‖_ℱ/‖𝐁̃_n‖_⊕
(f^{raw} = (B̃₁+B̃₂)/‖B̃₁+B̃₂‖、B̂ = B̃/‖𝐁̃‖_⊕ — 全て raw)。δ_n は
**t に依らない共通因子**なので、二窓比 ‖g‖_W/‖g‖_S では**厳密に相殺**
する — T3 が消費するのは f^{raw} の jet 床(分子)と carrier 床(分母、
W_core(ρ) 上 — core 非空性と帯域 routing は T3 義務)のみで δ は現れない
✓。**carrier 床も eventual 形** [R-T2C R3-02]: m_C(ρ) は inf-liminf 型
なので pointwise には使えず、任意の admissible pair で liminf min ≥
m_C(ρ) から **十分大きい n で min_{W_core,n(ρ)} max_i|B̂_{i,n}| ≥
m_C(ρ)/2**(消費床は m_C(ρ)/2 — defect 側の σ₀/2 と同じ半減 eventual
規約。上界側は pointwise: max_i|B̂_{i,n}| ≤ C_R‖B̂_{i,n}‖_ℱ ≤ C_R =: M_C
は RKHS 評価で全 n 成立)。**hop 幾何(S, W, s)への接続は
T3 の義務**(本 packet は床の存在のみ)。

**(FL22-4) projective order ν ≤ 9(主張域 = W_core(ρ)、defect-order 形
[R-T2C R1-05][R2-04])**:
対象は **reduced pair 𝐁̃**((PS-1) — g の比較対象。raw 共通因子 D は
(F2²-4) で g から exact に消えており本節に現れない)。head_good 部分列の
弱極限 f_*((HA-3) raw 版 — f_* ≠ 0、ord_{ζ_*}(f_*) ≤ 9)と raw carrier
極限 𝐁̂_* に対し、**ν を defect order で直接定義**:
  **ν_{ζ_*} := ord_{ζ_*}(f_*) − min_i ord_{ζ_*}(B̂_{i,*})**。
**和の極限 F_* = lim(B̂_{1,n}+B̂_{2,n}) は経由しない** [R-T2C R2-04]:
B̂_{1,n}+B̂_{2,n} = δ_n·f_n^{raw}((FL22-3) の δ_n)で **δ_n の下界は
主張されず**、δ_n → 0 なら和の極限の ord は ord(f_*) と一致しない。
しかし T3 が消費する g の分子は (FL22-3) の恒等式で δ_n·|f^{raw}| —
**δ は二窓比で厳密相殺**するため、T3 に必要なのは f_* 側の ord(jet 床
経由)と carrier 側の ord のみで、**和の ord はどこにも使われない**。
**中心と core の型接続** [R-T2C R3-01]: ν の主張は **core-interior 中心
の pair(十分先で ζ_n ∈ W_core,n(ρ) が成立 — witness に記録)に限る**
(ζ 列の一般域は D̄(t₀,R_col) — core 外中心の pair は本 packet 非主張で、
bubble / collar 側 hop は T3 の routing 義務)。このとき (FL22-2)(b) より
各 B̂_{i,n} は D(ζ_n, ρ) 上 zero-free、ζ_n → ζ_* だから十分先で
D(ζ_*, ρ/2) ⊂ D(ζ_n, ρ) — 固定円板 D(ζ_*, ρ/2) 上で Hurwitz: 各成分極限
は**恒等零 or 円板上 zero-free**。両成分恒等零は ‖𝐁̂_*‖_⊕ = 1 に矛盾する
ので、非恒等零の成分は ζ_* で非零(floor input は **vanish_flag = none
限定** [R-T2C R6-03] — one_sided は消費対象外)⟹
**min_i ord_{ζ_*}(B̂_{i,*}) = 0** ⟹
**ν_{ζ_*} = ord_{ζ_*}(f_*) ≤ 9** ✓。**cluster U / CZB / Σ 域の中心は
本 packet の主張域外** — これらは (AT-3) 被覆により T3 の hop 幾何から
除外・移管され(W_reg + collar 側で Remez を張る)、bubble 内部の解析が
必要になる場合は T3 が (PS-5) inner chart を消費する(𝐁̃ の近接共通零点の
inner scaling・極限移送は (PS-2)/(PS-5) の型のまま — 本 packet 非主張
[R-T2C R1-05]: 旧稿の「還元」文言は撤回)。
**3+1 mixed-span valuation lemma(consult #17 obligation の解消)**:
HEAD9-ACTUAL 設計では ord ≤ 9 が (HA-3) で **chart 非依存に**出るため、
span 別 valuation は不要化された(obligation discharge)。記録として初等
証明も付す: v = P e^{p} + c e^{q}(deg P ≤ 5、q − p ≢ const)なら
(D − q′)v = (P′ + P·(p − q)′)e^{p} は(deg ≤ 6 多項式)× e^p なので
ord((D − q′)v) ≤ 6、微分は ord を高々 1 下げるので **ord(v) ≤ 7 ≤ 9** ✓。

**(FL22-5) 対偶と BORD-22 headline(chain 消費形)**: 任意の admissible
T3 列は、(AT)(atlas)により lower-rank / exact-QR exit または chart 枝に
入り、chart 枝では (FL22-1) の二択により
  **(good) jet 床 σ₀ + carrier 床 m_C + ν ≤ 9 が成立** /
  **(overflow) head_overflow_candidate が T2c-ov へ送付される**
のちょうど一方。対偶形(TN-3 型): 床成立 chart では「深く消える列」は
存在しない — **eventual 一様比較** [R-T2C R2-03]: 任意の admissible pair
で十分大きい n において ‖J⁹f_n(ζ_n)‖ ≥ (σ₀/(2C_R))・sup|f_n|((FL22-3)
の eventual 形 — 全 n の強形は主張しない)。∎
**消費契約(eventual → pointwise の橋の型)[R-T2C R3-04][R4-03]**:
(PS-7) の登録 interface は pointwise 二窓不等式で eventual 型を持たない
ため、floor_witness-v1 の消費は**列-矛盾 schema に型固定**し、schema の
入力を型で縛る:
  **violation_sequence-v1 := (floor_input-v1 ref(checked_same_
  provenance で本 θ/ζ 列に束縛 — carrier_witness.vanish_flag = none を
  継承 [R-T2C R7-01]), θ 列 ref(各要素の t3_witness・
  window_geometry・χ atlas witness — **wzf_cover.checked_zero_free
  evidence 込み**(FL22-2 の円板論法の入力)), ζ 列 ref(D̄(t₀, R_col)
  所属 evidence), chart 安定化 evidence(atlas chart 有限性による部分列
  抽出), 共通 c₀(固定 — 全要素の (CC-3) c₀ witness ≥ c₀), K_χ(c₀)
  eventual threshold, core 非空性 evidence(**同一 ρ・同一 threshold
  以降で eventual に成立**), core-interior 中心 flag(十分先で
  ζ_n ∈ W_core,n(ρ)), **ρ ≤ r_{S,n} eventual evidence** [R-T2C R6-02],
  **head_outcome = head_good(good_witness ref — f_* ≠ 0・ord ≤ 9)**
  (head_overflow 列には本 schema を付けられない — 型で排除 [R-T2C
  R5-03]), raw_restatement 検証 ref, **checked_same_provenance**
  (good_witness・raw_restatement・carrier witness が本 field の θ 列・
  ζ 列・同一部分列から導出されたことの検証 constructor [R-T2C R6-01]),
  違反度 → ∞ 記録)` [R-T2C R5-04]。
T3 は「(PTN-22) の一様定数が存在しない」と仮定して違反 config 列を抽出
し、**violation_sequence-v1 を構成できた場合に限り**違反列が (χ, c₀) の
admissible pair を成して eventual 床(β_n ≥ σ₀/2、min max ≥ m_C(ρ)/2)
が十分先で適用され、違反度 → ∞ と矛盾 — 矛盾法は tail のみを使うため
有限初期区間の吸収は schema に内蔵され、pointwise な (PS-7) 不等式は
「一様定数の存在」としてこの矛盾から導出される。**witness の各 field が
構成できない違反列(c₀^{(k)} → 0 / core 空 / 中心が core 外)の routing
は T3 の明示義務**(rank-drop 面接近は atlas exit 行・bubble/collar 側は
inner chart / hop 幾何 — 本 packet 非主張)。導出の実行は T3 の義務、
消費経路の型のみここで登録 [R-T2C R4-03]。
**出力契約**: `floor_witness-v1 := (chart ref(c₀ witness 込み),
 outcome := floored(σ₀ 存在 ref, m_C(ρ) 存在 ref(ρ 記録、量化 =
 admissible_pair_ρ [R-T2C R7-02]、core 非空性義務 = T3), M_C ref, ν ≤ 9 記録(defect-order 形、**core-interior 中心
 flag** [R-T2C R3-01]), 連鎖不等式記録(**defect・carrier 両側 eventual
 形 flag 付き**(σ₀/2、m_C(ρ)/2)、消費 = violation_sequence-v1 経由の
 列-矛盾 schema 限定 [R-T2C R3-04][R4-03]))| deferred(head_overflow_candidate ref —
 T2c-ov 送付記録)、raw_restatement 検証 flag((CC-6)))` — fail-closed
(branch constructor 方式)。T3 は floored のみ消費。

**scope(非主張)**: (PTN-22) の二窓 Remez 合成と C₂₂(T3)、overflow →
PS-9 detected の橋(T2c-ov)、overflow の空性、有効定数、COND9
reduction・A.5b/A.5c/A.6、人間による査読は未実施。

**追記(consult #19、Sol、2026-08-22 — T3 骨格裁定)**: 受理後の T3 着工
諮問に対する裁定。(i) **単一 T3 packet は却下** — T3a0 PTN-LOWER-FACE /
T3a PTN22-ROUTE / T3b PTN22-SCALE-HOP / T3c PTN22-REMEZ-CLOSE の 3+1
分割(§4 台帳)。(ii) **最危険点の更新**: T2c が固定 (χ,c₀,ρ) 内の床を
確保した結果、危険は境界パラメータへ移動 — 危険度順に (1) ρ/r_S・bubble
scale の縮退(s_n→0 で固定 ρ 不存在 — 主縮小 regime、T3b)、(2) c₀→0 の
lower-rank projective 境界(**BORD-3/TN-3 は PTN-22 の lower-rank 版では
ない** — 暗黙使用は完全な循環。support rank の well-founded induction +
rank ≤ 3 base 定理 T3a0 の先行受理で切断)、(3) core 空/Σ handoff の
有限 scale-neutral cover、(4) one_sided(固定 (χ,c₀) + Gram 床 ⟹ 両成分
生存の短補題で c₀→0 枝へ吸収 — 「g→1 だから自明」処理は却下)、(5) 通常
の Remez 代数。(iii) **指数 9 の出所の確定**: head_good の J⁹ +
projective order ν ≤ 9 + interval-rescaling Remez **一回** — 補題 G の
乗法窓は周波数 gap の閾値窓であり (L_C/s)⁹ の指数源ではない(用語注意)。
hop ごとの order-9 Remez は (L/s)^{9N_hop} を生むため却下 — bubble/
collar/handoff は bounded-overlap・同 scale 移送として定数のみ払う。
(iv) **中心の構造的不一致**: S は collar 内にあり自然な source 中心は
通常 W_core 外 — jet 用中心 ζ_S と projective 用中心 ζ_P を分ける schema
v2、または scale-neutral hop の中心移送補題が必要(単一中心の暗黙同一視
は却下)。(v) **着工指示**: T3 本文の前に **T3a0 の lower-rank projective
statement と T3b の scale-covariant floor statement の 2 本だけを正確に
起こす**(→ §8.24)。総見積 14–24R(計画値 16–20R)。

**注記(2026-11-05 — SIGMA0 P7、本文は不変)**: (FL22-1) の各 admissible pair は
liminf_n β_n^{raw} ≥ σ₀^𝒢(a, b, t₀, R_col) > 0(無条件 — §8.45 (FB-3)(i)、t₀ はその
pair の中心)。chart 水準の σ₀(χ, c₀) > 0 は (U_chart) 付き((FB-3)(ii); §8.46
(RU-3)(ii))、対角列は候補の型を満たす限り構成不能(§8.46 (RU-3)(i))。σ₀^𝒢 と本節
の σ₀(χ, c₀)/2 は別の量(§8.45 (FB-1))。(U_chart) の open item は §8.46 (RU-3)(iii)。

**注記(2026-11-10 — P7-CONSUMER-CORRECTION、本文は不変)**: 上の注記(2026-11-05 — SIGMA0 P7)が引く §8.45 (FB-1)(FB-3)(i) の
現行の読みは §8.54 (PR-1)、§8.46 (RU-3) の読みは §8.55 (PC-1)。

### 8.24 GC-5-T3 statement 登録(consult #19 着工指示 — TS-1/TS-2、登録のみ・証明非主張。**accepted、R-T3S R7 受理 SHA `dfc572b`**)

**目的**: consult #19 (v) の指示に従い、T3 本文着工前に危険度上位 2 点の
**statement を正確な型で登録**する(PTN-SPEC 方式 — 主張はしない。証明
義務はそれぞれ T3a0 / T3b)。

**補助型の登録(上流 accepted 型からの導出 — 上流本文は不変更)
[R-T3S R4-01][R4-02]**: TS-1 が参照する 2 つの object は上流に型として
存在しないため、accepted な step0_record((AT-0))の field から**導出
constructor** で定義する:
- **`c0_witness-v1`(config-level — chart-level の (CC-3) c₀ witness と
  区別)** := `(config ref, step0_record ref(raw 合算係数 c̄_k の exact 値
  — 安定化後の生存 ≃ 類 k), gauge_transform_ref := (§8.19 common_gauge_
  record-v1.1 の **scalar_absorption_table**(係数吸収の記録 — 係数変換
  c̄_k ↦ c̃_k の源はこちら)+ **transformed_atom_table**(変換後の原子
  (B, A) パラメータの記録 — 類 label k と原子の対応付けに使う)[R-T3S
  R6-01]。chart 枝 χ の config は T2b-0 adapter の入力なので両 field を
  必ず持つ), **c₀(config) := min_k |ĉ_k|、ĉ := c̃/‖c̃‖₂**((CC-3) と**同一
  座標**: scalar absorption 後の係数を係数単位球 ‖·‖₂ = 1 に正規化 — 正規化
  は計算で定まり追加 evidence 不要。生存類は c̃_k ≠ 0 なので c₀(config) > 0),
  rank_drop_flag(AT-2 行 (i) の判定 ref — true でも構成可能: 係数退化列を
  定義域から外さないのが本型の目的))` — constructor
  `derived_from(step0_record ref, scalar_absorption_table ref,
  transformed_atom_table ref, AT-2 判定 ref)`(step0 単独からは導出しない
  — 係数変換・原子対応・判定は別 accepted 型の field [R-T3S R5-02]
  [R6-01])、field 欠落 = 構成不能。**座標の同一性は定義で
  固定**(c₀(config) は (CC-3) の係数球上の量そのもの)なので、(CC-3) の
  chart-level c₀ witness「安定化部分列上 inf_n c₀(config_n) ≥ c₀」との関係
  は座標変換なしの inf 関係のみ — その検証(inf ≥ c₀ の evidence 照合)が
  T3a の義務。c₀^{(n)} → 0 は c₀(config_n) → 0 の意味で読む。
- **`prune_record-v1`** := step0_record の**射影**(消去 list は**空でも
  よい** [R-T3S R5-01]): `(step0_record ref, pruned_classes := 消去された
  ≃ 類の list(各要素: child label ∈ {1,2}, 類 id, 合算係数 = 0 の exact
  evidence ref — step0_record の合算係数 field; within-child の類消去も
  含む), support_before(prune 前の原子 label 集合), support_after(prune
  後), active_children_nonzero 判定 ref)` — constructor
  `derived_from_step0(step0_record ref)`。消去 child label は**導出量**:
  child i が dead ⟺ その全類が pruned_classes に含まれる。
- **`lower_rank_record-v1`(AT-2 行 (i) exit の全域型)** := `(prune_record-
  v1, support_rank_record := (m₁, m₂ := 各 child の生存 ≃ 類数, r := m₁ +
  m₂ ≤ 3), 生存構造 := two_children(m₁, m₂ ≥ 1)| one_component(i*)
  (m_{3−i*} = 0 — 導出))`。行 (i) の両 sub-case — **child 恒等零**(prune で
  m_i = 0)と**両 child 非零の support rank ≤ 3**(pruned_classes が空
  または within-child のみ)— を共に覆い、全 exit で構成可能(step0_record
  は常に存在する)✓。atlas_witness-v1 の lower-rank exit が持つ
  「redispatch record」は、本 packet 以降 **lower_rank_record-v1 を必須
  field として含む**(§8.17 の型は不変更 — 拡張は下流の消費契約として
  本節に登録: (AT-2) 行 (i) exit を T3a0 が消費する際 lower_rank_record-v1
  を構成できなければ lower_face_input-v1 は不成立、fail-closed)。

**(TS-1) T3a0 PTN-LOWER-FACE statement(support rank ≤ 3 の projective
二窓比較 — well-founded induction base)[R-T3S R1-01][R1-02]**:
- **closed-world 定義**(すべて構成子付き):
  - `rank_r_config-v1 := (r ∈ {1, 2, 3}, 親 T3 config ref(admissible
    T3 列の要素 — t3_witness 持ち), step-0 prune 後の**生存 raw pair**
    𝐁_r(§8.17 行 (i) — active_children_nonzero が false の child は除去、
    within-child ≃-class の総数 = r), **reduced pair** 𝐁̃_r(𝐁_r から
    (PS-1)/(PS-2) の exact 共通因子 D_r を消したもの — D_r は面上で再計算し
    親の stratum_record を流用しない — **型束縛** [R-T3S R2-02][R3 補足]:
    `stratum_record_r` := (PS-2) の stratum_record と**同名 field** で
    face 用に再計算した record `(cell_id_r, divisor_record_r 参照(§8.3
    (F2²-4) の方法を 𝐁_r に適用), d₀,r := ord D_r(exact), 𝐁̃_r の近接
    共通零点ごとの消滅次数対 (ord B̃₁,r, ord B̃₂,r), gcd-jump provenance
    (親 config との次数差))` を面上の 𝐁_r から独立に計算し、
    `checked_face_exactness`(D_r が 𝐁_r の exact 共通因子である検証 ref)
    と `not_parent_reuse`(親 record の id と異なり、計算 evidence が face
    pair を入力にしていることの検証 constructor)を必須とする), 生存構造
    constructor(**排他的・total** [R-T3S R2-01][R3-02]):
    **two_children**(両 child ≢ 0 の evidence = lower_rank_record-v1 の
    m₁, m₂ ≥ 1 — r = 2+1 / 1+1 等 — stratum_record_r の ord 対 field は
    この枝でのみ二成分)|
    **one_component(i*)**(i* ∈ {1, 2} = 生存 child の label、dead_child
    := 3 − i*。upstream (AT-0) は恒等零 child を step-0 で除去してから
    rank-r pair を作るので、**零 child は保持しない**: 表現は生存成分
    B̃_{i*,r} のみ + dead_child label + **lower_rank_record-v1 ref**(本節
    冒頭の補助型 — prune_record-v1 + support_rank_record、生存構造はそこ
    から導出 [R-T3S R4-02][R5-01])。両 child 恒等零は t3_witness と矛盾し
    構成不能))`。
  - **one_component(i*) contract**(total 化 [R-T3S R2-01][R3-02]):
    片 child が死んだ config は (PS-1) の二成分 g(B₂ ≢ 0 前提)の対象外
    なので、**one-component 専用契約**で閉じる: 生存成分 B̃_{i*,r}(i* は
    どちらでもよい — 契約は i* について対称)に対し g_r :≡ 1
    (B̃_{i*,r} ≠ 0 の点では |B̃_{i*,r}|/|B̃_{i*,r}| = 1、零点では連続延長
    = 1 — 0/0 点は除去可能)。この枝では分母床が不要なので
    `face_wzf_cover := not_needed(one_component)` 構成子を取る(恒等零
    成分の零点集合は全窓で (AT-3) の有限零点前提と両立しないため、AT-3 は
    **適用しない**)。PTN_r は C = 1・ν = 0 で自明(`trivial_one_component`)。**量化域**: 「admissible
    rank-r config」= admissible T3 列の要素から AT-2 行 (i) exit で得られる
    rank_r_config-v1 全体(それ以外の rank-r 対象は本 statement の量化外)。
  - `g_r := |B̃_{1,r} + B̃_{2,r}| / max_i |B̃_{i,r}|`(**two_children 枝
    のみ** — reduced pair 上、(PS-1) の g と同形。one_component 枝の g_r は
    上の専用契約で定義)。non-trivial 主張は two_children 枝のみ。
  - `ν_r`: **r のみに依存し config に依存しない**一様指数(chart 定数
    ではなく face 定数)。登録は ν_r ≤ 9 のみ(ν₃ ≤ 5 は目標であって約束
    ではない)。
- **入力型**: `lower_face_input-v1 := (AT-2 exit witness(行 (i) 判定 ref),
  rank_r_config-v1, window_contract_r(下記), face_approach_witness-v1
  (下記 — induction 接続時のみ必須))`。
- **window_contract_r(継承の型 — §8.16 (PS-4) と field 単位で整合)**:
  (PS-4) の window_contract は W・S・s・zf_scope(zf_witness + W_zf 被覆
  witness)・we9/d10/λ/ℓ_ext の**同一オブジェクト参照**を要求し、AT-2 は
  window_geometry のみを入力し W_zf は T2a の wzf_cover 出力で合成する
  (§8.17)。face 側では次の 3 群に分けて fail-closed に束縛する:
  **(PS-4) の全 field を列挙して群割当する** [R-T3S R2-04]: W, S, s,
  zf_scope = (zf_witness, W_zf 被覆 witness), we9_witness ref, d10_witness
  ref, **relation flag ∈ {identical, contained, disjoint-forbidden}**, λ,
  ℓ_ext — 以下の 3 群で漏れなく束縛する:
  - **同一オブジェクト継承(幾何 — 親と identity ref を共有)**: W, S, s,
    λ, ℓ_ext, r_S、および zf_witness の**制限**(生存 child の V は親の V 族
    の部分集合 — 制限 evidence ref。A.3a (ZF-3) の保証域 S + collar は不変)。
  - **face 側再導出(pair 依存 — 親から流用不可、T3a0 の構成義務)**:
    `face_wzf_cover`((AT-3) の方法を生存 reduced pair 𝐁̃_r に再適用した
    W_zf 被覆 witness — 親の wzf_cover は親 pair の零点に対するもので、
    prune 後の零点集合は全く異なるため継承しない。two_children 枝で必須、
    one_component 枝は not_needed(one_component))、`face_jet_witness`
    (we9/d10 の rank-r 類似物 — 構成子 := derived(ref)| not_needed
    (evidence: rank r で当該 witness を消費する下流不在の証明)。いずれか
    必須)、**`face_relation_flag`**(face_jet_witness の source 窓と S の
    関係 ∈ {identical, contained, disjoint-forbidden} — we9 が pair 依存で
    再導出されるため flag も face 側で再評価。face_jet_witness =
    not_needed のときは not_needed(同 evidence) — 欠落は不可)。
  - `inherit_identity_ref`: 親 window_contract オブジェクトへの参照
    (同一性の検証 constructor `checked_inherited` — **上記列挙の全 field
    について群割当が済んでいることを検証**する)。
  いずれの field も欠落 = window_contract_r 不成立(fail-closed)。
- **登録 statement(PTN_r、r ≤ 3、two_children 枝)**: 各 r に対し定数
  C_r > 0 と一様指数 ν_r ≤ 9 が存在し、全 admissible rank-r config で
    **‖g_r‖_W ≤ C_r・(L_C/s)^{ν_r}・‖g_r‖_S**。
- **摂動安定性(induction 接続点)**: `face_approach_witness-v1 :=
  (rank-4 列 ref(admissible T3 列 — AT-2 行 (i) で exit **しない**要素で、
  **chart 枝 χ 一定の atlas_witness-v1 ref を各要素が持つ** evidence 付き),
  face 列 ref(各 n で同要素の生存 child 係数を落とした rank_r_config —
  同 provenance、checked_same_provenance), 近接 evidence(落とした
  成分の係数 → 0 の記録 — **`c0_seq_ref` := 各要素の config-level
  `c0_witness-v1`(本節冒頭の補助型 — step0_record + scalar_absorption_
  table + transformed_atom_table + AT-2 判定から導出、c₀(config) は (CC-3)
  座標の係数球上の量。(CC-3) の chart-level witness ではない [R-T3S
  R4-01][R6-02])への identity ref の列**。
  **floor_input-v1 自体は参照しない**: floor_input-v1 は固定 c₀ の量化を
  要求し c₀^{(n)} → 0 列はその量化外(§8.23)なので producer にならない
  [R-T3S R3-03]。同一正規化
  ‖𝐁̂_n‖_⊕ = 1・同一係数列であることの検証 constructor
  `checked_same_c0_provenance` を必須とし、T3a の c₀ → 0 枝は**この型の
  object のみ**を消費する), 比較 statement(登録のみ): 定数 C_face が存在し
  limsup_n ‖g_n‖_W/‖g_n‖_S ≤ C_face・limsup_n ‖g_{r,n}‖_W/‖g_{r,n}‖_S
  — **成立しない場合は nogo 構成子**(rank-4 近傍で face の比が破綻する
  反例 ref)で停止)`。
- **明示非主張**: C_r・C_face の有効値、TN-3 からの直接導出(TN-3 は
  scalar jet/sup 比で分母付き PTN ではない — consult #19 Q2(a))、rank ≤ 2
  の two_children 枝の自明性、face_approach 比較の成立。**出力契約**:
  `ptn_lower_face-v1 := proven(C_r 存在 ref, ν_r ≤ 9 記録,
  face_approach 記録)| trivial_one_component(i*, lower_rank_record-v1 ref)|
  nogo(反例 ref)` — fail-closed(構成子名は上の契約と同一 [R-T3S R3-01])。

**(TS-2) T3b PTN22-SCALE-HOP statement(scale-covariant carrier floor)**:
- **regime**: PTN-22 は s_n → 0 を許し、r_{S,n} は通常 source scale と
  共に 0 へ落ちる — 固定 ρ > 0 の admissible_pair_ρ 量化(§8.23)が空に
  なる主縮小 regime。**m_C(ρ_n) の rate 無制御なそのまま使用は不可**
  (consult #19 Q2(e))。
- **rescale schema(証明側の入力型 [R-T3S R1-03])**: 不等式の値は物理
  座標のままで良い(pullback は点ごとの値を保つ — rescale が変えるのは
  **域の n 一様性**であり、compactness 論法の側で必要)。型:
  `rescale_input-v1 := (s_n, t_{c,n}(S の中心), rescale map
  y = (t − t_{c,n})/s_n, rescaled domain Ŵ_core,n := (W_core,n(ρ_n) −
  t_{c,n})/s_n(**固定 compact 集合 K̂ ⊂ ℝ 内に n 一様に入る evidence**),
  rescaled pair(pullback B̂_{i,n}(t_{c,n} + s_n y) — 値は保存、Fock norm
  は保存されない旨を記録し正規化は物理側 ‖𝐁̂_n‖_⊕ = 1 のまま),
  **零点自由 margin**(rescaled 座標で成分零点は Ŵ_core,n から距離 ≥ κ —
  ρ_n = κ s_n の設計目的。これが §8.23 admissible_pair_ρ の eventual
  ρ ≤ r_{S,n} evidence の代替 witness: ρ_n ≤ r_{S,n} eventual evidence
  **または** rescaled zero-free witness のいずれか必須),
  **core 非空 evidence**(W_core,n(ρ_n) ≠ ∅ eventual — §8.23 規約の
  min = +∞ による vacuous floor を型で排除))`。
- **登録 statement**: chart (χ, c₀) ごとに定数 κ(χ) > 0 と
  **m̄_C(χ, c₀) > 0** が存在し、ρ_n := κ・s_n として rescale_input-v1 を
  持つ十分先の n で
    **min_{W_core,n(ρ_n)} max_i|B̂_{i,n}| ≥ m̄_C(s_n 非依存)**
  (物理座標の値 — rescaled 座標でも同じ数)。
- **被覆(erosion band を含む [R-T3S R1-04])**: §8.23 の W_core,n(ρ) は
  U ∪ Σ から距離 ≥ ρ の部分のみで、距離 0〜ρ_n の **erosion band** が
  残る。被覆は **ρ_n-拡大 bubble** で張る(全て同一 n に束縛 [R-T3S R2
  補足]): U_{c,n}⁺ := B(x_{c,n}, r_{c,n} + ρ_n) ∩ W、Σ_n⁺ := Σ_n の W 内
  ρ_n-近傍。すると W_reg,n ∖ W_core,n(ρ_n) ⊂ ⋃_c U_{c,n}⁺ ∪ Σ_n⁺ で band が
  塞がり、**W = collar ∪ W_core,n(ρ_n) ∪ ⋃_c U_{c,n}⁺ ∪ Σ_n⁺** が被覆と
  なる。bounded overlap は**拡大族 {U_{c,n}⁺, Σ_n⁺}** について主張し(rescaled 座標で
  拡大幅は定数 κ)、拡大 bubble 上の inner-chart 解析(projective floor)は
  T3b の証明義務。移送は scale-neutral(指数 9 の一回払い設計と両立 —
  定数のみ払う)。
- **明示非主張**: m̄_C・κ の有効値、rescaled chart が新しい border frame
  を要求しないこと(要求する場合 20R 超 — consult #19 Q5)、T2c の固定 ρ
  床からの直接導出(rescale 極限は新しい compactness 論法が要る)、拡大
  bubble 上の floor。**出力契約**: `scale_floor-v1 := proven(κ ref, m̄_C
  存在 ref, rescale_input-v1 ref, bounded_overlap witness(拡大族), 拡大
  bubble cover 記録)| nogo(m̄_C 消失列 ref — この場合 BORD-22 は full
  BORD-4/TN-4 昇格へ)` — fail-closed。

**scope(非主張)**: TS-1/TS-2 の証明(T3a0/T3b)、T3a routing 補題
(one_sided ⇒ c₀→0)、T3c 合成、C₂₂、人間による査読は未実施。

### 8.25 GC-5-T3a0 PTN-LOWER-FACE(support rank ≤ 3 の projective 二窓比較 base — **accepted、R-T3A0 R8 受理 SHA `ca11257`**)

**目的**: consult #19 の順序どおり T3 の底。§8.24 (TS-1) の登録 statement
PTN_r を two_children 枝(r ∈ {2, 3})で証明し、one_component 枝を契約で
閉じ、face 側 field の再導出義務を構成し、face_approach を (α) 非 deep-flat
sub-case で二側比較として証明・(β) deep-flat sub-case と (γ) 次 face への
order drop を typed routing で送る。**主張は 1 つ**: PTN_r(two_children、
ν_r = 5、C_r は c₀ 非依存、(L_C/s)⁵ 形)。

**(LF-0) 座標: cell の単位化 dilation [R-T3A0 R1-04][R1-05]**: cell 窓 W
(|W| = L_C ≤ 1、中心 t₀)を y := (t − t₀)/L_C で **単位区間 Ŵ = [−1/2, 1/2]**
に移す(scalar dilation — metaplectic ではない)。Gauss 原子 e^{q_j(t)} を **t₀ 中心座標**
u := t − t₀ で q_j = (A_j/2)u² + B_j^{(t₀)}u + const と書く(B_j^{(t₀)} は
t₀ 中心の線形係数 — (LF-2) box_fit はこの座標での raw 箱を受け取る
[R-T3A0 R2-02])。u = L_C y で
  e^{q_j} = (定数) · e^{(Â_j/2)y² + B̂_j y}、
  **Â_j := A_j L_C²、B̂_j := B_j^{(t₀)} L_C**
となり、定数因子は係数へ吸収(その後 ‖ĉ‖₂ = 1 に再正規化 — 二窓比
sup_W/sup_S と g は定数倍・再パラメタ化で不変)。t₀ 中心 raw 箱
|A_j| ≤ 1 − δ_ℱ、|B_j^{(t₀)}| ≤ R_ℱ の下で
  **|Â_j| ≤ (1 − δ_ℱ)L_C² ≤ 1 − δ_ℱ、|B̂_j| ≤ R_ℱ L_C ≤ R_ℱ**
— **窓の位置 t₀ の一様 bound は不要**(T₀ を撤廃)。
source 窓は Ŝ = [ŝ_c − ŝ/2, ŝ_c + ŝ/2]、**ŝ := s/L_C ∈ (0, 1/2]**、
ŝ_c ∈ Ŵ。以後すべて y 座標で論じ、**(L_C/s)⁵ = ŝ⁻⁵ が直接現れる**(物理
s⁻⁵ 形と λ 換算は撤回 — chart scale λ の下界は不要 [R1-04])。

**(LF-0′) TN-3 の moving-center 系(K_face 上)[R-T3A0 R1-02]**:
  **K_face := {‖ĉ‖₂ = 1} × {(Â_j, B̂_j) : |Â_j| ≤ 1 − δ_ℱ、|B̂_j| ≤ R_ℱ}**
  (3 原子、定数 gauge §8.6 規約)、chart 円板 D̄(0, R_col := 1) ⊃ Ŵ、
  D̄(0, R_out := 2)。
**主張**: ∃c_face > 0: ∀p ∈ K_face ∖ Z₀、∀ζ′ ∈ D̄(0, 1):
  **‖J⁵f_p(ζ′)‖₂ ≥ c_face · sup_{D̄(0,2)}|f_p|**。
**証明**: (T1-2) を逐語 — 反例列 (p_n, ζ′_n) で比 → 0 を取り、(B3-2) の
pattern 固定、ζ′_n → ζ′ ∈ D̄(0,1)(compact)、**(B3-4) は ∀ζ′ ∈ D̄(t₀, R_col)
の moving-center 床**(σ₀‖v‖_ℱ、中心は任意点 — (B3-5) 末尾の注記)と
(B3-3)(i) の RKHS 評価で部分列上 ‖J⁵f_{p_n}(ζ′_n)‖ ≥ (σ₀/C_R) sup|f_{p_n}|
— 矛盾。(T1-1) との差は **中心を z_c(p) から任意点 ζ′ ∈ D̄(0, R_col) に
置換した点のみ**で、(B3-4) がその一般性を既に持つ。**箱定数の変更**
(R_col = 1、R_out = 2 — 箱 (δ_ℱ, R_ℱ) は同一)について: (B3-2)–(B3-5) は箱の
compact 性・Fock 所属 |Â| ≤ 1 − δ_ℱ < 1・R_col < R_out のみを使い、具体値に
依存しない(§8.10 の定数 σ₀、C_R は箱定数の関数として存在)— 本系は
その instance(**有効値非主張**)。∎

**(LF-1) 単一原子 child と分母の非零性(rank ≤ 3 の構造)[R-T3A0
R1-01]**: two_children で r = m₁ + m₂ ≤ 3、m_i ≥ 1 ⟹ **min(m₁, m₂) = 1**:
ある child が単一 ≃ 類 = 単一原子。その label を 2 に揃えるため **typed
relabel** を前置する [R-T3A0 R3-03]:
  `relabel_witness-v1 := (π := child 交換 (1 ↔ 2), π の**全 record への
  適用**(child label を持つ全 record を列挙 [R-T3A0 R4-03]): step0_record
  (原子 label 第 1 桁交換)・lower_rank_record-v1((m₁, m₂) 交換)・F2 record
  (B₁ ↔ B₂)・c0_witness-v2(類 id 更新 — 値は不変)・box_fit(原子ごとの
  箱 evidence の label 更新)・rescale_record((ĉ_j, Â_j, B̂_j) の label
  更新)・drop_set(k_min・mate の id 更新)・synthetic_records(step0_syn
  以下の label 交換)・face_hypotheses((H1)/(H2) の child 割当交換)・
  face_approach_witness-v2(θ 列・face 列の provenance に π 適用を記録)・
  window_contract_r-v2(不変), checked_invariants: 関数 B₁ + B₂ 不変・
  gcd D 不変・g 不変((F2²-2) G(w) = G(1/w))・K_face の元 p̂ 不変・
  **selector_transport** [R-T3A0 R5-03]: c0_witness-v2 の k_min と mate は
  π 後に**再導出せず π(k_min)、π(mate) に transport** する(同値最小係数が
  child 1/2 に跨る tie では label 全順序の tie-break が π-不変でないため —
  transport 後の k_min が argmin 集合に属すること(係数値 = c₀(config))を
  検証 `checked_selector_valid`); drop_set・origin・rank_r_config-v2 も
  同様に transport(値の再導出をしない), **checked_relabel_commutes**:
  導出 record ごとに derived(π(入力)) = π(derived(入力))(prune /
  lower_rank / stratum / synthetic_step0 / rank_r_config-v2 / origin の各
  constructor について検証 — c0 selector は transport 規則により可換性
  ではなく checked_selector_valid で担保))`
— 単一原子 child が label 1 の場合は relabel_witness を適用してから以下を
読む(「WLOG」の実体は provenance 込みのこの構成子)。以後 B₂ = ĉ₂e^{q̂₂}。**F2 record は使わない**(F2 は
二原子対の補題で単一原子用の w を持たない): 直接
  **P₂ := ĉ₂(定数)、V₂ := 1、r₂ := q̂₂**
と置く(B_i = P_iV_ie^{r_i} の形に自明に整合)。指数関数は零を持たないので
**B₂ は ℂ 全域で非零** ✓。D = gcd(P₁, P₂) は定数(reduced = raw、
stratum_record_r は d₀,r = 0 の退化 record — 構成可能)、H := B₁/B₂ は
**entire**、g = G(H)((F2²-2))。B₂ の両側評価(Ŵ 上、|y| ≤ 1/2):
  |e^{q̂₂(y)}| ∈ [e^{−C_box}, e^{C_box}]、C_box := (1 − δ_ℱ)/8 + R_ℱ/2
  ⟹ **κ_B := sup_Ŵ|B₂| / inf_Ŵ|B₂| ≤ e^{2C_box}**
— |ĉ₂| は分子分母で相殺し **κ_B は c₀ に依存しない** ✓(T3a の induction
接続で本質的)。

**(LF-2) 入力 field の構成と versioned 型 [R-T3A0 R1-03][R1-08]**: §8.24
の v1 型を prose で再解釈せず、**v2 を明示定義し v1 からの constructor
写像を与える**(§8.24 本文は不変更):
- `lower_face_input-v2 := lower_face_input-v1 の field を次のとおり置換
  [R-T3A0 R6-03]: **AT-2 exit witness → origin**、**rank_r_config-v1 →
  rank_r_config-v2**(stratum_record_r が生存構造条件付き — one_component
  の not_needed を格納できる)、window_contract_r → v2、face_approach_
  witness-v1 → v2; + box_fit + rescale_record + face_hypotheses-v1`。
  order_drop の参照先 lower_face_input-v2 は one_component face でも
  この constructor で構成可能。
  - **`box_fit`**: face の raw 原子が **t₀ 中心座標**で raw 箱 |A_j| ≤
    1 − δ_ℱ、|B_j^{(t₀)}| ≤ R_ℱ に入る evidence — **親 config の
    common_gauge_record-v1.1 が持つ standard_box_premise(§8.22 (CC-5) —
    raw 原子の箱前提)の部分集合継承**(identity ref + checked_subset
    [R-T3A0 R2-01]。§8.19 の all_atoms_in_K は**変換後原子**の所属で
    参照しない)。構成子: `from_standard_box_premise(親 chart 中心 = t₀ の
    evidence — window_contract の λ field は y = λ(t − t₀) で同じ中心を
    使う)| explicit(t₀ 中心線形係数の計算 ref と bound の検証)`。gauge 後
    の箱((CC-5) transformed box)は**参照しない** — TN-3 の K は raw 原子・
    raw 関数上の量化であり、(CC-6) の raw ↔ gauge pointwise 移送禁止に
    抵触しない [R1-03]。
  - **`rescale_record`**: (LF-0) の (t₀, L_C) と (Â_j, B̂_j, ĉ_j) の
    exact 計算 ref、‖ĉ‖₂ = 1 再正規化 ref、K_face 所属の検証 ref。
  - **同一関数 evidence**: F̃ := B₁ + B₂ が raw 3 原子和 Σ ĉ_je^{q̂_j} と
    **同一の関数**であること — child 1 の B₁ = P₁V₁e^{r₁} は (F2²-1) の
    「cell 上の等式」で raw 2 原子和に等しく(F2 record の identity 継承)、
    B₂ は (LF-1) の直接定義。TN-3 は raw 関数 f_p に対する主張なので、
    F̃ = f_{p̂}(p̂ := rescaled face config ∈ K_face)として消費する。
  - **`origin`(face の出所 — v1 の AT-2 exit witness field を一般化
    [R-T3A0 R2-03])**: `exit_face(AT-2 行 (i) exit witness、lower_rank_
    record-v1)| synthetic_face(親 rank-4 config ref(chart 枝 — AT-2 で exit
    **しない**要素)、**drop_set**(落とす ≃ 類の集合 — 同一 child 内:
    {k_min} で 2+1 face、{k_min, mate} で当該 child 全消去 = one_component
    face [R-T3A0 R3-05])、**synthetic_records** [R-T3A0 R3-01][R4-01][R4-02] :=
    (**step0_record_syn**: 親 step0_record と**同型の正式な step0_record**
    を constructor `synthetic_step0(親 step0_record ref, drop_set)` で生成 —
    **AT-0 の全 field を次の規則で再生成** [R-T3A0 R5-01]: (i) 所属写像
    cls: 原子 label a ∈ {11,12,21,22} ↦ ≃ 類 id(親 step0_record の類 field
    から読む); 落とす原子集合 := cls⁻¹(drop_set); (ii) **active 類集合** :=
    親の類 ∖ drop_set、active 原子 label 集合 := 親 ∖ cls⁻¹(drop_set)
    (gauge 定数 γ_ab は生存類対でそのまま); (iii) **合算係数 ledger は
    全類(消去類を含む)について保持** [R-T3A0 R6-01]: 生存類は親の
    exact 値、**drop_set の類は 0(exact — 置換による)を ledger に
    (類 id, child label, 値 0, 親の元値 ref) として記録** — AT-0 の native
    step0_record の全類 ledger(§8.17 [R-T3A0 R7-01] 追記)と同じ表現で、
    prune_record-v1 の射影 derived_from_step0 はこの ledger から
    pruned_classes と zero evidence を読む(型付き導出 ✓); (iv) matching
    M_syn := 親 M のうち両端点が active 原子の edge に制限し、各生存 edge の
    係数 witness (c_a, c_b, γ_ab) と相殺 flag は**親の値を継承**(生存係数は
    不変なので相殺値も不変); (v) face label := **AT-0/AT-2 の順序付き
    再適用** [R-T3A0 R6-02]: AT-2 は support rank ≤ 3 の lower-rank exit を
    exact-QR(rank 4 限定)より先に判定するので、synthetic face(rank ≤ 3
    by construction)の label は**常に lower-rank exit label**(two_children
    | one_component(i*) — support_rank_record から)。exact-QR flag・
    qr_global_witness は生成しない(rank 4 でないため不適用)。M_syn は
    data として保持するのみ。なお 1+1 face で cross-child ≃ 一致 + 係数
    exact 相殺なら F̃ ≡ 0 となり得るが、これは exact-QR exit ではなく
    (LF-4) 冒頭の「F̃ ≡ 0 ⟹ g ≡ 0 ⟹ PTN 自明」枝で処理する(2+1 face は
    未 match 類が残るので F̃ ≢ 0)。生成後に step0_record の型検証(全
    field 充足)を通す。**これは親の exact
    cancellation ではなく「係数を 0 に置いた関数」の正式 record** — 下流
    (LF-4) は face 関数の原子構造しか使わないので十分,
    **prune_record-v1 := derived_from_step0(step0_record_syn)** — 既存の
    射影 constructor をそのまま適用し、zero evidence は step0_record_syn の
    合算係数 field(= 0)から読む(型契約どおり [R4-02]),
    lower_rank_record-v1: drop 後の (m₁, m₂) と生存構造の導出,
    **stratum_record_r(drop_set 依存 [R4-01])**: two_children(drop_set =
    {k_min}、残る child 2 が単一原子)では D 定数 — d₀,r = 0 の退化 record
    evidence / **one_component(drop_set = {k_min, mate}、残るのは 2 原子
    child 1 のみ)では stratum_record_r := not_needed(one_component)**(§8.24
    の one_component 契約は分母・AT-3 を保持しない),
    係数を 0 に置いた関数の exact 計算 ref)`。face_approach の
    face 列は **synthetic_face** で構成する(v1 の「AT-2 exit で得られる」
    量化域を v2 で拡張 — 同時に **rank_r_config-v2** を明示定義 [R-T3A0
    R5-02]: rank_r_config-v1 の field のうち lower_rank_record-v1 ref を
    origin 経由の ref に置換し、**stratum_record_r を生存構造条件付き field
    に変更**: two_children ⟹ stratum_record_r 必須(v1 と同じ)、
    one_component(i*) ⟹ stratum_record_r := not_needed(one_component)
    (§8.24 の one_component 契約は分母・AT-3 を保持しないため — v1 では
    格納不能だった constructor を v2 で合法化。§8.24 本文は不変更、
    versioned 型変更として本節に登録)。他 field は v1 と同名で保持)。
  - **`face_hypotheses-v1`((LF-4) が実際に使う仮定の列挙 — 両 origin から
    供給)**: (H1) child 1 は **(H1a)** held cell 上の 2 原子 child で F2
    record を持つ(exit_face: 親の identity 継承 / synthetic_face:
    relabel 後 drop_set は child 2 側なので child 1 は親と同一 — identity
    継承)**または (H1b)** 単一原子((LF-1) と同じ直接定義 P₁ := ĉ₁、V₁ := 1、
    r₁ := q̂₁ — **r = 2 の 1+1 枝** [R-T3A0 R3-02])、(H2) child 2 は単一原子
    ((LF-1) の直接定義)、(H3) box_fit、(H4) window_geometry の同一
    オブジェクト継承(W, S, s, t₀)。**(LF-4) の証明は child 1 を「F̃ が cell
    上で raw 原子和に等しい」ことにしか使わない**((H1a) は (F2²-1) の等式、
    (H1b) は定義)ので (H1a)/(H1b) いずれでも成立し、t3_witness(2|2 限定)は face に要求しない — face は 2|2
    topology ではなく、その witness 生成は不要かつ不可能。
  - v1 → v2 写像 [R-T3A0 R3-01]: **v1 の「AT-2 exit witness」field は v2
    では origin field に置換される**(v1 の値は origin = exit_face(…) として
    埋め込む — v2 は v1 の全 field を保持するのではなく、この 1 field を
    origin に**置換**した型)。他の v1 field(rank_r_config・window_contract_r・
    face_approach_witness)は同名で保持、新 field(box_fit・rescale_record・
    face_hypotheses)は**必須**(欠落 = v2 不成立、fail-closed)。
- `window_contract_r-v2 := window_contract_r(v1)` で face_wzf_cover の
  constructor を **derived(AT-3 法)| denominator_nonvanishing(単一原子
  child の (LF-1) 定義 ref)** に拡張(two_children r ≤ 3 では常に後者が
  取れる — 分母 𝔇 := max(|B₁|, |B₂|) ≥ |B₂| > 0 が**点ごとに**成立し(B₂ は
  零点を持たない — gcd の D とは別記号 [R-T3A0 R4-04])零点 bubble 被覆は
  不要。**|B₂| の一様下界は主張しない**(ĉ₂ → 0 を許す)— 係数比は (LF-1)
  の κ_B で相殺される)。
  face_jet_witness := not_needed(evidence: 本 packet は (LF-0′) の jet 床を
  直接消費し、we9/d10 類似物を消費する下流は存在しない)、
  face_relation_flag := not_needed(同 evidence)。v1 の他 field 不変。
- **`c0_witness-v2 := c0_witness-v1 + (argmin 類 id k_min(c₀(config) =
  |ĉ_{k_min}| を実現する類 — 同点は label 全順序で tie-break), class-mate
  係数 ĉ_mate(k_min と同じ child の他方の類の係数 — 当該 child が単一類
  なら none))`** — constructor は v1 と同一入力(step0・
  scalar_absorption_table・transformed_atom_table・AT-2 判定)からの導出
  [R-T3A0 R2-04]。
- `face_approach_witness-v2 := face_approach_witness-v1 の全 field(θ 列・
  face 列・checked_same_provenance・c0_seq_ref・checked_same_c0_provenance —
  不変、ただし c0_seq_ref は c0_witness-v2 の列)+ ratio_branch := vanishing(部分列 selector, r_{n_k} → 0 evidence)|
  bounded_below(部分列 selector, r* > 0 evidence)(r_n := |ĉ_{k_min}|/|ĉ_mate|
  — mate は非 exit rank-4 で必ず存在 [R5-04]; face は k_min 類を落とした
  もの、ĉ_mate が face の単一原子係数)+ subsequence_transport(選択部分列
  への違反度・c0_seq_ref の制限 + checked_same_provenance 再検証 —
  T3c schema の消費契約 [R-T3A0 R4-05][R5-04])+ 比較記録(**任意の部分列
  のさらなる部分列上でちょうど一つ**) :=
  alpha_proven(C_face = 3)| beta_routed(face_deep_flat-v1 ref)|
  order_drop(**synthetic_face(drop_set = 当該 child の全類)の one_component
  face の lower_face_input-v2 ref** — 同じ synthetic_records で構成可能
  [R-T3A0 R3-05])| nogo(反例 ref)`
  (v1 の nogo constructor は保持)。**比較 statement は v2 で versioned
  replacement** [R-T3A0 R6-04]: v1 の登録形 limsup R₄ ≤ C_face limsup R₃
  (全列)を、「任意の部分列に対しさらなる部分列上で alpha_proven |
  beta_routed | order_drop のちょうど一つ」に**置換**する(v1 の limsup 形
  は、全部分列が vanishing かつ (α) の場合に v2 の系として回復 — v2 は
  v1 より弱い契約であり、その旨を明示する)。ptn_lower_face-v2 の出力
  contract の face_approach 記録はこの v2 三分岐と一致。
- domain_fit は**不要**((LF-0) で Ŵ ⊂ D̄(0, 1/2) ⊂ D̄(0, R_col = 1)、
  ŝ_c ∈ Ŵ、ŝ ≤ 1/2 ≤ R_out − R_col = 1 が構成的に成立 [R1-04][R1-05])。

**(LF-3) 補題(jet → 区間 sup — Taylor/Cauchy)**: F を D̄(ζ, R) 上解析、
M_R := sup_{D̄(ζ,R)}|F|、ζ ∈ ℝ、S := [ζ − ŝ/2, ζ + ŝ/2]、0 < ŝ ≤ R とする。
  **sup_S |F| ≥ c₅ (ŝ/2)⁵ max_{j≤5} |F^{(j)}(ζ)|/j! − 2 M_R (ŝ/(2R))⁶**
(c₅ > 0 は絶対定数: deg ≤ 5 多項式の [−1, 1] 上 sup と係数 max の
有限次元ノルム同値)。証明: F(ζ + u) = Σ_{j≤5} F^{(j)}(ζ)u^j/j! + R₆(u)、
Cauchy より |R₆(u)| ≤ M_R (|u|/R)⁶/(1 − |u|/R) ≤ 2M_R(ŝ/(2R))⁶(|u| ≤ ŝ/2
≤ R/2)。多項式部は x := 2u/ŝ ∈ [−1, 1] で Σ b_j x^j、b_j = F^{(j)}(ζ)(ŝ/2)^j/j!、
sup ≥ c₅ max|b_j| ≥ c₅ (ŝ/2)⁵ max_j |F^{(j)}(ζ)|/j!(ŝ/2 ≤ 1)。∎
**適用域**: (LF-4) では R := R_out − R_col = 1、ŝ ≤ 1/2 ≤ R で常に充足 ✓。

**(LF-4) PTN_r の証明(two_children、r ∈ {2, 3} — 2+1 と 1+1 の両枝)**:
y 座標で F̃ := B₁ + B₂ = f_{p̂}(p̂ ∈ K_face — 3 原子、r = 2 の 1+1 枝は
係数 1 個が 0 の点 ✓)。1+1 枝では child 1 も単一原子((H1b))で H は
entire かつ非零 — 以下の連鎖は child 1 の構造を「F̃ = raw 原子和」以外に
使わないのでそのまま適用 [R-T3A0 R3-02]。F̃ ≡ 0 なら
g ≡ 0 で PTN_r は自明(0 ≤ 0)— 以下 p̂ ∈ K_face ∖ Z₀。
**Case (a) source 上の block 支配**((F2²-3)(a) 逐語): ∃y* ∈ Ŝ で
max(|H(y*)|, 1/|H(y*)|) ≥ e ⟹ g(y*) ≥ 1 − 1/e ⟹ **‖g‖_Ŵ ≤ 2 ≤ 3.2‖g‖_Ŝ** ✓。
**Case (a) 否**: Ŝ 全体で e^{−1} ≤ |H| ≤ e。このとき
  ‖g‖_Ŝ ≥ sup_Ŝ |1 + H|/e = sup_Ŝ(|F̃|/|B₂|)/e ≥ sup_Ŝ|F̃| / (e·sup_Ŵ|B₂|)、
max(1, |H|) ≥ 1 より g ≤ |1 + H| = |F̃|/|B₂| なので
  ‖g‖_Ŵ ≤ sup_Ŵ|F̃| / inf_Ŵ|B₂|。
**(LF-0′) の消費**: 中心 ζ′ := ŝ_c ∈ Ŵ ⊂ D̄(0, 1): ‖J⁵F̃(ŝ_c)‖₂ ≥ c_face·M、
M := sup_{D̄(0,2)}|F̃|。max_{j≤5}|F̃^{(j)}(ŝ_c)|/j! ≥ ‖J⁵F̃(ŝ_c)‖₂/(5!√6) ≥
c_face M/(5!√6)。(LF-3) を R = 1、D̄(ŝ_c, 1) ⊂ D̄(0, 2) ⟹ M_R ≤ M で適用:
  sup_Ŝ|F̃| ≥ c₅(ŝ/2)⁵ c_face M/(5!√6) − 2M(ŝ/2)⁶
  = (ŝ/2)⁵ M [c₅c_face/(5!√6) − ŝ] ≥ c_* ŝ⁵ M
(ŝ ≤ ŝ₀ := c₅c_face/(2·5!√6) で角括弧 ≥ c₅c_face/(2·5!√6);
ŝ ∈ [ŝ₀, 1/2] では **同じ中心 ŝ_c の長さ ŝ₀ の部分区間 Ŝ₀ ⊂ Ŝ に
小 ŝ の評価を再適用**: sup_Ŝ|F̃| ≥ sup_{Ŝ₀}|F̃| ≥ c_* ŝ₀⁵ M ≥ c_* ŝ₀⁵ ŝ⁵ M
(ŝ ≤ 1/2 < 1)— 以後 c_* を c_* ŝ₀⁵ に取り直せば全 ŝ ∈ (0, 1/2] で
sup_Ŝ|F̃| ≥ c_* ŝ⁵ M [R-T3A0 R2-05]。**c_* > 0 の存在**、有効値非主張。ŝ₀ ≤ 1/2 は c₅ ≤ 1、c_face ≤ … の
規約で保証 — ŝ₀ > 1/2 なら ŝ₀ := 1/2 に切り下げる)。Ŵ ⊂ D̄(0, 2) より
sup_Ŵ|F̃| ≤ M。合成:
  **‖g‖_Ŵ ≤ M/inf_Ŵ|B₂| ≤ sup_Ŝ|F̃|/(c_* ŝ⁵ inf_Ŵ|B₂|)
  ≤ (e·κ_B/c_*)·ŝ⁻⁵·‖g‖_Ŝ = C_r·(L_C/s)⁵·‖g‖_S**
(y 座標の sup は物理座標の sup と同一 — 再パラメタ化)。
**C_r := max(3.2, e κ_B/c_*) — c₀ 非依存 ✓、ν_r = 5 ≤ 9 ✓**。∎

**(LF-5) one_component(i*) 枝**: §8.24 の専用契約(g_r ≡ 1、
trivial_one_component)— 証明不要(定義)。lower_rank_record-v1 の m_{3−i*}
= 0 から構成子が導出される。

**(LF-6) face_approach(rank-4 列の face 近接)[R-T3A0 R1-06][R1-07]**:
rank-4 config θ_n(chart 枝、AT-2 で exit しない)で、c0_witness-v2 の
argmin 類 k_min の係数を ε_n := ĉ_{k_min,n}、class-mate を ĉ_n := ĉ_mate,n
とする(**|ε_n| = c₀(config_n) は定義** [R-T3A0 R2-04])。k_min が child 1
側なら **relabel_witness-v1 を全 record に適用**してから読む(以後 k_min ∈
child 2 [R-T3A0 R3-03])。face は drop_set = {k_min} の synthetic_face
(2+1): child 2 = ĉ_n e^{q̂} + ε_n e^{q̂′} → 単一原子 ĉ_n e^{q̂}。
**mate の存在** [R-T3A0 R5-04]: 親 θ_n は chart 枝で AT-2 (i) exit しない
⟹ support rank = 4 = 2 + 2、両 child が 2 生存類 ⟹ **k_min の class-mate は
必ず存在**(ĉ_mate = none は起こらない — 型で排除)。
**ratio_branch(部分列 selector 付き [R-T3A0 R4-05][R5-04])**: r_n :=
|ε_n|/|ĉ_n| に対し、任意の部分列はさらに部分列を取って **vanishing
(r_{n_k} → 0)** または **bounded_below(r_{n_k} ≥ r* > 0)** の**ちょうど
一方**に入る(liminf の二択)。**T3c schema への束縛**: 消費側(§8.23 の
列-矛盾 schema)は違反列から部分列を抽出して使うので、比較契約を
「**任意の部分列に対し、さらなる部分列上で alpha_proven / beta_routed /
order_drop のちょうど一つが成立**」の形で供給し(§8.24 の limsup 形は
全部分列が vanishing かつ (α) の場合にそのまま回復 — 一般には routing
record が契約)、選択部分列には **subsequence_transport**(違反度 → ∞
evidence と c0_seq_ref の n_k 制限、checked_same_provenance の再検証)を
必須 field として付ける(部分列は null 列・発散列の性質を保存)。
**vanishing 枝**で以下の (α)/(β)。**bounded_below 枝**: |ĉ_{n_k}| ≤
|ε_{n_k}|/r* → 0 なので child 2 全体が消える regime — **order_drop**:
drop_set = {k_min, mate} の synthetic_face(one_component(1) face —
synthetic_records で構成可能、PTN は trivial_one_component)への routing
(部分列 selector・subsequence_transport を record に含める)[R-T3A0
R3-05]、本節非主張(rank-4 列自体の PTN は T3a)。
同一 θ 列・同一窓 (Ŵ, Ŝ) 上で face 側 g₃ := G(H₃)、H₃ := B₁/B₂⁽³⁾、
B₂⁽³⁾ := ĉ_n e^{q̂}、rank-4 側 g₄ := G(H₄)、H₄ = B₁/B₂⁽⁴⁾ = H₃/(1 + η_n)、
η_n := (ε_n/ĉ_n)e^{q̂′ − q̂}、|η_n| ≤ r_n e^{2C_box} =: η̄_n → 0 on Ŵ。
**G の chordal Lipschitz 性**: G(w) = |1 + w|/max(1, |w|) は ℂP¹ 上連続で
|w| ≤ 1 では |∇G| ≤ 1、|w| ≥ 1 では G(w) = |1 + 1/w| は 1/w について
|∇| ≤ 1 — chordal 距離 d_c に関して **Lipschitz(定数 L_G ≤ 2)**。
w ↦ w/(1 + η) は |η| ≤ 1/2 で d_c(w/(1+η), w) ≤ 4|η|(∞ を含む ℂP¹ 上一様
— Möbius 変換の chordal 評価)。よって **|g₄ − g₃| ≤ 8 η̄_n =: ε′_n**
on Ŵ(pointwise、同一窓)。
- **(α) 非 deep-flat**: ε′_n ≤ ‖g₃‖_Ŝ/2 のとき、‖g₄‖_Ŵ ≤ ‖g₃‖_Ŵ + ε′_n、
  ‖g₄‖_Ŝ ≥ ‖g₃‖_Ŝ − ε′_n ≥ ‖g₃‖_Ŝ/2 ⟹
  R₄ := ‖g₄‖_Ŵ/‖g₄‖_Ŝ ≤ 2R₃ + 2ε′_n/‖g₃‖_Ŝ ≤ 2R₃ + 1 ≤ **3R₃**
  (R₃ ≥ 1 — Ŝ ⊂ Ŵ)。**二側比較 limsup R₄ ≤ C_face limsup R₃、C_face = 3**
  ✓(§8.24 face_approach の登録形そのもの)。合わせて (LF-4) より
  R₄ ≤ 3C_r(L_C/s)⁵ — rank-4 近傍 config の PTN が face から継承される。
- **(β) deep-flat**: ε′_n > ‖g₃‖_Ŝ/2 ⟹ ‖g₃‖_Ŝ < 2ε′_n → 0、(LF-4) より
  ‖g₃‖_Ŵ ≤ 2C_r(L_C/s)⁵ ε′_n — face の g₃ が cell 全域で ε_n 程度に
  小さい regime(3 原子部分 F̃₃ ≲ |B₂|·ε′_n(L_C/s)⁵)。これは λ_n := 1/ε_n
  の border 再正規化で「3 原子 border 極限 + 単位原子」型の rank-4 列に
  なる regime であり、rank-3 face の PTN では制御できない。**typed
  routing**: `face_deep_flat-v1 := (face_approach_witness-v2 ref(θ 列・
  face 列・provenance・c0_seq_ref を含む — 型充足 [R1-07]), ε′_n 列 ref,
  ‖g₃‖_Ŝ < 2ε′_n の evidence, 各 n の ŝ_n(**一様性は主張しない** — s_n → 0
  の scale 解析は T3b の入力), λ_n 再正規化 record)` を構成して **T3a の
  c₀ → 0 枝へ送付**(本 packet 非主張)。

**(LF-7) 出力契約**: `ptn_lower_face-v2 := proven(C_r 存在 ref((LF-4) —
c₀ 非依存 flag, (L_C/s)⁵ 形), ν_r = 5 記録, face_approach 記録 :=
alpha_proven(C_face = 3)| beta_routed(face_deep_flat-v1 ref)| order_drop
(synthetic one_component face ref))| trivial_one_component(i*,
lower_rank_record-v1 ref)|
nogo(反例 ref)`。v1(§8.24)からの写像: proven の 3 field は v1 と同名、
face_approach 記録が v1 の単一 ref から 3 分岐 constructor に拡張(v1 の
nogo は保持)。

**scope(非主張)**: C_r・c_*・c_face・c₅ の有効値、(β) deep-flat の解決
(T3a)、order_drop 後の rank-2 face の再帰(同じ (LF-4) が r = 2 で適用
可能だが接続は T3a)、rank-4 の PTN 本体(T2c/T3c)、人間による査読は
未実施。

**追記(consult #20、Sol、2026-09-03 — T3a 骨格裁定)**: T3a0 受理後の
諮問に対する裁定。(i) **one_sided 吸収補題の撤回**: CONF_i(d₀) の合流
成分 C₂ = c(e^{q_a} − e^{q_b}) = −ct·(e^{q_b} − e^{q_a})/t は Newton frame
係数 (0, −ct) で ‖C₂‖_ℱ ≍ |c|t → 0 — 原子係数下界 |c| ≥ c₀ から成分 norm
の正の極限は出ず、K_χ(c₀) は t = 0 の閉包点を含むので**固定 c₀ のまま
one_sided は到達可能**。(CC-4)(CC-7) が one_sided を明示的に許すことと
整合し、修正対象は consult #19 追記の (ii)(4)(iv) の推論であって CC-3/
CC-7 の受理結果ではない(#19 の記録は不変、本追記で annotation)。
one_sided は独立 routing `one_sided_route-v1 := block_dominant(t* ∈ S で
max(|H|, 1/|H|) ≥ e — 3.2 で吸収)| inner_window(S 全域で e^{−1} ≤ |H| ≤ e
〔annotation [R-T3A2 R1-01]: 正本規約は D < e — §8.27 (OS-1)〕— 消える
成分が compact-open に 0、生存成分も S_n 上 0 に近づくので一致
定理より窓が縮み中心は生存成分の零点へ — T3b の zero/bubble rescaling へ
送付)`。却下: 「one_sided なら g → 1」(生存成分の零点へ窓が縮む場合を
落とす)、全 one_sided を c₀→0 へ送る(raw 係数と成分 norm の混同)。
(ii) **deep-flat**: λ_n = 1/ε_n の手動再帰を主機構にしない — 実 defect を
exact Fock norm で一度だけ正規化 f_n := N_n/‖N_n‖_ℱ し (HA-2)/(HA-3) の
二択(head_good | head_overflow → T2c-ov)を消費する(次 order の推測不要
— exact 正規化が全 scale を拾う)。(LF-6)(β) の「F̃₃/ε_n 有界」は g₃ の
bound から自動ではない(mate 振幅・carrier gauge・ŝ_n⁻⁵ を結ぶ証明が
要る)ので、1/ε_n 表現を残すなら checked_renorm_boundedness 必須。
border 再帰を本当に閉じる場合(T2c-ov の not_proven 除去)は有限
`border_flag-v1`(support rank r ≤ 4 + 有限 filtration + scale tiers +
graded order ≤ 9、辞書式指標 (r, 残 grade) の厳減)で型付け — 別 packet
3+1-BORDER-FLAG(7–12R、T3a の一部ではない)。BORD-3 は「limit span」
ではなく (B3-4) の strong pattern frame を induction base として消費。
却下: T2c の床を c₀ → 0 で使う(σ₀(χ,c₀)・m_C の一様性を証明したい局面で
循環)、無制限の次 order 再帰(well-founded measure なし)。**T3b との
分離**: cut は「固定 geometry witness を構成できるか」— T3a macro:
s_n ≥ s_* > 0・固定 ρ_* ≤ r_{S,n}・core 非空・中心 core-interior; いずれか
失敗で T3b/handoff(ŝ の下界だけでは物理領域が一点へ縮む場合を除けない)。
(iii) **排他的 routing**: violation_sequence-v1 は固定 c₀・vanish none・
head_good を要求するので routing 開始型に使えない — floor 非依存の
**ptn22_countersequence-v1** を先に置き、最終 floored 枝だけ adapter。
overflow は atlas exit ではなく chart 後の HEAD9 outcome。固定 c₀ でも
one_sided と geometry failure があり直ちに T2c 床へは行けない。
bounded_below → order_drop は終端ではなく one_sided route へ接続〔annotation
[R-T3A2 R3-01]: 正本配管は (N3) → (N5) carrier flag → (N6)〕。c₀ 分岐
を先に判定して重複を解消(c₀ → 0 側の one_sided flag は metadata)。
決定 list は §8.26 (RS-2)。(iv) **入口 gate**: PS-9 は valid | nogo のまま、
前に `t3_gate-v1 := directly_absorbed | remez_ready(floor_certificate,
head_good, provenance) | retract_exact_qr | nogo | unresolved` を置き
〔annotation [R-T3A1 R2-04]: これは裁定の記録であり型の authoring location
ではない — 正本は §8.26 (RS-3) の 7 constructor 版(t2cov_handoff /
t3b_handoff を追加、remez_ready に closure field を必須化)〕、
`floor_certificate := fixed_chart_floor | deep_flat_floor | scale_floor`
で共通 consumer interface に一般化(floored 一種類限定では T3b/deep-flat
lane が入れない)。PS-9 写像: detected → nogo、not_proven → unresolved
(PS-9 object 未生成の作業状態 — 第三 variant にしない)、remez_ready →
T3c 完了・全 route closure・C₂₂ ref・checked_clear 後のみ valid、
directly_absorbed 単独では valid を生成しない、exact-QR は valid/nogo 外。
(v) **分割**: T3a-1 ROUTE-SPEC(3–5R)/ T3a-2 ONE-SIDED-INNER(4–7R)/
T3a-3 DEEP-FLAT-HEAD(5–8R)/ T3a-4 ROUTE-CLOSE(2–4R)、計 14–24R
(#19 の 2–4R は撤回)。routing 型・versioned adapter・provenance 排他の
査読負荷を「短補題」として過小評価しない。

**注記(2026-11-06 — T3a0-BOX-CORRECTION、本文は不変)**: (LF-2) box_fit の構成子 from_standard_box_premise
は撤回、(LF-0) 末尾の「窓の位置 t₀ の一様 bound は不要(T₀ を撤廃)」と (LF-6) (α) の現行利用は evidence 付き
要素に限定 — 現行正本は §8.52 (BX-1)(BX-2)。

### 8.26 GC-5-T3a-1 PTN22-ROUTE-SPEC(routing 型・決定順・入口 gate — 登録のみ、**accepted、R-T3A1 R6 受理 SHA `6557d6b`**)

**目的**: consult #20 (iii)(iv) の routing 型を **proof claim なしで登録**
する(PTN-SPEC 方式)。本 packet は**いかなる不等式・排他性・網羅性の
成立も主張しない** — 型・決定順・adapter・gate のみ。排他・網羅の証明は
T3a-4、各 lane の証明は T3a-2/T3a-3/T3b/T3c の義務。

**(RS-1) raw countersequence 型(floor 非依存)[R-T3A1 R1-01][R1-05]**:
  `ptn22_countersequence-v1 := (θ 列 ref(admissible T3 config 列 — 各
   要素は t3_witness と window_geometry を持つ。**chart・c₀・vanish_flag・
   head_outcome のいかなる仮定も置かない**), **要素ごとの raw/reduced pair
   ref**(𝐁_n、𝐁̃_n — (PS-1)/(PS-2) の 2 層、divisor_record 経由の写像 ref、
   g(𝐁_n) = g(𝐁̃_n) は (F2²-4) の exact 相殺で**同一オブジェクト参照**),
   窓列 (W_n, S_n, s_n, L_{C,n}) の ref(window_contract の同一オブジェクト
   参照 — L_{C,n} = |W_n| はここから読む), **g_n の定義 ref**((PS-1)/(F2²-2)
   の g := G(H_n)、H_n = B̃₁,n/B̃₂,n), 違反度 record(R_n := ‖g_n‖_{W_n}/
   ‖g_n‖_{S_n} と正規化違反度 R_n·(s_n/L_{C,n})⁹ → ∞ の evidence),
   provenance(checked_same_provenance の対象 = 上の全 field))`。
  **部分列 selector**(countersequence 用の独立型):
  `cs_selector-v1 := (添字集合 {n_k} ref, 違反度 evidence の {n_k} への
   制限(発散列の部分列は発散 — 移送 evidence), 上の全 field の {n_k} への
   制限 + checked_same_provenance の再検証)` — §8.25 の
   subsequence_transport はこの型の face_approach 側の instance(参照方向:
   §8.25 → 本型ではなく、本型が独立に定義され §8.25 の field と同形)。
  **carrier_witness の部分列制限 adapter〔[R-T3A2 R4-03] reviewer 指示に
  よる登録追加(in-place、前例 [R-T3A0 R7-01])〕**:
  `restrict_carrier_witness(carrier_witness-v1, cs_selector-v1) →
   carrier_witness-v1` — 成分別 frame 記録の strong 収束 ref を {n_k} へ
  制限(strong 収束列の部分列は同一極限へ strong 収束 — 制限 evidence)、
  floor_checked は chart 一様(frame 幾何のみの inf — 列に依らない chart
  ref)なので不変、vanish_flag の evidence(norm 極限 ref・atlas outer
  routing の要素ごと検証)を {n_k} へ制限(極限の部分列 = 同一極限、要素
  ごと検証は部分集合で保存)、checked_same_provenance を cs_selector の
  添字集合で再検証。(RS-3) の restrict_to_selector(floor_witness 用)と
  同形の制限 adapter で、(N5) は両 lane ともこの adapter の出力を消費する
  (chart_context の carrier_witness-v1 ref は θ 列全体の witness、(N5) の
  入力はその選択部分列への制限)。
  **route_context-v1(決定 list が各 node で要求する上流 witness を同一列に
  束ねる adapter — 段階型 [R-T3A1 R2-01])**: discriminated union
  `base_context(countersequence ref, cs_selector-v1, 要素ごとの
   atlas_witness-v1 ref(§8.17 — (N1) が消費), checked_same_provenance)|
   chart_context_pre(base_context + c0_witness-v2 列 ref(§8.25 — (N2)
   の入力), carrier_witness-v1 ref(§8.22 — (N5)), head_outcome-v1 ref
   (§8.21 — (N8)/(N8′)), 追加 ref の checked_same_provenance(同一 θ 列・
   同一部分列・同一 raw pair))|
   bounded_chart_context(chart_context_pre + c0_dichotomy-v1.bounded_c0
   ref((N2) の出力 — c* > 0 と部分列 ref))|
   vanishing_chart_context(chart_context_pre + c0_dichotomy-v1.vanishing_c0
   ref((N2) の出力)+ face_approach_witness-v2 ref(§8.25 — (N3)/(N4)))`
   〔[R-T3A2 R5-01][R6-01] reviewer 指示による in-place 型訂正(前例
   [R-T3A0 R7-01]): 旧記載 chart_context は face_approach_witness-v2 を全
   chart lane で必須化していたが、同型は「落とした成分の係数 → 0・c₀⁽ⁿ⁾
   → 0」を必須 field とするため bounded_c0 lane では構成不能で (N5)/(N7′)/
   (N8′) が型上到達不能だった(R5)。R5 の face_slot 版は (N1) 時点で (N2)
   の判定が未確定なため構成循環が残った(R6)。よって **段階型**に分離:
   (N1) は chart_context_pre を構成、(N2) が c0_dichotomy-v1 を判定して
   lane 別 context を構成し、(N3)/(N4) は vanishing_chart_context のみ、
   (N5) 以降は両 context を入力とする(lane は context の constructor で
   決まる — 不一致は fail-closed)。以後「chart_context」と書かれた箇所は
   段階に応じて chart_context_pre / bounded_chart_context /
   vanishing_chart_context のいずれかを指す(各 node の入力段階は上記)〕。
  **(N1) は base_context を入力**とし、atlas outcome = chart の場合にのみ
  chart_context_pre を構成して (N2) へ渡す(lower-rank / exact-QR 枝は
  chart 専用 witness を要求しない — base_context で終端)。**(N2) は
  chart_context_pre を入力**とし、判定結果で bounded_chart_context |
  vanishing_chart_context を構成して後続 node へ渡す〔[R-T3A2 R6-01]〕。
  各 node は自分の段階の context を入力とし、要求 ref が欠落なら node
  不成立(fail-closed)。
— (PS-7) の一様定数不存在の仮定から T3c が抽出する列の**型**。§8.23 の
violation_sequence-v1 は固定 c₀・vanish_flag = none・head_good を要求する
ので routing の**開始型には使えない**: それは (RS-2) の最終 floored lane
でのみ **adapter** `to_violation_sequence(route_context-v1, chart ref,
c₀ 固定 evidence((N2) bounded_c0), floor_input-v1, head_good ref)` により
構成する。

**(RS-2) 決定順(decision list — 各 node は typed record、排他・網羅は
T3a-4 の証明義務であり本節は登録のみ)**: 入力 = route_context-v1(各段で
cs_selector-v1 により部分列を取ってよい — 違反度・provenance を移送)。
- **(N1) atlas outcome**(§8.17 (AT) — closed-world: lower-rank | exact-QR |
  chart。**overflow は atlas exit ではない**: chart 後の HEAD9 outcome):
  - lower-rank → **T3a0 消費の adapter**(登録のみ [R-T3A1 R1-02]):
    `absorb_via_t3a0-v1 := (ptn_lower_face-v2 ref(proven |
    trivial_one_component), **identity_adapter**(countersequence の g_n と
    T3a0 の g_r が同一 reduced pair・同一 window_contract 上の同一関数で
    あることの identity ref — raw/reduced 写像は (F2²-4)、窓は window_
    contract の同一オブジェクト参照), 違反度矛盾の導出 := **T3a-4 義務**
    (本節は「T3a0 の accepted 不等式が identity_adapter の下で
    countersequence に適用可能」という消費条件の型のみ — 不等式・矛盾は
    主張しない))` → 終端 `directly_absorbed(absorb_via_t3a0-v1)`;
    **nogo(反例 ref)** → t3_gate-v1.nogo(detected evidence ref := 反例を
    (PS-9) detected 型へ変換した ref — **変換の構成は T3a-4 義務**、変換
    不能なら unresolved)[R-T3A1 R3-02]((N4) と同じ fail-closed adapter)。
  - exact-QR → `retract_exact_qr(qr_global_witness ref)`((PS-6) retract —
    valid/nogo の外)。
  - chart → (N2)。
- **(N2) c₀ 二択(chart 枝 — c₀ 分岐を one_sided より先に判定)[R-T3A1
  R1-06]**: `c0_dichotomy-v1 := vanishing_c0(cs_selector-v1, c₀(config_{n_k})
  → 0 の evidence)| bounded_c0(cs_selector-v1, c* > 0 と c₀(config_{n_k})
  ≥ c* eventual の evidence)` — **同一 selector の部分列上で両 constructor は
  evidence により排他**(極限 0 と下界 c* > 0 は両立しない)、任意の列は
  liminf の二択でいずれかの部分列を持つ(網羅の証明は T3a-4)。branch
  provenance = selector ref を後続 node に伝搬。出力 context は
  bounded_chart_context | vanishing_chart_context(route_context-v1 の
  段階型 — [R-T3A2 R6-01])。
  - **vanishing_c0** → (N3)。one_sided flag はこの側では metadata(α/β/
    order_drop と競合する branch にしない)。
  - **bounded_c0** → (N5)。
- **(N3) ratio_branch**(§8.25 face_approach_witness-v2): **vanishing** →
  (N4); **bounded_below** → order_drop(§8.25 — one_component face)→
  **終端ではない**: rank-4 pair が one-component face に近づくことを示す
  のみ ⟹ **(N5) carrier vanish_flag へ接続**〔[R-T3A2 R3-01] reviewer
  指示による in-place 配管訂正(前例 [R-T2C R7-01][R-T3A0 R7-01]): 旧記載
  「(N6) one_sided_route へ接続」を置換。理由: order_drop(正規化前
  ‖B̃₂‖ → 0)は正規化後の vanish_flag を含意しない(§8.27 (OS-0)(b) の
  反例)ので、(N6) の hypothesis vanish_flag = one_sided は (N5) の
  carrier_witness-v1 から供給されなければならない。order_drop lane の
  (N5) 入力 = chart_context の carrier_witness-v1(同一 cs_selector 部分列
  上)、one_sided → (N6)(one_sided_evidence の第 1 field = この
  carrier_witness ref)、none → (N7′) 以下 bounded_c0 側と同一規約〕。
- **(N4) face approach**(§8.25 (LF-6)): **alpha_proven** → `absorb_via_t3a0-v1`(ptn_lower_face-v2 の
  alpha_proven ref + identity_adapter(rank-4 の g_n と face の g₃ が同一窓
  列上 — §8.25 (LF-6) の同一 θ 列・同一窓 (Ŵ, Ŝ) 束縛の identity ref)—
  矛盾導出は T3a-4)→ directly_absorbed; **beta_routed**
  (face_deep_flat-v1)⟹ **(N7) fixed geometry?**: no → T3b handoff /
  yes → (N8) HEAD9 actual defect; **nogo(反例 ref)** → t3_gate-v1.nogo
  (detected evidence ref := face_approach の反例を (PS-9) detected 型へ
  変換した ref — **変換の構成は T3a-4 義務**、変換不能なら unresolved)
  [R-T3A1 R2-02]。
- **(N5) carrier vanish_flag**(carrier_witness-v1 — 入力 lane は (N2)
  bounded_c0 と (N3) bounded_below/order_drop の 2 本〔[R-T3A2 R3-01]〕):
  **one_sided** → (N6);
  **none** → lane 別〔[R-T3A2 R4-01] reviewer 指示による in-place 配管
  訂正: order_drop lane は c₀(config_n) → 0 の枝(§8.25)であり T2c の
  floor_input-v1(K_χ(c₀) 所属・固定 c₀ > 0)を満たせないので、旧記載の
  lane 非依存な「none → (N7′) → (N8′) → T2c floored」は bounded_c0 lane
  に限定する〕:
    - bounded_c0 lane((N2) 経由): **none** → (N7′) fixed core geometry?:
      no → T3b handoff / yes → (N8′) HEAD9 outcome(fixed-chart lane —
      下記定義): head_good → **T2c floored** → adapter to_violation_
      sequence → T3c; head_overflow → T2c-ov。
    - order_drop lane((N3) bounded_below 経由): **none** → (N7) fixed
      geometry?: no → T3b handoff / yes → (N8) HEAD9 actual defect
      (deep-flat lane — cs_selector は vanishing_c0 の部分列、床は
      deep_flat_floor-v1): head_good → deep_flat_floor-v1 / head_overflow →
      T2c-ov。(N4) beta_routed と同じ deep-flat lane に合流する(合流点の
      入力型は (N8) の必須 field で同一 — face 構造は要求しない)。
- **(N6) one_sided_route-v1**(登録 — 証明は T3a-2):
  `block_dominant(t* ∈ S, side, projective-ratio evidence max(|H(t*)|,
  1/|H(t*)|) ≥ e, C = 3.2 — (F2²-3)(a) で吸収 → directly_absorbed)|
  inner_window(side, comparability evidence e^{−1} ≤ |H| ≤ e on S〔[R-T3A2
  R1-01] annotation: 境界規約は D := max(|H|, 1/|H|) < e — §8.27 (OS-1)〕,
  s_n → 0 / geometry-collapse evidence, center → surviving-zero evidence,
  (PS-5) inner-chart ref → T3b handoff)`。
- **(N7)(N7′) fixed_geometry_witness-v1**(macro/micro cut — 登録):
  `(s_* > 0 with s_n ≥ s_* eventual, ρ_* > 0 with ρ_* ≤ r_{S,n} eventual,
  core 非空 evidence(W_core,n(ρ_*) ≠ ∅ eventual), 中心 core-interior
  flag)` — 全 field 充足 = yes、いずれか欠落 = no(T3b handoff record
  `t3b_handoff-v1 := (失敗 field の列挙, countersequence 部分列 ref)`)。
  ŝ = s/L_C の下界だけでは物理領域が一点へ縮む場合を除けないため、
  s_n ≥ s_* は物理 scale で要求する。
- **(N8) HEAD9 actual defect(deep-flat lane — 登録、証明は T3a-3)
  [R-T3A1 R1-03]**: 消費する object は §8.22 (CC-6a) の **raw defect そのもの
  f_n^{raw} := (B̃₁,n + B̃₂,n)/‖B̃₁,n + B̃₂,n‖_ℱ**(正規化前の分子 N_n :=
  B̃₁ + B̃₂ は別 object — f_n^{raw} は N_n の exact norm 正規化)。必須
  field: `(f_n^{raw} ref((CC-6a) identity), N_n ≢ 0 の evidence(exact-QR
  は (N1) で除外済み — その ref), ζ_n 列 ref(moving center — head_outcome
  の ζ 列と同一オブジェクト), raw_restatement 検証 ref((CC-6)),
  checked_same_provenance)`。(HA-2)/(HA-3) の二択を消費: head_good →
  `deep_flat_floor-v1`(下記 (RS-3) — **T2c の σ₀(χ,c₀)/m_C は c₀ → 0 で
  使えない(循環)ので新規床、T3a-3 義務**)| head_overflow → T2c-ov
  handoff。§8.25 (LF-6)(β) の λ_n = 1/ε_n
  記録は**情報 field に降格**(消費は本 lane の exact 正規化経由。1/ε_n
  表現を消費する場合は checked_renorm_boundedness 必須 — 本 packet では
  消費しない)。
- **(N8′) HEAD9 outcome(fixed-chart lane — 登録)〔[R-T3A2 R4-02] reviewer
  指示による定義追加(in-place、前例 [R-T3A0 R7-01]): route_context と
  (N5) が参照していた未定義 node の正本定義〕**: 入力 lane は (N2)
  bounded_c0 → (N5) none → (N7′) yes のみ。消費 object は (N8) と**同一**
  (f_n^{raw} = (CC-6a) の raw defect、ζ_n 列、raw_restatement、
  checked_same_provenance — (N8) の必須 field をそのまま要求)。head_outcome-v1
  の二択: head_good → **T2c floored**: floor_input-v1 を構成(K_χ(c₀)
  所属 evidence := (N2) bounded_c0 の c* と部分列 ref、vanish_flag = none :=
  (N5) の restrict_carrier_witness 出力 ref、provenance 同一)→
  floor_witness-v1.floored → restrict_to_selector → floor_certificate-v1.
  fixed_chart_floor → violation_sequence-v2.fixed_chart → T3c;
  head_overflow → T2c-ov handoff。(N8) との差は**床の種類のみ**
  (fixed_chart_floor vs deep_flat_floor)であり、(N8) が vanishing_c0 の
  cs_selector を要求するのに対し (N8′) は bounded_c0 の cs_selector を
  要求する(fail-closed: lane 不一致なら node 不成立)。

**(RS-3) 入口 gate と共通 floor interface [R-T3A1 R1-04][R2-03][R2-04][R3-01]**:
  `deep_flat_floor-v1 := (cs_selector-v1(vanishing_c0 の部分列), f_n^{raw}
   ref((N8)), head_good ref, **床 statement(登録のみ — 証明は T3a-3)**:
   ∃σ_df > 0: 十分先で ‖J⁹f_{n_k}^{raw}(ζ_{n_k})‖ ≥ σ_df/2、および carrier 側
   ∃m_df > 0: 十分先で min_{W_core,n_k(ρ_*)} max_i|B̂_{i,n_k}| ≥ m_df/2
   (fixed_geometry_witness-v1 の ρ_* 上 — (N7) 通過が前提; §8.23 の半減
   eventual 規約に揃える), **M_C ref**(上界 max_i|B̂_{i,n}| ≤ C_R — RKHS、
   全 n pointwise — §8.23 (FL22-3) と同一), **ν ≤ 9 記録**(head_good の
   ord_{ζ_*}(f_*) ≤ 9 — §8.23 (FL22-4) の defect-order 形、core-interior
   中心 flag 付き), **連鎖不等式記録**(defect・carrier 両側 eventual 形
   flag — §8.23 (FL22-3) と同形), **raw_restatement 検証 ref**((CC-6)),
   checked_same_provenance)` [R-T3A1 R2-03]。
  **certificate_adapter(量化域の明示)**: floor_witness-v1.floored は
  **chart 一様**(admissible pair 全体の inf)、deep_flat_floor-v1 は
  **選択部分列上**の床。消費側(§8.23 の列-矛盾 schema、T3c)が必要と
  するのは選択部分列上の eventual 床のみなので、`floor_certificate-v1` の
  consumer interface を **selected_sequence 形に統一**し、
  fixed_chart_floor は「chart 一様 ⟹ 当該部分列上」の制限 adapter
  (`restrict_to_selector(floor_witness-v1.floored, cs_selector-v1)`)を
  経て同形に落とす。deep_flat_floor は field 単位で floored と一対一
  (σ₀/2 ↔ σ_df/2、m_C(ρ)/2 ↔ m_df/2、M_C、ν ≤ 9、連鎖、raw_restatement)。
  **消費型への接続(versioned consumer schema)[R-T3A1 R3-01]**: §8.23 の
  violation_sequence-v1 は固定 c₀・vanish_flag = none・固定 ρ ≤ r_{S,n} を
  要求し、deep-flat lane(vanishing_c0)と scale lane(ρ_n = κ s_n)は
  これを満たせない。そこで **§8.23 本文は不変更**のまま、消費型を
  discriminated union として登録する:
  `violation_sequence-v2 := fixed_chart(violation_sequence-v1 — 既存 lane、
   restrict_to_selector 済み)| deep_flat(**chart_context ref**(θ 列・atlas
   witness 列(chart 安定化・checked_zero_free)・carrier_witness-v1・
   head_outcome-v1 — 直接供給 field の実体 [R-T3A1 R5-01]), cs_selector-v1
   (vanishing_c0), deep_flat_floor-v1, head_good ref, fixed_geometry_
   witness-v1(ρ_* ≤ r_{S,n} eventual・core 非空・core-interior 中心),
   **raw_restatement 検証 ref**(chart_context の carrier_witness-v1 が持つ
   (CC-6) 検証 flag — 同一オブジェクト), 違反度 → ∞ の selector 制限
   evidence, checked_same_provenance(chart_context の全 ref を対象) —
   vanish_flag は metadata で要求しない)| scale(**chart_context ref**(同上),
   cs_selector-v1, scale_floor-v1.proven ref, rescale_input-v1(ρ_n = κ s_n・
   零点 margin κ・core 非空 evidence — §8.24 (TS-2)), head_good ref,
   **raw_restatement 検証 ref**(chart_context の carrier_witness-v1 経由 —
   scale_floor-v1.proven 自体は raw_restatement を持たないため variant 側で
   明示束縛 [R-T3A1 R5-01]), 違反度 → ∞ の selector 制限 evidence,
   checked_same_provenance(chart_context の全 ref を対象))`。
  **§8.23 消費契約との field 対応(「同一 field」主張の撤回 [R-T3A1
  R4-01])**: violation_sequence-v1 の必須 field は §8.23 (FL22-5) の
  とおり {θ 列(t3_witness・window_geometry・χ atlas witness with
  wzf_cover.checked_zero_free), ζ 列(D̄(t₀,R_col) 所属), chart 安定化,
  共通 c₀, K_χ(c₀) threshold, core 非空(同一 ρ・threshold), core-interior
  中心 flag, ρ ≤ r_{S,n} eventual, head_good(good_witness), raw_restatement,
  floor_input-v1 ref(vanish_flag = none 継承), checked_same_provenance,
  違反度 → ∞} であり、床と違反度だけではない。deep_flat / scale variant は
  これを **field 単位で次のとおり対応**させる(直接供給 / 置換 / adapter
  義務 の 3 区分):
  - **直接供給(同一 field)**: θ 列(atlas witness の checked_zero_free
    込み — chart_context)、ζ 列(head_outcome の ζ 列)、chart 安定化
    (base_context の atlas 列)、head_good、raw_restatement(carrier_witness-
    v1)、checked_same_provenance、違反度 → ∞(cs_selector-v1 の制限 evidence)。
  - **置換(v1 の field を variant 固有 field で置き換える — 消費側は置換
    後の field を読む)**: 共通 c₀ + K_χ(c₀) threshold → deep_flat:
    vanishing_c0 selector / scale: c0_dichotomy の当該枝 selector;
    ρ ≤ r_{S,n} eventual → deep_flat: fixed_geometry_witness-v1 の ρ_* /
    scale: rescale_input-v1 の零点 margin κ(ρ_n = κ s_n); core 非空・
    core-interior → deep_flat: fixed_geometry_witness-v1 / scale:
    rescale_input-v1 の core 非空 evidence + T3b の bounded-overlap cover
    (core-interior 中心は scale lane では拡大 bubble 被覆側で処理 — 置換
    先 = scale_floor-v1 の cover 記録); floor_input-v1(vanish_flag = none
    継承)→ deep_flat: deep_flat_floor-v1(vanish_flag は metadata)/
    scale: scale_floor-v1.proven(同上)。
  - **adapter 義務(登録のみ — 構成は当該 packet の義務)**: (a) σ・ν の
    供給: deep_flat は deep_flat_floor-v1 の σ_df / ν ≤ 9 記録が直接供給;
    **scale は scale_floor-v1 が m̄_C・κ・cover しか持たない**ので、defect
    側 σ_sc は head_good の列ごとの ε 下界(liminf β ≥ ε — (HA-2))から
    `head_to_sigma(good_witness) — T3b 義務`で、ν ≤ 9 は good_witness の
    ord 記録から直接供給; (b) M_C: 両 variant とも RKHS 上界 C_R(全 n) —
    直接; (c) 連鎖不等式記録(両側 eventual 形): deep_flat は
    deep_flat_floor-v1 に含む / scale は `scale_chain_adapter — T3b 義務`
    (σ_sc/2・m̄_C/2 の eventual 形を rescale 座標で記録)。
  **schema 実行**: 各 variant について §8.23 の列-矛盾 schema を上の対応表
  の field で実行する義務は **T3c**(fixed_chart は §8.23 登録済み、
  deep_flat / scale は対応表を伴って T3c で再登録・実行)。**変換不能時**:
  `not_proven-v1 := (不足 field の列挙 ref(上の対応表の未充足行),
  発生 node((N1)–(N8)のいずれか), cs_selector-v1 ref, 発生 lane)` を構成
  して t3_gate-v1.unresolved(not_proven-v1)で fail-closed に停止(PS-9
  object 未生成)。
  remez_ready の floor_certificate-v1 field は、この v2 variant への
  ref を伴って初めて構成される(fixed_chart_floor ↔ fixed_chart、
  deep_flat_floor ↔ deep_flat、scale_floor ↔ scale の一対一)。
  `floor_certificate-v1 := fixed_chart_floor(floor_witness-v1.floored ref)|
   deep_flat_floor(deep_flat_floor-v1)| scale_floor(scale_floor-v1.proven
   ref — §8.24 (TS-2))`、
  `t3_gate-v1 := directly_absorbed(absorb_via_t3a0-v1 | block_dominant
   ref)| remez_ready(floor_certificate-v1, head_good ref, checked_same_
   provenance, **T3c 完了 ref, 全 route closure ref(T3a-4 出力), C₂₂ ref,
   checked_clear evidence** — 4 field 欠落 = constructor 不成立、premature
   valid を型で排除)| retract_exact_qr(qr_global_witness ref)|
   nogo(detected evidence ref)| unresolved(not_proven-v1)|
   t2cov_handoff(head_overflow_candidate ref)| t3b_handoff(t3b_handoff-v1)`。
「floored × head_good のみ通す」は既存 T2c lane(fixed_chart_floor)では
正確だが、T3 全体では floor_certificate の 3 variant を通す。

**(RS-4) (PS-9) への写像**: PS-9 は `valid | nogo` のまま(不変更)。
detected → ptn22_witness-v1.nogo; not_proven → unresolved = **PS-9 object
未生成の作業状態**(第三 variant にしない — fail-closed 維持); remez_ready
→ T3c 完了・全 route closure・C₂₂ ref・checked_clear が揃った後のみ
valid; directly_absorbed は countersequence を除去する証明材料であり
**単独では valid を生成しない**; exact-QR は valid/nogo の外((PS-6))。

**(RS-5) 排他・網羅の登録(主張しない)**: (N1)–(N8) の各 node の分岐が
排他かつ網羅であること、および全 lane の終端が t3_gate-v1 の 7 constructor
{directly_absorbed, remez_ready, retract_exact_qr, nogo, unresolved,
t2cov_handoff, t3b_handoff} のいずれかに落ちることは **T3a-4 ROUTE-CLOSE の
証明義務**((N5)/(N8) の T2c-ov 送付 = t2cov_handoff、(N6) inner_window /
(N7) 失敗 = t3b_handoff)。本 packet は各 node の
型が well-formed であることのみ。

**scope(非主張)**: 排他性・網羅性(T3a-4)、one_sided 二分岐の証明
(T3a-2)、deep_flat_floor(T3a-3)、scale_floor(T3b)、Remez 合成と C₂₂
(T3c)、人間による査読は未実施。

### 8.27 GC-5-T3a-2 ONE-SIDED-INNER(one_sided routing の証明 — **accepted、luna fixed-SHA `61a14c1` R-T3A2 R8、8R**)

**目的**: consult #20 (i) の one_sided 独立 routing(§8.26 (N6)
one_sided_route-v1)を証明する。**主張は 2 つ**: (OS-2) block_dominant の
吸収(定数 3.2)と (OS-3) inner_window の局在補題(窓の縮小と中心の
生存成分零点への収束)。他は型接続(OS-0/OS-4/OS-5)。

**(OS-0) one_sided の到達性と (N3) order_drop からの接続**:
- (a) 到達性の注記(主張ではなく整合確認): consult #20 反例 — CONF_i(d₀)
  の合流成分 C₂ = c(e^{q_a} − e^{q_b}) は Newton frame {e^{q_a},
  (e^{q_b} − e^{q_a})/t} の係数 (0, −ct) を持ち ‖C₂‖_ℱ ≍ |c|t → 0 —
  固定 K_χ(c₀) 内で vanish_flag = one_sided は到達可能で、(CC-4)(CC-7) が
  この variant を明示的に許容することと整合。よって one_sided は c₀ 境界
  から独立した routing である。
- (b) order_drop 接続の型充足 [R-T3A2 R2-01]: (N3) bounded_below ⟹
  (§8.25) child 2 の全係数 → 0 ⟹ 原子の ℱ-norm は箱上で両側有界((B3-3))
  なので **正規化前** ‖B̃_{2,n}‖_ℱ ≤ C_atom·Σ_{child 2}|ĉ_a| → 0。**これは
  正規化後 ‖B̂_{2,n}‖ = ‖B̃_{2,n}‖/ρ_n → 0 を含意しない**(ρ_n = ‖𝐁̃_n‖_⊕
  に下界がない — 例: 生存側が合流 B̃_{1,n} = 1 − e^{τ_n z}、消滅側
  B̃_{2,n} = τ_n(e^{q₃} + e^{q₄})、τ_n → 0 では両成分 norm が Θ(τ_n) で
  ‖B̂_{2,n}‖ = Θ(1) — consult #20 が撤回した「raw 係数と成分 norm の混同」
  と同型)。よって **order_drop → one_sided は本 packet の導出ではなく、
  (N5) carrier_witness-v1 の vanish_flag(正規化 pair の norm 極限
  evidence — (CC-7) の object)を消費する**: 配管は **(N3) bounded_below →
  (N5) → (N6)**(§8.26 (N3) の in-place 訂正 [R-T3A2 R3-01]; (N4) は
  vanishing 側のみ通る)で、order_drop lane が (N6) に入るのは (N5) が
  one_sided を返した場合のみ((N5) の入力は restrict_carrier_witness
  (chart_context の carrier_witness-v1, cs_selector-v1) の出力 — [R-T3A2
  R4-03])、それ以外((N5) none)は order_drop lane では (N7) → (N8)
  deep-flat lane へ(T2c の固定 c₀ 床へは行かない — [R-T3A2 R4-01]、本
  packet 外)。one_sided_evidence
  は (N5) の carrier_witness ref を第 1 field とし、(CC-7) の one_sided
  constructor の第 2 field「atlas outer routing との一致検証」は
  chart_context の atlas witness で検査する(**不一致なら constructor
  不成立 ⟹ not_proven-v1 → unresolved** — fail-closed。一致の証明は本
  packet の主張外)。

**(OS-1) S 上の二分法(各 n で exact・排他・total)[R-T3A2 R1-01][R1-02]
[R1-03]**:
- **ℂP¹ 値と支配度 D**: H_n := [B̂_{1,n} : B̂_{2,n}] は (F2²-2)(+ annotation)
  により ℂP¹ 値の連続写像(B₂ のみの零点で [1 : 0] = ∞、B₁ のみの零点で
  [0 : 1] = 0、共通零点で projective jet 値 [a_k : b_k] — 両者 0 は除外)。
  **D([a : b]) := max(|a|/|b|, |b|/|a|) ∈ [1, ∞]**(a = 0 または b = 0 の
  ちょうど一方なら ∞ — H = 0, ∞ と jet 値を同一の定義で扱う)。D は ℂP¹
  上 [1, ∞] 値で連続。
- **窓の規約 [R-T3A2 R2-02]**: S_n := window_contract (PS-4) の**閉区間**
  S = [t_c − s_n/2, t_c + s_n/2](長さ s_n)、W_n := 同 contract の cell 窓 W
  (|W_n| = L_{C,n}、S_n ⊂ W_n)。**他の窓との同一視はしない**: (F2²-3) の
  J_k(長さ ρ)と zf_witness (ZF-3) の半開 S_zf = [a_S, b_S)(長さ ρ/13、
  S_zf ⊂ J_k)は別 object であり(長さが異なる — R2 指摘)、本 packet は
  それらを参照しない。(OS-2) が (F2²-3)(a) を用いるのは**証明の逐語再利用**
  (t* ∈ source 窓の 1 点評価 + target 窓上の天井 2 のみを使い、窓長に依存
  しない — J_k ↦ S_n、I_k ↦ W_n の置換)であって J_k = S_n の同定ではない。
  **零点自由性は消費しない**: D は ℂP¹ 値で零点でも定義され((F2²-2) +
  訂正)、以下の不等式は共通零点では非厳密形で用いる。
- **二分法**: 各 n について
    **block_dominant**: ∃t* ∈ S_n: D(H_n(t*)) ≥ e /
    **inner_window**: ∀t ∈ S_n: D(H_n(t)) < e
  — **厳密な補集合**(D = e は block 側 — (F2²-3)(a) の評価 g ≥ 1 − 1/e は
  D ≥ e で成立)。countersequence の部分列は鳩の巣により一方が全 n で
  成立する部分列を持つ(cs_selector-v1 で選択、違反度・provenance を移送)。
  inner_window では S_n 上に非共通零点はない(B₂ のみ / B₁ のみの零点は
  D = ∞ ≥ e で block 側)ので、S_n 上 pointwise に **|B̂_{1,n}| ≤ e|B̂_{2,n}|
  かつ |B̂_{2,n}| ≤ e|B̂_{1,n}|**(非共通零点以外では D < e より厳密、共通零点
  では両辺 0 の等号 — [R-T3A2 R2-03])。(OS-3) はこの非厳密形のみを使う。

**(OS-2) block_dominant の吸収**: (F2²-3)(a) 逐語 — t* で g_n(t*) =
|1 + H|/max(1, |H|) ≥ 1 − 1/e ≥ 0.63(WLOG |H(t*)| ≥ e、対称性 G(w) =
G(1/w))、天井 g ≤ 2 より **‖g_n‖_{W_n} ≤ 2 ≤ 3.2‖g_n‖_{S_n}**、すなわち
R_n ≤ 3.2。countersequence の正規化違反度 R_n(s_n/L_{C,n})⁹ → ∞ と
(s_n/L_{C,n})⁹ ≤ 2⁻⁹ から R_n → ∞ — **矛盾**。よって block_dominant の
部分列は countersequence に含まれ得ない: 終端 `directly_absorbed
(block_dominant(t*, side, evidence, C = 3.2))`(この矛盾導出は 1 行なので
本 packet で閉じ、T3a-4 は集約のみ)。∎

**(OS-3a) 補題(正規化 pair の成分 raw strong 極限 — c₀ 非依存)
[R-T3A2 R1-04]**: **正規化の明示**: ρ_n := ‖𝐁̃_n‖_⊕、B̂_{i,n} := B̃_{i,n}/ρ_n
(§8.23 の raw 正規化)、gauge 側は C_{i,n} = U_n B̂_{i,n}((CC-2) の
C_n = ρ_n^{−1}U_n𝐁̃_n と同一 — U_n ユニタリで ‖C_{i,n}‖ = ‖B̂_{i,n}‖)。係数
単位球上の原子係数 ĉ は**正規化前**の量であり、B̂ の frame 係数は ĉ/ρ_n
型で ρ_n → 0 なら非有界になり得る — よって「係数球上で有界」からは
何も出ない(R1 の指摘どおり)。正しい有界性は **成分ごとの Gram 床**から
出る: (CC-2)/(CC-3) の成分 frame(単一原子 / SEP_i(d₀) の分離対 /
CONF_i(d₀) の (B3-4a) Newton frame)の Gram 行列 G_i は **frame の幾何
(chart 型座標)のみの関数で係数に依存しない**ので、(CC-3) の
inf_{K_χ(c₀)} λ_min G_⊕ は係数因子 {|c_a| ≥ c₀} に依らず chart 型因子
上の inf に等しい — **λ_χ := inf λ_min G_i > 0 は c₀ 非依存の chart 定数**
((CC-3) の受理済み主張の依存関係の読み直し — 新主張ではない)。gauge
側で C_{i,n} = Σ_ℓ b_{ℓ,n} v_{ℓ,n}(v = (CC-2) frame)と書くと
  **λ_χ ‖b_n‖² ≤ b_n^* G_{i,n} b_n = ‖C_{i,n}‖² ≤ ‖𝐂_n‖²_⊕ = 1**
⟹ **‖b_n‖ ≤ λ_χ^{−1/2}(有界)**。frame は部分列で ℱ-strong 収束
((CC-2)/(B3-4a))、b_n → b_*(有界列の部分列)、raw 引き戻し (CC-6b) の
w^{raw}_{ℓ,n} = U_n^{−1}v_{ℓ,n} は strong section で raw strong 収束し
Gram は unitary 不変なので、**B̂_{i,n} = Σ_ℓ b_{ℓ,n} w^{raw}_{ℓ,n} →
Σ b_{ℓ,*}w^{raw}_{ℓ,*} =: B̂_{i,*} raw strong** ✓。norm は strong 収束で
保存: ‖B̂_{i,*}‖ = lim ‖B̂_{i,n}‖。**c₀ の役割**: (CC-3) の c₀ は係数退化面
(rank drop)を chart 族から除く閉族パラメタであって Gram 床の定数では
ない — 本補題は chart 枝(support rank 一定・frame が定義される)であれば
bounded_c0 / vanishing_c0(order_drop 経由)の両 lane で適用可能〔[R-T3A3
R1-01] annotation: 適用条件は **lane 非依存**(chart 枝 χ 一定・raw 正規化・
(CC-6b) strong section のみ — 到達経路を仮定しない)。「order_drop 経由」は
例示であって仮定ではない — 条件の明示は §8.28 (DF-3a)〕。∎

**(OS-3) inner_window 局在補題**: 仮定: chart 枝、carrier_witness-v1 の
vanish_flag = one_sided(**side = 2 で述べる — side = 1 は添字交換
(1 ↔ 2) で逐語**: 仮定(D の定義・inner_window・正規化 ‖𝐁̂‖_⊕ = 1・
(OS-3a))と結論は全て交換対称 [R-T3A2 R6-02]。**side 記法の対応
[R-T3A2 R7-01]**: (CC-7)/(N6) の side ∈ {[1 : 0], [0 : 1]} は正規化 pair
(B̂₁, B̂₂) の norm 極限の射影点であり、**vanish([1 : 0]) := 2**(B̂₂ が
消滅、極限 pair (B̂_{1,*}, 0))、**vanish([0 : 1]) := 1**(B̂₁ が消滅、極限
pair (0, B̂_{2,*}))、**surv(side) := 3 − vanish(side)**。本 packet の整数
「side = 2」は vanish(side) = 2 の略記で、(OS-4) の record は側の値を
(CC-7) の射影記法で持ち、成分添字は vanish/surv で書く。
vanish(side) = 2 の場合: ‖B̂_{2,n}‖_ℱ → 0、‖B̂_{1,n}‖_ℱ → 1 —
raw 正規化 ‖𝐁̂_n‖_⊕ = 1 と U_n のユニタリ性により raw/gauge の norm は
一致 — (OS-3a)。vanish_flag は (N5) carrier_witness-v1 から消費 —
(OS-0)(b))、部分列上 inner_window(∀t ∈ S_n: D(H_n(t)) < e、特に
|B̂_{1,n}| ≤ e|B̂_{2,n}| on S_n)、窓 S_n は (OS-1) の**閉区間**で
S_n ⊂ W_n ⊂ W̄(chart の compact 域 — §8.23 (FL22-2) と同じ; S_n は
compact なので Hausdorff 極限もそのまま compact 区間)。
**結論**: (i) **s_n → 0**; (ii) 任意の t_n ∈ S_n(特に中心 t_{c,n})は
部分列で t_* ∈ W̄ に収束し、**B̂_{1,*}(t_*) = 0**(t_* は生存成分の raw
strong 極限の零点); (iii) S_n ⊂ B(t_*, s_n + |t_{c,n} − t_*|) → {t_*}
(窓は生存成分の零点へ縮む)。
**証明**: (OS-3a) で部分列上 B̂_{1,n} → B̂_{1,*} strong、‖B̂_{1,*}‖ = 1
(≢ 0)。RKHS 評価(sup_{W̄}|f| ≤ C_R‖f‖_ℱ)より W̄ 上 B̂_{2,n} → 0 一様、
B̂_{1,n} → B̂_{1,*} 一様。inner_window より S_n 上 |B̂_{1,n}| ≤ e|B̂_{2,n}|
≤ e C_R‖B̂_{2,n}‖ → 0 **一様**(閉区間 S_n 全体で — (OS-1) の非厳密形)。(i): s_n ≥ s_* > 0 の部分列があれば
S_n → S_*(Hausdorff、compact)で |S_*| ≥ s_*; t ∈ S_*° に対し t_n ∈ S_n、
t_n → t を取ると |B̂_{1,*}(t)| ≤ |B̂_{1,*}(t) − B̂_{1,n}(t_n)| + |B̂_{1,n}(t_n)|
→ 0(一様収束 + 連続性)⟹ B̂_{1,*} ≡ 0 on S_* ⟹ 一致定理で ≡ 0 ⟹
‖B̂_{1,*}‖ = 0 ≠ 1 — 矛盾。(ii): t_n ∈ W̄ compact → t_*、|B̂_{1,*}(t_*)| =
lim |B̂_{1,n}(t_n)| = 0 ✓。(iii) は (i)(ii) から。∎
**注記**: 「one_sided なら g → 1 で自明」は偽(consult #20)— inner_window
では両成分が S_n 上で同程度に小さく、g は projective inner 領域の値を取る。
これは (PS-5) の inner chart(t_* での rescaling)の対象 = **T3b** の
zero/bubble rescaling 入力。

**(OS-4) T3b handoff の構成**: inner_window 枝で
  `t3b_handoff-v1(失敗 field := {s_n → 0 — fixed_geometry_witness-v1 の
   s_n ≥ s_* が構成不能}, countersequence 部分列 ref)` を §8.26 (N7) の
  規約どおり構成し、追加 evidence として `inner_window_record-v1 :=
  (side ∈ {[1 : 0], [0 : 1]}((CC-7) 記法 — (OS-3) の vanish/surv 対応
  [R-T3A2 R7-02]), comparability evidence(D(H_n) < e on S_n の検証 ref),
  s_n → 0 evidence((OS-3)(i)), 中心収束 t_{c,n} → t_* と
  **B̂_{surv(side),*}(t_*) = 0** の evidence((OS-3)(ii)、strong 極限 ref
  ((OS-3a))), (PS-5) inner chart ref(t_* での outer/inner 2 枚 — 極限 pair
  は生存成分 B̂_{surv(side),*} のみ非零(消滅成分の位置に 0)の退化型で
  ある旨の flag), cs_selector-v1, checked_same_provenance)` を付す —
  record の成分添字は全て vanish(side)/surv(side) 経由で side = [1 : 0] と
  [0 : 1] の双方をひとつの constructor で扱う(side 別の record は作らない)。

**(OS-5) 出力契約**: §8.26 (N6) の one_sided_route-v1 を実現:
  `block_dominant(t*, side, evidence, C = 3.2, directly_absorbed 記録
  ((OS-2)))| inner_window(inner_window_record-v1, t3b_handoff-v1)`
+ (OS-0)(b) の `one_sided_evidence((N5) carrier_witness-v1 ref(正規化
pair の norm 極限 evidence), atlas 一致検証 ref | not_proven-v1)`。
fail-closed(field 欠落 = constructor 不成立)。

**受理記録**: luna fixed-SHA `61a14c19ace5c196c54198c07969812f68a4c022`
(R-T3A2 R8、2026-09-03)。R1–R7 の blocking 計 16 件(境界規約の排他化・
ℂP¹ 上の D・窓規約・(OS-3a) の正規化と c₀ 非依存 Gram 床・order_drop →
one_sided の (N5) 経由化・§8.26 配管訂正 3 件・(N8′) 定義・restrict_
carrier_witness・段階型 route_context・side 記法)を適用。§8.3 (F2²-2)
(F2²-3)・§8.26・consult #20 記録への reviewer 指示 in-place 訂正は audit
marker [R-T3A2 R1-01][R1-02][R2-03][R3-01][R4-01][R4-02][R4-03][R5-01]
[R6-01] 付き。証明ドラフト・複数 LLM の fixed-SHA 査読のみ・人間による
査読は未実施。

**scope(非主張)**: T3b の inner 解析(t_* 周りの rescaling と床)、
(OS-0)(b) の atlas 一致の証明、order_drop lane における vanish_flag の
決定(= (N5)/(CC-7) の object)、c₀ → 0 側 one_sided metadata の消費、
有効値、人間による査読は未実施。

### 8.28 GC-5-T3a-3 DEEP-FLAT-HEAD(deep-flat lane の床 — **accepted、luna fixed-SHA `6b7133c` R-T3A3 R9、9R**)

**目的**: §8.26 (N8) が登録した deep-flat lane(vanishing_c0 側 — (N4)
beta_routed → (N7) yes、および (N3) order_drop → (N5) none → (N7) yes)で、
(RS-3) に **statement 登録済み**の `deep_flat_floor-v1` の床を**証明**する。
T2c(§8.23)の σ₀(χ, c₀)・m_C(χ, c₀, ρ) は K_χ(c₀) 固定の chart 一様床で
c₀ → 0 列には使えない(循環 — (N8) 注記)。本 packet の床は **選択部分列上
の eventual 床**(certificate_adapter の selected_sequence 形)であり、
chart 一様性は主張しない。**新規に必要な解析道具は 1 つだけ**: c₀ 非依存の
raw strong 極限 — §8.27 (OS-3a)(受理済み)。残りは §8.21/§8.23 の逐語
再利用である。

**(DF-0) 入力(型)**: `deep_flat_input-v1 := (vanishing_chart_context ref
(§8.26 route_context-v1 段階型 — (N4) beta_routed 経路)| order_drop_none_
context ref(vanishing_chart_context + restrict_carrier_witness 出力
(vanish_flag = none)— (N3) → (N5) none 経路), cs_selector-v1(vanishing_c0
の部分列 {n_k} — 以下添字 n はこの部分列上), fixed_geometry_witness-v1
((N7) yes: s_n ≥ s_*、ρ_* ≤ r_{S,n} eventual、W_core,n(ρ_*) ≠ ∅ eventual、
中心 core-interior flag), f_n^{raw} ref((CC-6a) identity — (N8) 必須
field), N_n ≢ 0 evidence((N1) の exact-QR 除外 ref), ζ_n 列 ref,
raw_restatement 検証 ref((CC-6)), checked_same_provenance)` — fail-closed。
入力 lane に **vanish_flag の要求はない**((RS-3) の「metadata で要求
しない」に整合 — (DF-3)/(DF-4) は one_sided を許す形で証明する)。

**(DF-0′) chart 安定化 selector(typed producer)[R-T3A3 R1-02]**: (RS-3) の
violation_sequence-v2.deep_flat が要求する「atlas witness 列(chart 安定化)」
の producer を本 packet で定義する:
  `chart_stabilization-v1 := (
   **label 安定化** [R-T3A3 R2-01]: chart_label(§8.17 atlas_witness-v1 の
   chart label — RTC / TR3 / PL4 / XC1 等の closed-world constructor)、
   chart_sublabel((AD22-3) — TR3(root_far) | TR3(root_collapse) | none)、
   χ((CC-3) の成分別 chart 型(SEP/CONF/単原子)の組 — chart_label から
   決まる)、原子 label 割当(4 原子の label 全順序 — 有限)、
   **rooted_cluster_topology-v1**(typed projection [R-T3A3 R5-01][R6-01]):
   source type = §8.17 (AT-4) atlas_witness-v1 の「cluster tree 型(node
   scale 付き)」field(以下 cluster_tree-v1 と呼ぶ — (AT-1) の rooted
   cluster tree: 葉 = 原子 label、internal node = 分離 scale 水準、各
   internal node に scale 値)。**定義**:
     `rooted_cluster_topology-v1 := (shape ∈ {T1, T2, T3, T4, T5}(§6.1 の
      完全列挙 — 置換を除く 5 種、多分岐込み), nested_leaf_sets(各 internal
      node をその子孫葉の原子 label 集合で表した集合族 — root = 全 4 label、
      子は親の真部分集合、兄弟は互いに素))`;
     `forget_scale : cluster_tree-v1 → rooted_cluster_topology-v1` := 各
      internal node の scale 値を落とし、node をその子孫葉 label 集合に置換
      する。**source-type 不変条件(消費側の検証 — forget_scale の構成
      条件、不成立なら constructor 不成立 = fail-closed)[R-T3A3 R7-01]**:
      (i) 各 internal node は **≥ 2 子**(単一子 node 禁止 — R7 反例
      root → 単一子 → 4 葉では両 node の葉集合が一致し identity が衝突
      する)、(ii) 子の葉集合は親の葉集合の**分割**(互いに素・和 = 親)、
      (iii) internal node の葉集合は非 singleton(|·| ≥ 2)、(iv) 葉集合族は
      laminar(任意の 2 集合は包含か互いに素)、(v) shape と集合族の一致を
      constructor で検証。(i)–(iv) の下で **葉集合 → node は単射**((i)(ii)
      より子の葉集合は親の真部分集合、よって異なる node は異なる葉集合)
      — これが well-definedness の根拠であり、「node → 葉集合」だけでは
      足りない。(AT-1) の階層 clustering(各 internal node = 分離 scale
      水準で ≥ 2 cluster に分かれる)は構成上 (i)–(iv) を満たすと読めるが、
      本 packet はそれを主張せず**検証条件として要求する**(source type
      の不変条件の正本化は (AT-1)/(AT-4) 側の versioned 拡張候補 — 上流
      観察として scope に記録)。
      **再構成規則(集合族 → parent / children / shape)[R-T3A3 R8-01]**:
      nested_leaf_sets F は internal node の葉集合族なので葉自体は含まない
      — 再構成は **拡大族 F⁺ := F ∪ {{a} : a ∈ L}**(L = 4 原子 label、
      singleton = 葉)の上で行う: parent(S) := F⁺ の中で S ⊊ T を満たす
      最小の T(laminar + 有限なので一意)、children(T) := F⁺ の中で T の
      真部分集合のうち極大なもの(分割 (ii) により T を覆う — singleton を
      含めるので R8 反例 T1: F = {{a,b,c,d}} では children(root) = 4 葉、
      T2: F = {{a,b,c,d},{a,b}} では children(root) = {{a,b},{c},{d}}、
      children({a,b}) = {{a},{b}} と正しく復元される)、shape := root から
      arity を再帰的に読んだもの(§6.1 の再帰定義 T(1)/T(2)/T(3)/T(4) に
      沿って 5 種のいずれかに一意に落ちる — (v) で検証)。等式は F の
      集合族としての等しさ(F⁺ は F から一意に決まるので同値)。
   **canonical 表現と等式**: node identity = 葉 label 集合、child 順序は
   集合族に現れない(順序非依存)。等式 = nested_leaf_sets の集合族としての
   等しさ(label-preserving rooted-tree equality)。**有限性**: 4 label 上の
   nested 集合族は有限(shape 5 種 × 葉 label 割当 ≤ 4! なので ≤ 120)—
   (AT-1) の「4 葉 rooted tree × 2|2 labeling は有限個」と同じ勘定。scale
   値は実数で n ごとに変わり得る(R5 反例: q₁₂ = 1/n で topology 一定・
   scale 毎回異なる)ので projection で落とす)、**pivot_leaf ∈ {4 原子の
   label}**(common_gauge_record-v1.1 の typed field — (AD22-2) の pivot は
   「最細 scale cluster」に依存し、同一 XC2・同一 label 割当でも最細
   cluster が n で交代し得る(R3 反例: 偶数 n で {11,21}、奇数 n で
   {12,22} が最細)ので、topology と pivot_leaf の両方を安定化対象に含める
   — 「最細 cluster」の識別には scale 値が要るが、pivot_leaf 自体を直接
   安定化するので scale 値の identity は不要 [R-T3A3 R5-01])
   [R-T3A3 R3-01][R4-01][R4-02](R3 版の「permutation」「scale tree 型
   (二分木)」は typed field でなく、二分木は (AT-1) の多分岐 topology を
   覆わないため撤回 — permutation は (AD22-2) の決定的規約が pivot_leaf と
   label 全順序から定める派生量で独立の安定化対象ではなく、本 packet は
   消費しない)、
   stabilized selector(cs_selector-v1 の合成 — 入力 selector の部分列で
   全要素の atlas witness と common_gauge_record-v1.1 が同一 (chart_label,
   sublabel, χ, label 割当, rooted_cluster_topology-v1, pivot_leaf) を
   持つもの)、全要素検証 ref;
   **gauge データの identity(安定化ではなく transport)**: frame_input-v2.1
   ref(chart_context の carrier_witness-v1 が持つ ref — 同一オブジェクト)
   とその common_gauge_record-v1.1 の field identity: pivot_leaf(**上の
   安定化対象** — stabilized selector 上で一定であることは選択の定義その
   もの [R-T3A3 R3-01]; (AD22-2) の決定的規約は各 n での値を定めるだけで
   n 間の一定性は与えない)、section_id(FR §8.4 の section 識別子 —
   record の field をそのまま参照、変更しない)、U_n(同 record — pivot
   一定の下で pivot パラメタ中心の section 適用)、strong_section evidence
   (**sequence-level identity** [R-T3A3 R4-01]: common_gauge_record-v1.1 は
   θ 列全体に対する 1 つの record であり、その strong_section evidence は
   「θ 列の U_n が単一の U_* へ strong 収束する」という列全体の検証 ref —
   (CC-7) の constructor 条件により、この evidence を欠く列では
   carrier_witness-v1 が構成されず chart_context_pre 自体が存在しない
   (fail-closed)。本 packet は**この ref を stabilized selector へ制限する
   だけ** — strong 収束列の部分列は同一極限へ strong 収束、(AD22-2) の
   再証明はしない)、node_scale_bridge(**本 packet 非消費** — 成分は ≤ 2
   原子なので (CC-2) の frame 構成に node の代表葉対選択は現れない;
   (AD22-2) の代表葉対規約が多分岐 node(arity 3/4)で未定義である点は
   上流の観察として scope 節に記録し、本 packet の主張には使わない
   [R-T3A3 R4-02]);
   **frame identity**: (CC-2) の成分 frame 記録(carrier_witness-v1 の
   「成分別 frame 記録(strong 収束 ref)」— restrict_carrier_witness
   (§8.26 [R-T3A2 R4-03])で stabilized selector へ制限したもの)、
   d₀ identity ref((CC-3) の帯 [d₀, 2d₀] を定める chart 定数 — global
   ref、列に依らない);
   違反度 evidence の再制限, checked_same_provenance の再検証)`。
**存在(鳩の巣)**: label 安定化の対象 (chart_label, sublabel, χ, label
割当) は closed-world の typed constructor の直積で **有限個**なので、
無限列 {n_k} のうち少なくとも一組が無限回現れる — その添字集合が
stabilized selector(直積の有限性: chart_label・sublabel・χ・label 割当は
closed-world constructor、rooted_cluster_topology-v1 は forget_scale の像で
4 label 上の nested 集合族(≤ 120 通り — §6.1 shape × label 割当)、
pivot_leaf は 4 値 [R-T3A3 R4-01][R5-01][R6-01]。同一性判定は集合族の
等式なので typed に検証可能。**scale 値付きの
tree object は安定化対象にしない** — 実数値で有限性がないため)。
cs_selector-v1 の合成は再び cs_selector-v1(発散列の部分列は発散、全
field の制限、provenance 再検証)。**section_id・U_n・strong section は
安定化の対象ではない**: これらは carrier_witness-v1
経由の frame_input-v2.1 record が θ 列全体で既に持つ evidence を制限する
だけ(strong section が record に無い列は (CC-7) の constructor 条件を
満たさず、そもそも chart_context_pre が構成されない — fail-closed)。
**(OS-3a) の条件 (i)(iii) はこの record で供給される**((DF-3a))。以下
の添字 n はすべて **stabilized selector 上**とする((DF-0) の cs_selector-v1
field はこの出力で置換 — 入力段階の selector は情報 field に降格)。∎

**(DF-0″) 選択部分列への ref transport(型閉包)[R-T3A3 R2-02]**: 本
packet が消費・出力する全 ref を **同一の stabilized selector** に制限する
adapter を定義する:
  `restrict_deep_flat_refs(stabilized selector) := (
   fixed_geometry_witness-v1 → 同型(s_n ≥ s_*・ρ_* ≤ r_{S,n}・core 非空は
   eventual 条件で部分列に保存、core-interior flag も eventual — identity
   ref + 制限 evidence),
   head_outcome-v1 → 同型((HA-6) の完全 constructor: head_good では
   liminf β ≥ ε が部分列で保存(liminf は部分列で非減少)、ζ 列・
   weak/compact-open 極限記録・ord ≤ 9 記録を制限; head_overflow では
   β → 0 が保存),
   f_n^{raw} ref・N_n ≢ 0 evidence・ζ_n 列 ref・raw_restatement 検証 ref
   → 要素ごとの ref の制限,
   carrier_witness-v1 → restrict_carrier_witness(§8.26),
   chart_context(段階型 — vanishing_chart_context)→ 上の全 ref の制限の
   組 + checked_same_provenance の再検証)`。
以後 (DF-1)–(DF-6) の各 ref はこの adapter の出力を指す(略記「head_good
ref」= restrict 済み head_outcome-v1.head_good の ref)。∎

**(DF-3a) (OS-3a) の適用条件(lane 非依存の明示)[R-T3A3 R1-01]**: §8.27
(OS-3a) の証明が使う仮定は (i) chart 枝で χ 一定(成分 frame が (CC-2)/
(CC-3) のとおり定義され、Gram 床 λ_χ が frame 幾何のみから出る)、(ii) raw
正規化 ‖𝐁̂_n‖_⊕ = 1、(iii) (CC-6b) の strong section による raw 引き戻し —
の 3 つのみで、**列が当該 lane に到達した経路(order_drop / beta_routed)
は仮定に現れない**((OS-3a) 本文の「order_drop 経由」は例示 — annotation
[R-T3A3 R1-01])。(i) は (DF-0′) の chart_stabilization-v1、(ii) は §8.27
の正規化、(iii) は chart_context の atlas witness 列((AD22-2) strong
section)で供給される。よって **beta_routed lane を含む deep-flat lane
全体で (OS-3a) が適用可能**。∎

**(DF-1) exact-norm HEAD9 adapter(macro 側の二択)**: (CC-6a) のとおり
(HA-1)–(HA-3) は f の provenance(原子構造・箱・gauge・**c₀**)を使わず、
単位 norm・weak compact・核 norm 連続のみを使う。よって選択部分列上の
f_n^{raw}(‖f_n^{raw}‖_ℱ = 1、N_n ≢ 0)と ζ_n ∈ D̄(t₀, R_col) に対し
**逐語成立**: β_n := ‖J⁹_{ζ_n} f_n^{raw}‖ ∈ [0, C_R]、部分列で
  **head_good: liminf β_n =: ε > 0** / **head_overflow: β_n → 0**
のちょうど一方((HA-2))。head_good では (HA-3) により f_n^{raw} ⇀ f_*
(weak、compact-open 収束込み)、ζ_n → ζ_*、**f_* ≢ 0、ord_{ζ_*}(f_*) ≤ 9**。
head_overflow では (HA-4) の `head_overflow_candidate`(frame_input-v2.1
ref は chart_context の atlas witness 列から — standard box は standing
束縛で c₀ に依らない)を構成し **T2c-ov handoff**(PS-9 detected は生成
しない — fail-closed、(HA-4) と同文)。§8.25 (LF-6)(β) の λ_n = 1/ε_n は
消費しない((N8) の降格規約)。∎

**(DF-2) defect 床 σ_df(選択部分列上・eventual 形)**: head_good の
liminf β_n = ε > 0 から **σ_df := ε** とおくと、十分先で
  **‖J⁹ f_n^{raw}(ζ_n)‖ = β_n ≥ σ_df/2 ≥ (σ_df/(2C_R))・sup_{D̄(t₀,R_out)}
  |f_n^{raw}|**
(sup ≤ C_R‖f_n^{raw}‖_ℱ = C_R — RKHS)。(FL22-3) と同形(半減 eventual
規約)。σ_df は**列ごとの存在のみ**(chart 一様下界は非主張 — (HA-2) の
注記と同じ)。∎

**(DF-3) carrier 床 m_df(選択部分列上・c₀ 非依存)**: 対象は raw 正規化
pair 𝐁̂_n = 𝐁̃_n/‖𝐁̃_n‖_⊕(§8.27 (OS-3a) の正規化)。
- **(a) core**: W_core,n(ρ_*) := closure{t ∈ W_reg,n : dist(t, ⋃_c U_{c,n}
  ∪ Σ_n) ≥ ρ_*}((FL22-2)(a) 逐語 — ρ を fixed_geometry_witness の ρ_* に
  固定)。compact、min 達成、非空は witness の field(eventual)。
- **(b) 円板 zero-freeness**: (FL22-2)(b) 逐語 — (AT-3) checked_zero_free
  membership + t 側の erosion により、十分先(ρ_* ≤ r_{S,n} 以降)で
  t ∈ W_core,n(ρ_*) なら各 B̂_{i,n} は D(t, ρ_*) 上 zero-free。**c₀ は
  使われていない**(U_c membership と実部距離のみ)。
- **(c) 床**: **m_df := liminf_n min_{W_core,n(ρ_*)} max_i|B̂_{i,n}(t)| > 0**
  を示す。0 と仮定すると、さらなる部分列で min → 0: min 達成点
  t_m ∈ W_core,m(ρ_*) で max_i|B̂_{i,m}(t_m)| → 0。**raw strong 極限は
  (OS-3a)**((DF-3a) の条件 (i)–(iii) — c₀ 非依存: 成分 Gram 床 λ_χ は
  frame 幾何のみ、(CC-6b) 引き戻し)により部分列で 𝐁̂_m → 𝐁̂_* raw
  strong、‖𝐁̂_*‖_⊕ = 1
  (norm 保存)。t_m → t_* ∈ W̄(compact)。十分先で D(t_*, ρ_*/2) ⊂
  D(t_m, ρ_*) なので各 B̂_{i,m} は固定円板 D(t_*, ρ_*/2) 上 zero-free、
  strong ⟹ 局所一様収束 ⟹ **Hurwitz**: 各成分極限は円板上 zero-free か
  恒等零。両成分は t_* で消える(max → 0 の極限値)から zero-free 側は
  不可能 ⟹ 両成分とも円板上恒等零 ⟹ 一致定理で全平面恒等零 ⟹
  ‖𝐁̂_*‖_⊕ = 0 ≠ 1 — **矛盾**。よって m_df > 0、十分先で
  **min_{W_core,n(ρ_*)} max_i|B̂_{i,n}| ≥ m_df/2**((RS-3) の半減 eventual
  規約)。**one_sided でも成立**: 論法は「両成分が同時に恒等零になれない」
  のみを使い、片側消滅(‖B̂_{2,*}‖ = 0)でも生存側が zero-free で t_* で
  非零 ⟹ 矛盾は同じ。(FL22-2)(c) との差は「対角列 + K_χ(c₀) threshold」
  が「選択部分列 + (OS-3a)」に置き換わった点だけ。
- **(d) 上界**: M_C := C_R、max_i|B̂_{i,n}(t)| ≤ C_R‖B̂_{i,n}‖_ℱ ≤ C_R
  (pointwise・全 n — (FL22-3) と同一)。∎

**(DF-4) projective order ν ≤ 9(defect-order 形・core-interior 中心 —
(FL22-4) の deep-flat 版、**独立登録** [R-T3A3 R1-03])**: (FL22-4) は
floor_input-v1 の vanish_flag = none に限定された主張なので逐語再利用
ではない。本補題は同じ defect-order 形の定義と Hurwitz 論法を **vanish_flag
非要求**(one_sided 込み)で独立に述べ、証明する(以下「(FL22-4) と同じ」は
論法の出典表示であり依存ではない)。定義: **ν_{ζ_*} := ord_{ζ_*}(f_*) −
min_i ord_{ζ_*}(B̂_{i,*})**(和の極限は経由しない — (FL22-4) と同じ理由)。core-interior flag(十分先で ζ_n ∈
W_core,n(ρ_*))より (DF-3)(b) で各 B̂_{i,n} は D(ζ_n, ρ_*) 上 zero-free、
ζ_n → ζ_* だから固定円板 D(ζ_*, ρ_*/2) 上で Hurwitz((OS-3a) の raw
strong 極限): 各成分極限は恒等零 or 円板上 zero-free。両成分恒等零は
‖𝐁̂_*‖_⊕ = 1 に矛盾 ⟹ 非恒等零の成分は ζ_* で非零 ⟹ **min_i
ord_{ζ_*}(B̂_{i,*}) = 0** ⟹ **ν_{ζ_*} = ord_{ζ_*}(f_*) ≤ 9**((DF-1) の
head_good)。one_sided(‖B̂_{2,*}‖ = 0 等)でも生存成分が円板上 zero-free で
ord 0 を与えるので min_i = 0 は変わらない。**field 契約**: deep_flat_floor-v1
の「ν ≤ 9 記録」は本 (DF-4) を出典とする((RS-3) の「(FL22-4) の
defect-order 形」は形の参照であり、(FL22-4) の vanish_flag 制約を継承
しない)。∎

**(DF-5) 量的連鎖記録**: (FL22-3) の恒等式 **g_n(t) = δ_n・|f_n^{raw}(t)|
/ max_i|B̂_{i,n}(t)|**、δ_n := ‖B̃₁+B̃₂‖_ℱ/‖𝐁̃_n‖_⊕ は raw 定義のみから
出るので選択部分列上でそのまま成立、δ_n は t 非依存で二窓比 ‖g‖_W/‖g‖_S
で厳密相殺(T3c が消費するのは (DF-2) の分子床と (DF-3) の分母床のみ)。
両側とも eventual 形 flag 付きで記録。hop 幾何(S, W, s)への接続は
T3c/T3b の義務(本 packet は床の存在のみ — (FL22-3) と同じ線引き)。∎

**(DF-6) 出力契約**: (RS-3) の `deep_flat_floor-v1` を**全 field 充足で
構成**: cs_selector-v1(= (DF-0′) の stabilized selector — 以下の全 ref は
(DF-0″) でこの selector に制限済み)、chart_stabilization-v1 ref((DF-0′) —
(RS-3) deep_flat variant の「chart 安定化」field の producer)、
**fixed_geometry_witness-v1 identity ref**((DF-0″) 制限済み — (DF-3) の
ρ_* と (DF-4) の core-interior flag の出所)、**head_outcome-v1 ref**
((HA-6) の完全 constructor、(DF-0″) 制限済み — head_good variant)、
**carrier_witness-v1 ref**(restrict_carrier_witness 済み)、**vanishing_
chart_context ref**((DF-0″) 制限済み)、f_n^{raw} ref、σ_df/2 床
evidence((DF-2))、m_df/2 床 evidence(ρ_* 上・(DF-3))、M_C ref
((DF-3)(d))、ν ≤ 9 記録(core-interior flag 付き・(DF-4))、連鎖記録
((DF-5))、raw_restatement 検証 ref、checked_same_provenance —
→ `floor_certificate-v1.deep_flat_floor`。head_overflow 枝は
`t2cov_handoff(head_overflow_candidate)`((DF-1))。fail-closed(field
欠落 = constructor 不成立)。violation_sequence-v2.deep_flat の**組立**
(本出力 + chart_context + fixed_geometry_witness + 違反度 selector
evidence)は T3a-4 ROUTE-CLOSE の義務 — ただし **同一 selector・同一
provenance の束縛は本 packet で完了**: deep_flat variant の cs_selector-v1
(vanishing_c0)field は (DF-0′) の stabilized selector と同一オブジェクト、
chart_context ref・fixed_geometry_witness-v1・head_good ref・raw_
restatement 検証 ref は (DF-0″) の制限済み ref と同一オブジェクトで
なければならない(T3a-4 は identity 検証のみ — 再選択・再制限は禁止)。

**受理記録**: luna fixed-SHA `6b7133caee101061a9749b08fa2067d1723055ae`
(R-T3A3 R9、2026-09-03)。R1–R8 の blocking 計 13 件(全て型・selector・
transport 側: (OS-3a) の lane 非依存化、chart_stabilization-v1 の安定化
対象(chart_label・sublabel・χ・label 割当・rooted_cluster_topology-v1・
pivot_leaf)と有限性、restrict_deep_flat_refs、(DF-4) の独立登録、
forget_scale の不変条件と F⁺ 再構成)を適用。証明本体((DF-1)–(DF-5) の
HEAD9 adapter・Hurwitz 床・ν ≤ 9)は R1 から blocking なし。証明ドラフト・
複数 LLM の fixed-SHA 査読のみ・人間による査読は未実施。

**scope(非主張)**: chart 一様な σ/m 床(sequence 形のみ)、core 非空性と
帯域 routing(fixed_geometry_witness の field / T3b)、T2c-ov 橋、
violation_sequence-v2.deep_flat の組立(T3a-4)、node_scale_bridge の消費、
cluster_tree-v1 の不変条件 (i)–(iv) が (AT-1) の構成から従うことの証明
(本 packet は消費側で検証するのみ — [R-T3A3 R7-01])、有効値、人間による
査読は未実施。**上流観察(本 packet 非依存・記録のみ)[R-T3A3 R4-02]
[R7-01]**: cluster_tree-v1 の型不変条件(≥ 2 子・分割・非 singleton・
laminar)は (AT-1)/(AT-4) に明記されていない(versioned 拡張候補); §8.19 (AD22-2) の node 代表葉対規約は「左子 / 右子」を
前提とし、(AT-1) の多分岐 node(root arity 3/4)では未定義 — node_scale_
bridge を消費する下流 packet(現時点でなし)が現れた時点で versioned
拡張の obligation として §4 に登録する(orange 判断)。

**注記(2026-11-05 — SIGMA0 P7、本文は不変)**: (DF-1) の二択は §8.45 (FB-1)(FB-4)
により常に head_good(c₀ witness・K_χ(c₀) 所属・vanish_flag を使わない床)、(DF-2)
の σ_df = ε は σ_df ≥ σ₀^𝒢(a, b, t₀, R_col) を満たす(固定した中心域について —
§8.45 (FB-6)(i))。§8.46 (RU-1)。

**注記(2026-11-10 — P7-CONSUMER-CORRECTION、本文は不変)**: 上の注記(2026-11-05 — SIGMA0 P7)が引く §8.45 (FB-1)(FB-4)(FB-6)(i) の
現行の読みは §8.54 (PR-1)(PR-3)(e)、§8.46 (RU-1) の読みは §8.55 (PC-1)。

### 8.29 GC-5-T3a-4 ROUTE-CLOSE(決定 list の閉包 — **accepted、luna fixed-SHA `104105e` R-T3A4 R6、6R**)

**目的**: §8.26 (RS-5) が T3a-4 に委ねた義務を果たす: (A) (N1)–(N8) の各
node の分岐が**部分列規約の下で排他かつ網羅**であること、(B) 全 lane が
t3_gate-v1.1 の constructor((RC-3)(0) — 8 個)のいずれかに落ちること、(C) (N1) lower-rank と
(N4) alpha_proven の **違反度矛盾の導出**(登録済み adapter の消費)、(D)
nogo → (PS-9) detected の変換 adapter、(E) violation_sequence-v2.deep_flat
の identity 組立、(F) countersequence 矛盾への統合(条件付き閉包
statement)。本 packet は新しい解析不等式を証明しない — 受理済み不等式の
消費と型の閉包のみ。

**(RC-0′) 入力型の前提(versioned — exact-QR の除外)[R-T3A4 R1-03]**:
§8.26 (RS-1) の ptn22_countersequence-v1 は v ≢ 0 条件を持たず、型上は
exact-QR 列(v ≡ 0 — (PS-6) の retract 対象)も含み得る。本 packet は
  `ptn22_countersequence-v1.1 := v1 + jf9_branch_ref(各要素の JF₉ 分岐
   flag = v ≢ 0 の ref — GCRouteRecord-v4、(PS-9) valid の要件と同一物)`
のみを消費する(v1 の定義本文は不変 — versioned 下流拡張、前例
frame_input-v2 → v2.1)。v ≡ 0 の要素を含む列は countersequence では
なく (PS-6) retract の対象(qr_global_witness へ)。**exact-QR との排他を
型で固定する checked constructor [R-T3A4 R2-03]**: v1.1 は
  `checked_qr_consistency := (
   (i) 各要素の GCRouteRecord-v4 ref と JF₉ 分岐 flag = v ≢ 0 の直接検証,
   (ii) 各要素の atlas_witness-v1.exit の **constructor tag が exact_qr で
   ないことの直接検証**(tag 比較 — qr_global_witness の有無からの導出は
   しない: §8.14 は v ≢ 0 での qr_global_witness の不在を明記せず、cell_id +
   α 参照は witness 全体の一意性を保証しないため [R-T3A4 R3-06]),
   (iii) (i)(ii) の record が同一 cell_id・同一要素を指すことの ref 同一性
   検証,
   いずれか不成立 = constructor 不成立)`
を必須 field とする((i)(ii) は**独立に要求**され、一方から他方を導く
主張はしない)。よって v1.1 の列では (N1) exact_qr は (ii) により**型上
起こらず**、lane 表の retract_exact_qr は**非 countersequence 入力に対する
型上の終端**として保持する。

**(RC-0) 部分列規約(閉包の意味)**: countersequence の任意の部分列は
countersequence である(違反度 R_n(s_n/L_{C,n})⁹ → ∞ は部分列で保存 —
cs_selector-v1 の移送 evidence)。よって「網羅」は **「任意の countersequence
は、各 node で高々有限回の部分列選択を経て、いずれかの terminal に到達する
部分列を持つ」**の意味で証明する(各 node は route_context の段階型に
より cs_selector-v1 を取ってよい — (RS-2) 冒頭)。「排他」は**同一部分列上
で 2 つの constructor が同時に成立しない**こと。

**(RC-1) 各 node の排他・網羅**:
- **(N1)**: atlas_witness-v1.exit は closed-world の discriminated union
  lower_rank | exact_qr | chart((AT-4))— 要素ごとに exactly one。列に
  対しては鳩の巣(3 値)で一方が無限回現れる部分列を取る(base_context の
  cs_selector)。排他は constructor 分離で型上成立。
- **(N2)**: liminf_n c₀(config_n) の二択 — = 0 なら c₀(config_{n_k}) → 0 の
  部分列(vanishing_c0 の evidence)、> 0 なら c* := liminf/2 > 0 で eventual
  ≥ c*(bounded_c0 の evidence)。**排他**は同一部分列上で「極限 0」と
  「eventual 下界 c* > 0」が両立しないことから(§8.26 (N2) の記述の証明)。
  網羅は liminf の実数値二分。
- **(N3)**: face_approach_witness-v2.ratio_branch は vanishing | bounded_
  below の subsequence selector 付き二択(§8.25 — liminf の二分、排他は
  evidence)。vanishing → (N4)、bounded_below → order_drop → (N5)(§8.26
  [R-T3A2 R3-01])。**order_drop の定義は一つ** [R-T3A4 R1-01]: §8.25 の
  比較記録の constructor order_drop は ratio_branch = bounded_below の
  場合に構成されるもの(「bounded_below 枝: … order_drop」)であり、(N3)
  bounded_below の帰結と同一オブジェクト。(N4) は vanishing 側のみを
  入力とするので (N4) に order_drop は現れない(R1 版の lane 13 は撤回)。
- **(N4)**: 入力 = ratio_branch = vanishing の部分列。§8.25 の比較記録は
  vanishing 枝で「さらなる部分列上で alpha_proven | beta_routed のちょうど
  一つ」((α)/(β) — (LF-6))、または **nogo(反例 ref)**(比較 statement が
  破綻する反例が構成された場合の constructor — (LF-7)/(TS-1))。排他は
  constructor 分離。**evidence 不足は nogo ではない** [R-T3A4 R1-05]: (α)/
  (β) いずれの evidence も構成できず、かつ反例 ref も無い場合は
  not_proven-v1(不足 field、発生 node (N4))→ t3_gate-v1.1.unresolved
  (PS-9 の nogo は detected evidence を持つもののみ — (RS-4))。
- **(N5)**: carrier_witness-v1.vanish_flag は none | one_sided の closed-world
  ((CC-7))、要素ごと exactly one、部分列で安定(restrict_carrier_witness
  の出力に vanish_flag は 1 つ)。
- **(N6)**: §8.27 (OS-1) — block_dominant(∃t*: D ≥ e)/ inner_window
  (∀t: D < e)は厳密な補集合、部分列は鳩の巣(受理済み)。
- **(N7)/(N7′)**: fixed_geometry_witness-v1 の 4 field は各々 eventual 条件
  で、各 field について「eventual 成立」か「無限回不成立(その添字の部分列
  で恒常不成立)」かの二分(鳩の巣)。**4 field を全て検査する** [R-T3A4
  R1-07]: field 1 から順に、不成立が無限回なら恒常不成立の部分列を取り、
  次の field を**その部分列上で**検査する(eventual 成立は部分列で保存、
  恒常不成立も保存)。4 field 処理後の最終部分列上で各 field は eventual
  成立か恒常不成立かが確定している。全 field 成立 = yes、それ以外 = no で
  `t3b_handoff-v1.失敗 field := failed_fields(最終部分列上で恒常不成立の
  field の全列挙 — unchecked は空)`。排他は「同一部分列上で eventual 成立
  と恒常不成立は両立しない」。
- **(N8)/(N8′)**: (HA-2) の compact 二択 head_good | head_overflow
  (β_n ∈ [0, C_R]、liminf > 0 か = 0 か — 受理済み、§8.28 (DF-1) で raw
  版に逐語)。
- **順序と段階型**: (N1) → (N2) → {(N3) → (N4) → (N7) → (N8)} |
  {(N3) bounded_below → (N5)} | {(N2) bounded_c0 → (N5)} → (N6) | (N7′) →
  (N8′) — route_context の段階型(chart_context_pre → bounded_chart_context
  | vanishing_chart_context)により、各 node の入力 context が存在するのは
  上流の分岐結果と一致する場合のみ(型で強制、§8.26 [R-T3A2 R6-01])。

**(RC-2) terminal への落着(lane 表 — 全 lane を根から terminal まで
省略なしで列挙 [R-T3A4 R1-02])**: 各 lane の終端は (RS-2) の記述と同一
(本節は網羅の確認)。記法: 各行は (N1) から terminal までの完全経路。
  L1. (N1) lower_rank → ptn_lower_face-v2.proven(生存構造 = two_children)
      かつ checked_pair_identity(exact な rank drop — (RC-3)(a-exact))→
      **directly_absorbed**(absorb_via_t3a0-v1.1、g_identity = exact)。
      [R-T3A4 R3-02][R3-03]: R2 版の L1b(exit_face origin での alpha_proven
      経由)は**廃番** — (LF-6) の仮定は「rank-4 config・chart 枝・AT-2 で
      exit しない列」であり、exit_face origin(AT-2 exit witness + lower_
      rank_record のみ)には同一 θ 列・同一窓の rank-4 provenance と比較
      記録が供給されない((LF-7) の一般契約だけでは L1b を構成できない)。
      非 exact の lower-rank exit は全て L21(tag LR-EXIT)。L1c も廃番
      (同 tag)。trivial_one_component は L1 の対象外 [R3-04][R4-03][R5-02]
      — **要素 exact と極限 face を区別する**: L1 の checked_pair_identity は
      「当該要素 n で剪定原子の係数が exact 0」を要求する(要素ごとの
      条件)。(i) **要素ごとに exact な one-component**(要素 n で片方の
      child の全係数が exact 0、i* ∈ {1, 2} いずれでも)は、当該要素の
      child が ≡ 0 で (PS-3) の active_children_nonzero(両 child C_i ≢ 0、
      不成立なら t3_witness 生成禁止)に反し、要素が t3_witness を持てない
      — (RS-1) は各要素に t3_witness を要求するので、そのような要素は
      countersequence に現れない(型で排除)。(ii) **極限でのみ
      one-component になる列**(各 n で両 child 非零、係数極限で child が
      消える — R5 例 C₂,n = ε_n(e^{2z} + e^{3z})、ε_n → 0; AT-2 の係数退化
      exit はこの型)は各要素が t3_witness を持つ正当な countersequence
      要素だが、**checked_pair_identity(exact 0)を持たない**ので L1 の
      対象外 — L21(tag LR-EXIT)。(i) は「L1 が one-component face を
      吸収する必要はない」ことの根拠、(ii) は LR-EXIT の主要 instance で
      あり、本 packet はその routing を主張しない。
  L2. (N1) lower_rank → ptn_lower_face-v2.nogo(反例 ref)→ nogo_to_
      detected-v1 成功 → **nogo**(detected)。
  L3. **廃番**(R2 版の nogo 変換不能 → L21 の tag NOGO-CONV-N1)。
  L4. (N1) exact_qr → **retract_exact_qr**(v1.1 の countersequence では
      空 lane — (RC-0′)。非 countersequence 入力の型上の終端)。
  — bounded lane((N1) chart → (N2) bounded_c0 → (N5)、context =
  bounded_chart_context) —
  L5. (N1) chart → (N2) bounded_c0 → (N5) one_sided → (N6) block_dominant →
      **directly_absorbed**(block_dominant — (RC-3)(c))。
  L6. (N1) chart → (N2) bounded_c0 → (N5) one_sided → (N6) inner_window →
      **t3b_handoff**((OS-4))。
  L7. (N1) chart → (N2) bounded_c0 → (N5) none → (N7′) no → **t3b_handoff**。
  L8. (N1) chart → (N2) bounded_c0 → (N5) none → (N7′) yes → (N8′)
      head_good → T2c floored → **t3c_handoff**(floor_certificate =
      fixed_chart_floor — T3c 完了後に remez_ready へ昇格 [R-T3A4 R4-02])。
  L9. (N1) chart → (N2) bounded_c0 → (N5) none → (N7′) yes → (N8′)
      head_overflow → **t2cov_handoff**。
  — vanishing lane((N1) chart → (N2) vanishing_c0 → (N3)、context =
  vanishing_chart_context) —
  L10. (N1) chart → (N2) vanishing_c0 → (N3) vanishing → (N4) alpha_proven
       → **directly_absorbed**(absorb_via_t3a0-v1.1 — (RC-3)(b))。
  L11. (N1) chart → (N2) vanishing_c0 → (N3) vanishing → (N4) beta_routed →
       (N7) no → **t3b_handoff**。
  L12. (N1) chart → (N2) vanishing_c0 → (N3) vanishing → (N4) beta_routed →
       (N7) yes → (N8) head_good → deep_flat_floor-v1(§8.28)→
       **t3c_handoff**(floor_certificate = deep_flat_floor)。
  L13. (N1) chart → (N2) vanishing_c0 → (N3) vanishing → (N4) beta_routed →
       (N7) yes → (N8) head_overflow → **t2cov_handoff**。
  L14. (N1) chart → (N2) vanishing_c0 → (N3) vanishing → (N4) nogo(反例
       ref)→ nogo_to_detected-v1 成功 → **nogo**(detected)。
  L15. **廃番**(R2 版の nogo 変換不能 → L21 の tag NOGO-CONV-N4)。
  — order_drop lane((N3) bounded_below → order_drop → (N5)、context =
  vanishing_chart_context + restrict_carrier_witness — §8.26 [R-T3A2
  R3-01][R4-01]) —
  L16. (N1) chart → (N2) vanishing_c0 → (N3) bounded_below → (N5) one_sided
       → (N6) block_dominant → **directly_absorbed**((RC-3)(c))。
  L17. (N1) chart → (N2) vanishing_c0 → (N3) bounded_below → (N5) one_sided
       → (N6) inner_window → **t3b_handoff**。
  L18. (N1) chart → (N2) vanishing_c0 → (N3) bounded_below → (N5) none →
       (N7) no → **t3b_handoff**。
  L19. (N1) chart → (N2) vanishing_c0 → (N3) bounded_below → (N5) none →
       (N7) yes → (N8) head_good → deep_flat_floor-v1 → **t3c_handoff**
       (floor_certificate = deep_flat_floor)。
  L20. (N1) chart → (N2) vanishing_c0 → (N3) bounded_below → (N5) none →
       (N7) yes → (N8) head_overflow → **t2cov_handoff**。
  L21. **残差 lane(unresolved)[R-T3A4 R2-02][R3-07]**: **通常 terminal
       constructor の集合** T := {L1, L2, L4, L5–L14, L16–L20 の terminal}
       (directly_absorbed / nogo / retract_exact_qr / t3b_handoff /
       t3c_handoff / t2cov_handoff)に対し、L21 := 「T のいずれの constructor
       も構成できない」= unresolved(not_proven-v1 — fail-closed、(RS-3))。
       **診断 tag**(unresolved record の情報 field — lane ではない):
       `unresolved_tag := LR-EXIT((N1) lower_rank で checked_pair_identity
       なし — 旧 L1b/L1c)| NOGO-CONV-N1((N1) nogo の変換不能 — 旧 L3)|
       NOGO-CONV-N4((N4) nogo の変換不能 — 旧 L15)| CTX-MISSING(段階型
       context 不成立)| REF-MISSING(node の必須 ref 欠落)`。排他性:
       L21 は T の補集合として定義され、tag は L21 内の分類に過ぎない
       (lane 番号を持たない)。
以上で全 lane が t3_gate-v1.1 の {directly_absorbed, t3c_handoff, retract_
exact_qr, nogo, unresolved, t2cov_handoff, t3b_handoff} に落ちる ✓((RS-5)
の義務 (B) — remez_ready(v1.1 の 8 constructor の一つ)は T3c 完了後に
t3c_handoff から構成されるので lane 表の terminal には現れない)。
(N8)(deep-flat 床)と (N8′)(fixed-chart 床)は lane で区別される: L8/L9
のみ (N8′)、L12/L13/L19/L20 は (N8)。

**(RC-3) 違反度矛盾の導出(directly_absorbed の実体)**:
- **(0) 窓と norm の identity(versioned adapter)[R-T3A4 R1-04]**: (LF-4)
  は rescaled 窓 (Ŵ, Ŝ)(y = (t − t₀)/L_C、Ŵ = [−1/2, 1/2])上の主張で、
  countersequence の違反度は物理窓 (W_n, S_n) 上の sup 比。両者を結ぶ
  field を absorb_via_t3a0-v1 に追加した v1.1 を本 packet が消費する:
    `absorb_via_t3a0-v1.1 := absorb_via_t3a0-v1 の **identity_adapter field
     を g_identity(下記)で置換**し window_identity-v1 を追加したもの(他
     field 不変 — versioned replacement、前例 face_approach_witness-v1 → v2
     [R-T3A0 R6-04])`、
    `t3_gate-v1.1 := t3_gate-v1 の directly_absorbed の入力型を
     (absorb_via_t3a0-v1.1 | block_dominant ref) に置換し、**中間
     constructor t3c_handoff(floor_certificate-v1, head_good ref,
     cs_selector-v1, checked_same_provenance)** を 8 番目として追加したもの
     (他 6 constructor 不変)` [R-T3A4 R3-01][R4-02]。t3c_handoff は
    **T3c 前の作業状態**(床は供給済み・列-矛盾 schema 未実行)を表し、
    (RS-4) の PS-9 写像では unresolved と同じく PS-9 object 未生成(valid
    も nogo も生成しない)。remez_ready は (RS-3) の規約どおり **T3c 完了
    後にのみ** `remez_ready(t3c_handoff record ref, T3c 完了 ref, 全 route
    closure ref(route_closure-v1), C₂₂ ref, checked_clear evidence)` として
    構成される(4 field 欠落 = 構成不能 — 不変)。本 packet の lane 表は
    t3c_handoff までを terminal とし remez_ready を含まないので、
    route_closure-v1 と remez_ready の**相互参照は生じない**(remez_ready →
    route_closure の一方向)。本 packet 以降の consumer は v1.1 を読む
    (§8.26 の v1 本文は不変)。
    `window_identity-v1 := (rescale_record ref((LF-2) — (t₀, L_{C,n}) と
     Â, B̂, ĉ の exact 計算), dilation identity: y = (t − t₀)/L_{C,n} が
     W_n ↦ Ŵ、S_n ↦ Ŝ を写し ŝ_n = s_n/L_{C,n} が (LF-0) の ŝ と exact に
     一致する ref(窓は window_contract の同一オブジェクト — L_{C,n} = |W_n|
     はそこから読む), sup-norm 不変 evidence: ĝ := g∘(dilation)⁻¹ に対し
     ‖g‖_{W_n} = ‖ĝ‖_Ŵ、‖g‖_{S_n} = ‖ĝ‖_Ŝ(再パラメタ化は sup を変えない
     — (LF-0) の「二窓比は定数倍・再パラメタ化で不変」の同一物), g の
     同一性 g_identity := exact(checked_pair_identity — 下記 (a-exact)、
     (N1) lane)| compared(alpha_proven ref — (LF-6) の同一 θ 列・同一窓
     identity ref で g₄ と g₃ を比較、(N4) lane の (b) のみ)— raw g(𝐁_n)
     = reduced g(𝐁̃_n) は (F2²-4)(countersequence の field)で両 variant
     共通, checked_same_provenance)`。
  **親 pair と face pair は一般に別 object** [R-T3A4 R2-01]: §8.24 (TS-1)
  の 𝐁_r は親の step-0 prune 後の生存 pair、𝐁̃_r は face 上で D_r を
  再計算したもので not_parent_reuse が必須 — 係数が小さいが exact 0 で
  ない rank-drop 列では 𝐁̃_n ≠ 𝐁̃_r。よって「同一 reduced pair」は
  仮定できず、g_identity は次の 2 variant のいずれかの evidence を要する。
  以下 (a)(b) の不等式はこの adapter の下で **物理窓の R_n と rescaled 窓の
  比が同一の数**であることを用いる(ŝ_n ≤ 1/2 は (LF-0) の ŝ := s/L_C ∈
  (0, 1/2] — window_contract の s ≤ L_C/2 から)。
- **(a-exact) (N1) lower_rank + checked_pair_identity(L1)**:
    `checked_pair_identity := (face の生存構造 = two_children の検証
     (one_component は対象外 [R3-04]), 剪定原子の係数が **exact 0** である
     evidence(step0_record の合算係数 ledger の値 0 — 近似 0 は不可),
     関数同一性 𝐁_n = 𝐁_r の ref(係数 0 の原子を除いた和は同一関数),
     divisor 一致 D_n = D_r の ref — **D_n := countersequence の
     divisor_record**((RS-1) の (PS-1)/(PS-2) 2 層写像 ref の divisor_
     record、D_r := stratum_record_r.divisor_record_r)— (F2²-4) の gcd は
     関数(多項式部)から決まるので同一関数では一致(再計算結果の**値**が
     一致する検証; not_parent_reuse は再計算の provenance 条件であり値の
     一致とは両立する), よって **𝐁̃_n = 𝐁̃_r(pair object の同一性)⟹
     g(𝐁̃_n) = g(𝐁̃_r)(g は pair の関数 — (F2²-2))⟹ g_n = g_r(関数の
     同一性)** [R-T3A4 R4-04])`。
  このとき window_identity-v1 により g_n = g_r は同一関数・同一窓。(LF-4)
  の受理済み不等式 ‖g_r‖_Ŵ ≤ C_r ŝ⁻⁵ ‖g_r‖_Ŝ(C_r は c₀ 非依存)を読むと
  R_n = ‖ĝ_n‖_Ŵ/‖ĝ_n‖_Ŝ ≤ C_r ŝ_n⁻⁵、よって **R_n ŝ_n⁹ ≤ C_r ŝ_n⁴ ≤ C_r/16**
  — 正規化違反度 R_n ŝ_n⁹ → ∞ と矛盾 ✓。trivial_one_component(i*)は
  §8.25 の rank ≤ 2 単一成分 face で同じ (LF-4)(単一原子 child (LF-1)
  込み)。
- **(a-approach) は撤回 [R-T3A4 R3-03]**: exit_face origin には (LF-6) の
  比較(仮定: rank-4 config・chart 枝・AT-2 非 exit)が供給されないので、
  非 exact の lower-rank exit を alpha 経由で吸収する構成は現行型に存在
  しない — L21(tag LR-EXIT)。
- **(b) (N4) alpha_proven**: (LF-6) の受理済み比較 R₄ ≤ 3R₃(C_face = 3、
  同一 θ 列・同一窓 (Ŵ, Ŝ) の identity ref — alpha_proven の前提は (LF-6)
  の (α) 条件で、(N4) の constructor がその evidence を持つ)と面側の
  (LF-4) R₃ ≤ C_r ŝ⁻⁵ から R₄ ≤ 3C_r ŝ⁻⁵、window_identity-v1 で R_n = R₄
  ⟹ **R_n ŝ_n⁹ ≤ 3C_r/16** — 矛盾 ✓。
- **(c) (N6) block_dominant**: §8.27 (OS-2) で R_n ≤ 3.2 — 矛盾済み。
いずれも「countersequence はこの lane に入る部分列を持たない」を意味し、
directly_absorbed 記録には矛盾の不等式 ref と cs_selector を付す。∎

**(RC-4) nogo → detected 変換 adapter(fail-closed)**: (PS-9) の detected
evidence は「exponent > 9 の bubble の族 witness、または exponent 9 で定数が
0 へ落ちる列の witness」(§8.15 追記の判定基準と同一物)であり、**実現された
config 族**(cell 内の実 config 列で各要素が t3_witness・window_contract を
持つもの)の上でしか構成できない。一方、countersequence の要素は (PS-7)
の**仮定**から抽出された列であって実現 witness ではない。よって
  `nogo_to_detected-v1 := (source nogo ref((N1) ptn_lower_face-v2.nogo |
   (N4) face_approach nogo), realized_family evidence(cell 内の実 config
   列 — 各要素の t3_witness・window_contract・raw/reduced pair ref、
   countersequence の要素ではない構成的 witness), 判定量 evidence(その
   族上で R_n(s_n/L_{C,n})⁹ → ∞、または exponent > 9 bubble 族 — §8.15
   追記の判定基準の当該量), checked_same_cell)` → t3_gate-v1.1.nogo
   (detected(evidence ref));
  realized_family または判定量 evidence を欠く nogo ref は変換不能 →
  `not_proven-v1(不足 field, 発生 node (N1)|(N4), cs_selector, lane)` →
  t3_gate-v1.1.unresolved。§8.24 (TS-1) / §8.25 の nogo(反例 ref)が rank-r
  face の反例族を持つ場合、それを rank-4 の realized family に持ち上げる
  構成(face 近傍の rank-4 config 列)は**本 packet では与えない** — 持ち上げ
  evidence が nogo ref に含まれていれば変換可能、なければ unresolved
  (detected の勝手な生成禁止 — (HA-4)/(RS-4) と同じ規律)。∎

**(RC-5) violation_sequence-v2.deep_flat の identity 組立 [R-T3A4 R1-06]**:
(RS-3) の deep_flat variant の **全 field を一対一で列挙**し、§8.28 (DF-6)/
(DF-0″) の出力から identity で充足する(再選択・再制限は禁止 — (DF-6)
末尾。列挙外の field は存在しない — (RS-3) の deep_flat variant の
constructor と一対一):
  1. chart_context ref — (DF-0″) 制限済み vanishing_chart_context。その
     内訳(直接供給 field の実体 [R-T3A1 R5-01])も identity で検証:
     1a. θ 列 ref、1b. atlas witness 列(chart 安定化 = (DF-0′)
     chart_stabilization-v1、checked_zero_free = 各要素の (AT-3))、
     1c. **carrier_witness-v1** = restrict_carrier_witness 出力((DF-0″))、
     1d. **head_outcome-v1** = (DF-0″) 制限済みの完全 constructor
     ((HA-6) — head_good variant、ζ 列・ε 下界・weak/compact-open 極限
     記録・ord ≤ 9 記録を含む)。
  2. cs_selector-v1(vanishing_c0)— (DF-0′) stabilized selector。
  3. deep_flat_floor-v1 — (DF-6) 出力。
  4. head_good ref — 1d の head_good variant への ref(同一オブジェクト)。
  5. fixed_geometry_witness-v1(ρ_* ≤ r_{S,n} eventual・core 非空・core-
     interior 中心)— (DF-0″) 制限済み。
  6. raw_restatement 検証 ref — 1c の carrier_witness-v1 が持つ (CC-6)
     検証 flag(同一オブジェクト)。
  7. 違反度 → ∞ の selector 制限 evidence — 2 の stabilized selector の
     移送 evidence。
  8. checked_same_provenance(chart_context の全 ref を対象)— (DF-0″) の
     再検証 ref。
検証は「各 field の ref が (DF-6)/(DF-0″) の対応 ref と同一オブジェクトで
ある」identity check(不一致・欠落 = constructor 不成立)。fixed_chart
variant は (RS-3) の restrict_to_selector 済み、scale variant は T3b 出力
待ち。∎

**(RC-6) countersequence 矛盾への統合(条件付き閉包 statement)**: (RC-1)
(RC-2) より、任意の countersequence(v1.1)は L1–L21 のいずれかの terminal
に到達する部分列を持つ。terminal ごとの帰結:
- directly_absorbed(L1, L5, L10, L16)— (RC-3) により**当該部分列は存在し
  得ない**(矛盾)。
- retract_exact_qr(L4)— v1.1 では空 lane((RC-0′))。
- t3c_handoff(L8: fixed_chart_floor; L12, L19: deep_flat_floor)— T3c が
  列-矛盾 schema(§8.23 (FL22-5) 形)で矛盾を導き remez_ready へ昇格する
  (**T3c 義務** — 本 packet は floor_certificate の供給まで)。
- t2cov_handoff(L9: (N8′); L13, L20: (N8))— T2c-ov の橋(open)。
- t3b_handoff(L6, L7, L11, L17, L18)— T3b の scale lane(open)。
- nogo(L2, L14)— PS-9 nogo(PTN-22 の no-go 信号)。
- unresolved(L21 — tag LR-EXIT / NOGO-CONV-N1 / NOGO-CONV-N4 / CTX-MISSING
  / REF-MISSING)— 作業状態(PS-9 object 未生成)。LR-EXIT は構造的な
  open lane — scope 参照。
**閉包 statement(条件付き)**: T3c・T3b・T2c-ov が各 handoff lane で矛盾を
導けば、countersequence はいかなる部分列も terminal に持てず(nogo /
unresolved が生じない限り)、(PS-7) の仮定が偽 — すなわち PTN-22 の一様
定数 C₂₂ が存在する。**本 packet はこの条件付き statement の「条件」を
lane 表として固定するのみ**で、C₂₂ の存在は主張しない(remez_ready の
4 field 規約 — (RS-3))。∎

**(RC-7) 出力契約**: `route_closure-v1 := (入力型 ptn22_countersequence-
v1.1 の検証 ref((RC-0′)), lane 表((RC-2) の L1–L21(廃番込み)と
terminal 割当、L21 の tag 一覧), absorb_via_t3a0-v1.1 / t3_gate-v1.1 /
window_identity-v1 の定義 ref((RC-3)(0)), node 排他・網羅 evidence((RC-1) — node ごとの ref), 矛盾
導出 ref((RC-3) (a)(b)(c)), nogo_to_detected-v1 adapter 定義 ref((RC-4)),
deep_flat 組立の identity check ref((RC-5)), 条件付き閉包 statement
((RC-6) — open lane の列挙: t3c_handoff(T3c)、t3b_handoff(T3b)、
t2cov_handoff(T2c-ov)), checked_same_provenance)` — t3_gate-v1.1.remez_
ready の「全 route closure ref(T3a-4 出力)」field はこの record を指す
(一方向参照 — (RC-3)(0))。

**受理記録**: luna fixed-SHA `104105e8ff014e995f225aa67083ae1f504294d1`
(R-T3A4 R6、2026-09-03)。R1–R5 の blocking 計 23 件を適用。主要な帰結:
(i) lower-rank exit lane の吸収は exact な rank drop に限定され、非 exact は
unresolved(tag LR-EXIT — 構造的 open、Sol consult #21 対象); (ii)
t3_gate-v1.1(t3c_handoff 追加・directly_absorbed 入力型置換)と
absorb_via_t3a0-v1.1(g_identity・window_identity-v1)を versioned 登録;
(iii) ptn22_countersequence-v1.1(jf9_branch_ref・checked_qr_consistency)。
証明ドラフト・複数 LLM の fixed-SHA 査読のみ・人間による査読は未実施。

**scope(非主張)**: C₂₂ の存在・有効値、T3c の schema 実行、T3b・T2c-ov、
nogo 反例族の rank-4 への持ち上げ、人間による査読は未実施。
**Sol consult #21 記録(2026-09-03、`sol-consult21-lr-exit.md`、fixed SHA
`73f331b`)**: 判定 — §8.17 (AT-2)/§8.22 (CC-3) の字義は**安定化列単位**の
atlas 判定(chart 枝 ⇒ liminf|c_a| > 0 ⇒ (N2) vanishing_c0 は空)、一方
§8.26 (RS-1/RS-2)/§8.29 (RC-1) は**要素粒度**で (N1) を扱っており、契約
不一致がある(「同じ本文の解釈差」として処理してはならない)。**推奨 =
要素ごとの exact-exit 読みを versioned contract で明示**: (1) atlas_
witness-v2(lower_rank = 各要素の exact rank drop のみ、非 exact 退化列は
boundary chart constructor)、(2) carrier_witness-v2(共通 c₀ 非依存の
geometric 部分と固定 c₀ の interior floor の分離 — (OS-3a) の reading を
producer 化)、(3) route_context-v2(chart_context_pre は config-level
c₀ > 0 のみ、(N2) 後に bounded/vanishing context)。安定化列読みを維持する
代替案(lower_rank_approach_context-v1 + degenerate_exit_approach origin +
(LF-6) 仮定の拡張 — 14–24R、既存 vanishing lane の複製)は非推奨。packet
順: **T2a-rd ATLAS-EXACT-EXIT(2–4R)→ T2b-iii C0-BOUNDARY-CARRIER(4–7R)
→ T3a-5 C0-BOUNDARY-ROUTE-SPEC(3–5R)→ T3a-6 ROUTE-CLOSE-v2(2–4R)→
T2c-ov → T3b → T3c**(T2c-ov を T3b より先に — 3+1 border recursion 要求
なら全体設計が変わるため)。リスク: (CC-3) の authoring location を更新
せず (RS-2) だけ注記すると同一 claim が二義化; boundary chart が全退化列を
保持することの (AT-2) 全域性再確認; carrier_witness-v2 の strong 収束・
vanish flag・atlas outer-routing 整合の再検証; exact 判定は step0 ledger の
exact equality のみから。§4 に 4 packet を登録(orange への報告済み —
standing GO の consult-driven redesign 枠で着手)。

**open obligation 候補 LR-EXIT(構造的観察 — orange 判断で §4 登録)
[R-T3A4 R2-01][R3-05]**: (N1) lower_rank exit(atlas の係数退化 flag による
exit — (AT-2) 行 1)の lane は base_context で終端し chart 専用 object
(carrier_witness-v1・head_outcome-v1・fixed_geometry_witness)を持たず、
(LF-6) の比較も exit_face origin には供給されない。よって係数が exact 0
でない lower-rank exit(rank-4 pair が rank-drop 面に近づく regime)の
routing 先が現行の決定 list に存在しない(L21 tag LR-EXIT)。**粒度の
分離**(R3 指摘): 安定化済み chart witness((CC-3)/(TS-1): 安定化部分列上
inf_n c₀(config_n) ≥ c₀ > 0)を持つ列では (N2) vanishing_c0 は**空**で
ある。(N2) vanishing_c0 が非空になり得るのは、(N1) が**要素ごとの chart
label**のみで chart 枝と判定し sequence-level の c₀ witness を要求しない
場合に限る — §8.26 の chart_context_pre は要素ごとの atlas_witness-v1 ref
を持ち、sequence-level c₀ witness の要否は明記されていない。本 packet は
この点を主張せず、「(N1)/(N2) の入力粒度(要素 vs 安定化列)と (AT-2)
行 1 exit の関係」を **Sol consult 対象**として記録する。閉包には
「lower-rank exit lane に chart 相当の object と比較を供給する packet」が
必要になる可能性が高い。

### 8.30 GC-5-T2a-rd ATLAS-EXACT-EXIT(atlas_witness-v2 — 要素ごとの exact exit と boundary chart — **accepted、luna fixed-SHA `62c150f` R-T2ARD R9、9R**)

**目的**: Sol consult #21 の採択(§8.29 追記)を実装する第 1 packet。
§8.17 (AT-2) 行 1 は「係数退化 flag(正規化係数成分の**極限**が 0)による
原子除去」と「exact な prune(step-0 ledger の合算値 exact 0)」を同じ
lower-rank exit に流しており、安定化列単位の判定になっている。本 packet は
**v1 本文を不変**のまま、versioned な `atlas_witness-v2` を登録し、(a)
lower-rank exit を**要素ごとの exact rank drop**に限定し、(b) 極限でのみ
係数が退化する列を **boundary chart**(chart label + 退化類集合の列
metadata)として chart 側に残す。被覆完備性は v1 の証明の逐語再利用 +
行 1 の分割で示す。**boundary chart の解析(frame・carrier・HEAD9)は本
packet 非主張**(T2b-iii / T3a-5)。

**(AE-0) 要素ごとの exact rank drop(定義)[R-T2ARD R1-02]**: config θ_n
の step0_record((AT-0)、全類 ledger 付き [R-T3A0 R7-01])に対し、まず
ledger の**最終段への射影**を型で固定する:
  `terminal_ledger-v1 := (child ごとの **≃ 分割**: 当該 child の原子 label
   集合を constant-gauge 同値 ≃(指数の同値関係 — (AT-0))で類別した分割
   (**反復に依らず一意** — ≃ は同値関係なので分割は canonical、merge の
   順序に依存しない), 各類 k の entry = (類 id k := 構成原子 label 集合の
   最小 label(決定的), child label, 構成原子 label 集合, exact 合算値
   c̄_k := Σ_{a ∈ 類} c_a e^{γ_{a,a₀}}(**符号規約** [R-T2ARD R3-02]:
   γ_{a,a₀} := q_a − q_{a₀}(定数)で、e^{q_a} = e^{γ_{a,a₀}} e^{q_{a₀}}
   により類の和は c̄_k e^{q_{a₀}}; a₀ = 類 id の原子(最小 label)。
   (AT-0) 本文の c_b e^{γ_ab} 表記は向きの誤記((AT-0) annotation)で、
   step0_record の exact 値はこの同一量を指す — checked_exact の provenance
   は「代表原子への移送 + exact 和」という演算定義で照合し、記号 γ の
   向きには依存しない; 値 ref は exact 演算の結果のみ), status ∈
   {active(c̄_k ≠ 0), pruned(c̄_k = 0 exact)}),
   checked_exact(全 entry の値 ref が exact 演算の結果である検証),
   checked_partition(各 child の entry の構成原子集合が当該 child の原子
   集合の分割であることの検証))` [R-T2ARD R2-B03]
— (AT-0) の反復 merge/prune はこの分割を段階的に計算する手続きであり、
その停止状態は分割そのもの(停止 predicate = 「active 類の間に ≃ 対が
なく、合算値 0 の類が active に残っていない」— 分割で書けば自動的に
成立)。よって terminal_ledger は (AT-0) ledger の最終段の射影であると
同時に、step0_record の原子 label・指数・係数から**直接** constructor
`canonical_partition(step0_record)` で構成でき、反復の段遷移の一意性を
別途検証する必要はない(段数 ≤ 3 は「各 merge/prune が原子数 ≤ 4 を厳減」
から従うが本定義では不要)。
  `exact_drop_evidence-v1 := (terminal_ledger-v1 ref, Z_n := status =
   pruned の類集合(exact 0 — 近似 0 は不可), M_n := 構成原子 ≥ 2 の
   active 類集合(**exact merge** — 合算値は非零だが類数が減る、例: 同一
   child 内 q_a ≃ q_b で合算値 exact 2), active 類集合 := status = active
   の類, 生存 support rank Σm_i := active 類の総数(child ごとの m_i の和
   — (AT-2) 行 1 の定義と同一), child 恒等零 flag(ある child の全類が
   Z_n), rank drop の内訳 := prune_only | merge_only | both)`。
**lower_rank_exact(θ_n)** :⟺ child 恒等零 flag = true または Σm_i ≤ 3 —
**exact merge と exact prune の両方**を rank drop の源として認める(R1 の
反例: Z_n = ∅ でも同一 child 内 merge で Σm_i = 3; §8.24 lower_rank_
record-v1 の「pruned_classes が空または within-child のみ」と整合)。
これは**各要素で決まる**述語(極限に依らない — step0 の merge/prune は
各 config 上の exact 演算)。

**(AE-1) atlas_witness-v2(versioned — v1 本文不変)**:
  `atlas_witness-v2 := (cell_id, t3_witness 参照, window_geometry 参照,
   step0_record, cluster tree 型(node scale 付き), wzf_cover record —
   以上 v1 と同一 field(同一オブジェクト参照),
   **degeneracy_metadata-v1**(**全 variant 共通の top-level field・D と
   flag の唯一の正本** [R-T2ARD R5-01][R6-02] — exit の種類に依らず witness
   生成時に存在する量のみから構成):
   `degeneracy_metadata-v1 := (coef_vector_ref := **atlas_witness-v1.1 の
    露出 field への identity ref** [R-T2ARD R8-01]: R7 版の「t3_witness の
    原子係数 c_a から再構成する producer」は撤回 — t3_witness は D-PBK
    record と certificate ref のみで raw 原子係数を field に持たず、merged
    class では合算値から逆算できない(R8 指摘)。代わりに **T2a の出力契約
    を versioned 拡張**する:
      `atlas_witness-v1.1 := atlas_witness-v1 + (coef_vector: (AT-2) 第 1
       項目の安定化対象量「係数 vector (c_a): common gauge quotient 後
       単位球に正規化」そのもの — (AT-2) の証明が全 admissible 列に対して
       構成する内部 object を field として露出(producer = (AT-2) の安定化
       手続き、accepted 本文の構成をそのまま参照 — 新しい構成ではない;
       全 exit variant で存在: (AT-2) は exit 判定の前に全 flag を安定化
       する), degeneracy_flag: 同じ手続きが安定化する係数退化 flag(「成分
       → 0」— (AT-2) 第 1 項目)を field として露出)`
    (v1 本文不変・前例 frame_input-v2 → v2.1 [R-T2BII R1-02]: 既存構成の
    露出のみ)。v2 の全 field は v1.1 を入力とし、v2 は係数 vector を
    **再構成しない**(索引・代表原子規約・正規化は (AT-2) の内部定義に
    従う — 代表原子選択に対する不変性の問題 [R8-02] は v1 の内部定義に
    属し、v1 の flag が既にその定義の下で受理されている以上、v2 は同じ
    object を identity で参照するだけで新たな依存を生まない),
    index := (AT) 対角安定化部分列 {n_j} ref(係数 vector は compact 球上で
    この部分列に沿って収束), D := {成分 index i : lim_j (coef_vector)_{i,n_j}
    = 0}(極限成分で判定 — 元の列の liminf ではない [R2-B03]; coef_vector
    は v1.1 の露出 object), flag := atlas_witness-v1.1.degeneracy_flag
    (**単一の flag** — v1 の flag そのものへの identity ref。(AT-2) の定義
    「成分 → 0」により flag = (D ≠ ∅) は同じ object の同じ極限成分に
    ついての言い換え [R8-03][R8-04]: R7 版の v1_flag_ref / metadata.flag の
    二重 flag は撤回))`,
   exit-v2 = **lower_rank_exact(redispatch record, exact_drop_evidence-v1)**
   | exact_qr(qr_global_witness ref — v1 と同一)
   | **chart(chart label, boundary_record-v1)** の discriminated union)`
  — R5 反例(q₁₁ = q₂₁ = p、q₁₂ = q₂₂ = q、係数 (ε, 1, −ε, −1))では exit =
  exact_qr で D = {11, 21} ≠ ∅ だが boundary_record は無い — D の producer を
  chart 枝の record に閉じ込めず、top-level metadata に置くことで
  exact_qr(D) / lower_rank_exact(D) の view が構成可能になる。
  `boundary_record-v1 := (degeneracy_metadata-v1 ref(top-level field への
   参照 — D・flag・座標の正本はそちらのみ [R-T2ARD R5-01][R6-02]; 本
   record は再定義しない), **chart 枝固有の派生 field**:
   boundary_flag := metadata.flag(= D ≠ ∅ — 派生値、別定義ではない),
   sequence-level c₀ witness := interior_ref(D = ∅ — **(CC-3) の c₀ witness
   (ĉ 座標)は interior chart 上で T2b-0 → (CC-3) の既存 producer が構成
   する object への参照**。本 packet は (AT-2) 係数座標と ĉ の関係(gauge
   scalar の列一様性)を主張しない — (CC-3) が「chart 枝(係数退化 flag =
   false)の部分列」に対して自前で導く [R2-B01])| absent(D ≠ ∅ — boundary
   chart には T2b-0 がなく ĉ も c₀ witness も存在しない; ĉ 座標の producer
   は T2b-iii の義務))`。
**interior chart** := chart with metadata.flag = false(= v1 の係数退化
flag = false — 単一 flag [R8-04]、legacy consumer((CC-3) 以下)の定義域と
一致)、**boundary chart** := chart with metadata.flag = true。
boundary_record.boundary_flag := metadata.flag(派生値 — 定義は一つ)。

**(AE-2) 割当決定 list v2(v1 の (AT-2) list の行 1 のみ分割 — 他行不変)**:
安定化対象量と部分列安定化は v1 (AT-2) と同一(係数 vector・scale 比・
零点・相殺残差・d_c — 全 flag が対角部分列で同時に安定)。**v1 行 1 の
読み(本 packet が採る解釈 — 明示)[R-T2ARD R1-01]**: v1 の行 1 は形式条件
「child 恒等零 ∨ Σm_i ≤ 3」に加え、**係数退化 flag = true のとき再判定
(退化原子を極限配置から除く within-child pruning)を発火**させ、除去後の
Σm_i ≤ 3 で行 1 に落とす(本文「再判定を発火させるのは within-child
pruning のみ(係数退化 flag により…除く操作 — Σm_i を必ず ≥ 1 減らす)」)。
この読みでは **v1.chart ⟹ flag = false**。**ただしこれは v1 本文の唯一の
読みではない** [R-T2ARD R2-B02]: 形式的な行 1 は「child 恒等零 ∨ Σm_i ≤ 3」
のみで、flag を compactification metadata と読む別解釈(rank-4 の v1.chart
に flag = true が残る)も本文と矛盾しない。本 packet は **v2 自身の決定
list を v1 の解釈に依存せず定義し**、v1 との対応 (AE-4) を「rejudge 読み
の下では…、metadata 読みの下では…」の**両読みで条件付きに**述べる
(いずれの読みでも consumer 保存は成立 — (AE-4) 参照)。rejudge 読みでは
v1 の行 1 は「exact な rank drop」と「極限退化による再判定」の和であり、
v2 はこの和を 1′ / 1″ に分割する。
  1′. **要素ごとの exact rank drop**: 当該部分列の全要素で lower_rank_exact
      (θ_n)が成立(要素ごとの述語なので、列としては鳩の巣で「全要素
      成立」か「全要素不成立」の部分列を取る — 混在列は分割)→
      **lower_rank_exact**((i) redispatch — v1 行 1 と同じ redispatch
      record、ただし根拠は exact_drop_evidence-v1 のみ)。
  1″. 全要素で lower_rank_exact 不成立かつ metadata.flag = true(極限で
      のみ退化)→ **exit しない**: D は既に top-level の degeneracy_
      metadata-v1 にある(行 2 以降のどの exit でも参照可能 — exact_qr
      (D ≠ ∅) の R5 反例を含む [R6-01])ので、そのまま行 2 以降へ進む
      (v1 では行 1 で除去されていた原子を**極限配置から除かない** — 各
      要素では非零係数を持つ実在の原子として保持)。
  2–9. v1 と同一(exact_qr、QRT、CZB、PL4/CF/XC/TR3/RTC)。chart label は
      (AT-1) の rate 座標(指数のみの関数 — 係数に依らない)から決まるので
      D の有無に依らず well-defined。行 5–9 の出力は chart(label,
      boundary_record-v1)(boundary_record は metadata への参照 + 派生
      field のみ)。
**排反・全域**: 行 1′ は要素ごとの述語の鳩の巣、1″ は「1′ 否 ∧ flag」、
行 2 以降は v1 のとおり安定化済み flag のみで判定 — 判定順序で排反、全域は
v1 の全域性(行 5–9 は 4 葉 rooted tree の cluster 型を尽くす)+ 行 1 の
二分割(exact / 非 exact)で保存 ✓。

**(AE-3) 被覆完備性 v2**: 任意の admissible T3 列は、v1 (AT) の対角部分列
(全 flag 安定)をさらに行 1′ の鳩の巣で部分列に取れば、exit-v2 が
{lower_rank_exact, exact_qr, chart(label, boundary_record)} の**ちょうど
一つ**で安定する。証明は v1 (AT) の逐語 + (AE-2) の分割。∎

**(AE-4) v1 との対応(consumer 保存)**:
- **v2.chart(interior) = v1.chart ∩ {係数退化 flag = false}(両読みで
  成立; ここでの flag は atlas_witness-v1.1.degeneracy_flag = metadata.flag
  の単一 object [R8-05])** [R-T2ARD R2-B02]: rejudge 読みでは v1.chart ⊆ {flag = false} なので
  v2.interior = v1.chart; metadata 読みでは v1.chart ⊇ {flag = false} で
  v2.interior はその部分集合、残り v1.chart ∩ {flag = true} は v2 では
  boundary chart。**consumer 保存は読みに依らない**: §8.22 (CC-3) の本文は
  「atlas chart 枝(**係数退化 flag = false**)の部分列は正規化係数の極限が
  非零 ⟹ c₀ witness」と flag = false を明示して主張しており、T2b-0/i/ii・
  T2c はこの (CC-3) 経由で c₀ witness を消費する。よって (CC-3) 以下の
  accepted 消費の定義域は両読みで v2.interior と一致し、object の同一性
  で保存される((CC-3) の authoring location は不変更、consult #21 の
  リスク「同一 claim の二義化」はここで回避)。
- **v1.lower_rank の v2 像(rejudge 読み)** [R-T2ARD R1-01][R2-B02]:
  **三分割** — (i) exact な rank drop ↦ lower_rank_exact; (ii) 極限退化 +
  行 2 の全 matched edge exact 相殺 ↦ **v2.exact_qr(D ≠ ∅)**(R1 反例:
  q₁₁ = q₂₁ = p、q₁₂ = q₂₂ = q、係数 (ε, 1, −ε, −1) — v1 は再判定で
  lower_rank、v2 は 1″ を通過して行 2 で exact_qr); (iii) 極限退化のみ ↦
  chart(boundary)。**metadata 読み**では v1.lower_rank = exact な rank
  drop のみ = v2.lower_rank_exact(identity)で、極限退化列は v1 でも行 2
  以降へ進むため (ii)(iii) は v1.exact_qr(flag = true) / v1.chart(flag =
  true) に対応する。いずれの読みでも v2 の像の全体は同じ 3 constructor
  であり、v1 側の名前だけが読みで変わる。
- **exact_qr の対応(読み別)** [R-T2ARD R3-01]: rejudge 読みでは
  v1.exact_qr = v2.exact_qr(D = ∅)、v2.exact_qr(D ≠ ∅) は v1 では
  lower_rank; metadata 読みでは v1.exact_qr(flag = false) = v2.exact_qr
  (D = ∅)、v1.exact_qr(flag = true) = v2.exact_qr(D ≠ ∅)。いずれでも
  (PS-6) retract は qr_global_witness のみを消費するので v2 の exact_qr は
  D の有無に依らず同じ retract 先へ落ちる(§8.14 (QRG) は係数退化を仮定
  しない)。
- **読み別 adapter** [R-T2ARD R3-01]:
    `to_v1_rejudge(atlas_witness-v2)`: interior chart ↦ v1.chart、
    exact_qr(D = ∅) ↦ v1.exact_qr、lower_rank_exact ↦ v1.lower_rank
    (identity); **exact_qr(D ≠ ∅) と boundary chart は像なし**(v1 では
    共に lower_rank exit で、同名 constructor が無い)。
    `to_v1_metadata(atlas_witness-v2)` — 出力型は **flag 付き metadata
    view**(v1 の constructor は不変 — (AT-4) は chart(label) / exact_qr
    (ref) のみ)[R-T2ARD R4-02]:
      `atlas_view_flagged-v1 := (atlas_witness-v1 ref, 係数退化 flag((AT-2)
       第 1 項目の安定化済み flag — witness 生成時に存在する compactification
       metadata — atlas_witness-v1.1.degeneracy_flag と同一物), D
       (degeneracy_metadata-v1 の D — v1.1 の coef_vector 上の定義、(AE-1)
       [R-T2ARD R7-01][R8-01]))`
    で、flag・D は**全 variant 共通の degeneracy_metadata-v1**(top-level
    field [R-T2ARD R5-01])から取る: interior chart ↦ view(v1.chart, flag =
    false, D = ∅)、boundary chart ↦ view(v1.chart, flag = true, D)、
    exact_qr ↦ view(v1.exact_qr, flag, D)(D ≠ ∅ の R5 反例を含む)、
    lower_rank_exact ↦ view(v1.lower_rank, flag, D)(全て identity、像なしは
    無い)。view は v1 witness とその metadata の対であり、v1 型への写像は
    第 1 成分の射影(v1 本文不変)。
  **読みの排他・全域** [R-T2ARD R4-02]: 2 つの読みは命題 P := 「係数退化
  flag = true は行 1 の再判定を発火させる」の真偽で定まる — P 真 =
  rejudge 読み、P 偽 = metadata 読み(flag は行 1 に影響せず metadata と
  して残る)。「flag は constructor に含まれない」という第 3 の読みは P 偽
  の場合の**表現**の問題であり(constructor に含まれないからこそ view で
  露出する)、metadata 読みに含まれる。よって 2 読みで排他・全域。本
  packet は P の真偽を選択しない(両 adapter を登録)。
- **legacy consumer の束縛(versioned consumer replacement)** [R-T2ARD
  R3-01]: §8.22 (CC-5) の frame_input-v2.1 は atlas_witness-v1(chart 枝)
  ref を持つが flag = false を型で検査しない — metadata 読みでは boundary
  相当の v1.chart(flag = true) が T2b-0/i に流入し得る。よって
    `frame_input-v2.2 := frame_input-v2.1 の atlas_witness-v1 ref を
     **atlas_witness-v2.chart(interior)**(boundary_flag = false を
     constructor 引数として要求 — boundary chart では構成不能)に置換した
     もの(他 field 不変 — versioned replacement、前例 frame_input-v2 → v2.1
     [R-T2BII R1-02])`
  を登録し、**T2b-0/i/ii・T2c・(CC-3)〜(CC-7) の atlas 入力は本 packet 以降
  v2.2 を読む**(v2.1 定義本文は不変)。rejudge 読みでは v1.chart = interior
  なので v2.2 = v2.1 と同値、metadata 読みでは v2.2 が boundary を型で
  排除する — **いずれの読みでも legacy consumer の定義域 = v2.interior**。
  boundary chart の consumer は T2b-iii C0-BOUNDARY-CARRIER / T3a-5
  C0-BOUNDARY-ROUTE-SPEC(登録のみ)。

**(AE-5) 出力契約**: `atlas_witness-v1.1`(T2a 契約の versioned 露出 —
coef_vector・degeneracy_flag)、`atlas_witness-v2`((AE-1))、`degeneracy_
metadata-v1`、
`exact_drop_evidence-v1`、`terminal_ledger-v1`、`boundary_record-v1`、
adapter `to_v1_rejudge` /
`to_v1_metadata`、`frame_input-v2.2`(legacy consumer 束縛)。fail-closed(field 欠落・
checked_exact 不成立 = witness 不成立)。§8.26 route_context の (N1) が
v2 を読む形への更新(chart_context_pre の入力を v2.chart に、boundary /
interior の分岐を (N2) の前段に置く)は **T3a-5 の義務**(本 packet は
型登録と被覆完備性のみ)。

**受理記録**: luna fixed-SHA `62c150f6bfd0f5ab33b268cdf9b534106b65259c`
(R-T2ARD R9、2026-09-03)。R1–R8 の blocking 計 23 件を適用。主要な帰結:
(i) atlas_witness-v1.1(T2a 契約の versioned 露出 — (AT-2) 内部の係数
vector と係数退化 flag)、(ii) atlas_witness-v2(lower_rank_exact |
exact_qr | chart(label, boundary_record-v1) + top-level degeneracy_
metadata-v1)、(iii) terminal_ledger-v1 と exact merge/prune による要素
ごとの exact rank drop、(iv) v1 対応は rejudge / metadata の両読みで
条件付き(to_v1_rejudge / to_v1_metadata、atlas_view_flagged-v1)、
legacy consumer は frame_input-v2.2 で interior chart に束縛、(v) §8.17
(AT-0) の γ 符号誤記 2 箇所を reviewer 指示の annotation で訂正。証明
ドラフト・複数 LLM の fixed-SHA 査読のみ・人間による査読は未実施。

**scope(非主張)**: boundary chart 上の frame・Gram 床・strong section・
carrier_witness・HEAD9(T2b-iii)、route_context-v2 と決定 list の更新
(T3a-5)、lane 表の再証明(T3a-6)、有効定数、人間による査読は未実施。

### 8.31 GC-5-T2b-iii C0-BOUNDARY-CARRIER(carrier_witness-v2 — c₀ 非依存の幾何部分と固定 c₀ の interior 床の分離 — **accepted、luna fixed-SHA `b21b0fc` R-T2BIII R3、3R**)

**目的**: Sol consult #21 の第 2 packet。§8.22 (CC-2)–(CC-7) の carrier
構成のうち **係数下界 c₀ を使わない部分**(成分 frame・strong section・
raw 引き戻し・frame 幾何のみに依る Gram 床・正規化 carrier の strong 極限
と vanish_flag)を **boundary chart**(§8.30 atlas_witness-v2.chart with
boundary_flag = true)まで拡張し、**固定 c₀ を使う部分**((CC-3) の
K_χ(c₀) inf と c₀ witness)を interior chart 限定の variant として分離する。
新しい解析は §8.27 (OS-3a)(受理済み)の reading「Gram 床は frame 幾何のみ
に依存」を **producer として登録**することだけで、他は (AD22-2)・(CC-2)・
(CC-6) の逐語再利用である。§8.22 本文は不変。

**(BC-0) 入力(型)**: `boundary_carrier_input-v1 := (atlas_witness-v2 ref
(exit = chart(label, boundary_record-v1) — interior / boundary の両方;
lower_rank_exact / exact_qr は対象外), degeneracy_metadata-v1 ref(同
witness の top-level field), (AT) 対角安定化部分列 ref, checked_same_
provenance)`。support rank は chart 列で一定(各要素 rank 4 — boundary
chart は極限退化であって exact 退化ではない: §8.30 (AE-2) 1″)。

**(BC-1) frame_input の boundary 拡張(versioned)**: §8.19 (AD22-2) の
frame_input 構成が使うのは chart label(pivot 規約の分岐)、原子 label
全順序と scale tree(pivot・代表葉対)、原子の指数パラメタ (B, A)(gauge
section の中心・transformed_atom_table)、半箱前提と (CC-5) の箱供給、
strong section(pivot パラメタの compact 収束)であり、**係数の値・係数
退化 flag はどこにも入らない**(scalar_absorption_table は gauge が生む
非零 scalar を係数へ exact に吸収する記録であって、係数への制約では
ない)。よって
  `frame_input-v2.3 := frame_input-v2.2(§8.30 — 入力 atlas_witness-v2.chart
   (interior))| frame_input-boundary(同一の constructor を atlas_witness-v2.
   chart(boundary) に適用 — common_gauge_record-v1.1 の全 field を (AD22-2)
   の逐語で構成、boundary_flag = true を record に保持)`
(v2.1/v2.2 の定義本文は不変 — versioned 拡張)。(AD22-2) の証明は両
variant で逐語成立(仮定に係数が現れないため)。∎

**(BC-2) 幾何 Gram 床(c₀ 非依存 — (OS-3a) の reading の producer 化)**:
(CC-2) の成分 frame(単原子 / SEP_i(d₀) の分離対 / CONF_i(d₀) の (B3-4a)
Newton frame)の Gram 行列 G_i は **frame の幾何(chart 型座標: 変換後
パラメタ・d_frame・(t, ν̂))のみの関数**で、係数 c に依存しない((CC-2) の
定義から直接)。(CC-3) の chart 型 constructor SEP_i(d₀) / CONF_i(d₀) は
それ自体で閉 compact(閉箱・距離下界・compact 化された方向)であり、
K_χ(c₀) の係数因子 {|c_a| ≥ c₀} を掛けなくても compact。(CC-3) の論証
「frame map の ℱ-norm 連続 / strong 収束 + 全境界点の極限独立 + strong
section ⟹ λ_min G は下半連続、compact 上の inf は各点正値から正」は
**chart 型因子上でそのまま成立**する(係数因子は G に入らないので inf の
定義域から落としても値は同じ)。よって
  **λ_χ := inf_{chart 型因子} min_i λ_min G_i > 0(c₀ 非依存の chart 定数、
  有効値非主張)**
— (CC-3) の inf_{K_χ(c₀)} λ_min G_⊕ はこの λ_χ に等しい(c₀ ごとの定数
という (CC-3) の記述は上界的な表現で、値は c₀ に依らない — §8.27 (OS-3a)
の受理済み reading)。**boundary chart でも同じ**: 各要素は rank 4 で
frame が定義され、chart 型因子は interior/boundary で共通。∎

**(BC-3) 正規化 carrier の strong 極限と vanish_flag(c₀ 非依存)**: raw
正規化 𝐁̂_n := 𝐁̃_n/‖𝐁̃_n‖_⊕、gauge 側 𝐂_n = U_n𝐁̂_n(‖𝐂_n‖_⊕ = 1)。
(BC-2) の λ_χ により各成分の frame 係数 b_{i,n} は ‖b_{i,n}‖ ≤ λ_χ^{−1/2}
で有界、frame は部分列で strong 収束((CC-2))、よって **𝐂_n → 𝐂_* strong、
‖𝐂_*‖_⊕ = 1**(§8.27 (OS-3a) の証明の逐語 — そこでは既に「chart 枝で
あれば bounded_c0 / vanishing_c0 の両 lane」と述べられており、boundary
chart は係数が極限で退化する chart 列そのもの)。成分消滅 flag(‖C_{i,*}‖
= 0 の側)は部分列で安定((CC-4) と同文 — ただし係数有界性の出所が
(CC-3) の K_χ(c₀) ではなく (BC-2) の λ_χ)。raw 引き戻しは (CC-6b) 逐語
(strong section は (BC-1) から)。∎

**(BC-4) interior 床(固定 c₀ — (CC-3)(CC-4) の identity)**: interior chart
(boundary_flag = false)では §8.30 (AE-4) により atlas_witness-v2.chart
(interior) = v1.chart ∩ {flag = false} で、(CC-3) の c₀ witness と
K_χ(c₀) inf、(CC-4) の strong 極限は**既存 object をそのまま参照**する
(再証明なし)。boundary chart では c₀ witness は存在しない(§8.30
boundary_record.c₀ witness = absent)ので interior 床は構成不能 — 型で
absent。

**(BC-5) raw 再主張系**: (CC-6a) defect の raw 系(provenance 非依存 —
boundary でも逐語)、(CC-6b) carrier frame の raw 引き戻し(strong section
から — (BC-1))、raw_restatement の検証 flag — いずれも (CC-6) 逐語。

**(BC-6) 出力契約と consumer 表**(登録 object: carrier_witness-v2、
to_carrier_v1、geometric_view / carrier_geometric-v1、head_outcome-v1.1):
  `carrier_witness-v2 := (frame_input-v2.3 ref(interior | boundary variant
   を記録), 成分別 frame 記録(m_i・chart 型・strong 収束 ref — (CC-2)),
   **geometric_floor_checked**(λ_χ の下半連続 inf 論証 ref — (BC-2)、c₀
   非依存), **interior_floor := present((CC-3) の K_χ(c₀) inf ref + c₀
   witness ref — interior のみ)| absent(boundary)**,
   vanish_flag := none(evidence: 両成分の norm 極限が正である検証 ref)
   | one_sided_checked(side ∈ {[1:0], [0:1]}、evidence: 消滅側成分の norm
   極限 ref + atlas outer routing との一致検証 — (CC-7) と同一の checked
   constructor; **interior variant のみ**構成可能)
   | **one_sided_unrouted**(side、evidence: 消滅側成分の norm 極限 ref、
   routing_consistency := pending(obligation ref))[R-T2BIII R1-02]:
   「atlas outer routing」([1:0]/[0:1] の成分射影 routing — §8.16 追記の
   設計記録)は §8.17 (AT-*) に typed producer を持たず、(PS-5) の outer/
   inner は零点近傍の空間 chart で別物。boundary chart にはこの一致検証の
   供給源がないので、boundary variant の one_sided は一致検証を欠いた
   **別 constructor** として登録し、(CC-7) の checked one_sided とは型で
   区別する(to_carrier_v1 で像なし、消費側 T3a-5 が routing_consistency
   を充足するか obligation として扱う — fail-closed)。none の「atlas
   outer routing 不在の検証」も boundary では供給源がないため、v2 の none
   は norm 極限の正値 evidence のみを要求し、interior variant では (CC-7)
   の none(不在検証込み)へ to_carrier_v1 で写す際に v1 の不在検証 ref を
   追加要求する(下記)。係数有界性の出所は (BC-3),
   raw_restatement((BC-5) — 検証 flag 込み), degeneracy_metadata-v1 ref,
   checked_same_provenance)`。
  **adapter `to_carrier_v1`(field 単位の射影 — identity ではなく型変換
  [R-T2BIII R1-01])**: 入力 = carrier_witness-v2 の interior variant
  (interior_floor = present)。出力 carrier_witness-v1 の各 field:
    - frame_input-v2.1 ref := frame_input-v2.3.interior(= v2.2)の atlas 入力
      atlas_witness-v2.chart(interior) を to_v1_rejudge / to_v1_metadata
      (§8.30 — interior は両読みで v1.chart へ identity)で v1.chart に
      置換したもの(他 field は v2.2 = v2.1 と同一 — §8.30 (AE-4) の
      versioned replacement の逆向き射影);
    - 成分別 frame 記録 := 同名 field(そのまま);
    - floor_checked(chart ref, (CC-3) の下半連続 inf 論証 ref) := (chart ref
      := frame_input の chart label ref, 論証 ref := interior_floor.present
      の K_χ(c₀) inf ref)— payload を明示;
    - vanish_flag := none ↦ (CC-7).none(evidence := v2 の正値 evidence +
      **v1 の不在検証 ref を追加要求** — 無ければ射影不成立)、
      one_sided_checked ↦ (CC-7).one_sided(同一 payload)、one_sided_unrouted
      ↦ 射影不成立(像なし);
    - raw_restatement := 同名 field。
    **前提条件** [R-T2BIII R2-01]: 入力の checked_same_provenance が検証
    済みであること(adapter の適用条件 — 未検証なら射影不成立)。
    **破棄**: geometric_floor_checked・interior_floor の残り field・
    degeneracy_metadata-v1 ref・variant tag・**checked_same_provenance**
    (前提条件として消費した後、v1 (CC-7) に対応 field が無いので projection
    で落とす — 記録のみ)。boundary variant は像なし(v1 consumer = T2c は
    消費しない — 型で排除)。
  **consumer 表 [R-T2BIII R1-03][R1-04]**: T2c(§8.23 floor_input-v1)— v1 /
  interior のみ(不変); **T3a-2 (OS-3a) / T3a-3 (DF-3)(DF-4) — 受理済み
  本文は carrier_witness-v1 を直接要求するので、現状の消費域は v1 =
  interior のみ**(証明が geometric 部分しか使わないことは事実だが、型
  配管は v1)。boundary での消費には
    `geometric_view(carrier_witness-v2) → carrier_geometric-v1 := (frame_
     input-v2.3 ref, 成分別 frame 記録, geometric_floor_checked, strong 収束
     ref, vanish_flag(v2), raw_restatement)`
  を本 packet で登録し、T3a-2/T3a-3 の boundary 版消費(field 置換 v1 →
  carrier_geometric-v1 の versioned re-registration)は **T3a-5 の義務**
  (本 packet は adapter の定義のみ)。T3a-5 route_context-v2 — boundary
  variant の consumer(登録のみ)。**HEAD9**: §8.21 (HA-6) は frame_input-
  v2.1 ref を必須 field とし、boundary の frame_input-v2.3.boundary は
  v2.1 に像を持たないので、R1 版の「boundary でも head_outcome-v1 が構成
  可能」は**撤回**。代わりに
    `head_outcome-v1.1 := head_good(good_witness-v1.1)| head_overflow(head_
     overflow_candidate-v1.1)`、
    `good_witness-v1.1 := (HA-6) の good_witness の frame_input-v2.1 ref を
     frame_input-v2.3 ref(interior | boundary)に置換したもの(他 field
     不変)`、
    `head_overflow_candidate-v1.1 := (HA-4) の head_overflow_candidate の
     frame_input-v2.1 ref を frame_input-v2.3 ref に置換したもの(他 field
     — ζ_n 列 ref・β_n → 0 の記録・weak 極限の記録 — 不変)` [R-T2BIII R2-02]
  を登録する(versioned replacement — 両 branch の内部 ref を同時に置換、
  (HA-4) の「PS-9 detected はここでは生成しない」規律は不変)。(HA-1)–
  (HA-3) の証明は (CC-6a) のとおり provenance(frame_input の内容)を使わ
  ないので v1.1 でも逐語成立、frame_input ref は provenance field として
  のみ働く。boundary の overflow は head_overflow_candidate-v1.1 として
  T2c-ov handoff へ(既存規約どおり)。consumer(T3a-3 (DF-1)、(N8)、
  T2c-ov)の v1.1 への置換は T3a-5 の義務。

**受理記録**: luna fixed-SHA `b21b0fc9e5431b7c78a0b4375a066c258c79ebb0`
(R-T2BIII R3、2026-09-03)。R1–R2 の blocking 計 6 件を適用。登録 object:
frame_input-v2.3、λ_χ((BC-2))、carrier_witness-v2(one_sided_unrouted
込み)、to_carrier_v1、geometric_view / carrier_geometric-v1、head_outcome-
v1.1(good_witness-v1.1 / head_overflow_candidate-v1.1)。consumer の
versioned 置換(T3a-2/T3a-3/T2c-ov/(N8))は T3a-5 の義務。証明ドラフト・
複数 LLM の fixed-SHA 査読のみ・人間による査読は未実施。

**scope(非主張)**: boundary chart 上の T2c 型の床(σ₀・m_C の chart 一様
性 — c₀ 非依存の sequence 形は T3a-3 が既に供給)、route_context-v2 と
決定 list(T3a-5)、lane 表(T3a-6)、有効定数、人間による査読は未実施。

### 8.32 GC-5-T3a-5 C0-BOUNDARY-ROUTE-SPEC(route_context-v2 と決定 list の v2 入力 — **accepted、luna fixed-SHA `d632026` R-T3A5 R6、6R**)

**目的**: Sol consult #21 の第 3 packet。§8.26 の決定 list (RS-2) と
route_context-v1(段階型)を、§8.30 atlas_witness-v2 / §8.31 carrier_
witness-v2・head_outcome-v1.1 を入力とする **v2** に更新し、既存の
受理 object(T3a0 の synthetic_face・(LF-6)、T3a-2 の one_sided_route、
T3a-3 の deep_flat_floor)への **consumer 置換 adapter** を登録する。
本 packet は**登録と適用条件の確認のみ**(新しい不等式なし)。lane 表の
再証明は T3a-6。§8.26 本文は不変(versioned 置換)。

**(RS2-0) 入力型の v2 化**:
- (N1) の入力: `base_context-v2 := (**ptn22_countersequence-v1.2** ref
  (下記 — §8.29 (RC-0′) v1.1 の checked_qr_consistency を v1.1 版に置換
  したもの)[R-T3A5 R4-01], cs_selector-v1, 要素ごとの **atlas_witness-v2**
  ref(§8.30 — atlas_witness-v1.1 経由)、checked_same_provenance)`。
  **v1.1 consumer への射影は置かない [R-T3A5 R5-01]**(R4 版の
  to_countersequence_v1_1 は撤回): v1.1 の checked_qr_consistency (ii) は
  各要素の atlas_witness-v1.exit を要求するが、§8.30 to_v1_rejudge は
  exact_qr(D ≠ ∅) と boundary chart に像を持たないので、v2 要素列から
  v1.1 record への射影は total でない。よって v1.1 を読む consumer は
  **versioned 置換**で v1.2 を読む(下記 absorb_via_t3a0-v1.2、
  route_closure-v2、t3_gate-v1.2)。
- (N1)-v2 の分岐 = exit-v2 の closed-world: **lower_rank_exact** →
  **absorb_via_t3a0-v1.2**(下記; g_identity = exact — §8.29 (RC-3)
  (a-exact)、exact 以外は型上存在しない)→ directly_absorbed; **exact_qr**
  → 型上空 — ただし §8.29 の checked_qr_consistency (ii) は v1 の exit tag
  を検査するもので v2 要素には適用できない(boundary chart と exact_qr
  (D ≠ ∅) は v1 に像なし — §8.30)ので、v2 要素列では (ii) を **(ii′) で
  置換**する [R-T3A5 R1-01][R5-01]:
    `checked_qr_consistency-v1.1 := (
     (i) §8.29 と同文(GCRouteRecord-v4 ref と jf9 分岐 flag v ≢ 0 の直接
     検証),
     (ii′) 各要素の **atlas_witness-v2.exit** の constructor tag ≠ exact_qr
     の直接検証(D の有無に依らず tag 比較 — v1.exit は要求しない),
     (iii) (i)(ii′) の record が同一 cell_id・同一要素を指す ref 同一性,
     いずれか不成立 = constructor 不成立)`。
  `ptn22_countersequence-v1.2 := v1.1 の要素ごとの atlas ref を atlas_
  witness-v2 に、checked_qr_consistency を checked_qr_consistency-v1.1 に
  置換したもの(他 field 不変)` — base_context-v2 はこれを直接入力とする
  [R4-01]。**consumer の versioned 置換 [R5-01]**:
    `absorb_via_t3a0-v1.2 := absorb_via_t3a0-v1.1 の countersequence ref を
     v1.2 に、要素の atlas ref を atlas_witness-v2 に置換したもの(他 field
     不変)` — **確認(主張)**: §8.29 (RC-3)(a)(b)(c) の矛盾導出は
     jf9_branch_ref・窓 identity・g_identity・違反度 selector のみを読み、
     atlas exit tag と atlas_witness-v1 の field を読まない(読むなら本
     置換は無効で、T3a-6 が再証明する);
    `route_closure-v2 := route_closure-v1 の入力型 ref を ptn22_counter
     sequence-v1.2 に、lane 表を v2 lane 表(T3a-6 出力)に、absorb_via_t3a0
     / t3_gate の定義 ref を v1.2 に、L21 tag 一覧を unresolved_tag-v1.1 に
     置換したもの` — **producer は T3a-6**(本 packet は型の登録のみ、
     record は構成しない)。
  retract_exact_qr は非 countersequence 入力の終端; **chart(label,
  boundary_record-v1)** → (N1′) interior / boundary
  の判定(degeneracy_metadata-v1.flag)→ chart_context_pre-v2。
- `chart_context_pre-v2 := base_context-v2 + degeneracy_metadata-v1 ref +
  c0_witness-v2 列 ref(**config-level のみ** — 各要素の c₀(config_n) > 0;
  sequence-level 下界は要求しない [consult #21 Q3])+ carrier_witness-v2
  ref(§8.31 — interior variant | boundary variant)+ head_outcome-v1.1 ref
  (§8.31)+ 追加 ref の checked_same_provenance`。
- (N2)-v2: c0_dichotomy-v1 は不変(config-level c₀ の liminf 二分)。出力:
  `bounded_chart_context-v2 := chart_context_pre-v2 + bounded_c0 ref`、
  `vanishing_chart_context-v2 := chart_context_pre-v2 + vanishing_c0 ref +
  **face_approach_witness-v2.1** ref((RS2-1) で登録 — 親 config ref を
  atlas_witness-v2.chart(interior | boundary)に置換した版。(N3)/(N4) と
  出力契約が読む版と同一にし、v2 → v2.1 の adapter は置かない [R-T3A5
  R3-02])`。**interior / boundary と bounded /
  vanishing は独立な 2 軸**(boundary chart で c₀(config) が bounded に
  なり得る — (AT-2) 係数 vector の原子成分退化と class-level c₀ は別量;
  interior で vanishing は **fail-closed で routing しない** [R-T3A5 R1-04]
  [R2-04]:
  `c0_interior_consistency := (carrier_witness-v2.interior_floor ∈ {present,
   absent}, (N2) の判定 ref ∈ {bounded_c0, vanishing_c0}; **present ∧
   vanishing_c0 → unresolved(unresolved_tag-v1.1 = C0-INCONSISTENT)**、他の
   3 組合せは通過)`
  を (N2)-v2 の必須 constructor とする(vanishing_chart_context-v2 は
  interior_floor = absent のときのみ構成可能 — 型で閉じる)。**非主張
  [R2-04]**: R1 版の「(CC-3) の sequence-level 下界と c₀(config_n) → 0 の
  両立不能」は、(CC-3) の係数球上の c_a・§8.19 scalar absorption 後の c̃・
  §8.30 (AT-2) coef_vector の間の座標同一性が §8.24 では「定義で同一」と
  述べられるのみで identity ref による検証を持たないため、**矛盾の証明と
  しては主張せず撤回**する。本 constructor は矛盾を導かず、当該組合せを
  単に routing しない(fail-closed)。bounded_c0 側にも c* と c₀^{seq} の
  照合は要求しない(T2c の床は (CC-3) witness を to_carrier_v1 経由で
  別途消費し、c* を使わない)。boundary では interior_floor = absent なので
  bounded / vanishing の両方が型上可能)。

**(RS2-1) node ごとの consumer 置換(versioned — 既存本文不変)**:
- **(N3)/(N4) — T3a0 (LF-6)/(LF-7) の適用条件**: (LF-6) の atlas 側仮定は
  「rank-4 config・chart 枝・AT-2 で exit しない」で、証明が使う c₀ は
  **config-level c0_witness-v2**(ε_n := ĉ_{k_min,n})のみ、mate の存在は
  「AT-2 (i) exit しない ⟹ support rank = 4」から。v2 の boundary chart は
  各要素 rank 4 で exit しないので**両仮定を満たす**。よって
  `face_approach_witness-v2.1 := v2 の親 config ref を atlas_witness-v2.chart
  (interior | boundary) に置換したもの(他 field 不変)` を登録し、(N3)/(N4)
  は v2.1 を読む。synthetic_face の origin(§8.25 (LF-2))も同様に v2.chart
  を親 ref とする(synthetic_records の構成は step0_record のみから —
  不変)。**確認(主張)**: (LF-6) の証明本文は sequence-level の c₀ witness
  ((CC-3))を参照しない — 参照するのは c0_witness-v2(config-level)、
  relabel_witness、chordal-Lipschitz 評価のみ。
- **(N5) — carrier_witness-v2 の vanish_flag**: none → (N7)/(N7′); one_
  sided_checked → (N6)(`one_sided_route-v1.1 := one_sided_route-v1 の入力
  carrier_witness-v1 を carrier_witness-v2.one_sided_checked に置換、他
  不変`); **one_sided_unrouted → unresolved** [R-T3A5 R1-02]: §8.27
  (OS-0)(b) は atlas 一致検証を欠く one_sided を not_proven → unresolved
  とする fail-closed 契約であり、pending を下流へ流す constructor は
  T3b/T3c に存在しない(R1 版の「pending 伝搬」は撤回)。よって boundary
  variant の one_sided lane は現状 **unresolved(tag ROUTING-PENDING)** で
  止まる。**interior にも及ぶ [R2-02]**: §8.31 の one_sided_checked は
  「atlas outer routing との一致検証 ref」を必須 field とし、その producer
  は §8.17 (AT-*) に存在しない(§8.31 本文の記録どおり)。よって現状は
  interior 要素でも one_sided_checked を構成できない。**経路の訂正
  [R3-01]**(R2 版の「carrier_witness-v2 構成不能 → CTX-MISSING」は誤り):
  §8.31 の one_sided_unrouted は boundary 限定ではない(限定は one_sided_
  checked の interior のみ)ので、消滅側 norm 極限のみを持つ interior 要素
  は **carrier_witness-v2.one_sided_unrouted を構成できる**。その先は
  (N2)-v2 が先に判定する: interior_floor = present ∧ vanishing_c0 →
  C0-INCONSISTENT(c0_interior_consistency)、interior_floor = present ∧
  bounded_c0 → (N5) の one_sided_unrouted → unresolved(ROUTING-PENDING)。
  **boundary の訂正 [R4-03]**(R3 版「bounded / vanishing のどちらでも
  (N5)」は決定順と不整合): ROUTING-PENDING は **(N5) を通る lane にのみ**
  生じる — bounded_c0 → (N5)、および vanishing_c0 → (N3) bounded_below →
  (N5)。vanishing_c0 → (N3) vanishing → (N4) の lane は (N5) を通らず、
  §8.26 (N2) の規約どおり vanish_flag はこの側では metadata であって
  routing 検証を消費しない((N4) beta_routed → (N7)/(N8) の deep-flat lane
  は carrier_geometric-v1 と (DF-3a) の (OS-3a) = norm 極限のみを使う)。
  よって boundary ∧ vanishing_c0 ∧ one_sided_unrouted は (N3) vanishing 側
  では **deep-flat lane に到達可能**(型上の保証はこの経路のみ)、(N3)
  bounded_below 側では (N5) で ROUTING-PENDING。**one_sided_route-v1.1 は ROUTE-PROD 充足後に
  のみ到達可能な lane** であり、本 packet はその到達を主張しない(§8.27
  scope の「(OS-0)(b) の atlas 一致の証明は未実施」と同じ穴)。
  **tag の登録 [R2-01]**: §8.29 L21 の unresolved_tag は閉 union なので
  versioned に拡張する:
    `unresolved_tag-v1.1 := unresolved_tag(§8.29: LR-EXIT | NOGO-CONV-N1 |
     NOGO-CONV-N4 | CTX-MISSING | REF-MISSING) | ROUTING-PENDING((N5) の
     one_sided で atlas outer routing 一致検証 ref が供給されない — interior
     / boundary 共通、副 tag としても付す)| C0-INCONSISTENT((N2)-v2
     c0_interior_consistency の present ∧ vanishing_c0)`。
  L21 の定義(T の補集合)は不変、tag は L21 内の分類のみ。lane 表の
  v1.1 tag への再証明は T3a-6。**terminal 型への搭載 [R4-02]**: §8.26
  t3_gate-v1 の unresolved(not_proven-v1) は tag field を持たないので、
    `unresolved-v1.1 := unresolved(not_proven-v1 ref, unresolved_tag-v1.1)`
    (tag を constructor field に昇格; v1 の unresolved は tag を落とす
    射影 to_unresolved_v1 で得る)、
    `t3_gate-v1.2 := t3_gate-v1.1 の unresolved を unresolved-v1.1 に、
     t3c_handoff を t3c_handoff-v1.1 に、t2cov_handoff の入力型を
     (head_overflow_candidate-v1 | head_overflow_candidate-v1.1) に、
     directly_absorbed の入力型を (absorb_via_t3a0-v1.2 | block_dominant
     ref) に、remez_ready を
       `remez_ready-v1.2(t3c_handoff-v1.1 record ref, T3c 完了 ref(T3c は
        violation_sequence-v2.1 を読む), 全 route closure ref := route_
        closure-v2(T3a-6 出力), C₂₂ ref, checked_clear evidence)`
     に置換したもの(nogo / retract_exact_qr / t3b_handoff 不変 — t3c_
     handoff-v1.1 は下記 [R4-04]) [R5-02]`
  を登録し、本 packet 以降の terminal は t3_gate-v1.2 に落ちる(lane 表の
  v1.2 への再証明は T3a-6)。remez_ready-v1.2 の 4 field 規約(§8.26
  (RS-3))は不変で、route_closure-v2 は T3a-6、T3c 完了 ref は T3c が
  供給するまで構成不能(fail-closed)。
  **open obligation 候補 ROUTE-PROD**(§4 に候補行を登録済み — 着手は
  orange 裁定待ち): atlas outer routing の typed producer を与える packet
  (または (OS-0)(b) の検証を「norm 極限による side の決定」で置換する
  versioned 改訂)が必要。restrict_carrier_witness は v2 でも同文
  (geometric_floor_checked は chart 一様で不変)。
- **(N7)/(N8) — deep-flat lane**: T3a-3 (DF-0)–(DF-6) の証明は (OS-3a) の
  frame・λ_χ・strong section と head_outcome の (HA-*) のみを使う。
  `deep_flat_input-v1.1 := deep_flat_input-v1 の **context 入力を
  vanishing_chart_context-v2 | bounded_chart_context-v2(boundary variant)
  に**、carrier_witness-v1 ref を carrier_geometric-v1(§8.31 geometric_
  view)に、head_outcome-v1 を head_outcome-v1.1 に、cs_selector の型を
  「vanishing_c0 | bounded_boundary(bounded_chart_context-v2 かつ boundary
  variant — interior_floor absent のため T2c 床が使えない lane)」に置換
  したもの` と `deep_flat_floor-v1.1(同じ置換)` を登録 [R-T3A5 R1-03]。
  **決定 list の (N5) none 分岐の v2 化 [R2-03]**(§8.26 (N5) の none 分岐
  [R-T3A2 R4-01] は bounded_c0 lane → (N7′)/(N8′)、order_drop lane →
  (N7)/(N8) の 2 分岐で、(N8′) は本 packet で interior 限定になったため
  bounded ∧ boundary の行き先が未定義だった — versioned 置換):
    `n5_none_dispatch-v2 :=
       bounded_c0 ∧ interior_floor = present → (N7′) → (N8′)(§8.26 同文 —
         fixed-chart lane、floor_input-v1 は to_carrier_v1 経由)
     | bounded_c0 ∧ interior_floor = absent(boundary)→ (N7) → (N8)
         (**deep-flat lane**、deep_flat_input-v1.1 の context :=
         bounded_chart_context-v2(boundary)、cs_selector := bounded_
         boundary、床 deep_flat_floor-v1.1; terminal: head_good →
         t3c_handoff-v1.1(floor_certificate-v1.1.deep_flat_floor(deep_flat_
         floor-v1.1), head_good ref, cs_selector = bounded_boundary)/
         head_overflow → t2cov_handoff(head_overflow_candidate-v1.1 —
         t3_gate-v1.2 の入力型))
     | order_drop → (N7) → (N8)(§8.26 同文、context := vanishing_chart_
         context-v2)`。
  (N7) の「fixed geometry?」判定は lane に依らず同一 node(§8.26)。この
  3 分岐の lane 番号付けと排他網羅は T3a-6。**床の handoff 型 [R4-04]**:
  §8.26 の floor_certificate-v1 は deep_flat_floor(deep_flat_floor-v1)
  しか受けず、§8.29 t3c_handoff は floor_certificate-v1 を要求するので、
    `floor_certificate-v1.1 := floor_certificate-v1 の deep_flat_floor
     variant の入力型を (deep_flat_floor-v1 | deep_flat_floor-v1.1) に置換
     したもの(fixed_chart_floor / scale_floor 不変)`、
    `t3c_handoff-v1.1 := t3c_handoff(floor_certificate-v1.1, head_good ref
     (good_witness-v1 | good_witness-v1.1), cs_selector(cs_selector-v1 |
     bounded_boundary), checked_same_provenance)`
  を登録する。order_drop lane(deep_flat_floor-v1.1 with vanishing_chart_
  context-v2)も同じ t3c_handoff-v1.1 に落ちる。
  **T3c への到達(消費型)**: §8.26 (RS-3) の violation_sequence-v2.deep_flat
  と §8.29 (RC-5) の identity 組立は chart_context = vanishing_chart_
  context・carrier_witness-v1・head_outcome-v1 を要求するので、
    `violation_sequence-v2.1 := violation_sequence-v2 の deep_flat variant の
     chart_context ref を (vanishing_chart_context-v2 | bounded_chart_
     context-v2(boundary)) に、内訳の carrier_witness-v1 を carrier_
     geometric-v1 に、head_outcome-v1 を head_outcome-v1.1 に、cs_selector を
     上の union 型に、床 ref を deep_flat_floor-v1.1 に置換したもの [R4-04]
     (fixed_chart / scale variant は不変)`
  を登録し、(RC-5) の identity 組立の v2.1 版(field 名は同じ、参照先の
  version のみ置換)は T3a-6 が再証明する。T3c は v2.1 を読む。**bounded_boundary lane を
  deep-flat lane に合流させる**(T2c の固定 c₀ 床が無い lane はすべて
  sequence-form の床へ — (DF-*) は c₀ → 0 を使わないので適用可能)。
- **(N8′) — fixed-chart lane**: bounded_chart_context-v2 かつ **interior
  variant**(interior_floor = present)のみ。T2c の floor_input-v1 は
  to_carrier_v1(§8.31)で得た carrier_witness-v1 を消費(不変)。
- **(N8) の head_outcome**: v1.1 を読む(T2c-ov の head_overflow_candidate
  も v1.1 — §4 行 186 の T2c-ov は v1.1 consumer として versioned 置換、
  T2c-ov 起草時に反映)。
- **violation_sequence-v2.1**(上記)— T3c の消費は §8.29 (RC-5) の
  identity 組立の v2.1 版(T3a-6)で読む。

**(RS2-2) LR-EXIT の解消(型)**: §8.29 の L21 tag LR-EXIT は「(N1)
lower_rank で checked_pair_identity なし」= 非 exact の lower-rank exit
だったが、v2 では lower-rank exit は lower_rank_exact のみ(exact_drop_
evidence-v1 を constructor 引数に持つ)で、非 exact の退化列は chart
(boundary)として (N1′) → (N2) 以降へ流れる。よって LR-EXIT は v2 入力
の下で**型上空**(残るのは NOGO-CONV / CTX-MISSING / REF-MISSING)。lane 表
の再証明と tag 削除は T3a-6。

**(RS2-3) 出力契約**: `route_context-v2 := base_context-v2 | chart_context_
pre-v2 | bounded_chart_context-v2 | vanishing_chart_context-v2`、consumer
置換 object: ptn22_countersequence-v1.2 / checked_qr_consistency-v1.1、
absorb_via_t3a0-v1.2、route_closure-v2(型のみ — producer は T3a-6)、
c0_interior_consistency、unresolved_tag-v1.1 / unresolved-v1.1 / t3_gate-
v1.2(remez_ready-v1.2 込み)、n5_none_dispatch-v2、floor_certificate-v1.1 /
t3c_handoff-v1.1、
face_approach_witness-v2.1、one_sided_route-v1.1(checked のみ —
ROUTE-PROD 充足後に到達)、deep_flat_input-v1.1 / deep_flat_floor-v1.1、
violation_sequence-v2.1、(N8′) の interior 限定。各置換は「他 field 不変・証明
は逐語」の versioned replacement(前例 frame_input-v2 → v2.1 [R-T2BII
R1-02])。

**scope(非主張)**: lane 表の再証明・排他網羅(T3a-6)、T3b・T3c・T2c-ov
の本体、atlas outer routing の producer(ROUTE-PROD — interior・boundary
双方の one_sided lane は unresolved のまま)、interior_floor の c₀ witness
と config-level c₀ の座標同一性の ref 検証(非主張)、有効定数、人間に
よる査読は未実施。

**受理記録**: luna fixed-SHA `d63202621bb0732913edbff2779f46c689c79912`
(R-T3A5 R6、2026-09-03)。R1–R5 の blocking 計 17 件(exact_qr の v2 tag
検査・one_sided_unrouted の fail-closed 化と ROUTE-PROD の発見・deep-flat
lane の context union と n5_none_dispatch-v2・c₀ 座標同一性の主張撤回・
unresolved_tag-v1.1 / unresolved-v1.1 / t3_gate-v1.2・floor_certificate-
v1.1 / t3c_handoff-v1.1・射影 adapter の撤回と absorb_via_t3a0-v1.2 /
route_closure-v2 / remez_ready-v1.2 の versioned 置換)を解消。R6 の
non-blocking 2 件: (1) §4 T3a-6 行に route_closure-v2 / remez_ready-v1.2
を明示(本 commit で反映); (2) absorb_via_t3a0-v1.2 の確認(主張)の
「のみ」は version-sensitive な依存先の列挙であり、(RC-3)(b) の
alpha_proven・(c) の block_dominant も読む(いずれも v1 atlas 非依存 —
luna R6 確認)— **受理後注記、本文は不変**。
**主張の範囲**: 証明ドラフト・複数 LLM の fixed-SHA 査読+数値診断のみ・
人間による査読は未実施。

### 8.33 GC-5-T3a-6 ROUTE-CLOSE-v2(v2 入力の lane 表再証明と route_closure-v2 — **accepted、luna fixed-SHA `71f5415` R-T3A6 R4、4R**)

**目的**: Sol consult #21 の第 4 packet。§8.29 (RC-1)–(RC-7) を §8.32 の
v2 入力(base_context-v2 / route_context-v2、terminal = t3_gate-v1.2)の
下で再証明し、`route_closure-v2`(§8.32 [R5-01] で型登録済み — producer
は本 packet)を構成する。§8.29 本文は不変(versioned 置換)。新しい
不等式はない。**v2 lane 表で LR-EXIT record が生成されないこと**は主張の
一つだが、代わりに 2 つの構造的
open lane(ROUTING-PENDING / C0-INCONSISTENT)が lane 表に現れる —
「open lane の総数が減る」ことは主張しない。

**(RC2-0) 入力と terminal**: 入力 = **base_context-v2.1** [R-T3A6 R2-02]:
  `base_context-v2.1 := base_context-v2(§8.32 — ptn22_countersequence-v1.2、
   各要素は atlas_witness-v2 と checked_qr_consistency-v1.1 を持つ)+
   checked_same_metadata(全要素の atlas_witness-v2.degeneracy_metadata-v1
   ref が**同一 object** であることの ref 同一性検証 — 同一 (AT) 安定化
   run の出力であることの型表現; 不成立 = constructor 不成立)`
(§8.32 の base_context-v2 と checked_same_provenance は不変 — versioned
拡張、前例 frame_input-v2 → v2.1)。段階型 context は
  `route_context-v2.1 := route_context-v2 の base を base_context-v2.1 に
   置換したもの(chart_context_pre-v2 / bounded / vanishing の追加 field は
   不変 — 以下 §8.32 の名前で呼ぶが base は v2.1)`。terminal は
t3_gate-v1.2 の {directly_absorbed(absorb_via_t3a0-v1.2 | block_dominant),
nogo, retract_exact_qr, unresolved-v1.1, t3c_handoff-v1.1, t2cov_handoff,
t3b_handoff}(remez_ready-v1.2 は T3c 後にのみ — lane 表の terminal に
現れない、§8.29 と同規約)。「網羅」「排他」の意味は §8.29 (RC-0) と同一
(部分列選択を伴う網羅、同一部分列上の排他)。

**(RC2-1) 各 node の排他・網羅(v2)**:
- **(N1)-v2**: atlas_witness-v2.exit は closed-world の discriminated union
  lower_rank_exact | exact_qr | chart(§8.30 exit-v2)— 要素ごとに exactly
  one、列は鳩の巣(3 値)。exact_qr は checked_qr_consistency-v1.1 (ii′)
  により countersequence 要素に**型上現れない**(§8.32 [R1-01][R5-01])。
- **(N1′)(chart の interior / boundary)**: degeneracy_metadata-v1 は
  **sequence-level の object**(§8.30 — index {n_j} は (AT) の対角安定化
  部分列、D はその部分列に沿う極限成分の集合、flag = (D ≠ ∅))であり、
  要素ごとの量ではない [R-T3A6 R1-03]。base_context-v2.1 の checked_
  same_metadata((RC2-0) [R2-02])が「全要素の atlas_witness-v2 が**同一
  の** degeneracy_metadata-v1 object を参照する」ことを検証する(同一 (AT)
  run の出力 — 異なる object を指す列は base_context-v2.1 不成立 →
  L21-v2 CTX-MISSING)。よって flag ∈ {false, true} は列単位で定まり、鳩の巣も部分列
  選択も不要: 列は全要素 interior か全要素 boundary のいずれか一方(排他
  は単一 flag、網羅は二値)。chart_context_pre-v2 の carrier_witness-v2
  variant はこの flag で定まる(§8.31 frame_input-v2.3)。
- **(N2)-v2**: §8.29 (N2) の liminf 二択に同文。加えて c0_interior_
  consistency(§8.32 [R2-04]): interior_floor = present ∧ vanishing_c0 →
  unresolved-v1.1(C0-INCONSISTENT)— **この組合せは lane 表では L23
  (constructor 付き unresolved lane — U-v2)に落ちる**(矛盾は主張しない —
  fail-closed)[R-T3A6 R2-01]。よって vanishing_chart_
  context-v2 は boundary(interior_floor = absent)でのみ構成される。
  bounded_chart_context-v2 は interior / boundary の両方で構成される。
- **(N3)/(N4)**: §8.29 と同文 — 入力は face_approach_witness-v2.1(§8.32
  (RS2-1) — 親 config ref のみ置換、ratio_branch / (α)(β)/ nogo の
  constructor と証明は逐語)。(LF-6) の適用条件(rank-4・chart 枝・AT-2 非
  exit)は boundary chart でも満たされる(§8.32 (RS2-1) の確認)。
- **(N5)-v2**: carrier_witness-v2.vanish_flag は closed-world の none |
  one_sided_checked | one_sided_unrouted(§8.31)、要素ごと exactly one、
  部分列で安定(restrict_carrier_witness は v2 でも同文 — §8.32)。
  one_sided_checked は**現状構成不能**(atlas outer routing の producer
  不在 — ROUTE-PROD、§8.32 [R2-02][R3-01])— lane は型としては存在し、
  到達可能性を主張しない。one_sided_unrouted → unresolved-v1.1(ROUTING-
  PENDING)。none → n5_none_dispatch-v2(§8.32 [R2-03])の 3 分岐: 分岐
  条件 (bounded_c0 ∧ present | bounded_c0 ∧ absent | order_drop) は (N2)
  の branch provenance と interior_floor(present | absent — (N1′) で安定化
  済み)から**決定的**に定まるので排他・網羅は型上成立。
- **(N6)**: §8.27 (OS-1) 同文(到達は ROUTE-PROD 後)。
- **(N7)/(N7′)**: §8.29 同文(fixed_geometry_witness-v1 の 4 field 検査は
  lane に依らない)。
- **(N8)/(N8′)**: (HA-2) の compact 二択、head_outcome-v1.1 で同文(§8.31
  — (HA-*) は frame_input-v2.3 の ref 置換のみ)。
- **順序と段階型**: (N1) → (N1′) → (N2) → {(N3) → (N4) → (N7) → (N8)} |
  {(N3) bounded_below → (N5)} | {(N2) bounded_c0 → (N5)} → (N6) | (N7′) →
  (N8′) | (N7) → (N8) — route_context-v2 の段階型で強制(§8.32 (RS2-0))。

**(RC2-2) lane 表 v2(根から terminal まで省略なし)**: §8.29 の番号を
保持し、v2 で変わる行に「-v2」、新規行は L22 以降。
  L1-v2. (N1) lower_rank_exact(exact_drop_evidence-v1 — §8.30)→ ptn_lower_
      face-v2.proven(two_children)かつ **checked_pair_identity-v2** →
      **directly_absorbed**(absorb_via_t3a0-v1.2、g_identity = exact)。
      `checked_pair_identity-v2 := (exact_drop_witness(下記), two_children
       検証・関数同一性 𝐁_n = 𝐁_r・divisor 一致 D_n = D_r の 3 ref — §8.29
       (a-exact) と同文で別途要求)`、
      `exact_drop_witness := prune(exact_drop_evidence-v1.Z_n ≠ ∅ — 剪定類
       の合算係数が exact 0 の ledger ref; §8.29 (a-exact) の「剪定原子の
       係数が exact 0」と同一の evidence)| merge(exact_drop_evidence-v1.
       M_n ≠ ∅ — 構成原子 ≥ 2 の active 類の ledger ref: 同一 child 内で
       指数が exact に一致する原子 q_a ≃ q_b の合算であり、合算後の 1 原子
       (係数 = 合算値 ≠ 0)と元の複数原子の和は**同一関数**)| both`
      [R-T3A6 R1-02]: §8.30 の lower_rank_exact は Z_n = ∅ の merge-only
      (exact merge だけで Σm_i ≤ 3)を含むので、prune 型の evidence だけでは
      L1-v2 が merge-only を取りこぼす。merge 型では face 側の pair 𝐁_r は
      terminal_ledger の active 類(合算後の原子集合)から構成する
      stratum_record_r であり、ptn_lower_face-v2.proven(two_children)が
      その stratum に対して構成可能であることを要求する(構成不能なら
      REF-MISSING — fail-closed)。exact_drop_witness は関数同一性の
      **根拠**を与えるが、関数同一性 ref・divisor ref 自体は別途要求する
      (含意しない)。
  L2. (N1) lower_rank_exact → ptn_lower_face-v2.nogo → nogo_to_detected-v1
      成功 → **nogo**(同文)。
  L3. **廃番**(§8.29 同文 — 変換不能は L21-v2 tag NOGO-CONV-N1)。
  L4. (N1) exact_qr → **retract_exact_qr**(v1.2 では (ii′) により空 lane
      — 非 countersequence 入力の型上の終端、同文)。
  — interior bounded lane((N1′) interior → (N2) bounded_c0 → (N5)、
  context = bounded_chart_context-v2(interior)) —
  L5/L6. (N5) one_sided_checked → (N6) block_dominant → **directly_absorbed**
      / inner_window → **t3b_handoff**(同文 — 到達は ROUTE-PROD 後)。
  L7/L8/L9. (N5) none → (N7′) → no: **t3b_handoff** / yes: (N8′) head_good
      → T2c floored(floor_input-v1 は to_carrier_v1 経由 — §8.32 (N8′))→
      **t3c_handoff-v1.1**(floor_certificate-v1.1.fixed_chart_floor)/
      head_overflow → **t2cov_handoff**(head_overflow_candidate-v1.1)。
  L22. (N5) one_sided_unrouted → **unresolved-v1.1**(ROUTING-PENDING)。
  — interior vanishing((N1′) interior → (N2) vanishing_c0) —
  L23. c0_interior_consistency → **unresolved-v1.1**(C0-INCONSISTENT)。
      §8.29 の L10–L20 は interior では**この行に吸収**される(v1 の chart
      = interior であり、v1 では vanishing 側が型上生成可能だったが矛盾も
      証明されていなかった — §8.32 [R2-04] の非主張と整合)。
  — boundary bounded lane((N1′) boundary → (N2) bounded_c0 → (N5)、
  context = bounded_chart_context-v2(boundary)) —
  L24. (N5) one_sided_unrouted → **unresolved-v1.1**(ROUTING-PENDING)。
      (one_sided_checked は boundary で型上構成不能 — §8.31。)
  L25. (N5) none → (N7) no → **t3b_handoff**。
  L26. (N5) none → (N7) yes → (N8) head_good → deep_flat_floor-v1.1
      (cs_selector = bounded_boundary)→ **t3c_handoff-v1.1**(floor_
      certificate-v1.1.deep_flat_floor)。
  L27. (N5) none → (N7) yes → (N8) head_overflow → **t2cov_handoff**。
  — boundary vanishing lane((N1′) boundary → (N2) vanishing_c0 → (N3)、
  context = vanishing_chart_context-v2) —
  L10-v2. (N3) vanishing → (N4) alpha_proven → **directly_absorbed**
      (absorb_via_t3a0-v1.2 — (RC2-3)(b))。
  L11. (N3) vanishing → (N4) beta_routed → (N7) no → **t3b_handoff**。
  L12-v2. … → (N7) yes → (N8) head_good → deep_flat_floor-v1.1 →
      **t3c_handoff-v1.1**(deep_flat_floor)。
  L13. … → (N8) head_overflow → **t2cov_handoff**。
  L14. (N3) vanishing → (N4) nogo → nogo_to_detected-v1 成功 → **nogo**。
  L15. **廃番**(§8.29 同文 — 変換不能は L21-v2 tag NOGO-CONV-N4)。
  — boundary order_drop lane((N3) bounded_below → (N5)、context =
  vanishing_chart_context-v2 + restrict_carrier_witness) —
  L16/L17. (N5) one_sided_checked → (N6) … (boundary では型上構成不能 —
      **空 lane**、番号のみ保持)。
  L28. (N5) one_sided_unrouted → **unresolved-v1.1**(ROUTING-PENDING)。
  L18/L19-v2/L20. (N5) none → (N7) no: **t3b_handoff** / yes: (N8)
      head_good → deep_flat_floor-v1.1 → **t3c_handoff-v1.1** / head_
      overflow → **t2cov_handoff**。
  L21-v2. **残差 lane** [R-T3A6 R1-01]: T-v2 := {L1-v2, L2, L4, L5–L9,
      L10-v2–L14, L16–L20, L25–L27 の通常 terminal constructor}、U-v2 :=
      {L22, L23, L24, L28 の **constructor 付き unresolved**(unresolved-
      v1.1 with tag ROUTING-PENDING | C0-INCONSISTENT と、当該 node の
      evidence ref — (N5) の one_sided_unrouted ref / (N2)-v2 の
      c0_interior_consistency ref)}。L21-v2 := 「T-v2 ∪ U-v2 の**いずれの**
      constructor も構成できない」= unresolved-v1.1(not_proven-v1)、tag =
      NOGO-CONV-N1 | NOGO-CONV-N4 | CTX-MISSING | REF-MISSING(**ROUTING-
      PENDING / C0-INCONSISTENT は L22–L28 の tag であり L21-v2 には付かない**
      — 排他: L22–L28 の constructor が成立する要素は定義により L21-v2 に
      入らない)。**LR-EXIT の削除の根拠**: v2
      の lower-rank exit は lower_rank_exact のみで、exact_drop_evidence-
      v1 を constructor 引数に持つ(§8.30)。§8.29 L1 の (ii)「極限でのみ
      one-component になる列」は v2 では **boundary chart**(flag = true)
      として (N1′) → (N2) 以降へ流れ、L23–L28 / L10–L20 のいずれかに落ちる
      (T-v2 の補集合に「lower_rank で checked_pair_identity なし」は
      存在しない — checked_pair_identity-v2 の後 3 ref 欠落は REF-MISSING)。
      ただし unresolved_tag-v1.1 の union から LR-EXIT を**削除はしない**
      (v1.1 lane 表の tag として残る — 型の後方互換)。主張は「v2 lane 表
      で LR-EXIT が付く record は構成されない」のみ(§4・§11 もこの表現に
      統一 [R-T3A6 R1-04])。
以上で全 lane が t3_gate-v1.2 の 7 terminal に落ちる ✓。(N8)/(N8′) の
区別: L8/L9 のみ (N8′)、L12/L13/L19/L20/L26/L27 は (N8)。

**(RC2-3) 違反度矛盾の導出(absorb_via_t3a0-v1.2)**: §8.29 (RC-3) の
(0)(a-exact)(b)(c) を **逐語**で読む。差分は入力 ref の version のみ:
(a-exact) の checked_pair_identity → checked_pair_identity-v2(上記 —
係数 0 の evidence 源が exact_drop_evidence-v1 になるだけで、不等式
R_n ŝ_n⁹ ≤ C_r/16 の導出は同文); (b) の alpha_proven ref は face_approach_
witness-v2.1 の (α) evidence(親 config ref の version のみ差 — (LF-6) の
同一 θ 列・同一窓 identity は同文); (c) は §8.27 (OS-2) 同文。**確認
(主張)**: (RC-3) の導出が読む object は jf9_branch_ref・window_identity-
v1・g_identity(checked_pair_identity-v2 | alpha_proven)・違反度 selector・
block_dominant ref であり、atlas_witness-v1 の field と v1 exit tag を読ま
ない(luna R-T3A5 R6 確認 — §8.32 受理記録)。∎

**(RC2-4) nogo → detected**: nogo_to_detected-v1 は同文(実現族 evidence
は atlas の version に依らない)。

**(RC2-5) violation_sequence-v2.1.deep_flat の identity 組立**: §8.29
(RC-5) の 8 field を一対一で、参照先の version のみ置換:
  1. chart_context ref — (DF-0″) 制限済みの **(vanishing_chart_context-v2
     | bounded_chart_context-v2(boundary))**。`restrict_deep_flat_refs-v1.1
     := restrict_deep_flat_refs(§8.28 (DF-0″))の入力 context を上の union
     に置換(field 単位の制限は同文 — 制限は各 ref の部分列制限であり
     context の variant に依らない)`。内訳: 1a. θ 列 ref、1b. atlas 列
     (`chart_stabilization-v1.1 := chart_stabilization-v1(§8.28 (DF-0′) —
     有限積は chart_label・χ・label 割当・cluster topology・gauge の列)を
     atlas_witness-v2 列に適用し、**degeneracy_metadata-v1 は安定化座標に
     しない**: それは sequence-level の単一 object((N1′) [R1-03])であり、
     **base_context-v2.1.checked_same_metadata ref を chart_stabilization-
     v1.1 の必須入力**とする(全要素が同一 object を参照する検証はこの ref
     — 欠落 = 構成不能; D・flag はその単一 object から列の定数として読む)`
     [R-T3A6 R1-03][R3-01])、
     1c. **carrier_geometric-v1**(§8.31 geometric_view)、1d. **head_
     outcome-v1.1**(head_good variant)。
  2. cs_selector — vanishing_c0 | bounded_boundary(stabilized)。
  3. **deep_flat_floor-v1.1**。
  4. head_good ref — 1d と同一オブジェクト。
  5. fixed_geometry_witness-v1 — 同文。
  6. raw_restatement 検証 ref — 1c の carrier_geometric-v1 が持つ (BC-5)
     検証 flag(§8.31 — (CC-6) の v2 対応物)。
  7. 違反度 selector 制限 evidence — 2 の移送 evidence(同文)。
  8. checked_same_provenance — (DF-0″)-v1.1 の再検証 ref、**および
     base_context-v2.1.checked_same_metadata ref**(1b の chart_stabilization-
     v1.1 が読んだものと同一オブジェクトであることの identity check
     [R3-01])。
identity check の規約は同文。fixed_chart variant は (RS-3) 同文(interior
のみ)、scale variant は T3b 出力待ち。∎

**(RC2-6) 条件付き閉包 statement(v2)**: 任意の countersequence(v1.2)は
L1-v2–L28 のいずれかの terminal に到達する部分列を持つ。
- directly_absorbed(L1-v2, L10-v2; L5/L16 は ROUTE-PROD 後)— (RC2-3)
  により当該部分列は存在し得ない。
- retract_exact_qr(L4)— 空。
- t3c_handoff-v1.1(L8: fixed_chart_floor; L12-v2, L19-v2, L26: deep_flat_
  floor-v1.1)— T3c 義務(violation_sequence-v2.1 を読む)。
- t2cov_handoff(L9, L13, L20, L27)— T2c-ov(head_overflow_candidate-v1.1)。
- t3b_handoff(L6, L7, L11, L17, L18, L25)— T3b。
- nogo(L2, L14)。
- unresolved-v1.1(L21-v2, L22, L23, L24, L28)— 作業状態。**構造的 open
  lane**: ROUTING-PENDING(L22/L24/L28 — ROUTE-PROD)、C0-INCONSISTENT
  (L23 — interior_floor の c₀ witness と config-level c₀ の座標同一性の
  ref 検証が入れば型上空になる候補、現状は非主張)。
閉包 statement は §8.29 (RC-6) と同形(T3c・T3b・T2c-ov が各 handoff lane
で矛盾を導き、かつ nogo / unresolved が生じなければ C₂₂ が存在する)。
本 packet は「条件」の lane 表を v2 で固定するのみ。∎

**(RC2-7) 出力契約**: `route_closure-v2`(§8.32 [R5-01] の型)の各 field
:= (入力型 base_context-v2.1(ptn22_countersequence-v1.2 + checked_same_
metadata)の検証 ref, lane 表 (RC2-2)(L1-v2
–L28、廃番・空 lane 込み)と terminal 割当、L21-v2 の tag 一覧, absorb_via_
t3a0-v1.2 / t3_gate-v1.2 / window_identity-v1 / checked_pair_identity-v2 の
定義 ref, node 排他・網羅 evidence (RC2-1), 矛盾導出 ref (RC2-3), nogo_to_
detected-v1 定義 ref, deep_flat 組立 identity check ref (RC2-5), 条件付き
閉包 statement (RC2-6) — open lane: t3c_handoff-v1.1(T3c)、t3b_handoff
(T3b)、t2cov_handoff(T2c-ov)、ROUTING-PENDING(ROUTE-PROD)、C0-
INCONSISTENT, checked_same_provenance)。remez_ready-v1.2 の「全 route
closure ref」はこの record を指す(一方向)。

**scope(非主張)**: C₂₂ の存在、T3b・T3c・T2c-ov の本体、ROUTE-PROD、
c₀ 座標同一性、L5/L6/L16/L17 の到達可能性、有効定数、人間による査読は
未実施。

**受理記録**: luna fixed-SHA `71f541555233e2595b5ca0220b4d54093517ca80`
(R-T3A6 R4、2026-09-03)。R1–R3 の blocking 計 7 件(L21-v2 の補集合定義・
merge-only の lower_rank_exact・sequence-level の degeneracy metadata と
base_context-v2.1・LR-EXIT の表現統一・C0-INCONSISTENT の lane 割当・
checked_same_metadata の (RC2-5) への伝播)を解消。R4 の non-blocking:
route_context-v2.1 の variant 名は一部 *-v2 のままなので「base のみ v2.1
に置換」の説明を将来の consumer でも維持する — **受理後注記、本文は
不変**。これで consult #21 の 4 packet(T2a-rd・T2b-iii・T3a-5・T3a-6)が
すべて受理され、**T3a(routing 層)は完了**。残る open lane は
t3c_handoff-v1.1(T3c)・t3b_handoff(T3b)・t2cov_handoff(T2c-ov)・
ROUTING-PENDING(ROUTE-PROD)・C0-INCONSISTENT(座標同一性)。
**主張の範囲**: 証明ドラフト・複数 LLM の fixed-SHA 査読+数値診断のみ・
人間による査読は未実施。

**§8.33 追記(2026-09-03 — consult #22、Sol `sol-consult22-t2cov.md`、
T2c-ov の設計と残工程)**: 設計記録(本文は不変):
- **Q1 T2c-ov の読み**: 契約上は (a) = PBK22 を停止させる no-go 検出器
  ((PS-9) detected | not_proven)であり、**contradiction lane ではない**。
  β_n = ‖J⁹_{ζ_n} f_n‖ → 0 は source 窓で defect が平坦になる方向 = ‖g‖_S
  を相対的に小さくして R_n を**上げる**方向で、違反 R_n ŝ_n⁹ → ∞ と同じ
  向き。(b)(矛盾で吸収)は、β_n と ŝ_n⁹‖f_n‖_W の相対 rate・carrier
  denominator の S/W 間 distortion・weak 極限 f_* が有限原子極限空間に
  属する保証(= consult #18 で撤回した full-span compactness)が無いので
  現資産では不 plausible。**よって (RC2-6) の「T2c-ov が各 handoff lane
  で矛盾を導けば」という読みは意味論的に不整合** — T2c-ov は L9/L13/
  L20/L27 を吸収しない。
- **Q2 (RC-4) との整合**: countersequence 起源の overflow から detected を
  生成することは、背理法の仮定を program-level counterexample に格上げ
  する循環(「偽なら反例列がある」の言い直し)なので禁止。正当な
  detected の source は現状 §8.23 (FL22-1) σ₀ = 0 の対角列(chart 内
  infimum = 0 から選んだ realized family)のみ。L9/L13/L20/L27 は
  `unresolved_head_overflow(COUNTERSEQUENCE_ORIGIN)` で止める。
- **Q3 packet 分割**: T2c-ov-1 OVERFLOW-SOURCE-SPEC(2–3R、型・source
  authority・provenance)と T2c-ov-2 OVERFLOW-RATIO-BRIDGE(4–7R、§4 行
  参照 — 主張禁止: β → 0 と PS-9 定数崩壊の同値、weak 極限の 4 原子
  limit span 所属、f_* = 0 / ord f_* > 9 だけでの no-go、countersequence
  からの detected、detected が C₂₂ の証明や lane absorption になること)。
- **Q4 ROUTE-PROD**: option (ii)(norm 極限による side 決定の versioned
  constructor)を推奨、3–4R。
- **Q5 C0-COORD**: 今やる(T3c は t3c_handoff-v1.1 しか消費せず L23 は
  自然消滅しない)、3–5R、等式ではなく可換な変換記録。
- **Q6 順序と見積**: T2c-ov-1/2(6–10R、最初の stop/go gate)→ C0-COORD
  (3–5R)→ ROUTE-PROD (ii)(3–4R)→ T3b(6–10R)→ T3c(4–7R)、合計
  22–36R(T2c-ov が閉じる場合)。**全 closure の単一最高リスク = T2c-ov の
  scaled-overflow regime**(wiring gap ではなく、full-span compactness の
  代替数学が未存在の可能性)。
- **裁定**: T2c-ov は (a) だが countersequence lane の contradiction として
  扱わない。realized-family と countersequence-origin を型で分離し、後者が
  閉じない限り C₂₂ への工程を進めない。
- **プログラムへの帰結(担当 Claude の読み、orange 裁定待ち)**: (RC-6)/
  (RC2-6) の条件付き閉包 statement は「T2c-ov が t2cov_handoff lane で
  矛盾を導く」ことを条件に含んでいたが、Sol #22 によりその条件は現資産で
  充足不能。**C₂₂ への経路は T2c-ov-2 が realized family と同じ rate 制御を
  countersequence にも与えられる場合にのみ開く**。T2c-ov-1 は標準 GO の
  範囲(型 packet)で起草する。T2c-ov-2 の stop/go は orange 判断。

**注記(2026-11-05 — SIGMA0 P7、本文は不変)**: L9/L13/L20/L27 は §8.46 (RU-1)
lane_emptiness-v1 により空 lane(番号・terminal 定義は保持): (N8)/(N8′) の
head_overflow 出口は §8.45 (FB-1)(FB-2) により全 context で構成不能、t3_gate-v1.2 の
t2cov_handoff は到達不能。(RC2-6) の閉包 statement は不変で、T2c-ov の条件は空虚に
充足、T3c・T3b・nogo・unresolved の条件は不変 — route_closure-v2.1(§8.46 (RU-2))。

**注記(2026-11-06 — T3a0-BOX-CORRECTION、本文は不変)**: lane 表(L1 / L10 / L21 の行)・directly_absorbed の adapter・terminal gate・
closure・remez_ready・face_approach_witness の現行版は §8.52 (BX-2)(BX-3) が正本。

**注記(2026-11-10 — P7-CONSUMER-CORRECTION、本文は不変)**: 上の注記(2026-11-05 — SIGMA0 P7)が引く lane_emptiness・
t3_gate・route_closure(と remez_ready)の現行版、§8.45 (FB-1)(FB-2) の現行の読みは §8.55 (PC-1)(PC-2)、§8.54 (PR-1)。

### 8.34 GC-5-T2c-ov-1 OVERFLOW-SOURCE-SPEC(overflow の source authority と型 — **accepted、luna fixed-SHA `7788dca` R-T2COV1 R4、4R**)

**目的**: consult #22 の第 1 packet。head_overflow(§8.21 (HA-4)、§8.31
head_overflow_candidate-v1.1)を消費する T2c-ov の **入力・出力型と source
authority** を固定する。**本 packet は不等式を一つも主張せず、detected を
一つも構成しない**。(RC-4) の規律(detected は realized family 上でのみ)
を overflow に適用し、realized-family 起源と countersequence 起源を
**constructor で分離**する。§8.21/§8.23/§8.29/§8.32/§8.33 本文は不変。

**(OV-0) 契約の読み(consult #22 Q1/Q2 の型化)**: T2c-ov は (PS-9) の
no-go 検出器(detected | not_proven)であって contradiction lane ではない。
countersequence 起源の overflow から detected を生成することは (RC-4) の
「countersequence の要素は (PS-7) の仮定から抽出された列であって実現
witness ではない」により禁止(仮定の言い直しによる循環)。本 packet は
この禁止を**本 packet が登録する producer の型で強制**する [R-T2COV1
R1-01]: §8.16 (PS-9) の nogo.detected(evidence ref) と §8.29 (RC-4) の
nogo_to_detected-v1 は accepted で不変であり、本 packet はそれらを変更
しない。本 packet が固定するのは **t2cov_handoff record から nogo へ至る
唯一の producer(t2cov_discharge-v1、(OV-4))の入力型**であり、その入力
overflow_detected-v1((OV-3))は realized_input((OV-2))からしか構成でき
ない。ps9_evidence 単独や他 adapter から (PS-9) detected を構成すること
の禁止は (HA-4)/(RC-4)/(RS-4) の既存規律(「detected の勝手な生成禁止」)
に属し、本 packet は新たな大域的型排除を主張しない。

**(OV-1) source constructor**:
  `overflow_source-v1 :=
     realized_diagonal(fl22_1_record ref — §8.23 (FL22-1) σ₀(χ, c₀) = 0 枝の
       対角列 (θ^{(k)}_{n_k}, ζ^{(k)}_{n_k}) の record: chart χ・固定 c₀ の
       admissible pair 族 {(θ^{(k)}, ζ^{(k)})}_k の ref、各 k の threshold
       N^{(k)} 以降の添字選択 ref、各要素の t3_witness・window_contract・
       frame_input ref、β → 0 の record)
   | countersequence_lane(lane ∈ {L9, L13, L20, L27}(§8.33 (RC2-2)),
       cs_selector-v1 ref, route_context-v2.1 の当該 context ref
       (bounded_chart_context-v2 | vanishing_chart_context-v2), t2cov_handoff
       record ref(t3_gate-v1.2))`
**origin は constructor で分離する** [R-T2COV1 R1-03](R1 版の origin_check
— provenance chain の再帰的包含判定 — は既存の checked_same_provenance
から導出できない未定義概念なので撤回): realized_diagonal の唯一の引数型
fl22_1_record-v1((OV-5))は §8.23 (FL22-1) の admissible pair 族(実
config の θ 列・c₀ witness 付き)のみを入力に持ち、その型に
ptn22_countersequence-v1.x は現れない(§8.23 の型定義による分離)。
countersequence_lane の唯一の引数型は t2cov_handoff record(§8.32 t3_gate-
v1.2 — countersequence routing の terminal)。よって source の系統は
constructor tag で決まり、chain 検査は不要。排他は constructor 分離。
網羅: head_overflow_candidate の **constructor** は §8.21 (HA-4)(v1)と
§8.31(v1.1)の 2 つ、その**構成箇所**は §8.23 (FL22-1) σ₀ = 0 枝(v1 —
realized diagonal)と §8.28 (DF-1)/§8.26 (N8)(N8′) routing 経由の overflow
枝(v1 | v1.1 — countersequence lane)の 2 系統のみ(accepted 本文に第三の
構成箇所は無い — luna R-T2COV1 R1 確認)。

**(OV-2) 入力バンドル(discriminated union — source と candidate の
variant を束縛 [R-T2COV1 R1-02])**:
  `overflow_input-v1 :=
     realized_input(realized_diagonal ref(fl22_1_record-v1),
       candidate := **fl22_1_record-v1.candidate と同一オブジェクト**
       (identity ref — §8.21 (HA-4) v1、frame_input-v2.1),
       common_fields(下記), checked_same_provenance)
   | countersequence_input(countersequence_lane ref,
       candidate := **countersequence_lane.t2cov_handoff record の
       positional payload(§8.32 t3_gate-v1.2 の t2cov_handoff(head_
       overflow_candidate-v1 | v1.1) の第 1 引数 — 以下 t2cov_handoff.
       candidate と書く)と同一オブジェクト**(identity ref — v1 | v1.1;
       countersequence_lane.t2cov_handoff ref と本 field の親 record の
       同一性も identity check),
       common_fields(下記), checked_same_provenance)`、
  `common_fields := (raw pair 𝐁_n / reduced 𝐁̃_n ref(§8.16 (PS-1) の 2 層),
   window_contract ref((PS-4) — W_n, S_n, s_n, L_{C,n}),
   carrier_denominator ref(D_n(t) := max_i |B̂_{i,n}(t)| — 正規化 raw pair
     𝐁̂_n = 𝐁̃_n/‖𝐁̃_n‖_⊕ の成分絶対値の max; source は carrier_witness-v2 の
     geometric_view(§8.31)または (FL22-2) core record))`、
  checked_same_provenance := 全 ref(candidate の frame_input・ζ 列・
  common_fields)が同一 chart・同一 raw pair 列・同一 ζ 列・同一部分列から
  導出(§8.23 floor_input-v1 と同じ constructor)。candidate の identity
  binding により、realized_input に countersequence 側の候補を、
  countersequence_input に対角列の候補を差し込むことは型上不可能。
fail-closed: field 欠落 = 構成不能。

**(OV-3) 出力型**:
  `overflow_resolution-v1 :=
     overflow_detected-v1(input := **overflow_input-v1.realized_input**
       (型がこの variant に限定 — countersequence_input からは構成不能
       [R1-01][R1-02]), ps9_evidence(§8.16 (PS-9) nogo.detected の evidence
       型 — exponent > 9 bubble の族 witness | exponent 9 で定数 → 0 の列
       witness、§8.15 追記の判定基準と同一物; **構成は T2c-ov-2 の義務**、
       本 packet は型のみ))
   | unresolved_head_overflow(tag ∈ {COUNTERSEQUENCE_ORIGIN(source =
       countersequence_lane — 本 packet の時点では**この tag で必ず終端**)
       | RATE_MISSING(β_n = o(ŝ_n⁹‖f_n‖_W) 型の scaled-jet rate evidence
       欠落 — T2c-ov-2 の義務)| DENOMINATOR_CONTROL_MISSING(sup_W D_n /
       inf_S D_n = O(1) の evidence 欠落 — T2c-ov-2 の義務)
       | PROVENANCE_MISSING(checked_same_provenance 不成立)},
       source := overflow_source-v1 ref(lane / record からは常に構成可能),
       candidate ref(source に束縛された identity ref — (OV-2) と同じ),
       欠落 field の列挙)` [R-T2COV1 R1-04]
— unresolved_head_overflow は overflow_input-v1 全体を要求**しない**
(provenance 欠落時に input が構成不能でも unresolved record は source と
candidate から構成できる — fail-closed と整合)。
not_proven は (PS-9) の第三 variant にしない(§8.26 (RS-4) 同文 — PS-9 は
valid | nogo のまま)。unresolved_head_overflow は router の作業状態。

**(OV-4) terminal への接続(versioned)**:
  `unresolved_tag-v1.2 := unresolved_tag-v1.1(§8.32)| OVERFLOW-PENDING
   (overflow_resolution-v1.unresolved_head_overflow ref — 副 tag として
   その tag を保持)`、
  `unresolved-v1.2 := unresolved(not_proven-v1 | not_proven-v1.1 ref,
   unresolved_tag-v1.2)`[R2-01]、
  `not_proven-v1.1 := not_proven-v1(§8.26)の「発生 node」の型を (N1)–(N8)
   から (N1)–(N8) | (N8′) に拡張したもの(他 field 不変 — versioned、§8.26
   は (N8′) を fixed-chart lane の node として持つが not_proven-v1 の node
   型には含めていない)` [R-T2COV1 R2-01]、
  `to_not_proven(unresolved_head_overflow) := not_proven-v1.1(不足 field :=
   欠落 field の列挙(tag に対応), 発生 node := **lane_node(source.lane)**
   with lane_node(L9) = (N8′)、lane_node(L13) = lane_node(L20) =
   lane_node(L27) = (N8)(§8.33 (RC2-2) の lane 定義どおり — 明示表),
   cs_selector := source.cs_selector ref, lane := source.lane)`(4 field を
   供給 — source = countersequence_lane の場合のみ構成可能; realized_input
   側の unresolved は t3_gate の外(§8.23 (FL22-1) の fail-closed 停止
   状態)に留まる)[R-T2COV1 R1-05][R2-01]、
  `t2cov_discharge-v1 := (t2cov_handoff record ref(t3_gate-v1.2),
   overflow_resolution-v1 with source = countersequence_lane,
   **identity check**: source.countersequence_lane.t2cov_handoff ≡ 第 1
   引数の t2cov_handoff record(同一オブジェクト)、かつ resolution の
   candidate ref ≡ その record の t2cov_handoff.candidate、かつ source.lane
   ≡ その record を生成した lane(§8.33 (RC2-2) の lane 割当 ref)— 不一致
   = constructor 不成立 [R-T2COV1 R3-01]) ↦
   unresolved_head_overflow → unresolved-v1.2(to_not_proven の出力,
   OVERFLOW-PENDING)` — **overflow_detected-v1 は countersequence_input から
   構成不能なので、t2cov_discharge-v1 に nogo 分岐は存在しない**(型の
   事実)。realized_input 起源の overflow_detected-v1 から (PS-9) nogo.
   detected(evidence ref)への写像は T2c-ov-2 が (RC-4) の realized_family
   evidence(fl22_1_record-v1 がそれを供給する)と共に登録する — 本 packet
   は登録しない、
  `t3_gate-v1.3 := t3_gate-v1.2 の unresolved を unresolved-v1.2 に置換した
   もの(他 constructor 不変)`。
**帰結(型の事実、主張ではない)**: countersequence lane L9/L13/L20/L27 の
t2cov_handoff は本 packet の下で **必ず unresolved-v1.2(OVERFLOW-PENDING /
COUNTERSEQUENCE_ORIGIN)に落ちる**(t2cov_discharge-v1 の出力型が
unresolved-v1.2 のみ、candidate の identity binding により realized_input
への差し替えが型上不可能 [R1-02]、かつ handoff / candidate / lane の
identity check により別 lane の resolution の誤接続が型上不可能
[R3-01])。§8.33 (RC2-6) の条件付き閉包 statement
は「T2c-ov が各 handoff lane で矛盾を導けば」を条件に含むが、T2c-ov は
矛盾を導く packet ではない(OV-0)ので、**この条件は T2c-ov では充足され
ない** — L9/L13/L20/L27 は構造的 open lane として (RC2-6) の open lane
一覧(t2cov_handoff(T2c-ov))に既に含まれており、本 packet はその open を
tag で可視化するのみ。C₂₂ への経路がこれらの lane で開くのは、T2c-ov-2
が realized family 上で証明する rate / denominator 制御を countersequence
にも与える versioned 拡張が受理された場合のみ(非主張)。

**(OV-5) realized_diagonal の受け口**: §8.23 (FL22-1) σ₀ = 0 枝は「head_
overflow_candidate を χ 内で構成、T2c-ov へ送付」で停止する。その候補は
(HA-4) v1(frame_input-v2.1)なので overflow_input-v1 は v1 | v1.1 の両方を
受ける(field は同名、frame_input の version のみ差)。(FL22-1) の対角列
record を fl22_1_record として参照する型は本 packet が登録する:
  `fl22_1_record-v1 := (chart χ ref, c₀ 固定値 ref, admissible pair 族
   {(θ^{(k)}, ζ^{(k)})}_{k ∈ ℕ} ref, 各 k の liminf_n β_n(θ^{(k)}, ζ^{(k)})
   < 1/k の evidence ref, threshold N^{(k)} ref((CC-3) の eventual K_χ(c₀)
   所属), 対角添字 n_k ≥ N^{(k)} かつ β_{n_k}(θ^{(k)}, ζ^{(k)}) < 1/k の
   選択 ref(k ごと), candidate := 対角列 (θ^{(k)}_{n_k}, ζ^{(k)}_{n_k})_k
   から (HA-4) で構成した head_overflow_candidate(v1)への identity ref
   (frame_input-v2.1 ref・ζ 列 ref・β → 0 record が上の選択 ref と同一
   オブジェクトを指す identity binding), checked_same_provenance)`
(§8.23 本文は不変 — 既存構成の型化のみ、前例 c0_witness-v1 の導出
constructor [R-T3S R4-01])。

**(OV-6) 出力契約**: overflow_source-v1、overflow_input-v1、overflow_
resolution-v1、unresolved_tag-v1.2 / unresolved-v1.2 / t3_gate-v1.3、
t2cov_discharge-v1、fl22_1_record-v1。T2c-ov-2 は overflow_input-v1
(source = realized_diagonal)を入力に、detected の ps9_evidence を構成する
不等式(§4 T2c-ov-2 行)を扱う。

**scope(非主張)**: 不等式(δ の exact 相殺、二窓比の比較、rate、
denominator 制御)、detected の構成、β → 0 と (PS-9) 定数崩壊の同値、
weak 極限の limit span 所属、f_* = 0 / ord f_* > 9 だけでの no-go、
countersequence 起源の detected、detected が C₂₂ の証明や lane absorption
になること、L9/L13/L20/L27 の閉鎖、有効定数、人間による査読は未実施。

**受理記録**: luna fixed-SHA `7788dcaa17b1b1421a04dc7b86aee89a2c9fb22d`
(R-T2COV1 R4、2026-09-03)。R1–R3 の blocking 計 7 件(型排除の範囲限定・
input の discriminated union と identity binding・origin_check の撤回・
unresolved の構成要件・to_not_proven と not_proven-v1.1・discharge の
identity check)を解消。luna R4 確認: L9/L13/L20/L27 は overflow_detected
に到達できず unresolved-v1.2 のみへ落ちる型構造。**主張の範囲**: 証明
ドラフト・複数 LLM の fixed-SHA 査読+数値診断のみ・人間による査読は
未実施。

**注記(2026-11-05 — SIGMA0 P7、本文は不変)**: overflow_source-v1 の 2 系統のうち
countersequence_lane は入力を持たない(L9/L13/L20/L27 空 — §8.46 (RU-1))、
realized_diagonal は候補の型(単一 compact 中心域)を満たす instance を持たない
(§8.46 (RU-3)(i); chart 水準の σ₀(χ, c₀) > 0 自体は (U_chart) 付き — (RU-3)(ii))。
本節の型・source authority・不変条件は不変。

### 8.35 GC-5-T2c-ov-2 OVERFLOW-RATIO-BRIDGE(条件付き橋と stop/go gate — **accepted、luna fixed-SHA `f1c7c3b` R-T2COV2 R3、3R — gate 判定 = not_proven**)

**目的**: consult #22 の第 2 packet(stop/go gate)。§8.34 overflow_input-v1.
realized_input を入力に、(PS-9) の「exponent 9 で定数が 0 へ落ちる列」
witness へ至る**比較不等式を証明**し、残る要件を **typed evidence に還元**
する。その上で「(FL22-1) の対角列(現資産)からその evidence が供給できる
か」を判定する — 結論は**供給できない**(下記 (OB-5))。本 packet は
detected を構成せず、C₂₂・lane absorption を主張しない。§8.16/§8.21/§8.23/
§8.34 本文は不変。

**記法**(§8.23 (FL22-3) の raw 座標): f_n := f_n^{raw}(‖f_n‖_ℱ = 1)、
𝐁̂_n = 𝐁̃_n/‖𝐁̃_n‖_⊕、**D_n(t) := max_i |B̂_{i,n}(t)|**、δ_n :=
‖B̃₁+B̃₂‖_ℱ/‖𝐁̃_n‖_⊕ > 0(exact QR は atlas が exit 済み)、恒等式
**g_n(t) = δ_n |f_n(t)| / D_n(t)**((FL22-3))。窓 (W_n, S_n, s_n, L_{C,n})
は window_contract((PS-4))、ŝ_n := s_n/L_{C,n} ∈ (0, 1/2]、R_n :=
‖g_n‖_{W_n}/‖g_n‖_{S_n}。(PS-9) の定数崩壊量は **1/(R_n ŝ_n⁹) =
‖g_n‖_S/(ŝ_n⁹‖g_n‖_W)**(→ 0 が exponent 9 の no-go 信号)。

**(OB-1) δ の厳密相殺と比較不等式**: D_n > 0 on W_n(下記 (OB-2) の
core 条件下)のとき、sup/inf の単調性のみから
  ‖g_n‖_W ≥ δ_n ‖f_n‖_W / sup_W D_n、‖g_n‖_S ≤ δ_n ‖f_n‖_S / inf_S D_n、
よって
  **1/(R_n ŝ_n⁹) ≤ (sup_W D_n / inf_S D_n) · ‖f_n‖_S / (ŝ_n⁹ ‖f_n‖_W)**
— δ_n は t に依らない共通因子として**厳密に相殺**((FL22-3) と同じ)✓。
(ここまでは f_n・D_n の性質を何も使わない。D_n > 0 on W_n の pointwise
成立は §8.3 の reduced pair(P̃₁, P̃₂ 互いに素、V_i の下界)から出る —
luna R-T2COV2 R1 注記; (OB-2) の core は**一様な**分母下界を与える。)

**(OB-2) 分母制御(core 上 — (FL22-2) から供給可能)**: realized_input の
family は χ 枝・固定 c₀ の admissible pair((FL22-1))なので、eventual
ρ ≤ r_{S,n} evidence を付ければ admissible_pair_ρ((FL22-2)(a))であり、
(FL22-2)(c) より **十分先で min_{W_core,n(ρ)} D_n ≥ m_C(χ, c₀, ρ)/2**、
上界は pointwise **D_n ≤ M_C = C_R**(RKHS)。よって
  `denominator_control-v1 := (ρ ref, admissible_pair_ρ evidence(eventual
   ρ ≤ r_{S,n}), **source_in_core** evidence(十分先で S_n ⊂ W_core,n(ρ) —
   (FL22-4) の core-interior 中心 field + s_n ≤ dist(ζ_n, ∂W_core,n(ρ))),
   K_D := 2M_C/m_C(χ, c₀, ρ))`
の下で **sup_W D_n / inf_S D_n ≤ K_D**(sup は W 全体で M_C、inf は S ⊂
core で m_C/2)✓ — O(1)。source_in_core を欠く pair(bubble / collar 域の
中心)は本 packet 非主張(T3 の hop 幾何と同じ境界)。

**(OB-3) 分子の Taylor–Cauchy 評価**: 中心整合 evidence
`center_in_source := |t_{c,n} − ζ_n| ≤ s_n/2`(⟹ ∀t ∈ S_n: |t − ζ_n| ≤ s_n)
と、固定半径 r > 0(compact 中心域 D̄(t₀, R_col) の r-近傍が compact —
(HA-3) の局所一様有界 sup_{D̄(ζ_n, r)} |f_n| ≤ C_K‖f_n‖_ℱ = C_K)の下で、
t ∈ S_n、s_n ≤ r/2 について Taylor 展開 f_n(t) = Σ_{k≤9} f_n^{(k)}(ζ_n)
(t − ζ_n)^k/k! + R_{10,n}(t):
  |Σ_{k≤9}| ≤ (max_{k≤9}|f_n^{(k)}(ζ_n)|) Σ_{k≤9} s_n^k/k! ≤ β_n e^{s_n} ≤
  e β_n(|f^{(k)}(ζ)| ≤ ‖J⁹_ζ f‖ = β_n — J⁹ の vector norm は ℓ²(§8.21
  (HA-1) は明記していないので本 packet で固定; max norm でも同じ不等式)、
  s_n ≤ 1)、
  |R_{10,n}(t)| ≤ C_K (s_n/r)^{10} / (1 − s_n/r) ≤ 2C_K (s_n/r)^{10}
  (Cauchy 評価: 円 |z − ζ_n| = r 上 |f_n| ≤ C_K)。
よって **‖f_n‖_S ≤ e β_n + 2C_K (s_n/r)^{10}**、(OB-1)(OB-2) と合わせて
  **1/(R_n ŝ_n⁹) ≤ K_D L_{C,n}⁹ [e β_n + 2C_K (s_n/r)^{10}] / (s_n⁹ ‖f_n‖_W)**
  = K_D e L_{C,n}⁹ · β_n/(s_n⁹ ‖f_n‖_W) + 2K_D C_K L_{C,n}⁹ r^{−10} ·
  s_n/‖f_n‖_W。
右辺 → 0 の**十分条件**(= 本 packet が要求する typed evidence):
  `rate_evidence-v1 := (**center_in_source** の ref(|t_{c,n} − ζ_n| ≤
   s_n/2 eventual), **scale_bound** の ref(s_n ≤ r/2 eventual、r は上の
   固定半径), window_mass: liminf_n ‖f_n‖_{W_n} ≥ w > 0 の ref,
   shrink: s_n → 0 の ref, jet_rate: β_n / s_n⁹ → 0 の ref)` [R-T2COV2
   R1-02](center_in_source と scale_bound は (OB-3) の適用条件そのもの —
   欠落 = 構成不能)
(L_{C,n} ≤ 1 なので L⁹ は上界 1 で吸収)。**β_n → 0 だけでは不十分**
(第 1 項は β_n/s_n⁹、第 2 項は s_n/‖f_n‖_W — s_n が 0 に落ちない family
では第 2 項が消えず、‖f_n‖_W の下界は ‖f_n‖_ℱ = 1 から出ない: 単位 Fock
norm の質量が W の外にあり得る)。

**(OB-4) 極限経由の代替経路(限界の明示)**: head_overflow の compact-open
極限 f_*((HA-3) と同じ論法で β_n → 0 ⟹ J⁹_{ζ_*} f_* = 0)は f_* ≡ 0 か
ord_{ζ_*} f_* ≥ 10。f_* ≢ 0 かつ (f_*, 𝐁̂_*) が χ 内の**実現 config の
defect / carrier**であれば、固定 config で s → 0 とする窓族が (PS-9) の
「exponent > 9 bubble の族 witness」を与える(ord ≥ 10 ⟹ ‖f_*‖_S ≍ s^{ord}、
‖f_*‖_S/(ŝ⁹‖f_*‖_W) ≍ s^{ord−9} → 0)。これに必要な
  `limit_realization-v1 := (f_* ≢ 0 の ref, (f_*, 𝐁̂_*) が χ の実現 config
   の (defect, carrier) 対であることの ref(= 4 原子極限 span 所属 —
   consult #18 で撤回した full-span compactness の代替), ord_{ζ_*} f_* ≥ 10
   の ref, **window_family**: 極限 config の cell 窓 W_* ∋ ζ_* と、同一
   中心 ζ_* の source 窓族 S_s := [ζ_* − s/2, ζ_* + s/2] ⊂ W_*(s → 0)が
   (PS-4) window_contract(zf_scope・we9 同一性込み)を各 s で満たす ref,
   **denominator_compat**: D_*(ζ_*) > 0 かつ D_* ≤ M_C の ref(carrier
   極限の ζ_* 非消滅 — (FL22-4) の Hurwitz 論法は vanish_flag = none かつ
   core-interior 中心を要求するので、その evidence を含む),
   **raw_identity** [R-T2COV2 R2-01]: 極限 pair の raw 和と f_* の同一性
   B̂_{1,*} + B̂_{2,*} = δ_* f_* with **δ_* := ‖B̂_{1,*} + B̂_{2,*}‖_ℱ > 0**
   の ref((FL22-3) の δ_n の極限版 — δ_n → 0 の可能性があるので δ_* > 0
   は**独立の要件**: δ_* = 0 なら和の極限は恒等零で f_* との同一性は
   成立せず、g_* は f_* から定義できない),
   **window_denominator** [R2-01]: W_* 上 pointwise D_* > 0(極限 reduced
   pair が実現 config のものなら §8.3 の互いに素な P̃_i と V_i の下界から
   — realized 所属 ref の帰結として要求)かつ W_* 内に 𝐁̂_* の共通零点が
   無い(あれば (PS-5) の projective 拡張 chart へ routing — 本 packet
   非主張)の ref — これにより ‖g_*‖_{W_*} は有限かつ非零)` [R-T2COV2
   R1-03][R2-01]
— g_* は (PS-1) の weighted ratio **g_* := |B̂_{1,*} + B̂_{2,*}| / D_* =
δ_*|f_*|/D_***(raw_identity により第 2 表示が成立)。window_family・
denominator_compat・window_denominator により二窓比 ‖g_*‖_{S_s}/(ŝ⁹
‖g_*‖_{W_*}) ≍ s^{ord−9} → 0 が (OB-1) と同じ比較で従う(δ_* は t に
依らず相殺; ord ≥ 10 の f_* だけでは g の witness にならない — 同一窓・
同一中心の scale 族・分母の両立・raw 和との同一性が必要)。この型は **accepted 資産に
存在しない**(§8.20 追記・§8.21 (HA-3) は weak /
compact-open 極限のみで span 所属を与えない — consult #22 Q1 の第 3 欠落
項目と同一)。

**(OB-5) gate 判定(現資産)**: (FL22-1) の対角列 record(§8.34 fl22_1_
record-v1)が供給するのは β_{n_k} < 1/k(rate なし)、各要素の window_
contract(s_n は pair 固有 — s_n → 0 も β_n/s_n⁹ → 0 も含意しない)、
weak 極限記録(span 所属なし)のみ。よって
  - denominator_control-v1: **型としては (FL22-2) から構成可能**((OB-2))
    だが、**現行の fl22_1_record-v1 は構成できない** [R-T2COV2 R1-01]:
    admissible_pair_ρ に必要な固定 ρ の eventual ρ ≤ r_{S,n} evidence も
    source_in_core(core threshold)も record に無い(record が持つのは
    K_χ(c₀) threshold のみ — §8.34 (OV-5))。
  - rate_evidence-v1: **構成不能**(center_in_source・scale_bound・jet_rate・
    shrink・window_mass のいずれも (FL22-1) は与えない)。
  - limit_realization-v1: **構成不能**((OB-4))。
  `overflow_bridge-v1 := bridged(overflow_input-v1.realized_input,
   denominator_control-v1, rate_evidence-v1(center_in_source・scale_bound
   込み)| limit_realization-v1(window_family・denominator_compat 込み))
   ↦ overflow_detected-v1(§8.34 — ps9_evidence := (OB-3) または (OB-4) の
   定数崩壊 / bubble witness、realized_family := fl22_1_record-v1)
   | not_proven(欠落 evidence の tag 集合)` [R1-02][R1-03]、
  `overflow_resolution-v1.1 := overflow_resolution-v1 の unresolved_head_
   overflow の tag union に LIMIT_REALIZATION_MISSING を追加し、tag を
   **集合**(複数同時)として持てるようにしたもの(他不変)`。
**結論(型の事実)**: 現行の fl22_1_record-v1 からの realized_input は
例外なく unresolved_head_overflow({DENOMINATOR_CONTROL_MISSING, RATE_
MISSING, LIMIT_REALIZATION_MISSING})に落ちる [R1-01]。**T2c-ov-2 は
not_proven で終了**(Sol #22 の stop/go 規約)。

**(OB-6) (PS-9) への写像(evidence が供給された場合のみ)**:
  `overflow_to_nogo-v1 := (overflow_detected-v1, (RC-4) の realized_family
   evidence := fl22_1_record-v1 の各要素の t3_witness・window_contract・
   raw/reduced pair ref, 判定量 evidence := (OB-3)/(OB-4) の定数崩壊列,
   checked_same_cell) → (PS-9) nogo.detected(evidence ref)`
— (RC-4) の nogo_to_detected-v1 と同形(source が face の nogo ではなく
overflow である点のみ差)。本 packet では入力が構成不能なので**適用例は
ない**。

**(OB-7) stop/go の判断材料(担当 Claude の読み — 裁定は orange)**:
denominator_control-v1 は fl22_1_record-v1 に ρ threshold と source_in_core
の field を追加する versioned 拡張(fl22_1_record-v1.1 — (FL22-1) の対角
選択を core-interior 中心の pair に限る)で供給できる見込み(非主張、
1–2R 規模)。それに加えて残る obligation は 2 つのうち**いずれか一方**で
足りる: (α) rate_evidence
— (FL22-1) の対角列の**選び方を変える**(β_{n_k} < 1/k ではなく β_{n_k}
< s_{n_k}⁹/k、かつ s_{n_k} → 0 と window_mass を保証する選択 — σ₀ = 0 の
定義(inf-liminf)から出るかは未検討・非主張)、(β) limit_realization —
consult #18 で撤回した full-span compactness の代替(§8.20 追記の「正道」
= J⁹-relative confluent secant compactification、規模大)。(α) が安価だが
「σ₀ = 0 ⟹ rate 付き対角列」は別の主張であり、成立しない可能性がある
(β_n が s_n に比べて遅く 0 に落ちる pair 族)。

**scope(非主張)**: detected の構成、C₂₂、L9/L13/L20/L27 の閉鎖、(α)(β)
の成立、f_* の span 所属、有効定数、人間による査読は未実施。

**受理記録**: luna fixed-SHA `f1c7c3bb810626a9068e4870f17fdeb0d286fc52`
(R-T2COV2 R3、2026-09-03)。R1–R2 の blocking 計 4 件(denominator evidence
の欠落を gate 判定に反映・center/scale 条件の型束縛・limit_realization の
window family と分母両立・δ_* と raw 和の同一性)を解消。luna R3 確認:
(OB-1)–(OB-4) の不等式の向き・定数・Taylor 剰余評価は整合、現行
fl22_1_record-v1 からは not_proven、detected / C₂₂ / lane absorption は
生成・主張なし。**gate の結論**: consult #22 の stop/go 規約により
**C₂₂ への工程はここで停止**し、(OB-7) の選択肢((α) rate 付き対角列 /
(β) limit realization / fl22_1_record-v1.1)の採否は orange の裁定。
**主張の範囲**: 証明ドラフト・複数 LLM の fixed-SHA 査読+数値診断のみ・
人間による査読は未実施。

**§8.35 追記(2026-09-03 — consult #23、Sol `sol-consult23-alpha.md`、
(α) の設計)**: orange の裁定 (α)(rate 付き対角列 fl22_1_record-v1.1)に
対する Sol の判定(本文は不変):
- **Q1 σ₀′ 二択案(担当 Claude 提案: σ₀′ := inf liminf β_n/a_n、a_n :=
  ‖f_n‖_{W_n})は集合論的には sound だが採択不可**: σ₀ > 0 ⟹ σ₀′ ≥ σ₀/C_R
  だが逆は偽(a_n → 0、β_n = a_n で σ₀′ > 0 かつ β_n → 0)。σ₀′ = 0 だけでは
  (OB-3) の 2 項(β_n/(s_n⁹a_n) → 0 と s_n/a_n → 0)を同時に消せない
  (反例 a_k = e^{−k}、β_k/a_k = 1/k)。負枝に本当に必要な量は
  **β_n/(a_n·min(a_n, h_n)⁹) → 0**(h_n := 窓選択の許容幅; 無制約なら
  β_n/a_n¹⁰ → 0 相当)で、σ₀′ はこれより弱すぎる。また (FL22-3) の既存
  consumer(絶対床・head_good・非零極限・ν ≤ 9)は W 相対床では再利用
  できず、floor_witness / floor_certificate / violation_sequence / T3
  routing の versioned consumer と証明が必要。
- **Q2 構成可能性**: centered-subwindow constructor が証明済みなら center_
  in_source・scale_bound・shrink・jet_rate(s_k = k^{−1/18} で β_k/s_k⁹ ≤
  C_R k^{−1/2} → 0)は構成可能、**window_mass は構成不能**、かつ s_k/a_k → 0
  も出ない。denominator_control は admissible class を(固定 ρ・K_χ(c₀)
  threshold・core 非空・ζ_n の**量的余白** h_n := 2 dist(ζ_n, ℝ ∖
  W_core,n(ρ)) > 0、s_n ≤ h_n)で限定すれば threshold の同時充足は可能だが、
  h_n → 0 なら jet rate と競合。制限付き inf は subclass の二択に過ぎず、
  T3 全体へは coverage theorem(全 relevant lane が subclass に入るか
  bubble/collar/scale route へ排他的に送られる)が別途必要(c₀ → 0 の
  deep-flat lane は固定 (χ, c₀) の量化外)。
- **Q3 隠れた問題**: (1) s は PTN-22 の一様パラメータだが固定 witness の
  自由パラメータではない — (PS-4) は S を zf/we9/d10 と同一オブジェクトで
  束縛し、元の zf_witness は |S| = ρ/13; (2) 縮小窓の継承は plausible だが
  未登録(zf schema・collar 半径・d10 の t₀ = center(S′)・ℓ_ext・Taylor
  線分条件・we9 再導出・W ∖ collar(S′) の W_zf cover 貼り直しが必要 —
  identity reuse 不可); (3) threshold の有限交差は問題なし; (4) window
  contract は再構成物なので checked_same_provenance の再構成が必要;
  (5) **δ_n > 0 は不要ではない**(finite-n の f_n・g_n の定義に必須、
  δ_n = 0 は exact-QR exit); (6) a_n > 0・非空 W・vanish flag・raw/reduced
  identity も record に残す。
- **Q4 packet 構造と見積**: (α) は v1.1 一枚では閉じない。最低 5 packet:
  ① centered subwindow closure(3–5R)② scale-feasibility dichotomy(h_n
  込み、3–5R)③ realized diagonal + core producer(3–5R)④ positive branch
  consumers の versioned 再証明(4–7R)⑤ overflow bridge integration(2–4R)
  — 計 **15–26R**。負枝の detector だけなら短縮可だがそれは (FL22-1) の
  置換ではなく追加 detector。主張禁止: σ₀ と σ₀′ の同値、window_mass の
  導出、任意 s の既存 (PS-4) 適合、core membership からの source_in_core
  自動導出、(FL22-3) consumer の無変更再利用、δ_n > 0 の不要性、C₂₂ /
  PTN-22、countersequence 由来 detected、overflow lane の閉鎖、full-span
  compactness の代替。
- **Q5**: σ₀′ > 0 が全 chart で成立しても overflow は消えない(σ₀′ > 0 と
  β_n → 0 は両立 — a_n → 0 が同時に起きるだけ)。L9 は将来 W 相対床
  consumer で reroute の可能性、L13/L20/L27 は固定 (χ, c₀) の σ₀′ では
  覆えない。T2c-ov は vacuous にならない。
- **裁定**: (α) の優先順位には賛成、現行 σ₀′ 案は採択不可。次に固定すべき
  は fl22_1_record-v1.1 本体ではなく **(PS-4) の centered-subwindow closure
  と、許容窓幅 h_n まで含めた scale-feasibility lemma**。それが閉じるまで
  §8.35 の not_proven を維持。
- **担当 Claude の読み**: (α) の規模が 1–3R から 15–26R に変わった。
  ①②(6–10R)が feasibility を決めるので、着手するなら①②までで再評価
  するのが安価。**orange 裁定(2026-09-03)**: ①②まで着手して再評価。

**§8.35 注記(2026-09-11 — α1 R1 の帰結 [R-A1 R1-01]、本文は不変)**:
§8.36 (SW-2) により、(PS-4)-valid な source 窓 S は S ⊂ S_zf ⊂ collar(S_zf,
r_S) で W_core と交わらない。よって (OB-2) の `source_in_core` evidence は
**型上構成不能**であり、(OB-3) の `center_in_source` と (FL22-4) の
core-interior 中心も両立しない。gate 判定 not_proven は不変だが、分母
制御の欠落 evidence は「W_core 床 m_C」ではなく「collar(S_zf, r_S) 上の
床 m_zf」(consult #23 ③の義務 — 非主張)として読む。

**注記(2026-11-05 — SIGMA0 P7、本文は不変)**: overflow_bridge-v1 の入力
realized_input は居住しない(§8.46 (RU-3)(i) — (OB-3)(OB-4) 自身が単一 compact
中心域を仮定し、その下で対角列は β ≥ σ₀^𝒢(a, b, 0, T_diag + R_col) > 0)。(OB-5) の
not_proven 判定と 3 つの欠落 evidence の記録は**空虚な条件付き橋**として保持し
(§8.46 (RU-3)(i))、台帳上は critical path から外す(§8.46 (RU-6))。

### 8.36 GC-5-α1 SOURCE-WINDOW-CLOSURE((PS-4) source 窓の取り直し constructor — drafted、R1 適用済み(全面改稿)、査読対象 R-A1 R2)

**目的**: consult #23 の packet ①。§8.35 (OB-3) の rate evidence は source 窓
の中心・幅を要素ごとに選ぶ自由度を要する。R1 版(旧名 SUBWINDOW-
CLOSURE)は「(PS-4) の source 窓 = zf 窓 S_zf」と誤って同一視し、S_zf の
部分窓を新しい zf 窓として昇格させていた — §8.27 [R-T3A2 R2-02] は
source 窓 S_n(閉区間、長さ s_n)と zf 窓 S_zf(半開、長さ ρ/13)を**別
object** と明記しており(luna R-A1 R1-01)、R1 版の window_contract-v1.1 /
zf_witness-v1.1 / wzf_cover-v1.1 は**すべて撤回**する [R-A1 R1-01][R1-02]
[R1-03]。本 packet は、**同一の zf / d10 / we9 witness の下で source 窓を
取り直す constructor** を (PS-4) v1 型の instance として登録する(versioned
型を作らない)。不等式は主張しない。§8.5/§8.12/§8.13/§8.16/§8.17/§8.27/
§8.35 本文は不変。

**(SW-0) (PS-4) の読み(主張)**: window_contract の field は W(cell 窓、
|W| = L_C ≤ 1)、**S = [t_c − s/2, t_c + s/2] ⊂ W(閉区間、s ∈ (0, L_C/2] —
source 窓、契約ごとに選べるパラメータ)**、zf_scope(zf_witness — 半開
S_zf = [a_S, b_S)、|S_zf| = ρ/13、r_S; **collar(S_zf, r_S) := {w ∈ ℂ :
dist(w, S_zf) ≤ r_S}**(§8.5 (ZF-2) の「複素 collar」を集合として明示 —
luna R1 注記)、W_zf 被覆 witness = §8.17 (AT-3) wzf_cover record: W_reg :=
W ∖ (collar(S_zf, r_S) ∪ ⋃_{c ∈ C_atlas} U_c ∪ Σ) の零点自由性)、we9 同一性
(we9_witness-v1・d10_witness-v1 参照 — 両 witness の窓は S_zf、t₀ =
center(S_zf); 関係 flag ∈ {identical, contained, disjoint-forbidden} は
**source 窓 S と S_zf の関係**)、λ・ℓ_ext 整合 field(d10 の量 — S に
依らない)。flag の読み: **contained ⟺ S ⊂ S_zf**(閉 ⊂ 半開: a_S ≤ t_c −
s/2 かつ t_c + s/2 < b_S)、**identical ⟺ S = [a_S, b_S]**(S_zf の閉包、
s = ρ/13)、disjoint は禁止で、部分重なり・S ⊄ S_zf は flag に無いので
**構成不能**。§8.27 の「S_n と S_zf は別 object」はこの読みと整合する
(S_n は S_zf の部分閉区間として別 object; §8.27 は J_k との同一視も
撤回しているが本 packet は J_k を参照しない)。

**(SW-1) source_window constructor**:
  `source_window-v1(parent := window_contract ref, c′ ∈ ℝ, s′ > 0) ↦
   window_contract(W := parent.W, S′ := [c′ − s′/2, c′ + s′/2], s := s′,
   zf_scope := parent.zf_scope(同一 object ref — S_zf・r_S・wzf_cover 不変),
   we9 同一性 := (parent.we9_witness-v1 ref, parent.d10_witness-v1 ref,
   flag := contained), λ・ℓ_ext 整合 field := parent と同一 object,
   checked_same_provenance := parent と同一 cell・同一 raw pair・同一
   divisor_record; **検証条件**: (a) a_S ≤ c′ − s′/2 ∧ c′ + s′/2 < b_S
   (S′ ⊂ S_zf), (b) s′ ≤ L_C/2, (c) S′ ⊂ W)`
— 出力は **(PS-4) v1 型の instance**。**証明(型の充足)**: (PS-4) の各
field 条件のうち S に言及しないもの(zf_scope の invariants、we9/d10 の
内容、λ 換算)は親と同一 object を参照するので継承される; S に言及する
ものは (a)(b)(c) で直接検証する — (b) は (a) から s′ < ρ/13 ≤ L_C/13 で
自動、(c) は S_zf ⊂ J_k ⊂ W((ZF-3)(iii))から自動。**d10/we9 の再導出が
不要な根拠 [R-A1 R1-02]**: 両 witness は S_zf の量(collar(S_zf, r_S) 上の
|u′| ≤ M₁、sup_{S_zf}|u⁽¹⁰⁾|、t₀ = center(S_zf) での Taylor 線分 ⊂ S_zf、
ℓ_ext = min(r_S/2, 1/λ) ≤ r_S/2 < |S_zf|/2)であり、**S′ は zf 窓ではない**
ので s′ → 0 でも d10 の線分条件は S_zf 上でそのまま成立する(R1 版の
問題は S′ を新しい zf 窓と読んだことに起因)。**W_reg / W_core / collar
が不変な根拠 [R-A1 R1-03]**: これらは S_zf と atlas(U_c, Σ)のみの関数で
source 窓 S に依存しない((AT-3) の端点表は S を参照しない)。∎

**(SW-2) 帰結 — source 窓と core の排反(型の事実、副産物)**: (SW-0) の
flag 規約により valid な source 窓は S ⊂ [a_S, b_S] ⊂ collar(S_zf, r_S)。
一方 W_reg = W ∖ (collar ∪ ⋃U_c ∪ Σ) なので **W_reg ∩ collar(S_zf, r_S) =
∅**、かつ §8.23 (FL22-2)(a) の W_core,n(ρ) ⊂ W_reg,n。よって
  **任意の (PS-4)-valid な source 窓 S に対し S ∩ W_core,n(ρ) = ∅**。
帰結: (i) §8.35 (OB-2) の evidence `source_in_core`(S_n ⊂ W_core,n(ρ))は
**valid な contract では構成不能**(型の矛盾 — flag = identical でも
contained でも同じ); (ii) §8.35 (OB-3) の `center_in_source`(|t_c − ζ_n|
≤ s_n/2 ⟹ ζ_n ∈ S_n ⊂ S_zf)と §8.23 (FL22-4) の「core-interior 中心」
(ζ_n ∈ W_core,n(ρ))は**両立しない**(ζ_n は一方にしか居られない)。
**§8.35 への影響**(accepted 本文は不変 — 下記の注記で記録): gate 判定
not_proven(DENOMINATOR_CONTROL_MISSING を含む)は変わらないが、欠落
evidence の**型が変わる**: 分母制御 sup_W D_n / inf_S D_n = O(1) の inf は
S ⊂ collar(S_zf, r_S) 上で取る必要があり、(FL22-2) の W_core 床 m_C は
使えない。**代替の見込み(非主張)**: collar(S_zf, r_S) 上では reduced 零点
と V 零点が無い((ZF-3)(i)(ii))ので、t ∈ [a_S, b_S] に対し円板 D(t, r_S)
⊂ collar は zero-free — (FL22-2)(c) と同じ移動円板 Hurwitz 論法((CC-6b)
の raw strong 極限)で **collar 床 m_zf(χ, c₀, r_S) > 0** が出る見込み。
これは consult #23 ③「realized diagonal + core producer」の **core を
collar に読み替えた packet** の義務であり、本 packet は主張しない。

**(SW-3) consumer(主張の範囲)**: source_window-v1 の出力を読むのは
(α) の realized family 構成(§8.34 fl22_1_record-v1 の各要素の window_
contract を本 constructor で取り直した fl22_1_record-v1.1 — ②③の義務)と
§8.16 (PS-7) の量化(出力は (PS-4) v1 instance なので C₂₂ の量化域の内側
— **存在は非主張** [R-A1 R1-05])のみ。§8.26 (RS-1) / §8.29 / §8.33 の
countersequence 側の window_contract(同一窓 identity)は触らない — それは
countersequence 自身の contract であり本 constructor の対象外 [R-A1
R1-04]。(FL22-*)・T3 consumer の再証明は主張しない。

**(SW-4) ②への引き渡し**: ② は各要素 n で (c′_n, s′_n) を ζ_n から選ぶ。
必要条件: **ζ_n ∈ (a_{S,n}, b_{S,n})**(zf 窓の内部 — (HA-1) の中心域 D̄(t₀,
R_col) との交わりが非空であることの evidence 込み)、余白 **h_n := 2·min
(ζ_n − a_{S,n}, b_{S,n} − ζ_n) > 0**、s′_n ≤ h_n(かつ c′_n + s′_n/2 < b_{S,n}
の狭義)、c′_n := ζ_n(center_in_source を exact に充足)。h_n → 0 と
jet rate の競合(consult #23 Q2)は ② の主題。

**scope(非主張)**: C₂₂、collar 上の分母床 m_zf、ζ_n ∈ S_zf の保証、h_n の
rate、§8.35 (OB-2)(OB-3) の改訂、L9/L13/L20/L27 の閉鎖、人間による査読は
未実施。

**§8.36 追記(2026-10-22 — R-A1 R2 差し戻しと consult #24、Sol
`sol-consult24-ps4-window.md`、本文は不変)**:
- **R-A1 R2**(luna、SHA `4749d78`、REQUEST_CHANGES、blocking 3): (1) (SW-0)
  は既存 (PS-4) の読みとして未成立 — (PS-4) は zf_scope の保証域を S と
  書き、we9/d10 も「source 窓 S の同一 object 参照」、relation flag の意味は
  未定義; §8.27 の「別 object」から包含は導けない。(2) (SW-1) の出力は
  (PS-4) v1 instance でない — S を変えつつ zf/we9/d10/λ/ℓ_ext を同一参照
  するのは §8.16/§8.24 の同一 object 要件に反する。(3) W_core ⊂ W_reg は
  (FL22-2)(a) の ambient closure では未証明(正の collar 半径で救える)。
  non-blocking: S_zf ⊂ J_k ⊂ W は §8.5 からは確認できない(自動条件に
  しない)。**2 回とも (PS-4) の文面に阻まれた** = source 窓と zf 窓の関係
  が受理済み interface で未定義、という診断。
- **consult #24(Sol)の裁定 = REVISE**:
  - Q1: 読み A(S ⊊ closure(S_zf)、flag = contained)を推奨するが「v1 の
    唯一の読み」とは確定できず、**versioned な仕様選択**として (PS-4)-v1.1
    で採用する。B(S を W 内で自由)は固定 witness の下で窓を取り直せる
    ことを意味せず、source 上の保証の独立供給が要る。**担当 Claude 注**:
    §8.23 の consult #19 追記 (iv)(3805–3808 行)は「S は collar 内にあり
    自然な source 中心は通常 W_core 外」と記しており、読み A が受理済み
    設計の意図と整合する。
  - Q2: core 中心 vs source 窓の不一致は**実在**。T2c の矛盾ではなく二窓
    比較への接続不足で、consult #19 追記 (iv) の**既知 obligation**(jet 用
    中心 ζ_S と projective 用中心 ζ_P を分ける schema、または中心移送
    補題)。正枝 T3c は二中心 schema か定量的移送、負枝 α は (OB-3) の
    中心整合が必要で、中心を collar へ変えても小さい jet が保存される
    とは限らない。collar 床の補題は「r_{S,n} ≥ r_* > 0 eventual」と固定
    (χ, c₀) の raw carrier strong compactness を仮定すれば (FL22-2)(c) の
    移動円板 Hurwitz で成立見込み — head_good を要求しない carrier 入力
    契約が必要、閉 collar の境界までの床は非主張。
  - Q3: (PS-4)-v1.1 の設計 = source / zf_scope / jet_anchor の分離と flag
    の意味固定(§4 候補行に転記)。親 d10 の再利用は「親の Taylor 証明の
    保存」であって新中心の d10 ではない。**v1 instance の無条件埋め込み
    (全部 identical)は不可** — (AE-4) 型の読み依存・証拠依存 adapter が
    必要(近い前例は atlas_witness-v2、frame_input-v2 → v2.1 ではない)。
  - Q4: **正半径論法を確認**: t ∈ W_reg,n ⟹ dist(t, S_zf,n) > r_{S,n}、
    closure で ≥ r_{S,n}; x ∈ S_n ⊂ closure(S_zf,n) ⟹ dist = 0; よって
    S_n ∩ W_core,n(ρ) = ∅ かつ dist(S_n, W_core,n(ρ)) ≥ r_{S,n}(各 n・各
    ρ > 0; n 一様の正距離には inf_n r_{S,n} > 0 が別途必要)。R2 blocking 3
    の修正法として採用(v1.1 後の §8.36 改稿で適用)。
  - Q5: α の対角列に必要な evidence(実中心 ζ_n ∈ (a_{S,n}, b_{S,n}) かつ
    compact 中心域所属、余白 h_n > 0、t_c = ζ_n、s_n ≤ h_n、s_n ≤ r/2
    eventual、s_n → 0、β_n/s_n⁹ → 0、window mass、collar 床、provenance)。
    **(FL22-1) はこの制限付き対角列を保証しない**: σ_col := inf_{𝒜_col}
    liminf β_n ≥ σ₀ なので σ₀ = 0 ⟹ σ_col = 0 は出ない; β → 0 から余白と
    両立する rate も出ない(数列モデル a_n = 1、β_n = h_n = 1/n で
    β_n/s_n⁹ ≥ n⁸ — 実 Gaussian 族の反例ではない); overflow 中心の core /
    collar 所属は未証明で、core にあれば同中心の A 型 source は作れず、
    (ZF-2) の鳩の巣は指定中心 ζ_n を含む窓を選べない。
  - Q6: 順序 = (PS-4)-v1.1 spec(3–5R)→ α-1 constructor(1–2R)→
    scale-feasibility 条件付き(3–5R)→ collar 床(2–4R)= 9–16R。ただし
    「元の overflow がその仮定を満たす」は含まれず、中心選択 / coverage
    packet が別途必要で成功見積は置けない。主張禁止: v1 の唯一の読み、
    全 v1 instance の無条件埋め込み、σ₀ = 0 ⟹ σ_col = 0、β → 0 からの
    rate、Fock norm 1 からの window mass、各 n の正半径からの一様 collar
    床、core jet の collar 中心への無条件移送、C₂₂ / PTN-22 / detected /
    overflow lane 閉鎖。Sol は設計関与者なので後続 packet の独立 PASS には
    なれない(docs/review-cadence.md)。
  - **最終判定**: (PS-4) の source/anchor 混同は修復可能な仕様欠落。
    overflow bridge にはそれと別に「小さい jet を持つ実現列が許容 source
    中心と十分な余白を持つ」という実質的な数学的不足があり、配線修正では
    閉じない(α が不可能と証明されたわけでもない)。not_proven 維持。
- **担当 Claude の読み(orange 裁定待ち)**: (PS-4)-v1.1 は α と独立に
  価値がある(受理済み interface の欠落で、consult #19 (iv) の obligation
  も同じ場所)。②③④と中心選択 packet は、中心族の確保に見込みが立つまで
  凍結が筋。§8.36 の R2 修正は v1.1 受理後に行う(blocking 1・2 は v1.1
  なしでは直せない — 部分修正はしない)。

**注記(2026-11-05 — SIGMA0 P7、本文は不変; 本節は drafted)**: α(①–④)の目的
「rate 付き実現 overflow 列(fl22_1_record-v1.1)の構成」は、型付き候補(単一
compact 中心域)については対象を失う(§8.46 (RU-1)(RU-3)(i)); 全 countersequence
の coverage と中心非有界の残余ケースは未解決((RU-3)(ii)、§8.47)。状態は据え置き —
撤回・凍結継続の判断は orange(§8.46 (RU-6))。

### 8.37 GC-5-PS4-v1.1 WINDOW-ANCHOR-SPEC((PS-4) の source 窓と zf anchor の分離 — **accepted、R-PS4V11 R4 ACCEPT、fixed SHA `ee547d7`**)

**目的**: consult #24 Q3 の spec packet(orange GO 2026-10-22)。§8.16 (PS-4)
window_contract は zf 保証域を「S と collar(S, r_S)」と**契約の source 窓
と同じ文字 S** で書き、we9/d10 を「source 窓 S の同一オブジェクト参照」と
し、関係 flag {identical, contained, disjoint-forbidden} の意味を定義して
いない。一方 §8.5 (ZF-3) の窓 S_zf は半開・長さ ρ/13 の別 object であり
(§8.27 [R-T3A2 R2-02])、受理済み consumer は s を自由パラメータとして
扱う。本 packet は **versioned な仕様選択**(読み A — consult #24 Q1)と
して、source 窓・zf anchor・両者の関係を**別 field に分離した
window_contract-v1.1** を登録し、v1 からの読み依存 adapter と consumer
対応表を与える。**新しい解析評価は主張しない**((WA-5) の距離下限は
定義からの帰結 [R-PS4V11 R1 non-blocking])。§8.5/§8.12/§8.13/§8.16/§8.17/§8.23/§8.24/§8.27 本文は不変。

**(WA-0) 読みの確定(仕様選択であって v1 の解釈確定ではない)**:
v1 の文面は「S = zf 窓」(識別読み)とも「S ⊂ zf 窓」(包含読み)とも読め、
受理済み本文内に両方の痕跡がある(識別: (PS-4) の文字 S、§8.24 の同一
object 参照列挙; 包含: §8.27 の別 object 規約、§8.23 consult #19 追記 (iv)
「S は collar 内にあり」)。v1.1 は**包含読みを型で固定**し、識別読みは
包含の特別な場合(S = closure(S_zf))として吸収する。v1 instance が
どちらの読みで生成されたかは **instance ごとの evidence** で判定する
((WA-6) — 全 instance の無条件埋め込みは主張しない)。

**(WA-1) zf anchor**:
  `zf_anchor-v1 := (zf_witness ref(§8.5 (ZF-3): S_zf = [a_S, b_S) 半開、
   b_S − a_S = ρ/13、r_S ∈ (0, min(ρ/26, h_V)]、zeros_P̃₁ / zeros_P̃₂、
   invariants (i)(ii)(iii)),
   A := [a_S, b_S](S_zf の閉包 — 区間として exact),
   C_zf := {z ∈ ℂ : dist(z, A) ≤ r_S}(dist(z, S_zf) = dist(z, A) なので
   §8.5 (ZF-2) の「複素 collar」と同一集合 — 名称と集合の明示のみ、(ZF-3)
   の窓は変更しない),
   d10_witness-v1 ref(§8.12 — t₀ = center(S_zf)、ℓ_ext = min(r_S/2, 1/λ)、
   M₁、M₁₀、R̂(θ)、適用域 = 実軸上 t₀ 中心線分 ⊂ S_zf),
   we9_witness-v1 ref(§8.13),
   **checked_same_zf**: d10_witness-v1.zf_witness ref ≡ we9_witness-v1.
   d10_witness-v1.zf_witness ref ≡ 上の zf_witness ref(同一 object の
   identity check — 不成立 = 構成不能),
   λ(§8.6 (N-0) global λ)・ℓ_ext の整合 field(d10 と同一 object))`。
**anchor の保証域(型の事実、(ZF-3) の言い換え)**: C_zf 上で P̃₁P̃₂V₁V₂ ≠ 0
— z′ ∈ C_zf に対し A compact より ∃w ∈ A: |z′ − w| ≤ r_S、よって
dist(Re z′, S_zf) ≤ |Re z′ − w| ≤ r_S ≤ ρ/26 < ρ/13 なので z′ は (i) の
零点ではなく、(ii) は C_zf = collar そのもの。∎

**(WA-2) source 窓**:
  `source_window-v1 := (t_c ∈ ℝ, s > 0, S := [t_c − s/2, t_c + s/2](閉区間),
   checked_in_W: S ⊂ W の**直接検証**(端点比較 — J_k ⊂ W 等の間接条件で
   代替しない [luna R-A1 R2 non-blocking]),
   checked_scale: s ≤ L_C/2 の直接検証)`。

**(WA-3) 関係 constructor(flag の意味の固定)**:
  `window_relation-v1 :=
     identical(evidence: t_c − s/2 = a_S ∧ t_c + s/2 = b_S — **区間幾何と
       しての一致 S = A**; 閉区間 S と半開 S_zf の object identity ではない)
   | contained(evidence: a_S ≤ t_c − s/2 ∧ t_c + s/2 ≤ b_S ∧ (t_c − s/2 >
       a_S ∨ t_c + s/2 < b_S) — **S ⊊ A**、方向は source ⊂ anchor に固定)`
— **disjoint-forbidden は constructor を持たない**: S ⊄ A となる任意の
(S, anchor)(部分重複・外側配置・逆包含 A ⊊ S を含む)は v1.1 contract を
構成できない(fail-closed)。v1 の flag 名との対応: identical ↦ identical、
contained ↦ contained(方向固定)、disjoint-forbidden ↦ 構成不能。
§8.24 window_contract_r の face_relation_flag は**別の関係**(窓と face の
関係)であり、本 flag と同一視しない [R-PS4V11 R1 non-blocking]。

**(WA-4) window_contract-v1.1 と保証域の導出**:
  `window_contract-v1.1 := (W(cell 窓、|W| = L_C ≤ 1), source_window-v1,
   zf_anchor-v1, window_relation-v1,
   wzf_cover ref(§8.17 (AT-3) — W_reg := W ∖ (C_zf ∪ ⋃_{c ∈ C_atlas} U_c ∪
   Σ): **collar := C_zf は anchor の量で source 窓 S に依らない**(W・零点
   cluster・Σ・ρ には依存 — 「anchor のみに依存」ではない [R-PS4V11 R1
   non-blocking])),
   checked_same_provenance(zf_anchor・wzf_cover・source が同一 cell・同一
   raw pair・同一 divisor_record))`。
**保証域(型の事実)**: identical / contained のいずれでも S ⊂ A なので、
collar(S, r_S) := {z : dist(z, S) ≤ r_S} ⊂ C_zf(dist の集合単調性)。よって
v1 の「zf 保証域は S と collar(S, r_S)」は (WA-1) の C_zf 上の保証から
**導かれる**(v1 では文字の同一視で済ませていた箇所の明示)。**d10/we9 の
内容は anchor の量**(t₀ = center(S_zf)、Taylor 線分 ⊂ S_zf、ℓ_ext)で
source 窓 S に依らない — 本 packet は **S 中心での d10/we9 を主張しない**
(親の証明の保存のみ; ℓ_ext と s/2 の比較を要する consumer は別 adapter
— 非主張)。(PS-4) v1 の λ・ℓ_ext 整合 field は anchor に移る(同一 object)。

**(WA-5) 帰結 — source 窓と core の排反(定義からの直接の帰結 [consult #24
Q4])**: 任意の v1.1 contract、任意の n・ρ > 0 について、§8.17 の W_reg,n は
閉集合 C_zf,n を除くので t ∈ W_reg,n ⟹ dist(t, A_n) > r_{S,n}; §8.23
(FL22-2)(a) の W_core,n(ρ) = closure{t ∈ W_reg,n : …} は ambient closure
だが dist(·, A_n) は連続なので t ∈ W_core,n(ρ) ⟹ dist(t, A_n) ≥ r_{S,n};
一方 x ∈ S_n ⊂ A_n ⟹ dist(x, A_n) = 0。よって
  **S_n ∩ W_core,n(ρ) = ∅ かつ dist(S_n, W_core,n(ρ)) ≥ r_{S,n}**
(core が空でも成立)。n 一様の正距離には inf_n r_{S,n} > 0 が別途必要
(非主張)。§8.36 (SW-2) の R2 blocking 3 はこの論法で置換する(§8.36 の
改稿は v1.1 受理後)。∎
**帰結の記録 [R-PS4V11 R1-01]**: §8.35 (OB-2) denominator_control-v1 の
evidence `source_in_core`(S_n ⊂ W_core,n(ρ))、(OB-3) `center_in_source`
と (FL22-4) core-interior 中心の併用、(OB-4) window_family の core-
interior 条件は、**v1.1 のいかなる contract からも構成不能**(identical /
contained いずれでも S_n ∩ W_core,n(ρ) = ∅)。これは §8.36 追記(9/11)で
型上構成不能と記録済みの事実の v1.1 での再確認であり、§8.35 の gate
判定(not_proven)を変えない。§8.35 は **v1 型の not_proven record として
残し、v1.1 projection を登録しない**(到達不能な経路を v1.1 で再現しな
い)。collar 上の床(§8.36 追記・consult #24 Q2)が置換 consumer の候補
だが本 packet では非主張。

**(WA-6) v1 → v1.1 adapter(読み依存・証拠依存 — §8.30 (AE-4) 型)**:
  `to_v1_1(v1 instance, relation evidence) :=
     v1.S と closure(v1.zf_witness.S) の区間比較が一致 → window_contract-
       v1.1 with relation = identical
   | v1.S ⊊ closure(v1.zf_witness.S) の evidence → … relation = contained
   | いずれの evidence も構成できない(v1.S ⊄ closure(v1.zf_witness.S))
       → **像なし**(当該 instance は読み B の instance として v1 のまま
       残り、v1.1 を要求する consumer は消費不能 — fail-closed)`。
anchor 側: v1 の we9/d10 参照から zf_anchor-v1 を構成するには
checked_same_zf が必要(v1 instance の field から参照を辿って検査する —
**source 窓の同一 object 参照だけでは zf witness の同一性は保証されない**
ので、参照欠落・identity 不成立のいずれも**像なし** [R-PS4V11 R1 non-
blocking])。
**field 対応表 [R-PS4V11 R3-01]**(v1 の必須 field は §8.16 (PS-4) の 9 項:
(F1) W, L_C; (F2) S = [t_c − s/2, t_c + s/2], s; (F3) zf_scope.zf_witness;
(F4) zf_scope.W_zf 被覆 witness; (F5) we9_witness-v1 ref; (F6)
d10_witness-v1 ref; (F7) 関係 flag; (F8) λ; (F9) ℓ_ext 整合 field。§8.17
の合成規則により、完全な v1 contract = window_geometry((F1)(F2)(F3)(F5)
(F6)(F7)(F8)(F9))+ wzf_cover((F4))— 同一 object 参照):
| v1 field | to_v1_1(v1 → v1.1) | to_v1(v1.1 identical → v1) |
|---|---|---|
| (F1) W, L_C | contract の W, L_C(同一 object) | 同一 object |
| (F2) S, t_c, s | source_window-v1.(S, t_c, s)(同一値); checked_in_W / checked_scale は v1 の条件 S ⊂ W、s ≤ L_C/2 を直接検証して付与(条件は v1 で成立済み) | source_window-v1.(S, t_c, s)(identical evidence により S = A の区間) |
| (F3) zf_witness | zf_anchor-v1.zf_witness ref(同一 object); A、C_zf は zf_witness から再計算(派生量) | zf_anchor-v1.zf_witness ref(同一 object) |
| (F4) W_zf 被覆 witness | wzf_cover ref := v1 zf_scope の W_zf 被覆 witness(**同一 object** — §8.17 (AT-3) 出力そのもの) | zf_scope.W_zf 被覆 witness := wzf_cover ref(同一 object) |
| (F5)(F6) we9 / d10 refs | zf_anchor-v1 の refs(同一 object); checked_same_zf := refs の zf_witness identity 検査(不成立 = 像なし) | zf_anchor-v1 の refs(同一 object) |
| (F7) 関係 flag | window_relation-v1 := evidence から(identical / contained / 像なし) | identical(constructor から) |
| (F8)(F9) λ、ℓ_ext | zf_anchor-v1 の整合 field(同一 object) | 同一 object |
| — | checked_same_provenance := v1 instance が単一配置 θ_n の field から構成されていることの検査(v1 では配置に暗黙 — v1.1 で明示 field 化) | (v1 に対応 field なし — 落とす) |
**定義域**: to_v1_1 は**完全な v1 window_contract**((F4) を持つもの)に
限る — §8.17 の部分型 window_geometry((F4) 欠落)は像なし(v1.1 の部分
型は登録しない — 非主張)。**往復恒等 [R3-01]**: identical evidence を持つ
完全 v1 instance x に対し to_v1(to_v1_1(x)) = x(表の右列は左列の同一
object / 同一値を戻し、(F7) は evidence により identical)、v1.1 identical
instance y に対し to_v1_1(to_v1(y)) = y(派生量 A、C_zf と検査 field は
同じ object から同じ値・同じ結果で再構成される)— いずれも**表の field
ごとの同一性としての定義からの帰結**で、解析的主張ではない。
**逆向き adapter [R-PS4V11 R2-02]**: `to_v1` は上表右列(identical のみ)。
**contained instance には to_v1 を定義しない**(v1 の参照型を要求する
consumer — (PS-7)/(PS-9)、§8.34 — へは渡せない; (PS-7) 側の versioned
改訂までの fail-closed)。**主張しない
こと**: 全 v1 instance が像を持つこと; accepted packet 内の既存 instance
(§8.26 (RS-1) の countersequence 窓、§8.24 window_contract_r の親)の読み
の確定 — それらは v1.1 を流す場合にのみ、その時点で evidence 付きで変換
する(既存 countersequence の窓は差し替えない)。

**(WA-7) consumer 対応表(consult #24 Q3 を型で固定)**:
| consumer | v1.1 での扱い |
|---|---|
| §8.5 (ZF-3)、§8.12 D10、§8.13 WE9 | producer の数学は不変。zf_anchor-v1.checked_same_zf で anchor 結合を明示 |
| §8.17 (AT-3) wzf_cover / W_reg、§8.23 (FL22-2) W_core | collar の参照先を C_zf(anchor)に固定。source 窓の変更で再計算しない(S 非依存 — (WA-4)) |
| §8.16 (PS-7)/(PS-9) | 量化は v1 のまま。v1.1 instance への PTN-22 の適用は identical の場合に to_v1((WA-6) [R2-02] — identical instance のみ定義、v1 参照型を構成)経由でのみ; **contained instance への C₂₂ の適用は非主張**(量化域の拡張は (PS-7) 側の versioned 改訂 — 本 packet 外) |
| §8.24 window_contract_r(T3a0) | 継承群に zf_anchor / source / relation を対応させる window_contract_r-v1.1 は **T3a0 側の versioned 再型付け義務として登録のみ**(本 packet は構成も再証明もしない) |
| §8.26 (RS-1)、§8.29 absorb identity adapter、provenance 束 | 既存 countersequence の窓は差し替えない。v1.1 を流す場合のみ参照型を更新(非主張) |
| §8.25 (LF-0)、§8.27 (OS-1) 等の幾何のみの論証 | (W, S, s, L_C) の projection 後は同じ field・同じ論証(窓長非依存) — 置換不要 |
| §8.21 (HA-1) 中心域 D̄(t₀, R_col) [R1-02] | v1.1 では **t₀ := center(A)**(zf_anchor-v1 の中心 = §8.12 d10 の t₀ と同一 object)に固定。identical では v1 の t₀ と一致、contained では source 中心 t_c とは別(HA-1 は t_c を使わない)。(HA-1) の一様有界性は中心域が compact であれば同文で成立 |
| §8.32 base_context-v2、§8.33 route_closure-v2 / window_identity-v1 [R1-02] | **v1 専用**: 既存 countersequence の要素は v1 window_contract を保持し差し替えない((WA-6))。v1.1 の窓を持つ要素列を流すための base_context / route_closure / window_identity の versioned 再型付けは**義務として登録のみ**(本 packet は構成も lane 表の再証明もしない) |
| §8.34 common_fields.window_contract ref [R1-02][R2-01] | **v1 専用**: common_fields は (PS-4) v1 の window_contract **参照型**と provenance 検査(同一 chart・同一 raw pair 列・同一 ζ 列)を要求するので、(W, S, s, L_C) の値の projection では供給しない(R1 版の記述は撤回)。identical instance は to_v1((WA-6))で v1 参照を構成できるが、既存 countersequence 由来の候補列の窓は v1 のまま差し替えない。contained instance を持つ候補列のための common_fields / head_overflow_candidate の versioned 再型付けは**義務として登録のみ**(§8.32/§8.33 の行と同じ扱い — 本 packet は構成しない) |
| §8.35 (OB-2) source_in_core、(OB-3) center_in_source、(OB-4) window_family [R1-01] | **v1.1 から到達不能**((WA-5) 帰結の記録)。§8.35 は v1 型の not_proven record として残し、v1.1 projection を登録しない。collar 上の床は**新設 consumer の候補**(collar 床補題 — 非主張、consult #24 Q2) |
| §8.36 α-1(source 取り直し constructor) | window_contract-v1.1 上で再起草(別 packet、1–2R) |

**(WA-8) 出力契約**: zf_anchor-v1、source_window-v1、window_relation-v1、
window_contract-v1.1、to_v1_1、to_v1(identical のみ [R2-02])、(WA-5)。

**scope(非主張)**: C₂₂ / PTN-22、collar 床 m_zf、S 中心での d10/we9、
全 v1 instance の埋め込み、(PS-7) 量化域の拡張、window_contract_r-v1.1 の
構成、α の対角列・中心選択、有効定数、人間による査読は未実施。

**受理記録(R-PS4V11、luna gpt-6-luna xhigh、fixed-SHA、read-only)**:
R1 `b2cfb45` REQUEST_CHANGES(blocking 2: (WA-5) と §8.35 (OB-2) source_in_core
の両立不能が未記録 / consumer 表に HA-1・base_context-v2・route_closure-v2・
common_fields が欠落)→ R2 `782bb39` REQUEST_CHANGES(blocking 2: §8.34 は v1
参照型 + provenance 検査を要求するので値の projection では供給不可 / PS-7 行
の to_v1 が未定義)→ R3 `2a3dd5a` REQUEST_CHANGES(blocking 1: to_v1 の v1
必須 field 対応が不完全、往復恒等が未立証)→ **R4 `ee547d7` ACCEPT**(field
対応表 F1–F9 は §8.16 を網羅、F4 = wzf_cover の同一 object 参照は §8.17 の合成
規則と一致、往復は field ごとに成立、window_geometry 単体は像を持たないが
AT-3 経由の合成経路は塞がれていない、受理済み本文の変更なし、tests 31
passed)。非 blocking で反映した点: 「不等式は主張しない」→「新しい解析評価
は主張しない」、collar の依存先(W・零点 cluster・Σ・ρ)の明示、face_relation_
flag との区別、checked_same_zf identity 不成立 → 像なし。**主張の性格**:
証明ドラフト・複数 LLM の fixed-SHA 査読+数値診断のみ・人間による査読は
未実施。

### 8.38 GC-5-SIGMA0 HEAD-FLOOR(per-chart jet 床 σ₀ > 0 で head_overflow 枝を空にする — **consult #25 設計記録、packet 未起草**)

**consult #25(Sol gpt-6.1-sol high、2026-10-23、read-only、HEAD `2700bef`)の
記録** — 設計判断であって fixed-SHA 受理の代替ではない。問いは §9 CENTRE-
PROBE の結果を材料に「compact chart box で head_overflow 枝を空にする最安
の厳密経路」。Sol の裁定(要点、原文は C:/tmp/rf-review/sol-consult25-sigma0.md):

- **Q1(読みの確認)**: §8.21 (HA-1) の β_n は窓再スケールなしの Fock 正規化
  jet、中心域は閉円板、原子箱は §8.22 (CC-5) の K_{δ_ℱ²/2, C_B}(変換後の
  実箱)。同一座標・同一正規化の**全実 defect** について固定箱上で β ≥ σ > 0
  が証明されれば head_overflow は構成不能で、§8.33 の L9/L13/L20/L27 は空に
  なる。ただし欲しい床は**原子箱と中心域に依存し、係数下界 c₀ に依存しない**
  もの(固定 c₀ ごとの床では c₀ → 0 lane を消せない)。**修正点**: overflow
  専用の scaled-jet 問題は入力列が消えるので不要になるが、weighted 二窓比が
  0 へ行かないことは β の床だけから (OB-3) 経由では出ない((OB-3) は比の
  **上界**)— 分母・source 位置・中心接続を含む T3b/T3c は残る。「overflow
  lane を空にする」は正しく、「それだけで Remez まで閉じる」は誤り。
  CENTRE-PROBE の有限探索から「全閉 box の inf が正」「角で達成」までは確定
  しない — 候補値と診断。
- **Q2(経路)**: 推奨は **④ 非最小 15 階 ODE + 極限 Wronskian**。u_j = e^{q_j}、
  T_j := D − q_j′ とすると **L = T₄⁸ T₃⁴ T₂² T₁** が 4 原子すべてを消す(右から
  適用; T₁ 後の残原子の prefactor 次数 ≤ 1、T₂² 後 ≤ 3、T₃⁴ 後 ≤ 7、T₄⁸ で
  消去 — 原子間距離や Wronskian で**割らない**)。15 個の一次因子を三角形の
  一階系に書くと、箱 |A_j| ≤ a < 1、|B_j| ≤ b 上で解ベクトル Y は各放射線上
  ‖Y(re^{iθ})‖ ≤ ‖Y(0)‖ exp(ar²/2 + (b+1)r)、Y(0) は f^{(0)}(0)…f^{(14)}(0) の
  箱上有界係数による線形結合 ⟹ a < γ < 1 で ‖f‖_{ℱ_γ} ≤ C_{a,b,γ} ‖f‖_ℱ
  ⟹ §8.20 追記の compact embedding で**単位原子和族の強 compactness**。
  次に span の次元を部分列で r ≤ 4 に固定し Fock 正規直交基底 w_{1,n}…w_{r,n}
  を取ると、§3.1 と同じ計算で Wr(w_{1,n},…,w_{r,n}) = e^{Σ q_{j,n}} P_n(z)、
  deg P_n ≤ C(r,2); 強収束で導関数も局所一様収束するので次数上界は極限に
  残り、極限基底の独立性から極限 Wronskian ≢ 0 ⟹ §3.1 (W_c-4) の valuation
  identity で ord_ζ f_* ≤ D_W(r) ≤ 9 ⟹ 単位球の強閉包は compact で零関数を
  含まず、compact 中心域との積上で J⁹ は連続・非消滅 ⟹ **σ₀ > 0**。**必要
  なのは極限 Wronskian の制御であり、極限 span の全分類ではない**。他路線:
  ① weighted compactness + 衝突型分類(分類と次数予算の確定が余分)、② full
  J⁹-relative compactification(正当だが重い)、③ 最小 Wronskian ODE 正規化
  (§8.20 の pivot 交代が残る)。**訂正**: 2(m−1) は直線接近の予算であって
  一般の衝突予算ではない — ω³ = 1、u_{j,ε} = exp(ω^j ε z − ω^{2j} ε² z²/2) で
  Σ ω^j u_{j,ε} = (3/20) ε⁵ z⁵ + O(ε⁸)(三重衝突で次数 5; §8.19 直前の「deg ≤ 4
  撤回、≤ 5」と一致)。④ から得る安全な単一 cluster 予算は m = 1,2,3,4 で
  **0, 2, 5, 9**(sharp は非主張)。(3,1) は次数 5 と 0 で扱え §8.23 末尾の消去法
  で ord ≤ 7。§8.7 (6-iii) の regular 分類は QR 横断線形化の分類なので一般
  secant 境界へは転用不可。heat relation と pivot 交代は直線差分商による
  分類には実質的障害だが ④ は両者を避ける。probe は直線衝突の挙動を支持
  するが曲線接近の網羅性は検証していない。
- **Q3(受理済みの扱い)**: 撤回ではなく「別定理によりその入力が存在しなく
  なった」という変更。§8.21 の二択は正しいまま(対象族で head_good を保証
  する強化補題を追加)、§8.23 (FL22-1) は正枝確定(新しい床と既存 inf-liminf
  量の関係を明示)、§8.33 は L9/L13/L20/L27 を空性証明付きで更新(番号保持)、
  §8.34–8.35・T2c-ov は条件付き橋と not_proven 記録を保持し対象範囲では
  入力なしとして critical path から外す、§8.36 α は overflow 生成目的の後続
  作業が不要化、§8.37 v1.1 は維持(正枝の source/anchor 区別にも必要)。
  C0-COORD・ROUTE-PROD は独立に残る(carrier 側の係数同一性と one-sided
  routing は分子の床では解決しない)。T3b の縮小 scale・T3c の source/anchor
  接続も残る。
- **Q4(定数・因子)**: 固定箱で正なら極小でも C₂₂ の存在と両立(T3b の閾値・
  Taylor 半径は厳しく、T3c の比較定数は大きくなるが指数 9 は増えない)。
  ただし縮小・再正規化で箱が拡大し続ける場合は「各箱で正」と「列全体で
  一つの正定数」を区別する。P_i・V_i: §8.3 (F2²-1) の元の pair との exact
  identity が重要で、T2c の消費対象 f^raw = (B̃₁ + B̃₂)/‖B̃₁ + B̃₂‖_ℱ(§8.22
  (CC-6a)、共通多項式を除いた defect)は**自動的には純 Gaussian 4 原子 span に
  入らない**。候補の追加補題: 有界次数多項式で割った entire 商について正規化
  後の compactness と零位数上界を継承する補題(多項式を係数球面で正規化し
  零点を避けた円周で商を評価して Gaussian の二次成長率を保つ)— 独立 packet。
  **probe への訂正**: (a) β_min² = λ_min(JᴴJ, G) — A4 は平方根を取っている;
  (b) **A4/A5 の Gram は列係数を使う jet 行列に対して共役の向きが逆**(行に
  Fock 係数を並べた C なら G = C̄ Cᵀ); 角候補 1 点の 60 桁再計算は 6.0257e-7
  → 修正後 6.0661e-7。小ささは残るが**最小位置と全探索結果は再検証が必要**。
- **Q5(最大リスク)**: 純 4 原子 span に証明した床を reduced pair や一般 unit
  付き関数へ無条件適用すること。unit の局所有界性だけでは不十分(例: 小さい
  collar 上で V₁ = 1、V₂ = 1 + εz¹⁰ は非零有界だが差は 10 重零 — 実 F2 族の
  反例ではなく「unit の上下界だけでは必要な構造を表現できない」例)。最初に
  確認すべきは実 β の numerator が「純原子和」か「その多項式商」かという
  exact provenance。

**packet 案(Sol、review-cadence.md 準拠、round 見積は成功保証ではない)**:
| packet | 主張・契約 | 見積 |
|---|---|---|
| P0 | 実 defect の入力契約: 原子和 / 多項式商、座標、固定箱、中心域の同一性(provenance 監査) | 2–3R |
| P1 | T₄⁸T₃⁴T₂²T₁ の一括消去補題 | 1–2R |
| P2 | 単位原子和族の一様 ℱ_γ 有界性と compactness | 2–4R |
| P3 | 強極限 span の Wronskian 次数上界の保存 | 2–3R |
| P4 | 純原子族の全 compact 中心域での J⁹ 床 | 1–2R |
| P5 | (必要なら)有界次数多項式商への継承補題 | 3–5R |
| P6 | 実 β への床の接続(c₀ → 0 lane を含む量化の確認) | 1–2R |
| P7 | overflow lane 空性を消費する route 表・依存台帳の更新 | 2–4R |
純原子の数学 P1–P4 は 6–11R、実 programme への接続込みで 14–25R。P0 で
対象族が確定しない間は P5 以降の成功を見積に織り込まない。推奨順序
P0 → P1–P6 → P7 → C0-COORD → ROUTE-PROD → T3b → T3c(C0-COORD・ROUTE-PROD は
独立に進める価値あり; T3b 6–10R / T3c 4–7R の見積はこの床では短縮しない)。
Sol は設計の提案者なので後続の解析 packet には独立 review が必要(Sol が
行ったのは消去の有理数検算、具体例の Wronskian 次数検算、角候補 1 点の
60 桁 Gram 比較まで)。**未検証**: P0 の全 producer→consumer provenance 監査、
多項式商継承補題の完全証明、P1–P4 の fixed-SHA 独立査読、probe の修正後
再実行・Fock 切断誤差の保証・全域最適性、T3b/T3c の証明、C₂₂ の存在・
有効値。

**本節の状態**: 設計記録。orange GO(2026-10-23): P0 → P1–P4 まで、P0 後に
再評価。P0 は §8.39(受理 `f1252ea`)。**P0 後の再評価(orange 裁定 2026-11-05)**:
(a) — P1–P4 は純原子族(sigma0_family の D = 定数層)で述べ、P5 で商族へ持ち
上げる(根拠の正本は §8.40 (AN-5))。記号注記: 本節の T_j := D − q_j′ の D は微分
作用素であり、§8.39 の多項式因子 D とは別物。P1 以降は微分を ∂ と書く。

### 8.39 GC-5-SIGMA0-P0 INPUT-CONTRACT(実 defect の provenance 監査と σ₀ 定理の入力契約 — **accepted、R-P0 R4 ACCEPT、fixed SHA `f1252ea`**)

**目的**: consult #25 P0。σ₀ 定理(§8.38 経路 ④)の**入力対象を受理済み本文
から exact に確定**する — 「純 4 原子 Gaussian 和」か「その多項式商」か、
座標、固定箱、中心域、そして (HA-2)・floor_input・§8.35 が同一 object を
消費していることの identity chain。**型と provenance の記録のみ**: 不等式・
compactness・σ₀ > 0 は主張しない。受理済み本文(§8.3、§8.16、§8.21、§8.22、
§8.23、§8.28、§8.31、§8.35、§8.37、§8.10 (B3-1))は不変。

**(IC-0) 対象 object(受理済み定義の連結)**:
- §8.3 設定: F = B₁ + B₂、B_i は §8.2 の held cell cover 上の 2 つの pair
  block(GC-2 SPLIT4 の 2|2 pairing — 各 B_i は **2 原子の Gaussian 和**、
  zero-pruning 済み B_i ≢ 0)。よって **F は raw 4 原子和 F = Σ_{j=1}^{4} c_j
  e^{q_j}**(q_j = (A_j/2)t² + B_j t — §8.21 (HA-5) 規約)。
- §8.3 (F2²-1): cell 上で B_i = P_i(t)·V_i(t)·e^{r_i(t)}(F2 補題、K2p1 §2 —
  P_i は定数(D1/D2)または真正 deg ≤ 2 多項式(D3)で「P_i の零点 = B_i の
  零点」、V_i は cell 上の unit(|V_i| ∈ [0.84, 1.16] または [0.27, 3.5])、
  r_i 基準二次位相)。**読み [R-P0 R1-01][R2-01]**: F2 補題(K2p1 §2)の恒等式
  Φ = c₂e^{w}·(η(t) − w)·E(z(t))(E(z) = (e^z − 1)/z)は **entire 関数の exact
  恒等式**(K2p1 の規約: pair i の原子を c_{1,i}e^{q_{1,i}} + c_{2,i}e^{q_{2,i}}、
  η_i := q_{2,i} − q_{1,i}、B_i = e^{q_{1,i}}Φ_i)。これを**全平面分解**
  **B_i = Q_i·W_i·e^{q_{1,i}}** と書く [R-P0 R3-01](Q_i := c_{2,i}e^{w_i}(η_i − w_i)
  は deg ≤ 2 の多項式、W_i := E(z_i(t)) は entire で零点は z_i = 2πik、k ≠ 0 —
  cell 上では z_i(K) ⊂ B* で非零; 指数因子は**第 1 原子の** e^{q_{1,i}})。§8.3 (F2²-1) の
  **枝別因子 (P_i, V_i)** はこれとは**別の記号**: D1/D2 枝では P_i = 定数、
  V_i = 1 − e^{∓z_i}(全平面分解とは異なる分け方)、D3 枝では (P_i, V_i) =
  (Q_i, W_i)。**§8.3 (F2²-4) の D = gcd(P₁, P₂) は枝別因子 P_i から取る**
  (D1/D2 枝を含む cell では当該 P_i が定数なので D は定数)。「P_i の零点 =
  B_i の零点」は cell 上の零点の一致(K 上高々 2 個)であり、**P_i(よって D)
  の零点が cell 内にあるとは述べていない**(luna R1 の例: η₁ = at、η₂ = 2at、
  w_i = η_i(r)、r は cell 外、a = 1/r² — 両 pair を held に保ったまま D = t − r)。
- §8.3 (F2²-4): D := gcd(P₁, P₂)(モニック、deg D =: d_common ∈ {0, 1, 2}、
  cell 局所、非自明は D3–D3 cell のみ)、P_i = D·P̃_i(互いに素)、
  **F = D·F̃**、F̃ := P̃₁V₁e^{r₁} + P̃₂V₂e^{r₂}。
- §8.16 (PS-1): raw pair 𝐁 = (B₁, B₂)(未約分)と reduced pair 𝐁̃ = (B̃₁, B̃₂)、
  B̃_i = P̃_iV_ie^{r_i} = B_i/D の 2 層。
- §8.22 (CC-6a): **T2c が消費する defect は raw 版 f_n^{raw} := (B̃₁ + B̃₂)/
  ‖B̃₁ + B̃₂‖_ℱ**、raw 中心 ζ_n ∈ D̄(t₀, R_col)。gauge 後版との pointwise
  同一視はしない。
よって **f_n^{raw} = F̃_n/‖F̃_n‖_ℱ = (F_n/D_n)/‖F_n/D_n‖_ℱ**。F̃_n は entire
[R-P0 R1-01][R2-01]: D3–D3 cell では D_n | P_{i,n} = Q_{i,n} が多項式としての
exact な割り算で、B_{i,n}/D_n = (Q_{i,n}/D_n)·W_{i,n}·e^{q_{1,i,n}} は全平面
分解により **D_n の零点の位置に関わらず** entire [R3-01]; D1/D2 枝を含む cell では
D_n は定数で自明。F̃_n は ℱ に属し(F_n ∈ ℱ、多項式での割り算は成長位数を
上げない — 型の事実、評価は非主張)、‖f_n^{raw}‖_ℱ = 1。

**(IC-1) 判定 — 入力族は多項式商族**:
  `sigma0_family := { F/D : F = Σ_{j≤4} c_j e^{q_j}(raw 4 原子和、(IC-3) の
   閉 chart 箱)、D = d₀ + d₁t + d₂t²、**係数球面で正規化 ‖(d₀, d₁, d₂)‖₂ = 1**、
   D | P₁ かつ D | P₂(§8.3 の**枝別因子** P_i に対する多項式としての exact
   な割り算 — (F2²-4) の gcd D はその一例、よって F/D entire)、**D の零点の
   位置に制限なし** [R-P0 R1-01][R2-01] }`
(注 [R-P0 R2 non-blocking]: 「D | P₁ かつ D | P₂」は monic gcd より広い共通
因子も含むので、sigma0_family は T2c 消費対象の**上位族**。被覆には十分で、
σ₀ 定理は上位族で述べる — 等しい族は意図しない。)
((F2²-4) のモニック D とは非零 scalar 倍の違いで、f^{raw} の ℱ-正規化に吸収
される。係数球面 S⁵ ⊂ ℂ³ は compact; モニック表示では零点が遠方へ逃げる
列が係数非有界になるのに対し、球面正規化では**両方の零点が逃げれば**
d₂, d₁ → 0 すなわち D → 定数へ、**一方だけが逃げれば** d₂ → 0 で一次多項式へ
連続に接続する [R-P0 R2 non-blocking] — consult #25 Q4 の「多項式を係数球面
で正規化」と同じ方針。これは族の定義の注記であって compactness の主張では
ない。)
— **純 4 原子和はその d_common = 0 層(D = 定数、reduced = raw)**。d_common ∈ {1, 2} の層
(D3–D3 cell、§8.16 (PS-2) stratum_record の d₀ = ord_{t₀} D ≥ 1 を含む)は
受理済み本文に実在する(A.2a の予算 N = 9 − d₀ がそれを消費)ので、**σ₀ 定理
は sigma0_family 上で述べなければ T2c の消費 object を覆わない**。consult #25
の「P5(多項式商への継承補題)は必要なら」は**必要**に確定する(P0 の帰結 —
設計判断は orange、§8.38 の packet 表は不変)。

**(IC-2) 座標**: raw 座標(gauge unitary U_n は defect に適用しない — (CC-6a)
/(CC-6) の「空間座標の対応写像は定義しない」規約)。Fock 変数と窓変数は
同一の t(原子 e^{q_j(t)} は t の entire 関数、ℱ-norm と J⁹_ζ は t 平面上;
§8.16 (PS-4) の chart 座標 y = λ(t − t₀) は Remez 側の座標で、ℱ-norm・jet
には使わない — §8.21 (HA-1) の β_n は窓再スケールなし、consult #25 Q1 と
一致)。

**(IC-3) 固定箱**: 各原子の (A_j, B_j) は §8.10 (B3-1) の Fock 入力条件
**|A_j| ≤ 1 − δ_ℱ、|B_j| ≤ R_ℱ**(δ_ℱ > 0、R_ℱ は chart 定数 — FR の compact
class K_{δ,R})を満たす(§8.22 (CC-5) が「raw 標準箱 … (B3-1)/§8.9 追記の
standing 束縛」として参照する同一条件)。§8.28 (DF-0′) chart_stabilization-v1
により countersequence の部分列上で chart(よって δ_ℱ, R_ℱ)は固定; chart は
有限個(有限積)なので **per-chart の床は列一様の床を与える**(有限 min —
型の注記、値は非主張)。変換後箱 K_{δ_ℱ²/2, C_B}((CC-5))は gauge 後 frame の
箱であり、本 contract の対象(raw defect)には使わない。D の係数: (IC-1) の
球面正規化で compact(零点の位置には依らない — [R-P0 R1-01] で cell 直径に
よる有界性の記述を撤回)。

**(IC-4) 中心域**: ζ_n ∈ D̄(t₀, R_col)(§8.21 (HA-1); (CC-6a) の raw 中心)。
t₀ は v1 では window_geometry の t₀、v1.1 では zf_anchor-v1 の center(A)
(§8.37 (WA-7) HA-1 行 — d10 の t₀ と同一 object); R_col は chart 定数。閉円板
で compact。

**(IC-5) identity chain(同一 object の消費)**:
| consumer | f_n^{raw} への参照経路 |
|---|---|
| §8.21 (HA-1)(HA-2) head_outcome-v1 | (CC-6a) の系(raw 版で (HA-1)–(HA-3) 逐語成立)— T2c はこの raw 版のみ消費 |
| §8.23 floor_input-v1 / (FL22-1) | carrier_witness-v1.raw_restatement(検証 flag「T2c の全消費は raw 座標」)+ head_outcome-v1 ref + checked_same_provenance(同一 chart・同一 raw pair 列・同一 ζ 列・同一部分列) |
| §8.31 head_outcome-v1.1 / head_overflow_candidate-v1.1 | frame_input-v2.3(interior \| boundary)の raw pair 由来 — 同一 constructor |
| §8.35 (OB-1)–(OB-3) の numerator ‖f_n‖_S、β_n | common_fields.raw pair / reduced pair ref((PS-1) の 2 層)+ 同一 ζ 列 |
**σ₀ 定理の入力型(登録のみ)**:
  `sigma0_input-v1 := (frame_input-v2.3 ref(raw 4 原子の (A_j, B_j) と chart
   箱 ref — (IC-3)), divisor_record ref(§8.3 (F2²-4) — D、d_common), raw
   defect 定義 ref((CC-6a)), centre_domain ref(zf_anchor-v1.center(A) |
   window_geometry.t₀、R_col), checked_same_provenance(上表の全 consumer と
   同一 chart・同一 raw pair 列・同一 ζ 列))`
出力側の consumer(P6/P7 の義務、非主張): head_good の強化 witness
(good_witness-v1.1 に ε := σ₀(chart) を列一様に供給)。

**(IC-6) 多項式商構造が P1–P5 に課す証明課題(問いの列挙 — 成立は主張
しない [R-P0 R1-02])**:
(a) [P3/P4] D | F の下で、F̃ = F/D の各点 ζ での零位数を F の零位数で上から
抑えられるか(F 側の零位数上界を F̃ 側へ移す形で使えるか); (b) [P2] 三角
一階系の初期値 Y(0)(F の 0-jet、k ≤ 14)を、F̃ の 0-jet と球面正規化した D の
係数で制御できるか; (c) [P5] D の零点を避けた円周上での評価によって F̃ の
成長率を F から継承できるか(consult #25 Q4 の方針); (d) [P5/P2] ‖F̃‖_ℱ = 1
の正規化の下で (b)(c) を閉じられるか。各課題の成否・不等式・定数は当該
packet の義務であり、本 packet は何も主張しない。

**(IC-7) 出力契約**: sigma0_family、sigma0_input-v1、(IC-5) 表、(IC-6) 義務
一覧。**scope(非主張)**: σ₀ > 0、compactness、ODE 補題、(IC-6) の各評価、
有効定数、P_i・V_i の構造を使う議論、人間による査読は未実施。

**受理記録(R-P0、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `ef0dc12`
REQUEST_CHANGES(blocking 2: 「D の零点は cell 内」は (F2²-1) から出ない — 反例
η₁ = at、η₂ = 2at、w_i = η_i(r)、r は cell 外; (IC-6) が不等式を述べていた)→
R2 `c2ecbfd` REQUEST_CHANGES(blocking 1: F2 の全平面分解と §8.3 の枝別因子が
同じ記号 P_i, V_i で「D | P_i」が曖昧; non-blocking: 片方の零点だけ逃げる列、
上位族)→ R3 `90e0322` REQUEST_CHANGES(blocking 1: 指数因子 e^{q₂} は K2p1
規約 η = q₂ − q₁、B = e^{q₁}Φ と不一致)→ **R4 `f1252ea` ACCEPT**(全平面分解と
枝別因子の分離・D は枝別因子から・entire 性の場合分け・上位族と入力型の
整合・型と provenance のみで数学的主張なし・受理済み本文不変・tests 31
passed を確認)。**主張の性格**: 型と provenance の記録(証明ドラフト・複数
LLM の fixed-SHA 査読のみ・人間による査読は未実施)。

**注記(2026-11-06 — CONVENTION-NOTE、本文は不変)**: (IC-2)(IC-3)(IC-4) の座標規約の読みは §8.50 (CN-1)
(CN-3) を参照。

### 8.40 GC-5-SIGMA0-P1 ANNIHILATOR(4 原子一括消去作用素 L と三角一階系 — **accepted、R-P1 R3 ACCEPT、fixed SHA `d6b5284`**)

**目的**: consult #25 経路 ④(§8.38 Q2)の第 1 packet。orange 裁定 (a)(§4
SIGMA0 行、2026-11-05)により対象は **sigma0_family(§8.39 (IC-1))の D = 定数層
= 純 4 原子和**。主張は 1 つ: 明示的な monic 15 階線形微分作用素
L = T₄⁸T₃⁴T₂²T₁ が、閉 chart 箱(§8.39 (IC-3))上の**すべての**パラメータ点
(原子の一致を含む)で 4 原子を一括して消す。あわせて P2 が名前で消費する
L の構造(係数の次数と箱上有界性の型、三角一階系、jet との対応)を**定義**
として登録する。**非主張**: 評価(放射線評価・ℱ_γ 有界性)、compactness、
Wronskian、σ₀ > 0、商族への継承、有効定数。受理済み本文は不変。

**(AN-0) 設定と記号**:
- 変数は窓変数 t(§8.39 (IC-2): Fock 変数 = 窓変数、gauge unitary なし)。
  §8.38 Q2 の z は本節以降 t と読む。微分は **∂ := d/dt**(§8.38 状態行の注記
  — 記号 D は §8.39 の多項式因子に予約)。
- 原子 **u_j := e^{q_j}**、**q_j(t) := (A_j/2)t² + B_j t**(§8.21 (HA-5) 規約、
  定数項なし — 定数は係数 c_j に吸収)、j = 1, …, 4。パラメータは閉箱 (IC-3)
  **|A_j| ≤ a := 1 − δ_ℱ、|B_j| ≤ b := R_ℱ**。**原子の一致 q_j = q_k(j ≠ k)を
  許す**(genericity を仮定しない)。
- 対象 **F := Σ_{j=1}^{4} c_j u_j**、c_j ∈ ℂ 任意(0 を含む)。これは sigma0_family
  の D = 定数層そのもの(D の非零定数は ℱ-正規化に吸収)。
- **ℓ_j(t) := q_j′(t) = A_j t + B_j**(1 次多項式)、**T_j := ∂ − ℓ_j**(entire
  関数を entire 関数へ写す一階作用素)。
- ラベル付け: L は原子の番号付けに依存する(第 4 原子に重複度 8)。任意の
  固定した番号付けで以下は成立し、箱は番号付けに対称なので、P2 以降で箱
  のみに依存する定数は番号付けに依らない。本節は番号付けを 1 つ固定する。
- 基本恒等式(積の微分; p は任意の entire 関数、j, k 任意):
  **T_j(p·u_k) = (p′ + (ℓ_k − ℓ_j)·p)·u_k**  … (★)
  特に T_k(p·u_k) = p′·u_k、T_k u_k = 0。p が多項式なら p′ + (ℓ_k − ℓ_j)p も
  多項式で **deg ≤ deg p + 1**(ℓ_k = ℓ_j なら deg ≤ deg p − 1; deg 0 の p は
  0 になる)。

**(AN-1) 一括消去補題**: **L := T₄⁸ ∘ T₃⁴ ∘ T₂² ∘ T₁**(右から適用: まず T₁、
次に T₂ を 2 回、T₃ を 4 回、T₄ を 8 回)。閉箱上のすべてのパラメータ点で
  **L u_j = 0(j = 1, 2, 3, 4)**、
したがって線形性より **L F = 0** がすべての 4 原子和 F について成立する。
*証明*((★) による prefactor の次数簿記のみ): u_j に因子を右から順に適用し、
各段で u_j の prefactor 多項式 p の次数を追う。初期 p = 1(deg 0)。
- u₁: T₁ u₁ = 0((★) で p = 1、ℓ₁ − ℓ₁ = 0)。以後の因子は 0 を 0 に写す。
- u₂: T₁ 後 p = ℓ₂ − ℓ₁、deg ≤ 1。T₂(p u₂) = p′ u₂(deg ≤ 0)、T₂²(p u₂) =
  p″ u₂ = 0。
- u₃: T₁ 後 deg ≤ 1、T₂ 2 回で deg ≤ 3((★) の deg ≤ deg p + 1 を 2 回)、
  T₃⁴ で p⁽⁴⁾ u₃ = 0。
- u₄: T₁ 後 deg ≤ 1、T₂² 後 deg ≤ 3、T₃⁴ 後 deg ≤ 7、T₄⁸ で p⁽⁸⁾ u₄ = 0。
各段の次数 ≤ 1, ≤ 3, ≤ 7 は**上界**(一致があれば下がる: 例 A_j がすべて等しく
B_j が相異なら各段 deg 0)。重複度 (1, 2, 4, 8) は「その原子が自分の因子に
到達した時点の prefactor 次数上界 + 1」= (0+1, 1+1, 3+1, 7+1)。**原子間の差
ℓ_j − ℓ_k や Wronskian で割らない**ので、一致・退化を含む閉箱全体で逐語成立。∎

**(AN-2) L の係数構造**: **L = ∂¹⁵ + Σ_{k=0}^{14} a_k(t) ∂^k**(monic、階数 15)、
a_k ∈ ℂ[t]、**deg_t a_k ≤ 15 − k**、a_k の各 t-係数は (A_j, B_j)_{j≤4} の整数
係数多項式(普遍的 — 箱に依らない)。
*証明*: m 階の作用素 Σ_{k≤m} b_k ∂^k(b_m = 1、deg b_k ≤ m − k)に左から
(∂ − ℓ)(ℓ は 1 次)を合成すると、∂^k の係数は b_{k−1} + b_k′ − ℓ·b_k
(b_{−1} := 0、b_{m+1} := 0)で、各項の次数は ≤ (m + 1) − k、最高階係数は
b_m = 1 のまま。15 回の帰納。∎
*系(箱上有界性 — 型の注記、値は非主張)*: a_k の各 t-係数は閉箱(compact)上で
有界なので、箱のみに依存する M_k = M_k(a, b) で |a_k(t)| ≤ M_k(1 + |t|)^{15−k}。
*検算用恒等式*: **a₁₄ = −(ℓ₁ + 2ℓ₂ + 4ℓ₃ + 8ℓ₄)**(各因子の 1 次係数の和の
符号反転 — 帰納の k = m 段 b_{m−1} + b_m′ − ℓ b_m = b_{m−1} − ℓ から直ちに)。

**(AN-3) 三角一階系(定義 — P2 が消費)**: 因子列
  **(λ₀, …, λ₁₄) := (ℓ₁; ℓ₂, ℓ₂; ℓ₃, ℓ₃, ℓ₃, ℓ₃; ℓ₄, …, ℓ₄(8 個))**
とし、entire 関数 f に対し **y₀ := f、y_{m+1} := (∂ − λ_m) y_m**(m = 0, …, 14)
と定める。定義より y₁₅ = L f。**f ∈ ker L ならば** Y := (y₀, …, y₁₄)ᵀ は
  **Y′ = M(t) Y**、M(t)_{m,m} = λ_m(t)、M(t)_{m,m+1} = 1、他は 0
(15 × 15 上二重対角)を満たす(各行 y_m′ = λ_m y_m + y_{m+1}、最終行は
y₁₄′ = λ₁₄ y₁₄ + y₁₅ = λ₁₄ y₁₄)。
*jet との対応*: 帰納により **y_m = Σ_{i=0}^{m} r_{m,i}(t) f^{(i)}**、r_{m,m} = 1、
r_{m,i} ∈ ℂ[t]、deg_t r_{m,i} ≤ m − i、t-係数はパラメータの整数係数多項式
((AN-2) と同じ帰納: y_{m+1} = Σ_i (r_{m,i}′ + r_{m,i−1} − λ_m r_{m,i}) f^{(i)}、
r_{m,−1} := 0)。特に t = 0 で
  **Y(0) = R·J¹⁴_0 f**、J¹⁴_0 f := (f(0), f′(0), …, f^{(14)}(0))ᵀ、
  R := (r_{m,i}(0))_{0≤i≤m≤14} は単位下三角(対角 1)
で、R と R⁻¹ の成分はパラメータの多項式(単位下三角の逆行列の成分は元の
成分の多項式)、よって箱上有界(型の注記)。これが §8.38 Q2 の「Y(0) は
f^{(0)}(0)…f^{(14)}(0) の箱上有界係数による線形結合」の正本。**本節は M(t) の
評価(ノルム上界・放射線評価)を述べない**(P2 の義務)。

**(AN-4) 核(標準事実の引用 — 主張ではない)**: L は係数が多項式(entire)の
monic 線形 ODE なので、任意の初期 jet J¹⁴_0 ∈ ℂ¹⁵ に対し解が一意に存在し
ℂ 全体で entire(局所 Cauchy 存在・一意性 + 係数に特異点なし + ℂ 単連結に
よる解析接続; または線形 Picard 反復の全平面収束)。よって **ker L は entire
関数の 15 次元空間**、J¹⁴_0: ker L → ℂ¹⁵ は線形同型。(AN-1) より
**V := span{u₁, …, u₄} ⊂ ker L**(dim V ≤ 4; = 4 は q_j 相異のとき — §3.1
(W_c-3)(i)、本節では使わない)。

**(AN-5) 注記(非主張 — 裁定 (a) の根拠の正本; §4 SIGMA0 行・§8.38 状態行は
ここを参照する)**: 非定数多項式 D に対し **L は商原子 u_j/D を消さない**。
*理由(極の位数)[R-P1 R1-01]*: ρ を D の零点(重複度 μ ≥ 1; 非定数なので存在)
とすると u_j(ρ) = e^{q_j(ρ)} ≠ 0 より u_j/D は ρ に位数ちょうど μ の極を持つ。
∂ は極の位数を 1 上げる(Laurent 主要部 c(t − ρ)^{−ν}(c ≠ 0、ν ≥ 1)の微分の
主要部は −νc(t − ρ)^{−ν−1} ≠ 0)ので ∂^k(u_j/D) は ρ に位数ちょうど μ + k の
極、多項式 a_k を掛けても位数は増えない。よって (AN-2) の形
L(u_j/D) = ∂¹⁵(u_j/D) + Σ_{k≤14} a_k ∂^k(u_j/D) では第 1 項だけが位数 μ + 15
の極を持ち他は位数 ≤ μ + 14、したがって **L(u_j/D) は ρ に位数 μ + 15 の極を
持ち ≢ 0**。(第 1 因子だけの計算 (∂ − ℓ_j)(u_j/D) = −(D′/D²)·u_j ≠ 0 は後続
因子を含む L の非消去を導かないので根拠にしない。)F̃ = F/D が満たすのは
L(D·F̃) = 0(Leibniz で D とその導関数が係数に入る 15 階方程式)。ゆえに
P1–P4 は D = 定数層で述べ、商族 sigma0_family への継承は P5 の義務((IC-6))。

**(AN-6) 検算(診断 — 証明の根拠ではない)**: exact 有理数演算(sympy)で (★)
の prefactor 簿記を直接実行する script `C:/tmp/wigner-splat-sigma0p1-20261105/
check_p1_rational.py`(repo 外・非追跡、出力 `check_p1_rational.out`): 箱の例
(δ_ℱ = 1/10、R_ℱ = 3/2)内の乱択 5 点・一致配置 3 種(4 原子すべて一致 / 2 対
一致 / A 一致 B 相異)・箱の角で、全原子 L u_j = 0、generic な次数列 (−1),
(1, −1), (1, 3, −1), (1, 3, 7, −1)(−1 は零)、A 一致 B 相異で (0, 0, 0, −1)、
L の階数 15・monic・deg a_k ≤ 15 − k・a₁₄ 恒等式、L(u₁/D) ≢ 0(D = t − 1/3)
を確認。有限点での spot check であり記号的恒等式の証明ではない(記号版は
式膨張で未完走)。

**(AN-7) 出力契約**:
  `annihilator-v1 := (因子列 (λ₀, …, λ₁₄) の定義, L の係数次数表 deg a_k ≤
   15 − k と箱上有界性(型), 三角系 (M(t), Y, R) の定義, ker L の次元 15(標準
   事実), V ⊂ ker L)`
consumer: P2(放射線評価と ℱ_γ 有界性 — (AN-3) の M(t)・R を消費; §8.20 追記の
ℱ_γ は係数重み Σ|a_k|²k!γ^{−k} の登録形で用いる)、P3/P4(V ⊂ ker L と P2 の
compactness を消費)。**scope(非主張)**: 放射線評価、ℱ_γ 有界性、compactness、
Wronskian とその次数、σ₀ > 0、商族への継承、有効定数、P_i・V_i の構造を
使う議論、人間による査読は未実施。

**受理記録(R-P1、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `8b5b1c7` REQUEST_CHANGES(blocking 1: (AN-5) の商原子非消去の根拠が第 1 因子の計算のみで L 全体に届かず、§4 行と二重記載)→ R2 `6c6cf94` REQUEST_CHANGES(blocking 1: §4 SIGMA0 行に結論・根拠の要約が残存 — 正本一本化が未完)→ **R3 `d6b5284` ACCEPT**(luna の独立検算: (AN-1)(AN-2) を全パラメータ記号の次数帰納・係数帰納 + 有理数 5 点(全一致・二組一致を含む)で照合、次数上界は A_j = 1/2・B_j = 0 で到達(sharp)、(AN-3)(AN-4) 正確、(AN-5) の極の位数の議論は μ = 2 を含めて妥当、正本は (AN-5) のみ、受理済み本文不変、tests 31 passed)。 **主張の
性格**: 証明ドラフト(複数 LLM の fixed-SHA 査読 + 記号/有理数検算のみ・人間に
よる査読は未実施)。

### 8.41 GC-5-SIGMA0-P2 RADIAL-COMPACT(ker L の放射線評価・一様 ℱ_γ 有界性・強 compactness — **accepted、R-P2 R2 ACCEPT、fixed SHA `b1540e0`**)

**目的**: consult #25 経路 ④ の第 2 packet。P1(§8.40、受理 `d6b5284`)の
annihilator-v1 を消費し、**閉箱 Π 上の全パラメータについて ker L_π の単位球の
合併が ℱ で相対 compact** であることを示す(放射線評価 → Fock 係数評価 →
ℱ_γ 一様有界 → compact embedding)。純 4 原子和の族 V_π ⊂ ker L_π はその部分
集合として覆われる。極限が核に入ること、および一意性による ord ≤ 14 の注記
を含む。**非主張**: Wronskian とその次数、ord ≤ 9、J⁹ 床、σ₀ > 0、商族への
継承、定数の最適性(定数は存在と明示式のみ)。受理済み本文は不変。

**(RC-0) 記号と前提**: P1 (AN-0)–(AN-4) の t、∂、u_j、q_j、ℓ_j、a = 1 − δ_ℱ、
b = R_ℱ、L、(λ_m)、M(t)、Y、R、J¹⁴_0 をそのまま使う。パラメータ点
π := (A_j, B_j)_{j≤4} ∈ **Π := {|A_j| ≤ a, |B_j| ≤ b}**(閉箱、compact)、L = L_π、
R = R_π、V_π := span{u_j}。
- Fock 空間 ℱ: entire f = Σ_k f_k t^k に対し **‖f‖²_ℱ = Σ_k |f_k|² k!**(§8.20
  追記の登録形 ‖f‖²_γ = Σ|f_k|²k!γ^{−k} の γ = 1; §8.21 (HA-5) の可容性 |A| < 1
  と同じ正規化)。以下はこの係数形だけを使う。
- weighted Fock(§8.20 追記の登録形): 0 < γ ≤ 1 に対し **‖f‖²_γ := Σ_k |f_k|²
  k! γ^{−k}**、ℱ_γ := {f entire : ‖f‖_γ < ∞}。ℱ_1 = ℱ、γ ≤ 1 で ‖f‖_ℱ ≤ ‖f‖_γ。
- 係数評価の基本不等式(Cauchy–Schwarz): |f_k| ≤ ‖f‖_ℱ/√(k!)、特に
  **|f^{(i)}(0)| = i!·|f_i| ≤ √(i!)·‖f‖_ℱ**。導関数の局所一様評価: |t| ≤ ρ で
  **|f^{(i)}(t)| ≤ κ_i(ρ)·‖f‖_ℱ**、κ_i(ρ)² := Σ_{k≥i} k!·ρ^{2(k−i)}/((k−i)!)² < ∞
  (f^{(i)}(t) = Σ_{k≥i} f_k·k!/(k−i)!·t^{k−i} に |f_k|√(k!) と √(k!)ρ^{k−i}/(k−i)!
  で C–S; 隣接項比 (k+1)ρ²/(k+1−i)² → 0 で収束)。(B3-4) 末尾の RKHS 規約
  (微分評価汎関数の norm 連続性)の係数形。
- 定数: **C_J := (Σ_{i=0}^{14} i!)^{1/2}**(絶対定数)、**K_R := sup_{π∈Π} ‖R_π‖_op**
  (R_π の成分は π の多項式((AN-3))、Π compact ⟹ 有限; 対角 1 なので K_R ≥ 1)。

**(RC-1) 放射線評価**: π ∈ Π、f ∈ ker L_π、Y = (y₀, …, y₁₄)ᵀ((AN-3))。
(i) **‖M(t)‖_op ≤ a|t| + b + 1**: M(t) = diag(λ_m(t)) + S(S は上対角 shift、
‖S‖_op = 1)、|λ_m(t)| = |A t + B| ≤ a|t| + b(π ∈ Π)。
(ii) θ を固定し t = re^{iθ} に沿うと (d/dr)Y(re^{iθ}) = e^{iθ}·M(re^{iθ})·Y(re^{iθ})
((AN-3) Y′ = MY)。よって (d/dr)‖Y‖² = 2 Re⟨Y, e^{iθ}MY⟩ ≤ 2(ar + b + 1)‖Y‖²。
φ(r) := ‖Y(re^{iθ})‖²·exp(−ar² − 2(b+1)r) は φ′ ≤ 0 で非増加、したがって
  **‖Y(re^{iθ})‖ ≤ ‖Y(0)‖·exp(ar²/2 + (b+1)r)**(全 r ≥ 0、全 θ)。
(iii) |f(t)| = |y₀(t)| ≤ ‖Y(t)‖、‖Y(0)‖ = ‖R_π·J¹⁴_0 f‖ ≤ K_R‖J¹⁴_0 f‖ ≤
K_R·C_J·‖f‖_ℱ((RC-0) の |f^{(i)}(0)| ≤ √(i!)‖f‖_ℱ、i ≤ 14)。まとめて
  **|f(t)| ≤ K_R·C_J·‖f‖_ℱ·exp(a|t|²/2 + (b+1)|t|)**
  (全 t ∈ ℂ、全 π ∈ Π、全 f ∈ ker L_π)。 … (RC-1)
a < 1 がここで効く(一般の f ∈ ℱ には e^{|t|²/2} 成長までしか保証がない)。

**(RC-2) 係数評価と一様 ℱ_γ 有界性**: f ∈ ker L_π。Cauchy の係数評価(|t| = r)
と (RC-1) より、全 r > 0 で |f_k| ≤ r^{−k}·max_{|t|=r}|f| ≤ K_R C_J‖f‖_ℱ·r^{−k}
exp(ar²/2 + (b+1)r)。k ≥ 1 で r = r_k := √(k/a) を取ると r_k^{−2k}·exp(ar_k²) =
(a/k)^k·e^k、Stirling の上界 k! ≤ e√k·(k/e)^k(k ≥ 1)より
  |f_k|²·k!·γ^{−k} ≤ (K_R C_J)²‖f‖²_ℱ · e√k·(a/γ)^k·exp(2(b+1)√(k/a))。
k = 0 は |f₀|² ≤ ‖f‖²_ℱ ≤ (K_R C_J)²‖f‖²_ℱ(K_R C_J ≥ 1)。γ ∈ (a, 1] に対し
  **S(a, b, γ) := 1 + Σ_{k≥1} e√k·(a/γ)^k·exp(2(b+1)√(k/a)) < ∞**
(root test: 第 k 項の k 乗根 → a/γ < 1)。よって
  **‖f‖_γ ≤ C₂(a, b, γ)·‖f‖_ℱ、C₂ := K_R·C_J·S(a, b, γ)^{1/2}**
  (全 π ∈ Π、全 f ∈ ker L_π、全 γ ∈ (a, 1])。 … (RC-2)
定数の性格: C_J と S は明示式、K_R は存在(多項式の compact 上の sup)。
値の最適化は非主張(診断値は (RC-7))。

**(RC-3) compact embedding(§8.20 追記の登録「γ_s < γ_t で compact embedding」を
γ_s = γ、γ_t = 1 で証明付きで消費)**: 0 < γ < 1 のとき包含 ι: ℱ_γ → ℱ は
compact。*証明*: e_k := γ^{k/2}·t^k/√(k!) は ℱ_γ の正規直交基底(‖t^k‖²_γ =
k!γ^{−k})、ẽ_k := t^k/√(k!) は ℱ の正規直交基底、ι e_k = γ^{k/2}·ẽ_k。ι は
対角成分 γ^{k/2} → 0 の対角作用素で、N 次切断 ι_N(k ≤ N の成分のみ)との差は
‖ι − ι_N‖_op = γ^{(N+1)/2} → 0。有限階作用素の norm 極限なので compact。∎

**(RC-4) 強 compactness**: **𝒦 := ⋃_{π∈Π} {f ∈ ker L_π : ‖f‖_ℱ ≤ 1}** は ℱ で
相対 compact。*証明*: γ := (1 + a)/2 ∈ (a, 1) を固定。(RC-2) より
𝒦 ⊂ {f : ‖f‖_γ ≤ C₂(a, b, γ)}(ℱ_γ の有界集合)、(RC-3) よりその ℱ での像は
相対 compact。∎
*系(列の形)*: f_n ∈ ker L_{π_n}、‖f_n‖_ℱ = 1、π_n ∈ Π ならば、部分列で
**f_n → f_*(ℱ の norm 収束)、‖f_*‖_ℱ = 1、π_n → π_* ∈ Π**(Π compact; norm の
連続性)。特に単位 4 原子和 F_n ∈ V_{π_n} ⊂ ker L_{π_n}((AN-4))に適用できる。
これが §8.38 Q2 の「単位原子和族の強 compactness」(ker L 全体への拡張形)。

**(RC-5) 極限は核に入る**: (RC-4) の系の設定で **f_* ∈ ker L_{π_*}**。*証明*:
(RC-0) の κ_i(ρ) 評価を g := f_n − f_* に適用すると、|t| ≤ ρ 上で全 i ≤ 15 に
ついて f_n^{(i)} → f_*^{(i)} 一様、かつ sup_n sup_{|t|≤ρ}|f_n^{(i)}| ≤ κ_i(ρ)。
L_π の係数 a_k(t; π) は (t, π) の多項式((AN-2))なので a_k(·; π_n) → a_k(·; π_*)
が |t| ≤ ρ 上一様。よって |t| ≤ ρ 上一様に
  ‖L_{π_*}f_*‖_{∞,ρ} ≤ ‖L_{π_*}(f_* − f_n)‖_{∞,ρ} + ‖(L_{π_*} − L_{π_n})f_n‖_{∞,ρ} → 0
(L_{π_n}f_n = 0)。ρ 任意。∎(norm 収束からの局所一様収束 — §8.21 (HA-3) の
weak 版 compact-open 収束より強い形。)

**(RC-6) 注記(一意性による ord ≤ 14 — remark、鎖は消費しない)**: (RC-5) の
f_* は ker L_{π_*}∖{0}(‖f_*‖_ℱ = 1)。L_{π_*} は monic 15 階・多項式係数なので
任意の ζ ∈ ℂ で Cauchy 問題の一意性((AN-4))より J¹⁴_ζ f_* ≠ 0、すなわち
**ord_ζ f_* ≤ 14(全 ζ ∈ ℂ)**。これは評価なしに出る健全性の下界であって、
受理済みの鎖(§8.21 (HA-1) β_n = ‖J⁹_{ζ_n}f_n‖、§8.23 (FL22-1)、§8.18 の J⁹)
が消費するのは **9** であり、ord ≤ 9 には極限 span の Wronskian 次数保存(P3)
が必要。本 packet は J⁹ 床も J¹⁴ 床も主張しない。

**(RC-7) 検算(診断 — 証明の根拠ではない)**: `C:/tmp/wigner-splat-sigma0p1-
20261105/check_p2.py`(mpmath 40 桁; repo 外・非追跡、出力 `check_p2.out`)—
箱の例 a = 9/10、b = 3/2 の乱択 3 配置 × 乱択複素係数の 4 原子和 f について、
(RC-1)(i) の ‖M(t)‖_op ≤ a|t| + b + 1(乱択 20 点)、(RC-1)(ii) の放射線評価
(6 方向 × 5 半径; Y(t) は P1 (★) の prefactor 多項式で exact に構成; 左辺/右辺
の最大 0.61)、(RC-1)(iii) の点評価(Fock 係数は漸化式 (k+1)h_{k+1} = Bh_k +
Ah_{k−1} で N = 400 まで)を確認。`check_p2_jet.py` は Y(0) = R·J¹⁴_0 f を有理数
exact で確認(残差 0; check_p2.py 内の 40 桁版でも残差 ≤ 3e-35)。診断値: 3 配置の
‖R_π‖_op は 5.2e3〜5.9e4(K_R はその上限以上 — 定数は粗い)。有限点の spot check。

**(RC-8) 出力契約**:
  `radial_compact-v1 := (放射線評価 (RC-1): 定数 K_R·C_J と指数 a|t|²/2 +
   (b+1)|t|, ℱ_γ 一様有界 (RC-2): C₂(a, b, γ)、γ ∈ (a, 1], compact embedding
   (RC-3), 相対 compact 集合 𝒦 と列の系 (RC-4), 極限の核所属 (RC-5),
   remark (RC-6))`
consumer: P3(強収束列と極限 span — (RC-4)(RC-5))、P4(全 compact 中心域での
J⁹ 床 — (RC-4) と P3)、P5(商族への継承 — (RC-1)(RC-2) の定数形)。**scope
(非主張)**: Wronskian とその次数、ord ≤ 9、J⁹/J¹⁴ 床、σ₀ > 0、商族への継承、
定数の最適値、P_i・V_i の構造を使う議論、人間による査読は未実施。

**受理記録(R-P2、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `b1540e0` REQUEST_CHANGES(blocking 1 は手続き: 査読依頼の例外列挙に P1 受理メタデータ(§8.40 の見出し状態・受理記録 4738583)が無く、(h) を字義どおり確認できず; 数学所見 (RC-0)〜(RC-8) は全項目整合、luna の独立計算: S(0.9, 1.5, 0.95) の k ≤ 10⁵ 部分和 ≈ 5.97e60、最大項 k = 2394、k 乗根の極限が a/γ と整合)→ **R2 `b1540e0` ACCEPT**(同一 SHA・条件修正; §8.40 (AN-0)–(AN-7) のバイト一致を SHA-256 で確認、d6b5284..HEAD で受理済み本文不変、R1 の数学所見を維持、tests 31 passed)。 **主張の
性格**: 証明ドラフト(複数 LLM の fixed-SHA 査読 + 数値/記号検算のみ・人間による
査読は未実施)。

### 8.42 GC-5-SIGMA0-P3 WRONSKIAN-LIMIT(強極限 span の Wronskian 次数上界の保存と任意中心 ord ≤ D_W(r) ≤ 9 — **accepted、R-P3 R1 ACCEPT、fixed SHA `801767b`**)

**目的**: consult #25 経路 ④ の第 3 packet。P2(§8.41、受理 `b1540e0`)の強
compactness を消費し、単位 4 原子和の列の強極限 f_* が **極限 span V_*(次元
r ≤ 4)の元で、その Wronskian が e^{Q_*}P_*、deg P_* ≤ C(r,2) の形を保つ**こと
を示す。系として **任意中心 ζ ∈ ℂ で ord_ζ f_* ≤ D_W(r) := r(r+1)/2 − 1 ≤ 9**。
σ₀ の床そのもの(compact 中心域での inf > 0)は P4。**非主張**: σ₀ > 0 とその
一様性、商族への継承、極限 span の分類(confluent 型の特定)、sharp 性(D_W*(4)
= 8 の sharp 化は別 packet — §4 T2c 行、consult #16)。受理済み本文は不変。

**(WL-0) 設定**: P1/P2 の記号。π_n ∈ Π、V_n := V_{π_n} = span{u_{1,n}, …, u_{4,n}}、
r_n := dim V_n ∈ {1, 2, 3, 4}。u_{j,n} = u_{k,n} ⟺ q_{j,n} = q_{k,n}(q に定数項なし)
なので、V_n は相異なる原子の添字集合 J_n ⊂ {1, …, 4}(|J_n| = r_n)で張られ、
それらは線形独立(§3.1 (W_c-3)(i): 相異なる q_j の指数は独立 — 差 q_j − q_k は
非定数)。部分列で **r_n ≡ r、J_n ≡ J** を固定する(有限個の値)。
w_{1,n}, …, w_{r,n} を V_n の ℱ-正規直交基底とする(Gram–Schmidt)。

**(WL-1) 原子 Wronskian の形**: 相異なる r 個の原子 u_j(j ∈ J)について
  **Wr(u_j : j ∈ J)(t) = e^{Q(t)}·P̃(t)**、Q := Σ_{j∈J} q_j(2 次多項式)、P̃ ∈ ℂ[t]、
  **deg P̃ ≤ C(r,2)**、P̃ ≢ 0。
*証明*: ∂^k u_j = p_{k,j}·u_j、p_{0,j} = 1、p_{k+1,j} = p_{k,j}′ + ℓ_j·p_{k,j}、deg p_{k,j} ≤ k
(ℓ_j は 1 次; 帰納)。行列 (∂^k u_j)_{0≤k<r, j∈J} の列 j から u_j を括り出すと
Wr = e^{Q}·det(p_{k,j})_{k,j}、行 k の成分は次数 ≤ k なので det の次数 ≤ Σ_{k<r} k
= C(r,2)。P̃ ≢ 0 は独立性と (W_c-3)(ii)(entire 独立 ⟹ Wr ≢ 0)。∎(§3.1
(W_c-3) の V_c と同じ計算。)
正規直交基底では w_{i,n} = Σ_{j∈J} b_{ij,n}·u_{j,n}(B_n := (b_{ij,n}) 可逆)なので
  **W_n := Wr(w_{1,n}, …, w_{r,n}) = det(B_n)·e^{Q_n}·P̃_n =: e^{Q_n}·P_n**、
  deg P_n ≤ C(r,2)、P_n ≢ 0。

**(WL-2) 強極限と Wronskian の収束**: w_{i,n} ∈ V_n ⊂ ker L_{π_n}((AN-4))、
‖w_{i,n}‖_ℱ = 1 なので §8.41 (RC-4) の系を i = 1, …, r に順に適用し、部分列で
**w_{i,n} → w_{i,*}(ℱ norm)、π_n → π_* ∈ Π**。内積の連続性より (w_{i,*})_i は
正規直交、よって線形独立; **V_* := span{w_{1,*}, …, w_{r,*}} は r 次元**で、(RC-5)
より **V_* ⊂ ker L_{π_*}**。(RC-0) の κ_i(ρ) 評価により全階導関数が |t| ≤ ρ 上
一様収束するので、determinant の連続性から
  **W_n → W_* := Wr(w_{1,*}, …, w_{r,*})**(局所一様)、かつ **W_* ≢ 0**((W_c-3)(ii))。

**(WL-3) 次数上界の保存**: Q_n = Σ_{j∈J} q_{j,n} の係数は有界(|Σ_j A_j/2| ≤ 2a、
|Σ_j B_j| ≤ 4b)なので部分列で Q_n → Q_*(係数収束 ⟹ 局所一様、e^{−Q_n} → e^{−Q_*}
局所一様)。P_n = W_n·e^{−Q_n} → g := W_*·e^{−Q_*} 局所一様。d := C(r,2) とすると
deg P_n ≤ d より P_n^{(d+1)} ≡ 0; 正則関数の局所一様収束は導関数の局所一様
収束を含む(Cauchy の積分公式)ので g^{(d+1)} ≡ 0、すなわち **g =: P_* は次数
≤ C(r,2) の多項式**。W_* ≢ 0 より P_* ≢ 0。したがって
  **W_* = e^{Q_*}·P_*、deg P_* ≤ C(r,2)、P_* ≢ 0**。 … (WL-3)
(§8.38 Q2 の「次数上界は極限に残る」。極限 span V_* の分類 — 原子の一致・
confluent 型 — は不要で、使うのは Wronskian の形だけ。)

**(WL-4) 任意中心の valuation 上界**: ζ ∈ ℂ、f ∈ V_*∖{0} について
  **ord_ζ f ≤ ord_ζ W_* + (r − 1) ≤ deg P_* + (r − 1) ≤ C(r,2) + r − 1 = D_W(r)**、
  D_W(r) := r(r+1)/2 − 1、特に r ≤ 4 で **ord_ζ f ≤ 9**。
*証明*: ζ 中心の adapted basis(§3.1 (W_c-4) の計算を中心 ζ に平行移動): V_* の
基底の Taylor 係数行列(ζ 中心)を次数昇順に行簡約して、先頭次数が相異なる
基底 g_i = c_i(t − ζ)^{v_i} + O((t − ζ)^{v_i+1})、c_i ≠ 0、0 ≤ v_1 < ⋯ < v_r を得る
(profile は基底の取り方に依らない)。任意の f = Σ_i b_i g_i ≠ 0 は ord_ζ f =
min{v_i : b_i ≠ 0} ≤ v_r(先頭次数が相異なので相殺しない)。(W_c-4) と同じ
falling-factorial Vandermonde で **ord_ζ W_* = Σ_i v_i − C(r,2)**(基底変換は
非零定数倍)。v_i ≥ i − 1(狭義増加な非負整数)より Σ_{i<r} v_i ≥ C(r−1,2)、
  v_r = Σ_i v_i − Σ_{i<r} v_i ≤ ord_ζ W_* + C(r,2) − C(r−1,2) = ord_ζ W_* + (r − 1)。
ord_ζ W_* = ord_ζ P_* ≤ deg P_*(e^{Q_*} は零なし)と (WL-3) で結論。∎
(r = 4: C(4,2) + 3 = 9 = D_W(4); §3.1 (W_c-5) の c(c+1)/2 − 1 と一致。)

**(WL-5) 単位原子和の極限は V_* に入る**: F_n ∈ V_n、‖F_n‖_ℱ = 1、F_n → f_*
(ℱ norm、(RC-4) の系)とする。F_n = Σ_i β_{i,n}·w_{i,n}、Σ_i |β_{i,n}|² = 1。部分列で
β_n → β_*(|β_*| = 1)、Σ_i β_{i,n}w_{i,n} → Σ_i β_{i,*}w_{i,*} ∈ V_*(norm 収束の
線形性と ‖w_{i,n}‖ = 1)、極限の一意性より **f_* = Σ_i β_{i,*}·w_{i,*} ∈ V_*∖{0}**。
よって (WL-4) より **ord_ζ f_* ≤ D_W(r) ≤ 9(全 ζ ∈ ℂ)**。
これが P4(compact 中心域の J⁹ 床)が消費する命題。(RC-6) の ord ≤ 14 を 9 に
下げるのは (WL-3) の次数保存であり、ker L_{π_*} 全体(15 次元)ではなく **V_*
(≤ 4 次元、原子 span の極限)** に限って成り立つ。

**(WL-6) 検算(診断 — 証明の根拠ではない)**: `C:/tmp/wigner-splat-sigma0p1-
20261105/check_p3.py`(sympy exact 有理数; repo 外・非追跡、出力 `check_p3.out`):
箱の例(a = 9/10、b = 3/2)の乱択配置(r = 2, 3, 4)と衝突配置(2 対近接 ε = 10⁻³、
同 A・B 等間隔 cluster、同 B・A 等間隔 cluster、三重 cluster + 1、A = 0 の
coherent cluster)について、(WL-1) の Wr/e^{Q} が多項式で deg ≤ C(r,2) かつ ≢ 0、
ζ ∈ {0, 1/3, −1/2 + i/4} での profile と恒等式 ord_ζ Wr = Σ v_i − C(r,2)、
v_r ≤ D_W(r) を確認(例: 同 B・A cluster の ζ = 0 で profile (0, 2, 4, 6)、
ord₀ Wr = 6 = 12 − 6)。有限点の spot check。

**(WL-7) 出力契約**:
  `wronskian_limit-v1 := (極限 span V_* の構成 (WL-2): 正規直交基底の強極限、
   r ≤ 4、V_* ⊂ ker L_{π_*}, 極限 Wronskian の形 (WL-3): W_* = e^{Q_*}P_*、
   deg P_* ≤ C(r,2)、P_* ≢ 0, 任意中心 valuation 上界 (WL-4): ord_ζ f ≤ D_W(r)
   ≤ 9(f ∈ V_*∖{0}), 単位原子和の極限の所属 (WL-5))`
consumer: P4(全 compact 中心域の J⁹ 床 — (WL-5) と (RC-4) を消費)。**scope
(非主張)**: σ₀ > 0 とその一様性、商族への継承、極限 span の分類、sharp 性
(D_W*(4) = 8)、有効定数、P_i・V_i の構造を使う議論、人間による査読は未実施。

**受理記録(R-P3、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: **R1 `801767b` ACCEPT**(blocking 0; luna の独立検算: (WL-1) の次数を有理数点で r = 2, 3, 4 につき 1, 3, 6 と再計算(上界 C(r,2) に到達)、(WL-2)–(WL-5) の各段(入れ子部分列の順序 r, J → 基底極限 → Q_n → β_n、一般位置条件の不使用)を確認、(WL-4) は (W_c-4) の任意中心への移動として正しく D_W(4) = 9 は (W_c-5) と一致、受理済み本文不変、tests 31 passed)。 **主張の
性格**: 証明ドラフト(複数 LLM の fixed-SHA 査読 + 数値/記号検算のみ・人間による
査読は未実施)。

### 8.43 GC-5-SIGMA0-P4 J9-FLOOR(純原子族の全 compact 中心域での J⁹ 床 σ₀ > 0 — **accepted、R-P4 R2 ACCEPT、fixed SHA `51ee349`**)

**目的**: consult #25 経路 ④ の第 4 packet(純原子の数学の終点)。P2(§8.41)の
強 compactness と P3(§8.42、受理 `801767b`)の任意中心 ord ≤ 9 を消費し、
**閉 chart 箱 Π と compact 中心域 D̄ 上で、単位 4 原子和の J⁹ の下界 σ₀ > 0 が
存在する**ことを示す。σ₀ は (a, b, t₀, R_col)(= chart)のみに依存し、**係数下界
c₀ に依存しない**(consult #25 Q1 の要件)。対象は sigma0_family の **D = 定数層
のみ**(orange 裁定 (a))— 実 defect(商族)への継承は P5、実 β_n・head_outcome
witness への接続は P6、route 表・依存台帳の更新は P7。**非主張**: σ₀ の有効値・
最適性、商族、実 defect への適用、人間による査読は未実施。受理済み本文は不変。

**(JF-0) 設定**: P1–P3 の記号。Π := {|A_j| ≤ a, |B_j| ≤ b}(§8.39 (IC-3) の閉 chart
箱)、D̄ := D̄(t₀, R_col)(§8.39 (IC-4) の compact 中心域)、ρ₀ := |t₀| + R_col
(D̄ ⊂ {|t| ≤ ρ₀})。V_π := span{u_1, …, u_4}(π ∈ Π)。J⁹_ζ f := (f(ζ), f′(ζ), …,
f^{(9)}(ζ)) ∈ ℂ¹⁰(§8.21 (HA-1) の 0..9 階微分評価汎関数 vector)、‖·‖ は ℂ¹⁰ の
Euclid norm((HA-1) と同じ; ℂ¹⁰ の norm は全て同値なので正値性は norm の
選択に依らない)。

**(JF-1) 主張(J⁹ 床)**:
  **σ₀ = σ₀(a, b, t₀, R_col) := inf{ ‖J⁹_ζ F‖ : π ∈ Π, F ∈ V_π, ‖F‖_ℱ = 1, ζ ∈ D̄ } > 0**。
inf は V_π の単位球面全体(係数 c_j の任意の pattern — 一部の c_j が 0 や
任意に小さい場合を含む)と D̄ 全体にわたるので、**σ₀ は c₀ に依存しない**。
*証明*(背理法): σ₀ = 0 とすると π_n ∈ Π、F_n ∈ V_{π_n}、‖F_n‖_ℱ = 1、ζ_n ∈ D̄ で
‖J⁹_{ζ_n}F_n‖ → 0 となる列がある。§8.41 (RC-4) の系と §8.42 (WL-5) により部分列で
**F_n → f_*(ℱ norm)、f_* ∈ V_*∖{0}**、π_n → π_* ∈ Π、また D̄ の compact 性より
ζ_n → ζ_* ∈ D̄。i ≤ 9 について
  |F_n^{(i)}(ζ_n) − f_*^{(i)}(ζ_*)| ≤ |F_n^{(i)}(ζ_n) − f_*^{(i)}(ζ_n)| + |f_*^{(i)}(ζ_n) − f_*^{(i)}(ζ_*)|
  ≤ κ_i(ρ₀)·‖F_n − f_*‖_ℱ + |f_*^{(i)}(ζ_n) − f_*^{(i)}(ζ_*)| → 0
(第 1 項は §8.41 (RC-0) の κ_i(ρ) 評価、第 2 項は entire 関数 f_*^{(i)} の連続性)。
よって **J⁹_{ζ_*}f_* = lim_n J⁹_{ζ_n}F_n = 0**、すなわち f_*^{(i)}(ζ_*) = 0(i = 0, …, 9)
⟹ **ord_{ζ_*}f_* ≥ 10**。これは (WL-5) の ord_ζ f_* ≤ D_W(r) ≤ 9(f_* ∈ V_*∖{0}、
全 ζ)に矛盾。∎
(§8.21 (HA-3) は weak 極限と再生核の norm 連続性で同じ J⁹ の収束を出す — こちら
は (RC-4) の norm 収束を使うので係数形の κ_i(ρ) で足りる。)

**(JF-2) 系(列の形 — §8.21 (HA-2) の二択への供給、純原子層限定)**: π_n ∈ Π、
F_n ∈ V_{π_n}、‖F_n‖_ℱ = 1、ζ_n ∈ D̄ なる任意の列について **β_n := ‖J⁹_{ζ_n}F_n‖ ≥
σ₀ > 0(全 n、eventual ではない)**。したがって純 4 原子和の単位列に対しては
**liminf_n β_n ≥ σ₀ > 0**: (HA-2) の head_overflow 枝(β_n → 0)は構成不能で
head_good 枝が成立し、(HA-2) が ε := liminf_n β_n と定義する ε は **ε ≥ σ₀** を
満たす(ε = σ₀ とは限らない — β_n が σ₀ より大きい定数列なら ε はその定数;
列一様の下界 σ₀ を witness に供給する形は P6 の義務)[R-P4 R1-01]。**ただし** T2c の実 defect f_n^{raw} は商族 sigma0_family の元(§8.39
(IC-1))であり、本系が覆うのは D = 定数層のみ — 商族への継承(P5)と実 β_n への
接続(P6)が済むまで §8.21 の二択・§8.35 の not_proven 記録・§8.33 の overflow
lane は不変。

**(JF-3) 注記(chart 有限性 — 型の注記)**: §8.39 (IC-3) により chart は有限個で、
各 chart に σ₀(chart) > 0 が対応する。列一様の床は有限 min で与えられる(値は
非主張; §8.28 (DF-0′) の部分列上で chart は固定されるので実際には単一 chart の
σ₀ で足りる)。

**(JF-4) 検算(診断 — 証明の根拠ではない)**: 新規計算なし。§9 CENTRE-PROBE
(訂正版 c2ecbfd)の有限探索が同じ量 β_min(V, ζ) = min_{‖f‖=1} ‖J⁹_ζ f‖ を箱
|A| ≤ 0.8、|B| ≤ 1.5、|ζ| ≤ 1 で計算し、衝突 5 pattern すべてで β_min(ε) →
β_min(0) > 0、閉箱上で見つかった最小は角で 4.5e-7(mp 60 桁)、乱択 400 配置の
最小 2.4e-2 を報告している — σ₀ > 0 と整合し、小ささが箱の角(Fock 質量の中心域
からの離脱)由来であることと一致する。有限探索は inf の正値性を確定しない
(§9 の注記どおり); 本 packet の主張は (JF-1) の証明による。

**(JF-5) 出力契約**:
  `j9_floor-v1 := (σ₀(a, b, t₀, R_col) > 0 の存在 (JF-1), 依存: chart 定数 (a, b, t₀,
   R_col) のみ — c₀ 非依存, 列の形の系 (JF-2): β_n ≥ σ₀ for 単位純原子和,
   適用範囲: sigma0_family の D = 定数層のみ(明示), chart 有限性の注記 (JF-3))`
consumer: P5(商族 sigma0_family への継承 — (RC-1)(RC-2) の定数形と本床)、P6(実 β
への床の接続 — c₀ → 0 lane を含む量化の確認)、P7(overflow lane 空性を消費する
route 表・依存台帳の更新)。**scope(非主張)**: σ₀ の有効値・最適性、商族への
継承、実 defect・実 β_n への適用、§8.21/§8.33/§8.35 の状態変更、P_i・V_i の
構造を使う議論、人間による査読は未実施。

**受理記録(R-P4、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `917a193` REQUEST_CHANGES(blocking 1: (JF-2) の「head_good 枝が ε := σ₀ で成立」は §8.21 (HA-2) の ε := liminf β_n と食い違う — 従うのは liminf β_n ≥ σ₀、ε ≥ σ₀; 非 blocking: (JF-1) の背理法・c₀ 非依存・norm 同値・(JF-3)(JF-4) の照合は全て妥当)→ **R2 `51ee349` ACCEPT**((JF-2) の訂正を (HA-2)(HA-6) と照合、等号を主張していないことを確認、他項不変、tests 31 passed)。 **主張の
性格**: 証明ドラフト(複数 LLM の fixed-SHA 査読 + 数値/記号検算のみ・人間による
査読は未実施)。

### 8.44 GC-5-SIGMA0-P5 QUOTIENT-INHERIT(多項式商族 sigma0_family への J⁹ 床の継承 — **accepted、R-P5 R2 ACCEPT、fixed SHA `b0f1fee`**)

**目的**: consult #25 経路 ④ の第 5 packet(§8.38 Q4 の「候補の追加補題」、
§8.39 (IC-6) の義務、orange GO 2026-11-05)。P1–P4(§8.40–§8.43、P4 受理
`51ee349`)が純原子層(sigma0_family の D = 定数層)で示した J⁹ 床を、**entire
商の上位族 𝒢 ⊇ sigma0_family** へ持ち上げる: 閉 chart 箱 Π・係数球面 S⁵・
compact 中心域 D̄ の上で、単位 entire 商 G = F/D の J⁹ 下界 σ₀^𝒢 > 0 が存在し、
chart 定数 (a, b, t₀, R_col) のみに依存する(係数下界 c₀ 非依存、D の零点位置
非依存)。方法は §8.38 Q4 の方針(係数球面正規化、零点を避けた円周で商を評価して
Gaussian の二次成長率を保つ)+ P2 の係数評価の再実行 + P3/P4 の極限論法。
**非主張**: 実 defect f_n^{raw} への接続(identity chain の消費・c₀ → 0 lane の
量化・witness 供給 — P6)、§8.21/§8.33/§8.35 の状態変更(P7)、有効定数・最適性、
P_i・V_i の構造を使う議論。受理済み本文は不変。

**(QI-0) 対象族と記号**: P1–P4 の記号(t、∂、u_j、q_j、Π、a = 1 − δ_ℱ、b = R_ℱ、
L_π、V_π、R_π、J¹⁴_0、κ_i(ρ)、C_J、K_R、‖·‖_γ、S(a, b, γ)、D̄ = D̄(t₀, R_col)、
ρ₀ = |t₀| + R_col、J⁹_ζ)をそのまま使う。多項式 **D(t) := d₀ + d₁t + d₂t²**、
**d := (d₀, d₁, d₂) ∈ S⁵ := {d ∈ ℂ³ : ‖d‖₂ = 1}**(compact; deg D ≤ 2、D ≢ 0)。
  **𝒢 := { G = F/D : π ∈ Π, F ∈ V_π, d ∈ S⁵, F/D が entire }**。
- **sigma0_family ⊂ 𝒢(ℱ-正規化を含めて)**: §8.39 (IC-1) の元 F/D は D | P₁ かつ
  D | P₂ により entire((IC-0) の場合分け)、D は係数球面で正規化済み、F ∈ V_π
  (π ∈ Π は (IC-3))。ℱ-正規化 (F/D)/‖F/D‖_ℱ = (F/‖F/D‖_ℱ)/D も 𝒢 の元(V_π は
  線形空間)。(IC-0) の monic gcd D は非零 scalar 倍で S⁵ の元に直せる((IC-1) の
  注記)。本 packet は D | P_i の具体形を使わず、**entire 性のみ**を使う。
- 𝒢 は V_π の元を含む(d = (1, 0, 0)): 単位純原子和は 𝒢 の単位元。
- G ∈ 𝒢、G ≢ 0 ならば F = D·G ≢ 0(D ≢ 0、entire 関数の積)。
- 零位数: entire h ≢ 0 と ζ ∈ ℂ に対し ord_ζ h ∈ ℤ_{≥0}; 積について加法的。
- G ∈ ℱ であること((IC-0) が型の事実として登録)は (QI-3) の前段で証明する。

**(QI-1) 円周補題(係数球面上の 2 次以下多項式の円周下界)**: d ∈ S⁵、R ≥ 1、
δ := 1/4。
(i) **r ∈ {R, R + 1/2, R + 1} のうち少なくとも 1 つは、D のすべての零点 ρ に
ついて |r − |ρ|| ≥ δ を満たす**(以下 good radius)。
*証明*: D の零点は高々 2 個(d₂ ≠ 0: 重複込み 2 個; d₂ = 0 ≠ d₁: 1 個; 定数: 0 個)。
零点 ρ が排除するのは開区間 (|ρ| − δ, |ρ| + δ)(長さ 1/2)で、互いの距離が 1/2
以上の 3 候補点のうち高々 1 点しか含まない。高々 2 個の零点で高々 2 点が排除
され、1 点以上が残る。∎
(ii) good radius r について **min_{|t|=r} |D(t)| ≥ m(r) := 1/(64√2·(1 + r)²)**。
*証明*: 場合 d₂ ≠ 0: D = d₂(t − ρ₁)(t − ρ₂)、d₁ = −d₂(ρ₁ + ρ₂)、d₀ = d₂ρ₁ρ₂ より
1 = |d₂|²(1 + |ρ₁ + ρ₂|² + |ρ₁ρ₂|²) ≤ |d₂|²(1 + 2|ρ₁|² + 2|ρ₂|² + |ρ₁|²|ρ₂|²) ≤
2|d₂|²(1 + |ρ₁|²)(1 + |ρ₂|²)。よって |t| = r で
  |D(t)| = |d₂||t − ρ₁||t − ρ₂| ≥ (1/√2)·∏_{i=1,2} |t − ρ_i|/√(1 + |ρ_i|²)。
各因子: |ρ_i| ≤ 2r なら |t − ρ_i| ≥ |r − |ρ_i|| ≥ δ、√(1 + |ρ_i|²) ≤ 1 + |ρ_i| ≤
1 + 2r ≤ 2(1 + r) で因子 ≥ δ/(2(1 + r)) = 1/(8(1 + r)); |ρ_i| > 2r(≥ 2)なら
|t − ρ_i| ≥ |ρ_i| − r > |ρ_i|/2、√(1 + |ρ_i|²) ≤ (√5/2)|ρ_i| で因子 > 1/√5 > 1/16 ≥
1/(8(1 + r))(r ≥ 1)。積で |D(t)| ≥ (1/√2)·(1/(8(1 + r)))² = m(r)。場合 d₂ = 0 ≠ d₁:
D = d₁(t − ρ)、1 = |d₁|²(1 + |ρ|²)、|D(t)| = |t − ρ|/√(1 + |ρ|²) ≥ 1/(8(1 + r)) ≥ m(r)。
場合 D 定数: |D| = 1 ≥ m(r)。∎
(重根 ρ₁ = ρ₂ を含む。零点の位置に制限なし — §8.39 (IC-1) の「零点位置の制限
なし」に対応し、d₂ → 0 で片方の零点が逃げる列(§8.39 R2 non-blocking)は場合
|ρ_i| > 2r に吸収されて特別扱い不要。m(r) の多項式損失 (1 + r)^{−2} は (QI-3) で
subexponential 因子として吸収される。)

**(QI-2) 0-jet の Leibniz 評価と放射線評価((IC-6)(b))**: G = F/D ∈ 𝒢、F = D·G、
G ∈ ℱ とする((QI-3) 前段で保証)。
(i) **‖J¹⁴_0 F‖ ≤ C_D·‖G‖_ℱ**、C_D := (Σ_{i=0}^{14} c_i²)^{1/2}、c_i := i!·Σ_{m=0}^{min(i,2)}
((i − m)!)^{−1/2}(絶対定数; c₀ = 1 なので C_D ≥ 1)。
*証明*: Leibniz: F^{(i)}(0) = Σ_{m=0}^{min(i,2)} C(i, m)·D^{(m)}(0)·G^{(i−m)}(0)(D^{(m)} ≡ 0、
m ≥ 3)。|D^{(m)}(0)| = m!·|d_m| ≤ m!(‖d‖₂ = 1)と §8.41 (RC-0) の |G^{(j)}(0)| ≤
√(j!)·‖G‖_ℱ より |F^{(i)}(0)| ≤ ‖G‖_ℱ·Σ_m (i!/(i − m)!)·√((i − m)!) = c_i‖G‖_ℱ。∎
(ii) **|F(t)| ≤ K_R·C_D·‖G‖_ℱ·exp(a|t|²/2 + (b + 1)|t|)**(全 t ∈ ℂ)。
*証明*: F ∈ V_π ⊂ ker L_π(§8.40 (AN-4))。§8.41 (RC-1)(ii) の放射線評価
‖Y(re^{iθ})‖ ≤ ‖Y(0)‖·exp(ar²/2 + (b + 1)r)、(RC-1)(iii) の |F(t)| ≤ ‖Y(t)‖、
§8.40 (AN-3) の Y(0) = R_π·J¹⁴_0 F、‖R_π‖_op ≤ K_R、(i)。∎((RC-1) の最終形は
‖F‖_ℱ で書かれているが導出は ‖Y(0)‖ を経由する; ここでは ‖Y(0)‖ を ‖G‖_ℱ で
抑える。)
(iii) **分母除去の系((IC-6)(d))**: γ ∈ (a, 1] について **‖F‖_γ ≤ K_R·C_D·
S(a, b, γ)^{1/2}·‖G‖_ℱ**、特に **‖F‖_ℱ ≤ Λ·‖G‖_ℱ、Λ := K_R·C_D·S(a, b, 1)^{1/2}**。
*証明*: §8.41 (RC-2) の計算は (RC-1) の形 |f(t)| ≤ (定数)·exp(a|t|²/2 + (b + 1)|t|)
だけを使う(Cauchy 係数評価 |F_k| ≤ r^{−k}·max_{|t|=r}|F|、r_k = √(k/a)、Stirling)。
(ii) を代入し K_R C_J‖f‖_ℱ を K_R C_D‖G‖_ℱ に置き換えると同じ級数 S(a, b, γ) が
得られる(k = 0 項は |F₀| = |d₀G(0)| ≤ ‖G‖_ℱ ≤ K_R C_D‖G‖_ℱ)。∎(乗算作用素
G ↦ D·G は ℱ 上で非有界だが、𝒢 上では F ∈ ker L_π の構造により有界になる —
「割り算で ℱ-norm が制御できる」の正本。)

**(QI-3) 商の係数評価と一様 ℱ_γ 有界性((IC-6)(c))**: G = F/D ∈ 𝒢。
*前段(G ∈ ℱ)*: F ∈ V_π ⊂ ℱ(原子は |A_j| ≤ a < 1 で ℱ に属す — §8.21 (HA-5))、
(RC-1) より |F(t)| ≤ K_R C_J‖F‖_ℱ·exp(a|t|²/2 + (b + 1)|t|)。以下の k ≥ 1 の係数
評価を K_R C_D‖G‖_ℱ の代わりに K_R C_J‖F‖_ℱ で行えば Σ_{k≥1}|G_k|²·k!·γ^{−k} ≤
(64√2·K_R C_J‖F‖_ℱ)²·(S_𝒢(a, b, γ) − 1) < ∞、G₀ = G(0) は有限(G は entire)、よって
‖G‖_γ < ∞、G ∈ ℱ_γ ⊂ ℱ((IC-0) の型の事実の証明)[R-P5 R1-01]。前段が使うのは
有限性のみで、‖F‖_ℱ による一様上界は主張しない(k = 0 項の評価を含まないため)。
*本段*: k ≥ 1 に対し R_k := √(k/a)(≥ 1、a < 1)、(QI-1)(i) により r ∈ {R_k, R_k + 1/2,
R_k + 1} を good radius に取る。Cauchy の係数評価と |G| = |F|/|D| より
  |G_k| ≤ r^{−k}·max_{|t|=r}|G(t)| ≤ r^{−k}·max_{|t|=r}|F(t)| / min_{|t|=r}|D(t)|
      ≤ R_k^{−k}·K_R C_D‖G‖_ℱ·exp(ar²/2 + (b + 1)r)·64√2·(1 + r)²
((QI-2)(ii)、(QI-1)(ii)、r ≥ R_k)。r ≤ R_k + 1 より ar²/2 ≤ k/2 + √(ak) + a/2、
(b + 1)r ≤ (b + 1)(1 + √(k/a))、(1 + r)² ≤ (2 + √(k/a))²。Stirling k! ≤ e√k·(k/e)^k
と (a/k)^k·e^k·k! ≤ e√k·a^k で
  |G_k|²·k!·γ^{−k} ≤ (64√2·K_R C_D)²‖G‖²_ℱ · e√k·(a/γ)^k·(2 + √(k/a))⁴·
                      exp(2√(ak) + a + 2(b + 1)(1 + √(k/a)))。
γ ∈ (a, 1] に対し
  **S_𝒢(a, b, γ) := 1 + Σ_{k≥1} e√k·(a/γ)^k·(2 + √(k/a))⁴·exp(2√(ak) + a + 2(b + 1)(1 + √(k/a))) < ∞**
(root test: 第 k 項の k 乗根 → a/γ < 1; 多項式因子と exp(O(√k)) の k 乗根は → 1)。
k = 0 は |G₀|² ≤ ‖G‖²_ℱ。よって
  **‖G‖_γ ≤ C₂^𝒢(a, b, γ)·‖G‖_ℱ、C₂^𝒢 := 64√2·K_R·C_D·S_𝒢(a, b, γ)^{1/2}**
  (全 G ∈ 𝒢、全 γ ∈ (a, 1])。 … (QI-3)
γ の範囲は P2 (RC-2) と同じ (a, 1](円周を加法的窓 [R_k, R_k + 1] に取ったので
二次成長率 a は変わらず、m(r) の損失と窓のずれは exp(O(√k))·poly(k) に収まる)。

**(QI-4) 強 compactness**: **𝒦_𝒢 := {G ∈ 𝒢 : ‖G‖_ℱ ≤ 1}** は ℱ で相対 compact。
*証明*: γ := (1 + a)/2 ∈ (a, 1)、(QI-3) より 𝒦_𝒢 ⊂ {‖·‖_γ ≤ C₂^𝒢(a, b, γ)}、§8.41
(RC-3) の compact embedding。∎ *系(列の形)*: G_n ∈ 𝒢、‖G_n‖_ℱ = 1 ならば部分列で
G_n → g_*(ℱ norm)、‖g_*‖_ℱ = 1。

**(QI-5) 極限の構造と零位数((IC-6)(a))**: G_n = F_n/D_n ∈ 𝒢(π_n ∈ Π、d_n ∈ S⁵)、
‖G_n‖_ℱ = 1、ζ_n ∈ D̄。部分列を次の順に取る。
(i) (QI-4) と Π・S⁵・D̄ の compact 性: **G_n → g_*(ℱ norm、‖g_*‖_ℱ = 1)**、π_n → π_*、
d_n → d_* ∈ S⁵(係数収束 ⟹ D_n → D_* 局所一様; deg D_* ≤ 2、D_* ≢ 0 — d_{2,n} → 0
なら次数が落ちるだけで特別扱い不要)、ζ_n → ζ_* ∈ D̄。
(ii) F_n = D_n·G_n ≢ 0、λ_n := ‖F_n‖_ℱ ∈ (0, Λ]((QI-2)(iii))。F̂_n := F_n/λ_n は V_{π_n}
の単位元。部分列で λ_n → λ_* ∈ [0, Λ]、§8.42 (WL-5)(内部で §8.41 (RC-4) の系と
P3 自身の入れ子部分列 r, J → 基底極限 → Q_n → β_n を取る)により **F̂_n → f_* ∈
V_*∖{0}(ℱ norm)、ord_ζ f_* ≤ D_W(r) ≤ 9(全 ζ ∈ ℂ)**。
(iii) 局所一様極限の一致: (RC-0) の κ₀(ρ) 評価により ℱ norm 収束は局所一様収束を
含むので、F_n = D_n G_n → D_*·g_* かつ F_n = λ_n F̂_n → λ_*·f_*(いずれも局所一様)。
極限の一意性より **D_*·g_* = λ_*·f_*(ℂ 上)**。
(iv) D_* ≢ 0、g_* ≢ 0 ⟹ D_* g_* ≢ 0 ⟹ **λ_* > 0**。したがって全 ζ ∈ ℂ で
  **ord_ζ g_* = ord_ζ(D_* g_*) − ord_ζ D_* ≤ ord_ζ(λ_* f_*) = ord_ζ f_* ≤ D_W(r) ≤ 9**
(零位数の加法性、ord_ζ D_* ≥ 0、λ_* ≠ 0)。∎
これが (IC-6)(a)「F̃ の零位数を F の零位数で上から抑える」の正本: 各点では自明な
ord_ζ(F/D) = ord_ζ F − ord_ζ D ≤ ord_ζ F だが、極限 g_* の分子 λ_* f_* は V_{π_*}
ではなく極限 span V_* の元であり、その零位数上界は P3 (WL-4)(WL-5) から来る。
g_* 自身は V_* の元を次数 ≤ 2 の多項式で割った entire 商であり、𝒢 に属するとは
主張しない(P4 の f_* ∈ V_* が V_{π_*} に属さないのと同じ)。

**(QI-6) 主張(商族の J⁹ 床)**:
  **σ₀^𝒢 = σ₀^𝒢(a, b, t₀, R_col) := inf{ ‖J⁹_ζ G‖ : G ∈ 𝒢, ‖G‖_ℱ = 1, ζ ∈ D̄ } > 0**。
inf は 𝒢 の単位球面全体(係数 c_j の任意の pattern、d ∈ S⁵ の任意、すなわち D の
零点の任意の位置)と D̄ 全体にわたるので、**σ₀^𝒢 は c₀ にも D の零点位置にも依存
せず**、chart 定数 (a, b, t₀, R_col) のみに依存する(δ = 1/4、C_D、64√2 は絶対定数、
S⁵ は固定 compact)。
*証明*(背理法、§8.43 (JF-1) と同形): σ₀^𝒢 = 0 とすると G_n ∈ 𝒢、‖G_n‖_ℱ = 1、
ζ_n ∈ D̄ で ‖J⁹_{ζ_n}G_n‖ → 0 の列がある。(QI-5) の部分列で G_n → g_*(‖g_*‖_ℱ = 1)、
ζ_n → ζ_* ∈ D̄、ord_ζ g_* ≤ 9(全 ζ)。i ≤ 9 について
  |G_n^{(i)}(ζ_n) − g_*^{(i)}(ζ_*)| ≤ κ_i(ρ₀)·‖G_n − g_*‖_ℱ + |g_*^{(i)}(ζ_n) − g_*^{(i)}(ζ_*)| → 0
((RC-0) の κ_i(ρ₀)、entire 関数 g_*^{(i)} の連続性)。よって J⁹_{ζ_*}g_* = 0、
ord_{ζ_*}g_* ≥ 10 — (QI-5)(iv) に矛盾。∎
*系*: **0 < σ₀^𝒢 ≤ σ₀**(§8.43 (JF-1) の純原子床; V_π の単位元は d = (1, 0, 0) で 𝒢
の単位元)。

**(QI-7) 系(列の形 — sigma0_family 限定、§8.43 (JF-2) の商族版)**: f_n を
sigma0_family(§8.39 (IC-1))の元の ℱ-正規化、ζ_n ∈ D̄ とする任意の列について、
(QI-0) の包含より f_n は 𝒢 の単位元、よって **β_n := ‖J⁹_{ζ_n}f_n‖ ≥ σ₀^𝒢 > 0
(全 n、eventual ではない)**、liminf_n β_n ≥ σ₀^𝒢。**ただし**: これが §8.22 (CC-6a)
の実 defect f_n^{raw} と同一 chart・同一 ζ 列で成立すること(§8.39 (IC-5) の
identity chain の消費、§8.28 (DF-0′) による chart 固定、c₀ → 0 lane を含む量化)
と、§8.21 (HA-2) の ε ≥ σ₀^𝒢 の witness 供給は **P6 の義務**; §8.21 の二択・§8.33
の overflow lane・§8.35 の not_proven 記録の状態変更は **P7 の義務**。本 packet
は 𝒢 上の床と包含 sigma0_family ⊂ 𝒢 のみを主張し、§8.21/§8.33/§8.35 は不変。

**(QI-8) §8.39 (IC-6) との対応(義務の消込み — 正本の所在)**: (a) → (QI-5)(iv)
(各点では ord(F/D) ≤ ord F、極限では P3 経由); (b) → (QI-2)(i)(Leibniz、D の係数
は ‖d‖₂ = 1 で有界); (c) → (QI-1) + (QI-3)(零点を避けた円周、二次成長率 a を保つ);
(d) → (QI-2)(iii) と、全体を ‖G‖_ℱ = 1 の正規化で記述したこと。**使わなかった
もの**: ODE L(D·G) = 0 の形(§8.40 (AN-5) のとおり L は商原子を消さないので経由
しない)、P_i・V_i の構造、D | P_i の具体形(entire 性のみ)。

**(QI-9) 検算(診断 — 証明の根拠ではない)**: `C:/tmp/wigner-splat-sigma0p1-
20261105/check_p5.py`(mpmath 30 桁、Fock 切断 N = 320; repo 外・非追跡、出力
`check_p5.out`)— (1) 円周補題 (QI-1): 係数球面上の D 102 個(乱択 60 + 敵対 42 — 候補半径
R, R + 1/2, R + 1 のちょうど上に零点を置く配置、遠方零点 |ρ| = 10⁶(d₂ 微小)、重根、
d₂ = 0)× R ∈ {1, 1.5, 2, 3, 5, 8} の 612 試験すべてで good radius が存在し、円周上
(720 点標本)の min|D| が m(r) 以上(min|D|/m(r) の最小 23.3 — 下界は少なくとも
その分だけ粗い); (2) entire 商 G = F/D(零点 pattern 5 種: D̄ 内 2 零点・箱 scale・
遠方 |ρ| ≤ 7・片方遠方 8i・重根 × 配置 7 — 乱択 6 + 衝突対 2 組)35 個について、
F/D と級数 G の点評価一致(相対 1e-15)と Leibniz 評価 |F^{(i)}(0)| ≤ c_i‖G‖_ℱ
(i ≤ 14)を全数確認(failures 0); (3) ‖F‖_ℱ/‖G‖_ℱ は 0.79〜33(零点が D̄ 内・
重根で大きい)— 報告のみ、Λ は K_R を含む存在定数で数値化しない; (4) 単位 G の
min_ζ‖J⁹_ζG‖(|ζ| ≤ 1 の 15 点格子、t₀ = 0)の pattern 別最小は 0.86(遠方零点)〜
2.6(箱 scale)、同じ配置の純原子乱択の最小 0.31 — 零点を D̄ 内・遠方・重根に
動かしても崩壊の兆候なし(有限標本の最小であり inf ではない)。級数切断の指標
(最後に保持した係数の |G_{N−3}|·√((N−3)!) と norm の比 — tail の上界ではない)は
最大 6.5e-5(相対、|A| ≈ 0.9 の 1 配置)で、(2) の判定には影響しない(切断は ‖G‖_ℱ
を過小評価する側で検査は保守的)[R-P5 R1 non-blocking]。初版の角配置 A = 0.9・|B| = 1.5 は Fock 質量の峰が
k ≈ 225 にあり N = 320 で未収束だったため衝突配置の B を ±0.5 に変更(切り分けは
`check_p5_debug.py`)。有限点の spot check であり証明の根拠ではない。

**(QI-10) 出力契約**:
  `quotient_inherit-v1 := (対象族 𝒢 ⊇ sigma0_family (QI-0), 円周補題 (QI-1): good
   radius と m(r) = 1/(64√2(1 + r)²), 0-jet Leibniz 評価 C_D と放射線評価 (QI-2)(i)(ii),
   分母除去 Λ (QI-2)(iii), 一様 ℱ_γ 有界 (QI-3): C₂^𝒢(a, b, γ)、γ ∈ (a, 1], 相対 compact
   𝒦_𝒢 (QI-4), 極限の零位数 ≤ 9 (QI-5), 床 σ₀^𝒢(a, b, t₀, R_col) > 0 (QI-6)、0 < σ₀^𝒢
   ≤ σ₀, 列の系 (QI-7): β_n ≥ σ₀^𝒢 for 正規化 sigma0_family, (IC-6) 消込み表 (QI-8))`
consumer: P6(実 β_n への床の接続 — (QI-6)(QI-7) と §8.39 (IC-5) の identity chain)、
P7(overflow lane 空性を消費する route 表・依存台帳の更新)。**scope(非主張)**:
実 defect f_n^{raw}・実 β_n への適用、§8.21/§8.33/§8.35 の状態変更、σ₀^𝒢 の有効値・
最適性、P_i・V_i の構造を使う議論、人間による査読は未実施。

**受理記録(R-P5、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `c059e27`
REQUEST_CHANGES(blocking 1: (QI-3) 前段の ‖F‖_ℱ による一様上界は k = 0 項が未評価 —
前段を有限性に絞り G ∈ ℱ のみを示す形へ [R-P5 R1-01]; non-blocking: (QI-9) の 6.5e-5
は tail の上界ではない — 適用 `b0f1fee`)→ **R2 `b0f1fee` ACCEPT**(blocking 0; luna の
確認: (QI-1) の三候補半径・正規化不等式・近遠の各因子評価・重根/一次/定数の場合、
(QI-2) の Leibniz 定数と、(RC-1)(ii) が ‖Y(0)‖ から始まることによる代入の正当性、
(RC-2) 再計算の k = 0 項、(QI-3) 前段の有限性への絞り込みが十分で撤回した上界への
依存なし・本段の k = 0 は 64√2·K_R C_D ≥ 1 で吸収・Stirling・root test・γ ∈ (a, 1]、
(QI-4) の (RC-3) 適用、(QI-5) の部分列の順序((RC-4) → (WL-5) の仮定)・λ_* > 0・
零位数の差し引き・g_* の非所属、(QI-6) の背理法と定数依存・σ₀^𝒢 ≤ σ₀、(QI-7)(QI-8)
の非主張範囲、§8.39 (IC-0)–(IC-4) からの包含、51ee349..HEAD で受理済み本文不変、
tests 31 passed)。**R2 non-blocking(受理後の注記 — 本文は不変)**: (QI-9) の 6.5e-5 は
check_p5.out では F と G の双方にわたる最大値で、どちらが達成したかは出力に無い;
点評価の許容差は script では 1e-15·(1 + |rhs|)(本文の「相対 1e-15」はその略記)—
いずれも診断値の記述で証明根拠ではない。 **主張の
性格**: 証明ドラフト(複数 LLM の fixed-SHA 査読 + 数値検算のみ・人間による
査読は未実施)。

### 8.45 GC-5-SIGMA0-P6 BETA-FLOOR-LINK(実 defect の β_n への床の接続 — **accepted、R-P6 R2 ACCEPT、fixed SHA `78c9e70`**)

**目的**: consult #25 経路 ④ の第 6 packet(§8.38 表 P6「実 β への床の接続
(c₀ → 0 lane を含む量化の確認)」、orange GO 2026-11-05「先へ進んで」— P6・P7)。
P5(§8.44、受理 `b0f1fee`)の床 σ₀^𝒢 を、受理済み本文が実際に消費している
object — §8.22 (CC-6a) の実 raw defect f_n^{raw} と raw 中心 ζ_n — に接続する。
主張は 4 つ: (i) f_n^{raw} は 𝒢 の単位元、(ii) β_n ≥ σ₀^𝒢 が**全 n** で成立
(eventual ではない)、(iii) §8.21 (HA-2) の二択は head_good に確定し ε ≥ σ₀^𝒢、
§8.23 (FL22-1) の各 admissible pair は liminf β_n ≥ σ₀^𝒢(その pair の中心域)> 0
— chart 水準の σ₀(χ, c₀) > 0 と σ₀ = 0 枝の空性は**中心の一様有界性 (U) の下で
のみ**主張し、無条件には主張しない [R-P6 R1-01]((FB-3)(FB-6)(i))、(iv) 床は c₀
witness にも K_χ(c₀) threshold にも依らないので (FL22-1) の量化外だった c₀ → 0
列にも成立。あわせて witness 型(head_floor_
certificate-v1、good_witness-v1.2、head_outcome-v1.2)を versioned 拡張として
登録する。**非主張**: 受理済み節の状態変更(§8.21 二択の注記、§8.23 (FL22-1) の
正枝確定の記録、§8.28 (DF-1)(DF-2) の注記、§8.33 lane 表、§8.34/§8.35 の記録、
§8.36 α — すべて P7)、consumer の v1.2 置換(P7)、有効定数、分母側(carrier 床
m_C・vanish_flag・ρ ≤ r_{S,n}・source_in_core)、Remez/T3b/T3c(§8.38 Q1: (OB-3)
は比の上界なので床だけでは閉じない)。受理済み本文は不変。

**(FB-0) 対象 object(§8.39 の identity chain の消費)**:
- **f_n^{raw} := F̃_n/‖F̃_n‖_ℱ、F̃_n = F_n/D_n**(§8.39 (IC-0): F_n = Σ_{j≤4} c_{j,n}
  e^{q_{j,n}} は raw 4 原子和(§8.21 (HA-5) 規約)、D_n は §8.3 (F2²-4) の枝別
  因子の monic gcd(deg ≤ 2)、F̃_n は entire)。**ζ_n ∈ D̄(t₀, R_col)**((IC-4) —
  §8.21 (HA-1) の中心域、(CC-6a) の raw 中心)。**β_n := ‖J⁹_{ζ_n} f_n^{raw}‖**
  (§8.21 (HA-1)、§8.28 (DF-1) 同文 — ℂ¹⁰ の Euclid norm、§8.43 (JF-0))。
- (IC-3): 原子パラメータ π_n ∈ Π = {|A_j| ≤ a, |B_j| ≤ b}、(a, b) = (1 − δ_ℱ, R_ℱ) は
  §8.10 (B3-1) の standing 束縛(standard_box_premise — §8.22 (CC-5) で record
  生成時に検証)。chart は §8.28 (DF-0′) の安定化により countersequence の部分列
  上で固定、よって (a, b) は列に沿って一定((IC-3) の記述を消費 — 再導出しない)。
- (IC-5): §8.21 (HA-1)(HA-2) / §8.23 floor_input-v1 / §8.31 head_outcome-v1.1
  (frame_input-v2.3 の interior | boundary 両 variant — 同一 constructor) /
  §8.35 (OB-1)–(OB-3) の β_n は**同一 object** f_n^{raw}・同一 ζ 列(checked_same_
  provenance)。本 packet はこの表を消費し、consumer ごとに別の議論はしない
  (boundary variant の箱・中心域も (IC-5) 第 3 行の同一 constructor による)。
- 中心域(**pair ごとの object** [R-P6 R1-01]): §8.21 (HA-1)・§8.23 (FL22-1)・
  §8.39 (IC-4) の型は、各 admissible pair(列)の ζ 列をその pair の compact 中心域
  D̄(t₀, R_col) に置き、t₀ は window_geometry / zf_anchor から参照する。**chart 内の
  全 pair が共通の中心域を持つという制約は受理済み型に無い**。1 本の列に沿っては
  中心域は固定((HA-3) の ζ_n → ζ_* の抽出が前提)。本節の床はその列の (t₀, R_col)
  に依存する((FB-6)(i))。

**(FB-1) 所属と床(全 n)**:
*所属*: §8.44 (QI-0) の包含 sigma0_family ⊂ 𝒢 を f_n^{raw} に適用する。
D_n = ‖d_n‖₂·D̂_n(D̂_n の係数 ∈ S⁵)と書くと
  f_n^{raw} = (F_n/(‖F̃_n‖_ℱ·‖d_n‖₂)) / D̂_n、
分子は V_{π_n} の元(π_n ∈ Π、V_{π_n} は線形空間)、商は entire((IC-0))。よって
**f_n^{raw} は 𝒢 の単位元**(‖f_n^{raw}‖_ℱ = 1)。
*床*: §8.44 (QI-6) の inf は 𝒢 の単位球面全体と D̄ 全体にわたるので
  **β_n = ‖J⁹_{ζ_n} f_n^{raw}‖ ≥ σ₀^𝒢(a, b, t₀, R_col) > 0(全 n)**
— §8.44 (QI-7) の系を (IC-5) の object に当てたもの。各 n で成立し(eventual
ではない)、threshold(§8.23 (FL22-1) の K_χ(c₀) threshold N^{(k)}、§8.22 (CC-3)
の c₀ witness、§8.28 (DF-0′) の eventual 条件)を一切要しない。∎
*(FL22-3) との整合*: (FL22-3) が消費する床は (FL22-1) の chart 床 σ₀(χ, c₀)/2
(eventual 半減規約)であり、本節の σ₀^𝒢 とは**別の量**(同一視しない — luna
R-P6 R1 non-blocking; 両者の関係は (FB-3))。(FB-1) の床は列ごとに全 n で
β_n ≥ σ₀^𝒢 を与えるので、(FL22-3) の eventual 床の代わりに列ごとに消費できる
(P7 で接続を記すときは両者を区別する)。**(FL22-3) は変更しない**(半減規約は
carrier 側 m_C に引き続き必要)。

**(FB-2) §8.21 (HA-2) への供給**: (HA-2) の二択 head_good(liminf_n β_n =: ε > 0)/
head_overflow(β_n → 0)は、(FB-1) により **常に head_good**: liminf_n β_n ≥
σ₀^𝒢 > 0、よって **ε ≥ σ₀^𝒢**(等号は非主張 — §8.43 (JF-2) [R-P4 R1-01] と同じ)。
head_overflow(β_n → 0)は (IC-5) の object からは構成不能 — head_overflow_
candidate(§8.21 (HA-4))・head_overflow_candidate-v1.1(§8.31)の field「β_n → 0
の記録」が充足できない(型の事実)。(HA-3) の weak/compact-open 極限 f_* と
ord_{ζ_*} f_* ≤ 9 は従来どおり成立し、さらに J⁹_{ζ_n}f_n^{raw} → J⁹_{ζ_*}f_*((HA-3)
の計算)より **‖J⁹_{ζ_*} f_*‖ ≥ σ₀^𝒢**。(HA-2) の括弧「ε は列ごとの存在のみ
(chart 一様下界は T2c の義務)」は、(FB-1) により**列一様(n に依らず、c₀ に
依らない)の下界 σ₀^𝒢 が供給された**状態になる — §8.21 本文への注記は P7。

**(FB-3) §8.23 (FL22-1) への接続(pair ごとは無条件、chart 水準は条件付き)
[R-P6 R1-01]**: (FL22-1) は
  σ₀(χ, c₀) := inf{ liminf_n β_n^{raw}(θ, ζ) : admissible pair(χ 枝一定、c₀
  witness ≥ c₀、ζ 列 ⊂ その pair の D̄(t₀, R_col)) }
の二択(σ₀ > 0 / σ₀ = 0 の対角列)を立てる。
(i) *pair ごと(無条件)*: 各 admissible pair の raw defect 列は (IC-5) の object
((IC-5) 第 2 行: floor_input-v1 の raw_restatement と head_outcome-v1 ref)なので
(FB-1) により **liminf_n β_n ≥ σ₀^𝒢(a, b, t₀, R_col) > 0**(t₀ はその pair の中心)。
したがって**どの admissible pair も単独では β → 0 を実現しない**(各 pair の
(HA-2) は head_good — (FB-2))。
(ii) *chart 水準(条件付き)*: σ₀(χ, c₀) ≥ inf_{pair} σ₀^𝒢(a, b, t₀(pair), R_col) で
あり、右辺の正値性は中心の一様性を要する。**条件 (U)**: χ の admissible pair 族の
中心が一様有界 sup_{pair}|t₀| ≤ T(全 pair が共通の中心域を持つ場合を含む)。
(U) の下では inf の単調性(D̄(t₀, R_col) ⊂ D̄(0, T + R_col))より
  **σ₀(χ, c₀) ≥ σ₀^𝒢(a, b, 0, T + R_col) > 0(全 c₀ > 0)**
で σ₀ = 0 枝は空: 「β < 1/k を実現する添字」は k > 1/σ₀^𝒢(a, b, 0, T + R_col) で
存在しないので対角列 (θ^{(k)}_{n_k}, ζ^{(k)}_{n_k}) は構成不能、§8.34 fl22_1_record-v1
(realized_diagonal の source authority)は instance を持たず、§8.35 (OB-5) の
realized_input は空。**(U) なしでは σ₀ = 0 枝・fl22_1_record-v1・realized_input の
空性を結論しない**(本 packet は T の存在も (U) の evidence 型も主張しない)。
§8.34/§8.35 の記録の書き換えは P7(条件付き橋と not_proven 記録は保持 — §8.38 Q3)。
(iii) *注記(非主張 — P7 の検討項目)*: (FL22-1) の対角列は「T2b-i の head_overflow
枝の実現」として §8.21 の入力になる。(HA-1)–(HA-3) はその ζ 列を単一の compact
中心域に置いて ζ_n → ζ_* を抽出するので、対角列が head_overflow_candidate の型を
満たす(単一の中心域 D̄(t₀, R_col) を持つ)なら、ζ_{n_k} ∈ D̄(t₀^{(k)}, R_col) ∩
D̄(t₀, R_col) ≠ ∅ より |t₀^{(k)}| ≤ |t₀| + 2R_col、すなわち (U) が対角列に沿って
成立し (ii) が適用できる。この読みが受理済み型から導けるかの判定と、必要なら (U)
の evidence 型の登録は P7 の義務(本節は主張しない)。

**(FB-4) c₀ → 0 lane**: (FL22-1) は「pair ごとに c₀^{(k)} → 0 となる列は本量化の
対象外」とし、その routing を violation_sequence 型で T3 側(§8.28 deep-flat lane、
§8.33 の vanishing / order_drop context の lane)に送っている。(FB-1) の床は c₀
witness・K_χ(c₀) 所属・vanish_flag のいずれも仮定しない(𝒢 の定義に係数の条件は
無く、(QI-6) の inf は単位球面全体)。よって **c₀ → 0 列(interior vanishing・
boundary vanishing・boundary order_drop の各 context)でも β_n ≥ σ₀^𝒢(全 n)**:
§8.28 (DF-1) の二択(選択部分列上の f_n^{raw} — (CC-6a) identity を必須 field に
持つ)も head_good に確定し、(DF-2) の σ_df := ε は **σ_df ≥ σ₀^𝒢** を満たす
(§8.28 冒頭の「chart 一様性は主張しない」という留保は**分子側では**解消 —
§8.28 への注記は P7)。これが consult #25 表 P6 の「c₀ → 0 lane を含む量化の
確認」。**carrier 側は不変**: 分母の床 m_C(χ, c₀, ρ)・vanish_flag = none・
ρ ≤ r_{S,n} eventual・source_in_core は本節の対象外で、§8.38 Q1 のとおり
(OB-3) は比の上界なので、分子床だけでは二窓比の下界(Remez/T3b/T3c)は出ない。

**(FB-5) 型(versioned 拡張 — 定義のみ、consumer 置換は P7)**:
  `head_floor_certificate-v1 := (chart ref((a, b) = (1 − δ_ℱ, R_ℱ) の standing
   束縛 ref — (IC-3)), centre_domain ref((t₀, R_col) — (IC-4)), floor ref
   (σ₀^𝒢(a, b, t₀, R_col) > 0 — §8.44 (QI-6)), identity_chain ref(§8.39 (IC-5) 表
   と checked_same_provenance), membership ref((FB-1) 所属), all_n_flag := true
   (eventual ではない))`
  `good_witness-v1.2 := good_witness-v1.1(§8.31)に field uniform_floor_ref
   (head_floor_certificate-v1)と検証 ε ≥ σ₀^𝒢 を追加したもの(他 field —
   frame_input-v2.3 ref・ζ 列 ref・ε 下界 ref・weak/compact-open 極限記録・
   ord_{ζ_*} ≤ 9 の記録 — 不変; v1.1 の定義本文は不変)`
  `head_outcome-v1.2 := head_good(good_witness-v1.2)`(head_overflow variant は
  (IC-5) の入力からは構成不能なので v1.2 には持たない — (FB-2) の型の事実;
  v1 / v1.1 の両 branch 型は保持)。
consumer への置換(§8.21 (HA-6)、§8.23 floor_input-v1、§8.28 (DF-1)、§8.33
(N8)/(N8′)、§8.34/§8.35)は **P7 の義務**。

**(FB-6) 注記**:
(i) **中心域の依存** [R-P6 R1-01]: σ₀^𝒢 は列(pair)ごとの (t₀, R_col) に依存し、
受理済み型は chart 内の pair に共通の中心域を課さない((FB-0))。よって (FB-1)
(FB-2)(FB-4) は列ごとの床で閉じ、chart 水準の主張((FB-3)(ii))だけが条件 (U)
(sup|t₀| ≤ T)を要する。(U) の下での共通床は inf の単調性(D̄(t₀, R_col) ⊂
D̄(0, T + R_col))による σ₀^𝒢(a, b, 0, T + R_col) > 0。T の存在・(U) の evidence
型・(FB-3)(iii) の読みの判定は非主張(P7)。
(ii) **chart 有限性**: (a, b) は有限個の chart の standing 束縛から定まり
(§8.43 (JF-3))、部分列上では (DF-0′) で単一 chart に固定される。
(iii) **§8.44 (QI-7) が P6 に課した 4 義務の消込み**: identity chain の消費 →
(FB-0)(FB-1); chart 固定 → (FB-0) 第 2 項 + (ii); c₀ → 0 lane を含む量化 →
(FB-4); (HA-2) への witness 供給 → (FB-2)(FB-5)。
(iv) **§8.38 Q3 の対応表(P7 の作業項目の列挙 — 本節は実施しない)**: §8.21 の
二択に対する強化補題 = (FB-2); §8.23 (FL22-1) の正枝確定 = (FB-3)(ii)(条件 (U)
の判定・evidence 型の登録込み — (FB-3)(iii)); §8.33 L9/L13/L20/L27 の空性 =
(FB-2)+(FB-4)((N8)/(N8′) の head_overflow 出口が列ごとに構成不能 — interior /
boundary、bounded / vanishing / order_drop の全 context、無条件); §8.34–8.35 は
条件付き橋と not_proven 記録を保持し、countersequence_lane 入力は無条件に空、
realized_diagonal 入力は (U) 条件付きで空として扱う; §8.36 α の不要化は
countersequence 側では無条件、realized_diagonal 側では (U) 条件付き(判断は P7 /
orange); §8.37 v1.1 は維持。

**(FB-7) 検算**: 新規計算なし(型と接続のみ)。商族の診断は §8.44 (QI-9)、純原子
は §9 CENTRE-PROBE。

**(FB-8) 出力契約**:
  `beta_floor_link-v1 := (対象 object (FB-0), 所属と全 n 床 (FB-1): β_n ≥ σ₀^𝒢(a, b,
   t₀, R_col), (HA-2) 供給 (FB-2): head_good・ε ≥ σ₀^𝒢・‖J⁹_{ζ_*}f_*‖ ≥ σ₀^𝒢,
   (FL22-1) 接続 (FB-3): pair ごと liminf β_n ≥ σ₀^𝒢 > 0(無条件)、chart 水準
   σ₀(χ, c₀) ≥ σ₀^𝒢(a, b, 0, T + R_col) > 0 と σ₀ = 0 枝の空性は条件 (U) 付き,
   c₀ → 0 lane (FB-4): σ_df ≥ σ₀^𝒢, 型 (FB-5): head_floor_certificate-v1 /
   good_witness-v1.2 / head_outcome-v1.2, 注記 (FB-6): 中心域の読み・chart 有限性・
   義務の消込み・P7 の作業項目)`
consumer: P7(状態変更と consumer 置換)。**scope(非主張)**: §8.21/§8.23/§8.28/
§8.31/§8.33/§8.34/§8.35/§8.36 の本文・状態の変更、consumer の v1.2 置換、有効
定数、carrier 側の床・routing、Remez/T3b/T3c、中心の有界性 T、人間による査読は
未実施。

**受理記録(R-P6、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `9f2498a`
REQUEST_CHANGES(blocking 1: (FL22-1) の chart 水準 σ₀(χ, c₀) > 0 と対角列・
fl22_1_record-v1・(OB-5) realized_input の空性は無条件には導けない — 受理済み型
(§8.23 (FL22-1)、§8.39 (IC-4))は admissible pair ごとに中心域 D̄(t₀, R_col) を持ち
(t₀ は window_geometry / zf_anchor 参照)、chart 内で共通にする制約が無い;
non-blocking: (FL22-3) の σ₀(χ, c₀)/2 と σ₀^𝒢 は別の量 — 適用 `78c9e70`: (FB-3) を
pair ごと無条件 (i) + chart 水準は条件 (U) 付き (ii) + 非主張の注記 (iii) に再構成、
(FB-0)(FB-6)(FB-8)・目的を整合 [R-P6 R1-01])→ **R2 `78c9e70` ACCEPT**(blocking 0;
luna の確認: 受理済み量化は中心域を pair ごとに持ち、列内では固定・chart 全体
では共通中心域を要求しない — (FB-3)(i) は無条件、(ii) は sup|t₀| ≤ T 限定で円板の
包含から共通床、(U) 無しの正値性・空性は明示的に否定; 所属は (IC-0)–(IC-3) +
(QI-0)、gcd の係数球面再正規化、(QI-6) の単位球面全体の床から全 n; (IC-5) は
boundary variant 込みで参照のみ; (HA-2) head_good・ε ≥ σ₀^𝒢・(HA-3) 弱極限 jet
下界; countersequence_lane は単一列の candidate を要するので列ごとの床で排除、
realized_diagonal は (U) 条件付き — 区別は正しい; c₀ witness・K_χ(c₀)・vanish_flag
非依存、carrier 側対象外、(OB-3) 上界の留保; 型は versioned 拡張で consumer 置換は
P7; b0f1fee..HEAD で受理済み本文不変、tests 31 passed)。**R2 non-blocking(受理後
の注記 — 本文は不変、P7 で明確化)**: (FB-3)(iii) の「対角列に沿って (U) が成立し
(ii) が適用できる」は範囲が曖昧 — (ii) の (U) は chart の全 admissible pair の条件
だが、(iii) が抑えるのは選ばれた対角列の pair だけ。対角列だけへの共通床を同じ
単調性で得る意味なら矛盾排除に足りる — P7 でこの区別を明確にする。 **主張の
性格**: 型と接続の記録 + 証明ドラフト(複数 LLM の fixed-SHA 査読のみ・人間による
査読は未実施)。

**注記(2026-11-10、P6-CENTRE-RESCOPE — 本文・受理記録は不変)**: 本節 (FB-0)–(FB-8) の現行利用範囲と versioned 型の
現行正本は §8.54(列共通床・head_good の確定は列単位の中心 evidence 付きに限定)。

### 8.46 GC-5-SIGMA0-P7 ROUTE-UPDATE(overflow lane 空性の消費 — 注記・versioned adapter・台帳更新 — **accepted、R-P7 R3 ACCEPT、fixed SHA `6590fe1`**)

**目的**: consult #25 経路 ④ の第 7 packet(§8.38 表 P7、§8.38 Q3 の対応表、
orange GO 2026-11-05「先へ進んで」)。P6(§8.45、受理 `78c9e70`)の
beta_floor_link-v1 を受理済みの route 表・依存台帳に消費させる。数学的主張は
2 つだけ — **(A)** countersequence lane L9/L13/L20/L27 の空性(無条件)、**(B)**
realized_diagonal が型を満たす head_overflow_candidate を与えないこと(橋の型の
仮定 = 単一 compact 中心域の下)— で、残りは既存節への日付つき注記(本文不変;
§8.21/§8.23/§8.28/§8.33/§8.34/§8.35 は accepted、§8.36 は drafted — [R-P7 R1-02])、
versioned adapter の登録、§4 台帳の更新。**非主張**: C₂₂ の存在、T3b/T3c/
C0-COORD/ROUTE-PROD、(FL22-1) の chart 水準の正値性(条件 (U_chart) 付きのまま)、
L8 の再型付けの実施、α の撤回、有効定数。§8.21–§8.45 の本文は不変。

**(RU-0) 入力と記号**: §8.45 beta_floor_link-v1((FB-1) 全 n 床、(FB-2) head_good・
ε ≥ σ₀^𝒢、(FB-3)(i) pair ごと無条件 /(ii) chart 水準 (U) 付き /(iii) 注記、(FB-4)
c₀ → 0 lane、(FB-5) 型)、§8.44 (QI-6)(単調性: 中心域の包含で床は非増加)、§8.39
(IC-5)、§8.34 (OV-1) の constructor 分離(head_overflow_candidate の構成箇所は
countersequence lane と realized_diagonal の 2 系統のみ — luna R-T2COV1 R1 確認)。
記号: **(U_chart)** := χ の admissible pair 族の中心の一様有界性 sup_{pair}|t₀| ≤ T
(§8.45 (FB-3)(ii) の (U)); **(U_seq)** := 1 本の列に沿った中心の有界性(luna
R-P6 R2 non-blocking の区別 — 以下で明確化)。

**(RU-1) (A) countersequence lane の空性(無条件)**: §8.33 (RC2-2) の L9/L13/
L20/L27 は (N8)/(N8′) の head_overflow 出口から t2cov_handoff に落ちる lane
(context: L9 = bounded interior (N8′)、L27 = bounded boundary (N8)、L13 =
vanishing boundary (N8)、L20 = order_drop boundary (N8))。(N8)/(N8′) の消費
object は選択部分列上の **1 本の** f_n^{raw} 列(§8.32 (N8′): (CC-6a) の raw
defect・ζ_n 列・raw_restatement・checked_same_provenance — (N8) と同一; §8.28
(DF-1))で、ζ_n ∈ D̄(t₀, R_col) は §8.21 (HA-1) の単一 compact 中心域((U_seq) は
型から自動)。よって §8.45 (FB-1)(FB-2) がそのまま適用でき、**全 n で β_n ≥
σ₀^𝒢(a, b, t₀, R_col) > 0、(HA-2) は head_good、head_overflow_candidate(-v1.1) は
field「β_n → 0 の記録」を充足できず構成不能**。context(bounded / vanishing /
order_drop、interior / boundary)に依らない(§8.45 (FB-4): c₀ witness・K_χ(c₀)・
vanish_flag を使わない)。∎
  `lane_emptiness-v1 := (lanes := {L9, L13, L20, L27}, node := (N8) | (N8′),
   reason := head_floor_certificate-v1(§8.45 (FB-5))による β_n ≥ σ₀^𝒢 > 0
   (全 n)⟹ head_overflow の記録が構成不能, scope := route_context-v2.1 の全
   context(bounded_chart_context-v2 interior | boundary、vanishing_chart_
   context-v2、order_drop)・入力 ptn22_countersequence-v1.2, proof := 本 (RU-1)
   + §8.45 (FB-1)(FB-2)(FB-4))`
帰結: t3_gate-v1.2 の terminal **t2cov_handoff は到達不能**(番号と terminal 定義
は保持 — 空 lane の番号保持は §8.33 L15/L16/L17 の前例)。§8.34 (OV-1) の
countersequence_lane constructor は入力を持たず、`unresolved_head_overflow
(COUNTERSEQUENCE_ORIGIN)` は生成されない。
**scope の注意(consult #26 Q4 — §8.47)**: lane_emptiness-v1 は route_context-v2.1 の
**型付き入力**(1 本の列、§8.21 (HA-1) の compact 中心域)について述べる。中心が
逃げる違反列が §8.26 (RS-1) から context / head をそもそも構成できるかは別問題で、
構成できなければ L21-v2 の CTX-MISSING / REF-MISSING に残る(§8.33 (RC2-2))。本
packet は元の全 countersequence に対する producer coverage を主張しない(CENTRE-
COVER の義務 — §8.47)。「無条件」は型付き入力の条件を維持した意味である。

**(RU-2) §8.33 (RC2-6) の読み(本文不変)**: (RC2-6) の閉包 statement は「T3c・
T3b・T2c-ov が各 handoff lane で矛盾を導き、かつ nogo / unresolved が生じなければ
C₂₂ が存在する」。(RU-1) により t2cov_handoff lane は空なので **T2c-ov の条件は
空虚に充足**される。T3c(L8, L12-v2, L19-v2, L26)・T3b(L6, L7, L11, L17, L18,
L25)・nogo(L2, L14)・unresolved(L21-v2, L22, L23, L24, L28)の条件は**不変**。
(RC2-6) は書き換えず、versioned 型で記録する:
  `route_closure-v2.1 := route_closure-v2(§8.33 (RC2-7))に lane_emptiness-v1 ref
   を付加したもの(lane 表・terminal 割当・L21-v2 の tag 一覧は不変; (RC2-6) の
   条件のうち T2c-ov 項が空虚に充足されることの ref)`

**(RU-3) (B) realized_diagonal — 橋の型の仮定の下での空性と、chart 水準の条件**:
(i) §8.23 (FL22-1) の σ₀ = 0 枝の対角列 (θ^{(k)}_{n_k}, ζ^{(k)}_{n_k}) は「T2b-i の
head_overflow 枝の実現として head_overflow_candidate を構成」し T2c-ov へ送られる。
候補の型と橋の仮定はいずれも**単一の compact 中心域**を前提とする: §8.21 (HA-1)
「中心列 ζ_n ∈ D̄(t₀, R_col)」、(HA-4) の ζ_n 列 ref はその列、§8.35 (OB-3)「固定
半径 r > 0(compact 中心域 D̄(t₀, R_col) の r-近傍が compact)」、(OB-4) の ζ_* の
抽出。対角列がこの型を満たすなら ζ^{(k)}_{n_k} ∈ D̄(t₀^{(k)}, R_col) ∩ D̄(t₀, R_col)
≠ ∅ より **|t₀^{(k)}| ≤ |t₀| + 2R_col =: T_diag**(これは **(U_seq)** — 対角列に
沿った有界性であって (U_chart) ではない)。各要素は 𝒢 の単位元で中心が
D̄(0, T_diag + R_col) 内なので、§8.44 (QI-6) の inf の単調性より β^{(k)}_{n_k} ≥
σ₀^𝒢(a, b, 0, T_diag + R_col) > 0 — β < 1/k(k → ∞)と矛盾。よって **σ₀ = 0 枝
から型を満たす head_overflow_candidate は構成できない**: §8.34 fl22_1_record-v1
は型を満たす candidate の source として instance を持たず、§8.35 overflow_bridge-v1
の realized_input は居住しない(**(OB-5) の not_proven 記録は空虚な条件付き橋と
して保持**)。∎
(ii) **残るケース(pre-existing gap — 本 packet は解決しない)**: σ₀(χ, c₀) = 0 だが
対角列の中心が非有界で候補が型を満たさない場合。(FL22-1) はこのとき fail-closed
に停止し、床も候補も出ない。原因は (FL22-1) の量化が pair 間の中心域の一様性を
課していないこと(luna R-P6 R1-01)。chart 水準の正値性 **σ₀(χ, c₀) > 0 は (U_chart)
条件付きのまま**(§8.45 (FB-3)(ii))。
(iii) **(U_chart) が効く場所 — L8(分子)と (FL22-2)(c)(分母)**: §8.26
certificate_adapter により floor_witness-v1.floored は「chart 一様(admissible pair
全体の inf)」で、fixed_chart_floor は restrict_to_selector でそれを選択部分列上に
落とす制限 adapter。一方、消費側(§8.23 の列-矛盾 schema、T3c)が必要とするのは
「選択部分列上の eventual 床のみ」(同節)で、head_floor_certificate-v1 はまさに
列ごとの床(全 n)を与える。**分母側も同じ位置量化を含む**(consult #26 Q5(3)、
§8.47): §8.23 (FL22-2)(c) の carrier 床 m_C も全 pair の inf を対角化して t_m → t_*
(W̄ compact)としており、pair を横断する対角列の点の有界性は型から出ない(M_C =
C_R の依存域も同様)。したがって **閉じ方は 2 通り(設計判断 — orange; Sol #26 は
(b) + CENTRE-COVER を推奨)**: (a) admissible pair の versioned 拡張(centre_uniform
evidence: sup|t₀| ≤ T)で (FL22-1)(FL22-2) の chart 定数を回復する — ただし (U_chart)
を供給する受理済み節は無い(§8.47 Q1); (b) fixed_chart_floor の入力を sequence 形に
再型付けする: 分子 = head_floor_certificate-v1(全 n 床)、分母・上界 M_C・ν・
geometry・raw/provenance の field は §8.26 fixed_chart_floor の既存 field を §8.28
(DF-3)(DF-4) の列形式で保持(head_floor_certificate-v1 単体は代替にならない — luna
R-P7 R1 non-blocking、§8.47 Q1)、violation_sequence.fixed_chart・handoff・route
closure の参照まで versioned に接続(deep_flat_floor が既に sequence 形であることと
整合、countersequence は 1 本の列なので十分)。本 packet はどちらも実施しない
(§4 T2c 行に open item として登録)。

**(RU-4) versioned adapter(定義のみ)**:
  `head_outcome_adapter-v1.2 : (IC-5) 入力(f_n^{raw} 列、ζ_n 列 ⊂ D̄(t₀, R_col)、
   chart ref)→ head_outcome-v1.2 = head_good(good_witness-v1.2)`
(constructor: §8.45 (FB-2) により常に head_good; good_witness-v1.2.uniform_floor_
ref := head_floor_certificate-v1、ε 下界 ref := liminf β_n ≥ σ₀^𝒢; 他 field は
§8.21 (HA-6) / §8.31 の既存 constructor から)。consumer(置換は参照の付け替えのみ、
各節本文は不変 — (RU-5) の注記で記録): §8.21 (HA-6) head_outcome-v1 / §8.31
head_outcome-v1.1 の消費者((N8)/(N8′)、§8.23 floor_input-v1 の head_outcome ref、
§8.28 (DF-1))は v1.2 を読んでよい(v1 / v1.1 は保持)。

**(RU-5) 既存節への注記(append-only、各節末尾、本文は不変; §8.21/§8.23/§8.28/
§8.33/§8.34/§8.35 は accepted、§8.36 は drafted・R-A1 R2 差し戻し中 [R-P7 R1-02])**:
本 commit で次の 7 節の末尾に「注記(2026-11-05 — SIGMA0 P7、本文は不変)」を追加
する(各 6 行以内、P6/P7 の項目への参照のみ [R-P7 R1-01][R1-03])—
§8.21(二択は (IC-5) 入力で常に head_good、ε ≥ σ₀^𝒢、candidate 構成不能 —
(RU-1)(RU-4))、§8.23((FL22-1) の pair ごとの床は無条件、chart 水準は (U_chart)
付き、σ₀^𝒢 と σ₀(χ, c₀)/2 は別の量、L8 の open item — (RU-3))、§8.28((DF-1) は
head_good、σ_df ≥ σ₀^𝒢 — (RU-1))、§8.33(L9/L13/L20/L27 空 lane、t2cov_handoff
到達不能、(RC2-6) の T2c-ov 条件は空虚に充足 — (RU-1)(RU-2))、§8.34
(countersequence_lane 入力なし、realized_diagonal は型を満たす candidate なし —
(RU-1)(RU-3))、§8.35(overflow_bridge-v1 の入力は居住せず、not_proven 記録は
空虚な条件付き橋として保持、critical path 外 — (RU-3))、§8.36(drafted — 型付き
候補については α の overflow 生成目的は対象を失った; 状態保持、撤回は orange 判断)。各注記は §8.45/§8.46 の項目
番号を参照するのみで新しい主張を含まない。

**(RU-6) §4 台帳の更新(本 commit)**: SIGMA0 行(P7 drafted)、T2c-ov 集約行
(open(集約)→ 入力なし — critical path 外、(A)/(B) の区別)、T2c-ov-1 / T2c-ov-2 行
(accepted のまま + 注記 pointer)、α1 / α2 行(型付き候補については対象を失った — 状態は
保持、撤回は orange 判断)、T2c 行((FL22-1) chart 水準の (U_chart) open item と L8 の
閉じ方 2 案)。

**(RU-7) C₂₂ への残課題(非主張 — §8.38 Q3 と同じ)**: T3b(scale-covariant floor)、
T3c(source/anchor 接続)、C0-COORD、ROUTE-PROD、unresolved lane L22/L23/L24/L28、
(U_chart) の閉じ方(L8 分子・(FL22-2)(c) 分母)と中心 coverage(CENTRE-COVER)の裁定 —
§8.47。**overflow lane の退役は C₂₂ の証明ではない。**

**(RU-8) 検算**: 新規計算なし。

**(RU-9) 出力契約**:
  `route_update-v1 := (lane_emptiness-v1 (RU-1), route_closure-v2.1 (RU-2),
   realized_diagonal の判定 (RU-3): 型を満たす candidate なし(橋の仮定 = 単一
   compact 中心域の下)・chart 水準は (U_chart) 付き・(U_chart) の open item(L8 と
   (FL22-2)(c))と 2 案, scope の注意 (RU-1): 型付き入力限定・producer coverage は
   非主張,
   head_outcome_adapter-v1.2 (RU-4), 注記 7 件の一覧 (RU-5), §4 更新 (RU-6),
   残課題 (RU-7))`
**scope(非主張)**: C₂₂、T3b/T3c/C0-COORD/ROUTE-PROD、(U_chart) の成立、L8 の
再型付けの実施、α の撤回、有効定数、人間による査読は未実施。

**受理記録(R-P7、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `c442162`
REQUEST_CHANGES(blocking 3、全部手続き: §8.23 注記が 6 行上限超過、(RU-5) が drafted
の §8.36 を「受理済み節」と呼称、§8.23/§8.35 注記に P6/P7 参照を超える記述 — 適用
`47f8c55`、同 commit で consult #26 の限定((RU-1) の型付き入力限定の scope、(RU-3)(iii)
の分母側 (FL22-2)(c) と (b) の field 構成)を反映し §8.47 を追加)→ R2 `47f8c55`
REQUEST_CHANGES(blocking 3、手続き: §4 α1/α2 行が α 全体の退役と読める、§4 T2c/
SIGMA0 行が設計理由・推奨を再記述、§8.35 注記の参照先 — 適用 `6590fe1`)→ **R3
`6590fe1` ACCEPT**(blocking 0; luna の確認: §4 の P7 追記は状態と参照のみで α1/α2 の
状態維持、§8.35/§8.36 注記の参照、(RU-1) の 4 lane と context が (RC2-2) に一致し主張は
型付き入力内の空性と t2cov_handoff 到達不能に限定・全 countersequence の producer
coverage は非主張、(RU-2) は T2c-ov 条件の空虚な充足のみ、(RU-3)(i) の円板交差からの
中心上界と (QI-6) の単調性・結論は型付き候補限定、(RU-3)(ii) の残余ケースと (U_chart)
条件の維持、(RU-3)(iii) は L8 と (FL22-2)(c) の双方・2 案とも未実施、v1.2 adapter は
versioned で既存 consumer 本文不変、注記 7 件は各節末尾への純挿入(5–6 行)で注記前
本文は 78c9e70 と同一・§8.45 (FB-0)–(FB-8) 不変、tests 31 passed)。blocking 計 6 件は
すべて手続き(数学的 0 件)。 **主張の
性格**: 台帳・型の更新 + 証明ドラフト 2 件(型付き入力限定; 複数 LLM の fixed-SHA 査読
のみ・人間による査読は未実施)。

**注記(2026-11-10、P7-CONSUMER-CORRECTION — 本文・受理記録は不変)**: 本節 (RU-0)–(RU-9) の現行の読みと versioned 型の現行正本は
§8.55(P6 の項の引用は §8.54 の列単位の中心 evidence 付きの契約で読む; lane 空性の scope は維持)。

### 8.47 GC-5-SIGMA0 CONSULT-26 CENTRE-COVERAGE((U_chart)/L8 の閉じ方と中心 coverage — consult #26 設計記録、packet 未起草)

**consult #26(Sol gpt-6.1-sol high、2026-11-05、read-only、HEAD `c442162` = P7 起草版・
査読中)の記録** — 設計判断であって fixed-SHA 受理の代替ではない。問いは §8.46
(RU-3)(iii) の (U_chart)/L8 の閉じ方 2 案、(RU-3)(ii) の残るケースの実在性、残課題の
順序と見積、最大リスク、§8.44–8.46 の過大表現の有無。原文は
C:/tmp/rf-review/sol-consult26-uchart.md(repo 外)。

- **Q1(閉じ方)**: 推奨は **(b)**(fixed_chart_floor の sequence 形への再型付け)。
  確認した consumer(§8.26 (RS-3) certificate_adapter の selected_sequence 統一、§8.29
  (RC-5)(RC-6)、§8.33 (RC2-2) L8・(RC2-5)(RC2-6)、§8.23 (FL22-3)–(FL22-5)、T3c の
  schema 義務)は数学的には**選択した 1 本の列に沿った床**で足りる — (FL22-5) の
  対偶・chain 消費にも全 admissible pair 共通の σ₀ は必須ではなく、任意の違反列の
  部分列で R_{n_k}(s_{n_k}/L_{C,n_k})⁹ ≤ B_seq < ∞ が eventual に出れば違反度の発散と
  矛盾する(B_seq は列依存でよい)。条件 2 つ: **任意の違反列を処理できること**
  (compact 中心域を持つ列だけを対象に全配置の C₂₂ を結論しない)、§4 の C₂₂ =
  max_{finite routes}[…] に列依存定数をそのまま代入しない(列矛盾で各 route の一様
  有界性を得るか、一様定数の存在を直接導く)。**head_floor_certificate-v1 単体は
  fixed_chart_floor 全体の代替ではない**(供給は分子の床のみ — carrier 床・上界・ν・
  geometry・raw/provenance field は引き続き必要)。(b) の最小形: 分子 = §8.45 (FB-5)
  の全 n 床、分母 = §8.28 (DF-3) の列形式の証明を interior L8 にも適用、ν と identity
  = (DF-4) と既存 selector/provenance 規則、floor_certificate だけでなく violation_
  sequence.fixed_chart・handoff・route closure の参照まで versioned に接続(deep-flat
  の証明が c₀ → 0 を使わないこと — §8.28 (DF-3a)、§8.32 (RS2-1) — と整合)。**(a)** は
  条件付きで sound だが安くない: 元の χ の全 pair に (U_chart) を供給する節は無い
  (§8.2 (BRF-2) RECENTER は cell の held 化で絶対位置の上限ではない、(BRF-4) の
  radial cutoff T は χ のみに依存しない、§8.16 (PS-4) の |W| ≤ 1 は直径制約、§8.37
  (WA-7) の t₀ = center(A) は固定だが全 anchor の位置を有界化しない、§8.22 (CC-3)
  の compact chart 因子に窓の絶対位置は無い、§8.39 (IC-2) の β は raw Fock 座標)。
  χ, T を固定して pair 全体に同じ T を課すなら成立するが制限族の定理で、各 pair
  固有の T では (U_chart) にならず、全 T の無限被覆から元の C₂₂ は回復しない。
- **Q2(残るケースの実在)**: **絶対 jet 床の中心位置についての一様化は一般に
  不可能** — 例: 固定箱内の純原子 f(z) = (1 − α²)^{1/4} e^{−αz²/2}(0 < α < 1、
  ‖f‖_ℱ = 1、f ∈ 𝒢)は実数 T → ∞ で ‖J⁹_T f‖ → 0(各導関数は多項式 × 減衰
  Gaussian)。constructor の表記問題ではない。ただし一原子例を real programme の
  完全な admissible 2|2 witness としては未検証で、(FL22-1) の σ₀ が実際に 0 になる
  とは断定しない — 正確には「accepted geometry はその可能性を排除していない」。
  C₂₂ との関係: §8.16 (PS-1) の g は共通の非零解析因子に不変なので、絶対 Fock
  正規化後の jet が遠方で小さいことと weighted 二窓比の破綻は別 — **σ₀ = 0 だけ
  から C₂₂ 不存在は出ない**; 原因が共通 envelope の減衰なら、絶対床に課した一様性
  は証明手段として強すぎる可能性; ただし中心逃避する違反列を処理できない限り、
  元の量化域に対する C₂₂ は未証明。「型を満たす candidate が無いから未処理の配置
  も無い」と読むのは誤り。
- **Q3(順序)**: 中心 coverage の点検 → (b) → C0-COORD(3–5R)→ ROUTE-PROD(3–4R)
  → T3b(6–10R 維持)→ T3c(4–7R 維持)。C0-COORD / ROUTE-PROD の内容は新しい
  分子床では解消しない。T3b の head_to_sigma は簡単になる(分子の σ₀/2 eventual
  半減は不要 — β_n ≥ σ₀^𝒢 が全 n)が、carrier 床の eventual 半減・rescale 後 jet の
  scale 重みと正規化の接続・source と core の分離(§8.37 (WA-5))は残る。T3c の
  分子側は source 中心列が 1 つの compact 域に収まるなら (QI-6) を直接適用できて
  簡単になる(core → source の jet 床の輸送が薄れる)。既知 4 項目計 16–26R、(b)・
  P7 残レビュー・中心 coverage 点検込みで 20–35R; 中心逃避に新しい解析補題が要る
  ならこの枠に収まらない。
- **Q4(最大リスク)**: 「型付き列の空性」を「元の全違反列の排除」に昇格させる
  こと。§8.46 (RU-1) は compact 中心域を持つ (N8)/(N8′) 入力について sound だが、
  §8.26 (RS-1) の開始型は全窓を共通 compact 域に収める field を列挙していない。
  中心が逃げる違反列から head/context を構成できなければ、それは overflow lane
  ではなく **L21-v2 の CTX-MISSING / REF-MISSING に残り得る**(§8.33 (RC2-2))。
  有限 chart label の安定化は非有界な位置パラメータを安定化しない。L8 修復後に
  C₂₂ を早まって宣言する危険。
- **Q5(§8.44–8.46 の限定)**: (1) §8.44 (QI-1)–(QI-6) は読んだ限り整合(P1–P4 の
  独立再証明ではない)。(2) §8.45 (FB-1)–(FB-3) の区別は適切; (FB-4) の「chart 一様性
  の留保は分子側では解消」は**固定した中心域について**と明記すべき((FB-6)(i) と
  合わせれば読める)。(3) §8.46 (RU-3)(iii) の「(U_chart) が効く場所 = L8」は**狭
  すぎる**: §8.23 **(FL22-2)(c)** も全 pair の inf を対角化した後 t_m → t_*(W̄ compact)
  としており、各 pair の W が compact でも別 pair を横断する対角列の点が有界とは
  限らない; M_C = C_R の依存域も同じ点検が必要 — 同じ位置量化の問題が carrier 側
  にもある((b) では分母も列形式へ落とすのが安全)。(4) §8.46 (RU-1)–(RU-3) の
  空性は型付き入力について支持; 「無条件」はその入力型の compact 中心域条件を
  維持した意味で、元の全 countersequence に対する producer coverage の証明まで
  済んだ意味にはできない。

**packet 案(Sol、見積は独立レビューの往復数・成功保証ではない)**:
| packet | 内容 | 見積 |
|---|---|---|
| P7-SCOPE | 型付き lane 空性と全 countersequence coverage の境界を明記して P7 を完了 | 1–3R |
| CENTRE-COVER | RS-1 → context/head の中心域 producer を監査し、中心逃避の行先を確定 | 1–2R |
| L8-SEQUENCE-FLOOR | (b): 分子の全 n 床 + DF-3/DF-4 の列形式を interior に接続、consumer 型を更新 | 2–4R |
| C0-COORD | 係数変換記録と canonical object の一致、L23 排除 | 3–5R |
| ROUTE-PROD | norm による side 決定、L22/L24/L28 の接続 | 3–4R |
| T3b-FLOOR / HOP | carrier floor と scale-neutral cover を主張単位で分割 | 計 6–10R |
| T3c-SOURCE / CLOSE | source 接続後、全 lane の矛盾と C₂₂ 存在を統合 | 計 4–7R |
CENTRE-COVER で不足が確定した場合は中心正規化または逃避列処理の解析 packet を
別途設計(元の量化域を狭めるだけの修復は採らない)。**未検証(Sol)**: 中心逃避・
σ₀ = 0 を実現する全 field 付きの real 2|2 admissible witness、P1–P4 の完全な独立
再査読・数値診断の再実行・切断誤差、T3b/T3c の成立、C₂₂ の存在・有効値、外部
論文との照合、テスト実行。

**本節の状態**: 設計記録。担当 Claude の読み(裁定は orange): Sol の Q4/Q5(4) は
§8.46 の「無条件」を型付き入力(compact 中心域を持つ列)に限定して読む注記を
要求しており、P7 の受理記録または P7-SCOPE で明記する。Q2 の一原子例は手計算で
確認(‖e^{−αz²/2}‖²_ℱ = Σ_m C(2m, m)(α²/4)^m = (1 − α²)^{−1/2})。(b) + CENTRE-COVER は
3–6R で α 路線より安い。次の GO 候補: P7-SCOPE(P7 受理記録への注記で代替可)→
CENTRE-COVER → L8-SEQUENCE-FLOOR。

**追記(2026-11-06 — CENTRE-COVER 監査、並列 Fable session、read-only、HEAD `47f8c55`;
report `C:/tmp/wigner-splat-centrecover-20261105/report.md`(repo 外、222 行)— 設計記録、
本文は不変、不等式・C₂₂・逃避 real 列の実在は何も主張しない)**:
- **監査結果(型の事実)**: (1) 中心域 D̄(t₀, R_col) を**産出する**受理済み field /
  constructor は無い — t₀ の実体は要素ごとの d10_witness-v1.t₀ = center(S_zf,n)(v1.1
  は zf_anchor-v1.center(A))、§8.21 (HA-1) の単一円板は**前提**、§8.39 (IC-4) / §8.45
  (FB-5) で field 化されたが埋め手が無い; t₀,n は §8.28 (DF-0′) で安定化されない(実数値
  は対象外); R_col は「chart 定数」の参照のみ。(2) 中心逃避列(liminf_n |t₀,n| = ∞)は
  chart 枝で head_outcome-v1.x が構成不能 → §8.33 **L21-v2 unresolved(CTX-MISSING |
  REF-MISSING)** に残り、L8 / L9 / L13 / L20 / L27 / T3b / T3c には入らない — §8.46
  (RU-1)(RU-2) は不変、(RC2-6) は閉包条件未充足で C₂₂ 不結論。(3) carrier 側: §8.23
  (FL22-2)(c) と M_C = C_R は (U_chart) を要する(consult #26 Q5(3) 正); **追加発見**:
  列形式 §8.28 (DF-3)(c)(d) も t_m → t_* ∈ W̄(compact)・C_R を使うので、(b) の分母の
  列形式化には (U_seq) 型 evidence を型で運ぶ必要がある。(4) (U_seq) を産出する型は
  無い; 最小 versioned 拡張案 = centre_bound_evidence-v1(cs_selector ref、T、要素ごとの
  t₀ identity ref、導出域 D̄(0, T + R_col)、checked_same_provenance)+ centre_dichotomy-v1
  (bounded | escaping、liminf 二択)+ unresolved_tag-v1.3(CENTRE-ESCAPE)+ chart_context_
  pre-v2.1; 有界枝は §8.44 (QI-6) の単調性で受理済み本文から閉じる(β_{n_k} ≥ σ₀^𝒢(a, b,
  0, T + R_col) 全 k、T は列依存; 分母側も W̄ ⊂ [−T−1, T+1] compact で (DF-3)(c)(d) 逐語)。
  (5) (U_chart) を定義で消費する箇所は L8・(FL22-2)(c) のほか (FL22-3)/(FL22-5) の
  headline、§8.24 (TS-2) の κ(χ)・m̄_C(χ, c₀)、§4 T3c 行の C₂₂ 式、(OB-2)/(OV-5)(空虚
  経路); (RC-5)(RC-6)(RC2-5)(RC2-6)・§8.26 certificate_adapter・(FL22-4) は列形式で足りる。
- **中核の unknown [両読み]**: standing 束縛(原子箱)の座標規約 — **読み A**(t₀ 中心
  座標: §8.6 (N-0)(0a) の x := t − t₀、§8.10 (B3-1)、§8.25 (LF-0)(LF-2) の B_j^{(t₀)} と
  box_fit、「窓の位置 t₀ の一様 bound は不要(T₀ を撤廃)」)と **読み B**(絶対座標:
  §8.39 (IC-2)(IC-4)、§8.43 (JF-0) の ρ₀ = |t₀| + R_col、§8.44 (QI-0)(QI-2)、§8.45 (FB-0))
  で割れている。受理済み σ₀^𝒢 は |t₀| を含むので、読み A を採っても gap は消えず形が
  変わる(欠ける field が要素ごとの box_fit 型 evidence になり、P2–P6 を t₀ 中心座標で
  再述する新補題が要る — 報告 (N3); 平行移動は Fock unitary だが線形係数を動かし箱を
  保たない — 報告 (N1)(α))。
- **packet 案(監査)**: CENTRE-COVER-1(型の監査の登録 + centre_dichotomy / centre_
  bound_evidence / CENTRE-ESCAPE tag / chart_context_pre-v2.1 の versioned 登録 + 座標
  規約の裁定の固定、1–2R、proof claim なし)→ CENTRE-COVER-2(有界枝の列床 sequence_
  floor_input-v1 — 分子は (FB-1)+(QI-6)、分母・上界・ν は (DF-3)(DF-4) 逐語、1–2R)→
  L8-SEQUENCE-FLOOR (b)。**新補題が要るもの(非主張)**: 逃避枝の閉じ方(床では閉じ
  ない — 候補は Weyl 平行移動共変の正規化か遠方窓補題 [推測])、C₂₂ の T 非依存(窓
  位置に制限のない (PS-7) の量化域)、読み A の場合の P2–P6 再述、逃避する real 2|2
  countersequence の実在。
- **設計判断(orange)**: ① 座標規約 A / B(必要なら luna 裁定)、② 逃避枝を L21-v2 の
  tag に留めるか constructor 付き unresolved lane L29 として表に出すか、③ ζ 列の producer
  を CENTRE-COVER に含めるか T3c に残すか。**未確認(監査)**: FR の K_{δ,R} と RECENTER
  の定義(本 file に無い)、2|2 chain の R_col の定義と W_n ⊂ D̄(t₀,n, R_col) の成立、
  (ZF-2) の J_k と §8.2 の I_k の包含、逃避 real 列の実在、head_outcome の構成段((N1) か
  (N8) か)、§8.27 (OS-1)–(OS-4)・§8.19 (AD22-2) は未読。

**追記 2(2026-11-06 — 座標規約の luna 裁定と orange 裁定、設計記録、本文・受理記録は不変)**:
- **luna 裁定(gpt-6-luna xhigh、fixed-SHA `47f8c55`、read-only、adjudication = packet review では
  ない — ACCEPT/REQUEST_CHANGES なし; 原文 `C:/tmp/wigner-splat-centrecover-20261105/luna-
  adjudication-coord.md`、prompt 同 folder、依頼は centre-cover session; 独立性申告「受理履歴は
  今回の読みを拘束しない」)**: (Q1) standing 束縛の座標規約は **both, used by different packets**
  — K2/FR の K_{δ,R} は絶対変数、§8.25 (LF-0)(LF-2) は t₀ 中心係数、§8.10 (B3-1) の「§8.6
  規約」が箱の座標まで定めるかは本文で決まらず、「全 admissible configuration で t₀ 中心係数に
  課す」と明記した受理済み文は無い → **未確定**。(Q2) §8.25 (LF-2) `from_standard_box_premise`
  は絶対読みでは無条件に sound と確認できない(中心化後の線形係数は B_j + A_j t₀; 箱に入るのは
  変換後係数が bound を満たす要素のみで、それを検査するのは `explicit` 経路); 「T₀ を撤廃」
  [R-T3A0 R2-02] は standing class 全体への主張としては維持できず、t₀ 中心 box_fit を持つ要素
  への限定が要る — fail-closed の適用制限ではなく**受理済み constructor の欠落**(versioned
  訂正対象)。(Q3)(i) §8.45 (FB-1) の「全 n」は固定 t₀ の一列の床、(FB-3)(ii) の (U) 条件付けは
  正しい; (ii) 中心逃避列の最初の sequence-level 障害は head_outcome-v1.1 の前提 §8.21 (HA-1)
  → chart_context_pre-v2 不成立 → **L21-v2 CTX-MISSING**(REF-MISSING ではない; standard_box_
  premise / frame_input-v2.3 / carrier_witness-v2 は要素ごとに構成可能; (BRF-4) の T は組立上限で
  chart 定数ではない); (iii) §8.46 (RU-1) の scope 注は正しいが、§8.45 (FB-0) の「1 本の列に
  沿っては中心域は固定」は型から自動ではなく、(FB-1)(FB-2)(FB-3)(i) と P6 受理記録の同趣旨は
  固定中心域または一様中心 evidence を持つ列に限定すべき。(Q4) (a) 座標規約の versioned 注記
  ((B3-1)/(CC-5)/(IC-3))は必要; (b) SIGMA0 の列共通床には単一共通中心域または sup_k|t₀,n_k| ≤ T
  の列ごと evidence、T3a0 には要素ごとの box_fit evidence が別途要り、後者は前者を代替しない;
  (c) 新 tag は不要(CTX-MISSING で表せる、細分化は診断上の設計選択); (d) 再スコープ対象 =
  T3a0 (LF-2) 継承 constructor と「T₀ 撤廃」、SIGMA0 (FB-0)(FB-1)(FB-2)(FB-3)(i) と P6 受理記録。
  (Q5) 未確認: 補題・証明の正否、(QI-6) の正値性、(CC-5) の解析計算、T3a0 定理本体、全
  consumer・schema・tests、D2/D3 の指定箇所以外。
- **review-cadence 上の扱い**: (Q2)(Q3)(iii) の訂正・再スコープは「主張の撤回と台帳の書き換え」
  = fixed-SHA review packet(docs/review-cadence.md; 注記では閉じない)。本追記は裁定の記録で
  あり、撤回・再スコープ・訂正は実施していない。
- **orange 裁定(2026-11-06、AskUserQuestion)**: ① Sol consult #27(centre-cover session 起草の
  中立 brief: 規約 α/β/第三案、絶対床 σ₀^𝒢 vs 比形床、訂正 packet の束ね方、逃避列の吸収、残
  packet 列と R 見積; Sol の自己関与(#25/#26)申告を要求)を**送る**; ② 座標規約は **B(絶対
  Fock 変数)** を採る(担当 Claude の推奨根拠: K2 の K_{δ,R} は絶対変数、§8.22 (CC-5) の検証は
  record 生成時で窓に先立つ、SIGMA0 P2–P6 は絶対座標; Sol #27 の回答後に再提示); ③ 訂正
  packet の束ね方は Sol #27 Q3 に従う; ④ 新 tag CENTRE-ESCAPE は登録しない(逃避枝は centre_
  dichotomy の escaping record を L21-v2 CTX-MISSING の欠落 field 列挙に添付する案 — 型は未登録)。
  CENTRE-COVER-1 の起草は Sol #27 の回答まで保留(GO 済みの内容「裁定済み規約の固定」の前提が
  変わったため)。
- **C0-COORD**: 並列 session の branch `claudeCloud/c0-coord-packet-406924` で §8.48 受理(R-C0 R2
  ACCEPT、fixed SHA `6300dcb`、2R)→ 本 branch へ統合 `6ba67ba`(v0.29.174; luna 統合確認 1R:
  ACCEPT(integration faithful、luna gpt-6-luna xhigh、fixed-SHA `6ba67ba`、read-only — §8.48 は `185407c` と 24,906 byte・SHA-256 一致、§4 行 193 byte 一致、§11 v0.29.171–173 の本文一致、参照先 §8.19/8.22/8.24/8.26/8.28/8.30/8.32/8.33 は 47f8c55..da23d59 で不変、31 passed; 非 blocking: 数学の再査読と repo 外の数値検算は対象外; 原文 `C:/tmp/rf-review-c0/luna-c0-merge.md`)。§8.48 の chart_context_pre-v2.2 が最新なので、CENTRE-COVER の中心 evidence 拡張は
  v2.2 の上(v2.3)に置く(設計メモ、未登録)。**名前の注意(luna 統合確認の非 blocking 注記)**:
  追記 1 の「chart_context_pre-v2.1」は監査の仮名で、§8.33 (RC2-0) に同名の型は無い(同節が
  定義するのは route_context-v2.1 / base_context-v2.1 と chart_context_pre-v2 の variant)—
  以後この仮名は使わず v2.3 で登録する。

**追記 3(2026-11-06)**: consult #27(§8.49)で Sol 自身が本節の Q5(2)(FB-1〜FB-3 の区別の評価)を
不十分、費用評価「(b) + 監査 3–6R」を撤回と再評価。本節の記録は当時のまま保存し、現行判断は
§8.49 を正本とする。

### 8.48 GC-5-C0-COORD C0-COORDINATE-IDENTITY(係数座標の可換な変換記録と canonical ĉ̃ object — L23 の型上空性 — **accepted、R-C0 R2 ACCEPT、fixed SHA `6300dcb`**)

**目的**: §4 C0-COORD 行の実装(Sol consult #22 Q5「今やる — 等式ではなく可換な
変換記録」= §8.33 追記、§8.47 Q3「C0-COORD の内容は新しい分子床では解消しない」、
orange 2026-11-05 の並列 session 許可)。§8.32 (N2)-v2 [R-T3A5 R2-04] は「(CC-3) の
sequence-level 下界と c₀(config_n) → 0 の両立不能」を、(CC-3) の係数球上の c_a・
§8.19 scalar absorption 後の c̃・§8.30 (AT-2) coef_vector の座標同一性が identity ref
による検証を持たないとして撤回し、当該組合せを L23(C0-INCONSISTENT)で fail-closed に
止めた(§8.33 (RC2-2)(RC2-6))。本 packet は 3 つの係数 vector の**等式ではなく可換な
変換記録**を型化し((C0-1))、compact chart 上で absorption scalar が上下一様に離れる
ことを原子 norm 公式から示し((C0-2))、(AT-2) の interior / boundary と canonical 係数
ĉ̃ の非退化を対応付けて (CC-3) の c₀ witness に座標を明示した producer を与え
((C0-3))、(CC-3) 側の witness と c0_witness-v2 が**同一の canonical object** を identity
ref で参照する versioned 型を登録し((C0-4))、その入力では interior_floor.present ∧
vanishing_c0 が構成不能 — **L23 が型上空** — であることを示す((C0-5))。数学的主張は
(C0-5) の 1 つ、(C0-2)(C0-3) はその初等補題(新しい解析はない)。**非主張**: §8.33
lane 表・注記・route_closure の書き換え(別 packet)、boundary ∧ bounded_c0 lane
(L24–L27)の空性と §8.32「独立な 2 軸」の読みの改訂((C0-3)(ii) に観察として記録 —
別 packet 候補)、C₂₂、SIGMA0 系(§8.45–§8.47)との接続、ROUTE-PROD、(AT-2) 内部定義
(代表選択・正規化)の再定義、at_representative-v1 の producer coverage、有効定数の
最適性。受理済み本文は不変。

**(C0-0) 入力・記号・対象域**:
- **対象列**: route_context-v2.1(§8.33 (RC2-0))の chart 枝 — 各要素が
  atlas_witness-v2.chart(label, boundary_record-v1)(§8.30 (AE-1))を持つ config 列
  {θ_n}、interior / boundary の両 variant。**(AT) index** {n_j} :=
  degeneracy_metadata-v1.index((AT) 対角安定化部分列 — sequence-level の単一 object、
  §8.33 (N1′)・base_context-v2.1.checked_same_metadata)。
- **類 = 原子**: chart 枝では §8.30 (AE-0) の lower_rank_exact が偽 — child 恒等零で
  なく Σm_i = 4、すなわち各 child の 2 原子が active 類として生き残る。child 内原子数
  ≤ 2 なので within-child merge は無く、terminal_ledger-v1 の各 active 類は 1 原子で、
  exact 合算値はその原子の元係数(γ_{a,a₀} = 0)。以後、係数 vector の添字を原子
  label a ∈ {11, 12, 21, 22} で統一し、**c̄_n := (c̄_{a,n})_a**(terminal_ledger-v1 の
  active entry の exact 値 — exact 0 は prune → lower_rank_exact へ exit するので chart
  枝では全成分非零)。boundary chart も各要素 rank 4(§8.31 (BC-0) — 極限退化であって
  exact 退化ではない)。§8.30 [R8-01] の「merged class では合算値から逆算できない」は
  chart 枝では merge が無いので生じない。
- **原子規約**: §8.21 (HA-5) — q(ξ; z) = (A/2)z² + Bz、ξ = (A, B)、定数項なし(定数は
  係数側)、Fock 可容 |A| < 1。**N(ξ) := ‖e^{q(ξ;·)}‖_ℱ**。閉形(norm 公式 —
  `docs/2026-08-02-gaussian-border-rank-closure--wip.md` §1、2026-08-02 査読で検算済み):
  **N(ξ)² = (1 − |A|²)^{−1/2} exp[(|B|² + Re(A B̄²))/(1 − |A|²)]**、同所の下界
  |B|² + Re(AB̄²) ≥ (1 − |A|)|B|² ≥ 0 より **N(ξ) ≥ 1**。
- **箱**: Π(a, b) := {ξ : |A| ≤ a, |B| ≤ b}(閉、0 < a < 1)。raw 原子は Π(1 − δ_ℱ, R_ℱ)
  (§8.9 追記 / §8.10 (B3-1) の standing 束縛 — §8.22 (CC-5) standard_box_premise で
  record 生成時に検証)。T2b-0 変換後原子は **Π(a′, b′)、a′ := 1 − δ_ℱ²/2、b′ := C_B =
  R_ℱ/Δ + 2R_ℱ/√Δ(Δ := δ_ℱ(2 − δ_ℱ))**(§8.22 (CC-5) — 変換後 4 原子は K_{δ_ℱ²/2, C_B}
  に属す; §8.31 (BC-1) により boundary variant も同一 constructor)。
- **T2b-0 gauge と吸収 scalar**(§8.19 (AD22-2)): U_n は FR 文書 §8.4 の gauge(pivot を
  真空へ移す affine metaplectic 変換、位相固定)で、その変換則と位相固定 section は
  `docs/2026-08-02-gaussian-border-rank-closure--wip.md` §9.1 (G8-b)(G8-e)(R-G8 R2
  ACCEPTED、fixed SHA `dc76258`)。(G8-b)「U ∈ {R(φ), D(β), S(ζ)} は正規化原子を位相を
  除いて正規化原子へ移す: U Φ̂(ξ) = (位相)·Φ̂(U·ξ)」を生成元の積へ帰納的に適用すると、
  任意の gauge 群元 V と ξ について **V e^{q(ξ)} = s^V(ξ) e^{q(V·ξ)}、|s^V(ξ)| =
  N(ξ)/N(V·ξ)**(e^{q(ξ)} = N(ξ)Φ̂(ξ) を代入するだけ)。T2b-0 の **s_{a,n} :=
  s^{U_n}(ξ_{a,n})**(scalar_absorption_table の entry)、**ξ′_{a,n} := U_n·ξ_{a,n}**
  (transformed_atom_table の entry)— いずれも common_gauge_record-v1.1 の exact field。
- **(AT-2) coef_vector**: c^{AT}_n := atlas_witness-v1.1.coef_vector(§8.30 (AE-1) —
  (AT-2) 第 1 項目「係数 vector (c_a): common gauge quotient 後単位球に正規化」の内部
  object への identity ref、添字 = 原子 label)。**D := {a : lim_j c^{AT}_{a,n_j} = 0}**
  (極限は {n_j} に沿って存在 — degeneracy_metadata-v1)、flag = (D ≠ ∅)。本 packet は
  (AT-2) の内部定義(代表選択・正規化 norm)を再定義しない(§8.30 [R8-02] の扱いを
  維持)。
- **common gauge 群**: G_c := ℂ^× × G、G = 位相・R・D・S が生成する unitary 群(affine
  metaplectic 群 — `docs/2026-08-02-gaussian-border-rank-closure--wip.md` §1.5)。λV ∈ G_c の
  作用で係数は c_a ↦ λ s^V(ξ_a) c_a。共通 scalar λ は全成分に等しく掛かり、その modulus は
  下の 𝒩 で落ち、位相は共通の単位 modulus 因子として残る(成分の絶対値には影響しない —
  §8.19「g は共通 scalar gauge 不変」と同じ理由)。
- **記法**: 非零 v ∈ ℂ⁴ に対し **𝒩(v) := v/‖v‖₂**。非零 scalar 列 r = (r_a) に
  diag(r)v := (r_a v_a)_a。**𝒩(diag(r)𝒩(v)) = 𝒩(diag(r)v)**(共通正 scalar 1/‖v‖₂ が
  落ちるだけ — 正規化と diagonal 変換の可換性)。𝒩(λw) = (λ/|λ|)𝒩(w) なので、以下の
  𝒩 を含む等式は**共通の単位 modulus 因子を除いて**(射影的に)読む — 本 packet の全主張は
  成分の絶対値 |·_a| と min_a|·_a| のみを使い、位相には依存しない。(AT-2) の単位球の
  norm が ℓ² でない
  可能性に備え、**ĉ^{AT}_n := 𝒩(c^{AT}_n)**(ℓ² 再正規化 — 方向は同じ、ℂ⁴ 上の norm
  同値により成分の消滅 ĉ^{AT}_{a,n_j} → 0 ⟺ c^{AT}_{a,n_j} → 0 で、D は不変)。

**(C0-1) canonical object と可換な変換記録(型)**:
  `canonical_coef-v1 := (列 {θ_n} ref(**列単位の object** — 各 n の値は下の producer で
   定まる), 各 n の producer := (step0_record ref, terminal_ledger-v1 ref(c̄_n — (C0-0);
   §8.30 (AE-0) の射影), common_gauge_record-v1.1 ref(s_n、ξ′_n)), **c̃_n := diag(s_n) c̄_n**
   (scalar absorption 後 — §8.24 の c̃ と同一の演算定義), **ĉ̃_n := 𝒩(c̃_n)**(列 (ĉ̃_n)_n を
   1 つの object として登録), 添字規約 = 原子 label, 座標 = 変換後原子 e^{q(ξ′_{a,n})}
   (unnormalized)の係数, 正規化 = ℓ²(位相は共通単位因子を除いて — (C0-0) 記法))`
  — **「ĉ 座標」の単一 authoring location**。§8.24 c0_witness-v1 の ĉ := c̃/‖c̃‖₂ と
  c₀(config) := min_k|ĉ_k|、§8.25 c0_witness-v2 の ĉ_{k_min} / ĉ_mate、§8.22 (CC-3) の
  係数単位球 {|c_a| ≥ c₀ ∀a} 上の c は、すべてこの object を指す(§8.24 は同じ演算定義を
  文で述べ、(CC-3) は同じ球上の量を述べている — 本文不変、以後 identity ref で参照する)。
  interior / boundary の両 variant で構成可能(入力は ledger と gauge record のみ)。
  `at_representative-v1 := (V_n ∈ G の ref((AT-2) が係数 vector を読む common gauge 代表の
   unitary 部 — identity を含む; 共通 scalar 部は記録不要), 原子ごとの scalar 表
   s^{AT}_{a,n} := s^{V_n}(ξ_{a,n})(exact 値 ref), 代表原子パラメタ表 ξ^{AT}_{a,n} :=
   V_n·ξ_{a,n}, **box evidence**: 閉箱定数 (a^{AT}, b^{AT}) と ξ^{AT}_{a,n} ∈ Π(a^{AT},
   b^{AT})(全 a, n)の検証 ref, checked_at: **c^{AT}_n ∝ diag(s^{AT}_n) c̄_n**
   (atlas_witness-v1.1.coef_vector の値との比例の照合 ref — 比例定数は共通 scalar と
   (AT-2) の正規化))`
  — (C0-3)(iii) の**必須入力**(fail-closed: 供給されなければ c0_seq_witness-v1 は構成
  不能)。(AT-2) の代表が raw config 自身(V_n = id)なら s^{AT} ≡ 1、ξ^{AT} = ξ、
  (a^{AT}, b^{AT}) = (1 − δ_ℱ, R_ℱ) で standard_box_premise から自動構成できるが、本 packet
  は**この読みを (AT-2) の定義として主張しない**(供給は atlas 側の記録に依る — producer
  coverage は非主張)。
  `coef_transform_record-v1 := (canonical_coef-v1 ref, at_representative-v1 ref, **r_n :=
   (s_{a,n}/s^{AT}_{a,n})_a**(非零), checked_commute: **ĉ̃_n = λ_n 𝒩(diag(r_n) ĉ^{AT}_n) かつ
   ĉ^{AT}_n = λ_n^{−1} 𝒩(diag(r_n^{−1}) ĉ̃_n)、|λ_n| = 1**(共通単位因子 — λ_n = |μ_n|/μ_n、
   μ_n := checked_at の比例定数))`
  — 可換図式: c̄_n から出る 2 本の矢(diag(s_n) → 𝒩 と diag(s^{AT}_n) → 𝒩)が diag(r_n) →
  𝒩 で結ばれる。checked_commute は (C0-0) の可換性から演算定義上の恒等式(ĉ̃_n =
  𝒩(diag(s_n)c̄_n) = 𝒩(diag(r_n) diag(s^{AT}_n) c̄_n) = λ_n 𝒩(diag(r_n) ĉ^{AT}_n) — 最後の
  等号は 𝒩(diag(s^{AT}_n) c̄_n) = λ_n ĉ^{AT}_n、λ_n = |μ_n|/μ_n)で、検証は演算定義の照合。3 つの vector(ĉ^{AT}_n、c̃_n、ĉ̃_n)は**等しくない**(一般に ĉ^{AT}_n ≠
  ĉ̃_n)。主張するのは可換図式と r_n の一様評価 (C0-2) だけである。

**(C0-2) absorption scalar の二側一様評価(compact chart)**: coef_transform_record-v1 に
対し、全 a, n で
  **κ_− := 1/N_max(a′, b′) ≤ |r_{a,n}| ≤ N_max(a^{AT}, b^{AT}) =: κ_+**、
  **N_max(a, b) := (1 − a²)^{−1/4} exp(b²/(2(1 − a)))**。
*証明*: (C0-0) より |s_{a,n}| = N(ξ_{a,n})/N(ξ′_{a,n})、|s^{AT}_{a,n}| = N(ξ_{a,n})/
N(ξ^{AT}_{a,n})。よって **|r_{a,n}| = N(ξ^{AT}_{a,n})/N(ξ′_{a,n})** — raw 原子の N(ξ_{a,n})
は相殺し、raw 箱は使わない。閉形で Re(AB̄²) ≤ |A||B|² より |B|² + Re(AB̄²) ≤ (1 + |A|)|B|²、
ゆえに ξ ∈ Π(a, b) で N(ξ)² ≤ (1 − a²)^{−1/2} exp((1 + a)b²/(1 − a²)) = (1 − a²)^{−1/2}
exp(b²/(1 − a)) = N_max(a, b)²。(C0-0) の N ≥ 1 と併せ、ξ^{AT}_{a,n} ∈ Π(a^{AT}, b^{AT})
(at_representative-v1 の box evidence)、ξ′_{a,n} ∈ Π(a′, b′)((CC-5))から
1/N_max(a′, b′) ≤ |r_{a,n}| ≤ N_max(a^{AT}, b^{AT})。∎
  **κ := κ_−/κ_+ = 1/(N_max(a′, b′)·N_max(a^{AT}, b^{AT})) ∈ (0, 1]** — chart 定数(δ_ℱ、R_ℱ、
  a^{AT}、b^{AT} の明示式; 最適性は非主張。(C0-6)(2) で N_max が箱の角で到達されることを
  確認)。(CC-3) の chart 型(SEP / CONF / 単原子)の因子は評価に入らない(scalar は原子
  ごとの箱のみで決まる)。

**(C0-3) 非退化の対応**:
(i) **成分ごとの二側不等式**: unit vector v と κ_− ≤ |r_a| ≤ κ_+ に対し u := 𝒩(diag(r)v)
は ‖diag(r)v‖₂ ≤ κ_+ より |u_a| = |r_a||v_a|/‖diag(r)v‖₂ ≥ κ_−|v_a|/κ_+ = κ|v_a|; r^{−1} の
帯は [1/κ_+, 1/κ_−] で比は同じ κ なので |v_a| ≥ κ|u_a|。checked_commute に適用して(単位
因子 λ_n は絶対値に影響しない)全 n, a で
  **κ|ĉ^{AT}_{a,n}| ≤ |ĉ̃_{a,n}| ≤ κ^{−1}|ĉ^{AT}_{a,n}|**、特に
  **κ·min_a|ĉ^{AT}_{a,n}| ≤ c₀(config_n) = min_a|ĉ̃_{a,n}| ≤ κ^{−1}·min_a|ĉ^{AT}_{a,n}|**。
(ii) **D の一致**: {n_j} に沿って |ĉ̃_{a,n_j}| → 0 ⟺ ĉ^{AT}_{a,n_j} → 0 ⟺ a ∈ D。よって
**interior(flag = false)⟺ liminf_j min_a|ĉ̃_{a,n_j}| > 0**、**boundary(flag = true)⟹
c₀(config_{n_j}) → 0**。後者は、同じ議論が boundary ∧ bounded_c0 lane(L24–L27)の居住性
にも関わることを示唆する — **観察であって本 packet の主張ではない**(導出・登録・§8.32
「独立な 2 軸」の読みの改訂は別 packet — scope; §8.32 の記述は identity record を持たない
型についてのもの)。ĉ̃_{n_j} 自身の収束は使わない(絶対値と liminf のみ)。
(iii) **(CC-3) witness の canonical 座標版(producer)**: interior のとき lim_j ĉ^{AT}_{a,n_j}
=: ℓ̂_a ≠ 0(全 a)、**m := min_a|ℓ̂_a| > 0**、有理下界 m_ℚ ∈ ℚ(0 < m_ℚ ≤ m)を取る。∃J:
j ≥ J ⟹ min_a|ĉ^{AT}_{a,n_j}| ≥ m_ℚ/2 ⟹ (i) より **c₀(config_{n_j}) ≥ κ m_ℚ/2**。
  `c0_seq_witness-v1 := (canonical_coef-v1 ref, (AT) index {n_j} ref(degeneracy_metadata-v1.
   index), coef_transform_record-v1 ref, flag = false の ref, m_ℚ と J の evidence(極限成分
   の非零性 — degeneracy_metadata-v1 の D = ∅ と同じ極限), **r_seq ∈ ℚ_{>0}(r_seq ≤
   κ m_ℚ/2)**, 主張: j ≥ J ⟹ min_a|ĉ̃_{a,n_j}| ≥ r_seq)`
  — §8.22 (CC-3) の「atlas chart 枝(係数退化 flag = false)の部分列は正規化係数の極限が
  非零なので liminf|c_a| > 0 — c₀ witness(有理下界 ref)…当該列は十分先で K_χ(c₀) に
  入る」の**座標を明示した版**(c₀ := r_seq、列は j ≥ J で K_χ(r_seq) に入る)。(CC-3)
  本文は flag((AT-2) 座標)から係数球(ĉ̃ 座標)の下界を導いており、その橋が本項の κ
  である。boundary では構成不能(§8.30 boundary_record の c₀ witness = absent、§8.31
  (BC-4) と整合)。

**(C0-4) identity ref と versioned 型**(各節本文は不変 — versioned 置換、前例
frame_input-v2 → v2.1 [R-T2BII R1-02]):
- `c0_witness-v2.1 := c0_witness-v2(§8.25)+ (canonical_ref := (canonical_coef-v1 の列
  object ref, 添字 n), checked_canonical: c₀(config_n) = min_a|ĉ̃_{a,n}| かつ k_min・ĉ_mate が
  同じ ĉ̃_n から読まれていることの照合 ref)` — constructor は v2 と同一入力(terminal_ledger / step0・
  scalar_absorption_table・transformed_atom_table・AT-2 判定)+ canonical_coef-v1。他 field
  不変。interior / boundary の両方で構成可能。
- `interior_floor-v1.1 := present(K_χ(c₀) inf ref(§8.22 (CC-3) — 値は §8.31 (BC-2) の
  λ_χ), c0_seq_witness-v1)(interior variant のみ)| absent(boundary variant のみ)` —
  §8.31 (BC-6) の interior_floor の「c₀ witness ref」を canonical 座標の typed witness に
  置換したもの。interior で c0_seq_witness-v1 が構成できない(at_representative-v1 が供給
  されない)場合は interior_floor-v1.1 自体が構成不能 = 下の v2.1 は構成不能で、当該列は
  v2 の型に留まる(fail-closed; §8.31 の「absent ⟺ boundary」は保存)。
- `carrier_witness-v2.1 := carrier_witness-v2(§8.31 (BC-6))の interior_floor を
  interior_floor-v1.1 に置換したもの(他 field 不変)`。to_carrier_v1(§8.31)は v2.1 にも
  同文で適用(floor_checked の論証 ref := interior_floor-v1.1.present の K_χ(c₀) inf ref、
  §8.23 floor_input-v1 の c₀ witness の payload := (r_seq, J))。
- `checked_canonical_identity := (列の全要素の c0_witness-v2.1.canonical_ref が**同一の列
  object**(canonical_coef-v1)を指すことの ref 同一性(interior / boundary 共通), interior
  では加えて c0_seq_witness-v1.canonical_ref がその同じ列 object を指すことの ref 同一性,
  追加 ref 分の checked_same_provenance)` — 不成立 = constructor 不成立。
- `chart_context_pre-v2.2 := chart_context_pre-v2(base は v2.1 — §8.33 (RC2-0))の
  c0_witness-v2 列 ref を c0_witness-v2.1 列に、carrier_witness-v2 ref を carrier_witness-
  v2.1 に置換し、checked_canonical_identity を追加したもの(他 field 不変)`。bounded /
  vanishing の v2.2 版は pre-v2.2 に (N2) の出力を加えたもの(§8.32 (RS2-0) 同文)。
- **単一 authoring location**: ĉ 座標の値の定義は canonical_coef-v1 のみ。§8.24「座標の
  同一性は定義で固定」の文は本 object への参照として読み、以後の packet は値を再定義せず
  ref で参照する(§8.22 / §8.24 / §8.25 / §8.31 / §8.32 の本文は不変)。これが §8.32
  [R2-04] の撤回理由(identity ref の欠如)を解消する。

**(C0-5) 帰結 — L23 の型上空性**:
  `c0_interior_consistency-v1.1 := (carrier_witness-v2.1.interior_floor-v1.1 ∈ {present,
   absent}, (N2) の c0_dichotomy-v1 判定 ∈ {bounded_c0, vanishing_c0}(selector 込み),
   checked_canonical_identity ref, **checked_index_refinement(present の場合のみ必須
   [R-C0 R1-01])**: (N2) の判定が用いる cs_selector-v1 の添字集合 {n_k} ⊆ {n_j} :=
   degeneracy_metadata-v1.index(全 variant に存在する sequence-level の正本 — §8.33 (N1′);
   present では c0_seq_witness-v1 の (AT) index ref がこの同一 object を指す)の包含検証 —
   §8.33 (N1′) の checked_same_metadata は object の同一性のみを検証し添字の包含は検証
   しないので別 field; present で不成立 = constructor 不成立。absent(boundary)では
   c0_seq_witness-v1 が存在しないので要求せず、absent 側の 2 組合せは §8.32 と同文で
   通過する)`
  — §8.32 (N2)-v2 の c0_interior_consistency の v2.2 入力版。checked_index_refinement は
  常に充足可能: (N2) の selector は自由選択なので(§8.26 (RS-2)「各段で cs_selector-v1 に
  より部分列を取ってよい」)、{n_j} 上に制限した列へ liminf の二択を適用すれば {n_k} ⊆ {n_j}
  が取れ、lane 表の網羅性(部分列選択を伴う網羅 — §8.29 (RC-0))は保たれる。本 field は
  selector の取り方の記録であって新しい制約ではない。4 組合せのうち **present ∧
  vanishing_c0 は構成不能**:
*証明*: present の c0_seq_witness-v1 は j ≥ J で min_a|ĉ̃_{a,n_j}| ≥ r_seq > 0。vanishing_c0
の evidence は {n_k} 上で c₀(config_{n_k}) → 0、ここで c₀(config_{n_k}) = min_a|ĉ̃_{a,n_k}|
(checked_canonical — 同一 object)。checked_index_refinement より各 n_k はある n_{j(k)} で、
k → ∞ で j(k) → ∞ だから十分大きい k で j(k) ≥ J、よって c₀(config_{n_k}) ≥ r_seq — 極限 0
と矛盾。∎
  他の 3 組合せ(present ∧ bounded_c0、absent ∧ bounded_c0、absent ∧ vanishing_c0)は
  §8.32 と同じく通過(bounded_c0 側に c* と r_seq の照合は要求しない — §8.32 の規約を
  維持)。
  帰結: **chart_context_pre-v2.2 入力からは (N2) が unresolved-v1.1(C0-INCONSISTENT) を
  生成できない** — §8.33 (RC2-2) の **L23 は型上空**(番号・terminal 定義・§8.33 本文は
  保持; 空 lane の番号保持は L15/L16/L17 の前例)。identity record を持たない入力
  (chart_context_pre-v2、c0_witness-v2、carrier_witness-v2)は従来どおり L23 で fail-closed
  に止まる(§8.32 (N2)-v2 の constructor は不変)。
  `c0_lane_emptiness-v1 := (lanes := {L23}, node := (N2)-v2, reason := c0_interior_
   consistency-v1.1 の present ∧ vanishing_c0 が (C0-5) で構成不能, scope :=
   chart_context_pre-v2.2 入力(checked_canonical_identity・checked_index_refinement 付き)
   の interior variant, proof := 本 (C0-5) + (C0-3)(iii) + (C0-2))`
  (§8.46 (RU-1) の lane_emptiness-v1 と同形だが独立に定義 — SIGMA0 系に依存しない)。
  lane 表の v2.2 再証明・route_closure の versioned 更新・§8.33 注記・§4 の L23 関連記述の
  更新は別 packet(T3a-5 登録 → T3a-6 再証明の前例)。unresolved_tag-v1.1 の union から
  C0-INCONSISTENT は削除しない(v2 lane 表の tag として残る — §8.33 L21-v2 の LR-EXIT 前例)。

**(C0-6) 検算**(repo 外 `C:\tmp\wigner-splat-c0coord-20261105\check_c0.py`、mpmath 40 桁、
2026-11-05 実行): (1) norm 公式 N(ξ)² の閉形と 2 次元数値求積の比較 — |A| ≤ 0.85、
|B| ≤ 1.2 のランダム 12 点で最悪相対誤差 1.1e-19; (2) 箱 Π(0.8, 1.0) のランダム 5000 点 +
角 (A, B) = (0.8, 1.0) で 1.0080 ≤ N ≤ 15.7275 = N_max(0.8, 1.0)(上界は角で到達 — N_max
は sharp); (3) ランダム unit vector v ∈ ℂ⁴ と帯 [0.3, 2.5] 内の r(位相ランダム)20000 組
で min_a|𝒩(diag(r)v)_a| ≥ κ·min_a|v_a| と逆向きの違反 0、比の最小値 1.000(κ は到達
される)、可換性 𝒩(diag(r)𝒩(v)) = 𝒩(diag(r)v) を assert; (4) Bargmann–Fock の Weyl
作用素 W_β f(z) = e^{β̄z − |β|²/2} f(z − β) の e^{q(ξ)} への明示作用 W_β e^{q(A,B)} =
s e^{q(A, B + β̄ − Aβ)}、s = exp(−|β|²/2 + Aβ²/2 − Bβ)について |s|·N(ξ′) = N(ξ) をランダム
2000 組で最悪相対誤差 5.3e-40(|s^V(ξ)| = N(ξ)/N(V·ξ) の displacement 部分の独立検算 —
squeeze 部分は (G8-b) の受理済み主張に依る)。数値は chart 定数 δ_ℱ、R_ℱ の値を使わない
(型と不等式の spot check のみ)。

**(C0-7) 出力契約**:
  `c0_coordinate_identity-v1 := (記号と対象域 (C0-0), canonical_coef-v1 / at_representative-
   v1 / coef_transform_record-v1 (C0-1), 二側評価 κ_±・κ の明示式 (C0-2), 非退化対応 (i)(ii)
   と c0_seq_witness-v1 (C0-3), c0_witness-v2.1 / interior_floor-v1.1 / carrier_witness-v2.1 /
   checked_canonical_identity / chart_context_pre-v2.2 (C0-4), c0_interior_consistency-v1.1 /
   c0_lane_emptiness-v1 (C0-5), 検算 (C0-6))`
consumer: lane 表の v2.2 再証明と §8.33 注記・route_closure の versioned 更新(別 packet)、
§8.23 floor_input-v1 の c₀ witness(to_carrier_v1 経由 — 参照の付け替えのみ)。**scope
(非主張)**: §8.33 lane 表・注記・route_closure の書き換え、L24–L27(boundary ∧
bounded_c0)の空性と §8.32「独立な 2 軸」の読みの改訂、C₂₂、SIGMA0 系(§8.45–§8.47)との
接続、ROUTE-PROD(L22/L24/L28)、(AT-2) 内部定義の再定義、at_representative-v1 の producer
coverage(atlas 側に代表の記録が無ければ fail-closed)、既存 route_context が (N2) の
selector を (AT) index に制限することの保証(checked_index_refinement で担保し、既存型には
主張しない)、有効定数の最適性、人間による査読は未実施。

**受理記録(R-C0、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `2b5d83f`
REQUEST_CHANGES(blocking 1: c0_interior_consistency-v1.1 の checked_index_refinement が
absent(boundary)でも必須で、比較先を boundary では構成不能な c0_seq_witness-v1 の (AT)
index にしていたため absent 側の constructor が閉じない — 包含検証の正本を全 variant に
存在する degeneracy_metadata-v1.index にし、present の場合のみ必須に; non-blocking:
(C0-0) の原子規約・箱・単原子類、(G8-b) からの |s^V(ξ)| = N(ξ)/N(V·ξ)、(C0-2) の N_max と
κ の独立再導出、(C0-3)(i)–(iii)、at_representative-v1 の fail-closed 入力化と非主張、
versioned 置換、3 hunks、31 passed を確認 — 適用 `6300dcb` [R-C0 R1-01])→ **R2 `6300dcb`
ACCEPT**(blocking 0; luna の確認: (C0-0)–(C0-5) の定義・評価、|r| = N(ξ^{AT})/N(ξ′) の
raw norm 相殺、N_max の定数、正規化後の成分下界、(CC-3) witness の移送、R1 適用の妥当性
(包含検証は present のみ必須、正本 degeneracy_metadata-v1.index は全 variant に存在し
present では c0_seq_witness-v1 と同一 object、(RS-2)/(RC-0) との整合)、L23 の空性の
v2.2 入力への限定、L24–L27 の非主張、§8.33 の番号・terminal・tag の維持、§4/§11 の整合、
47f8c55..HEAD の docs 差分が 3 hunks のみ、tests 31 passed; 未実施: repo 外の (C0-6)
数値 spot check の再実行)。**主張の性格**: 型と identity ref の登録 + 初等補題の証明
ドラフト(複数 LLM の fixed-SHA 査読のみ・人間による査読は未実施)。L23 の型上空性は
identity record 付きの v2.2 入力についてのもので、lane 表・route_closure・§8.33 注記の
更新は別 packet。

### 8.49 GC-5-SIGMA0 CONSULT-27 CENTRE-CONVENTION(座標規約・床の形・受理済み主張の訂正・逃避列 — consult #27 設計記録、packet 未起草)

**経緯**: §8.47 追記 2 の luna 裁定(座標規約は本文で未確定 → 設計判断)を受け、centre-cover
session(並列 Fable、read-only)が中立の brief を起草(Sol の #25/#26 設計関与の申告を要求; P7 の
R3 受理 `6590fe1` と C0-COORD の受理・統合 `6300dcb`/`6ba67ba` を事実として追記; orange GO
2026-11-06)。送信は親 session から(子 session の auto-mode classifier が codex 起動を拒否した
ため)。Sol = gpt-6.1-sol、reasoning high、read-only、worktree HEAD `47f8c55`、2026-11-06 01:03–01:09;
原文 `C:/tmp/wigner-splat-centrecover-20261105/sol-consult27.md`、prompt `sol-consult27-prompt.txt`
(同 folder、repo 外)。**Sol の独立性申告**: #25 で SIGMA0 を、#26 で (b) + CENTRE-COVER を設計した
ので完全独立ではない; 両提案を再評価し受理履歴を正しさの前提にしない; 本件は設計相談で訂正
packet の受理判定ではない。**Sol が読んだ版**: `47f8c55`(§8.46 は R-P7 R2 時点の本文; `6590fe1`・
`6300dcb`・`6ba67ba` の本文・差分・査読全文は未読 — 提示された記録事実として扱う)。以下
「判定」は Sol、「確認」は Sol の本文照合、「導出」は Sol の今回の計算、〔担当 Claude〕は本 session
の照合・注。

**(C27-1) Q1 座標規約 — 判定: standing 束縛は (α) 絶対 Fock 変数に固定(orange 裁定 B と一致);
窓中心座標の箱は別の適用 evidence; 中心域には独立した列単位の evidence が要る。** 確認: K2
L:102–109 の絶対変数の原子箱と遠方評価点、FR L:1299–1301 の参照、(N-0)(0a) L:905–906 と (B3-1)
L:2029–2033 の接続は曖昧、(IC-2) L:7529–7534 は raw の Fock 変数 = 窓変数 — luna 裁定と整合。
| 選択 | 維持できる内容 | 改訂が必要な内容・量化への影響 |
|---|---|---|
| α 絶対変数の箱 | K2/FR の設定、(IC-2)、P2–P5 の固定箱・固定 compact 域の数学、ρ₀ = \|t₀\| + R_col | P6 の列への適用を修正; T3a0 の中心化・dilation の等式は維持するが同じ箱への所属を standing bound から自動継承できない; (PS-7) の全域性は目標として維持、未証明 |
| β 窓中心座標の箱 | 中心化後の係数が箱に入る場合、P2–P5 を局所変数上の定理として再利用; (LF-0) の計算も適合 | (IC-2)・Fock 正規化・実 β との接続を version 化; 局所中心 0 で ρ₀ = R_col だが原文の式を同じ raw 量に適用できない; 元の絶対箱の全配置を覆わない |
導出: 平行移動で q_j(t₀ + u) = ½A_j u² + (B_j + A_j t₀)u + const — 絶対箱に同じ大きさの中心化箱を
重ねると元の族を制限し、β だけを standing class にしても元の族と同じ定理ではない。P2 の強
compactness は中心位置を量化しない; 中心依存は P4 (JF-0)(JF-1) L:7933–7953 と P5 (QI-0)(QI-6)
L:8009–8013・8121–8132 に現れる。T3a0 は (LF-0) L:4035–4047 の条件付き計算と (LF-0′) L:4052–4067
の K_face 上の比較が残り、(LF-2) L:4116–4126 の from_standard_box_premise の無条件供給は残らない。
**第三案(Weyl 移動)も固定箱を保存しない** — 導出: 実数 s = t₀ に対し (𝒲_s f)(u) = e^{−su−s²/2}
f(u + s) と取ると線形係数は B′_j = B_j − (1 − A_j)s、元の箱では |B′_j| ≥ (1 − a)|s| − b なので遠方で
固定した b から必ず出る; unitary 性は Fock norm を保存するが箱や jet を保存しない。〔担当 Claude〕
代入計算で一致を確認(f = e^{Au²/2+Bu} に対し e^{−su} f(u+s) の線形係数 = B + As − s; 数値 A = 0.3,
B = 0.2, s = 7 で −4.7 = 式の値)。

**(C27-2) Q2 消費する床の形 — 判定: 絶対床は有界中心列には有効; 逃避列は「jet / 局所 sup」の
比形床への置換だけでも解決しない; 最終的に g の不変性を使う解析が要る可能性。** 確認: (QI-6)
L:8121–8132 は固定 compact 中心域を量化、carrier 側 (FL22-2)(c) L:3667–3686 と (DF-3)(c)(d)
L:5090–5108 も点の収束を使う、(QI-2)(ii) L:8055–8058 は絶対 |t| の評価。**導出(#26 より強い
指摘)**: 0 < α ≤ a、f(t) = e^{−αt²/2} に対し、各導関数は次数 ≤ 9 の多項式 × f なので固定 R > 0 で
  **‖J⁹_T f‖ / sup_{D̄(T,R)} |f| ≤ C_α (1 + T⁹) e^{−αRT + αR²/2} → 0**(分母 ≥ |f(T − R)|; 固定幅の実窓
sup でも同じ; Fock 正規化 scalar は比から消える)。よって同じ関数の二量の比であることは非定数の
共通因子への不変性を意味しない(jet には Leibniz 項、sup では最大位置が動く); 厳密に不変なのは
(PS-1) の g L:2538–2541 のみ。〔担当 Claude〕手計算で確認(sup ≥ |f(T−R)| = e^{−α(T−R)²/2}、分子の
各成分 ≤ C_k(1+T^k)e^{−αT²/2}; 数値(mpmath、α = 0.5): R = 1 で比は T = 40: 1.3e3、T = 80: 1.4e-3、
T = 100: 4.8e-7、R = 3 で T = 20: 7.4e-4、T = 40: 4.1e-14 — 収束は (1+T⁹)e^{−αRT} の形どおり遅く、
いずれも上の bound(C = 1)以下; 円板上の sup は t = T − R で達成されることも境界格子で確認)。
| 案 | 健全性・残る義務 | carrier 側への効果 / 概算 |
|---|---|---|
| (i) 絶対床 + 列ごとの中心有界 evidence | sound; 固定共通域または選択部分列上の sup\|t₀,n_k\| ≤ T_seq から共通円板の床; 逃避列は CTX-MISSING に残す | 同じ域に W/core も収まる evidence と strong 極限があれば DF-3 型の列証明・有限 C_R を使える; 全 pair の inf は修復されず L8(b) が必要; 型・接続は各 2–5R |
| (ii) 窓中心座標 + 要素ごとの box_fit | 局所箱が列一様なら P2–P5 を再利用; 要素ごとに箱定数が違うだけでは不足; 局所 Fock 正規化後の jet は旧 β と別物 | defect だけの box_fit では carrier を修復しない; pair 共通の変換・carrier 正規化・frame/vanish flag の接続も必要; 局所 instance 1–2R + 接続 3–5R 以上 |
| (iii) raw jet / 局所 disk sup | 固定 compact 域では σ₀/C_R から sound; 逃避域で中心一様という主張は上の一原子例で否定 | carrier の位置量化も修復しない; 全域版の成功 round は見積もれない |
| (iv) 共通因子を除いた pair の局所解析、または g 直接の比較 | 元の全域性を維持する候補; 新しい compactness / 支配・遷移解析が必要 | 成功すれば raw σ₀ と M_C/m_C への依存を迂回し得る; 成立は未確認 |
提案: α の下で (i) を有界中心列の修復に採用し、逃避列は (iv) を独立に検討。(b) は有効だが
**有界中心列の consumer 修復**としての推奨に限定。

**(C27-3) Q3 受理済み主張の訂正 — 判定: T3a0 訂正と P6 再限定はいずれも fixed-SHA review が
必要; append-only で実装できるが履歴注記にはできない**(review-cadence L:15–18、L:29–36)。
*T3a0 訂正の最小範囲*: (LF-2) from_standard_box_premise の無条件継承を撤回; 中心化係数の実計算と
bound 検証を要求する versioned constructor; (LF-0)[R2-02]「T₀ を撤廃」を所定の中心化 box_fit を
持つ入力についての主張に限定; rescale_record・lower-face 入力・absorption/窓 identity の consumer
まで適用 evidence を追跡(対象 L:4035–4047、4116–4128、履歴 L:9502–9506)。中心が有界でも元と同じ
R_ℱ の box_fit は自動成立せず、拡大箱 b + aT_seq で補うならその接続も明記・査読。
*P6 訂正の最小範囲*: (FB-1) の所属証明は維持; (FB-0) の「列に沿って中心域は固定」を producer
から得られる事実として扱わない; (FB-1) 共通床・全 n、(FB-2) 常に head_good、(FB-3)(i) を列単位の
中心域 evidence 付きに限定; (FB-3)(ii) の (U_chart) は別条件として維持; 同じ主張を消費する
(FB-4)、(FB-5) 証明書、(FB-6)、(FB-8)、目的文、台帳参照にも適用(L:8237–8292、8302–8352、
8357–8367)。「全 n」を一律 eventual にする修正ではない(全 n の域 evidence なら全 n、tail だけなら
その tail)。旧受理本文・旧受理記録 L:8378–8385 は保存し、新しい訂正項目を正本として「どの主張を
どの条件付きで現行利用するか」を対応づける。
*P7・§8.47 への帰結*: (RU-1) scope 注 L:8438–8443 は維持; (RU-0)/(RU-4)/(RU-5) の P6 参照を中心域
evidence 付きの現行契約へ接続(L:8407–8414、8495–8518); P7 は R3 受理済みなので再計画せず訂正
差分を出す(未読の R3 版との照合後に確定); §8.47 には再評価を追記し旧相談記録は改変しない。
〔担当 Claude〕Sol は §8.46 を R2 時点で読んでいるので、P7-CONSUMER-CORRECTION の scope は HEAD
(`6590fe1` 以降)で再裁断してから packet 化する。

**(C27-4) Q4 逃避する中心の被覆 — 判定: 現時点で逃避列を吸収する証明は無い; (PS-7) を必ず
制限しなければならないとも結論できない — 全域目標を維持して解析を追加するか、保証範囲を制限
するかは orange の設計判断。** 確認: RECENTER は指数差の定数シフト(FR L:898–903、1787–1789)、
2|2 でも同じ操作で held-ness は各 pair 内部の指数差を制御(§8.1 L:523–524、(BRF-2) L:611–619)—
絶対位置や二 child 間の相対指数を一様有界にする操作ではない。よって**「原子の質量から遠いので
g の違反は起きない」という推論は使えない**(絶対振幅が小さいことは g の小ささを意味せず、係数に
よる遠方での相殺も排除されない)。検討に値する解析課題(候補、未成立): 共通の非零指数因子を除き
held 化した局所 pair について child 支配域と相殺・遷移域を被覆し、逃避列の正規化違反度が発散
しないことを示す(共通因子を除くと Fock 可容な二次係数箱を失う場合があり、平行移動では線形係数が
非有界 — 既存 P1–P5 の直接適用として扱えない)。保証を |t₀| ≤ T_* に制限すると得られるのは制限族の
C₂₂(T_*) で (PS-7) を弱める; ray 全体の組立は cutoff を ∞ へ動かす((BRF-4)(BRF-5) L:629–644)ので
**各 T で有限な定数があるだけでは (E-w) は回復しない**(定数増大の予算化か遠方域の別経路が要る)。
**単一最高リスク(Sol)**: 有界中心の型付き列について閉じた証明を、逃避列を残したまま cutoff
非依存の全域 C₂₂ へ昇格させること — 逃避列は head より前で止まり既存の overflow / T3b / T3c
handoff に到達しない((HA-1) L:3373–3383、context L:6056–6060、L21-v2 L:6409–6419)。

**(C27-5) Q5 順序と round — 判定: 先に既存保証の訂正と中心 evidence の interface を確定し、
有界中心列の修復と逃避列の解析を分ける; C0-COORD は完了済みで再計画しない。**
順序: ① 規約の裁定と訂正(convention note → T3a0 訂正・P6 再限定 → P7 consumer 差分)→ ② CENTRE-
COVER の型整備(head を作る前に列単位の中心 evidence を構成する interface)→ ③ 有界中心列 = L8-
SEQUENCE-FLOOR(b)(分子だけでなく carrier 床・M_C・ν・geometry・selector/provenance を接続)→
④ ROUTE-PROD・逃避列の解析・T3b → ⑤ T3c 統合。CENTRE-COVER は **chart_context_pre-v2.2 を基底に
した新 version**(中心 evidence を head を含む context の完成後に足す構成は順序が逆 — 元の列・
selector から独立に検証し head constructor へ渡す); evidence の必須 field = 対象部分列、anchor/cell
中心の参照、共通域または T_seq、jet 中心・W/core の包含関係、provenance(T3a0 の要素別 box_fit とは
別物); 新 tag は不要(CTX-MISSING 内の欠落 evidence を診断 field で示す)。
| 名前 | 内容 | 概算 |
|---|---|---:|
| CONVENTION-NOTE | (B3-1)/(CC-5)/(IC-3) の座標を統一し K2 の定義を参照 | 1–2R |
| T3a0-BOX-CORRECTION | 無条件 constructor 撤回、box_fit 付き適用と consumer 接続 | 2–3R |
| P6-CENTRE-RESCOPE | 共通域 evidence 付きの床・head 契約、受理記録の現行利用範囲 | 1–2R |
| P7-CONSUMER-CORRECTION | 受理済み P7 への訂正差分(lane 空性の scope は維持) | 1–2R |
| CENTRE-COVER | v2.2 基底の中心 evidence interface、head 前の構成順序、CTX-MISSING | 2–3R |
| L8-SEQUENCE-FLOOR(b) | 有界中心列の分子・carrier・上界・ν と handoff の接続 | 3–5R |
| ROUTE-PROD | norm 極限による side 決定と L22/L24/L28 接続 | 3–4R |
| FAR-WINDOW | g を対象に逃避列の違反度有界性を証明 — 先に実現可能性を相談 | 証明 4–8R + 接続 2–4R(仮置き) |
| T3b-FLOOR / HOP | scale-covariant 床と scale-neutral 被覆を分割 | 計 6–10R |
| T3c-SOURCE / CLOSE | source 接続、全域 coverage、列矛盾から C₂₂ 存在 | 計 4–7R |
既知の訂正・有界中心側・既存残工程で暫定 **23–38R**; FAR-WINDOW が成立する場合 **29–50R 程度**。
実現可能性の相談は別で、「この round 内に元の全域 C₂₂ へ到達する」とは見積もれない。着手依存:
今できる = 誤った無条件主張の特定と撤回範囲、P6 の条件付き再限定、既存 CTX-MISSING の位置確定、
ROUTE-PROD の norm による side 決定; Q1/Q2 裁定待ち = 規約の確定、T3a0 の代替 constructor、CENTRE-
COVER の最終型、L8(b) の現行 consumer 契約、逃避列の採用経路; T3b の scale-neutral 幾何は検討可
だが床の保証対象は上記契約に依存、T3c の全域閉包は逃避列処理待ち。#26 の「CENTRE-COVER 1–2R」
は訂正・型整備を含めるには軽すぎた(監査のやり直しではなく結果を現行契約へ反映する見積に変更)。

**(C27-6) Q6 以前の判断の訂正と検証範囲**: §8.44 (QI-4)–(QI-6) は固定箱・固定 compact 中心域の
下の記述で撤回根拠なし(問題はその仮定を実 countersequence の producer が供給するか); §8.45 の
(FB-0) 列内固定を自動とした読み・(FB-3)(i) の無条件性・それを使う全 n / 常に head_good の表現は
再限定要; §8.46 の型付き lane 空性と scope 注は支持、P6 の広い読みを参照だけで引き継ぐ部分は
訂正対象、(RU-3)(iii) は維持; §8.47 Q5(2)「FB-1〜FB-3 の区別は適切」は不十分(列内共通域が producer
から出るかを確認せず P6 の読みを受け入れた)、Q1 の (b) 判断は維持(ただし DF-3 の列形式にも共通
中心域が要り (b) は逃避列を修復しない)、「(b) + 監査が 3–6R で安い」総括は撤回。**Sol の未検証**:
後続 SHA `6590fe1`・`6300dcb`・`6ba67ba` の本文・差分・査読全文; 非提示の監査報告と luna 全文;
P1–P5 の完全な独立再証明・数値診断・切断誤差・テスト再実行; 一原子例の real 2|2 admissible
witness 化と実際の PTN-22 違反列の存在; 遠方窓補題、全域を覆う変換後 box_fit、carrier の逃避域での
床、T3b/T3c の成立; 全域 C₂₂ の存在・有効値、外部文献との照合。

**本節の状態**: 設計記録(packet 未起草、本文・受理記録は不変、何も証明していない)。〔担当 Claude〕
の読み(裁定は orange): (1) 座標規約は orange 裁定 B と Sol の α が一致 — CONVENTION-NOTE packet
で固定する; (2) 本線の現状は**有界中心列についての結果**で、cutoff 非依存の全域 C₂₂ には
FAR-WINDOW(未成立、実現可能性は未相談)が要る — §4 の目標表現はこの区別を保つ; (3) Sol の訂正
packet 4 本は受理済み主張の撤回を含むので orange GO を要する; (4) CENTRE-COVER-1(§8.47 追記 1 の
案、1–2R)は本節の CENTRE-COVER(2–3R、v2.2 基底、head 前の evidence 構成)に置き換える。**主張の
性格**: 設計記録のみ(複数 LLM の相談・fixed-SHA 裁定; 人間による査読は未実施)。

**追記(2026-11-06)**: FAR-WINDOW の実現可能性相談 = consult #28(Astra、§8.51)。(C27-5) の FAR-WINDOW 行
(証明 4–8R + 接続 2–4R の仮置き)は §8.51 (C28-4) の packet 表(FW-* / EW4-DIRECT / RAY-COST)で置き換える;
他の行は不変。本節の記録は当時のまま保存。

### 8.50 GC-5-CONV-NOTE CONVENTION-NOTE(standing 束縛の座標規約 — 絶対 Fock 変数での確定と受理済み各所の読み表 — **accepted、R-CONV R2 ACCEPT、fixed SHA `43e4846`**)

**目的**: §8.47 追記 2 の luna 裁定(Q1: 座標規約は本文で未確定、Q4(a): versioned 注記が必要)、
orange 裁定(2026-11-06、B = 絶対)、Sol consult #27 Q1(α = 絶対、§8.49 (C27-1))を受け、standing
束縛の座標規約を**一か所で確定**し、受理済み各所がどの座標で読まれるかを 1 行 1 主張の表にする。
§8.49 (C27-5) の訂正列 ①。**本 packet は不等式を主張せず、受理済み主張を撤回しない** — 撤回・
再スコープは T3a0-BOX-CORRECTION / P6-CENTRE-RESCOPE / P7-CONSUMER-CORRECTION(後続 packet)の
義務であり、本節はそれらが参照する規約と式の authoring location を与える。

**(CN-1) 規約**: standing 束縛 **|A_j| ≤ 1 − δ_ℱ、|B_j| ≤ R_ℱ**(§8.9 追記、§8.10 (B3-1) Fock 入力
条件、§8.22 (CC-5) standard_box_premise、§8.39 (IC-3))の (A_j, B_j) は、**絶対 Fock 変数 t**
(§8.39 (IC-2): Fock 変数 = 窓変数、ℱ-norm と jet は t 平面上)における原子 e^{q_j(t)}、
q_j(t) = ½A_j t² + B_j t + γ_j の係数であり、configuration record の性質(窓の選択に先立つ —
(CC-5) の検証は record 生成時)。これは K2 文書 §3 設定の K_{δ,R} = {|A| ≤ 1−δ} × {|B| ≤ R}
(定義の authoring location、絶対変数 z)と FR 文書の継承(L:1299–1301)に一致する。§8.10 (B3-1) の
「定数 gauge(§8.6 規約)」は γ_j の係数への吸収(定数 gauge の商)のみを輸入し、§8.6 (N-0)(0a) の
中心化 x := t − t₀ は standing 束縛の一部ではない(表 (CN-3) の行 §8.6)。

**(CN-2) 窓中心座標の係数(正本の式)**: 窓中心 t₀(§8.12 d10 の t₀ = center(S) ∈ ℝ、§8.37
zf_anchor-v1.center(A))に対し u := t − t₀ と置くと、恒等式
  **q_j(t₀ + u) = ½A_j u² + (B_j + A_j t₀) u + (½A_j t₀² + B_j t₀ + γ_j)**
により **B_j^{(t₀)} := B_j + A_j t₀**(A_j は不変、定数項は係数へ吸収)。standing 束縛の下で
|B_j^{(t₀)}| ≤ R_ℱ + (1 − δ_ℱ)|t₀|(三角不等式のみ)であり、**|B_j^{(t₀)}| ≤ R_ℱ は standing 束縛の
帰結ではない**(十分条件: A_j ≠ 0 かつ |A_j||t₀| > R_ℱ + |B_j| なら |B_j^{(t₀)}| ≥ |A_j||t₀| − |B_j| > R_ℱ で
不成立; A_j = 0 なら恒に成立。閾値 (R_ℱ − |B_j|)/|A_j| の例示は誤りで撤回 — 反例 |A_j| = 1/2、B_j = −1/2、
t₀ = 3/2 では |B_j + A_j t₀| = 1/4 ≤ R_ℱ = 1 [R-CONV R1-01])。§8.25
(LF-0) の「t₀ 中心の線形係数」B_j^{(t₀)} はこの量。本式が B_j^{(t₀)} の唯一の authoring location で
あり、他節は参照する。(Weyl 平行移動による正規化は線形係数を B_j − (1 − A_j)s に動かし箱を
保たない — §8.49 (C27-1) の導出; 本 packet は使わない。)

**(CN-3) 受理済み各所の読み(1 行 1 主張 — 状態列は「整合」か「訂正 packet」のいずれか)**:
| 節・項 | 量 | 座標 | 状態 |
|---|---|---|---|
| K2 文書 §3 設定(L:102–107) | 原子 e^{½Az²+Bz}、K_{δ,R} = {\|A\| ≤ 1−δ} × {\|B\| ≤ R}、評価点 z₀ = Te^{iθ}(T ≥ 3、非有界) | 絶対変数 z | authoring location — 整合 |
| FR 文書 L:1299–1301 | K_{δ,R} の継承(定義の authoring location は K2 §設定) | 絶対 | 整合 |
| §8.6 (N-0)(0a)–(0c) | 中心化 x := t − t₀ 後の位相 q_j(x) = A_j x²/2 + B_j x + γ_j、anchor 差の λ 正規化座標 | 窓中心座標(同節の B_j は本節 (CN-2) の B_j^{(t₀)}) | JF9-NORM chart 構成の exact 前処理 — standing 束縛の座標ではない; 本文不変 |
| §8.9 (2c)(iii)・§8.9 追記(2026-08-19) | 閉 chart 箱の定数 \|A\| ≤ 1−δ_ℱ、\|B\| ≤ R_ℱ の指定; chart 制約 class 位相箱 ⊆ D̄(t₀, R_col) | chart 箱 = §8.6 の K(窓中心座標の係数の箱) | 追記は未指定だった数値の指定であり座標の同一視ではない — 絶対 standing 束縛からは帰結せず**仮定として供給**(box_fit); 本文不変 |
| §8.10 (B3-1)(B3-3)(i) | K = 係数球面 × 閉 chart 箱 × 定数 gauge(§8.6 規約); z_c : K → 閉 chart 箱 ⊆ D̄(t₀, R_col); RKHS 定数 C_R(中心 ∈ D̄(t₀, R_out) で一様、box 定数) | 補題本体は箱内係数の関数族についての主張で座標の名に依らない; 包含は class 位相 B と評価域が同じ平面にある読み | 絶対読みでは D̄(0, R_ℱ) ⊆ D̄(t₀, R_col) ⇔ \|t₀\| + R_ℱ ≤ R_col(窓中心が chart 定数の範囲内); 窓 t₀ への適用は中心化箱の仮定(box_fit)付き — **luna R1 で裁定を求める読み**; C_R は固定 compact 域でのみ一様(絶対座標の遠方 t₀ では位置依存 — §8.47 追記 1 (5)) |
| §8.11 (T1-1) TN-3 | 同じ K・z_c、sup は D̄(t₀, R_out) | (B3-1) と同一 | 同上(系) |
| §8.21 (HA-5) | 係数規約 q(A, B; z) = (A/2)z² + Bz、Fock 可容 \|A\| < 1 | 変数 z = Fock 変数 t((IC-2)) | 整合 |
| §8.22 (CC-5) | standard_box_premise の検証規則(record 生成時、各原子の \|A_j\| ≤ 1−δ_ℱ、\|B_j\| ≤ R_ℱ); 変換後箱 K_{δ_ℱ²/2, C_B} | 絶対(record の性質、窓の選択に先立つ); 変換後箱は pivot 相対(Weyl で B_pivot → 0)の別 object | 整合 — standing 束縛の authoring consumer |
| §8.39 (IC-2)(IC-3)(IC-4) | Fock 変数 = 窓変数 = t(chart 座標 y = λ(t − t₀) は Remez 側のみ); 固定箱; ζ_n ∈ D̄(t₀, R_col)、t₀ = 窓位置 | 絶対 | 整合 |
| §8.43 (JF-0)・§8.44 (QI-0)(QI-2)(QI-6) | ρ₀ = \|t₀\| + R_col、成長評価 exp(a\|t\|²/2 + (b+1)\|t\|)、σ₀^𝒢(a, b, t₀, R_col) | 絶対 | 整合; 床の \|t₀\| 依存は open item(§8.47 追記 1、§8.49 (C27-2)) |
| §8.25 (LF-0)(LF-2) | B_j^{(t₀)} の箱 \|B_j^{(t₀)}\| ≤ R_ℱ、box_fit の from_standard_box_premise 継承、「T₀ を撤廃」 | 窓中心座標 | 継承は絶対読みで不成立(luna Q2、§8.47 追記 2)→ **T3a0-BOX-CORRECTION**(訂正 packet、本 packet では不変) |
| §8.45 (FB-0)–(FB-3)(i)・P6 受理記録 | 列ごとの (t₀, R_col)、「1 本の列に沿っては中心域は固定」 | 絶対 | 列単位の中心 evidence への再スコープ → **P6-CENTRE-RESCOPE**(訂正 packet、本 packet では不変) |

**(CN-4) 型(登録のみ — consumer の置換はしない)**:
  `box_coordinate-v1 := absolute_fock`(chart 定数 (a, b) = (1 − δ_ℱ, R_ℱ) が束縛する係数の座標
  tag; §8.45 (FB-5) head_floor_certificate-v1 の chart ref や §8.22 (CC-5) standard_box_premise が
  参照する standing 束縛の座標を明示する field — 既存 consumer の定義本文は不変)、
  `centred_coefficient-v1 := (t₀ ref(d10_witness-v1.t₀ | zf_anchor-v1.center(A)), 要素ごとの
  (A_j, B_j) ref(record の絶対係数), B_j^{(t₀)} = B_j + A_j t₀ の計算 ref((CN-2)),
  checked_same_provenance)`((CN-2) の instance — T3a0-BOX-CORRECTION の explicit constructor が
  消費する予定、本 packet は定義のみ)。

**(CN-5) 非主張**: 不等式・床・C₂₂; §8.25 (LF-2) 継承 constructor の訂正と「T₀ 撤廃」の限定
(T3a0-BOX-CORRECTION); §8.45 の再スコープ(P6-CENTRE-RESCOPE); §8.46 の P6 参照の接続
(P7-CONSUMER-CORRECTION); (PS-7) の量化域の変更(行わない); 中心逃避列の扱い(§8.49 FAR-WINDOW);
表 (CN-3) の (B3-1) 行の読みの正否(luna R1 の裁定事項); 人間による査読。

**(CN-6) 注記(append-only、各 2 行、§8.50 への pointer のみ — 本文の再記述なし [R-CONV R1-02])**: §8.10 末尾、§8.22 末尾、§8.39 末尾の 3 か所
(luna 裁定 Q4(a) が挙げた (B3-1)/(CC-5)/(IC-3) の節)。§8.25・§8.45 の注記は各訂正 packet が付ける。
§4 に GC-5-CONV-NOTE 行(drafted)、§11 に版履歴。受理済み本文・受理記録は不変。

**主張の性格**: 規約の確定と読み表(証明ドラフト・不等式なし; 複数 LLM の fixed-SHA 査読のみ・
人間による査読は未実施)。

**受理記録(R-CONV、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `f4bfd68`
REQUEST_CHANGES(blocking 2: (CN-2) の不成立閾値 |t₀| > (R_ℱ − |B_j|)/|A_j| は誤り — 反例
|A_j| = 1/2、B_j = −1/2、t₀ = 3/2 で |B_j + A_j t₀| = 1/4 ≤ R_ℱ = 1; §8.10/§8.22/§8.39 の注記が
(CN-1)/(CN-3) の内容を本文外で再記述 — 適用 `43e4846`: 十分条件 |A_j||t₀| > R_ℱ + |B_j| に訂正し
反例を記録、注記 3 件を §8.50 への pointer のみ(各 2 行)に縮約 [R1-01][R1-02]; non-blocking:
(CN-1) は K2 L:102–109・FR L:1299–1301 と整合し §8.39 (IC-2)(IC-3)・§8.22 (CC-5)・§8.21 (HA-5) と
矛盾しない、(CN-2) の展開式は正しい、§8.10/§8.11 は係数箱で定義された関数族への主張で実関数を
t₀ 中心に書き換えて適用するなら box_fit が要る、§8.9 の class 位相包含は明示された chart 制約で
位相箱が全円板 D̄(0, R_ℱ) なら包含と |t₀| + R_ℱ ≤ R_col は同値、C_R は固定 compact 域でのみ一様、
§8.9 追記を「未指定の数値定数の指定で座標の同一視ではない」と読むのは妥当、型 2 件は登録のみ、
review-cadence 上は撤回ではなく影響表を伴う規約注記、84 行の追加のみ、31 passed)→ **R2
`43e4846` ACCEPT**(blocking 0; luna の確認: (CN-2) の十分条件から |B_j + A_j t₀| > R_ℱ が従い
A_j = 0 では standing 条件がそのまま保たれる、反例の記載どおり、注記 3 件は各 2 行の §8.50 参照
のみ、`git diff 8de1f2d HEAD -- docs/` は 88 行追加・削除 0 で差分は §4 行・3 注記・§8.50・版履歴
に限られ受理済み行の変更なし、31 passed)。blocking 計 2 件(数学 0、記述 1、手続き 1)。

### 8.51 GC-5-SIGMA0 CONSULT-28 FAR-WINDOW(逃避窓の実現可能性 — consult #28 設計記録、Astra、packet 未起草)

**経緯**: §8.49 (C27-4)(C27-5) の FAR-WINDOW「先に実現可能性を相談」を受け、orange GO(2026-11-06
「今すぐ並行」; model は gpt-6-astra = Codex 目録 2026-11-05 の frontier)。brief は担当 Claude が中立に
起草(一原子例 2 件、(PS-1) g の不変性、held-ness / RECENTER の事実、Sol の候補 (iv)、記録事実 F1–F5;
選択肢を順位付けしない)。Astra = gpt-6-astra、reasoning xhigh、read-only、worktree HEAD `43e4846`、
2026-11-06 08:30–08:42; 原文 `C:/tmp/rf-review/astra-consult28-farwindow.md`、prompt
`astra-consult28-farwindow-prompt.txt`(同 folder、repo 外)。**独立性申告**: 本プログラムへの過去の関与
なし。以下「確認」は Astra の本文照合、「導出」は Astra の計算、「提案」は未証明の方針、〔担当 Claude〕は
本 session の検算・注。

**(C28-0) 判定(Astra)**: 遠方を「必ず片側支配」として除外することはできない。位置一様な FAR-WINDOW
版 (PTN-22) は未証明。現行の全 typed field を満たす反例も未確定。一方、(E-w) には P2 §8.41 (RC-1) の
既存評価から直接進む別経路がある。

**(C28-1) Q1 遠方の挙動 — 支配交代・完全相殺・高速振動がいずれも起こる(導出)**: D(t) :=
log(|B₂(t)|/|B₁(t)|) = Re(r₂ − r₁) + log|P₂/P₁| + log|V₂/V₁|; |D| ≥ d > 0 なら g ≥ 1 − e^{−d}(子の零点付近
は除く)。ray 上の二次指数差の実部勾配は Re(ΔA e^{2iθ}) t + Re(ΔB e^{iθ}) で、二次係数が違っても実部射影
が 0 なら Θ(T) にならない。**具体例**(実 ray、δ_ℱ = 1/2、R_ℱ = 1、T = n³、h = n⁻⁴、W = [T − ½, T + ½]、
4 原子 (A, B, c) = (−¼, 0, 1), (−¼, h, 1), (−¼ + λ, 0, κ), (−¼ + λ, h, κ); B₁ = e^{−t²/8}(1 + e^{ht})、
B₂ = κ e^{λt²/2} B₁、全原子が standing box 内、両内部差 η_i = ht、held 量 h/2 < 1/8): (a) 全 cell で
片側支配: λ = (1 + i)n⁻²、κ = 1 → g ≥ 1 − exp(−t²/(2n²)) → 1; (b) 支配交代と完全相殺: 同じ λ、
κ = −e^{−λT²/2} → log|B₂/B₁| = nx + x²/(2n²)(x = t − T)、幅 O(n⁻¹) の遷移域、**g(T) = 0**; (c) 振幅支配
のない高速振動: λ = i n⁻²、κ = −e^{−iT²/(2n²)} → g(T + x) = 2|sin(nx/2 + x²/(4n²))|、相殺点の間隔 ≈ 2π/n。
非二次比でも相殺可(第 4 原子の線形係数を 2h に取る)。相殺の存在自体は (PTN-22) 違反ではない —
問題は source 全体での小ささに対して W 上でどれだけ回復できるか。〔担当 Claude〕(b) を mpmath で確認
(n = 20: log|B₂/B₁| は予測式と一致、g(T) = 0)。

**(C28-2) Q2 候補経路(順位なし、R は暫定)と反証候補**:
- **A. g を直接扱う**: 全 escaping admissible 列について部分列上 R_n(s_n/L_{C,n})⁹ ≤ C_seq を示す。source
  一点での支配なら §8.3 (F2²-3)(a) が既に解決、深相殺では log(−B₂/B₁); 主障害 = 一般の P₁/P₂・unit 比・
  近接零点・source と bubble の位置関係(零位数 ≤ 9 だけでは二窓比較にならない); 再利用候補 = P1 の代数・
  P3 の零位数論法・FR の RECENTER / cell 幾何、P4/P5 の raw 床と TN-3 は遠方へそのまま適用不可。解析
  6–10R + 接続 2–4R、成立未確認。
- **B. 共通因子除去 + 窓局所正規化**: B̂_i(u) = e^{−q₁₁(t_c + L_C u)} B_i(t_c + L_C u) は g と相対 aperture を
  保存するが、変換後の相対線形係数 L_C(ΔB + ΔA t_c) は非有界; 相対係数が有界な局所族 / 大きな相対勾配を
  持つ族への分解が要る(前者は追加 dilation で Fock 可容箱に入れ新しい Fock 正規化で P1–P5 を再適用 —
  旧 β_n の保存ではなく carrier・商因子・窓を含む新接続; 後者は支配・振動解析)。A と重なる 6–10R +
  接続(両者の見積は加算しない)。
- **C. Weyl 等の平行移動共変正規化**: B′_j = B_j − (1 − A_j)s、|B′_j| ≥ δ_ℱ|s| − R_ℱ を独立に確認 →
  「unitary なので同じ固定箱の P1–P5 が使える」経路は不成立; 移動中心に合わせた共変 jet・局所 norm を
  新設しても必要なのは変換後 pair の carrier と defect を同時に制御する相対比較(raw jet / 局所 sup への
  置換だけでは §8.49 (C27-2) の一原子例に敗れる)。棄却整理 1–2R、新方式なら 6–12R 以上(探索的)。
- **D. (E-w) を直接得る経路 — (PTN-22) とは別の出口**: §8.41 (RC-1) は同じ絶対箱の任意の raw 4 原子和に
  |F(t)| ≤ K_R C_J ‖F‖_ℱ exp((1 − δ_ℱ)|t|²/2 + (R_ℱ + 1)|t|) を与える(Astra が P1 の三角系への Gronwall
  評価と原点 jet の Fock 評価から再計算; held・窓位置・C₂₂ を使わない)。F = U_m⁻¹ v_{ℓ,m} が元の箱の ≤ 4
  原子和で norm 1 なら、FR 文書 §10.8「EW」と同じ exact-span / unitarity 接続で (E-w) に到達できる(箱の
  δ_ℱ と出口予算の δ の対応は明示が要る); 商族も §8.44 (QI-1)(QI-2) の good-radius 評価で同じ二次成長率と
  多項式・線形損失で扱える候補; P3–P5 の jet 床はこの出口には不要。直接系 1–2R + consumer 接続 2–3R。
  (PTN-22)・一般の (E-d)・frame 構成全体を証明する案ではない。
**反証候補(導出 — 先に照合すべき族)**: x = t − T、ε ↓ 0、T = ε⁻¹、d = ε²、h = ε⁴、B₁ = 1 − e^{hx}、
B₂ = −e^{dx}(1 − e^{h(x − ε)}); 4 原子 (A, B, c) = (0, 0, 1), (0, h, −e^{−hT}), (0, d, −e^{−dT}),
(0, d + h, e^{−(d+h)T − hε}) — 全原子相異、内部 scale h ≪ d、両 pair held、D = 1; W = T + [−½, ½]、
S = T + [−½, −¼] で **g(T) = 1、‖g‖_S = 4ε + O(ε²)**、したがって R(s/L_C)⁹ → ∞(source を零点から離れた
別の固定長小窓にしても発散)。**厳密な 4 原子族だが、現行 (PS-7) への完全 typed 反例とは認定しない**:
SPLIT4 の距離階層は 2|2 でも実係数族には大きな虚部周波数 gap が無い; G / pairing margin、certificate、
we9 / d10、全 provenance は未照合・未構成; source の zero-free 性だけでは排除できず、「bubble へ routing
した」という記録だけでも比較不等式は得られない。〔担当 Claude〕mpmath で確認: ε = 0.05 / 0.01 / 0.002 で
g(T) = 1、‖g‖_S = 0.166 / 0.0384 / 0.00794(4ε = 0.2 / 0.04 / 0.008)、‖g‖_W/‖g‖_S = 12 / 52 / 252 → ∞、
held 量 h/2 = 3e-6 / 5e-9 / 8e-12、係数の絶対値は 0.95–1.0(standing box: 全 A = 0、|B| ≤ ε² + ε⁴ ≤ R_ℱ)。
外部一次資料(Turán–Nazarov 型、Friedland Thm 1.2、arXiv 2606.24823)は線形指数和の比較で、二次位相・子
block 分母付きの本問題へは直接適用しない(Astra)。

**(C28-3) Q3 制限定理・成長定数・(E-w) 予算(Astra)**: 遠方を閉じなければ現行床から得るのは有界中心域
の条件付き結果 |t₀| ≤ T_* ⟹ ‖g‖_W ≤ C₂₂(T_*)(L_C/s)⁹‖g‖_S(T3b / T3c の完了後; 現 HEAD で完成済みでは
ない)。§8.49 (C27-4) の「各 T で有限な定数だけでは (E-w) を回復しない」は正しいが、**定数を何回掛けるか**
で分かれる: 最終出口で一度なら C₂₂(T) ≤ Ce^{cT} や C(1 + T)^p は線形項・前置定数に吸収でき δ を失わない;
unit interval ごと(N = O(T))なら多項式成長でも log 総 cost は O(T log T)、e^{cT} なら O(cT²) で明示予算が
要る; held cell ごとなら (BRF-3)(BRF-4) の cell 数から多項式でも s_i²T² log T、e^{cT} で s_i²T³ となり
s_i → 0 だけでは救えない。予算: (BRF-5) は基礎指数 (1 − δ/2)T²/2 に最大 δT²/16 を加え、target
(1 − δ/4)T²/2 まで保守的帳簿にはさらに δT²/16 の余裕; それを超える二次 cost cT² は target 表記で δ を 8c
減らす損失に相当。別案: root scale s₀ → 0 を使う新 graded 評価 log C_step,k ≤ C(1 + s₀ + s₀²(a_k + 1))
(総 cost O(T + s₀T + s₀²T²))— 局所比較と連鎖の証明は新規。遠方を閉じない場合の再スコープ対象:
(PS-7)/(PS-9)、(RS-1)、T3b/T3c の statement・handoff、§4 GC-5-T3c の C₂₂ 式、最終 cost を消費する
GC-4A.6 / GC-6 / GC-7(加えて P6・P7 consumer・T3a0 の訂正); P4/P5 の固定 compact 域の定理は維持可。
Q2-D を採るなら **(PTN-22) の保証範囲と (E-w) の証明経路を分離する第三案**。

**(C28-4) Q4 最高リスク・個別評価・packet 案(Astra)**: 最高リスク = **既存の型に入った列の処理完了を、元の
全配置の coverage と取り違えること**(中心逃避だけでなく、上の bubble 族をどの数学的条件が排除するかについ
ても同じ危険)。個別: §8.44 (QI-6) の量化(固定箱・固定 compact 中心域)は明確で否定する根拠なし; §8.45
(FB-0)–(FB-3) の「列に沿って中心域は固定」は元の countersequence から自動には出ない(§8.49 (C27-3)(C27-6)
に同意); §8.46 (RU-1) の scope 注は適切(「無条件」は型付き入力内の意味で L21-v2 の排除ではない); §8.47 /
§8.49 の F1(Gaussian 導関数 = 多項式 × Gaussian、局所 sup 比の減衰)を独立に確認 — これから C₂₂ 不存在は
導けない; §8.50 (CN-3) の同値 D̄(0, R_ℱ) ⊆ D̄(t₀, R_col) ⇔ |t₀| + R_ℱ ≤ R_col は正しいが chart 適用条件で
あり standing class の全窓を有界化する証明ではない(中心化係数の box_fit とも別に追跡); **設計上の見落とし
候補**: P2 §8.41 (RC-1) の直接成長評価を (E-w) の出口へ接続できるかが未整理 — 遠方問題を必ず C₂₂ の修復
だけで解く必要はない。
| 名前 | 主張・作業の範囲 | 概算 |
|---|---|---:|
| FW-WITNESS-AUDIT | bubble 族と非二次比相殺族を (PS-3)/(PS-4)-v1.1 の全 field へ照合 — 排除理由か realized witness を確定 | 2–3R |
| FW-DOMINANCE | source 一点の支配による閉鎖と、子間の実部・虚部勾配の正確な場合分け | 1–2R |
| FW-LOCAL-BOX | 共通因子除去・移動・dilation 後の有界箱枝と大勾配枝を定義し、適用範囲を証明 | 3–5R |
| FW-SOURCE-TRANSFER | 零点・bubble を含む局所比較から元の source への指数 9 の移送を証明 | 3–5R 以上、成立未確認 |
| EW4-DIRECT | §8.41 (RC-1) から raw norm-1 四原子和の (E-w) を導出し、frame consumer へ接続 | 1–2R + 2–3R |
| RAY-COST | C₂₂ の使用回数と root/child scale を含む総 log-cost を確定 | 2–3R |
(採用経路に応じて選ぶ — 全部を直列に実行する意味ではない。)**Astra の未検証**: P1–P5 全証明・全受理
レビュー原文・schema / tests の独立再査読; 反証候補の全 typed field と実際の admissible (PTN-22) 反例列の
成立; FAR-WINDOW・T3b/T3c・全域 C₂₂ の存在・有効値・一般 c / (E-d) への接続; 外部文献の網羅; 数値確認
(70 桁)は例の補助で連続 sup の証明の代替ではない。file・worktree・一時 file・常駐 process は作成なし。

**本節の状態**: 設計記録(packet 未起草、本文・受理記録は不変、何も証明していない)。〔担当 Claude〕の読み
(裁定は orange): (1) **(PTN-22) は (PS-7) の書かれた形のままでは危うい** — bubble 族は standing box・held・
2|2 を満たし、窓幾何を固定したまま違反度が発散する(数値確認済み)。排除できるのは (PS-4) の W_zf 被覆
witness(W 内零点の (PS-5) routing)等の型条件だけなので、**FW-WITNESS-AUDIT を最初の packet に置く**
(結果が「typed 反例」なら (PS-7) の statement 自体の見直し = programme 水準の再設計)。(2) **EW4-DIRECT
は programme 水準の代替出口**(C₂₂ を経ずに (E-w) へ)— 採否は orange; 採るなら、SIGMA0 を設計した
Sol ではなく第三者(Astra または luna)による照合が望ましい。(3) 訂正 4 本(§8.49 (C27-5) ①–④)は本節の
結論に影響されず続行(① は §8.50 で受理済み)。(4) label の注意: §8.29 と §8.41 に同じ label (RC-1)
(node の排他 / 放射線評価)がある — 参照は節番号付きで行う(本節の (RC-1) は §8.41)。**主張の性格**:
設計記録のみ(複数 LLM の相談・数値の補助確認; 人間による査読は未実施)。

**追記(2026-11-07 — EW4-CHECK、luna 照合 1 走行、本文は不変)**: (C28-2)(D) の成否の照合(orange GO 2026-11-07「luna に成否を
照合させる」; SIGMA0 を設計した Sol は使わない)。luna = gpt-6-luna、reasoning xhigh、read-only、fixed SHA `bb4a15f`、
2026-11-07 08:55–09:07; 原文 `C:/tmp/rf-review/luna-ew4check.md`、prompt `luna-ew4check-prompt.txt`(同 folder、repo 外)。
採用判断を含まない照合であり、以下「確認」は luna の本文照合、「推論」は luna の推論、〔担当 Claude〕は本 session の注。
- **Q1 (RC-1)(iii) の raw 4 原子和への適用 — 確認**: §8.40 (AN-0)(AN-1) は重複を許す 4 原子和に LF = 0(4 個未満は係数 0 の
  項で埋める)、§8.41 (RC-0)(RC-1)(iii) は全 t ∈ ℂ・全 π ∈ Π・全 f ∈ ker L_π で成立 — ‖F‖_ℱ = 1 なら各 chart で
  |F(t)| ≤ K_R C_J exp((1 − δ_ℱ)|t|²/2 + (R_ℱ + 1)|t|)。複数 chart を一組の定数にまとめる部分(K_R の有限 max)は推論。
- **Q2 (E-w) の要件と適合 — interface は確認、c = 4 frame consumer への到達は条件付きの推論で受理済み本文からは確定しない**:
  FR 文書 §10.2 (E-w) は全 m ≥ m₀・frame index ℓ・全 z で |(U_m⁻¹ v_{ℓ,m})(z)| ≤ C_w exp((1 − δ/2)|z|²/2 + C_lin|z|)(定数は
  m, ℓ, z, θ に非依存)。(D) がこれを満たすには各 chart で δ_ℱ ≥ δ/2、C_lin ≥ R_ℱ + 1、C_w ≥ K_R C_J が要る(有限 chart 全体
  なら min_χ δ_{ℱ,χ} ≥ δ/2 と有限 max)。使い方は frame vector ごとの大域的な出口評価を一度 — cell ごとに繰り返すなら
  §8.2 (BRF-3)–(BRF-5) の費用合成が別途要る。要確認点: (E-w) の指数 (1 − δ/2) と (BRF-5) の終点 (1 − δ/4) の δ の対応。
- **Q3 (D) が置き換えない保証 — 確認済み scope からの推論**: (E-d) の多項式形(FR §10.2: (E-w) は一般に (E-d) を含意
  しない)、c = 4 frame の構成・Gram 床・N1/N2/N4(§4 GC-5 FR4-S1 / GC-6 / GC-7 は open)、(PTN-22) と (PS-9) の valid | nogo
  (別保証として残る; T3a0・T3a・T3b・T3c は同じ保証鎖)。(RC-1) は商 F/D にそのままは適用できない(§8.44 (QI-1)(QI-2) の
  受理済み主張は J⁹ 床の継承であって global な envelope ではない)。
- **Q4 再スコープ箇所と (C28-2)(D) の一行導出の穴(6 件)**: (1) 指数の対応 δ_ℱ ≥ δ/2 が chart ごとに示されていない; (2) frame
  object への接続 — F = U_m⁻¹ v_{ℓ,m} が元の箱の raw 和で norm 1 であることは、c = 4 frame/Gram packet が open なので受理済み
  本文から確定しない; (3) unitarity だけでは点評価は移らない(FR §10.8 は EW-B で original 座標の原子を別途供給している);
  (4) 商族の envelope は別の導出が要る; (5) 費用の適用単位(一度の大域出口か cell ごとか); (6) (PTN-22) との分離((D) は
  二窓比・分母床・(PS-9) を証明しない)。採用時に書き直しが要るのは解析的定理ではなく consumer と経路の記載: §4 GC-0 と
  §5 consumer audit、§8.2 (BRF-3)–(BRF-5)、§4 GC-7 / GC-5-T3、FR §10.8(c = 3 の結果 — c = 4 の根拠として一般化しない);
  P1–P7 の受理済み主張は覆らない。
- **luna の未検証**: P1–P7 の証明・数値診断・bubble 族の typed field の再実行や独立再証明、テスト。
〔担当 Claude〕の読み(裁定は orange): (D) の解析核((RC-1)(iii) による raw 和の envelope)は使えるが、出口として成立するかは
c = 4 の frame consumer(GC-5 FR4-S1 / GC-6 / GC-7 — open)が何を要求するかで決まる。「C₂₂ を経ずに (E-w) へ」は frame 側の
接続(穴 (2)(3))が書けた時点で初めて主張できる — EW4-DIRECT の packet 化は、その接続の statement を先に登録する形になる。

**追記 2(2026-11-10 — FW-WITNESS-AUDIT、並列 Fable session + luna 裁定 1 走行、read-only、本文は不変)**: (C28-2) 反証候補の typed
field 照合(orange GO 2026-11-10「並列 Fable session で GO」— Fable session 1 本・luna 1 走行、Sol / Astra / subagent は不使用)。
照合の HEAD は `bb4a15f`(audit が引く行番号はその SHA)。report・数値 script・luna の prompt と回答原文は repo 外
`E:/tmp/wigner-splat-fwwitness-20261110/`(report.md、fw_bubble_check*.py / .out、luna-fwwitness-*.txt / .md)。判定語は audit のもの:
verified = 本文の行と計算で直接確認 / inferred = 本文からの読み / not determinable = HEAD の本文からは決まらない。型と本文の照合記録で
あり、何も証明していない(数値は mpmath の診断で、連続 sup の証明の代替ではない)。
- **結論(audit)**: 「(PS-7) への typed 反例」とも「型で排除済み」とも認定できない。(i) **記述のままの族は型に入らない(verified)**:
  §8.16 (PS-4) → we9_witness-v1 → GCRouteRecord-v4 の q_band flag(α₁ ∝ ε⁻¹、α₂ ∝ ε⁻³ — どの固定 R_Q でも小さい ε で不成立;
  luna (3a)(3b) 一致)と、source 窓 S = T + [−½, −¼] が §8.37 (PS-4)-v1.1 の identical / contained instance でないこと。どちらも
  族の書き方に固有で、**修理版**(audit の構成: h = e = d³、S := closure(S_zf) の identical instance)には掛からず、発散が残る
  (R·d → 4.0、d = 1e-1 … 1e-4、|α_k| ≤ 1.04 — R_Q ≥ 2.1 を仮定、R_Q の値は本文で未指定)。(ii) **機構(QR 近接 + W ∖ collar(S) 内
  の零点対)を排除する typed 条件は確定できない**: 候補は (PS-3) t3_witness の field「pairing margin(GC-4C.0 dispatch 表参照)」だけ
  で、その要求内容は**本文からは決まらない**(luna (1b); 同 field に定義・検証規則は無く、§8.17–§8.52 のどこも消費していない —
  luna (1c))。族の radial signature(§8.1)は [4](全原子の Im q_j′ が一致)で、dispatch 表上の行き先は GC-4C 本体(luna (1a))。
  (iii) **(PS-7)・(RS-1) の sup は routing 済みの bubble 域を含む W 全体**(verified; luna (2a))で、routing 先に置き換わる比較
  不等式は登録されていない(luna (2b))。
- **pairing margin の二つの読み(audit の整理 — audit はどちらも採らない)**: **R-sig**(cell の radial signature が 2|2 で両 group が
  tree pair と一致 = pair 間に cut ≥ M₀)なら、bubble 族は t3_witness を持てず (PS-7) の量化の外(行き先は GC-4C 本体 — open)。
  この読みでは pair 間 gap ≤ |ΔA||t₀| + |ΔB| なので、standing box 内で cut を持つには 2(1 − δ_ℱ)|t₀| + 2R_ℱ ≥ 128 が要り、root
  合流列(s₀ → 0)は |t₀| ≳ M₀/s₀² で必ず中心が逃げる(有界中心・root 合流の admissible T3 列は空)。また D1 が 2|2 の例として
  挙げる族(§8 冒頭の設計記録 η = ε²t・Q = εt、(PS-1) の inner bubble、§8.17 の XC2 収容例)は周波数 gap の無い実係数族で、型の外
  になる。**R-held**(T3 + 値-held で満たされる内容)なら、修理版は audit が確認した範囲の typed 条件を通り、(PS-7) の statement の
  ままでは反例候補 = (PS-9) nogo(detected) の evidence 型(§8.15 追記の no-go 判定基準「exponent 9 でも定数が 0 へ落ちる列」)。
- **観察(audit、非主張)**: (O1) 族は遠方窓に固有でない — x = t − T の関数として T に依らず、T = 3(有界中心)で同じ数値
  (‖g‖_W/‖g‖_S = 12 / 52 / 252 / 1252)。(O2) 同じ機構は D1 に既出: §7.3 common-zero 規約、§8.15 追記の inner bubble、§8.16 追記
  の監視点「QR transverse × common-zero bubble」、§9 BORD22-PROBE ①(結果の正本は §9)。(O3) 族に沿って受理済みの床は成立する
  (分子 |f| ≥ 1.0、W_core 上の carrier ≈ 1.1e-2 で一定)— 落ちるのは bubble 域の carrier(∝ ε)だけで、L8 の床から違反度の矛盾は
  出ない; 欠けているのは T3b の拡大 bubble 上の解析(§8.24 (TS-2) の明示非主張)。(O8) kernel の単位 step (I_k, J_k) でも同じ形:
  J_k が深平坦のまま I_k ∖ J_k に零点対があると ‖g‖_{I_k}/‖g‖_{J_k} = 0.50/ε(修理版 2.67/d)。(report §2 E) cross-pair に周波数
  gap M を入れた変種では発散が消える(M = 1 で R = 4、M = 128 で R = 1 — 診断)。
- **audit の未確認**: R_Q・σ_dv ほか band 定数の値(本文で未指定)、atlas 行 3 / 行 4 の別、certificate の適用条件、A.2c の床が修理版
  で成立するか、`bord22_probe.py`(repo に無い)の ② の測定条件、読んでいない節(report §8 に列挙)。
〔担当 Claude〕の確認と観察(裁定は orange; (2)(3) は本 session の導出・診断で未査読、packet ではない):
(1) **本文の確認(HEAD `fdacc3e`)**: D1 の「pairing margin」の出現は (PS-3) の 1 行と §8.51・§8.52 の未照合注記だけ。§8.2 (A.0) の設定
  は「T3 node・GC-2 SPLIT4 の衝突列(全体 scale s_m → 0)」、§8.3 (F2²-1)–(F2²-3) は held 化 cell 上の F = B₁ + B₂・
  U_H = max(log|B₁|, log|B₂|)・区間対 (I_k, J_k) の単位 step を対象とし、どちらも pair 間の cut(§8.1 の M₀)を仮定にも評価にも
  使っていない(GC-4A の各 packet §8.2–§8.8・§8.12–§8.16 で signature が現れるのは (BRF-2)(BRF-3) の held witness 参照・cell 系の
  定義と (PS-3) の当該 field のみ — grep)。(F2²-2) は天井 g ≤ 2、(F2²-3)(a)(b)(c-ii)・§8.15 (C9-1)(C9-2) は「source 上で g が
  小さくなければ自明」を記録済みで、非自明なのは (c-i) 深平坦(σ = sup_{J_k}|1 + H| < c₁ρ⁹)だけ。
(2) **(O8) の読み — 掛かるのは (PS-7) だけでなく単位 step の形**: 修理版は s_m = d + h → 0 の衝突列・T3・両 pair held(audit A3・
  A13)で、J_k が深平坦のまま I_k ∖ J_k の零点対で g = 2 になる(本 session の再計算でも 0.50/ε・2.67/d)。pairing margin が R-held
  なら、これは「‖g‖_{I_k} ≤ C·ρ⁻⁹‖g‖_{J_k}、C は m に依らない」という PBK-22-w の step の形への no-go 信号(§8.15 追記の基準)。
  破れ方は限定的: |F| は bubble で大きくならず(族では I_k 上ほぼ一定)、跳ねるのは点ごとの block envelope の逆数
  1/max(|B₁|, |B₂|) だけ(audit O3)。**診断**(repo 外 `E:/tmp/wigner-splat-sepcheck-20261110/regenv_check.py` / `.out`、mpmath 60 桁、
  零点対 x_b = ¼、I = [−½, ½]、J = [−½, 0]): envelope を固定幅 r で均した g_r := |F|/E_r(E_r(x) := sup_{|s − x| ≤ r} max_i|B_i(s)|)
  では sup_I g_r / sup_J g が Astra の parametrization(ε = 1e-2 … 1e-5)で 2.5(r = 0.1)・10–12.5(r = 0.02)、修理版
  (d = 1e-1 … 1e-4)で 1.0 に留まる; 同じ範囲で sup_I g / sup_J g は 52 → 5.0e4、28 → 2.7e4。「点ごとの envelope を均した形へ
  書き直す」か「sup を routing 済み近傍の外に限り、近傍には |F| の評価を別に登録する」が候補(audit O7 (c)(a))— consumer
  (A.5c CHAIN、(E-w) の組み立て)がその形で足りるかは未照合。
(3) **位相数え上げ(R-sig 側)**: 実区間 S(長さ s)上で B_i = c_{i1}e^{q_{i1}} + c_{i2}e^{q_{i2}}(q 二次)、ω_{ij} := Im q_{ij}′、
  G := inf_S min_{j,k}(ω_{2j} − ω_{1k}) > 0 とする。z_i := (c_{i2}/c_{i1})e^{q_{i2} − q_{i1}} の |z_i| ≤ 1 / ≥ 1 の区間は各 ≤ 3 個
  (Re(q_{i2} − q_{i1}) は実二次式)、各区間で arg(1 + z_i) または arg(1 + 1/z_i) ∈ [−π/2, π/2] なので
  Δ_S arg B_i ∈ [∫_S min_j ω_{ij} − 3π, ∫_S max_j ω_{ij} + 3π]、よって Δ_S arg(B₂/B₁) ≥ G·s − 6π。G·s ≥ 7π なら S 上に
  Re(B₂/B₁) ≥ 0 の点があり、そこで g ≥ 1; 同じ数え上げで G·ρ ≥ 6π + 1 の J_k は深平坦になれない(held・箱・zero-free・窓位置は
  不使用; S 上に零点がある場合の扱いは未整理)。診断(同 folder `sep_phase_check.py` / `.out`): 乱数 1.4 万件で Δ arg B_i の超過は
  [−1.43π, +1.51π]。現行の instantiation(§6.3 (iii) の M* := 16、cut は cell 上 cross ≥ M₀ − 8、M₀ ≥ 128)では G·ρ ≥ 6π + 1 は
  ρ = ε_chain ≥ 0.17 のときしか保証されない; 補題 G(閉包文書 §4.3.5.1)は任意の M* ≥ 16 で述べられているので M* を取り直す余地
  はある(cost への影響は未検討)。cut を持つ cell(衝突列では t ≳ M₀/s_m² の遠い cell)で深平坦枝がどれだけ残るかは、R-sig を
  採る場合に先に確かめる価値がある。
(4) **読み**: 現行の形のままでは、R-held なら修理版が step と (PS-7) への no-go 信号、R-sig なら bubble は GC-4C 本体 [4](open)
  へ移るだけで同じ機構が残り、かつ D1 自身の 2|2 の例と A.0 の設定(衝突列)の近い cell が型の外になる。どちらでも
  **「点ごとの block envelope で重み付けた二窓 / 単位 step 比較」という statement の形と量化域(pairing margin の定義)の裁定が
  先**で、中心 coverage(§8.47–§8.52 の本線)はその後の問題。L8 → T3c の証明対象は (PS-7) そのものである。**主張の性格**:
  設計記録のみ(並列 session の照合・luna の本文裁定・数値診断; 人間による査読は未実施)。

**追記 2 への注記(2026-11-10、consult #29 — 追記 2 の記録は当時のまま)**: (i) の q_band 判定(λ の対象)と修理版の位置づけ、
(ii) の「候補は pairing margin だけ」、(O3)・(2) の分子と診断値の一部は §8.53 (C29-1)(C29-5) で訂正・限定された — 現行の読みは
§8.53。

### 8.52 GC-5-T3A0-BOX T3a0-BOX-CORRECTION(§8.25 (LF-2) 継承 constructor の撤回と (LF-0)「T₀ 撤廃」・(LF-6) (α) の限定 — 受理済み主張の versioned 訂正、**accepted、R-T3A0BOX R3 ACCEPT、fixed SHA `9534c93`**)

**目的**: luna 座標裁定 Q2/Q4(d)(§8.47 追記 2)と Sol consult #27 Q3(§8.49 (C27-3))が求める受理済み
T3a0(§8.25、fixed SHA `ca11257`)の訂正。review-cadence の「主張の撤回と台帳の書き換え」に当たるので
fixed-SHA review packet とする(§8.49 (C27-5) 訂正列 ②)。§8.25 の本文・受理記録は不変(歴史的記録);
本節が撤回範囲と versioned 型の**現行正本**。座標規約と中心化係数の式は §8.50 (CN-1)(CN-2) を参照する。
(BX-1) の (LF-6) の項は luna 裁定・Sol 相談には無く、R2 適用時に担当 Claude が追加した(反例つき、R3 の
査読対象)。

**(BX-1) 撤回・限定する主張と維持する主張(範囲を正確に)**:
*撤回*: §8.25 (LF-2) box_fit の構成子 **`from_standard_box_premise(親 chart 中心 = t₀ の evidence …)`** —
親 config の common_gauge_record-v1.1.standard_box_premise(§8.22 (CC-5): record の**絶対**係数
|A_j| ≤ 1 − δ_ℱ、|B_j| ≤ R_ℱ)の部分集合継承だけで「face の raw 原子が t₀ 中心座標で raw 箱に入る」
evidence が構成できるとする記述。§8.50 (CN-2) により t₀ 中心の線形係数は B_j^{(t₀)} = B_j + A_j t₀ で
あり、親 chart の中心が t₀ であることは |B_j^{(t₀)}| ≤ R_ℱ を含意しない(A_j ≠ 0 かつ |A_j||t₀| >
R_ℱ + |B_j| なら不成立)。**この constructor は box_fit の evidence を構成しない(sound でない)**
[luna 裁定 Q2、§8.47 追記 2]。併せて (LF-0) 末尾の「**窓の位置 t₀ の一様 bound は不要(T₀ を撤廃)**」
[R-T3A0 R2-02] を、**t₀ 中心 raw 箱(box_fit)を持つ要素についての主張**に限定する — standing class の
全 configuration・全窓位置についての主張としては撤回(§11 v0.29.50 の [R2-02] 記録は歴史として不変)。
*限定((LF-6) の (α) の現行利用 — R2 適用時に担当 Claude が追加した項目、R3 査読対象)*: (LF-6) の評価
|η_n| ≤ r_n e^{2C_box} =: η̄_n(Ŵ 上、η_n = (ε_n/ĉ_n)e^{q̂′ − q̂})は、本文では (i) (LF-1) の C_box(t₀ 中心
rescaled 箱の原子に対する Ŵ 上の両側評価)を mate の原子 q̂ と落とす k_min 類の原子 q̂′ の双方に適用し、
(ii) 係数 ε_n = ĉ_{k_min,n}、ĉ_n = ĉ_{mate,n} を (LF-0) の中心正規化表示 child 2 = ĉ_n e^{q̂} + ε_n e^{q̂′}
(q̂(0) = q̂′(0) = 0)の係数として使って得ている。一方 §8.48 (C0-1) は c0_witness-v2 の ĉ_{k_min}・ĉ_{mate} を
canonical_coef-v1 の成分(config 単位の係数 — 窓に依らない)と同定した。§8.50 (CN-1) の下では: (i) q̂′ は
2+1 face(drop_set = {k_min})の原子ではないので face の box_fit は覆わず、§8.25 の型のどの field もその箱
evidence を持たない; (ii) raw 原子は絶対変数 t の原子なので、窓の上での 2 項の振幅比は config 単位の係数比に
|e^{q_{k_min}(t) − q_{mate}(t)}|(窓中心では (CN-2) の定数項の差)と §8.48 (C0-2) の有界因子を掛けたもので、
前者は窓位置について有界でない。関数として η_n(t) = (c̄_{k_min} e^{q(ξ_{k_min}; t)})/(c̄_{mate} e^{q(ξ_{mate}; t)})
(§8.48 (C0-0) の c̄・ξ — (LF-6) の B₂⁽⁴⁾ = B₂⁽³⁾(1 + η_n) と同じ関数)であり、|η_n| ≤ η̄_n は自動ではない。
**反例**(repo 外 `E:/tmp/wigner-splat-rf-review-20261110/check_lf6_alpha.py`、mpmath 30 桁): δ_ℱ = 1/2、R_ℱ = 1、
全原子 A = 0; child 2 = mate (B, c̄) = (0, 1) + k_min (1/50, 10⁻³); child 1 = −(K/2)e^{i(t − t_s)/2} −
(K/2)e^{0.501 i(t − t_s)}、K := 1 + 10⁻³e^{t_s/50}; W = [499.5, 500.5](t₀ = 500、L_C = 1)、S = t_s + [−1/8, 1/8]、
t_s = 499.75。全原子が絶対箱内かつ t₀ 中心箱内(A = 0)、子内 scale 0.02・0.001 ≪ 子間 0.5、両 pair は held
(sup_W|η̃_i| = 0.01、0.0005 ≤ 1/8)、r_n = 10⁻³(絶対原子の係数比 — canonical 座標では §8.48 (C0-2) の窓に
依らない有界因子だけ変わり、ε を小さく・窓を遠くに取り直せば同じ現象が出る: sup_W|η_n|/η̄_n ∝ e^{t₀/50})、
(α) の分類条件は成立(ε′_n = 0.0246 ≤ ‖g₃‖_Ŝ/2 = 0.478)。しかし sup_W|η_n| = 22.2 ≈ 7.2·10³ η̄_n、
sup_W|g₄ − g₃| = 0.956 > ε′_n、**R₄ = 5.93 > 3R₃ = 3.01**(source 幅を 1/8、1/32、1/128 にすると R₄ = 11.9、
47.4、190、R₃ = 1.00 のまま; 同じ config でも窓を t₀ = 0 に置けば sup_W|η_n| = 1.01·10⁻³ ≤ η̄_n = 3.08·10⁻³)。
SPLIT4 の gap・pairing margin など他の typed field は未照合。よって **|g₄ − g₃| ≤ ε′_n と (α) の R₄ ≤ 3R₃
(alpha_proven の内容)は、W 上の評価 sup|η_n| ≤ η̄_n そのものの evidence を持つ要素についての主張に限定**する
(その evidence の下で (LF-6) の導出は逐語で成立; (i) の箱だけでは足りない — 上の例は両原子とも t₀ 中心箱内 —
ので、箱ではなく評価そのものを evidence にする)。限定しないもの: ratio_branch の二択、(α)/(β) の分類条件
(数 ε′_n := 8 r_n e^{2C_box} と ‖g₃‖_Ŝ/2 の比較)、(β) の routing record face_deep_flat-v1、order_drop の
routing — いずれも |η_n| ≤ η̄_n を不等式として消費しない(ε′_n・η̄_n・g₃・R₃・R₄ は §8.25 の外では §8.26 (N4) の
adapter 記述と §8.29 (RC-3)(0)(b) = alpha_proven の消費にしか現れず、face_deep_flat-v1 の consumer は §8.26 の
(N4) → (N7) の routing のみ — grep)。なお「c₀(config) が小さければ窓の上でも当該原子の項が小さい」という
読みは遠方窓では成立しない(上の例)— (β)・order_drop 以降の lane がこの読みに依るかどうかは本 packet では
扱わない((BX-4))。
*維持*: (LF-0) の dilation 恒等式 Â_j = A_j L_C²、B̂_j = B_j^{(t₀)} L_C と、t₀ 中心箱の下での
|Â_j| ≤ (1 − δ_ℱ)L_C² ≤ 1 − δ_ℱ、|B̂_j| ≤ R_ℱ L_C ≤ R_ℱ(**条件付き計算** — 条件 = box_fit); (LF-0′) の
K_face 上の比較補題(TN-3 の系、箱内係数の関数族への主張); (LF-2) の `explicit` 構成子; (LF-4) の証明
((H3) box_fit を**仮定**として使う — 仮定の内容は不変なので証明は不変); rescale_record(exact 計算と
K_face 所属の**直接**検証 ref — box_fit と独立の evidence); (LF-6) の導出(G の chordal Lipschitz 評価と、
|η_n| ≤ η̄_n の下での (α) R₄ ≤ 3R₃ — 証明は不変、前提の供給が上の限定); (LF-5)・(LF-7) の契約の形(版は (BX-2))。

**(BX-2) versioned 型(定義 + consumer の versioned 置換)**:
  `box_fit-v1.1 := explicit(centred_coefficient-v1 ref(§8.50 (CN-4) — 要素ごとの B_j^{(t₀)} = B_j + A_j t₀
   の計算 ref、t₀ は window_geometry / zf_anchor の同一オブジェクト参照), 検証値(各原子 j について
   |A_j| ≤ 1 − δ_ℱ と |B_j^{(t₀)}| ≤ R_ℱ の verified flag), checked_same_provenance)` — **構成子は explicit
   のみ**(from_standard_box_premise は存在しない)。(LF-2) の π 適用(child label 交換)は原子ごとの
   evidence の label 更新としてそのまま適用可。
  `face_hypotheses-v1.1 := face_hypotheses-v1 の (H3) を box_fit-v1.1 に置換したもの((H1a)(H1b)(H2)(H4) は
   不変 — (LF-4) が使う仮定の内容は同じ)`。
  `lower_face_input-v2.1 := lower_face_input-v2 の box_fit field を box_fit-v1.1 に、face_hypotheses-v1 を
   face_hypotheses-v1.1 に置換したもの(他 field — origin・rank_r_config-v2・window_contract_r-v2・
   rescale_record — 不変; face_approach_witness field は下記 v2.2 を指す)`。
  `ptn_lower_face-v2.1 := ptn_lower_face-v2 の proven variant の C_r 存在 ref が参照する入力を
   lower_face_input-v2.1 とし、face_approach 記録を face_approach_witness-v2.2 の比較記録の型で読むもの
   (ν_r = 5 記録・trivial_one_component・nogo は不変)`。
  `approach_ratio_bound-v1 := explicit(η_n ref: η_n(t) := (c̄_{k_min} e^{q(ξ_{k_min}; t)})/(c̄_{mate} e^{q(ξ_{mate}; t)})
   — 親 θ_n の terminal_ledger-v1 の exact 係数と raw 原子(§8.48 (C0-0) の c̄・ξ、絶対 Fock 変数 t)から作る
   関数, 検証値: sup_{t ∈ W}|η_n(t)| ≤ η̄_n := r_n e^{2C_box} の verified flag(r_n は (LF-6) の r_n、W は
   window_contract の同一オブジェクト; |η_n(t)| = |c̄_{k_min}/c̄_{mate}| exp Re(q(ξ_{k_min}; t) − q(ξ_{mate}; t)) の
   閉区間上の sup は端点と指数の実部の停留点での値の最大 — exact 計算 ref), checked_same_provenance)` —
   (LF-6) が使う評価そのものの evidence((BX-1) 限定)。**構成子は explicit のみ**。
  `face_approach_witness-v2.2 := face_approach_witness-v2.1(定義 §8.32 (RS2-1))の比較記録を次の 2 点で
   置換したもの: (i) order_drop variant が持つ「one_component face の lower_face_input-v2 ref」を
   lower_face_input-v2.1 に; (ii) alpha_proven variant に approach_ratio_bound-v1 ref を必須 field として追加
   (欠落 = alpha_proven 不成立 — fail-closed)。beta_routed・nogo と他 field(θ 列・face 列・provenance・
   c0_seq_ref・ratio_branch・subsequence_transport)は不変`。lower_face_input-v2.1 の face_approach_witness
   field、vanishing_chart_context-v2(§8.48 (C0-4) の v2.2 版を含む)、(N3)/(N4)、route_context-v2.1、
   window_identity-v1 の g_identity.compared が持つ alpha_proven ref は v2.2 を読む(参照の付け替えのみ、
   各節の定義本文は不変 — 前例 §8.46 (RU-4))。
  `absorb_via_t3a0-v1.3 := absorb_via_t3a0-v1.2(定義 §8.32 [R5-01]、消費 §8.33 (RC2-0)(RC2-2)(RC2-3))の
   ptn_lower_face-v2 ref を v2.1 に置換したもの(identity_adapter・違反度矛盾の T3a-4 義務は不変)`。
  **lane 表 v2.1**(§8.33 (RC2-2) の表の読み替え — 下表に無い行は同文、廃番・空 lane 込み; 行名を変えるのは
  terminal の adapter が変わる L1 / L10 と残差 L21 のみ [R-T3A0BOX R2-01]):

| 行 | §8.33 (RC2-2) の文面 | lane 表 v2.1 での読み | 行名 |
|---|---|---|---|
| L1 | (N1) lower_rank_exact → ptn_lower_face-v2.proven(two_children)かつ checked_pair_identity-v2 → directly_absorbed(absorb_via_t3a0-v1.2、g_identity = exact) | ptn_lower_face-v2.1.proven、absorb_via_t3a0-v1.3(他は同文) | **L1-v2.1** |
| L2 | (N1) lower_rank_exact → ptn_lower_face-v2.nogo → nogo_to_detected-v1 成功 → nogo | ptn_lower_face-v2.1.nogo(variant は不変) | L2(保持) |
| L10 | (N3) vanishing → (N4) alpha_proven → directly_absorbed(absorb_via_t3a0-v1.2 — (RC2-3)(b)) | alpha_proven は face_approach_witness-v2.2 のもの(approach_ratio_bound-v1 ref 付き)、absorb_via_t3a0-v1.3 | **L10-v2.1** |
| L11–L14、L16–L20、L28 | (N3) を通る行(context = vanishing_chart_context-v2) | context が読む face_approach_witness が v2.2(行の文面は同文) | 保持 |
| L21 | T-v2 ∪ U-v2 のいずれの constructor も構成できない = unresolved(tag 4 種) | T-v2 を T-v2.1(T-v2 の L1-v2 → L1-v2.1、L10-v2 → L10-v2.1、他の行は本表の読み)に置換; U-v2 と tag 一覧(NOGO-CONV-N1・NOGO-CONV-N4・CTX-MISSING・REF-MISSING)は不変 | **L21-v2.1** |

  lane 番号と各行の terminal constructor の種類は不変。(RC2-3) の矛盾導出は入力 ref の version
  (absorb_via_t3a0-v1.3・ptn_lower_face-v2.1・face_approach_witness-v2.2)以外同文 — (b) の |η_n| ≤ η̄_n は
  alpha_proven が持つ approach_ratio_bound-v1 が供給し、以降は (LF-6) 本文どおり。(RC2-6) の閉包 statement は
  行名以外同文 — 網羅は残差 lane の定義によるので、L1 / L10 に入れなくなった要素は L21-v2.1 が受ける((BX-3))。
  `remez_ready-v1.3 := remez_ready-v1.2(§8.32 [R5-02])の「全 route closure ref」を route_closure-v2.2(下記)に
   置換したもの(t3c_handoff-v1.1 record ref・T3c 完了 ref・C₂₂ ref・checked_clear evidence と §8.26 (RS-3) の
   4 field 規約は不変 — T3c 完了 ref が供給されるまで構成不能なのも同じ)`;
  `t3_gate-v1.4 := t3_gate-v1.3(§8.34 (OV-4) — unresolved を unresolved-v1.2 にした版)の directly_absorbed の
   入力型を (absorb_via_t3a0-v1.3 | block_dominant ref) に、remez_ready を remez_ready-v1.3 に置換したもの(他の
   terminal constructor — nogo・retract_exact_qr・unresolved-v1.2・t3c_handoff-v1.1・t2cov_handoff・t3b_handoff —
   不変)` [R-T3A0BOX R1-01];
  `route_closure-v2.2 := route_closure-v2.1(§8.46 (RU-2) — §8.33 (RC2-7) の field + lane_emptiness-v1 ref)の
   次の 4 field を置換したもの [R-T3A0BOX R2-01]: (i) lane 表と terminal 割当 := 上の lane 表 v2.1(L1-v2.1–L28);
   (ii) 定義 ref := absorb_via_t3a0-v1.3 / t3_gate-v1.4 / window_identity-v1 / checked_pair_identity-v2((RC2-7) の
   「absorb_via_t3a0-v1.2 / t3_gate-v1.2 / …」の置換); (iii) 矛盾導出 ref := (RC2-3) を上の version で読んだもの;
   (iv) 条件付き閉包 statement := (RC2-6) を lane 表 v2.1 の行名で読んだもの。他の field — 入力型
   base_context-v2.1 の検証 ref・残差 lane の tag 一覧・node 排他・網羅 evidence (RC2-1)・nogo_to_detected-v1
   定義 ref・deep_flat 組立 identity check ref (RC2-5)・lane_emptiness-v1 ref・checked_same_provenance — は不変`。
  L1-v2.1 / L10-v2.1 の directly_absorbed は t3_gate-v1.4 に落ち、他の行の terminal は v1.3 と同一 constructor
  なので v1.4 でも同じ(§8.34 t2cov_discharge-v1 が参照する t2cov_handoff record も不変)。型の鎖は
  box_fit-v1.1 → face_hypotheses-v1.1 → lower_face_input-v2.1 → ptn_lower_face-v2.1 → absorb_via_t3a0-v1.3
  (および approach_ratio_bound-v1 → face_approach_witness-v2.2)→ lane 表 v2.1 → t3_gate-v1.4 →
  route_closure-v2.2 → remez_ready-v1.3 とつながる。**付け替えない consumer**(本 packet の対象外 — (BX-4)):
  §8.46 (RU-9) route_update-v1 が持つ route_closure-v2.1 ref と (RU-1) の t3_gate-v1.2 言及。
  window_identity-v1(§8.29 (RC-3)(0))が参照する rescale_record は不変なので置換しない。consumer の
  列挙は grep(lower_face_input-v2 / ptn_lower_face-v2 / face_approach_witness / absorb_via_t3a0 / box_fit /
  face_hypotheses / t3_gate / route_closure / remez_ready / L1-v2 / L10-v2 / T-v2 / alpha_proven)による。

**(BX-3) 帰結(型の事実 — 不等式なし)**: (a) box_fit-v1.1 を構成できない要素(中心化係数が箱外)は
lower_face_input-v2.1 を構成できず、ptn_lower_face-v2.1.proven の ref を持てないので、(N1) lower_rank_exact
から L1-v2.1 の directly_absorbed(t3_gate-v1.4)には入らず **残差 lane L21-v2.1 の unresolved(REF-MISSING —
node (N1) の必須 ref 欠落; §8.33 L1 行の「構成不能なら REF-MISSING」と同じ規約)** に落ちる(fail-closed)。
(b) (N2) vanishing_c0 の要素で face_approach_witness-v2.2 を構成できないもの — (α) の分類条件が成立するのに
approach_ratio_bound-v1 を持てない(W 上の sup|η_n| が η̄_n を超える)、または比較記録が order_drop で
one_component face の lower_face_input-v2.1(その box_fit-v1.1)を持てない — は、witness を field に持つ
vanishing_chart_context-v2(§8.32)を構成できず、**L21-v2.1 の unresolved(CTX-MISSING — 段階型 context
不成立)** に落ちる(L10-v2.1 にも (N3) を通る他の行にも入らない)。order_drop 側は保守的な選択である:
(LF-5) の one_component 契約は箱を使わないが、box_fit は全 face の lower_face_input で必須 field((LF-2))
なのでそのまま必須とし、not_needed 型の緩和は登録しない((BX-4))。(a)(b) は §8.47 追記 2 Q3(ii) の
CTX-MISSING(head 前の context 不成立 — 中心 evidence 側)とは原因が別(箱・振幅比の evidence 側)の同種の残余。
中心が有界な列でも box_fit は自動では成立しない
(§8.49 (C27-3) — 中心有界 evidence sup|t₀| ≤ T_seq から従うのは半径 R_ℱ + (1 − δ_ℱ)T_seq の拡大箱で
あり、K_face の定数が T_seq 依存になる; 本 packet はこの拡大箱経路を採らず登録もしない)。**注意**: §8.51
(C28-2) の bubble 族は全原子 A_j = 0 なので box_fit は任意の窓で自動成立する — 本訂正は constructor の
健全性の穴を閉じるものであり、遠方窓(中心逃避)の coverage を修復するものではない。

**(BX-4) 非主張**: 不等式・床・有効定数; L1-v2.1 / L10-v2.1 の空性・非空性と countersequence の coverage; (LF-4)
の再証明(不要); (LF-6) の (α) を窓局所の振幅比で述べ直した補題と、(N2)/(N3) の c₀(config)・r_n を窓局所の量に
置き換える routing の再設計(候補 — 本 packet は evidence の要求で fail-closed にするだけ); (β)・order_drop
以降の行(L11–L14、L16–L20、L28)が「c₀(config) → 0 ⟹ 窓の上で小さい」に依るかどうかの監査; one_component
face の box_fit の not_needed 化; P6 側の再スコープ(P6-CENTRE-RESCOPE); §8.46 の P6 参照と、route_update-v1
(§8.46 (RU-9))が持つ route_closure-v2.1 ref・(RU-1) の t3_gate-v1.2 言及の付け替え(P7-CONSUMER-CORRECTION);
§8.48 (C0-5) が別 packet とした context v2.2 入力での lane 表の再証明; box_fit を満たさない要素の数学的扱い
(§8.49・§8.51 FAR-WINDOW); 人間による査読。

**(BX-5) 注記・台帳(append-only)**: §8.25 末尾(3 行、pointer)、§8.33 末尾(2 行、pointer)。§4 T3a0 行の
注記を本節への pointer に更新(受理状態は維持 — 撤回範囲は本節が正本)、§4 に GC-5-T3A0-BOX 行、§11。
受理済み本文・受理記録(§8.25 の R-T3A0 記録、§11 v0.29.50/56)は不変。§8.50 (CN-3) の読み表は (LF-6) の行を
持たない — その読みは本節 (BX-1) が与える(§8.50 本文は不変)。

**主張の性格**: 受理済み主張の部分撤回・現行利用の限定(反例 1 件、repo 外の数値確認つき)+ versioned 型の登録(証明なし; 複数 LLM の fixed-SHA 査読のみ・
人間による査読は未実施)。

**受理記録(R-T3A0BOX、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `502602b` REQUEST_CHANGES
(blocking 1: lane L1-v2.1 / L10-v2.1 の directly_absorbed が読む absorb_via_t3a0-v1.3 を受ける terminal 型が無い —
適用 `bb4a15f`: t3_gate-v1.4 と route_closure-v2.2 を登録 [R1-01]; non-blocking: 撤回範囲・維持項目・box_fit-v1.1 の
十分性(luna の独立検算: A = 0.4、δ_ℱ = 0.5、B = 0、R_ℱ = 1、t₀ = 3 で B^{(t₀)} = 1.2)・REF-MISSING / CTX-MISSING の
区別・差分範囲・31 passed)→ R2 `bb4a15f` REQUEST_CHANGES(blocking 1: route_closure-v2.2 が terminal gate だけを替え、
lane 表と adapter 定義 ref は absorb_via_t3a0-v1.2 のまま — 適用 `9534c93`: lane 表 v2.1 の読み替え表、(RC2-7) の 4 field の
置換、remez_ready-v1.3 [R2-01]; 同じ commit で担当 Claude が (LF-6) (α) の項((BX-1) 限定、approach_ratio_bound-v1)を
追加; non-blocking: t3_gate-v1.4 自体は well-formed、§8.46 route_update-v1 の route_closure-v2.1 参照は P7 側の更新が別途
必要)→ **R3 `9534c93` ACCEPT**(blocking 0。luna の確認: R2-01 の読み替えは型参照上つながり、L21-v2.1 の残差定義と
REF-MISSING / CTX-MISSING の割当は一貫 — context v2.2 入力での lane 表再証明は非主張なので確認は型の読み替えまで;
(LF-6) の係数比は窓上の振幅比として自動では扱えない(§8.48 (C0-1) は config 単位、§8.50 (CN-1)(CN-2) は絶対座標と
窓中心係数の差); (BX-1) の数値を記載パラメータから独立に再計算(インライン Python、W・S 各 2,000,001 点 — repo 外の
script は読まず): ε′ ≈ 0.024642 ≤ ‖g₃‖_S/2 ≈ 0.478226、sup_W|η| ≈ 22.2478、R₄ ≈ 5.93029 > 3R₃ ≈ 3.00967 で記載値と整合;
(LF-6) の項は face_approach_witness の interface と consumer 更新に直接つながるので本 packet に含めてよい; β routing・
order_drop・ratio_branch の分類が |η| ≤ η̄ を前提にしないという限定は式と整合; P7 の route_update 参照更新と context v2.2
入力の lane 表再証明は非主張として明記されている; 差分は対象文書のみ(194 行追加、§4 T3a0 注記の 1 行置換)で受理済み
主張の削除・書換えなし; 31 passed。luna の未確認: 完全な列レベルの typed witness、context v2.2 入力に対する lane 表の
再証明)。blocking 計 2 件(型の接続 2、数学 0)、3R(見積 2–3R 内)。
**受理後注記((BX-1) の数値例の読み — luna R3 non-blocking 3、本文は不変)**: (BX-1) が「反例」と呼ぶ一組は、(α) の
分類条件を満たす要素で窓上の評価 |η_n| ≤ η̄_n と R₄ ≤ 3R₃ が成立しないことの検算であり、ratio_branch = vanishing と
subsequence_transport(列条件)を含む完全な alpha_proven witness ではない(SPLIT4 の gap / pairing margin も未照合)—
**完全な typed countersequence の実例としては扱わない**。approach_ratio_bound-v1 を必須 evidence とする fail-closed の
変更は、この限界と整合する(luna)。

**注記(2026-11-10、P7-CONSUMER-CORRECTION — 本文・受理記録は不変)**: (BX-2) の route_closure-v2.2 / remez_ready-v1.3 /
t3_gate-v1.4 を置換した現行版(v2.3 / v1.4 / v1.5 — lane_emptiness の参照の付け替え)は §8.55 (PC-2)。

### 8.53 GC-5-PS7 CONSULT-29 PS7-STATEMENT((PTN-22) と単位 step の statement の形・量化域・(E-w) への出口 — consult #29 設計記録、Astra、packet 未起草)

**経緯**: §8.51 追記 2(FW-WITNESS-AUDIT)を受け、orange GO 2026-11-10(AskUserQuestion「Astra に相談 #29」)。Astra = gpt-6-astra、
reasoning xhigh、read-only、fixed HEAD `180501e`、2026-11-10 13:29–13:48; 原文 `E:/tmp/wigner-splat-rf-review-20261110/astra-consult29-ps7.md`、
prompt 同 folder `astra-consult29-ps7-prompt.txt`(repo 外)。brief は audit の結論と担当 Claude の診断を (G1)–(G8) として「記録事実・
検証対象」の形で渡した(内容は §8.51 追記 2 と同じ)。**Astra の関与申告**: consult #28 で bubble 族を導いた相談担当であり、今回
その導出も再検証した; Sol の設計と luna の受理・裁定を正しさの前提にしない。以下「判定」は Astra、「確認」は Astra の本文照合、
「計算」は Astra の独立計算(70 桁)、「提案」は Astra の提案・推論、〔担当 Claude〕は本 session の照合・検算(repo 外
`E:/tmp/wigner-splat-sepcheck-20261110/astra29_check.py` / `.out`、mpmath 70 桁; (C29-3) ③ の envelope の sup だけ float64 の格子)。

**(C29-1) Q1 現行 statement の状態 — 判定: R-held の「点ごとの block envelope で重み付けた単位 step を m に依らない定数で」は偽。
ただし §8.51 追記 2 の q_band 判定には誤りがあり、修理版を登録済み (PS-7) の完全 typed 反例とは認定できない。**
- 計算: 修理版(h = e = d³、零点対 x_b = ¼、y := x − ¼)では B₁ = −hyE(hy)、B₂ = h(y − e)e^{dy}E(h(y − e))(E(z) := (e^z − 1)/z)。
  J 上で一様に g = d|y| + O(d²); 二つの零点 y = 0、e の間では両 block が同符号で絶対値の一致する点があり、そこで g = 2 は厳密。
  sup_J|1 + H| ∼ 3d/4、sup_I g / sup_J g ∼ 8/(3d)(d = 1e-2 / 1e-4 / 1e-6 で sup_J|1 + H| = 0.00752685208 / 7.50028112e-5 /
  7.50000281e-7、比 267.715332 / 26667.6672 / 2666667.67)。chain の ρ が ½ より小さくても J = [−½, −½ + ρ] で同じ漸近。
  〔担当 Claude〕再計算で同じ値(全桁一致)。
- 確認: §8.2・§8.3 の明記された前提(衝突列 s_m = d + h → 0、T3、child_collision_witness、held cover — 細分不要、zero-pruning /
  active children、divisor D = 1、任意の固定 c₁・ρ に対する深平坦)に違反は無い。radial signature は [4] だが、それを除外する cut の
  仮定は A.0 / A.1 の設定に無い。
- **訂正(§8.51 追記 2 (i) の q_band 判定)**: §8.6 (N-0) の λ は Φ_p = B₁ + e^p B₂ の **shifted 四位相**(§8.4 (EX-4) の
  {g_{1,1}, g_{1,2}, p + g_{2,1}, p + g_{2,2}})の距離であり、audit の script は元の原子間距離 λ = d + h を使っている。identical source
  の中心 x₀ = −25/52(ρ = ½)で p₁ = −d − e/x₀² + o(e)、p₂ = e/x₀³ + o(e)、λ ∼ (2e/|x₀|³)^{1/2}。したがって修理版は
  α₁ ∼ −0.2357165/√d、α₂ = −½ で、**どの固定 R_Q に対しても eventual に q_band(§8.7 (v-a))を破る**。逆に元の parametrization
  (d = ε²、h = ε⁴、e = ε)は α₁ → 0、α₂ = −½ で、「元族は q_band で排除」という理由は成立しない。元の source 窓が §8.37 (PS-4)-v1.1 の
  instance でないという指摘は維持; source を identical に直しても発散は残るが、全 witness の構成は今回完了していない。
  〔担当 Claude〕§8.4 (EX-4) と §8.6 (N-0)(0b)(0c)(r = 0 ⇒ Φ_p ≡ 0、共通 gauge は Φ_p の quotient)で (N-0) の位相が Φ_p のもので
  あることを確認。再計算(中心 x₀ = −25/52): 元族(ε = 1e-2 … 1e-5)α₁ = −0.1017 / −0.0322 / −0.0102 / −0.0032、修理版
  (d = 1e-2 / 1e-4 / 1e-6)α₁ = −2.358 / −23.57 / −235.7(α₁√d = −0.23582 / −0.23572 / −0.23572)、両方とも α₂ = −0.5・|α₀| ≤ 0.021 —
  Astra の値と一致; 元の原子間距離を λ に使うと audit の値(元族 α₁ ∝ ε⁻¹・α₂ ∝ ε⁻³、修理版 (α₁, α₂) ≈ (−1.00, −9d))が再現される。
  元族が v3 の flag |α_k| ≤ R_Q/2 を通るのは R_Q ≥ 1 のとき(R_Q は §8.6 (N-6)(6a) の global 宣言定数で、値は本文で未指定)。
- 何が反駁されたか(判定): **反駁済み** = R-held 全体について §8.2 の bi-graded cost で一様化する weighted unit step の形(固定窓
  なので指数を 9 より大きくしても救えない); **同じ反駁を受ける** = 型条件を除いた全窓版の PTN 不等式; **未判定** = 完全な現行
  typed (PS-7)(修理版は正しい q_band を満たさず、元族の修正版は全 field 未構成); **反駁されていない** = A.0 の held 化、A.1 の
  閉じた三場合、局所の JF₉ / D10 / WE₉、(E-w)、Gaussian closure 自体。§8.15 追記の no-go 基準(指数 9 でも定数が 0 に落ちる列)は
  広い unit step について発動する — **現行 PBK-22-w 経路をそのまま完成させることへの no-go**。ただし完全 typed evidence が未構成の
  まま (PS-9) の detected が完成したとは扱わない。

**(C29-2) Q2 pairing margin と定義域 — 判定(提案): 現文を一つの読みに統一するより、tree topology と radial dispatch を別 field に
する第三案を推奨。**
| 読み | GC-4A / (PS-7) の範囲 | T3 衝突列の近い cell と帰結 |
|---|---|---|
| R-sig | tree pair と一致する radial 2\|2、cut と held を要求; (PS-7) はさらに既存の window・band 条件 | 有界中心では eventual に [4] で GC-4C 行き; bubble は対象外 |
| R-held | T3 + 両 pair held を GC-4A に含める; (PS-7) はそのうち全 typed 条件を満たす部分 | near cell も対象; 広い weighted step は偽; §8.1 の [4] dispatch と範囲が衝突 |
| 二軸を明示(推奨) | tree_shape = T3 は解析資産の入力、radial_signature と cross-gap は route 選択用 | cut 域を GC-4A、[4] 域を GC-4C が担当; T3 用の局所資産は両方から利用可 |
- 確認: R-sig は §8.1 (1)(3)(4) の dispatch と整合、R-held は §8.2・§8.3 の設定と §8 冒頭の実係数例に整合。dispatch 表の行名
  「2|2」自体が周波数条件を含むので、条件欄に cut の再掲が無いことだけでは R-held を正当化できない。
- 計算: collision scale s₀ の配置で cut があるなら M₀ ≤ s₀²|t₀| + s₀、standing box からも M₀ ≤ 2(1 − δ_ℱ)|t₀| + 2R_ℱ — これは
  **必要条件**であり、遠方へ行けば cut が生じるという十分条件ではない(実係数族にはいつまでも生じない)。
- 受理済み資産への影響(判定): §8.2–§8.16 は R-sig に限定しても初等評価・局所解析は壊れないが、広い T3 入力への供給と記された
  箇所は再スコープが要る(A.0 / A.1 を「cut 域だけの定理だった」と事後的に読み替えるのは不適切); §8.17–§8.46 の条件付きの数学を
  この反例だけで撤回する理由は無いが、そこから全窓 PTN が出るという接続は未成立(§8.18・§8.20 の撤回部分は復活しない);
  R-sig + compact centre では「root collision + 有界絶対中心 + cut」の列は空で、その部分域の結論は vacuous(SIGMA0 の raw 四原子定理全体が空になるわけではない); GC-4C は [4] を
  引き受ける以上 bubble 問題が残り、同じ二 child の pointwise envelope を使えば同じ反例; **今回直ちに否定される受理済み proof
  claim は特定していない**(広い step は未完成、(PS-7) は statement 登録)— 問題は登録した目標と consumer coverage の不整合。
  pairing margin は参照語を残さず、原子の帰属・cross-gap の下限・保証区間・held witness を明記する interface にすべき(採否は
  設計判断)。

**(C29-3) Q3 assembly が消費できる restatement — 判定(提案): 四原子の (E-w) が目的なら、Fock norm による大域評価を正式な出口に
する; 二窓 kernel を維持する場合は unweighted mode が第一候補。**
- consumer が必要とするもの(確認 — FR 文書 §10.8 (W1-exit)/(W3-chain)/(C0-product)/(W4-exit)): M := max_i‖B_i‖_ℱ として
  (a) 同じ評価量で反復できる step、(b) endpoint envelope の M による上界、(c) terminal での **M/‖F‖ の相殺**。滑らかな majorant
  だけでは (c) が欠ける。FR の C0 は singleton の床を使うので 2|2 へそのまま移植できず、bubble を terminal 内に置けば
  M‖g‖/‖F‖ → ∞。
- ① *routed 近傍の外と中を分ける*: 𝓑 を拡大 bubble・移管域全体として、W ∖ 𝓑 と 𝓑 の両方で |F(t)| ≤ K_k(L/s)⁹𝓔(t)A_S
  (入力振幅 A_S := ‖F/𝓔‖_S と出力 envelope 𝓔 は共通)を登録する形。外側だけの旧 g 比較 + 内側の |F| 評価では連鎖契約にならない;
  source 自身が bubble を含む場合にも同じ A_S が要る; 有界中心・固定 scale では成立の見込み、全 ray の費用付き版は未証明;
  §8.17 (AT-3) の静的 cover と §8.24 (TS-2) の簿記は再利用可(cover は内部評価の証明ではない)。
- ② *左辺だけ固定幅で均す*(‖F/E_r‖_I ≤ K_kρ⁻⁹‖g‖_J): 発散は抑える(損失は概ね 1/r)が、**この形だけでは反復できない**(次の
  step が要求する旧 ‖g‖_J を regularised 出力が支配しない)。chart 半径が零点間距離とともに縮めば 1/(ε + r) 型の発散が戻る。
- ③ *両辺を同じ E_r*(‖F/E_r‖_I ≤ K_kρ⁻⁹‖F/E_r‖_J): 形式上は連鎖できるが、**旧 bi-graded 費用だけの位置一様版は偽**。反例
  (計算): 元族で ε = T⁻²、零点対を T + 0.15、両 child に共通因子 e^{−t²/4}、r = 0.1、I = T + [−½, ½]、J = T + [−½, 0] とすると
  比 ≳ 0.3356T(T = 100 / 1000 / 10000 で下限 33.62 / 335.62 / 3355.69)、一方 Λ₁ + Λ₂ = 2T⁻⁸ → 0(平滑化が共通 Gaussian の傾斜で
  窓端へ偏る)。absolute-phase 費用を払う版(二次予算の新規計上が要る)や、共通 gauge を除いてから均す
  Ê_r(t) = |e^{q_*(t)}| sup_{|u − t| ≤ r} max_i|e^{−q_*(u)}B_i(u)| は否定されないが、費用・gauge 選択・source transfer は新規義務。
  regularisation の費用: smooth child majorant を半径 r 広げる指数損失は (1 − δ)rt + (1 − δ)r²/2 + Rr — 最後に一度なら線形、
  毎 hop なら O(rT²)。〔担当 Claude〕反例を再計算(E_r は |u − t| ≤ r の実軸全体で、I への切断なし): 比は T = 100 / 1000 / 10000 で
  44.1 / 442 / 4418(比/T = 0.441 / 0.442 / 0.442 — Astra の下限 0.3356T 以上で T に比例; 最大点は、近傍の左端 t − r が零点対の
  約 0.55/T 左に来る位置)。
- ④ *unweighted mode*(FR §10.3 の形: ‖F‖_{I_k} ≤ K_kρ⁻⁹ exp(A_{H,k} + κΛ_{atom,k}ρ)‖F‖_{J_k}、A_{H,k} = log(sup_{I_k} max_i|B_i| /
  sup_{J_k} max_i|B_i|)): [推測] 成立を目指す価値がある — 単位 step の反例は反例にならず、零点を含む source でも分母の区間 sup は
  正; A_{H,k} ≤ log C_{K2} + 2log(1/ρ) + (1 + ρ)Λ_{atom,k}(各 child に受理済み K2)で FR §10.5.4 補題 PΣ-3 の型に接続でき、terminal は
  ‖F‖_{I_N} ≤ e²‖F‖_ℱ で閉じる(この接続と terminal の評価は Astra の記述 — 本 session では未照合); 残る難所は四原子 numerator の
  一様比較(pointwise weighted 評価からの自動変換ではない — 未証明)。
- ⑤ *atom-level envelope*(E_at := max_j|c_je^{q_j}|、‖F/E_at‖_I ≤ K_kρ⁻⁹e^{κΛρ}‖F/E_at‖_J): 零点による envelope 崩壊が無く連鎖
  可能; [推測] 妥当だが未証明(閉包文書 §4.3.5.1 の四項比較・二尺度問題へ戻る; raw 係数を public ledger に戻さない接続が要る —
  §7.2)。
- ⑥ *pointwise envelope + frequency cut*: inf_J min_{j,k}(ω_{2j} − ω_{1k})·ρ ≥ 7π ⟹ ‖g‖_I ≤ 2‖g‖_J(指数 0、追加の勾配費用 0;
  零点は (C29-4))。cut を持つ step どうしは反復可能だが、[4] の step・terminal の相殺・任意に短い (PS-7) source は別問題で、
  これだけでは programme は閉じない。
- ⑦ *Fock norm 参照の大域出口(Astra の推奨)*: |A_j| ≤ 1 − δ、|B_j| ≤ R の raw ≤ 4 原子和 F に
  **|F(z)| ≤ C₄(δ, R)‖F‖_ℱ exp((1 − δ)|z|²/2 + (R + 1)|z|)**。§8.40 (AN-1)・§8.41 (RC-1)(iii) から導ける(Astra が三角系の対角
  成長・Gronwall・原点の 0–14 jet の Fock 評価を独立に確認; 原子の重複・係数零を許し、bubble・held・窓位置に依らない)。
  𝓔 := C₄M exp(…) と置けば、(c) の「相殺込みの評価 |F| ≤ (‖F‖/M)𝓔」を直接供給する — chain も regularisation の費用も要らない。
  残る接続: 各 F = U_m⁻¹v_{ℓ,m} が **original 座標の箱内の raw 四原子和で norm 1** であること(FR §10.8 の EW-B / EW と同種の証明が
  要り、unitarity だけでは足りない); FR4 frame 構成全体や (E-d) の完成は主張しない。
- 資産の扱い(判定): A.2–A.4(JF₉・D10・WE₉)の局所定理は保持 — ① の外側解析の候補だが新 envelope の定理とは別、⑥ の大 gap
  step と ⑦ には不要; §8.17 の atlas・静的 cover は ① で利用(③④ へ自動移植不可、⑦ には不要); §8.19・§8.21–§8.23 の条件付き
  frame・jet / core floor は保持(bubble 全体の分母床へは拡張しない; ⑦ は carrier floor を消費しない); SIGMA0 §8.39–§8.46 は
  ⑦ が P1 / P2 を直接利用、P3 / P4 は指数 9 の局所比較に有用、P5–P7 は raw 出口には不要(既存の訂正は継続); T3a §8.25–§8.37 は
  旧 countersequence / window 型の結果として保持(評価量を変える場合は consumer を再定義; ⑦ では PTN の完成を待たない)。
  注意: §8.2 (BRF-5) の終点 1 − δ/4 と FR (E-w) の 1 − δ/2 は同じ保証ではなく、chain 案はこの差を明示的に解決する必要がある。

**(C29-4) Q4 位相数え上げと M* — 判定: 零点が無ければ 3π / 6π の評価は正しい; 零点を含む場合は位相変化の定義が要るが、二つの
帰結は補完できる; 最適定数は未確定。**
- 計算(独立導出): a_i(t) = log|c_{i2}/c_{i1}| + Re(q_{i2} − q_{i1}) は実二次式で、符号で分けた dominance 区間は合計高々 3;
  各区間で dominant atom を外した因子の偏角は [−π/2, π/2] に入る ⇒ §8.51 追記 2 (3) の評価どおり(|z_i| ≡ 1 は tie を一方へ固定、
  零係数項は singleton として扱う)。
- 零点: 片側だけの零点、または次数の異なる共通零点では projective 延長で g = 1(深平坦ではない); 同次数の共通零点は共通因子を
  除けば quotient が非零解析的に延長する; 位相評価は零点を避ける t + iϵ の列に適用して ϵ ↓ 0。個々の B_i の「実軸上の連続偏角」は
  零点では存在しないので、迂回規約なしに net change は書けない。よって G·s ≥ 7π ⟹ **sup_S g ≥ 1**(零点込みの登録文は
  Re(B₂/B₁) ≥ 0 ではなく g ≥ 1 を結論にする)。深平坦(σ < 1)では quotient の偏角変化は 2arcsin σ 以下なので Gρ > 6π + 2arcsin σ
  なら不可能 — Gρ ≥ 6π + 1 は十分条件(最適閾値の主張ではない)。
- M*: 変更可能(確認 — 閉包文書 §4.3.5.1 補題 G は任意の M* ≥ 16、Q ≥ 2)。原子 4 個・B = 4Q に対し M* ≥ max{16, (8 + 7π/ρ)/B} と
  すれば cut を持つ区間で (M₀ − 8)ρ ≥ 7π(Q を増やす必要は無い)。§8.1 の交差・閾値横断数は閾値の大きさで増えない; §8.2 の held 化と
  Λ_i ledger は不変で、(BRF-5) は eventual threshold の取り直しで対応できる; 閾値を上げると [4] 域が広がり GC-4C の負担は減らない;
  ρ は registry の κ̄ から先に固定されるので、M* の変更で κ̄ が変わる設計では循環を点検する; 現行値では閾値 (6π + 1)/120 = 0.1654 に
  対し FR の契約は ρ ≤ δ/8 ≤ 1/8 なので、現在の最小 gap だけでは保証されない。残る深平坦: cut が単位区間の指定 pair 間で保証され、
  上の M* を採れば、unit-source J_k の深平坦は空; ただし (PS-7) の contained source は s → 0 を許すので、Gρ の条件だけでは全
  (PS-7) を自明化できない。

**(C29-5) Q5 packet 順序・リスク・訂正(Astra)**: 判定: centre-coverage の再開より、λ の訂正・unit step の no-go・consumer の出口の
確定を先行させる; §8.49 (C27-5) の訂正 ③④ は独立に継続。
| 順 | packet と一つの主張 / 契約 | 概算 |
|---|---|---:|
| 独立 ③ | P6-CENTRE-RESCOPE: 中心域 evidence 付きの現行適用範囲へ訂正 | 1–2R |
| 独立 ④ | P7-CONSUMER-CORRECTION: ③ の契約を consumer に接続 | 1–2R |
| 1 | LAMBDA-WITNESS-CORRECTION: Φ_p の λ で band 判定を再計算・訂正 | 1–2R |
| 2 | UNITSTEP-NOGO: 任意の固定 ρ > 0 に対する修理版の発散を登録 | 1–2R |
| 3 | TREE-RADIAL-DOMAIN: tree・signature・(PS-7) の対象域と unresolved 部分を分離した interface | 2–3R |
| 4 | EW4-RAW: P1 / P2 を original box に instantiate した norm 参照の大域評価 | 1–2R |
| 5 | EW4-FRAME-BRIDGE: original exact span・norm・箱の供給契約(FR4 側の未供給を明示) | 2–3R |
| 6 | EW4-CONSUMER: δ の対応と、一度だけ使う大域出口としての GC-7 への接続 | 2–3R |
主線 1–6 は暫定 9–15R + 既定の訂正 2–4R(FR4 frame 自体の未完成部分は含めない)。二窓保証を別目的として残す場合のみ追加:
PTN-TYPED-WITNESS(元族 + identical source を正しい λ で全 field に照合し反例か除外条件を確定、1–3R)、PHASE-WINDING(零点処理
込みの位相評価、1–2R)、CUT-ROOTSTEP(M* の選択と cut 域の step、1–2R)、CUT-COVERAGE-COST(閾値変更後の coverage と予算、2–3R)。
Astra 本人の注記: 今回の相談担当の判断だけを、その実装 packet の独立受理には使うべきではない。
**単一最高リスク(Astra)**: source を含む全窓で同じ評価量を運べることを証明せず、局所 floor / routing / 型付き入力の成功を assembly の
完成と取り違えること(今回の具体例: λ の対象違い、bubble 内の分母、terminal の相殺)。
**§8.51 追記 2 への訂正・限定(Astra)**: (G1) 元の原子間距離を λ に使った q_band 判定は誤り — 修理版の「|α_k| ≤ 1.04」は現行定義では
成立しない; (G2)「唯一の候補が pairing margin」は修理版については過大(正しい q_band が別の排除条件になる — ただし機構全体の排除
にはならない); (G6) ほぼ一定の numerator は元族の性質で、修理版では F/(hd) → y² となり零点付近で落ちる(pointwise |f| ≥ 1 は移植
できない; J⁹ 床とは別); (G8)(i) 診断 script は |u − t| ≤ r に加えて u ∈ I に制限しており記載の E_r(全実軸)と異なる — 修理版の
「1.0」には端点切断が効いている; 左辺だけの診断は連鎖を検証していない; (G8)(ii) zero-free の評価は支持、零点処理・最適性・短い
source への適用は別途必要。
**Astra の未検証**: 全 accepted packet の独立再証明・過去レビュー全文・テスト; 完全な (PS-7) witness(R_Q・σ_dv 等の値、全 selector /
boundary chain / deep-vanishing field の供給); 乱数位相診断と adversarial minimisation の再実行・大域最適性; regularised / unweighted /
atom-envelope kernel の全 ray 一様証明、最適位相定数、一般 c・(E-d); FR4 の構成・Gram・全 consumer coverage(EW4 の解析核が使える
ことと、これらの完成は別)。file 変更・worktree・一時 file・常駐 process は無し。

**本節の状態**: 設計記録(packet 未起草、本文・受理記録は不変、何も証明していない)。〔担当 Claude〕の確認と読み(裁定は orange):
(1) **検算**: (C29-1) の q_band(Φ_p の λ)と単位 step の漸近、(C29-3) ③ の反例を再計算で確認した(値は各項)。§8.51 追記 2 の
うち、(i) の q_band の記述と修理版の位置づけ、(ii) の「候補は pairing margin だけ」、R-held の項の「修理版は … typed 条件を通り」、
(O3) と (2) の「分子 |f| ≥ 1.0」「|F| は I_k 上ほぼ一定」(元族の性質)、(2) の診断値「修理版 1.0」(I への切断込み)は、本節
(C29-1)(C29-5) の訂正で読む(追記 2 の末尾に pointer を付した; 追記 2 の記録は当時のまま)。現時点で (PS-7) の反例候補として残る
のは「元族 + identical source」(α は有界で q_band による eventual な排除は無い; 他の field は未照合)。
(2) **読み**: (a) 現行の PBK-22-w(点ごとの block envelope で重み付けた単位 step を bi-graded cost で一様化する形)は、R-held の
定義域では statement の形として成立しない — Astra・audit・本 session の計算が一致する(単位 step の比 8/(3d))。(b) (E-w) については
⑦(= §8.51 (C28-2)(D) の EW4-DIRECT)が chain を経ない出口で、解析核(§8.40 (AN-1)・§8.41 (RC-1)(iii))は受理済み packet の主張
(§8.51 追記 EW4-CHECK Q1); 未確定なのは frame 側の接続(同追記の穴 (2)(3))。(c) ⑦ を採っても、(PTN-22)・BORD-22・T3b / T3c・
中心 coverage が (E-w) 以外の理由で要るか — c = 4 の frame 構成・(E-d)・N1 / N2 / N4 が二窓保証を別に要求するか — は未照合
(同追記 Q3 は「別保証として残る」とだけ記録)。採れば programme 水準の経路変更であり、採否と各 packet の GO は orange。
(d) 訂正 ③④ は継続、CENTRE-COVER-1/2・L8-SEQUENCE-FLOOR (b) は statement の形が決まるまで保留(orange 裁定 2026-11-10、
AskUserQuestion)。**主張の性格**: 設計記録のみ(複数 LLM の相談・数値の補助確認; 人間による査読は未実施)。

**追記(2026-11-10 — §1 の go/no-go 規則との関係、担当 Claude の注; 裁定は orange)**: §1 の規則(第二次・fail-closed 継続)は、
A.4–A.6・B 本体・C 本体のいずれかが blocking counterexample を受けた場合に第一次と同じ撤退規則(「本 route への投資を停止し、
K_c 本体(closure §4.3.5)へ戻る」)が発動すると定め、§8.15 追記(consult #15)は「exponent 9 でも定数が 0 へ落ちる列が出れば PBK22 の
明確な no-go 信号」と明文化している。(C29-1) の単位 step の発散はこの信号に当たる — 対象は、§2 の PBK 層が返すとしている「node
envelope U_H = max(log|A|, log|B|) に対する composite unit-step kernel」の 2|2 instance の形(A.5 の完成対象)であり、完全 typed な
(PS-9) detected の構成ではない((C29-1) 未判定の項)。これを規則の発動と扱うか、kernel の形の再設計((C29-3) ①–⑥)または PBK 層を
経ない出口((C29-3) ⑦)を §1 の route 決定記録の改訂として採るかは、route を決定した orange の裁定事項で、本節は何も決定しない。
参考(本文の確認): §5 GC-0 の audit 帰結 1 は外部 target を (E-w) 形と定め、(E-d) は PBK / Frame 層の内部 certificate 語彙として
いる; FR 文書 §10.8 補題 EW は c = 3 で F := U_m⁻¹v_{ℓ,m} が original parameters(∈ K_{δ,R})の ≤ 3 原子 exact 結合・‖F‖_ℱ = 1 である
ことを frame の性質(同文書 §3: exact span・norm・Gram 保存)から得ている — c = 4 の frame 構成は GC-5 FR4-S1(open)で、同じ性質は未供給。

**追記(2026-11-10 — orange 裁定、AskUserQuestion; 訂正列 ①–④ の受理(§8.55)後)**: ① **経路 = 「EW4 を先に確かめる」**: (C29-3) ⑦ の
出口を、経路を変える前に確認する — (a) §8.41 (RC-1)(iii) を元の箱の raw 四原子和に当てはめた文を査読 packet にする(EW4-RAW)、
(b) frame 側が kernel の結果を使っている箇所と c = 4 で要る性質を read-only で監査する(luna 1 走行)。§1 の route 決定記録を改訂するか
どうかは、この結果を見てから裁定する(未決); A.5b / A.5c / A.6・T3b / T3c・CENTRE-COVER・L8-SEQUENCE-FLOOR (b) は凍結継続。
② **単位 step の no-go は、λ の訂正込みで査読 packet にする**(UNITSTEP-NOGO)。③ branch を origin へ push(`f517b3a` まで)。
(C29-5) の packet 列のうち TREE-RADIAL-DOMAIN・EW4-FRAME-BRIDGE・EW4-CONSUMER と任意 packet は未 GO。

**追記(2026-11-10 — FRAME-DEP-AUDIT: frame 側の依存の read-only 監査、luna gpt-6-luna xhigh、HEAD `f517b3a`; orange 裁定 ①(b))**: 目的は、
(C29-3) ⑦ の出口を採る場合に frame 層と consumer が kernel 層の何に依存するかを、本文の記載として確定すること(経路の優劣は問わない;
依頼文は期待する答えを述べていない)。luna は各項を「確認済み(本文に明記)/ 推論 / 本文から判定不能」に分けて回答した。以下はその記録で、
D2 = FR 文書、D3 = 閉包文書、行番号は HEAD `f517b3a` のもの; 〔照合〕は担当 Claude が当該行を読んで一致を確認した項目(それ以外は luna の記載)。
- **(FA-1) c = 3 の frame 構成は kernel 機構を消費しない**(各項は確認済み、結論は推論): FR-S1′(plain triple)の head floor は補題 W・
  compactness・exact factorization、tail は一様級数評価、norm limit・Gram・exact span は SVD と head–tail 直交性; FR-S1″(nested 2+1)は
  static W′ と finite-m ν-chart(D2 §8.5 acceptance ledger L:299–303〔照合〕)。同節は FR1–FR4 をここで与え、「基点から離れた (E-d) envelope、
  FR5、FR6、FR7 は出ない」とする(D2 L:292–293〔照合〕)。kernel 機構(K2・QR5・RF・S4 step・W1–W4・C0・M1・COV)を消費するのは S4b(routing)と
  S4a((E-w))である(D2 §10.1 の packet 表 L:519–524〔照合〕、補題 EW の証明 L:1553–1563〔照合〕)。補題 N の (N1)(N2) は FR-S1′/S1″ と FR4 が、
  (N3′) は FR6 = 補題 EW が供給し(D3 N-P5、L:1063–1069〔照合〕)、(N4) の定数非依存は補題 EW の定数の記載による(D2 L:1565–1567〔照合〕)。
  frame 構成の外の例外: D3 N-P3(c = 2 の衝突 pair 枠)は W2 を (N2) の jet 二分法と (N3′) の包絡に使う(D3 L:879〔照合〕)。
- **(FA-2) 補題 EW の bridge(c = 3、確認済み)**: F := U_m⁻¹v_{ℓ,m} は ‖F‖_ℱ = 1(正規化と unitarity)で、U_m⁻¹ が gauged atom を original atom の
  非零 scalar 倍へ戻すので、original parameters(∈ K_{δ,R})の ≤ 3 原子の exact 結合である(D2 L:219、L:1541–1544〔照合〕)。補題 EW-B が
  供給するのは original 座標の衝突 scale s̃_m と閾値 m₀ で(L:1513–1535〔照合〕)、gauged frame 経由の移送を採らない理由は、unitarity が norm を
  保存しても pointwise growth を保存しないこと(L:1537–1539〔照合〕)。K_{δ,R} を絶対 Fock 変数の箱と読むのは §8.50 (CN-1)(CN-3) の対応による
  (D2 単独にはその名称が無い — 推論)。
- **(FA-3) c = 4 の frame(確認済み + 推論)**: c = 4 の frame vector が original 座標で「standing 箱内の ≤ 4 原子の exact 結合で、Fock norm が 1
  または一様有界」であるとする受理済みの文は HEAD に無い(GC-5 FR4-S1 は open — §4 L:212〔照合〕)。§8.41 (RC-1)(iii) を F に適用して (E-w) 形を
  得るために、将来の frame packet が明記すべき性質(推論; 括弧内は c = 3 での出所): ① original 座標での ≤ 4 原子の exact 表現(gauge と frame の
  構成)、② その原子の係数が絶対 Fock 変数の standing 箱に入ること(入力条件が gauge 前の parameters に保たれること)、③ ‖F‖_ℱ = 1、または全 m・ℓ に
  共通の上界 M(正規化と unitarity; M の場合は定数に M が掛かる)、④ 指数と定数の対応 δ_ℱ ≥ δ/2・C_lin ≥ R_ℱ + 1・C_w ≥ M·K_R·C_J の宣言
  (c = 3 に類例なし — FR は δ を直接使う)。ker L_π への所属は ①② から従う(§8.40 (AN-4))。
- **(FA-4) ⑦ を採った後も kernel 層の結果が要るか(1 行 1 対象)**:

| 対象 | 現行本文の依存(確認済み) | ⑦ の後も kernel 層の結果が要るか |
|---|---|---|
| GC-5 FR4-S1(frame 構成) | 依存欄は GC-1/2; PBK・二窓比較の記載なし(§4 L:212〔照合〕) | 本文から判定不能 |
| GC-6 ROUTE4 | GC-4A/B/5(L:213〔照合〕) | 本文から判定不能(直接の (N3′) が route coverage を置き換えるかは未記載) |
| GC-7 ENV4/N4 | GC-6; root-only assembly・T² budget(L:214〔照合〕) | 本文から判定不能(費用鎖を省けるか、consumer の再定義が要るかは未決) |
| GC-8 IND・GC-9 CONFL | GC-7・GC-8(L:215–216〔照合〕) | 本文から判定不能 |
| GC-10 PBK-IND・GC-11・GC-12 | GC-4A/B/8/9 ほか(L:217–219〔照合〕) | 一般 c の PBK 帰納を維持するなら要る(推論); c = 4 の (N3′) を直接出すことはこの行を消さない |
| D3 §4.3.6 補題 N(c ≤ 3)・NC program・L2a′ / L2b / L3・T / C1(c ≤ 3 の部分) | FR の black box 引用と N-P3 の W2 | c = 4 の PBK chain を使わない(確認済み) |
| D3 §4.3.7 一般 c の router | 「一般 FR 主軸 + PBK 層」、GC-4 で go/no-go(L:1097–1099〔照合〕) | 現行 route は PBK を消費する; ⑦ へ切り替える場合の改訂は未記載 |

  外部 target: §5 GC-0 は (N3′) を (E-w) 形と定め、(E-d) を枠内部(再帰の子 certificate)の語彙とする(L:231–238〔照合〕)。受理済みの consumer が
  (E-d)・単位 step の不等式・(PTN-22) を外部 target として要求する記載は見つからない(luna の探索範囲で確認済み)。
- **(FA-5) 指数(確認済み / 判定不能)**: δ_ℱ と δ は別の記号で、両者の関係(δ_ℱ ≥ δ/2 など)を宣言する受理済み本文は無い(§8.51 追記 EW4-CHECK は
  条件として記すのみ)。(BRF-5) の終点 1 − δ/4 は基礎指数 1 − δ/2 に kernel 費用を加えた budget の終点で、(E-w) の 1 − δ/2 と同じ指数ではない。
- **(FA-6) 一般の c(判定不能)**: §8.40・§8.41 は 4 原子・15 階に限って書かれ、一般の原子数に対する消去作用素・放射線評価・定数は本文に無い。
- **luna の未確認**: 参照先(補題 W / W′、QR5、RF、COV、K2Q)の原証明と受理台帳、計算・テスト、他の文書; 数式の正しさの再検算。依頼文の背景
  (B1)–(B4) は本文と一致(luna)。回答の原文は repo 外(`E:/tmp/wigner-splat-rf-review-20261110/luna-frameaudit.md`)。

〔担当 Claude の読み(裁定は orange)〕: (a) c = 3 では、kernel 機構を使うのは envelope 層((E-w)・(N3′)(N4))だけで、frame の構成・Gram・tail・
norm 収束は使っていない。(b) c = 4 で同じ分業が成り立てば、(E-w) に要るのは FR4-S1 と (FA-3) ①–④ の供給になる — ただしこれは c = 3 からの類推で
あり、FR4-S1 が kernel 層の結果なしに閉じるかは (FA-4) のとおり本文から判定できない。(c) 一般の c には (FA-6) の一般化が別に要る。(d) route 決定
記録(§1、D3 §4.3.7)は PBK 層を明記しているので、⑦ を本線にする場合は両方の改訂が要る(未決 — orange の裁定事項)。**主張の性格**: 監査の
記録のみ(本文の依存関係の読み; 何も証明していない)。

**追記(2026-11-10 — orange 裁定 2、AskUserQuestion; §8.56・§8.57 の受理後)**: 裁定 ① の確認 2 件(§8.57 accepted、追記 FRAME-DEP-AUDIT)と
② (§8.56 accepted)は完了。〔担当 Claude の仮説(未査読 — 攻撃対象として相談に出す; 何も主張しない)〕閉包文書 §4.3.6 の補題 N の target は
「部分列と exact 結合枠が存在して (N1)–(N4) が成り立つ」という存在命題である。単一の衝突 cluster では、枠を V_m の任意の正規直交基底に取ると、
(N1) は §8.41 (RC-4)(RC-5)(核の単位球の合併の相対 compact 性と極限の核所属)から、(N2) は Gram が単位行列であることから、(N3′)(N4) は
§8.57 (EW-1)(EW-2) から従う可能性がある。成り立てば、(E-w) と補題 N(c = 4)には、PBK 層に加えて c = 4 の SVD frame(GC-5 FR4-S1)も要らない。
未確認: 下流(L2a′・L2b / L3・定理 T・系 C1)が (N1)–(N4) 以外の枠の性質を使うか、次数上界 D_W(c) の供給、複数 cluster の組立、一般の c。
**裁定**: ① **次の一手 = 「Astra に近道を確認」** — gpt-6-astra 1 走行(xhigh、read-only)で、上の仮説の成否と壊れる箇所、下流の依存、G1′ と
系 C1 までの最短の packet 列を相談する(consult #30)。あわせて luna 1 走行で下流の本文監査を行う。§1 の route 決定記録の改訂は、その結果を
見て 1 回で行う(未決)。② branch を origin へ push。

### 8.54 GC-5-P6-RESCOPE P6-CENTRE-RESCOPE(§8.45 の列共通床・head_good 確定を列単位の中心 evidence 付きに限定 — 受理済み主張の versioned 訂正、**accepted、R-P6RESCOPE R1 ACCEPT、fixed SHA `603567b`**)

**目的**: luna 座標裁定 Q3(i)(iii)・Q4(b)(d)(§8.47 追記 2)と Sol consult #27 Q3(§8.49 (C27-3)「P6 訂正の最小範囲」)が求める受理済み
P6(§8.45、fixed SHA `78c9e70`)の再スコープ。review-cadence の「主張の撤回と台帳の書き換え」に当たるので fixed-SHA review packet
とする(§8.49 (C27-5) 訂正列 ③)。§8.45 の本文・受理記録は不変(歴史的記録); 本節が現行利用範囲と versioned 型の**現行正本**。
座標規約は §8.50 (CN-1)(絶対 Fock 変数)。**本 packet は新しい不等式を主張しない** — 使うのは §8.44 (QI-6) の受理済みの床と、
中心域の包含に対する inf の単調性(§8.45 (FB-3)(ii) が既に使っている形)だけである。

**(PR-0) 型から従うこと・従わないこと(事実の整理)**:
- **中心の実体は要素ごと**: 列の第 n 要素の窓中心は t₀,n := d10_witness-v1.t₀ = center(S_zf,n)(v1.1 では zf_anchor-v1.center(A_n))
  — §8.39 (IC-4)、§8.47 追記 1 (1)。受理済みの field・constructor に、列 (θ_n) の中心 (t₀,n) の有界性や共通の中心域を**産出する**
  ものは無い(同 (1)(4); §8.28 (DF-0′) の安定化は実数値 t₀,n を対象にしない)。
- **単一の中心域は前提として置かれている**: §8.21 (HA-1) の「中心列 ζ_n ∈ D̄(t₀, R_col)」と §8.23 (FL22-1) の admissible pair の
  「ζ 列(compact 中心域 D̄(t₀, R_col) 内)」は、単一の閉円板を head_outcome の前提 / admissible pair の定義の一部として持つ。
  その型を満たす入力については域は固定だが、§8.26 (RS-1) の countersequence がその型を満たすことは、中心側の evidence なしには
  従わない(luna Q3(iii))。§8.45 (FB-0) 第 4 項の「1 本の列に沿っては中心域は固定」はこの区別を付けずに書かれている。
- **床は閉円板ごと**: §8.44 (QI-6) は固定した閉円板 D̄ を量化する(受理済み、不変)。以下、閉円板 D に対し
  σ₀^𝒢(a, b; D) := inf{‖J⁹_ζ G‖ : G ∈ 𝒢, ‖G‖_ℱ = 1, ζ ∈ D} と書く(§8.44 の σ₀^𝒢(a, b, t₀, R_col) は D = D̄(t₀, R_col) の場合)。
  包含 D ⊂ D′ に対して σ₀^𝒢(a, b; D) ≥ σ₀^𝒢(a, b; D′)(inf の単調性)。(QI-6) を中心 0・半径 ρ の円板で使えば
  σ₀^𝒢(a, b; D̄(0, ρ)) > 0(§8.45 (FB-3)(ii) の σ₀^𝒢(a, b, 0, T + R_col) と同じ使い方)なので、任意の閉円板 D ⊂ D̄(0, ρ) で
  σ₀^𝒢(a, b; D) ≥ σ₀^𝒢(a, b; D̄(0, ρ)) > 0。ρ → ∞ で正の下界が残る保証は無い(§8.47 Q2・§8.49 (C27-2) の一原子例 —
  参照のみ)。

**(PR-1) 現行利用の対応表(1 行 1 主張 — 「条件」列が空でない行は、その条件の下でのみ現行の主張として使う)**:
| §8.45 の項 | 受理時の主張(要旨) | 現行利用の条件 | 状態 |
|---|---|---|---|
| 目的 (i)・(FB-1) 所属 | f_n^{raw} は 𝒢 の単位元 | — | 維持 |
| (FB-0) 第 1–3 項 | 対象 object((IC-0)(IC-4)(CC-6a))、固定箱 (IC-3)、同一 object (IC-5) | —(ζ_n ∈ D̄(t₀, R_col) の t₀ は要素ごとの t₀,n と読む — (PR-0)) | 維持 |
| (FB-0) 第 4 項 前半 | chart 内の全 pair が共通の中心域を持つ制約は受理済み型に無い | — | 維持 |
| (FB-0) 第 4 項 後半 | 1 本の列に沿っては中心域は固定 | 型からは従わない。centre_bound_evidence-v1((PR-2))を持つ列についてのみ、導出域 D_seq が列に共通の中心域 | 限定 |
| 目的 (ii)・(FB-1) 床 | β_n ≥ σ₀^𝒢(a, b, t₀, R_col) > 0(全 n) | 要素ごと: ζ_n ∈ D̄(t₀,n, R_col) の所属の下で β_n ≥ σ₀^𝒢(a, b; D̄(t₀,n, R_col))(下界は n に依る — 共通値ではない); 列共通: centre_bound_evidence-v1 付きの列の index 集合 N′ 上で β_n ≥ σ₀^𝒢(a, b; D_seq)((PR-3)(a)(b)) | 限定 |
| (FB-1)「(FL22-3) との整合」 | 列ごとに全 n の床を (FL22-3) の eventual 床の代わりに消費できる; (FL22-3) は変更しない | 前半は centre_bound_evidence-v1 付きの列で; 後半は — | 限定 / 維持 |
| 目的 (iii) 前半・(FB-2) | (HA-2) は常に head_good、ε ≥ σ₀^𝒢、‖J⁹_{ζ_*}f_*‖ ≥ σ₀^𝒢、head_overflow_candidate は構成不能 | centre_bound_evidence-v1 付きの列で(N′ が tail を含む場合)。evidence を持たない列については (HA-2) の二択をどちらにも確定しない((PR-3)(c)) | 限定 |
| (FB-3)(i) | 各 admissible pair は単独では β → 0 を実現しない(pair ごと無条件) | centre_bound_evidence-v1 付きの admissible pair で。c₀ witness・K_χ(c₀)・threshold に依らない点は維持 | 限定 |
| 目的 (iii) 後半・(FB-3)(ii) | chart 水準 σ₀(χ, c₀) > 0 と σ₀ = 0 枝の空性は条件 (U)(sup_{pair}\|t₀\| ≤ T)の下でのみ | — | 維持 |
| (FB-3)(iii) | 対角列についての注記(非主張、P7 の検討項目) | —(§8.46 (RU-3) が扱う; 現行契約への接続は P7-CONSUMER-CORRECTION) | 維持 |
| 目的 (iv)・(FB-4) | c₀ → 0 列でも β_n ≥ σ₀^𝒢(全 n)、(DF-1) は head_good、σ_df ≥ σ₀^𝒢; carrier 側は不変 | 床・head_good・σ_df の下界は centre_bound_evidence-v1 付きの列で; 床が c₀ witness・K_χ(c₀)・vanish_flag に依らないこと、carrier 側が対象外であることは維持 | 限定 / 維持 |
| (FB-5) | head_floor_certificate-v1 / good_witness-v1.2 / head_outcome-v1.2 | 現行の型は (PR-2) の v1.1 / v1.3 / v1.3 | versioned 置換 |
| (FB-6)(i) | 受理済み型は chart 内の pair に共通の中心域を課さない; (FB-1)(FB-2)(FB-4) は列ごとの床で閉じる | 第 1 文は維持; 第 2 文は centre_bound_evidence-v1 付きの列で | 限定 |
| (FB-6)(ii) | chart 有限性 | — | 維持 |
| (FB-6)(iii) | (QI-7) が課した 4 義務の消込み | identity chain の消費・chart 固定は維持; c₀ → 0 lane の量化と (HA-2) への witness 供給は centre_bound_evidence-v1 付きの列で | 限定 |
| (FB-6)(iv) | P7 の作業項目の列挙(実施は §8.46) | —(現行の読みは P7-CONSUMER-CORRECTION が与える) | 維持(列挙として) |
| (FB-7) | 新規計算なし | — | 維持 |
| (FB-8) | beta_floor_link-v1 | 現行の型は beta_floor_link-v1.1((PR-2)) | versioned 置換 |
| 受理記録(R-P6)中の同趣旨 | luna R2 の確認「列内では固定」「(QI-6) の単位球面全体の床から全 n」 | 歴史的記録として不変。現行利用は本表の (FB-0)(FB-1) の行 | — |

**(PR-2) 中心 evidence と versioned 型(定義のみ — consumer の付け替えは P7-CONSUMER-CORRECTION)**:
  `centre_bound_evidence-v1 := common_disc | bounded_centres`(ちょうど一方; どちらも explicit な検証値を持つ — 継承型の構成子は無い):
  - `common_disc := (対象列 ref(列の selector と index 集合 N′ — N′ は対象列の全 n または tail {n ≥ N₀}),
     閉円板 D_seq := D̄(t_*, R_*)(t_* ∈ ℂ、R_* ∈ (0, ∞)), 検証値: 全 n ∈ N′ で ζ_n ∈ D_seq の verified flag
     (ζ_n は (CC-6a) の raw 中心 — §8.39 (IC-4)(IC-5) の同一オブジェクト参照), checked_same_provenance)`
  - `bounded_centres := (対象列 ref(同上), 要素ごとの中心 ref(n ∈ N′ ごとの t₀,n — d10_witness-v1.t₀、v1.1 では
     zf_anchor-v1.center(A) の同一オブジェクト参照), 検証値: 全 n ∈ N′ で ζ_n ∈ D̄(t₀,n, R_col) の verified flag と、
     T_seq ∈ [0, ∞) に対する |t₀,n| ≤ T_seq の verified flag, 導出域 D_seq := D̄(0, T_seq + R_col)(三角不等式により
     全 n ∈ N′ で ζ_n ∈ D_seq — 計算 ref), checked_same_provenance)`
  §8.21 (HA-1) の前提どおりに単一の中心域 D̄(t₀, R_col) を field に持つ入力は common_disc(t_* = t₀、R_* = R_col)の検証値を
  その field から埋められる。**producer は登録しない** — §8.26 (RS-1) の countersequence のうちどれがこの evidence を持つかは
  非主張(§8.49 (C27-5) の CENTRE-COVER の義務)。対象列が元の列の部分列である場合は selector ref がそれを示し、N′ は部分列の
  添字で数える。列 evidence は §8.52 box_fit-v1.1(要素ごとの中心化係数の箱)を代替せず、逆も同じ(luna Q4(b))。
  `head_floor_certificate-v1.1 := head_floor_certificate-v1(§8.45 (FB-5))の centre_domain ref を centre_bound_evidence-v1 ref に、
   floor ref を σ₀^𝒢(a, b; D_seq) > 0(§8.44 (QI-6) と (PR-0) の単調性)に、all_n_flag を index 集合 N′(evidence の N′ と同一
   オブジェクト)に置換したもの(chart ref・identity_chain ref・membership ref は不変)`。
  `good_witness-v1.3 := good_witness-v1.2(§8.45 (FB-5))の uniform_floor_ref を head_floor_certificate-v1.1 に、検証を
   「N′ が tail を含み、ε ≥ σ₀^𝒢(a, b; D_seq)」に置換したもの(他 field 不変)`。
  `head_outcome-v1.3 := head_good(good_witness-v1.3)`(head_overflow variant は持たない — 根拠は (PR-3)(b))。
  `beta_floor_link-v1.1 := beta_floor_link-v1(§8.45 (FB-8))の各成分を (PR-1) の条件で読み、型を上の v1.1 / v1.3 に置換したもの`。
  **現行の record**: 以後、列共通床・head_good 確定の record は v1.1 / v1.3 の型で生成する(head_floor_certificate-v1・
  good_witness-v1.2・head_outcome-v1.2・beta_floor_link-v1 の定義本文は不変で、歴史的参照として残る)。**付け替えない consumer
  (本 packet の対象外 — (PR-4))**: §8.46 の目的文・(RU-0) の入力 beta_floor_link-v1、(RU-1) lane_emptiness-v1 の reason、
  (RU-3)(iii) の head_floor_certificate-v1 言及、(RU-4) head_outcome_adapter-v1.2、(RU-9) route_update-v1、(RU-5) の注記 7 件
  (§8.21 末尾の注記の adapter 言及を含む)。consumer の列挙は grep(head_floor_certificate / good_witness-v1.2 /
  head_outcome-v1.2 / beta_floor_link / uniform_floor_ref / head_outcome_adapter)による; §8.47 Q1 と §8.50 (CN-4) の言及は
  設計記録と座標 tag の定義で、付け替えの対象ではない(§11 の言及は版履歴)。

**(PR-3) 帰結(受理済みの床の適用と型の事実 — 新しい不等式なし)**:
(a) *要素ごとの床(共通値ではない)*: 第 n 要素について ζ_n ∈ D̄(t₀,n, R_col) の所属が与えられれば、(FB-1) の所属
(f_n^{raw} は 𝒢 の単位元 — 中心を使わない)と (QI-6) より β_n ≥ σ₀^𝒢(a, b; D̄(t₀,n, R_col)) > 0。右辺は n に依るので、これだけ
からは liminf_n β_n > 0 も列に共通の床も従わない。
(b) *列共通の床(evidence 付き)*: centre_bound_evidence-v1 を持つ列では全 n ∈ N′ で ζ_n ∈ D_seq なので、(FB-1) の所属と (QI-6)
(閉円板 D_seq)より **β_n ≥ σ₀^𝒢(a, b; D_seq) > 0(全 n ∈ N′)** — N′ が全 n なら全 n、tail ならその tail であり、一律に eventual へ
弱める訂正ではない。N′ が tail を含むとき liminf_n β_n ≥ σ₀^𝒢(a, b; D_seq) > 0 で、§8.21 (HA-2) は head_good に確定し、
head_overflow_candidate(§8.21 (HA-4)、-v1.1 は §8.31)の field「β_n → 0 の記録」は充足できない。(HA-3) の極限は D_seq が compact
なので従来どおり取れ(ζ_n → ζ_* ∈ D_seq を部分列で)、‖J⁹_{ζ_*} f_*‖ ≥ σ₀^𝒢(a, b; D_seq)。common_disc が (t_*, R_*) = (t₀, R_col) の
とき、これは §8.45 (FB-1)(FB-2) の文面と一致する。
(c) *evidence を持たない列*: head_floor_certificate-v1.1 を構成できず、good_witness-v1.3・head_outcome-v1.3 を持てない
(fail-closed)。本 packet は、そのような列について β_n → 0 が起こるとも起こらないとも主張しない。route 上の位置は §8.47 追記 2
Q3(ii) の記録のとおり(head_outcome の前提 (HA-1) が立たず段階型 context が不成立 → 残差 lane の unresolved、tag CTX-MISSING)
で、本 packet は lane 表・tag を変更しない(新 tag を登録しない — orange 裁定 2026-11-06 ④)。
(d) *evidence の三層*: 要素((a) — 共通値なし)/ 列(centre_bound_evidence-v1 — (b))/ chart((U): 全 admissible pair に共通の
T — (FB-3)(ii)、不変)。bounded_centres の T_seq は列ごとの値で、列ごとに異なってよい; (U) は T_seq を pair について一様に
取れるという別の条件であり、本 packet の evidence からは従わない。
(e) *c₀ → 0 列*: interior vanishing・boundary vanishing・boundary order_drop の各 context でも、centre_bound_evidence-v1 付きの
列には (b) がそのまま適用できる(床は c₀ witness・K_χ(c₀) 所属・vanish_flag を使わない — この非依存は (FB-4) のまま)。
§8.28 (DF-1) は head_good、(DF-2) の σ_df := ε は σ_df ≥ σ₀^𝒢(a, b; D_seq)。

**(PR-4) 非主張**: 新しい不等式・床・有効定数; centre_bound_evidence-v1 の producer と、どの countersequence がそれを持つか;
中心が逃げる列の扱い(§8.49 (C27-4)、§8.51); (U) の成立; carrier 側の中心依存(§8.23 (FL22-2)(c)、§8.28 (DF-3)(c)(d) —
§8.47 追記 1 (3)); §8.46 の consumer の付け替えと (RU-0)(RU-1)(RU-3)(RU-4)(RU-5)(RU-9) の現行契約への接続(P7-CONSUMER-CORRECTION);
段階型 context への中心 evidence の統合(CENTRE-COVER — §8.49 (C27-5)); (PS-7) の量化域と statement の形(§8.51 追記 2、
§8.53 — 裁定待ち); 人間による査読。

**(PR-5) 注記・台帳(append-only)**: §8.45 末尾(2 行、本節への pointer のみ)。§4 SIGMA0 行に本節への参照(状態と参照のみ)、
§4 に GC-5-P6-RESCOPE 行、§11。受理済み本文・受理記録(§8.45 の R-P6 記録、§11 の当該版)は不変。§8.50 (CN-3) の読み表の
§8.45 行が指す訂正 packet は本節。

**主張の性格**: 受理済み主張の現行利用の限定 + versioned 型の登録(新しい証明なし — 受理済み (QI-6) と inf の単調性の適用のみ;
複数 LLM の fixed-SHA 査読のみ・人間による査読は未実施)。

**受理記録(R-P6RESCOPE、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: **R1 `603567b` ACCEPT**(blocking 0、1R — 見積 1–2R 内。
luna の確認: (PR-1) の表は §8.45 の目的文・(FB-0)–(FB-8) を対応づけ、限定(列共通床・head_good・(FB-3)(i)・c₀ → 0 lane)は §8.47 追記 2 の
裁定と Sol (C27-3) の最小範囲に一致し、維持(所属・条件 (U) 付きの (FB-3)(ii)・c₀ 非依存・carrier 側の除外)は中心域を列内固定と読む
ことに依らない; (QI-6) は固定した閉円板ごとの正値床で、(QI-1) の R ≥ 1 は補助的な円周評価半径であって中心円板の半径制限ではなく、
包含による inf の単調性の使い方は正しい; bounded_centres の導出域は三角不等式 |ζ_n| ≤ |ζ_n − t₀,n| + |t₀,n| ≤ R_col + T_seq を独立に確認;
(HA-1) と (FL22-1) の admissible pair は単一円板を前提としており、common_disc の値をそこから埋められるという説明は整合; v1.1 / v1.3 の
型は中心 evidence・床・index 集合・tail 条件を対応させた置換で、(PR-3)(b) は全 N′ の床を述べ liminf と head_good を N′ が tail を含む場合に
限っており、一律に eventual へ弱めてはいない; (U) と列 evidence、box_fit-v1.1 と列 evidence の区別、既存 CTX-MISSING の扱い、§8.28
(DF-1)(DF-2) との接続は整合; 指定語の grep は列挙どおり §8.46 の目的文・(RU-0)(RU-1)(RU-3)(RU-4)(RU-5)(RU-9) と §8.21 の注記を含む
(RU-5) の注記群に収まる; `34fdd9c` からの docs/ 差分は対象文書のみで、§8.45 の受理本文・受理記録は不変(末尾に 2 行の pointer)、§4・§11 は
本節と一致; 31 passed。luna の未確認: (QI-6) より前の全証明の再証明、後続の P7 consumer 訂正の内容。luna が挙げたリスク: §8.46 の
旧 consumer 参照は後続の訂正(P7-CONSUMER-CORRECTION)まで残る。原文は repo 外
`E:/tmp/wigner-splat-rf-review-20261110/luna-p6rescope-r1.md`)。

### 8.55 GC-5-P7-CONSUMER P7-CONSUMER-CORRECTION(§8.46 の P6 参照を列単位の中心 evidence 付きの現行契約へ接続 — 受理済み P7 への訂正差分、**accepted、R-P7CONS R1 ACCEPT、fixed SHA `79a55ef`**)

**目的**: Sol consult #27 Q3(§8.49 (C27-3)「P7・§8.47 への帰結」)が求め、§8.54 (PR-2) と §8.52 (BX-2)(BX-4) が「付け替えない consumer」として
残した §8.46 の参照の接続(§8.49 (C27-5) 訂正列 ④)。P7 は R3 受理済みなので再計画せず、訂正差分だけを出す((C27-3))。§8.46 の
本文・受理記録は不変(歴史的記録); 本節が §8.46 の現行の読みと versioned 型の**現行正本**。**本 packet は新しい不等式を主張しない** —
使うのは §8.54 (PR-3)(受理済みの床 §8.44 (QI-6) の適用)だけである。

**(PC-0) 事実の整理**:
- **§8.46 が P6 から消費しているもの**: (RU-0) の入力 beta_floor_link-v1; (RU-1) の証明が引く §8.45 (FB-1)(FB-2)(FB-4) と
  lane_emptiness-v1 の reason(head_floor_certificate-v1); (RU-3)(iii) の head_floor_certificate-v1 への言及; (RU-4) の adapter;
  (RU-5) の注記 7 件のうち P6 の項を引くもの; (RU-9) の出力契約。(RU-3)(i) は P6 の列共通床を引かず、候補の型の前提と §8.44 (QI-6)・
  inf の単調性から直接導いている。
- **(RU-1) の仮定は型の前提として書かれている**: (RU-1) の消費 object は「選択部分列上の 1 本の f_n^{raw} 列で、ζ_n ∈ D̄(t₀, R_col) は
  §8.21 (HA-1) の単一 compact 中心域」、その scope 注は「型付き入力(1 本の列、(HA-1) の compact 中心域)」に主張を限っている。この
  仮定の内容は §8.54 (PR-2) の common_disc(t_* = t₀、R_* = R_col、N′ = 選択部分列の全 n)と同じである。(RU-1) の括弧「(U_seq) は
  型から自動」は「消費 object の型の前提に含まれる」という意味では成り立つが、受理済みの field・constructor がその前提の充足を産出・
  検証するという意味では成り立たない(§8.54 (PR-0) — 中心の実体は要素ごとの t₀,n)。
- **§8.52 が残した参照**: §8.52 (BX-2) は route_closure-v2.2 / remez_ready-v1.3 / t3_gate-v1.4 を登録し、§8.46 (RU-9) route_update-v1 が
  持つ route_closure-v2.1 ref と (RU-1) の t3_gate-v1.2 言及を付け替えずに残した((BX-4))。

**(PC-1) 現行の読みの対応表(1 行 1 主張 — 「条件・読み」列が空でない行は、その読みで現行の主張として使う)**:
| §8.46 の項 | 受理時の主張(要旨) | 現行利用の条件・読み | 状態 |
|---|---|---|---|
| 目的 (A)・(RU-1) 証明と結論 | countersequence lane L9/L13/L20/L27 の空性(無条件): 型付き入力では全 n で β_n ≥ σ₀^𝒢 > 0、(HA-2) は head_good、head_overflow_candidate(-v1.1) は構成不能; context に依らない | 仮定(単一 compact 中心域 = common_disc(t₀, R_col)・N′ = 全 n の内容)の下で §8.54 (PR-3)(b)(e) を適用した帰結として読む(§8.45 (FB-1)(FB-2)(FB-4) の引用の現行形)。「無条件」は c₀ witness・K_χ(c₀)・context に関する意味で、型付き入力の条件は維持((RU-1) scope 注) | 維持(引用の付け替え) |
| (RU-1) 括弧「(U_seq) は型から自動」 | 消費 object の ζ 列は (HA-1) の単一 compact 中心域にある | 型の前提としての意味に限る。前提の充足を record 上で持つ形は centre_bound_evidence-v1(§8.54 (PR-2)); 受理済みの constructor はそれを産出しない | 限定 |
| 目的文・(RU-0) 入力 | beta_floor_link-v1 の各成分((FB-1) 全 n 床、(FB-2)、(FB-3)、(FB-4)、(FB-5) 型) | beta_floor_link-v1.1(§8.54 (PR-2))— 各成分は §8.54 (PR-1) の条件で読む | versioned 置換 |
| (RU-0) 記号 | (U_chart)・(U_seq) の定義 | —((U_seq) を record 上で持つ形は centre_bound_evidence-v1; (U_chart) は §8.45 (FB-3)(ii) の (U) のまま) | 維持 |
| (RU-1) lane_emptiness-v1 | reason := head_floor_certificate-v1 による全 n 床 | lane_emptiness-v1.1((PC-2)) | versioned 置換 |
| (RU-1) 帰結 | t3_gate-v1.2 の t2cov_handoff は到達不能; countersequence_lane constructor は入力を持たない; unresolved_head_overflow(COUNTERSEQUENCE_ORIGIN) は生成されない | 現行の gate は t3_gate-v1.5((PC-2); t2cov_handoff の定義は v1.2 から不変)。到達不能は (A) と同じ仮定の下 | 維持(参照の付け替え) |
| (RU-1) scope の注意 | 型付き入力限定; 全 countersequence の producer coverage は非主張 | — | 維持 |
| (RU-2) | (RC2-6) の T2c-ov 条件は空虚に充足、他の条件は不変; route_closure-v2.1 | (RC2-6) の読みは維持; 現行の record は route_closure-v2.3((PC-2) — §8.52 の v2.2 を経由) | 維持 / versioned 置換 |
| 目的 (B)・(RU-3)(i) | σ₀ = 0 枝から型を満たす head_overflow_candidate は構成できない(橋の型の仮定 = 単一 compact 中心域の下) | —(P6 の列共通床を使わない; 対角列の中心上界 T_diag は §8.54 (PR-2) の bounded_centres(T_seq = T_diag)の内容で、床は D_seq = D̄(0, T_diag + R_col) の場合 — (PC-3)(c)) | 維持 |
| (RU-3)(ii) | 残るケース(中心が非有界な対角列); chart 水準は (U_chart) 付き | — | 維持 |
| (RU-3)(iii) | (U_chart) の open item と閉じ方 2 案; 「head_floor_certificate-v1 は列ごとの床(全 n)を与える」「(b) の分子 = head_floor_certificate-v1」 | 2 案とも未実施のまま。証明書への言及は head_floor_certificate-v1.1(centre_bound_evidence-v1 付きの列の N′ 上の床)と読む — (b) の分子はこの evidence を要する | 維持(言及の付け替え) |
| (RU-4) | head_outcome_adapter-v1.2: (IC-5) 入力 → 常に head_good(good_witness-v1.2) | head_outcome_adapter-v1.3((PC-2))— 入力に centre_bound_evidence-v1 を加え、出力は head_outcome-v1.3 | versioned 置換 |
| (RU-5) | 注記 7 件(§8.21 / §8.23 / §8.28 / §8.33 / §8.34 / §8.35 / §8.36 の末尾) | 注記の本文は不変。§8.21・§8.23・§8.28・§8.33 の注記が引く項(§8.45 (FB-1)(FB-2)(FB-3)(i)(FB-4)、adapter-v1.2、lane_emptiness-v1、t3_gate-v1.2、route_closure-v2.1)の現行の読みは §8.54 (PR-1) と本表 — 各節末尾に pointer を追記((PC-5))。§8.34・§8.35・§8.36 の注記が引くのは (RU-1) の空性・(RU-3)(i)(ii)・(RU-6) で、本表で維持 | 維持 + pointer |
| (RU-6) | §4 台帳の更新(当時) | 歴史的記録。現行の §4 には本 packet が状態と参照を追記 | — |
| (RU-7)・(RU-8) | C₂₂ への残課題; 新規計算なし | — | 維持 |
| (RU-9) | route_update-v1 | route_update-v1.1((PC-2)) | versioned 置換 |
| 受理記録(R-P7) | luna の確認の記録 | 歴史的記録として不変 | — |

**(PC-2) versioned 型(定義 + 参照の付け替え)**:
  `lane_emptiness-v1.1 := lane_emptiness-v1(§8.46 (RU-1))の reason を「消費 object の型の前提 (HA-1)(common_disc(t₀, R_col)・
   N′ = 選択部分列の全 n の内容)の下で §8.54 (PR-3)(b) の導出((FB-1) の所属と §8.44 (QI-6) を閉円板 D̄(t₀, R_col) に適用):
   β_n ≥ σ₀^𝒢(a, b; D̄(t₀, R_col)) > 0(全 n)⟹ head_overflow の記録が構成不能」に、proof を「§8.46 (RU-1) + §8.54 (PR-3)(b)(e)」に
   置換したもの(lanes・node・scope は不変)`。
  `head_outcome_adapter-v1.3 : ((IC-5) 入力(f_n^{raw} 列、ζ_n 列、chart ref), centre_bound_evidence-v1(§8.54 (PR-2) — N′ が tail を
   含むもの))→ head_outcome-v1.3 = head_good(good_witness-v1.3)`(constructor: §8.54 (PR-3)(b); good_witness-v1.3.uniform_floor_ref
   := head_floor_certificate-v1.1、ε 下界 ref := liminf β_n ≥ σ₀^𝒢(a, b; D_seq); 他 field は §8.21 (HA-6) / §8.31 の既存 constructor
   から)。consumer(§8.21 (HA-6) head_outcome-v1 / §8.31 head_outcome-v1.1 の消費者 — (N8)/(N8′)、§8.23 floor_input-v1 の
   head_outcome ref、§8.28 (DF-1))は v1.3 を読んでよい(v1 / v1.1 は保持; adapter-v1.2 と head_outcome-v1.2 の定義本文は不変で
   歴史的参照)。centre_bound_evidence-v1 を入力に持たない場合、adapter-v1.3 は適用できない(fail-closed — §8.54 (PR-3)(c))。
  `route_closure-v2.3 := route_closure-v2.2(§8.52 (BX-2))の lane_emptiness-v1 ref を lane_emptiness-v1.1 ref に、定義 ref の
   t3_gate-v1.4 を t3_gate-v1.5 に置換したもの(lane 表 v2.1 と terminal 割当・矛盾導出 ref・条件付き閉包 statement・他の field は不変)`;
  `remez_ready-v1.4 := remez_ready-v1.3(§8.52 (BX-2))の「全 route closure ref」を route_closure-v2.3 に置換したもの(他は不変 —
   T3c 完了 ref が供給されるまで構成不能なのも同じ)`;
  `t3_gate-v1.5 := t3_gate-v1.4(§8.52 (BX-2))の remez_ready を remez_ready-v1.4 に置換したもの(他の terminal constructor —
   directly_absorbed・nogo・retract_exact_qr・unresolved-v1.2・t3c_handoff-v1.1・t2cov_handoff・t3b_handoff — 不変)`;
  `route_update-v1.1 := route_update-v1(§8.46 (RU-9))の lane_emptiness-v1 を lane_emptiness-v1.1 に、route_closure-v2.1 を
   route_closure-v2.3 に、head_outcome_adapter-v1.2 を head_outcome_adapter-v1.3 に置換し、realized_diagonal の判定・scope の注意・
   残課題を (PC-1) の読みで持つもの(注記 7 件の一覧に (PC-5) の pointer 注記を加える)`。
  lane 表 v2.1 の各行の terminal は t3_gate-v1.4 と同一 constructor なので v1.5 でも同じ(§8.34 t2cov_discharge-v1 が参照する
  t2cov_handoff record も不変)。consumer の列挙は grep(lane_emptiness / route_update / head_outcome_adapter / route_closure /
  t3_gate / remez_ready / beta_floor_link / head_floor_certificate)による; §8.47・§8.49・§8.51・§8.53 の言及は設計記録、§8.50 (CN-4) は
  座標 tag の定義、§8.52・§8.54 は各訂正 packet の本文(§8.52 には (PC-5) の pointer を付す)、§4 は各 packet の行、§11 は版履歴で、
  付け替えの対象ではない。

**(PC-3) 帰結(受理済みの結論の現行形 — 新しい不等式なし)**:
(a) *lane の空性(型の事実 — 維持)*: head_overflow_candidate(§8.21 (HA-4)、-v1.1 は §8.31)の型は (HA-1) の前提「中心列
ζ_n ∈ D̄(t₀, R_col)」(単一の閉円板)を持つ(§8.46 (RU-3)(i) の確認)。その内容は common_disc(t₀, R_col)・N′ = 全 n なので、
§8.54 (PR-3)(b) の導出((FB-1) の所属と §8.44 (QI-6) を閉円板 D̄(t₀, R_col) に適用)がそのまま通り、β_n ≥ σ₀^𝒢(a, b; D̄(t₀, R_col)) > 0
(全 n)— field「β_n → 0 の記録」は充足できない。よって (N8)/(N8′) の
head_overflow 出口から L9/L13/L20/L27 に入る要素は無く、t2cov_handoff(t3_gate-v1.5)は到達不能、(RC2-6) の T2c-ov 条件は空虚に
充足される — §8.46 (RU-1)(RU-2) の結論と同じで、context(bounded / vanishing / order_drop、interior / boundary)に依らない点は
§8.54 (PR-3)(e)。これは「型を満たす候補が無い」という主張である。(HA-1) の前提を満たさない列で β_n → 0 が起こるかどうかは述べない
(§8.54 (PR-3)(c)); そのような列は候補の型を満たさず、前提の充足を検査して record の生成を止める仕組みは受理済み型に無い
((PC-0)、(RU-1) scope 注 — producer coverage は非主張)。
(b) *head_good 側の record*: 列共通の床を値として持つ record(head_outcome-v1.3)は、adapter-v1.3 が centre_bound_evidence-v1 から
作る。evidence を持たない列の扱いは §8.54 (PR-3)(c) のとおりで、本 packet は追加の主張をしない(lane 表・tag は不変)。
(c) *realized_diagonal*: §8.46 (RU-3)(i) は維持。候補の型の前提から対角列の中心上界 |t₀^{(k)}| ≤ T_diag を導く部分は
bounded_centres(T_seq = T_diag)の内容であり、床 σ₀^𝒢(a, b, 0, T_diag + R_col) = σ₀^𝒢(a, b; D̄(0, T_diag + R_col)) は §8.54 (PR-3)(b) の
D_seq = D̄(0, T_seq + R_col) の場合に当たる。(RU-3)(ii) の残るケースと (U_chart) の条件は不変。
(d) *型の鎖*: centre_bound_evidence-v1 → head_floor_certificate-v1.1 → good_witness-v1.3 → head_outcome-v1.3(adapter-v1.3);
lane_emptiness-v1.1 → route_closure-v2.3 → remez_ready-v1.4 → t3_gate-v1.5; route_update-v1.1 がこれらを束ねる。lane 表
(§8.52 の lane 表 v2.1)・tag 一覧・各 terminal の定義は不変。

**(PC-4) 非主張**: 新しい不等式・床・有効定数; centre_bound_evidence-v1 の producer と countersequence の coverage(CENTRE-COVER —
§8.49 (C27-5)); (HA-1) の前提を満たさない列・evidence を持たない列の route 上の扱いの変更(行わない — §8.54 (PR-3)(c)、§8.47 追記 2
Q3(ii)); head_outcome の消費者に v1.3 を必須とする段階型 context の改訂(CENTRE-COVER); (U_chart) の成立と (RU-3)(iii) の 2 案の
実施; §8.48 (C0-5) が別 packet とした context v2.2 入力での lane 表の再証明; α の撤回; (PS-7) の量化域と statement の形(§8.51 追記 2、
§8.53 — 裁定待ち); 人間による査読。

**(PC-5) 注記・台帳(append-only)**: §8.46 末尾(2 行、本節への pointer のみ)、§8.21・§8.23・§8.28・§8.33 の各節末尾(各 2 行、
pointer のみ — (RU-5) の注記の本文は不変)、§8.52 末尾(2 行、pointer のみ — route_closure / remez_ready / t3_gate の現行版の所在)。
§4 に GC-5-P7-CONSUMER 行、§4 SIGMA0 行に本節への参照(状態と参照のみ)、§11。受理済み本文・受理記録(§8.46 の R-P7 記録、§8.52 の
R-T3A0BOX 記録)は不変。

**主張の性格**: 受理済み主張の現行の読みの記録 + versioned 型の登録(新しい証明なし — §8.54 (PR-3) の適用のみ; 複数 LLM の
fixed-SHA 査読のみ・人間による査読は未実施)。

**受理記録(R-P7CONS、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: **R1 `79a55ef` ACCEPT**(blocking 0、1R — 見積 1–2R 内。
luna の確認: (PC-1) は §8.46 の目的文・(RU-0)–(RU-9)・受理記録を対応づけており、P6 を使う箇所の欠落や過度な限定は無い; (RU-1) の
「無条件」は型付き入力の条件を保ったまま c₀ witness・K_χ(c₀)・context に依らない意味に限られている; (HA-4) / -v1.1 は (HA-1) の中心域を
型の前提として読む限り (PC-3)(a) と整合 — ただし候補 record 自体に前提を検証する evidence field や producer は無く、この区別は (PC-0) と
(PC-3)(a) に明記され、前提を満たさない列についての主張も避けている; (RU-3)(i) を独立に確認(円板の交差から |t₀^{(k)}| ≤ |t₀| + 2R_col、
中心 0・半径 T_diag + R_col の円板へ移して (QI-6) の正値床が β < 1/k と矛盾 — P6 の列共通床を使う証明ではない); adapter v1.3 は
evidence の対象列と「N′ が tail を含む」条件を受け、§8.54 (PR-3)(b)(c) の head_good / fail-closed 条件に合う; route_closure-v2.3 →
remez_ready-v1.4 → t3_gate-v1.5 の接続は §8.52 の置換方式を保ち terminal constructor を維持; v1.3 を consumer に必須とする改訂を
CENTRE-COVER に残す非主張は明記されている; 指定語の grep の範囲で、現行 consumer として未処理の旧版参照は無い(残る旧版表記は §8.21・
§8.23・§8.28・§8.33・§8.46・§8.52 の受理済み本文と追加した pointer、§8.54 の当時の対象外一覧、各 packet の定義・版履歴); `2ee836e` からの
docs/ 差分は対象文書のみ(127 行追加・1 行置換 = 新節、6 か所の pointer 注記、§4 の新規行と SIGMA0 行の参照、§11)で、受理済み本文・
受理記録の書換えは無い; 31 passed、git diff --check 問題なし。luna の未確認: §8.44 以前の受理済み証明全体の再証明。原文は repo 外
`E:/tmp/wigner-splat-rf-review-20261110/luna-p7cons-r1.md`)。**§8.49 (C27-5) の訂正列 ①–④ はこれで全て受理**(① §8.50、② §8.52、
③ §8.54、④ 本節)。

### 8.56 GC-4A-UNITSTEP UNITSTEP-NOGO(2|2 node の点ごとの node envelope による weighted 単位 step の反例族と、その族の q_band 座標の訂正 — **accepted、R-UNITSTEP R3 ACCEPT、fixed SHA `2ec9a0e`**)

**目的**: §8.53 (C29-1)(C29-5) が設計記録として持つ「単位 step の発散」と「§8.51 追記 2 (i) の q_band 判定の訂正」を、査読対象の主張として
登録する(orange 裁定 2026-11-10、AskUserQuestion「査読 packet にする」— §8.53 追記)。新しい数学的主張は補題 (UN-2) の 1 件(初等、証明つき)で、
(UN-4) はその帰結、(UN-6) は同じ族についての計算の記録である。**本 packet は受理済みの主張を何も撤回しない**(§8.2・§8.3 が閉じていない
枝 (c-i) の完成形についての no-go であり、(F2²-3) の (a)(b)(c-ii) とは矛盾しない — (UN-7))。経路の選択は本 packet の対象外(§8.53)。

**(UN-0) 記号**: §8.3 (F2²-2) の H := B₁/B₂(ℂP¹ 値)、G(w) := |1 + w|/max(1, |w|)、g := G(H) = e^{−U_H}|F|(F = B₁ + B₂、
U_H = max(log|B₁|, log|B₂|))、(F2²-3) の σ := sup_{J_k}|1 + H|。区間は FR 文書 §10.3 S4b-β の I_k = [a_k, a_k + 1]、
J_k = I_k ∩ I_{k+1} = [a_k, a_k + ρ]、ρ := ε_chain ∈ (0, ½](I_k の左端側、長さ ρ)。e は自然対数の底; 族の零点間隔のパラメータは e₀ と書く
(§8.51・§8.53 が e と書いた量)。

**(UN-1) 族**: パラメータ d, e₀, h > 0、h < d、e₀ ≤ ¼。実 ray(θ = 0、z = t)上の単位 cell I_k = [a_k, a_k + 1] を一つ取り、
t_b := a_k + ¾、y := t − t_b(I_k は y ∈ [−¾, ¼]、J_k は y ∈ [−¾, −¾ + ρ] ⊂ [−¾, −¼])と置く。
  **B₁(t) := 1 − e^{hy}、 B₂(t) := −e^{dy}(1 − e^{h(y − e₀)})、 F := B₁ + B₂ = Σ_{j≤4} c_j e^{B_j t}**、
  (A_j, B_j) = (0, 0), (0, h), (0, d), (0, d + h)、 c = (1, −e^{−h t_b}, −e^{−d t_b}, e^{−(d+h) t_b − h e₀})
(原子 1, 2 が B₁、原子 3, 4 が B₂)。列としては (d_m, e₀,m, h_m) → 0 かつ h_m/d_m → 0 を取る。具体例: T = 3、k = 1、I_1 = [2, 3]、t_b = 11/4。
記録済みの 2 つの instance: **𝔉_A**: (d, e₀, h) = (d, d³, d³)(§8.51 追記 2 の「修理版」)、**𝔉_B**: (d, e₀, h) = (ε², ε, ε⁴)(§8.51 (C28-2) の
parametrization)。

**(UN-2) 補題(初等)**: (UN-1) の任意のパラメータについて次が成り立つ。
(i) y < 0 で **g(y) ≤ max(d|y|, e₀/|y|)**。
(ii) ある y* ∈ (0, e₀) で **g(y*) = 2**。
(iii) ρ ∈ (0, ½] に対し **‖g‖_{∞,J_k} ≤ max(¾d, 4e₀)**、‖g‖_{∞,I_k} = 2、したがって **‖g‖_{∞,I_k}/‖g‖_{∞,J_k} ≥ 2/max(¾d, 4e₀)**。
(iv) J_k 上で max(|H|, 1/|H|) ≤ max(1 + 4e₀, e^{3d/4})(d < 4/3 なら e 未満)、かつ **σ ≤ e^{3d/4}·max(¾d, 4e₀)**。
*証明*. (i) u := −y > 0 と置く。B₁ = 1 − e^{−hu} ∈ (0, 1)、B₂ = −e^{−du}(1 − e^{−h(u+e₀)}) < 0。Q := −B₂/B₁ とすると
  Q = e^{−du}·(1 − e^{−h(u+e₀)})/(1 − e^{−hu}) = e^{−du}(1 + ϑ)、 ϑ := (1 − e^{−h e₀})/(e^{hu} − 1)、
1 − e^{−h e₀} ≤ h e₀ と e^{hu} − 1 ≥ hu より 0 < ϑ ≤ e₀/u。H = −1/Q なので g = |1 − 1/Q|/max(1, 1/Q) = |Q − 1|/max(Q, 1)。
Q ≤ 1 のとき g = 1 − Q ≤ 1 − e^{−du} ≤ du(ϑ > 0 より Q ≥ e^{−du})。Q > 1 のとき g = 1 − 1/Q = 1 − e^{du}/(1 + ϑ) ≤ ϑ/(1 + ϑ) < ϑ ≤ e₀/u
(e^{du} ≥ 1)。(ii) 0 < y < e₀ では B₁ = 1 − e^{hy} < 0、B₂ = −e^{dy}(1 − e^{−h(e₀−y)}) < 0(同符号)。φ(y) := |B₁(y)| − |B₂(y)| は連続で
φ(0) = −(1 − e^{−h e₀}) < 0、φ(e₀) = e^{h e₀} − 1 > 0 なので、φ(y*) = 0 となる y* ∈ (0, e₀) がある。そこで |B₁| = |B₂| > 0 かつ同符号だから
H(y*) = 1、g(y*) = G(1) = 2。(iii) J_k 上 u = |y| ∈ [¼, ¾] なので (i) より g ≤ max(¾d, 4e₀)。t* := t_b + y* ∈ (t_b, t_b + e₀) ⊂ I_k(e₀ ≤ ¼)で
g = 2、天井 G ≤ 2((F2²-2))より ‖g‖_{∞,I_k} = 2。(iv) J_k 上 e^{−3d/4} ≤ e^{−du} ≤ Q ≤ 1 + ϑ ≤ 1 + 4e₀ なので max(|H|, 1/|H|) = max(Q, 1/Q) ≤
max(1 + 4e₀, e^{3d/4})、e₀ ≤ ¼ より 1 + 4e₀ ≤ 2 < e。|1 + H| = |Q − 1|/Q = g·max(1, 1/Q) ≤ max(¾d, 4e₀)·e^{3d/4}。∎
(sharp な値: 𝔉_A で ‖g‖_{∞,J_k} ∼ ¾d・比 ∼ 8/(3d)、𝔉_B で ρ = ½ のとき ‖g‖_{∞,J_k} ∼ 4ε・比 ∼ 1/(2ε) — (UN-8)。)

**(UN-3) §8.2・§8.3 の設定との照合(1 行 1 前提 — 列 (d_m, e₀,m, h_m) → 0、h_m/d_m → 0 に沿って; §8.2 は設定・(BRF-1)–(BRF-5)・§8.2.5 の
契約を 1 行ずつ [R-UNITSTEP R1-01])**:
| 前提(出所) | 族での値 | 充足 |
|---|---|---|
| 入力規約(§6 冒頭): 共通 gauge 後、constant-gauge quotient 済み、有限 m で原子は相異 | (A_j, B_j) は 0 < h < d で相異、係数 c_j ≠ 0 | 成立 |
| 衝突列、全体 scale s_m → 0(§6.3、§8.2 入力仮定) | s_m = d + h(d_w の最大) | 成立 |
| SPLIT4 の木が T3(§6.1、§6.3 (i)(ii)) | 正規化距離 r₁₂ = r₃₄ = h/(d + h) → 0、pair 間は (d − h)/(d + h)、d/(d + h)、1 → 1 ⇒ 類 {1, 2}・{3, 4}、各類は pair node | 成立(相異 children 間の正規化距離の極限は 1) |
| §8.2 設定: pair 別 collision witness \|ΔB_i\| ≤ s_i、\|ΔA_i\| ≤ s_i²(s_i := child B_i の内部 collision scale、共通 gauge 後の座標) | s_i = h、\|ΔB_i\| = h、ΔA_i = 0 | 成立 |
| §8.2 設定: ray z = te^{iθ}、区間系 I_k = [a_k, a_k + 1](FR §10.3 S4b-β)、η_i = pair i の exponent 差、Λ_{i,k} := sup_{I_k}\|η_i′\| | θ = 0、η₁ = η₂ = ht | 成立 |
| standing 束縛(§8.50 (CN-1)) | A_j = 0、\|B_j\| ≤ d + h | 成立(d + h ≤ R_ℱ) |
| (BRF-1) 勾配の評価 Λ_{i,k} ≤ s_i + s_i²(a_k + 1)、\|η_i″\| ≤ s_i² | η_i′ ≡ h ⇒ 全 k で Λ_{1,k} = Λ_{2,k} = h = s_i、η_i″ = 0 | 成立 |
| (BRF-2) held 化 cell cover(m ≥ m_BRF0: max_i s_i² ≤ 1/16; h_k := min(1, 1/(16Λ_{1,k}), 1/(16Λ_{2,k})); 各 cell の中心で両 pair を RECENTER; sup_cell\|η̃_i\| < ⅛) | h ≤ 1/16 で h_k = 1 ⇒ I_k は細分されず 1 cell [a_k, a_k + 1)(左閉右開)、t_c = a_k + ½、sup_cell\|η̃_i\| = h/2 ≤ 1/32 | 成立(h ≤ 1/16 となる m 以降) |
| §8.1 (1)(5) radial signature と signature 分割 | 全原子で x_j = Im q_j′ ≡ 0 ⇒ ordering・閾値の event なし、signature は I_k 上一定で [4] | breakpoint なし((UN-5)) |
| (BRF-3) 共通細分の graded 勘定 N_{cell,k} ≤ 19(1 + Λ_{1,k} + Λ_{2,k}) | signature 分割・RF 分割とも細分なし ⇒ N_{cell,k} = 1 | 成立 |
| (BRF-4) ray-wide ledger Σ_{k∈K_T} Λ_{i,k} ≤ 3(s_iT + s_i²T²)(T ≥ 3)と Σ_k N_{cell,k} の上界 | Σ_{k∈K_T} Λ_{i,k} ≤ h(2T + 1) ≤ 3hT、Σ_k N_{cell,k} ≤ 2T + 1 | 成立 |
| (BRF-5) budget 吸収の閾値 m_BRF1(max_i s_i² ≤ δ/(32C_led))、m_BRF := max(m_BRF0, m_BRF1) | max_i s_i² = h² → 0 | eventual に成立 |
| §8.2.5 cost spec bi-graded(C_BRF, (Λ_{1,k}, Λ_{2,k}), N_cell,k, ray_ledger_ref): log C_step,k ≤ C_BRF(1 + Λ_{1,k} + Λ_{2,k})、ray_ledger_ref は (BRF-4) 型の ray-wide 上界の受理済み ref | log C_step,k ≤ C_BRF(1 + 2h)、ray_ledger_ref = (BRF-4) | 成立(cost は族に沿って有界 — (UN-4)) |
| §8.2.5 recenter_witness(interval 内の全 cell を走る有限 map: cell 端点・t_c・両 pair の exact transition ref・sup_cell\|η̃_i\| ≤ ⅛ の式 witness) | 1 cell の map: ([a_k, a_k + 1)、t_c = a_k + ½、両 pair の RECENTER(C_i, t_c)、sup_cell\|η̃_i\| = h/2) | 成立 |
| §8.2.5 二重計上禁止(bi-RF cost は root ledger の N_cell / step_cost にのみ現れ、child certificate は cost を持たない) | 族の cost は root の Λ_{i,k} = h と N_{cell,k} = 1 だけで勘定する(child certificate の cost は使わない) | 成立(記録の作り方の規約) |
| §8.3 設定: zero-pruning(B_i ≢ 0) | B₁, B₂ ≢ 0 | 成立 |
| D-PBK-22v2 の required keys(§8.2.5)= §7.1 の D-PBK-22 の全 key(active_children_nonzero / certificate_ref(C_i)(pair)/ nonconstant(q_{C₁} − q_{C₂})/ collision-scale witness / η_dw witness / 補題 G window witness)+ child_collision_witness_i = (s_i, {\|ΔA\| ≤ s_i²、\|ΔB\| ≤ s_i})(pair は 1 組) | 非零 / pair variant(§7.2)/ 代表指数の差 −dt は非定数 / (\|ΔA\| = 0 ≤ s_m²、\|ΔB\| ≤ s_m)/ 上の T3 の行 / 補題 G は任意の点配置に閾値を与える(§6.3 (iii))/ (h, {0 ≤ h²、h ≤ h}) | 成立(certificate の定数値は使わない; 各 certificate の前提の個別照合は (UN-7)) |
| (F2²-3) (c-i) 深平坦: (a) 否 かつ σ < c₁ρ⁹ | (UN-2)(iv) | e^{3d/4}max(¾d, 4e₀) < c₁ρ⁹ となる m 以降で成立 |
| (F2²-4) divisor | B₁ の零点集合は y ∈ (2πi/h)ℤ、B₂ の零点集合は y ∈ e₀ + (2πi/h)ℤ(複素零点を含めて交わらない — e₀ は 0 でない実数)⇒ 共通零点なし、D = 1 [R-UNITSTEP R1 注] | 成立 |

**(UN-4) 帰結(no-go)**: 族に沿って、bi-graded template の費用(§8.2.5: log C_step,k ≤ C_BRF(1 + Λ_{1,k} + Λ_{2,k}))は Λ_{i,k} = h_m → 0 で
有界、ρ は m に依らない定数である。一方 (UN-2)(iii) の比は 2/max(¾d_m, 4e₀,m) → ∞。したがって:
(α) **§8.2・§8.3 の設定(T3 の衝突列 + 両 pair が held の cell)で定まる class の上では、(c-i) 深平坦枝を
  ‖g‖_{∞,I_k} ≤ C·ρ^{−γ}·exp(Ψ(Λ_{1,k}, Λ_{2,k}))·‖g‖_{∞,J_k}(C・γ は m に依らない有限定数、Ψ は原点近傍で有界な関数)
  の形に完成させることはできない**(FR §10.3 (S4-step-w) の形 + §8.2.5 の bi-graded cost はこの形の特別な場合; ρ が固定なので指数 γ を 9 より
  大きくしても変わらない)。
(β) **route record の水準**: 族の各 cell は、GCRouteRecord(§8.6 (N-1) 以降の -v2 / -v3 / -v4 の witness 群)を生成できないか(その cell は
  PBK-22-w では unresolved)、生成できて (α) の不等式が偽であるかのどちらかである。どちらの場合も、「mode = weighted、
  U_H = max(log|B₁|, log|B₂|)、有限の γ、族に沿って有界な cost」という形の PBK-22-w の GCRouteSpec 行は、族の cell を被覆しない。
これは §8.15 追記の no-go 判定基準「exponent 9 でも定数が 0 へ落ちる列」の実例である(§1 の規則との関係と経路の裁定は §8.53 追記 — 本 packet は
決定しない)。

**(UN-5) radial signature と dispatch(読みを決めない)**: 族の cell の signature は [4](全原子の周波数勾配が一致 — pair 間に cut が無い)。
§8.1 (3) の dispatch 表を表のとおりに読めば、[4] の行き先は GC-4C 本体(held endpoint、内部構造 {2, 2} は witness)であり、族は GC-4A の
入力ではない; §8.2・§8.3 の設定(T3 node + held cell)だけで読めば GC-4A の入力である(§8.51 追記 2 の R-sig / R-held、§8.53 (C29-2))。
(UN-4) はどちらの読みでも同じ内容を持つ: **族の cell では、route の名前に依らず、2 つの child (B₁, B₂) の点ごとの node envelope で重み付けた
単位 step は成立しない**。pair 間に cut(§8.1 の M₀)を持つ cell については、族は例を与えず、本 packet は何も述べない。

**(UN-6) 族の q_band 座標(計算の記録 — §8.51 追記 2 (i) の訂正)**: §8.6 (N-0) の λ は Φ_p = B₁ + e^p B₂ の shifted 四位相
(§8.4 (EX-4))について取る((N-0)(0b) の「r = 0 ⇒ Φ_p ≡ 0」、(0c) の「Φ_p の非零共通因子 quotient」)。族では、中心 y₀ < 0 に対し
u = Log(−H) = log(1 − e^{hy}) − dy − log(1 − e^{h(y−e₀)})、p = T₂u、shifted 位相の (A, B) は (0, 0)、(0, h)、(2p₂, d + p₁)、(2p₂, d + h + p₁)。
主要項は **p₁ ≈ −d − e₀/y₀²、p₂ ≈ e₀/y₀³(< 0)、λ ≈ (2e₀/|y₀|³)^{1/2}、α₁ ≈ −(d + e₀/y₀²)(|y₀|³/(2e₀))^{1/2}、α₂ ≈ −½、α₀ → 0**
(u′(y) = −ψ(y) − d + ψ(y − e₀)、ψ(z) := h/(e^{−hz} − 1) ≈ 1/|z|(z < 0、h|z| → 0)による主要項の計算; 誤差評価は与えない — 数値は (UN-8))。
したがって:
- **𝔉_A**(e₀ = d³): α₁ ≈ −|y₀|^{3/2}/(2d)^{1/2} → −∞。どの固定 R_Q に対しても十分小さい d で q_band_witness-v3 の flag |α_k| ≤ R_Q/2
  (§8.7 (v-a))が成立せず、GCRouteRecord-v3 は生成禁止(§8.6 (N-6)(6a))。A.2c の主張域(v3 record が生成し得る配置)と (PS-4) の
  window_geometry の外にある。
- **𝔉_B**(d = ε²、e₀ = ε): α₁ ≈ −(ε/|y₀|)^{1/2}/√2·(1 + ε y₀²) → 0、α₂ → −½、α₀ → 0 で有界。flag は R_Q ≥ 1 なら十分小さい ε で成立する
  (R_Q は global 宣言定数で、値は本文で未指定)。
- §8.51 追記 2 (i) の「元族は α₁ ∝ ε⁻¹、α₂ ∝ ε⁻³ で不成立」「修理版は |α_k| ≤ 1.04」は、λ に元の原子間距離 d + h を使った値であり、(N-0) の λ では
  逆になる(修理版 𝔉_A が不成立、元族 𝔉_B は有界)。中心 y₀ ∈ [−¾, −¼] の範囲で結論は変わらない(|y₀|^{3/2}・|y₀|^{−1/2} は有界な因子)。
- **未判定**: 𝔉_B の他の typed field(JF₉ flag、d10 / we9、zf_witness、(PS-4) の窓契約と W_zf 被覆 witness、deep_vanishing_witness ほか)。
  したがって、𝔉_B が (PS-7)・(PS-9) detected の完全 typed な実例かどうか、完全 typed な (PS-7) が真かどうかは、本 packet では決まらない。

**(UN-7) 否定しないもの・非主張**: (BRF-1)–(BRF-5)(held 化と ledger — 族でも成立)、(F2²-1)–(F2²-5)((a)(b)(c-ii) の閉じた評価 — 族は m が
大きいとき (c-i) に入るので、これらとは矛盾しない)、A.2–A.4 の局所定理(JF₉・D10・WE₉ — 主張域は typed record)、§8.17–§8.55 の受理済み主張、
(E-w)、閉包定理。pair 間に cut を持つ cell の単位 step; node envelope を取り替えた形(§8.53 (C29-3) ①–⑥)と PBK 層を経ない出口(同 ⑦)の
成否; (UN-5) の読みの選択と (PS-3)「pairing margin」の定義; (UN-3) の certificate_ref の各 source の前提の個別照合; (UN-6) の主要項の
誤差評価; 経路の裁定; 人間による査読。

**(UN-8) 検算(repo 外、診断 — 補題の証明の代替ではない)**: `E:/tmp/wigner-splat-unitstep-20261110/unitstep_nogo_check.py` / `.out`
(mpmath 70 桁; 出力の真偽値はその行の数値から計算; script は e₀ を e と書く)。(i) は y ∈ [−¾, 0) の 4001 点で g − max(d|y|, e₀/|y|) ≤ 0、(ii) は二分法の y* で
|g(y*) − 2| < 10⁻⁶⁰(y*/e₀ ≈ 0.5)、(iii)(iv) は J_k の 2001 点で成立(小さくないパラメータ (d, e₀, h) = (0.3, 0.2, 0.1)、(1, ¼, ½)、
(0.05, ¼, 0.01) を含む)。
| instance | パラメータ | ‖g‖_{∞,J_k}(ρ = ½) | 比 2/‖g‖_{∞,J_k} | 下界 2/max(¾d, 4e₀) | α₁(y₀ = −½) | α₁(y₀ = −25/52) | α₂ |
|---|---|---:|---:|---:|---:|---:|---:|
| 𝔉_A | d = 1e-2 | 0.00747062181 | 267.715332 | 266.667 | −2.501 | −2.358189 | −0.5 |
| 𝔉_A | d = 1e-4 | 7.49971862e-5 | 26667.6672 | 26666.7 | −25.0 | −23.57165 | −0.5 |
| 𝔉_A | d = 1e-6 | 7.49999719e-7 | 2666667.67 | 2666667 | −250.0 | −235.7165 | −0.5 |
| 𝔉_B | ε = 1e-2 | 0.0384374997 | 52.0325208 | 50 | −0.09976 | −0.1016936 | −0.5 |
| 𝔉_B | ε = 1e-3 | 0.00398381474 | 502.031377 | 500 | −0.03161 | −0.03223974 | −0.5 |
| 𝔉_B | ε = 1e-5 | 3.99983751e-5 | 50002.0313 | 50000 | −0.003162 | −0.003224894 | −0.5 |
(𝔉_A は ρ = ⅛ でも同じ値; 𝔉_B の ρ = ⅛ は比 127.5 / 1252.5 / 125002.5。λ に d + h を使うと、y₀ = −25/52 で 𝔉_A は (α₁, α₂) = (−1.0003, −0.090) /
(−1.0, −9.0e-4) / (−1.0, −9.0e-6)、𝔉_B は (−424.8, −8.7e6) / (−4318, −9.0e9) / (−4.3e5, −9.0e15) — §8.51 追記 2 (i) が記録した傾向。主要項の式との
相対差は 𝔉_A で 2e-6 以下、𝔉_B で 6e-3 以下(ε とともに減少)。)

**(UN-9) 出力契約**:
  `unitstep_nogo-v1 := (族 (UN-1)(パラメータ (d, e₀, h)、instance 𝔉_A・𝔉_B), 補題 (UN-2)(i)–(iv), 設定との照合表 (UN-3),
   帰結 (UN-4)(α)(β): §8.2・§8.3 の class 上で (c-i) を「定数 × ρ^{−γ} × 族に沿って有界な cost」の weighted 単位 step に完成させることは
   できない, signature [4] と dispatch の注意 (UN-5), q_band 座標の記録 (UN-6): 𝔉_A は q_band-v3 を eventual に破る・𝔉_B は有界・
   完全 typed な (PS-7) は未判定, 非主張 (UN-7))`
consumer: §8.53 の経路の裁定、TREE-RADIAL-DOMAIN(未起草 — (PS-3) の定義域の interface)。§4 の A.5c 行に状態と参照を追記、§4 に本 packet の
行、§11。受理済み本文・受理記録は不変。**主張の性格**: 初等的な補題 1 件とその帰結(証明ドラフト)+ 計算の記録(複数 LLM の fixed-SHA
査読のみ・人間による査読は未実施)。

**受理記録(R-UNITSTEP、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `598af7c` REQUEST_CHANGES(blocking 2 — [R1-01] (UN-3) の照合表が
§8.2 を網羅していない(signature の行を (BRF-3) と表記し、(BRF-3) の graded 勘定・(BRF-4) の ray-wide ledger・§8.2.5 の ray_ledger_ref /
recenter_witness が未照合)、[R1-02] §4 の行と §11 の起草の項が主張を再掲; 補題への指摘なし — luna は (UN-2) の証明を行ごとに再導出し(d < 4/3 は
(iv) の注記にのみ必要)、パラメータ 3 組と符号反転点を独立に計算、(UN-6) の λ が Φ_p の shifted 位相から取られることを §8.4 (EX-4)・§8.6 (N-0)(0b)(0c)・
(N-6)(6a) と照合し、中心 y₀ = −½ での座標を 4 件独立に計算、(UN-8) の 2 行を 100001 点の走査で確認; (UN-4) は条件付きの no-go として妥当で (β) は
route-spec の水準で網羅的、(UN-5) は正確で中立)→ 適用 `83c1850` → R2 `83c1850` REQUEST_CHANGES(blocking 1 — [R2-01] §4 の GC-4A.5c 行の注記に帰結の
要約が残存; [R1-01][R1-02] は解消、書き換えた (UN-3) の各値と二つの block の零点集合を再計算して整合、(UN-4) は書き換え後の表からも従う; §8.51・
§8.53 の監査 / 相談の記録、§4 SIGMA0 行、版履歴 v0.29.186–.190 の記載は、日付と担当を伴う履歴の記録であって補題の正本とは見なさない)→ 適用
`2ec9a0e` → **R3 `2ec9a0e` ACCEPT**(blocking 0; A.5c 行の注記は参照と状態のみ、packet の §4 行は項目の目録、v0.29.195 / .198 / .200 の項は起草と査読の
記録で、補題・帰結・q_band の判定を再掲していない; §4 に本 packet の結論を再記述する別の注記は無い; `83c1850` からの §8.56 の差分は見出しの状態のみで
本文は不変、docs/ 全体の差分も見出し・§4 の 4 行・§8.57 末尾の受理記録・版履歴に限られ、受理済み本文・受理記録は不変; 31 passed)。blocking 計 3 件
(数学 0、照合表の網羅 1、記述 2)、3R(見積 1–2R を 1R 超過)。luna の未確認: (UN-6) の漸近の完全な独立再導出、repo 外の診断 script、(UN-7) が
非主張とする各 certificate source の前提、完全 typed な (PS-7) / (PS-9) witness の充足性。原文は repo 外
(`E:/tmp/wigner-splat-rf-review-20261110/luna-unitstep-r1.md`、`-r2.md`、`-r3.md`)。

### 8.57 GC-7-EW4 EW4-RAW(raw ≤ 4 原子和の Fock norm 参照の大域包絡 — §8.40・§8.41 の元の箱への適用と (E-w) 形への対応、**accepted、R-EW4RAW R2 ACCEPT、fixed SHA `83c1850`**)

**目的**: §8.51 (C28-2)(D)・§8.53 (C29-3) ⑦ が指す「PBK 層を経ない (E-w) への出口」の解析核を、消費できる文として登録する(orange 裁定
2026-11-10「EW4 を先に確かめる」(a) — §8.53 追記)。主張は系 (EW-1) の 1 件で、受理済みの §8.40 (AN-1)・§8.41 (RC-1)(iii) を入力 class の箱で
読んだものである(**新しい解析は無い**)。(EW-2) はその (E-w) 形、(EW-3) は適用に要る入力の型(定義のみ)。**本 packet は c = 4 の (E-w) を
主張しない** — frame vector が (EW-3) の入力を満たすことは FR4-S1(open)の側の義務である。経路の選択は本 packet の対象外(§8.53)。

**(EW-0) 記号**: ℱ は §8.41 (RC-0) の Fock 空間(‖f‖²_ℱ = Σ_k |f_k|² k!)。0 ≤ a < 1、b ≥ 0 に対し、原子 u(t) = e^{(A/2)t² + Bt} のパラメータの
閉箱 **Π_{a,b} := {(A_j, B_j)_{j≤4} : |A_j| ≤ a, |B_j| ≤ b}**(絶対 Fock 変数 — §8.50 (CN-1))。§8.40・§8.41 は (a, b) = (1 − δ_ℱ, R_ℱ) と書いて
述べられているが、両節の定義と証明は a, b の値に依らない((AN-1) は箱を使わない; (AN-2)(AN-3) の箱上有界性は箱の compact 性だけ; (RC-1)(i) は
|λ_m(t)| ≤ a|t| + b だけ)ので、任意の (a, b) について成り立つ文として読む。a < 1 は (RC-1)(i)(ii) の微分不等式には使われない; 本節が
a < 1 を仮定するのは、各原子が ℱ に属し(§8.21 (HA-5) の可容性 |A| < 1)‖F‖_ℱ が有限になるためである [R-EW4RAW R1 注]。定数は §8.41 (RC-0) の **C_J = (Σ_{i=0}^{14} i!)^{1/2}**(絶対定数)と
**K_R(a, b) := sup_{π ∈ Π_{a,b}} ‖R_π‖_op**(箱だけで決まる有限値、K_R ≥ 1)。

**(EW-1) 系(§8.40 (AN-1) + §8.41 (RC-1)(iii))**: 0 ≤ a < 1、b ≥ 0、1 ≤ r ≤ 4、|A_j| ≤ a、|B_j| ≤ b(j ≤ r; 一致を許す)、c_j ∈ ℂ 任意とし、
F := Σ_{j≤r} c_j e^{(A_j/2)t² + B_j t} と置く。このとき
  **|F(t)| ≤ K_R(a, b)·C_J·‖F‖_ℱ·exp(a|t|²/2 + (b + 1)|t|) (全 t ∈ ℂ)**。
*証明*. r < 4 なら箱内の任意の原子を係数 0 で補って 4 原子和にする(F は変わらない)。§8.40 (AN-0)(AN-1) は係数 0・原子の一致を許す 4 原子和に
L_π F = 0 を与えるので F ∈ ker L_π、π ∈ Π_{a,b}。§8.41 (RC-1)(iii) を適用する。∎
右辺が参照するのは **F の Fock norm だけ**である: 係数 c_j の大きさ、原子間の距離(衝突 scale)、tree の形、held-ness、block への分け方、
窓の位置、零点の位置は現れない。

**(EW-2) (E-w) の形**: 入力 class K_{δ,R}(FR 文書 §10.2 の compact input class、絶対 Fock 変数 — §8.50 (CN-3) の K2 / FR の行)に対し
(a, b) = (1 − δ, R) と取ると、‖F‖_ℱ ≤ 1 を満たす (EW-1) の F は、全 z ∈ ℂ で
  **|F(z)| ≤ C_w·exp((1 − δ/2)|z|²/2 + C_lin|z|)、 C_w := K_R(1 − δ, R)·C_J、 C_lin := R + 1**
を満たす((1 − δ) ≤ (1 − δ/2))。C_w・C_lin は (δ, R) だけで決まり、FR §10.2 (E-w) が定数に禁じる依存(m、ℓ、z、θ、SVD / Newton 係数)を
持たない。閾値 m₀ も要らない(各 F について成立する評価であって、列についての漸近評価ではない)。frame vector の列が (EW-3) の入力条件を
満たすのが m ≥ m₀ からである場合、その m₀ は frame 側の閾値として残る(c = 3 では補題 EW の m₀)[R-EW4RAW R1 注]。箱が (1 − δ_ℱ, R_ℱ) で与えられる場合は
δ_ℱ ≥ δ/2 のとき同じ形になる(C_lin = R_ℱ + 1; δ_ℱ と δ の関係は受理済み本文では宣言されていない — (EW-6))。

**(EW-3) 適用に要る入力(型 — 定義のみ、producer は非主張)**:
  `ew4_input-v1 := (F ref(entire 関数), atoms ref((A_j, B_j)_{j≤r}、r ≤ 4、絶対 Fock 変数 — box_coordinate-v1 = absolute_fock、§8.50 (CN-4)),
   exact_span ref(F = Σ_{j≤r} c_j u_j が恒等式として成立することの ref — 係数 c_j の値は field に持たない), box ref((a, b)(0 ≤ a < 1、b ≥ 0)と、全 j で
   |A_j| ≤ a・|B_j| ≤ b の verified flag), norm ref(‖F‖_ℱ ≤ N の verified flag と N の値), checked_same_provenance)`
  `ew4_envelope-v1 := (ew4_input-v1 ref, 定数 ref(K_R(a, b)・C_J — §8.41 (RC-0)), 不等式: |F(t)| ≤ K_R(a, b)·C_J·N·exp(a|t|²/2 + (b + 1)|t|)
   (全 t ∈ ℂ)— (EW-1))`
係数 c_j を field に持たないのは、§7.2 の provenance 分離(raw 原子係数を kernel の最終出力・global comparison の入力に使わない)に合わせるため
である: (EW-1) は c_j の値を使わない。**c = 3 での照合(受理済みの文との整合の確認 — FR 文書への変更ではない)**: FR §10.8 補題 EW は冒頭で、
F := U_m⁻¹v_{ℓ,m}(‖F‖_ℱ = 1)が original parameters(∈ K_{δ,R})の ≤ 3 原子の exact 結合であることを、frame の性質(同文書 §3)から得ている。これは
r ≤ 3、(a, b) = (1 − δ, R)、N = 1 の ew4_input-v1 の内容であり、(EW-2) は同じ F に (S4-Ew) の形を与える(定数は C_w = K_R(1 − δ, R)·C_J、
C_lin = R + 1 — 補題 EW の定数とは別の値)。c = 4 で同じ入力を供給するのは frame の構成(GC-5 FR4-S1 — open)であり、本 packet は主張しない
(供給すべき性質と c = 3 での出所の一覧は §8.53 追記 FRAME-DEP-AUDIT (FA-3) — 設計記録)。

**(EW-4) 経路の比較(事実の整理 — 1 行 1 項目)**:
| 項目 | 二窓 / 単位 step の鎖(§8.2–§8.16、(PTN-22)) | (EW-1) |
|---|---|---|
| 運ぶ量 | g = e^{−U_H}\|F\|(node envelope U_H で重み付け)を区間から区間へ | 運ばない — 各点の \|F(t)\| を ‖F‖_ℱ で直接抑える |
| 入力に要る構造 | tree、held cell、radial signature、zero-free 窓、各種 witness | 原子の箱と exact span、Fock norm |
| 定数の依存 | route ごとの κ̄・γ・cost、C₂₂(存在は未証明) | K_R(a, b)·C_J(箱だけ) |
| 閾値 m₀ | 要る(m_BRF ほか) | 要らない |
| 指数 | (BRF-5) の予算の終点 (1 − δ/4)T²/2(GC-7 の組立が成立した場合の値 — GC-7 は open)[R-EW4RAW R1 注] | a\|t\|²/2 + (b + 1)\|t\|((a, b) = (1 − δ, R) なら (1 − δ)\|t\|²/2 + (R + 1)\|t\|) |
| §8.56 (UN-1) の族 | 単位 step の比が発散(§8.56 (UN-2)) | d + h ≤ b なら適用できる(原子は A_j = 0、\|B_j\| ≤ d + h; 係数は任意)[R-EW4RAW R1 注] — 診断 (EW-7) |
| 与えないもの | — | 二窓比較 (PTN-22)・C₂₂、(E-d)、child certificate、frame の構成・Gram 床・norm 収束 |

**(EW-5) 一般の c についての注意(非主張)**: §8.40・§8.41 は 4 原子について書かれている。r ≤ 4 は係数 0 の補充で (EW-1) に含まれるが、
c ≥ 5 の原子数に対する消去作用素と放射線評価は本文に無く、本 packet は主張しない。

**(EW-6) 非主張**: c = 4 の frame の構成と、その frame vector が ew4_input-v1 を満たすこと(exact span・箱・norm — GC-5 FR4-S1); c = 4 の (E-w)・
(N1)(N2)(N3′)(N4)(GC-7); (E-d); (PTN-22)・(PS-9)・C₂₂; 商族 F/D への (EW-1) の適用(§8.44 (QI-1)(QI-2) は別の評価 — §8.51 追記 EW4-CHECK Q3);
δ_ℱ と δ の関係の宣言; K_R(a, b) の値と有効定数; c ≥ 5; §1 の route 決定記録の改訂と、kernel 側 packet(A.5b / A.5c / A.6、T3b / T3c)の扱い(§8.53 —
orange の裁定事項); 人間による査読。

**(EW-7) 検算(repo 外、診断 — 証明の代替ではない)**: `E:/tmp/wigner-splat-ew4raw-20261110/ew4raw_check.py` / `.out`(mpmath 90 桁; 箱
(a, b) = (½, 1); ‖F‖_ℱ は Taylor 係数 600 項; sup は r ∈ [0, 30] の 301 点 × 8 方向)。比 ρ(F) := sup_t |F(t)|/(‖F‖_ℱ exp(a|t|²/2 + (b + 1)|t|)) は、
§8.56 の族で 𝔉_A(d = 1e-2 / 1e-4 / 1e-6)0.802 / 0.800 / 0.800、𝔉_B(ε = 1e-2 / 1e-3 / 1e-5)0.998 / 1.000 / 1.000(いずれも t = 0 で最大)、
4 重合流族(原子 (0.3 + jη², 0.5 + jη)、係数 (1, −3, 3, −1)、η = 1e-1 / 1e-2 / 1e-3)0.035 / 0.044 / 0.045、箱内の乱択 12 例の最大 0.919 — 衝突
scale を 0 に近づけても増えない。K_R(a, b)·C_J の値は計算していない(C_J ≈ 3.1 × 10⁵)。

**(EW-8) 出力契約**:
  `ew4_raw-v1 := (系 (EW-1): raw ≤ 4 原子和の norm 参照の大域包絡(箱 Π_{a,b} は任意), (E-w) 形 (EW-2): C_w = K_R(1 − δ, R)·C_J・
   C_lin = R + 1・m₀ 不要, 入力と出力の型 (EW-3): ew4_input-v1 / ew4_envelope-v1(producer 非主張), 経路の比較 (EW-4), 非主張 (EW-6))`
consumer: §8.53 の経路の裁定; EW4-FRAME-BRIDGE(未起草・未 GO — frame 側が ew4_input-v1 を供給する契約)。§4 に本 packet の行、§4 GC-7 行に参照
(状態と参照のみ)、§11。受理済み本文・受理記録は不変。**主張の性格**: 受理済みの評価の系 1 件と型の登録(新しい解析なし; 複数 LLM の
fixed-SHA 査読のみ・人間による査読は未実施)。

**受理記録(R-EW4RAW、luna gpt-6-luna xhigh、fixed-SHA、read-only)**: R1 `598af7c` REQUEST_CHANGES(blocking 1 — 記述: §4 の行と §11 の
起草の項が (EW-1) の不等式と定数を再掲 [R1-01]; 数学所見は全項目整合 — luna は §8.40 (AN-0)–(AN-3)・§8.41 (RC-0)(RC-1)(i)–(iii) を行ごとに確認し、
a, b への依存が箱の上界と compact 性だけであること、(RC-1) の再導出(三角系の作用素 norm の評価、放射線方向の微分不等式、原点の jet による
初期値の評価)、係数 0 の補充、K_R(a, b) の有限性と K_R ≥ 1 を確認; a < 1 は微分不等式には使われず、原子の ℱ 所属のために効く; (EW-2) は
FR §10.2 (E-w) の形を満たし定数は (δ, R) のみ; c = 3 の補題 EW の冒頭の記載は正確で、(EW-2) は補題 EW と矛盾せず、二次の指数係数は target より
強く、線形係数は補題 EW より小さく、前係数の大小は比較できない; 独立計算: 箱 (½, 1) の 3 配置(2 原子・4 原子・近接原子と大係数の相殺)で比の
格子上の最大は 0.35 / 0.51 / 0.045、反例は得られず; (EW-7) の 2 値と C_J を再計算で確認)→ 適用 `4e3b744` → **R2 `83c1850` ACCEPT**(blocking 0;
[R1-01] 解消 — §4 の行と v0.29.196 の項は状態と参照のみ; §8.57 の外にある同型の式(受理済みの正本 §8.41 (RC-1)、§8.44 の適用、§8.51 (C28-2)(D)・
追記 EW4-CHECK、§8.53 (C29-3) ⑦・追記)は、出典と帰属が明示された当時の consult / 監査の記録と受理済みの利用であり、本 packet の受理に変更は不要;
non-blocking の反映は正確で (EW-1)(EW-2) の数学的内容を変えない; §8.56 (UN-1) の原子は任意の 0 ≤ a < 1 と b ≥ d + h の箱に入る; `598af7c` からの
docs/ 差分は §8.56・§8.57、対応する §4 の行と pointer 注記、版履歴に限られ、受理済み本文・受理記録は不変; 31 passed)。blocking 計 1 件(数学 0、
記述 1)、2R(見積 1–2R 内)。luna の未確認: repo 外の診断 script の再実行、K_R(a, b) の数値; frame 側の入力の供給と経路の選択は本 packet の対象外。
原文は repo 外(`E:/tmp/wigner-splat-rf-review-20261110/luna-ew4raw-r1.md`、`luna-ew4raw-r2.md`)。

### 8.58 GC-7-DIRECT CONSULT-30 LEMMA-N-DIRECT(補題 N を消去作用素と compactness から直接得る経路 — consult #30 設計記録(Astra)と FRAME-USE-AUDIT(luna)、packet 未起草)

**状態**: 設計記録(packet 未起草)。consult #30(Astra gpt-6-astra xhigh、2026-11-10、read-only、HEAD `0582039`; orange 裁定 2 ① — §8.53 追記)の
回答と、同時に走らせた read-only 監査 FRAME-USE-AUDIT(luna gpt-6-luna xhigh、同 HEAD)の記録。**本節は何も証明せず、経路も決定しない**(経路の
採否と各 packet の GO は orange)。相談に出した仮説 H は §8.53 追記(orange 裁定 2)の記載(担当 Claude、未査読)。Astra は consult #28・#29 の
担当で、自身の過去の推奨と H を検証対象として扱った; 設計の前任 Sol(経路の設計 = consult #7、消去作用素の提案 = consult #25)と査読者 luna は
別モデル。回答内の区別: 〔確認〕= 本文照合、〔導出〕= Astra の今回の推論・検算、〔推測〕= 見積・提案。行番号は HEAD `0582039` のもの。原文は repo 外
(`E:/tmp/wigner-splat-rf-review-20261110/astra-consult30-lemman.md`、`luna-frameuse.md`)。

**(C30-1) Q1 単一 cluster、c = 4 — 判定(Astra): H の骨格は正しい。N-pre による次元の確定と、Wronskian から多項式の次数を抑える補足((C30-2))を
入れれば、補題 N の外部契約を満たせる; PBK と jet-SVD frame はこの結論には必須でない。これは今回の導出であって、一般 c・全 k の受理済み証明の
宣言ではない。**
- 次元〔確認 + 導出〕: 閉包文書 §4.3.6 N-pre は有限 m で比例する原子を quotient し r = w を固定する。枠は「V_m の r 本の正規直交基底」と書く
  (quotient 後に四原子が残れば L0 で r = w = 4; 特定の和の係数が零でも入力 span の原子は削らない)。
- 箱〔確認 + 導出〕: 閉包文書 §1 の原子・Fock norm・K_{δ,R} は §8.50 (CN-1)・§8.57 (EW-0) の絶対座標の規約と一致し、Π = K_{δ,R}⁴、
  (a, b) = (1 − δ, R) として §8.41 (RC-4) を適用できる(δ = 1 を含める場合は、(RC-2) が a > 0 を使うので、compactness だけ 0 < a′ < 1 の包含箱で読む)。
- 同時収束〔確認〕: §8.42 (WL-0)(WL-2) が、V_n の正規直交基底・有限回の部分列抽出・極限の正規直交性と V_* ⊂ ker L_{π_*} を既に述べている。
  基底の選び方は任意でよく、連続・可測・canonical な選択は要らない〔導出〕。
- 極限の型〔導出〕: 全原子が ξ* = (A*, B*) に収束すれば L_{π_*} = T_*¹⁵ = e^{q_*}∂¹⁵e^{−q_*}(T_* := ∂ − (A*z + B*))なので、(RC-5) より
  v_ℓ* = P_ℓ e^{q_*}、deg P_ℓ ≤ 14、P_ℓ ≢ 0(norm 1)。閉包文書の Φ は非正規化原子 e^{q} なので、これは P_ℓΦ(ξ*) の形そのもの; d_ℓ := deg P_ℓ と
  置ける((N1) は SVD の特異値との対応・次数ラベルの区別・収束速度を要求していない)。
- (N2)–(N4)〔導出〕: 有限 m の Gram は単位行列; 各ベクトルは箱内の原子の exact 結合で norm 1 なので §8.57 (EW-2) が直接適用でき、閾値は m₀ = 1。
- padding〔導出〕: 包絡だけなら箱内の任意の原子を係数 0 で補えるが、「極限の作用素が T_* の 15 乗」という議論を使うなら、既存の動く原子を複製して
  補う(別の極限点を持つ原子を補うと全因子一致にならない)。
- c ≤ 3〔導出〕: 同じ存在証明になり、(C30-2) と合わせると一 cluster の次数は r = 1, 2, 3 で 0, 2, 5 以下 — FR 文書 §8.1・§9.2 の次数 5 と整合
  (既存の SVD 枠やその速度評価を再現する主張ではない)。

**(C30-2) Q2 次数上界 — 判定(Astra、導出): 極限空間の全ての多項式について deg P ≤ D_W(r)(r = 4 で 9)が従う。ただし受理済みの「ord ≤ 9」を
次数と読み替えるだけでは証明にならず、短い代数の補題が要る。**
- 使う資産〔確認〕: §3.1 (W_c-2)、§8.42 (WL-1)–(WL-3)(§8.43 (JF-1)・§8.44 (QI-5)(QI-6) は jet の単射性・零位数の保証で、多項式の次数は直接
  述べていない)。
- 補題の内容〔導出〕: 単一衝突の極限を V_* = e^{q_*}𝒫(dim 𝒫 = r)と書くと、(WL-3) と Q_* = rq_*、および Wr(e^{q}P_1, …, e^{q}P_r) =
  e^{rq}Wr(P_1, …, P_r) から、Wr(P_1, …, P_r) ≢ 0、deg ≤ C(r,2)。𝒫 の基底を最高次で消去して相異なる次数 0 ≤ e_1 < ⋯ < e_r を持たせると、最高次項の
  Vandermonde から deg Wr = Σ_i e_i − C(r,2)、したがって e_r ≤ 2C(r,2) − C(r − 1, 2) = r(r + 1)/2 − 1 = D_W(r); 𝒫 の任意の元の次数は e_r 以下。この
  次数 profile は、任意の正規直交基底の各 d_ℓ とは一致しない(各元の次数の上界としてだけ使う)。
- 消費者ごとの要求(1 行 1 消費者):

| 消費者 | 次数について要るもの(Astra) |
|---|---|
| 一般の補題 N(§5、閉包文書 §4.3.7) | D_W(c) が契約〔確認〕— 14 だけでは未充足、上の補題で充足〔導出〕 |
| L2a′ / NC-1 | 数値は不要〔確認〕 |
| L2b / L3 | 有限次数の極限型・独立性・norm 収束; 9 自体は使わない〔確認〕 |
| 定理 T | §5 の出口は D_W(c) を要求; 閉包文書 §0 の一般の T の本文は質的分類で、有限次数で足りる〔確認〕 |
| 系 C1 | 実解析性だけ〔確認〕 |
| 既存の J⁹ / PTN 系 | 9 を jet order・零位数の予算として使用 — 14 への置換はその契約を保たない〔確認〕 |

**(C30-3) Q3 複数 cluster と一般の k — 判定(Astra、導出): 各衝突 cluster の正規直交枠の合併で成立する; 合併全体を正規直交化してはならない
(異なる指数が混ざり、各極限が一つの PΦ(ξ*) であるという (N1) を失い得る)。**
- 極限基点の一致で群に分け、有限回の部分列抽出で全群の基底を同時に収束させる; 群内は極限が正規直交なので多項式系が独立、群間は相異なる
  指数なので N-P1(ii) の L0 の論法で合併全体が独立; N-P1(i) は任意の有限 r に通用する(閉包文書 L:885–910〔確認〕)ので、full Gram の最小固有値に
  tail 上の下界 λ_*/2 > 0 を得る(異なる有限基点間の内積は一般に 0 へ行かない — N-P4 と同じく full Gram を扱う)。
- 一般の k では、この粗分割と「相対 gauge が有界な cluster」(閉包文書 §6・NC-3)を区別する: 各 gauge cluster をある K_{δ_c,R_c} に入れてから
  粗分割し、異なる gauge cluster 間の Gram は norm 収束・unitarity・L1-b で 0 へ向かう(L:1261–1282〔確認〕)。要るのは有限 k ごとの議論で、k 一様の
  定数は不要。

**(C30-4) Q4 下流の追加要求 — 判定(Astra、確認 + 導出; luna の FRAME-USE-AUDIT と一致): 補題 N の外部契約を経た消費側に、jet-SVD・rate chart・
衝突速度を追加で要求する箇所は見つからない。**
- 現行の証明が FR 固有の構成を引用するのは供給側: 閉包文書 N-P5(L:1057–1073)は FR1–FR7 を black box として引用する。H は別の供給証明で
  あり、「H が FR1–FR7 を証明した」として既存の引用へ差し込むことはできない〔導出〕。
- NC-1 / L2a′(L:1172–1203)は (N1) による norm 有界性・(N2)・(N3′)(N4)・m ≥ m₀、NC-2 / L2b(L:1214–1240)は極限の独立性・norm 収束・枠係数の
  有界性(FR4 は (N2) の供給元としてのみ現れる)、NC-3 / L3(L:1247–1282)は gauge 化・(N1)(N2)・L1-b・unitarity、系 C1(L:1415–1416)は実解析性のみ
  〔確認〕。閉包文書 §4.4(L:1109–1114)と §5(L:1345–1354)の旧 sketch は degree ledger・FR-S4・envelope → tail → norm 収束を名指すので、一般版の
  接続で供給元を更新する必要がある〔確認 + 導出〕。
- H が供給しないもの〔導出〕: FR 文書の SVD floor・衝突 scale の冪による tail・Gram = I + O(s_m)・finite chart(FR2)・node kernel(FR5)— いずれも
  外部 target には不要。generalized atom の gauge 移送は FR 文書 L:284–287 の議論が任意の有限次数に通用する。L2a′ は §8.57 (EW-1) から枠なしでも導ける。
- **luna FRAME-USE-AUDIT(仮説を伝えず、枠の置換テストの形で依頼)**: 「exact span と (N1)–(N4) だけを満たし、作り方の分からない枠」に置き換えた
  とき、補題 N が成立した後の消費者(NC-1・NC-2・NC-3・系 C1)に不足する性質は無い(L2a′ は次数の値・jet-degree label を使わない; NC-2 は有限
  次数を使うが具体値は使わない; NC-3 は (N3′)(N4)・SVD・特異値の床・tail を使わない)〔luna: 確認〕。進まなくなるのは、枠を構成して (N1)–(N4) を
  証明している箇所(N-P3 の divided difference と W2、N-P4 の pair 移送、N-P5 の FR 引用)— 引用の置換で足り、数学的な前提の不足ではない
  〔luna: 推論〕— と、**定理 T(k ≤ 3)の次数の具体値**(coarse 3 で ≤ 5、分離系で ≤ 2 — 閉包文書 L:1311–1312; 「何らかの有限次数」からは出ない)
  〔luna: 確認 + 推論〕。§5 の一般 c の target 行は exact span・r = w を明記していない〔luna: 判定不能〕。

**(C30-5) Q5 一般の c — 判定(Astra、導出): 任意の固定した有限の c に拡張でき、証明の構造は変わらない; 受理済みの文は c = 4 に限られるので、
新しい packet が要る。**
- N_c = 2^c − 1、L_c = T_c^{2^{c−1}} ⋯ T_2² T_1(原子 j が自分の因子に達するまでの prefactor 次数は高々 2^{j−1} − 1); monic な N_c 階、
  deg a_h ≤ N_c − h、核は N_c 次元。定数は C_{J,c} = (Σ_{i=0}^{N_c − 1} i!)^{1/2}、K_{R,c}(a, b) = sup_{π ∈ K_{a,b}^c}‖R_π‖_op で、同じ三角系から同じ形の
  放射線評価(shift の norm は c に依らず 1 以下)。0 < a < γ < 1 で (RC-2) と同じ S(a, b, γ) による ℱ_γ 有界性、compactness、極限の核所属。
- 単一衝突では、まず次数 ≤ 2^c − 2、一般の W_c と (WL-1)–(WL-3) の有限 c 版・(C30-2) の補題で D_W(c) に下がる; 最後に (C30-3) の粗分割を
  組み立てる。要るのは各固定 c で有限な定数だけ(定数の急増は定量性の限界で、存在定理を妨げない)。
- PBK・(E-d)・(PTN-22) は、局所二窓比較や child certificate 自体を成果として求めるなら別途要る; 調べた N → T → C1 の経路では、envelope / frame 以外の
  理由でそれらを要する消費は無い〔確認 + 導出〕。L0・一般の W・G6 / G8・L1-b は引き続き要る。

**(C30-6) Q6 packet 列(Astra — 推測; 経路の変更は orange の決定で、相談では実施していない)**:

| 順 | packet と一つの主張 / 契約 | 概算 |
|---|---|---:|
| 0 | DIRECT-N-SPEC: 補題 N の外部契約を保ち、直接枠を供給元候補とする route・依存の改訂(§1 / §4 と閉包文書の router を同じ決定へ接続) | 1–2R |
| 1 | POLY-WR-DEG: (C30-2) の多項式空間の次数補題(任意の有限 r) | 1–2R |
| 2 | N-DIRECT4: N-pre 後の ≤ 4 原子配置に (N1)–(N4) を満たす枠が存在(単一衝突の核の分類と粗分割の合成を含む) | 1–2R |
| 3 | AN-c: 一般 c の一括消去作用素(三角系・jet 変換の構造の定義) | 1–2R |
| 4 | RADIAL-c: 一般 c の norm 参照の大域評価 | 1–2R |
| 5 | COMPACT-c: 閉箱上の {(π, f) : L_π f = 0, ‖f‖ ≤ 1} の compactness(極限の核所属を含む) | 1–2R |
| 6 | N-DIRECT-c: 任意の有限 c の補題 N(一般の W の極限保存を証明内で行い、1 と粗分割の合成を消費) | 2–3R |
| 7 | L2b-k: NC-2 の一般 k 版 | 1–2R |
| 8 | L3-k: NC-3 の一般 k 版 | 1–2R |
| 9 | T-k: G6 / G8・L1-b と 7・8 による全有限 k の閉包分類(次数・重みの帳簿つき) | 2–3R |
| 10 | C1-all-k: 実解析性による半直線台の閉包外性と K_ε^G → ∞ | 1–2R |

累計(Astra): (i) 補題 N(c ≤ 4)3–6R、(ii) 一般の補題 N 8–15R、(iii) 全 k の系 C1 13–24R(採否・修正次第で増える; 一般の L2a′ は必要なら別途
1–2R で critical path 外)。C1 の最終段は、各固定 k で閉集合 closure(G_k) から ψ までの距離が正であることを使う(k 一様の下界は不要)。
台帳上の扱い(Astra、導出 — 採用した場合; 1 行 1 扱い):

| 扱い | 対象 |
|---|---|
| critical path の外へ | GC-4A.5b / .5c / .6、GC-4B、GC-4C、GC-5-T3(PTN-22、T3b / T3c)、GC-5 FR4-S1、GC-6、GC-8–GC-11、CENTRE-COVER、L8、旧 route producer |
| 結論を残し供給経路を変更(「不要」として消さない) | GC-7 の N4 完成義務、GC-12 の一般 N → NC → L2b / L3 の接続義務 |
| 直接利用 | GC-0、一般の W_c、§8.40–§8.42、§8.57、N-pre / N-P1、G6 / G8 / L1-b |
| 正しい別成果として保持(撤回理由にならない) | P4 / P5 の jet 床・商族の結果、局所 JF₉ / D10 / WE₉、atlas、BORD、TN-3、FR 文書の構成的な c = 3 の証明 |
| 凍結維持 | 閉包文書 §4.3.4、受理済み本文・受理記録、撤回済みの試行、条件付き・未完の PTN 資産(不要化を誤証明や受理へ読み替えない) |

既存経路との比較(Astra、確認 + 推測): §8.56 (UN-4) の no-go があり、現在の形のままの完成見積は出せない; 修正版でも T3b / T3c だけで従来見積
10–17R、ほかに kernel・frame・一般化が残る。直接経路は新たな一般化と接続の査読を要するが、未成立の局所比較を解く必要がない。

**(C30-7) Q7 リスク・背景の限定・未検証(Astra)**:
- **最大リスク**: 実際の原子 span の極限と、大きな消去核を混同し、「ord ≤ 9 だから deg ≤ 9」として次数の契約を誤って検収すること。最安の検査は
  (C30-2) の最高次数の計算。混同を露呈させる例: 𝒫 = span{1, z, z², z¹⁴ + z³} ⊂ ker ∂¹⁵ は、非零元の零位数が任意の点で高々 4 だが次数 14 の元を持ち、
  Wr = 12(364z¹¹ + 1) は Wronskian の次数上限 6 を破る — H の反例ではなく、省略してはならない仮定を示す検査。Astra は exact 演算でこの式、次数
  profile 1,940 通りの算術、一般の消去作用素(c = 1–6、相異 / 全一致 / 部分一致の計 63 件)を確認した(有限検算で、一般証明の代替ではない)。
- 依頼文の背景への限定: (B1) §5 は D_W(c) 付きの T を出口に掲げるが、閉包文書 §0 の一般の T の本文は質的分類; (B2) §8.57 は frame producer と
  補題 N(c = 4)を明示的に非主張としており、H はそこを埋める新しい供給証明; (B3) kernel 非依存という監査結果は FR 文書の triple frame の構成に
  ついて正確で、c ≤ 3 の証明全体には N-P3 の W2 利用という例外がある — また §8.56 は完全 typed な (PS-7) 全体への反例の認定ではない。consult #28・
  #29 の Astra 自身の推奨も、FR4-S1 が不要という結論までは確立していなかった。
- 未検証(Astra): 全 accepted packet と外部引用の独立再証明、過去の査読原文と repo 外診断の再実行、完全 typed な (PS-7) witness、K_R の数値・最適
  定数・sharp な次数、一般 c の fixed-SHA 査読、issue #135 の最新状態、pytest / CI。file 変更・worktree・一時 file・常駐 process は無し。luna の未確認:
  FR / W / EW / L0 / L1-b / G8 の証明と各査読記録、数学的な正しさ。

**本節の状態と担当 Claude の確認(裁定は orange)**: 設計記録(packet 未起草、本文・受理記録は不変、何も証明していない)。照合したこと:
(1) §8.42 (WL-0)(WL-2)(L:7874–7899)は、V_n の ℱ-正規直交基底・部分列での norm 収束・極限の正規直交性・V_* ⊂ ker L_{π_*} を受理済みの文として
持つ; (2) 閉包文書 §1 の Φ(ξ) := e^{½Az² + Bz}(非正規化)と K_{δ,R}、N-P1(i) の「有限なら一般の r でも同文」; (3) (C30-2) の次数の式は、回答を
読む前に独立に同じ形で導いた(deg Wr = Σ_i e_i − C(r,2) ⟹ e_r ≤ D_W(r)); Astra の例は Wr(1, z, z², z¹⁴ + z³) = 2·(z¹⁴ + z³)‴ = 12(364z¹¹ + 1) と
手計算で一致; (4) 数値診断(repo 外、証明の代替ではない — `E:/tmp/wigner-splat-lemman-20261110/onb_frame_check.py` / `.out`): 4 原子の衝突列
4 種(一般 / A のみ / B のみ / 入れ子 2|2)で、Gram–Schmidt の枠は尺度 10⁻¹–10⁻⁴ に沿って norm 収束(隣接する尺度の差は尺度に比例、A のみでは
尺度の 2 乗に比例)、極限の次数は (0, 1, 2, 3)、A のみで (0, 2, 4, 6)(和 12 = 2C(4,2) — Wronskian の次数上限に到達)、包絡の比は 0.94 以下。
読み: (a) 補題 N(c ≤ 4)の (N1)(N2) の中核は §8.42 (WL-2) に、(N3′)(N4) は §8.57 に、受理済みの形で既にある。残るのは極限の型の同定・次数の
補題・粗分割の合成・N-pre との接続(packet 1・2)。(b) 採用すれば §1 の route 決定記録と閉包文書 §4.3.7 の router の改訂(packet 0)が要り、PBK 層と
FR4-S1 は critical path の外になる(撤回ではない)。(c) 一般の c・全 k は新しい packet 列(3–10)で、今回の相談だけで G1′ / C1 を closed には
できない。**主張の性格**: 設計記録のみ(複数 LLM の相談と read-only 監査・数値の補助確認; 人間による査読は未実施)。

## 9. 早期検証実験台帳

| 実験 | 潰す仮説 | 判定量 | state |
|---|---|---|---|
| W4-JET | D_W(4)=9 の sharpness / より強い bound | Newton 探索の nondegenerate ord 到達(スケールゲージ固定) | **初期結果あり**: c=4 で ord 8 到達・9/10 解なし(§3。診断 — 証明の代替ではない) |
| SPLIT-EQ | 「閾値移動で常に安定二分割できる」 | affine 周波数配置の cluster component 数と internal/cross gap 比 | **初期結果あり**(`split_eq.py`: 等間隔で比 = 1、interleaved で ≈ 0.62 — §6.3 が消費。診断) |
| PBK22-ADV | prepared `2|2` kernel に有限指数がある | sup_I|H|/max(|A|,|B|) と J 側比の高精度最適化。**両 child が同一点で零になる fixture 必須**(c=3 の pair+singleton には無かった新境界) | **初期結果あり**(`pbk22_adv.py`: ord-8 共鳴配置 2 例で全 2\|2 分割の子 block は ord 0(co-vanish せず)⇒ weighted 指数 = 8。子 co-vanish は指数を 8−ord(child) へ**下げる**(ord F ≤ D_W*(4) は分割に依らないため)⇒ 指数の本命 = D_W*(4) = 8、安全予算 = D_W(4) = 9。QR5(γ=5=D_W*(3))と同型 — 診断であり証明の代替ではない) |
| RESONANCE-4 | 四原子の高次共鳴 | roots-of-unity 型配置で低次 jet を exact 消去し先頭非零次数を計算 | **W4-JET に統合済み**(ord-8 到達配置 = 4 原子共鳴の実例。診断) |
| CHART-SVD4 | rate chart の完備性 | `2+2`/`3+1`、s^α・e^{−1/s}・s log(1/s) 経路で factored σ_min が正に留まるか | open(GC-5 入力) |
| BUDGET-TREE | child cost の二重計上 | 全 c≤8 tree・route 列の Σlog C_step の T² 係数 | open(GC-11 入力) |
| AUTO-HELD-22 | 「T3 の pair children は node scale で自動 held」 | 反例構成 | **棄却済み**(正本 = §8 設計記録) |
| COMMON-DIVISOR | 両 pair が同一点同次数消滅 + reduced 先頭も相殺で deep-flat が残る | exact 構成と reduced pair の挙動 | open(A.1/A.3 入力) |
| JF-NONCOMPACT | ord F ≤ 9 でも正規化 log jet の最小値が confluent 境界で 0 へ落ちる列 | **境界 continuation**(exact jet recurrence、高精度、ε 対数列、R_ε = max_{3≤n≤9−d₀}|v⁽ⁿ⁾|/(κλⁿ) の傾き判定 — finite difference 禁止)。fixture: ①二次比族(κ=0 分類の検証)②near-quadratic 族 η₁=η₂+δt² ③両 pair confluent 族 ④混成 scale 族 ⑤gcd-jump 族 ⑥**confluent 直接族 P₁e^{q₁}+P₂e^{q₂} の ord/jet 最小特異値探索(真の no-go テスト — 非零・非二次比配置が 0..9 jet を同時消滅させれば GC-4A no-go)** | **fixture ⑥ 結果**: deg ≤ 1 で genuine ord ≤ 4(150/150 到達・≥5 なし)、**deg ≤ 2 で ord ≤ 6(200/200 到達・≥7 なし)** — いずれも予算 9 内で **no-go 信号なし**。W_CONFL v2 の sharp 目標 = 6(deg≤1 部分形は 4、consult #10 消去骨格。crude Wronskian は deg≤2 で不十分 — A.2c は消去法必須)。①〜⑤ open。診断であり証明の代替ではない |
| QC-TRANSV | Q_C transversality に chart 内部の構造的縮退(線形化 rank 落ち)がある | δv-jets 3..9 の線形化 7×4 行列(δu = δB₁/B₁ − δB₂/B₂、構造 null 2 方向 quotient)の σ_eff を random + adversarial 探索 | **初期結果あり**(`qc_transversality2.py`: random 4844 配置で σ_eff > 0(中央値 0.11)、adversarial 零接近は全て routed 境界(confluent 帯・係数消滅面)接近 — **内部縮退未検出**。§8.7 (FL-6) が消費。診断であり証明の代替ではない) |
| DEG4-SHARP | 二指数・deg ≤ d prefactor 系の sharp ord(FL-6 の次数爆発懸念の検証) | Newton 探索(scale gauge 固定、genuine 到達) | **結果**: sharp = 2d + 2(d=1: 4、d=2: 6、d=3: 8、d=4: 10 到達・11 なし)。d = 4 は予算 10 と衝突するが、consult #11 裁定 + §8.7 (6-iii)(regular = 2 指数 deg≤2 → W_CONFL 6 / C = 1 指数 ord ≤ 4)により **QR 横断線形化には現れない**(この主張の証明本体は (6-iii) — 本行は診断・裁定の記録)。 |
| SING-FRONTIER | singular frontier(gcd-jump・degree-drop・Q-band 境界)近傍で φ/κ の下限が (6-v) tube 帰納の定数より劣化する | frontier 近傍の高精度 continuation(ε 対数列) | **結果**(`sing_frontier.py`: 3 frontier 型 × ε 対数列 6 桁・各 254 配置)— 係数消滅面・cross-side gcd-jump は **plateau(劣化なし)**。confluent 帯内部への continuation のみ **σ_eff ~ d³(多項式・指数 3)** — flat/指数型崩壊ではなく、band 閾値 ε_G での chart handoff 定数が ε_G³ でスケールすることを意味する(**GC-5 の定数追跡は ε_G³ を予算化** — 設計入力。band 内部は confluent chart に route 済みで plain 線形化は不使用のため blocking 信号ではない)。診断であり証明の代替ではない |
| COLLAR-POLE | 実区間で unit 有界でも分母複素零点が collar に接近する列 | V_i の複素零点距離 | open(A.3 入力) |
| TRIPLE-VALENCY | 接触次数 ≤ 5 でも collar 内の零点数が非有界になる triple 族 | 偏角原理による零点計数(random 12000 + スケール比較) | **結果**: 正規化スケール(chart 座標相当)で最大 5(|y| ≤ 1.5)、非正規化は位相スケールと共に増大(scale 3: 14 / scale 8: 35)⇒ **正規化族での一様上界に整合・非有界の反例なし**(§8.9 (AD-2) が消費。診断) |
| TN3-RATIO | TN-3(§8.9 比較補題)の c_TN が存在しない(比 ‖J⁵f(z_c)‖/sup|f| が Z₀ 近傍で 0 へ潰れる) | mpmath 50 桁で F3′ 型・GEN(divided-difference 退化係数)・CHAIN の 3 族 × δ 対数列 8 桁 + float64 adversarial(random 20000 + Nelder-Mead 連鎖)。探索箱は実測データの現実域(|B| ≤ 2.5、|A| ≤ 0.8 — PR #179 Endo/Kawasaki 条件参照) | **結果**(`tn3_ratio.py`/`tn3_adv.py`): 全 3 族で **plateau(slope ≈ 0** — F3′: 0.672 / GEN: 0.073 / CHAIN: 0.046)、confluent 方向の減衰信号なし。adversarial 最小 ≈ 3.7e-5 は**非 confluent 配置**(sep 0.79・箱境界張り付き)の指数成長由来で restart 連鎖でも崩壊せず — **c_TN > 0 に整合・反例信号なし**(診断であり証明の代替ではない。TN-3 の証明義務(GC-5)は不変) |
| COND9-PROBE | A.5a COND9 の線形 one-hop conditioning が成立しない(比 ‖g‖_W/‖g‖_S が (L/s)⁹ 予算を破る) | 2\|2 near-QR 族(pairing 摂動 + p 二次)で R(s) := sup_W g / sup_S g を random 3000+ + Nelder-Mead adversarial、s 対数列 5 点 + confluent 許容変種 | **結果**(`cond9_probe.py`): adversarial max R は s = 10⁻¹→10⁻³ で 2.9×10² → 1.6×10³(**slope ≈ 1 ≪ 9**)、confluent 許容でも ~10³ vs 予算 10¹⁸⁺ — **no-go 信号なし**(consult #14 の黄赤リスクへの経験的反証材料。Nelder-Mead は ord-9 同調方向を見つけにくく sharp 指数の証明代替ではない。診断) |
| BORD22-PROBE | BORD-22/PTN-22 の未検査機構(consult #15 指摘: gcd-jump inner bubble・exact QR tangent・support drop×scale collapse・rate mismatch・adversarial 共退化)に no-go 信号(指数 > 9 / 定数→0)がある | R(s) := sup_W g/sup_S g を 5 族で測定(bubble 配置 3 変種・QR tangent δ 5 桁・support drop・rate mismatch ladder・Nelder-Mead 60 起点 × s 5 点) | **結果**(`bord22_probe.py`): ① bubble を W∖S に置いた**無条件版は R ≈ 0.25/ε で非有界**(反例族 — 素の二窓不等式は偽、zf/stratum 条件が型必須である設計裏付け。§8.16 (PS-4) が消費)② 同族 ZF collar 条件付きは plateau(~10、ε 5 桁で有界)③ QR tangent slope ≈ 1.0(δ 5 桁で安定)④ support drop / rate mismatch slope ≤ 0.42 ⑤ adversarial slope ≈ 0.90 ≪ 9・max R ≈ 2.8×10³ vs 予算 10²⁷ — **条件付き族に no-go 信号なし**。診断であり証明の代替ではない |
| BORD22-FLOOR-PROBE | consult #16 の no-go 監視点 — **床そのもの**(carrier m_C / defect jet 床 / Gram 最小固有値)が退化列で 0 へ落ちる(weighted ratio の横ばいに隠れる定数崩壊) | fixture 5 種(consult #16 指定): PROJECTIVE-FLOOR(QR 接近 ε 4 桁 × random 40)/ QR×BUBBLE(δ = ε^a、零点距離 = ε^b 独立)/ DOUBLE-BUBBLE(S 内 + W∖S の 2 bubble 異 scale)/ CARRIER-SWITCH(支配交代 + 相殺 + support drop 同時)/ TWO-LEVEL-SVD(s₁ = s₀²、s₂ = e^{−1/s₀}、L²(S) Gram — Fock の代理)。norm は複素箱 sup の代理 | **結果**(`bord22_floor_probe.py`): ① defect jet 床・carrier 床は QR 接近で **slope ≈ 0(崩壊なし)** ② QR×BUBBLE の m_C は bubble routing 後 plateau または緩多項式減衰(slope ≤ 0.5)③ DOUBLE-BUBBLE の条件付き R ≤ 7 ④ CARRIER-SWITCH: support drop 自体のコストは有界(< ×2)、m_C は周波数広がり λ に指数依存 = **chart 箱定数の非大域一様性**(設計整合 — chart 内固定)⑤ raw-atom Gram は数値零まで崩壊 = **想定どおり**(T2b が raw atom でなく divided-difference/SVD frame を使う設計根拠)— **床の no-go 信号なし**。診断であり証明の代替ではない |
| CENTRE-PROBE | α(consult #23/#24)の前提 — 「compact chart box 内に head_overflow(β_n → 0)を実現する 2\|2 列が存在し、その jet 中心が collar / core のどちらかに住む」(§8.21 (HA-2) の負枝、§8.35 rate_evidence の対象) | 純指数 atom φ = e^{Az²/2+Bz}(§8.21 (HA-5) 規約; (F2²-1) の P_i・V_i 因子は省略 — model の限界)の 4 原子 span V と中心 ζ に対し β_min(V, ζ) := min_{f∈V, ‖f‖_ℱ=1} ‖J⁹_ζ f‖₂ を一般化固有値 λ_min(JᴴJ, G) で exact に計算(Fock 切断 N = 400 / mp 500、self-check 1e-16)。box |A| ≤ 0.8、|B| ≤ 1.5、|ζ| ≤ 1。Stage A1 乱択 400 config × ζ 最小化 / A2 衝突 sweep(ε = 1e-1…1e-4)/ **A4 衝突を差分商基底と極限 span((d·∇)^j φ = (dA z²/2 + dB z)^j φ — heat relation 込み)で well-conditioned に再計算**(5 pattern × 6 config の ε-continuity、極限 span の box 走査 n = 60–120、A-only(次数 6)/ B-only(次数 3)方向、全パラメータ Nelder–Mead)/ A5 mpmath 60 桁で角の最小値と中心→角の経路 | **結果**(`C:/tmp/probe-centre/` — repo 外・非追跡; scripts + JSON + summary、索引 README-centre-probe.md): (i) **衝突は overflow を作らない** — 全 pattern で β_min(ε) → β_min(0) > 0 に滑らかに収束(quad 極限の最小 3.9e-3、他は 1e-2〜1e0; A2 が報告した「0.0」は Gram 条件数 ≥ 1e12 での eigh 負固有値 clip の artefact); (ii) 閉 box 上の inf は**角 |A| = 0.8、|B| = 1.5、|ζ| = 1 で 6.0e-7**(double 5.8e-7 → mp 6.03e-7、Gram cond 7e3)、中心→角の経路で 1.0 → 0.40(s = 0.6)→ 3.5e-3(0.8)→ 1.0e-4(0.9)→ 6.0e-7(1.0)と指数的に減少、|B| 単独縮小 s = 0.5 で 1.7e-3、|A| 単独で 2.2e-2 に回復、ζ 単独では 1e-5〜6e-7 で不変 ⇒ **小ささは box の角(Fock 質量の中心域からの離脱)由来で、衝突由来ではない**; (iii) よって compact chart box の純指数 model では **σ₀ := inf β > 0(head_overflow 枝は空)**。Stage B(overflow 列の中心位置測定)は対象 instance が無く不要。**診断であって証明ではない** — §8.21 (HA-2) の二択・§8.35 の not_proven 判定は不変。**含意(設計判断は orange)**: α(rate 付き対角列)が追う「実現 overflow 列」は model box に instance が無い; head_overflow を型で閉じる本命は §8.20 の「正道」(J⁹-relative confluent secant compactification — 極限 span が有界次数の多項式 × Gaussian に収まることを probe が裏付け)。**Sol #25 の訂正(2026-10-23)**: (a) 2(m−1) は直線接近の予算で一般衝突予算ではない(三重衝突で次数 5 の例、安全予算 0/2/5/9); (b) **A4/A5 の Gram は共役の向きが逆**(正しくは G = C̄ Cᵀ) — 角候補 1 点の 60 桁再計算 6.0257e-7 → 6.0661e-7、小ささは残るが最小位置・全探索は**修正後に再実行**; (c) 有限探索から「閉 box の inf が正」「角で達成」は確定しない(候補値・診断)。**修正版の再実行結果(2026-10-23、G = C̄ Cᵀ、修正前出力は pre-correction/ に退避)**: 結論は不変 — 衝突 5 pattern すべてで β_min(ε) → β_min(0) > 0(極限 span の scan 最小: within 1.1e-2 / cross 4.4e-3 / two-pairs 1.3e-2 / triple 3.3e-3 / quad 2.0e-5、n = 60–120)、乱択 400 config の最小 2.4e-2・中央値 0.74、閉 box 上で見つかった最小は角 |A| = 0.8・|B| = 1.5・|ζ| = 1 で **4.5e-7**(mp 60 桁)、中心→角の経路 1.0 → 0.29(s = 0.6)→ 2.6e-3(0.8)→ 7.7e-5(0.9)→ 4.5e-7(1.0)、|B| 単独縮小 s = 0.5 で 1.5e-3・|A| 単独で 1.4e-2 に回復、ζ 単独は 1e-5〜5e-7 で不変。(d) **P0(§8.39)の帰結**: T2c の実 defect は (F/D) の正規化(多項式商族)なので、本 probe の純原子 model は d_common = 0 層のみを覆う |
| GRADED-BUDGET-DOUBLE | bi-RF cost Λ₁+Λ₂ の provenance/root 二重計上 | ledger 監査 | open(A.0/GC-11 入力) |

**実測ベンチマーク候補(pointer)**: 公開 homodyne/quadrature データの調査は
PR #179 の brief(`docs/2026-08-19-public-homodyne-data-brief--recorded.md` —
優先 Endo/Kawasaki、確度 A–D 付き)を正本とする。GC-5 以降のデータ層設計の
入力であり、本文書は再記述しない。

## 10. リスク台帳

| # | リスク | 順位 | 対処 |
|---|---|---|---|
| R1 | S4 型障害(tropical transition)が PBK `2|2`/`3|1` に再出現 | **本命** | PBK22-ADV/SPLIT-EQ を GC-4 着工前に回す。blocking 反例で K_c 回帰(go/no-go 規則) |
| R2 | tree depth による T² budget の重複消費 | 高 | Assembly 層の root-only 規約(§2)+ BUDGET-TREE で検証 |
| R3 | confluent chart の未記録 rate(F3 型 witness の一般形) | 中 | GC-9 の chart label に相対 valuation/flag を必須化(FR §7 の設計制約を継承) |
| R4 | 一般 W 不成立(valuation 爆発) | 低 | GC-1 の上界証明は次数勘定で閉じる見込み(§3)。数値は 3c−4 to 支持 |

## 11. 版履歴

- v0.29.205(2026-12-25): main へのマージに備えて、冒頭の「draft PR」を「PR」に直し、§4 の冒頭の注記に、あとの記録で変わった記述の読み替えを書いた。本文・受理記録・各行の state は不変。
- v0.29.204(2026-12-25): §1 に route 決定記録(2026-12-25)を追加し、§4 の冒頭に参照を置いた。本文・受理記録・各行の state は不変。

- v0.29.203(2026-11-10): **§8.58 に consult #30(Astra gpt-6-astra xhigh、read-only、HEAD `0582039`)と FRAME-USE-AUDIT(luna、同 HEAD)を
  設計記録として追加**(orange 裁定 2 ① — §8.53 追記): 補題 N を消去作用素と compactness から直接得る仮説についての判定と条件、次数上界、複数
  cluster と一般の k、下流が枠に求める性質、一般の c、packet 列の提案、リスクと未検証(内容は §8.58 (C30-1)–(C30-7))。packet 未起草、本文・
  受理記録は不変、何も証明していない。§4 の GC-7 行・FR4-S1 行は参照のみ更新。経路の採否と各 packet の GO は orange。

- v0.29.202(2026-11-10): §8.53 に orange 裁定 2(AskUserQuestion)と、相談に出す担当 Claude の仮説(未査読)を追記: 次の一手は
  「Astra に近道を確認」(consult #30、read-only; あわせて luna の下流の本文監査 1 走行)、route 決定記録の改訂は結果を見て 1 回で(未決)、
  branch を push。§4 FR4-S1 行は状態と参照のみ追記。

- v0.29.201(2026-11-10): **§8.56 GC-4A-UNITSTEP UNITSTEP-NOGO を受理として記録**(luna R-UNITSTEP R3 ACCEPT、fixed SHA `2ec9a0e`、3R、
  blocking 計 3 件 = 照合表の網羅 1・記述 2、補題への指摘なし)。見出しと §4 行を accepted に; §4 の GC-4A.5c・T3c・SIGMA0 行は状態と参照のみ同期。
  orange 裁定 ①(§8.53 追記)の確認 2 件(EW4-RAW の査読 = §8.57 accepted、frame 側の依存の監査 = 同追記 FRAME-DEP-AUDIT)と ②(本 packet)は完了;
  §1 の route 決定記録を改訂するかは未決(orange の裁定事項)。

- v0.29.200(2026-11-10): §8.56 に luna R-UNITSTEP R2(REQUEST_CHANGES、blocking 1、fixed SHA `83c1850`)を適用: §4 の GC-4A.5c 行の注記に
  帰結の要約が残っていた — 状態と参照のみに縮約 [R2-01]。R2 で luna は [R1-01](照合表)と [R1-02](§4 の packet 行・v0.29.195 の項)の解消を確認し、
  (UN-3) の各値と零点集合を再計算して整合、(UN-4) が書き換え後の表からも従うことを確認した。§8.56 の本文は不変(見出しの状態のみ)。R3 へ。

- v0.29.199(2026-11-10): **§8.57 GC-7-EW4 EW4-RAW を受理として記録**(luna R-EW4RAW R2 ACCEPT、fixed SHA `83c1850`、2R、blocking 計 1 件 =
  記述; R1 で luna は §8.41 (RC-1) を再導出し、独立計算と反例探索を行った)。見出しと §4 行を accepted に。c = 4 の (E-w) は非主張のまま(frame 側の
  入力は未供給 — GC-5 FR4-S1 は open)。経路の裁定は orange(§8.53)。

- v0.29.198(2026-11-10): §8.56 に luna R-UNITSTEP R1(REQUEST_CHANGES、blocking 2、fixed SHA `598af7c`)を適用: (UN-3) の照合表が §8.2 を
  網羅していなかった(signature の行を (BRF-3) と表記、(BRF-3) の graded 勘定・(BRF-4) の ray-wide ledger・§8.2.5 の ray_ledger_ref / recenter_witness が
  未照合)— 設定・(BRF-1)–(BRF-5)・§8.2.5 の契約を 1 行ずつに改めた [R1-01]; §4 の UNITSTEP 行と §11 の v0.29.195 の項が主張を再掲していた — 状態と
  参照のみに縮約 [R1-02]。non-blocking の反映: (F2²-4) の行を複素零点を含む零点集合で記述。数学所見は全項目整合(luna が (UN-2) を再導出、
  (UN-6) の座標と (UN-8) の 2 行を独立計算)。R2 へ。

- v0.29.197(2026-11-10): §8.57 に luna R-EW4RAW R1(REQUEST_CHANGES、blocking 1、fixed SHA `598af7c`)を適用: §4 の EW4-RAW 行と §11 の
  v0.29.196 の項が不等式と定数を再掲していた — 状態と参照のみに縮約(式の正本は §8.57 (EW-1)(EW-2))[R1-01]。non-blocking の反映: (EW-0) に
  a < 1 の役割、(EW-2) に frame 側の閾値の注、(EW-3) の box ref に範囲、(EW-4) の指数行を条件付きの記載に・族の行に箱の条件。数学所見は
  全項目整合(luna が (RC-1) を再導出、3 配置の独立計算と反例探索)。同じ形の箇所として、§11 の v0.29.194 の項(FRAME-DEP-AUDIT の
  所見の要約)も参照のみに縮約した。R2 へ。

- v0.29.196(2026-11-10): **§8.57 GC-7-EW4 EW4-RAW を起草**(§8.51 (C28-2)(D)、§8.53 (C29-3) ⑦、orange 裁定 2026-11-10「EW4 を先に
  確かめる」(a)): 受理済み §8.40 (AN-1)・§8.41 (RC-1)(iii) の系 (EW-1)、(E-w) 形との対応 (EW-2)、入力と出力の型 (EW-3)(producer 非主張)、
  鎖との比較表 (EW-4)、c = 3 の補題 EW との整合の確認を登録(式と定数の正本は §8.57; 新しい解析なし)。c = 4 の (E-w)・frame 側の供給・
  (PTN-22)・(E-d) は非主張。§4 に行を追加し GC-7 行に参照。R-EW4RAW R1 へ。

- v0.29.195(2026-11-10): **§8.56 GC-4A-UNITSTEP UNITSTEP-NOGO を起草**(§8.53 (C29-1)(C29-5)、orange 裁定 2026-11-10): 4 原子族の初等補題 (UN-2)、
  §8.2・§8.3 の設定との照合表 (UN-3)、帰結 (UN-4)、signature と dispatch の注意 (UN-5)、q_band 座標の計算の記録 (UN-6)(§8.51 追記 2 (i) の訂正)を
  登録(主張の正本は §8.56)。受理済み主張の撤回なし。§4 A.5c 行に参照、§4 に行を追加。R-UNITSTEP R1 へ。

- v0.29.194(2026-11-10): §8.53 に追記 FRAME-DEP-AUDIT(luna gpt-6-luna xhigh、read-only、HEAD `f517b3a`; orange 裁定 ①(b))を記録(frame 層と
  consumer が kernel 層の何に依存するかの、本文の記載の照合 — 内容は同追記 (FA-1)–(FA-6))。§4 FR4-S1 行は参照のみ追記。

- v0.29.193(2026-11-10): §8.53 に orange 裁定(AskUserQuestion)を追記: 経路は「EW4 を先に確かめる」(EW4-RAW の査読 packet と
  frame 側の依存の read-only 監査; §1 の route 決定記録の改訂は結果を見てから — 未決; kernel 側と中心 coverage は凍結継続)、単位 step の
  no-go は λ の訂正込みで査読 packet に(UNITSTEP-NOGO)、branch を push(`f517b3a` まで)。§4 SIGMA0 行は状態と参照のみ更新。

- v0.29.192(2026-11-10): **§8.55 GC-5-P7-CONSUMER P7-CONSUMER-CORRECTION を受理として記録**(luna R-P7CONS R1 ACCEPT、fixed SHA `79a55ef`、
  1R、blocking 0; luna は (RU-3)(i) の円板交差の議論を独立に確認し、候補 record 自体には前提を検証する field が無いという区別が本文に
  明記されていることを確認)。見出しと §4 行を accepted に。**§8.49 (C27-5) の訂正列 ①–④ は全て受理**(§8.50 / §8.52 / §8.54 / §8.55)。
  保留中: CENTRE-COVER・L8-SEQUENCE-FLOOR (b)(orange 裁定 2026-11-10 — statement の形が決まるまで)、経路の裁定(§8.53)。

- v0.29.191(2026-11-10): **§8.55 GC-5-P7-CONSUMER P7-CONSUMER-CORRECTION を起草**(consult #27 訂正列 ④ — §8.49 (C27-3)(C27-5)): 受理済み P7(§8.46)の P6 参照を
  §8.54 の列単位の中心 evidence 付きの契約へ接続。1 行 1 主張の対応表(lane L9/L13/L20/L27 の空性と (RU-3)(i) は型付き入力・型付き候補に
  ついて維持、「(U_seq) は型から自動」は型の前提の意味に限定)、versioned 型 lane_emptiness-v1.1 / head_outcome_adapter-v1.3 /
  route_closure-v2.3 / remez_ready-v1.4 / t3_gate-v1.5 / route_update-v1.1(§8.52 が残した route_update の参照の付け替えを含む)。
  新しい不等式なし。§8.46・§8.52・§8.21・§8.23・§8.28・§8.33 の末尾に pointer 注記(各 2 行)、§4 に行を追加し SIGMA0 行に参照。受理済み本文・
  受理記録は不変。R-P7CONS R1 へ。

- v0.29.190(2026-11-10): §8.53 に追記(担当 Claude の注、設計記録): consult #29 の単位 step の no-go と、§1 の go/no-go 規則
  (第二次)・§8.15 追記の no-go 判定基準との関係、および §5 GC-0 audit と FR §10.8 補題 EW の該当箇所への参照。何も決定しない
  (route の裁定は orange)。本文・受理記録は不変。

- v0.29.189(2026-11-10): **§8.54 GC-5-P6-RESCOPE P6-CENTRE-RESCOPE を受理として記録**(luna R-P6RESCOPE R1 ACCEPT、fixed SHA `603567b`、
  1R、blocking 0; luna は bounded_centres の導出域の三角不等式を独立に確認し、(QI-1) の R ≥ 1 が中心円板の半径制限でないことを
  確認)。見出しと §4 行を accepted に。§8.49 (C27-5) の訂正列は ①②③ 受理、残り ④ P7-CONSUMER-CORRECTION(§8.46 の旧 consumer
  参照はそれまで残る — luna)。

- v0.29.188(2026-11-10): **§8.54 GC-5-P6-RESCOPE P6-CENTRE-RESCOPE を起草**(consult #27 訂正列 ③ — §8.49 (C27-3)(C27-5)、luna 座標裁定 Q3/Q4(b)(d)): 受理済み P6(§8.45)の
  現行利用範囲を 1 行 1 主張の対応表で限定(列共通床 β_n ≥ σ₀^𝒢 と head_good の確定は列単位の中心 evidence 付き; 所属・条件 (U)・c₀
  非依存は維持)、centre_bound_evidence-v1(common_disc | bounded_centres、explicit のみ、producer 非主張)と head_floor_certificate-v1.1 /
  good_witness-v1.3 / head_outcome-v1.3 / beta_floor_link-v1.1 を登録。新しい不等式なし(受理済み (QI-6) と inf の単調性の適用のみ)。
  §8.45 末尾に pointer 注記(2 行)、§4 に行を追加し SIGMA0 行に参照。§8.45 の本文・受理記録は不変。R-P6RESCOPE R1 へ。

- v0.29.187(2026-11-10): **§8.53 に consult #29(Astra、read-only、fixed HEAD `180501e`)を設計記録として追加**: R-held の定義域では、点ごとの block envelope で重み付けた
  単位 step を m に依らない定数で抑える形は偽(修理版で比 ∼ 8/(3d)); §8.51 追記 2 の q_band 判定は λ の対象を取り違えていた
  (§8.6 (N-0) の λ は Φ_p の shifted 四位相のもの — 修理版は q_band を破り、元族は破らない)ので、完全 typed な (PS-7) の真偽は
  未判定のまま; pairing margin は tree_shape と radial_signature / cross-gap の二軸に分ける案; (E-w) への出口は §8.41 (RC-1)(iii) に
  よる Fock norm 参照の大域評価が推奨(frame 側の接続は未供給)、両辺を同じ幅で均す形は旧費用のままでは偽(反例つき); 位相数え上げは
  零点処理を補えば成立、M* は取り直せる; packet 順序の提案。担当 Claude の検算(q_band・単位 step の漸近・③ の反例)を併記。
  §8.51 追記 2 の末尾に pointer 注記、§4 A.5c / SIGMA0 / T3c 行は状態と参照のみ更新。設計記録のみ(本文・受理記録は不変、何も
  証明していない; packet 未起草 — 採否は orange)。

- v0.29.186(2026-11-10): **§8.51 に FW-WITNESS-AUDIT(並列 Fable session + luna 裁定 1 走行、read-only、照合 HEAD `bb4a15f`)を追記 2 として記録**: (C28-2) の bubble 族は記述のままでは型に入らない(q_band flag・source 窓 — どちらも族の書き方に固有で、修理版には
  掛からず発散が残る); 機構を排除する typed 条件は確定できず、候補は (PS-3) の pairing margin(定義・検証規則なし、§8.17–§8.52 で
  未消費)だけ; (PS-7)・(RS-1) の sup は routing 済み bubble 域を含む W 全体。担当 Claude の確認と診断(未査読): 単位 step の形への
  波及、envelope を固定幅で均すと族の発散が消えること、pair 間 cut の下での位相数え上げ。§4 SIGMA0 / T3c 行は状態と参照のみ更新。
  設計記録のみ(本文・受理記録は不変、何も証明していない)。

- v0.29.185(2026-11-10): **§8.51 に EW4-CHECK(luna 照合 1 走行、2026-11-07、fixed SHA `bb4a15f`)を追記**: (C28-2)(D) の
  解析核(§8.41 (RC-1)(iii) による箱内 raw ≤ 4 原子和の envelope)は本文確認済み; c = 4 frame consumer(GC-5 FR4-S1 / GC-6 /
  GC-7 — open)への到達は受理済み本文からは確定せず、一行導出の穴 6 件(指数の対応・frame object への接続・unitarity と
  点評価・商族・費用の適用単位・(PTN-22) との分離)を記録。設計記録のみ(本文不変、何も証明していない)。

- v0.29.184(2026-11-10): **§8.52 GC-5-T3A0-BOX T3a0-BOX-CORRECTION を受理として記録**(luna R-T3A0BOX R3 ACCEPT、
  fixed SHA `9534c93`、3R、blocking 計 2 件 = 型の接続 [R1-01][R2-01]; luna は (BX-1) の数値を独立に再計算して整合を確認し、
  当該数値例は列条件を含む完全な typed countersequence の実例ではないと注記 — 受理記録に受理後注記として記載、本文不変)。
  見出しと §4 行を accepted に。§8.49 (C27-5) の訂正列は ①② 受理、残り ③ P6-CENTRE-RESCOPE・④ P7-CONSUMER-CORRECTION。

- v0.29.183(2026-11-10): **§8.52 に luna R-T3A0BOX R2 を適用**(blocking 1: route_closure-v2.2 が terminal gate
  だけを v1.4 にし、lane 表と adapter 定義 ref は absorb_via_t3a0-v1.2 のままだった — lane 表 v2.1(L1-v2.1 /
  L10-v2.1 / L21-v2.1 の読み替え表)と、定義 ref・矛盾導出 ref・閉包 statement の field 置換を route_closure-v2.2 に
  明記し、remez_ready-v1.3(全 route closure ref を v2.2 に)を登録して t3_gate-v1.4 に組み込み [R2-01])。
  **担当 Claude の追加(R3 査読対象)**: (LF-6) の |η_n| ≤ r_n e^{2C_box} は config 単位の係数比 r_n(§8.48 (C0-1))を
  窓局所の振幅比として使っており、絶対座標の規約(§8.50)では遠方窓で不成立(反例: 全原子 A = 0・両 pair held・
  (α) の分類条件成立で R₄ = 5.93 > 3R₃ = 3.01、repo 外 check_lf6_alpha.py)— (α) の現行利用を
  approach_ratio_bound-v1(W 上の sup|η_n| ≤ η̄_n の explicit evidence)付き要素に限定し、
  face_approach_witness-v2.2 の alpha_proven の必須 field に追加 (BX-1)(BX-2); (BX-3) を (a) REF-MISSING /
  (b) CTX-MISSING に分けて記述; (BX-2) の定義箇所 pointer を訂正(absorb_via_t3a0-v1.2 = §8.32 [R5-01]、
  face_approach_witness-v2.1 = §8.32 (RS2-1)); §8.25 / §8.33 注記と §4 行を追随。受理済み本文・受理記録は不変。

- v0.29.182(2026-11-07): **§8.52 に luna R-T3A0BOX R1 を適用**(blocking 1: lane L1-v2.1 / L10-v2.1 の
  directly_absorbed が読む absorb_via_t3a0-v1.3 を受ける terminal 型が無かった — t3_gate-v1.4(v1.3 の
  directly_absorbed 入力型を v1.3 adapter に)と route_closure-v2.2(terminal gate を v1.4 に)を登録
  [R1-01]; non-blocking: 撤回範囲・維持項目・box_fit-v1.1 の十分性(luna の独立検算: A = 0.4、δ = 0.5、
  B = 0、R = 1、t₀ = 3 で B^{(t₀)} = 1.2)・REF-MISSING/CTX-MISSING の区別・差分範囲・31 passed を確認)。

- v0.29.181(2026-11-06): **§8.52 GC-5-T3A0-BOX T3a0-BOX-CORRECTION を起草**(drafted、査読対象
  R-T3A0BOX R1)— §8.25 (LF-2) from_standard_box_premise の撤回と (LF-0)「T₀ 撤廃」の box_fit 付き
  要素への限定 (BX-1)、versioned 型 box_fit-v1.1 / face_hypotheses-v1.1 / lower_face_input-v2.1 /
  ptn_lower_face-v2.1 / face_approach_witness-v2.2 / absorb_via_t3a0-v1.3 (BX-2)、box_fit 不成立要素は L21-v2 REF-MISSING (BX-3)、非主張 (BX-4)、§8.25 /
  §8.33 末尾に pointer 注記、§4 T3a0 行の注記更新と GC-5-T3A0-BOX 行 (BX-5)。受理済み本文・受理記録は
  不変。

- v0.29.180(2026-11-06): **§8.51 consult #28 FAR-WINDOW 設計記録を追加**(Astra gpt-6-astra xhigh、
  独立性申告あり: 遠方窓で支配交代・完全相殺・高速振動の具体例、候補経路 A–D(D = §8.41 (RC-1) から
  (E-w) への直接出口)、bubble 族の反証候補(担当 Claude が mpmath で確認: g(T) = 1、‖g‖_S ≈ 4ε)、成長
  定数と (E-w) 予算、packet 表 FW-* / EW4-DIRECT / RAY-COST)。§8.49 に追記(pointer)、§4 SIGMA0 / T3c 行に
  状態と参照。本文・受理記録は不変。

- v0.29.179(2026-11-06): **§8.50 GC-5-CONV-NOTE CONVENTION-NOTE 受理**(R-CONV R2 ACCEPT、fixed SHA
  `43e4846`)— 受理記録を §8.50 末尾に追加、§4 行を accepted に。standing 束縛の座標規約は絶対 Fock 変数で確定。

- v0.29.178(2026-11-06): **§8.50 に luna R-CONV R1 を適用**(blocking 2: (CN-2) の不成立閾値
  (R_ℱ − |B_j|)/|A_j| は誤り(反例 |A_j| = 1/2、B_j = −1/2、t₀ = 3/2)— 十分条件 |A_j||t₀| > R_ℱ + |B_j| に
  訂正 [R1-01]; §8.10/§8.22/§8.39 末尾の注記を §8.50 への pointer のみ(各 2 行)に縮約 [R1-02])。
  non-blocking: (CN-1) は一次資料と整合、(B3-1) 行の読み・C_R の記述・§8.9 追記の読みは妥当、
  review-cadence 上は撤回でなく規約注記、84 行の追加のみ、31 passed を確認。

- v0.29.177(2026-11-06): **§8.50 GC-5-CONV-NOTE CONVENTION-NOTE を起草**(drafted、査読対象
  R-CONV R1)— standing 束縛の座標規約を絶対 Fock 変数に確定 (CN-1)、B_j^{(t₀)} = B_j + A_j t₀ の
  正本 (CN-2)、受理済み 12 箇所の読み表 (CN-3)、型 2 件の登録のみ (CN-4)、非主張 (CN-5)、§8.10 /
  §8.22 / §8.39 末尾に pointer 注記 (CN-6)。§4 に GC-5-CONV-NOTE 行。受理済み本文・受理記録は不変。

- v0.29.176(2026-11-06): **§8.49 consult #27 設計記録を追加**(座標規約 α = 絶対、絶対床は有界
  中心列に有効・比形床も遠方で中心一様でない(一原子例、手計算で確認)、T3a0/P6/P7 の訂正は
  fixed-SHA review packet、逃避列の吸収証明は無く単一最高リスク = 有界中心の結果を全域 C₂₂ に
  昇格させること、packet 列と R 見積 23–38R / 29–50R、Sol 自身の #26 評価の撤回)。§8.47 に追記 3
  (pointer)、§4 SIGMA0 / T2c / T3a0 行に状態と参照。本文・受理記録は不変。

- v0.29.175(2026-11-06): **§8.47 に追記 2**(座標規約の luna 裁定 Q1–Q5、review-cadence 上の
  扱い、orange 裁定 4 件(Sol #27 送付・規約 B・訂正は Sol Q3 後・新 tag なし)、C0-COORD 統合と
  luna 確認)。§4 SIGMA0 / T3a0 行に状態と pointer。本文・受理記録は不変。

- v0.29.174(2026-11-06): **§8.48 GC-5-C0-COORD C0-COORDINATE-IDENTITY を本 branch へ統合**
  (並列 session の branch `claudeCloud/c0-coord-packet-406924`、base `47f8c55`、受理 fixed SHA
  `6300dcb`、受理記録 commit `185407c`)。§8.48 本文と §4 C0-COORD 行は branch の `185407c` と
  同一(機械照合)、§11 の placeholder v0.29.C0-1/-2/-3 を v0.29.171/172/173 に振り直し
  (時系列は v0.29.168–170 と並行)。他の節は不変。統合 commit は luna の確認 1R の対象
  (orange 裁定 2026-11-06「受理後に merge」)。

- v0.29.173(2026-11-06; 別 branch の placeholder v0.29.C0-3 を統合時に振り直し): **§8.48 GC-5-C0-COORD C0-COORDINATE-IDENTITY
  受理**(R-C0 R2 ACCEPT、fixed SHA `6300dcb`)— 受理記録を §8.48 末尾に追加、§4 C0-COORD 行を
  accepted に。

- v0.29.172(2026-11-06; 別 branch の placeholder v0.29.C0-2 を統合時に振り直し): **§8.48 に luna R-C0 R1 を適用**(blocking 1:
  c0_interior_consistency-v1.1 の checked_index_refinement が absent(boundary)でも必須で、
  比較先を boundary では構成不能な c0_seq_witness-v1 の index にしていた — 包含検証の正本を
  全 variant に存在する degeneracy_metadata-v1.index にし、present の場合のみ必須に
  [R-C0 R1-01]; non-blocking: (C0-0)(C0-2)(C0-3) の独立再導出・versioned 置換・3 hunks・
  31 passed を確認)。§4 行と見出しを R2 待ちに。

- v0.29.171(2026-11-06; 別 branch の placeholder v0.29.C0-1 を統合時に振り直し): **§8.48 GC-5-C0-COORD
  C0-COORDINATE-IDENTITY を起草**(drafted、査読対象 R-C0 R1)— 記号と対象域(類 = 原子、
  norm 公式、箱、吸収 scalar)(C0-0)、canonical_coef-v1 / at_representative-v1 /
  coef_transform_record-v1 の可換な変換記録 (C0-1)、absorption scalar の二側一様評価
  κ_± と κ の明示式 (C0-2)、非退化の対応と c0_seq_witness-v1((CC-3) witness の canonical
  座標版)(C0-3)、c0_witness-v2.1 / interior_floor-v1.1 / carrier_witness-v2.1 /
  checked_canonical_identity / chart_context_pre-v2.2 (C0-4)、c0_interior_consistency-v1.1
  と c0_lane_emptiness-v1(L23 の型上空性)(C0-5)、検算 (C0-6)、出力契約 (C0-7)。§4
  C0-COORD 行を drafted に。受理済み本文は不変。

- v0.29.170(2026-11-06): **§8.47 に CENTRE-COVER 監査(並列 session、read-only)の
  追記**(中心域の producer は無い、逃避列は L21-v2 CTX-MISSING に残る、(DF-3) の列形式も
  位置量化を含む、最小 versioned 拡張案、中核 unknown = 原子箱の座標規約 A/B、packet 案
  CENTRE-COVER-1/2、設計判断 3 件)。§4 SIGMA0 行に pointer。

- v0.29.169(2026-11-05): **§8.46 GC-5-SIGMA0-P7 ROUTE-UPDATE 受理**(R-P7 R3 ACCEPT、fixed SHA `6590fe1`)
  — 受理記録を §8.46 末尾に追加、§4 SIGMA0 行を P7 受理・P0–P7 完了に。

- v0.29.168(2026-11-05): **§8.46 に luna R-P7 R2 を適用**(blocking 3: §4 α1/α2 行を
  型付き候補限定・状態保持に、§4 T2c/SIGMA0 行を状態と参照のみに(設計理由・推奨は
  §8.46/§8.47 に委ねる)、§8.35 注記の参照を (RU-3)(i)/(RU-6) に訂正)。§8.36 注記と
  §8.46 (RU-5)(RU-6)・T2c-ov 行の文言を同じ限定に揃えた。

- v0.29.167(2026-11-05): **§8.47 consult #26 設計記録を追加**((U_chart)/L8 の閉じ方 =
  (b) 推奨、中心位置一様の絶対床の不可能性(一原子例)、最大リスク = 型付き列の空性の
  全違反列への昇格、(FL22-2)(c) の carrier 側にも同じ位置量化、packet 案 P7-SCOPE /
  CENTRE-COVER / L8-SEQUENCE-FLOOR …)。§4 SIGMA0 行に pointer を追加。

- v0.29.166(2026-11-05): **§8.46 に luna R-P7 R1 を適用**(blocking 3: §8.23 注記を 6 行
  以内に短縮、(RU-5) の「受理済み節」を「既存節」に直し §8.36 を drafted と明記、§8.23/
  §8.35 注記から P6/P7 参照を超える記述を除去)。あわせて consult #26(§8.47)の限定を
  反映: (RU-1) に scope の注意(型付き入力限定・producer coverage 非主張)、(RU-3)(iii) に
  分母側 (FL22-2)(c) と (b) の field 構成、(RU-7)(RU-9)・§8.28/§8.36 注記・§4 行を整合。

- v0.29.165(2026-11-05): **§8.46 GC-5-SIGMA0-P7 ROUTE-UPDATE を起草**(drafted、
  査読対象 R-P7 R1)— lane_emptiness-v1 (RU-1)、(RC2-6) の読みと route_closure-v2.1
  (RU-2)、realized_diagonal の判定と L8 の open item (RU-3)、head_outcome_adapter-v1.2
  (RU-4)、注記 7 件 (RU-5)、§4 更新 (RU-6)、残課題 (RU-7)。**append-only の注記**を
  §8.21・§8.23・§8.28・§8.33・§8.34・§8.35・§8.36 の末尾に追加(本文不変)。§4 の
  SIGMA0 / T2c-ov 集約 / T2c-ov-1 / T2c-ov-2 / α1 / α2 / T2c 行に状態・注記を追加。

- v0.29.164(2026-11-05): **§8.45 GC-5-SIGMA0-P6 BETA-FLOOR-LINK 受理**(R-P6 R2 ACCEPT、fixed SHA `78c9e70`)
  — 受理記録を §8.45 末尾に追加、§4 SIGMA0 行を P6 受理に。

- v0.29.163(2026-11-05): **§8.45 に luna R-P6 R1 を適用**(blocking 1: (FL22-1) の chart
  水準 σ₀(χ, c₀) > 0 と対角列の空性は無条件には導けない — 受理済み型は pair ごとに
  中心域 D̄(t₀, R_col) を持ち共通中心域の制約が無い。(FB-3) を pair ごと無条件 + chart
  水準は中心の一様有界性 (U) 付きに限定し、空性は (U) 下のみ; (FB-0)(FB-6)(FB-8) と
  目的を整合; non-blocking: (FL22-3) の σ₀/2 と σ₀^𝒢 は別の量と明記)。§4 行を R2 待ちに。

- v0.29.162(2026-11-05): **§8.45 GC-5-SIGMA0-P6 BETA-FLOOR-LINK を起草**(drafted、
  査読対象 R-P6 R1)— 対象 object (FB-0)、所属と全 n 床 β_n ≥ σ₀^𝒢 (FB-1)、(HA-2) 供給
  (FB-2)、(FL22-1) 正枝確定 (FB-3)、c₀ → 0 lane (FB-4)、型 (FB-5)、注記 (FB-6)、出力契約
  beta_floor_link-v1 (FB-8)。§4 SIGMA0 行を P6・P7 GO・P6 drafted に。前版 c059e27(§8.44 の
  placeholder 訂正)は §11 に行が無かったのでここに記す。

- v0.29.161(2026-11-05): **§8.44 GC-5-SIGMA0-P5 QUOTIENT-INHERIT 受理**(R-P5 R2 ACCEPT、fixed SHA `b0f1fee`)
  — 受理記録を §8.44 末尾に追加、§4 SIGMA0 行を P5 受理に。

- v0.29.160(2026-11-05): **§8.44 に luna R-P5 R1 を適用**(blocking 1: (QI-3) 前段の
  ‖F‖_ℱ による一様上界は k = 0 項が未評価 — 前段を有限性(k ≥ 1 の和が有限 + G₀ 有限)
  に絞り G ∈ ℱ のみを示す形へ; non-blocking: (QI-9) の 6.5e-5 は tail の上界ではなく
  最後に保持した係数の相対量と明記)。§4 SIGMA0 行を R2 待ちに。

- v0.29.159(2026-11-05): **§8.44 GC-5-SIGMA0-P5 QUOTIENT-INHERIT を起草**(drafted、
  査読対象 R-P5 R1)— entire 商族 𝒢 ⊇ sigma0_family (QI-0)、円周補題 (QI-1)、Leibniz
  0-jet 評価と分母除去 (QI-2)、一様 ℱ_γ 有界 (QI-3)、compactness (QI-4)、極限の零位数
  ≤ 9 (QI-5)、床 σ₀^𝒢 > 0 (QI-6)、列の系 (QI-7)、(IC-6) 消込み (QI-8)、検算 (QI-9)、出力
  契約 quotient_inherit-v1 (QI-10)。§4 SIGMA0 行を P5 GO・drafted に。

- v0.29.158(2026-11-05): **§8.43 GC-5-SIGMA0-P4 J9-FLOOR 受理**(R-P4 R2 ACCEPT、fixed SHA `51ee349`)
  — 受理記録を §8.43 末尾に追加、§4 SIGMA0 行を更新。

- v0.29.157(2026-11-05): **§8.43 に luna R-P4 R1 を適用**(blocking 1: (JF-2) の
  「head_good 枝が ε := σ₀ で成立」は §8.21 (HA-2) の ε := liminf β_n と食い違う →
  liminf β_n ≥ σ₀、ε ≥ σ₀ に訂正)。

- v0.29.156(2026-11-05): **§8.43 GC-5-SIGMA0-P4 J9-FLOOR を起草**(drafted、査読対象
  R-P4 R1)— J⁹ 床 σ₀ > 0 (JF-1)、列の形の系 (JF-2)、chart 有限性の注記 (JF-3)、§9 への
  参照 (JF-4)、出力契約 j9_floor-v1 (JF-5)。§4 SIGMA0 行を P4 drafted に。

- v0.29.155(2026-11-05): **§8.42 GC-5-SIGMA0-P3 WRONSKIAN-LIMIT 受理**(R-P3 R1 ACCEPT、fixed SHA `801767b`)
  — 受理記録を §8.42 末尾に追加、§4 SIGMA0 行を更新。

- v0.29.154(2026-11-05): **§8.42 GC-5-SIGMA0-P3 WRONSKIAN-LIMIT を起草**(drafted、
  査読対象 R-P3 R1)— 原子 Wronskian の形 (WL-1)、強極限と Wronskian の収束 (WL-2)、
  次数上界の保存 (WL-3)、任意中心 valuation 上界 ord ≤ D_W(r) ≤ 9 (WL-4)、単位原子和の
  極限の所属 (WL-5)、診断 (WL-6)、出力契約 wronskian_limit-v1 (WL-7)。§4 SIGMA0 行を P3
  drafted に。

- v0.29.153(2026-11-05): **§8.41 GC-5-SIGMA0-P2 RADIAL-COMPACT 受理**(R-P2 R2 ACCEPT、fixed SHA `b1540e0`)
  — 受理記録を §8.41 末尾に追加、§4 SIGMA0 行を更新。

- v0.29.152(2026-11-05): **§8.41 GC-5-SIGMA0-P2 RADIAL-COMPACT を起草**(drafted、
  査読対象 R-P2 R1)— 放射線評価 (RC-1)、ℱ_γ 一様有界 (RC-2)、compact embedding
  (RC-3)、強 compactness (RC-4)、極限の核所属 (RC-5)、ord ≤ 14 の注記 (RC-6)、
  診断 (RC-7)、出力契約 radial_compact-v1 (RC-8)。§4 SIGMA0 行を P2 drafted に。

- v0.29.151(2026-11-05): **§8.40 GC-5-SIGMA0-P1 ANNIHILATOR 受理**(R-P1 R3 ACCEPT、
  fixed SHA `d6b5284`)— 受理記録を §8.40 末尾に追加、§4 SIGMA0 行を P1 受理に。

- v0.29.150(2026-11-05): **§8.40 に luna R-P1 R2 を適用**(blocking 1: §4 SIGMA0 行に
  残っていた商原子非消去の結論・根拠の要約を削り、§8.40 (AN-5) への参照のみに)。

- v0.29.149(2026-11-05): **§8.40 に luna R-P1 R1 を適用**(blocking 1: (AN-5) の商原子
  非消去の根拠を第 1 因子の計算から極の位数の議論へ差し替え、§4 SIGMA0 行と
  §8.38 状態行の重複記載を (AN-5) 参照に一本化)。

- v0.29.148(2026-11-05): **§8.40 GC-5-SIGMA0-P1 ANNIHILATOR を起草**(drafted、
  査読対象 R-P1 R1)— 一括消去補題 (AN-1)、L の係数構造 (AN-2)、三角一階系と
  jet 対応の定義 (AN-3)、核の標準事実 (AN-4)、商原子の非消去注記 (AN-5)、
  診断検算 (AN-6)、出力契約 annihilator-v1 (AN-7)。§4 SIGMA0 行を P1 drafted に。

- v0.29.147(2026-11-05): **SIGMA0 P0 後の再評価を orange 裁定 (a) で記録**(§4
  SIGMA0 行、§8.38 状態行)— P1–P4 は純原子族、P5 で商族へ。微分作用素は以後 ∂。

- v0.29.146(2026-10-23): **§8.39 GC-5-SIGMA0-P0 INPUT-CONTRACT 受理**(R-P0 R4
  ACCEPT、fixed SHA `f1252ea`、4R、blocking 計 4 件)— 受理記録を §8.39 末尾に追加、
  §4 の SIGMA0 行を P0 受理・再評価待ちに。

- v0.29.145(2026-10-23): §8.39 に luna R-P0 R3 の blocking 1 件を適用 —
  [R3-01] 全平面分解の指数因子を K2p1 の規約(η = q₂ − q₁、B = e^{q₁}Φ)に
  合わせて e^{q_{1,i}} に訂正(entire 性の場合分けと v0.29.144 の履歴文も同様)。

- v0.29.144(2026-10-23): §8.39 に luna R-P0 R2 の blocking 1 件を適用 —
  [R2-01] 全平面分解 B_i = Q_i W_i e^{q_{1,i}}(Q_i = c₂e^{w}(η_i − w_i)、W_i =
  E(z_i); 指数因子は [R3-01] で e^{q_{2,i}} から e^{q_{1,i}} に訂正)と §8.3 の
  枝別因子 (P_i, V_i) を記号で分離し、D = gcd(P₁, P₂) は
  枝別因子から取ること(D1/D2 枝では定数)を明記。non-blocking 2 件: 零点が
  片方だけ逃げる列は一次多項式へ接続、sigma0_family は上位族(被覆に十分)。

- v0.29.143(2026-10-23): §9 CENTRE-PROBE 行に Gram 訂正後の再実行結果を追記
  (結論不変、角の最小 4.5e-7、衝突は overflow を作らない)と P0 の帰結
  (純原子 model は d_common = 0 層のみ)を注記。

- v0.29.142(2026-10-23): §8.39 に luna R-P0 R1 の blocking 2 件を適用 —
  [R1-01] 「D の零点は cell 内」を撤回(F2 恒等式は entire 関数の exact 恒等式
  で F/D の全平面正則性は零点位置に依らず成立; luna の反例を記録)、
  sigma0_family を係数球面正規化・零点位置の制限なしで再定義、cell 直径に
  よる係数有界性を撤回; [R1-02] (IC-6) を「P1–P5 が証明すべき課題」の問いの
  列挙に書き換え(不等式・帰結を述べない)。

- v0.29.141(2026-10-23): **§8.39 GC-5-SIGMA0-P0 INPUT-CONTRACT 起草**(orange
  GO)— (IC-0) 対象 object の連結(§8.3 F = B₁ + B₂ は raw 4 原子和、(F2²-4)
  F = D·F̃、(PS-1) 2 層、(CC-6a) raw defect)、(IC-1) 判定 = 多項式商族(純原子和
  は d_common = 0 層、P5 必要)、(IC-2) raw 座標・Fock 変数 = 窓変数、(IC-3)
  (B3-1) 閉 chart 箱 + (DF-0′) chart 固定、(IC-4) 中心域、(IC-5) identity chain
  と sigma0_input-v1、(IC-6) P1–P5 への義務列挙、(IC-7) 出力契約。§4 SIGMA0
  行を drafted に。

- v0.29.140(2026-10-23): **§8.38 GC-5-SIGMA0 HEAD-FLOOR(consult #25 設計
  記録)**を追加 — Sol の経路 ④(15 階因数分解 ODE → ℱ_γ compactness → 極限
  Wronskian)、受理済み packet の扱い(撤回ではなく入力消滅)、packet 案 P0–P7
  と見積、probe への訂正 2 件、最大リスク(純原子床の reduced defect への無条件
  適用)。§4 に SIGMA0 候補行(orange GO 待ち)、§9 CENTRE-PROBE 行に Sol の
  訂正と再実行中の注記。

- v0.29.139(2026-10-23): §9 に CENTRE-PROBE 行を追加(orange GO 2026-10-22
  の中心位置 probe — Stage A/A4/A5 の結果: compact box の純指数 model に
  head_overflow instance なし、inf β ≈ 6e-7 は box の角由来、衝突は overflow
  を作らない; 診断であって証明ではない)。§4 α2 行に §9 への pointer を注記。
  正本は §9、scripts/JSON は C:/tmp/probe-centre(非追跡)。

- v0.29.138(2026-10-23): **§8.37 GC-5-PS4-v1.1 WINDOW-ANCHOR-SPEC 受理**
  (R-PS4V11 R4 ACCEPT、fixed SHA `ee547d7`、4R、blocking 計 5 件)— 受理
  記録を §8.37 末尾に追加、§4 の行を受理に。

- v0.29.137(2026-10-23): §8.37 に luna R-PS4V11 R3 の blocking 1 件を
  適用 — [R3-01] (WA-6) に v1 必須 9 field((F1)–(F9)、§8.17 合成規則で
  window_geometry + wzf_cover)と to_v1_1 / to_v1 の 1 対 1 対応表を追加、
  (F4) W_zf 被覆 witness は wzf_cover ref と同一 object、to_v1_1 の定義域は
  完全な v1 contract(window_geometry 部分型は像なし)、往復恒等を表の
  field ごとの同一性として明記。見出しの round 表記を R4 に。

- v0.29.136(2026-10-23): §8.37 に luna R-PS4V11 R2 の blocking 2 件を
  適用 — [R2-01] §8.34 common_fields は (PS-4) v1 参照型 + provenance
  検査を要求するため値の projection では供給しない(R1 版撤回)、v1 専用 +
  再型付け義務の登録のみに変更し、§4 の候補行の「overflow は v1.1 定義域で
  再型付け」を同趣旨に訂正; [R2-02] (WA-6) に逆向き adapter to_v1
  (identical instance のみ、v1 参照型を構成、to_v1 ∘ to_v1_1 = id)を定義し
  (WA-7)(WA-8) から参照。見出しの round 表記を R3 に。

- v0.29.135(2026-10-22): §8.37 に luna R-PS4V11 R1 の blocking 2 件を
  適用 — [R1-01] (WA-5) 帰結の記録: §8.35 (OB-2)/(OB-3)/(OB-4) の core-
  interior 経路は v1.1 から到達不能、§8.35 は v1 型 not_proven record と
  して残し projection 非登録; [R1-02] (WA-7) に §8.21 (HA-1) t₀ := center(A)、
  §8.32/§8.33 base_context / route_closure / window_identity(v1 専用 +
  再型付け義務の登録のみ)、§8.34 common_fields(field projection)の 3 行
  を追加。non-blocking 4 件(「新しい解析評価は主張しない」への言い換え、
  S 非依存の依存先明示、face_relation_flag との区別、checked_same_zf
  identity 不成立 → 像なし)も反映。

- v0.29.134(2026-10-22): **§8.37 GC-5-PS4-v1.1 WINDOW-ANCHOR-SPEC 起草**
  (orange GO)— (WA-0) 読みの確定(包含読みを versioned 仕様選択として)、
  (WA-1) zf_anchor-v1(A、C_zf、checked_same_zf)、(WA-2) source_window-v1、
  (WA-3) window_relation-v1(flag の意味固定、disjoint-forbidden は
  constructor なし)、(WA-4) window_contract-v1.1 と保証域の導出、(WA-5)
  source 窓と core の排反(正半径)、(WA-6) to_v1_1(読み依存 adapter、像なし
  の場合あり)、(WA-7) consumer 対応表、(WA-8) 出力契約。§4 の候補行を
  drafted に。

- v0.29.133(2026-10-22): **R-A1 R2 差し戻し(blocking 3)と consult #24
  (Sol)の記録** — §8.36 追記(読み A は versioned 仕様選択、中心不一致は
  consult #19 追記 (iv) の既知 obligation、正半径論法、(FL22-1) は制限付き
  対角列を保証しない、9–16R でも overflow 被覆は含まれない、not_proven
  維持)。§4: α1 行を R2 差し戻しに、T2c-ov-2 行に Sol #24 を追記、α2 行を
  条件付き lemma に再定義、(PS-4)-v1.1 WINDOW-ANCHOR-SPEC 候補行を追加。
  本文は不変。査読記録は Temp 掃除(2026-09-18)で消失後 transcript から
  回収し C:/tmp/rf-review/ へ移設(doc の受理記録が正本)。

- v0.29.132(2026-09-11): R-A1 R1(blocking 5)適用 — §8.36 を **全面改稿**
  (旧 SUBWINDOW-CLOSURE → SOURCE-WINDOW-CLOSURE): [R1-01] (PS-4) の source
  窓と zf 窓 S_zf の区別(§8.27)を正しく読み、zf 窓の部分窓を source 窓に
  昇格させる構成と window_contract-v1.1 / zf_witness-v1.1 / wzf_cover-
  v1.1 を撤回、(PS-4) v1 instance を返す source_window-v1 constructor に
  置換。[R1-02] d10/we9 の再導出不要の根拠を「S′ は zf 窓ではない」に
  訂正。[R1-03] W_reg/W_core/collar は S に依らないので再 label 不要。
  [R1-04][R1-05] consumer の主張を (α) realized family と (PS-7) 量化に
  限定。副産物 (SW-2): valid な source 窓は W_core と交わらない — §8.35
  (OB-2) source_in_core は構成不能(§8.35 注記を追加、本文不変)。

- v0.29.131(2026-09-03): **§8.36 GC-5-α1 SUBWINDOW-CLOSURE 起草** — (SW-1)
  zf_witness-v1.1 の継承証明、(SW-2) d10/we9 の contained flag による
  identity 参照、(SW-3) wzf_cover-v1.1 の collar 差分再 label、(SW-4)
  window_contract-v1.1、(SW-5) 一様性の型的帰結、(SW-6) ②への引き渡し。
  §4 に α1/α2 行を追加。

- v0.29.130(2026-09-03): (α) の規模再裁定を記録 — orange は「①②まで着手
  して再評価」を選択。§4 T2c-ov-2 行と §8.35 追記に反映。

- v0.29.129(2026-09-03): **consult #23(Sol)記録** — §8.35 追記(σ₀′ 案は
  採択不可、負枝に必要な量は β_n/(a_n·min(a_n,h_n)⁹) → 0、(α) は 5 packet
  15–26R、①centered-subwindow closure と ②scale-feasibility lemma が
  先)。§4 の T2c-ov-2 行に反映。規模の再裁定は orange 待ち。

- v0.29.128(2026-09-03): stop/go 裁定の記録 — orange は (α) fl22_1_record-
  v1.1(rate 付き対角列)を選択。§4 の T2c-ov-2 行に反映。Sol consult #23
  (σ₀′ 二択案・s の自由度・window_mass の障害)を起動。

- v0.29.127(2026-09-03): **§8.35 GC-5-T2c-ov-2 OVERFLOW-RATIO-BRIDGE 受理**
  (luna fixed-SHA `f1c7c3b` R-T2COV2 R3、3R)— gate 判定 = not_proven を
  受理記録に明記、§4 の T2c-ov-2 行を accepted(gate not_proven、stop/go は
  orange 裁定待ち)に。本文は不変。

- v0.29.126(2026-09-03): R-T2COV2 R2(blocking 1)適用 — [R2-01] limit_
  realization-v1 に raw_identity(B̂_{1,*}+B̂_{2,*} = δ_* f_*、δ_* > 0)と
  window_denominator(W_* 上 D_* > 0・共通零点なし)を追加、g_* を (PS-1)
  の weighted ratio として定義。

- v0.29.125(2026-09-03): R-T2COV2 R1(blocking 3)適用 — [R1-01] gate 判定
  に DENOMINATOR_CONTROL_MISSING を追加(現行 fl22_1_record-v1 は ρ
  threshold / source_in_core を持たない)、tag を集合に。[R1-02] rate_
  evidence-v1 に center_in_source・scale_bound を束縛。[R1-03] limit_
  realization-v1 に window_family・denominator_compat を追加。non-blocking:
  J⁹ の ℓ² norm 規約、D_n > 0 の pointwise 成立の出所、(OB-7) に
  fl22_1_record-v1.1 の見込みを追記。§4 同期。

- v0.29.124(2026-09-03): **§8.35 GC-5-T2c-ov-2 OVERFLOW-RATIO-BRIDGE 起草**
  (条件付き橋 + stop/go gate)— (OB-1) δ 相殺と比較不等式、(OB-2)
  denominator_control-v1((FL22-2) から供給可能)、(OB-3) Taylor–Cauchy
  評価と rate_evidence-v1、(OB-4) limit_realization-v1(現資産に無い)、
  (OB-5) gate 判定 = not_proven(RATE_MISSING ∧ LIMIT_REALIZATION_MISSING)、
  (OB-6) overflow_to_nogo-v1、(OB-7) stop/go の判断材料。

- v0.29.123(2026-09-03): **§8.34 GC-5-T2c-ov-1 OVERFLOW-SOURCE-SPEC 受理**
  (luna fixed-SHA `7788dca` R-T2COV1 R4、4R)— 受理記録・主張の範囲を
  追記、§4 の T2c-ov-1 行を accepted に。本文は不変。

- v0.29.122(2026-09-03): R-T2COV1 R3(blocking 1)適用 — [R3-01] t2cov_
  discharge-v1 に handoff record・candidate・lane の identity check を追加
  (別 lane の resolution 誤接続を型で排除)。

- v0.29.121(2026-09-03): R-T2COV1 R2(blocking 1)適用 — [R2-01] not_proven-
  v1.1(発生 node に (N8′) を追加)、to_not_proven の lane_node 明示表(L9 →
  (N8′)、L13/L20/L27 → (N8))、unresolved-v1.2 の入力を v1 | v1.1 に。
  non-blocking: t2cov_handoff.candidate の field path と親 record の
  同一性 check を明記。

- v0.29.120(2026-09-03): R-T2COV1 R1(blocking 5)適用 — [R1-01] 型排除の
  主張を「本 packet の producer(t2cov_discharge-v1)経由」に限定、(PS-9)/
  (RC-4) は不変。[R1-02] overflow_input-v1 を realized_input |
  countersequence_input の discriminated union に(candidate の identity
  binding)。[R1-03] origin_check を撤回、origin は constructor で分離。
  [R1-04] unresolved_head_overflow は source + candidate から構成(input
  全体を要求しない)。[R1-05] to_not_proven adapter、t2cov_discharge-v1 は
  unresolved-v1.2 のみを出力(nogo 分岐なし)。non-blocking: candidate の
  constructor(§8.21/§8.31)と構成箇所の区別、fl22_1_record-v1 の k ∈ ℕ・
  β_{n_k} < 1/k・identity binding。

- v0.29.119(2026-09-03): **§8.34 GC-5-T2c-ov-1 OVERFLOW-SOURCE-SPEC 起草** —
  (OV-0) 契約の読み、(OV-1) overflow_source-v1(realized_diagonal with
  origin_check | countersequence_lane)、(OV-2) overflow_input-v1、(OV-3)
  overflow_resolution-v1(detected は realized_diagonal 起源のみ型上可能、
  unresolved_head_overflow の 4 tag)、(OV-4) unresolved_tag-v1.2 /
  unresolved-v1.2 / t3_gate-v1.3 / t2cov_discharge-v1 と (RC2-6) 条件の
  充足不能の明記、(OV-5) fl22_1_record-v1、(OV-6) 出力契約。

- v0.29.118(2026-09-03): **consult #22(Sol)記録** — §8.33 追記(T2c-ov は
  no-go 検出器であって contradiction lane ではない、countersequence 起源
  overflow は COUNTERSEQUENCE_ORIGIN で終端、T2c-ov を -1/-2 に分割、
  ROUTE-PROD は (ii) 推奨、C0-COORD は今やる、最大リスク = scaled-overflow
  regime)。§4: T2c-ov 集約行 + T2c-ov-1/-2 行 + C0-COORD 候補行を追加、
  ROUTE-PROD 行に Sol 推奨を追記、T3b/T3c の再見積を併記。

- v0.29.117(2026-09-03): **§8.33 GC-5-T3a-6 ROUTE-CLOSE-v2 受理**(luna
  fixed-SHA `71f5415` R-T3A6 R4、4R)— 受理記録・主張の範囲を追記、§4 の
  T3a-6 行を accepted に(T3a 完了)。本文は不変。

- v0.29.116(2026-09-03): R-T3A6 R3(blocking 1)適用 — [R3-01] (RC2-5) の
  chart_stabilization-v1.1 と identity check(field 8)に base_context-v2.1.
  checked_same_metadata ref を必須入力として明示。

- v0.29.115(2026-09-03): R-T3A6 R2(blocking 2)適用 — [R2-01] (N2)-v2 の
  C0-INCONSISTENT の lane 割当を L23 に統一(L21-v2 との衝突解消)。[R2-02]
  base_context-v2.1(checked_same_metadata)/ route_context-v2.1 を versioned
  登録(§8.32 の v2 は不変)。non-blocking: 冒頭の「消滅」表現を訂正、
  L3/L15 廃番を表内に明記。

- v0.29.114(2026-09-03): R-T3A6 R1(blocking 4)適用 — [R1-01] L21-v2 を
  T-v2 ∪ U-v2(constructor 付き unresolved lane L22/L23/L24/L28)の補集合
  に。[R1-02] exact_drop_witness := prune | merge | both(merge-only の
  lower_rank_exact を L1-v2 に収容)。[R1-03] degeneracy_metadata-v1 は
  sequence-level の単一 object — (N1′) の鳩の巣を撤回し provenance 検証
  に、chart_stabilization-v1.1 の D 座標を撤回。[R1-04] LR-EXIT の表現を
  §4/§11 で「v2 lane 表で record を生成しない(tag union には残す)」に統一。

- v0.29.113(2026-09-03): **§8.33 GC-5-T3a-6 ROUTE-CLOSE-v2 起草** —
  (RC2-1) v2 node の排他・網羅((N1′) interior/boundary、c0_interior_
  consistency、(N5)-v2 の 3 値 flag と n5_none_dispatch-v2)、(RC2-2) lane
  表 v2(L1-v2 の checked_pair_identity-v2、L22–L28 新設、L23 interior
  vanishing の吸収、L21-v2 と「v2 lane 表で LR-EXIT record を生成しない」
  の根拠〔表現は v0.29.114 [R1-04] で統一〕)、(RC2-3) absorb_via_
  t3a0-v1.2 の逐語導出、(RC2-5) v2.1 identity 組立(restrict_deep_flat_
  refs-v1.1、chart_stabilization-v1.1)、(RC2-6)(RC2-7) route_closure-v2。

- v0.29.112(2026-09-03): **§8.32 GC-5-T3a-5 C0-BOUNDARY-ROUTE-SPEC 受理**
  (luna fixed-SHA `d632026` R-T3A5 R6、6R)— 受理記録・主張の範囲を追記、
  §4 の T3a-5 行を accepted に、T3a-6 行に route_closure-v2 / remez_ready-
  v1.2 / absorb_via_t3a0-v1.2 再証明 / (RC-5) v2.1 を明示(R6 non-blocking
  1)。本文は不変。

- v0.29.111(2026-09-03): R-T3A5 R5(blocking 2)適用 — [R5-01] 射影 adapter
  to_countersequence_v1_1 を撤回(v2 要素列から v1.1 への射影は total で
  ない)、checked_qr_consistency-v1.1 を (ii) → (ii′) 置換として v2 atlas
  上で定義、ptn22_countersequence-v1.2 の要素 atlas ref を v2 に、
  absorb_via_t3a0-v1.2 / route_closure-v2(T3a-6 producer)を登録。[R5-02]
  t3_gate-v1.2 に directly_absorbed 入力型と remez_ready-v1.2 の置換を追加。

- v0.29.110(2026-09-03): R-T3A5 R4(blocking 4)適用 — [R4-01] base_context-
  v2 の入力を ptn22_countersequence-v1.2 に、v1.1 consumer へは射影
  adapter to_countersequence_v1_1。[R4-02] unresolved-v1.1(tag field 昇格)
  と t3_gate-v1.2。[R4-03] boundary ∧ vanishing の経路を訂正(ROUTING-
  PENDING は (N5) を通る lane のみ; (N3) vanishing → (N4) 側は deep-flat
  lane に到達可能)。[R4-04] floor_certificate-v1.1 / t3c_handoff-v1.1、
  violation_sequence-v2.1 に床 ref の v1.1 置換を追加。

- v0.29.109(2026-09-03): R-T3A5 R3(blocking 2)適用 — [R3-01] interior の
  one_sided 欠落経路を訂正(one_sided_unrouted は interior でも構成可能 →
  (N2) present ∧ vanishing は C0-INCONSISTENT、present ∧ bounded は (N5) で
  ROUTING-PENDING; CTX-MISSING 経路の記述を撤回)。[R3-02] vanishing_chart_
  context-v2 の face_approach_witness ref を v2.1 に統一(adapter なし)。

- v0.29.108(2026-09-03): R-T3A5 R2(blocking 5)適用 — [R2-01] unresolved_
  tag-v1.1(ROUTING-PENDING / C0-INCONSISTENT を versioned 追加)。[R2-02]
  ROUTE-PROD の欠落が interior にも及ぶことを明記(one_sided_checked 構成
  不能 → CTX-MISSING〔経路は誤り — v0.29.109 [R3-01] で訂正〕、one_sided_
  route-v1.1 は ROUTE-PROD 充足後のみ)。
  [R2-03] n5_none_dispatch-v2(bounded ∧ boundary → deep-flat lane の型付き
  経路)。[R2-04] c0_interior_consistency を矛盾証明なしの fail-closed
  routing に降格(座標同一性の主張を撤回)。[R2-05] §4 の T3c 行を
  violation_sequence-v2.1 に、ROUTE-PROD 候補行を追加。

- v0.29.107(2026-09-03): R-T3A5 R1(blocking 4)適用 — [R1-01] checked_qr_
  consistency-v1.1((ii′) v2 exit tag の直接検査)と countersequence v1.2。
  [R1-02] one_sided_unrouted の pending 伝搬を撤回し (OS-0)(b) の fail-
  closed どおり unresolved(tag ROUTING-PENDING)、open obligation 候補
  ROUTE-PROD を記録。[R1-03] deep_flat_input-v1.1 の context 入力を v2
  union に置換、violation_sequence-v2.1 を登録して T3c への到達型を閉鎖
  ((RC-5) v2.1 版は T3a-6)。[R1-04] (N2)-v2 に c0_interior_consistency
  (interior ∧ vanishing_c0 を record 不整合として排除)を追加。

- v0.29.106(2026-09-03): **§8.32 GC-5-T3a-5 C0-BOUNDARY-ROUTE-SPEC 起草** —
  (RS2-0) route_context-v2(base/pre/bounded/vanishing の v2 化、config-
  level c₀ のみ、interior/boundary と bounded/vanishing の 2 軸)、(RS2-1)
  consumer 置換(face_approach_witness-v2.1、one_sided_route-v1.1、
  deep_flat_input/floor-v1.1 と bounded_boundary lane の deep-flat 合流、
  (N8′) interior 限定、violation_sequence-v2 の context ref)、(RS2-2)
  LR-EXIT の型上の消滅、(RS2-3) 出力契約。

- v0.29.105(2026-09-03): **GC-5-T2b-iii C0-BOUNDARY-CARRIER 受理記録** —
  luna fixed-SHA `b21b0fc`(R-T2BIII R3、3R)。§8.31 見出し・受理記録・§4
  行を accepted に更新。次: T3a-5 C0-BOUNDARY-ROUTE-SPEC 起草。

- v0.29.104(2026-09-03): R-T2BIII R2(blocking 2)適用 — [R2-01] to_carrier_
  v1 に checked_same_provenance の前提条件と破棄を明記。[R2-02] head_
  outcome-v1.1 を good_witness-v1.1 / head_overflow_candidate-v1.1 の両
  branch の frame_input ref 置換として定義((HA-4) の overflow branch も
  boundary で構成可能に)。

- v0.29.103(2026-09-03): R-T2BIII R1(blocking 4)適用 — [R1-01] to_carrier_
  v1 を field 単位の射影として明示(frame_input の atlas 入力の v1 化・
  floor_checked の payload・破棄 field)。[R1-02] boundary の one_sided を
  一致検証なしの別 constructor one_sided_unrouted(routing_consistency =
  pending)に、none も正値 evidence のみに(v1 への射影時に不在検証 ref を
  追加要求)。[R1-03] T3a-2/T3a-3 の消費域は v1/interior と訂正、boundary
  用に geometric_view / carrier_geometric-v1 を登録(re-registration は
  T3a-5 義務)。[R1-04] boundary の HEAD9 主張を撤回し head_outcome-v1.1
  (frame_input-v2.3 ref)を versioned 登録。

- v0.29.102(2026-09-03): **§8.31 GC-5-T2b-iii C0-BOUNDARY-CARRIER 起草** —
  (BC-0) 入力型、(BC-1) frame_input-v2.3(boundary 拡張 — (AD22-2) は係数
  非依存)、(BC-2) 幾何 Gram 床 λ_χ((OS-3a) の reading の producer 化)、
  (BC-3) strong 極限と vanish_flag(c₀ 非依存)、(BC-4) interior 床は
  (CC-3)(CC-4) の identity、(BC-5) raw 再主張系、(BC-6) carrier_witness-v2
  と to_carrier_v1・consumer 表。

- v0.29.101(2026-09-03): **GC-5-T2a-rd ATLAS-EXACT-EXIT 受理記録** — luna
  fixed-SHA `62c150f`(R-T2ARD R9、9R)。§8.30 見出し・受理記録・§4 行を
  accepted に更新。次: T2b-iii C0-BOUNDARY-CARRIER 起草。

- v0.29.100(2026-09-03): R-T2ARD R8(blocking 5)適用 — [R8-01] R7 版の
  coef_vector-v1 producer(t3_witness の原子係数からの再構成)を撤回し、
  T2a 契約の versioned 拡張 atlas_witness-v1.1((AT-2) 内部の係数 vector と
  係数退化 flag の露出 — 既存構成の参照のみ)を登録、v2 は identity ref で
  消費。[R8-02] 代表原子不変性は v1 内部定義に属し v2 は依存を生まないと
  明記。[R8-03][R8-04] 二重 flag(metadata.flag / v1_flag_ref)を撤回し
  単一 flag に、interior / boundary / boundary_flag の定義を一本化。
  [R8-05] (AE-4) の flag 記述と §4 行を同期。

- v0.29.99(2026-09-03): R-T2ARD R7(blocking 2)適用 — [R7-01] view の D
  記述から c̄̂ を除去し metadata の D(coef_vector-v1 上)へ束縛。[R7-02]
  v1 契約が係数 vector object を持たないため identity ref を撤回し、
  coef_vector-v1(t3_witness の原子係数 + step0 の γ 規約で構成、原子
  level、単位球正規化)を v2 の producer として定義、v1 flag は v1_flag_ref
  として別 field で参照(一致は主張しない)、interior chart を両 flag =
  false で保守的に定義(legacy consumer の定義域 ⊆ (CC-3) の定義域)。

- v0.29.98(2026-09-03): R-T2ARD R6(blocking 4)適用 — [R6-01] 行 1″ の
  boundary_record への記録を撤回し D は top-level metadata を参照。
  [R6-02] boundary_record-v1 から c̄̂・D の再定義を除去(参照 + 派生 field
  のみ、正本は degeneracy_metadata-v1 一箇所)。[R6-03] 空 support の
  排除を t3_witness の active_children_nonzero と (AT-2) の単位球不変条件で
  束縛。[R6-04] D・flag の座標を (AT-2) 第 1 項目の係数 vector object その
  ものに固定(terminal_ledger の c̄_k は rank 判定専用)— flag と D の座標
  不一致を解消。§4 行の「全 variant 構成可能」を条件付き表現に訂正。

- v0.29.97(2026-09-03): R-T2ARD R5(blocking 1)適用 — [R5-01] 係数退化
  flag と退化類集合 D を全 variant 共通の top-level field degeneracy_
  metadata-v1 に移し(boundary_record-v1 はその参照 + chart 固有 field)、
  to_v1_metadata の全 variant で view が構成可能に(R5 反例 exact_qr(D≠∅)
  を含む)。

- v0.29.96(2026-09-03): R-T2ARD R4(blocking 2)適用 — [R4-01] §8.17 (AT-0)
  cross-child 相殺値の γ 符号誤記(c_a + c_b e^{γ_ab} → c_a + c_b e^{−γ_ab})
  を reviewer 指示の annotation で訂正(exact-QR 判定の定義は不変)。
  [R4-02] to_v1_metadata の出力型を flag 付き metadata view
  atlas_view_flagged-v1(v1 witness + 安定化済み flag + D)として宣言し、
  読みの排他・全域を命題 P(flag が行 1 を発火させるか)の真偽で固定。

- v0.29.95(2026-09-03): R-T2ARD R3(blocking 2)適用 — [R3-01] exact_qr の
  v1 対応を読み別に記述し、to_v1_rejudge / to_v1_metadata の 2 adapter を
  登録(metadata 読みでは像なし case は無い)、frame_input-v2.2(atlas 入力
  を v2.chart(interior) に束縛)で legacy consumer(T2b/T2c/(CC-*))の
  定義域を両読みで v2.interior に固定。[R3-02] §8.17 (AT-0) の γ の向きの
  誤記(c_b e^{γ_ab} → c_b e^{−γ_ab})を reviewer 指示の annotation で訂正
  し、terminal_ledger-v1 の合算値に符号規約 γ_{a,a₀} := q_a − q_{a₀} を
  明記(checked_exact の provenance は演算定義で照合)。

- v0.29.94(2026-09-03): R-T2ARD R2(blocking 3)適用 — [B01] boundary_record
  の係数座標を atlas 自身の c̄̂(step0_record のみから構成)に変更し、ĉ
  座標との identity 要求を撤回(boundary chart には T2b-0 が無く生成不能)。
  [B02] v1 行 1 の rejudge 読みを唯一の読みとせず、両読み(rejudge /
  metadata)で v1 対応を条件付きに記述、consumer 保存は (CC-3) の明示的
  flag = false 定義域により読みに依らないと明記。[B03] terminal_ledger を
  ≃ 分割の canonical 構成に置換(反復・停止性の検証不要)、D の index を
  (AT) 対角安定化部分列に固定。

- v0.29.93(2026-09-03): R-T2ARD R1(blocking 3)適用 — [R1-01] v1 行 1 の
  読み(係数退化 flag は再判定経由で行 1 に落ちる)を明示し、v1.lower_rank
  の v2 像を三分割(lower_rank_exact / exact_qr(D≠∅) / boundary chart)、
  v1.exact_qr = v2.exact_qr(D=∅) に訂正、to_v1 の像なし case を拡張。
  [R1-02] terminal_ledger-v1(最終段射影)を定義し、exact merge(合算値
  非零だが類数減)と exact prune(exact 0)の両方を lower_rank_exact の源に
  (§4 の「exact 0」表記を訂正)。[R1-03] boundary_record-v1 の D を
  c0_witness-v1 の ĉ 座標に束縛(scalar_absorption_table の identity ref
  必須、raw/transformed の列一様比較は非主張)。

- v0.29.92(2026-09-03): **§8.30 GC-5-T2a-rd ATLAS-EXACT-EXIT 起草** —
  (AE-0) 要素ごとの exact rank drop(exact_drop_evidence-v1)、(AE-1)
  atlas_witness-v2(lower_rank_exact | exact_qr | chart(label, boundary_
  record-v1))、(AE-2) 決定 list v2(行 1 を 1′ exact / 1″ boundary に
  分割、他行不変)、(AE-3) 被覆完備性(v1 逐語 + 鳩の巣)、(AE-4) v1 対応
  (v1.chart ≅ v2.interior — (CC-3) 等の消費は object 同一性で保存、boundary
  chart は v1 に像なし)、(AE-5) 出力契約。

- v0.29.91(2026-09-03): **Sol consult #21 記録**(§8.29 追記)— LR-EXIT の
  契約不一致(安定化列 vs 要素粒度)と要素ごと exact-exit 読みの採択、
  §4 に T2a-rd ATLAS-EXACT-EXIT / T2b-iii C0-BOUNDARY-CARRIER / T3a-5
  C0-BOUNDARY-ROUTE-SPEC / T3a-6 ROUTE-CLOSE-v2 を登録(計 11–20R)、後続
  順序 T2c-ov → T3b → T3c。

- v0.29.90(2026-09-03): **GC-5-T3a-4 ROUTE-CLOSE 受理記録** — luna
  fixed-SHA `104105e`(R-T3A4 R6、6R)。§8.29 見出し・受理記録・§4 T3a-4 行
  を accepted に更新(LR-EXIT を open として明記)。次: Sol consult #21
  (LR-EXIT の設計)→ T3b / T3c / T2c-ov の順序決定。

- v0.29.89(2026-09-03): R-T3A4 R5(blocking 2)適用 — [R5-01] §4 T3a-4 行を
  v1.1(8 constructor)・exact 限定の吸収に同期、(RC-2) の stale 表現
  「v1 の remez_ready」を訂正。[R5-02] one-component の除外を「要素ごとに
  exact(型で排除)」と「極限でのみ one-component(LR-EXIT — R5 例)」に
  分離し、後者を L1 の対象外・本 packet 非主張と明記。

- v0.29.88(2026-09-03): R-T3A4 R4(blocking 4)適用 — [R4-01] §8.29 内の
  gate 参照を t3_gate-v1.1 に統一。[R4-02] t3c_handoff(床供給済み・T3c
  前の作業状態)を v1.1 の 8 番目 constructor として追加し L8/L12/L19 の
  terminal に、remez_ready は T3c 完了後のみ構成(route_closure との
  相互参照を解消)。[R4-03] exact one-component の除外根拠を (PS-3)
  active_children_nonzero に置換(i* ∈ {1,2} 両側)。[R4-04]
  checked_pair_identity の結論を typed 連鎖(pair 同一 ⟹ g(pair) 同一 ⟹
  関数同一)に。

- v0.29.87(2026-09-03): R-T3A4 R3(blocking 7)適用 — [R3-01] absorb_via_
  t3a0-v1.1 を v1 の identity_adapter の置換として定義し t3_gate-v1.1
  (directly_absorbed 入力型の置換)を登録。[R3-02][R3-03] exit_face origin
  に (LF-6) 比較は供給されないため L1b/L1c を廃番、非 exact の lower-rank
  exit は L21(LR-EXIT)。[R3-04] trivial_one_component を L1 の対象外に
  (exact one-component は g_n 未定義で countersequence 要素になれない)、
  D_n を (RS-1) の divisor_record と定義。[R3-05] LR-DEEP を LR-EXIT に改名
  し、c₀ の粒度(要素 vs 安定化列)を分離した記述に(主張なし・Sol consult
  対象)。[R3-06] checked_qr_consistency を直接検証 (i)(ii)(iii) に(導出
  なし)。[R3-07] L21 を通常 terminal 集合 T の補集合として定義し、旧
  instance を診断 tag に降格(L3/L15 廃番)。

- v0.29.86(2026-09-03): R-T3A4 R2(blocking 3)適用 — [R2-01] lower-rank
  lane の「同一 reduced pair」仮定を撤回(§8.24 の not_parent_reuse — 親
  pair と face pair は一般に別 object)、g_identity := exact(checked_pair_
  identity — 係数 exact 0 の rank drop)| compared(alpha_proven — (LF-6))
  に分岐、L1 を L1a/L1b/L1c に分割し、beta_routed / order_drop の lower-rank
  exit は unresolved(open obligation 候補 LR-DEEP を scope に記録)。
  [R2-02] L21 を残差 lane(L1a–L20 の補集合)として定義し L1c/L3/L15 を
  その instance に(排他性の回復)。[R2-03] checked_qr_consistency
  (GCRouteRecord-v4 の JF₉ flag と atlas exit の qr_global_witness の同一
  オブジェクト性による constructor 排他)を v1.1 の必須 field に。

- v0.29.85(2026-09-03): R-T3A4 R1(blocking 7)適用 — [R1-01] (N4) から
  order_drop を除去(§8.25 の order_drop は bounded_below 枝の constructor
  で (N3) の帰結と同一物)、R1 版 lane 13 撤回。[R1-02] lane 表を根から
  terminal まで省略なしの L1–L21 に書き直し、(N8)/(N8′) を lane で区別。
  [R1-03] ptn22_countersequence-v1.1(jf9_branch_ref = v ≢ 0)を消費型に
  (RC-0′)、exact_qr lane は v1.1 で空。[R1-04] window_identity-v1 を
  absorb_via_t3a0-v1.1 の field として定義(dilation・sup-norm 不変・g 同一
  性)、(RC-3) をその上で書き直し。[R1-05] (N4) の evidence 不足を
  not_proven → unresolved に(nogo は反例 ref 持ちのみ)。[R1-06] (RC-5)
  を (RS-3) deep_flat variant の全 field(carrier_witness-v1・完全
  head_outcome-v1 込み)の一対一列挙に。[R1-07] (N7) を 4 field 全検査
  (failed_fields 全列挙・unchecked 空)に。

- v0.29.84(2026-09-03): **§8.29 GC-5-T3a-4 ROUTE-CLOSE 起草** — (RC-0)
  部分列規約、(RC-1) 各 node の排他・網羅(liminf 二分・closed-world・
  鳩の巣)、(RC-2) 16 lane の terminal 表、(RC-3) directly_absorbed の
  違反度矛盾((LF-4)/(LF-6)/(OS-2) の消費 — R_n ŝ_n⁹ ≤ C_r/16 等)、
  (RC-4) nogo_to_detected-v1(realized family 必須・不能なら unresolved)、
  (RC-5) deep_flat variant の identity 組立、(RC-6) 条件付き閉包
  statement、(RC-7) route_closure-v1。

- v0.29.83(2026-09-03): **GC-5-T3a-3 DEEP-FLAT-HEAD 受理記録** — luna
  fixed-SHA `6b7133c`(R-T3A3 R9、9R)。§8.28 見出し・受理記録・§4 T3a-3 行
  を accepted に更新。次: T3a-4 ROUTE-CLOSE 起草。

- v0.29.82(2026-09-03): R-T3A3 R8(blocking 1)適用 — [R8-01] 再構成規則を
  拡大族 F⁺ = F ∪ {singleton 葉} の上で定義(children が葉を復元できない
  R8 反例 T1/T2 を解消)、等式は F 上で不変。

- v0.29.81(2026-09-03): R-T3A3 R7(blocking 1)適用 — [R7-01] forget_scale
  の source-type 不変条件 (i) ≥ 2 子 (ii) 分割 (iii) 非 singleton (iv)
  laminar (v) shape 一致を消費側検証(fail-closed)として明記、(i)(ii) から
  葉集合 → node の単射性を導いて well-definedness を閉鎖、集合族からの
  parent/children/shape 再構成規則を追加、(AT-1)/(AT-4) 側の不変条件
  未明記を上流観察として scope に記録。

- v0.29.80(2026-09-03): R-T3A3 R6(blocking 1)適用 — [R6-01]
  rooted_cluster_topology-v1 を typed projection として定義(source =
  (AT-4) の cluster tree field、forget_scale で node を子孫葉 label 集合に
  置換、shape ∈ §6.1 T1–T5、等式 = nested 集合族の等しさ、有限 ≤ 120)。

- v0.29.79(2026-09-03): R-T3A3 R5(blocking 1)適用 — [R5-01] 安定化対象の
  tree を (AT-4) の scale 値付き cluster tree field から node scale 値を
  落とした rooted_cluster_topology-v1(有限)に置換(R5 反例 q₁₂ = 1/n)。
  最細 cluster の識別に scale 値は要るが pivot_leaf を直接安定化するため
  不要と明記。

- v0.29.78(2026-09-03): R-T3A3 R4(blocking 2)適用 — [R4-01] 安定化直積
  を typed object のみに再構成(chart_label・sublabel・χ・label 割当・(AT-1)
  rooted cluster tree・pivot_leaf)、R3 版の permutation / 二分木 scale tree
  型(typed field でない)を撤回、strong_section evidence を common_gauge_
  record-v1.1 の sequence-level identity(θ 列全体の検証 ref)+ 制限として
  明記。[R4-02] rooted cluster tree は (AT-1) の多分岐 topology を採用、
  node_scale_bridge は本 packet 非消費と明記し、(AD22-2) 代表葉対規約の
  多分岐 node 未定義を上流観察として scope に記録(obligation 登録は
  消費者出現時に orange 判断)。

- v0.29.77(2026-09-03): R-T3A3 R3(blocking 1)適用 — [R3-01] pivot_leaf・
  permutation・scale tree 型(代表葉対込み)を (DF-0′) の安定化直積に追加
  (「chart_label と label 割当から自動一定」を撤回 — R3 の最細 cluster
  交代反例)、gauge identity と存在(鳩の巣)の記述を同期。

- v0.29.76(2026-09-03): R-T3A3 R2(blocking 3)適用 — [R2-01] (DF-0′) の
  安定化対象を atlas chart_label・sublabel・χ・原子 label 割当の有限直積
  に拡張し、pivot_leaf/permutation は決定的規約で自動一定、section_id・
  U_n・strong section は carrier_witness-v1 経由の frame_input-v2.1 record
  の identity + 制限(再証明なし)、d₀ は (CC-3) の global ref と明記。
  [R2-02] (DF-0″) restrict_deep_flat_refs adapter を新設(fixed_geometry_
  witness・head_outcome-v1 完全 constructor・raw defect 系 ref・carrier_
  witness・chart_context を同一 stabilized selector に制限)、(DF-6) の
  出力 field に identity ref を追加し、violation_sequence-v2.deep_flat の
  同一 selector・同一 provenance 束縛を本 packet で完了(T3a-4 は identity
  検証のみ)。[R2-03] §4 依存欄を本文の直接依存((AD22-*)、(CC-2)(CC-3)
  (CC-7)、(N7)(N8)(RS-3)、atlas_witness-v1)まで列挙。

- v0.29.75(2026-09-03): R-T3A3 R1(blocking 3)適用 — [R1-01] (OS-3a) の
  適用条件を lane 非依存と明示((DF-3a) 新設、§8.27 (OS-3a) に annotation)。
  [R1-02] chart_stabilization-v1(有限 chart 型の鳩の巣による stabilized
  selector、frame identity ref、provenance 再検証)を (DF-0′) として登録し、
  (DF-6) の field に追加。[R1-03] (DF-4) を (FL22-4) の逐語ではなく
  one_sided 込みの独立補題として登録(field 契約を明記)、§4 依存欄を同期。

- v0.29.74(2026-09-03): **§8.28 GC-5-T3a-3 DEEP-FLAT-HEAD 起草** — (DF-0)
  入力型(vanish_flag 非要求)、(DF-1) exact-norm HEAD9 adapter((CC-6a)
  逐語・overflow handoff)、(DF-2) σ_df := ε の eventual 床、(DF-3) m_df
  carrier 床((FL22-2) 逐語 + (OS-3a) の c₀ 非依存 raw strong 極限 —
  one_sided 許容)、(DF-4) ν ≤ 9(defect-order 形、min_i で one_sided
  許容)、(DF-5) 連鎖記録、(DF-6) deep_flat_floor-v1 の全 field 構成。

- v0.29.73(2026-09-03): **GC-5-T3a-2 ONE-SIDED-INNER 受理記録** — luna
  fixed-SHA `61a14c1`(R-T3A2 R8、8R)。§8.27 見出し・受理記録・§4 T3a-2 行
  を accepted に更新。次: T3a-3 DEEP-FLAT-HEAD 起草。

- v0.29.72(2026-09-03): R-T3A2 R7(blocking 2)適用 — [R7-01] (OS-3) に
  side 記法の対応を明記((CC-7) の射影 side [1:0]/[0:1] ↦ vanish(side) ∈
  {2, 1}、surv := 3 − vanish、整数 side は略記)。[R7-02] (OS-4)
  inner_window_record-v1 の成分添字を vanish/surv 経由に一般化(side = 2
  ハードコードを除去、両 side を単一 constructor で扱う)、side field を
  (CC-7) 記法に、comparability evidence を D < e 表記に統一。

- v0.29.71(2026-09-03): R-T3A2 R6(blocking 2)適用 — [R6-01] §8.26
  route_context-v1 を段階型に分離(chart_context_pre((N1) 出力・(N2) 入力)
  → bounded_chart_context | vanishing_chart_context((N2) 出力、後者のみ
  face_approach_witness-v2 を持つ))、R5 の face_slot 版の構成循環を解消、
  (N1)/(N2) の入出力 context を明記。[R6-02] §8.27 (OS-3) を side = 2 で
  述べ side = 1 は添字交換で逐語(仮定・結論が交換対称)、record の side
  field で生存成分 = 3 − side。

- v0.29.70(2026-09-03): R-T3A2 R5(blocking 1)適用 — [R5-01] §8.26
  route_context-v1.chart_context の face_approach_witness-v2 ref を
  `face_slot := face_approach_witness-v2 ref(vanishing_c0 lane)| not_needed
  (bounded_c0 evidence ref)` の型付き union に reviewer 指示の in-place
  訂正((N2) 判定との一致を fail-closed で要求)。bounded_c0 lane の
  (N5)/(N7′)/(N8′) が型上到達可能に。

- v0.29.69(2026-09-03): R-T3A2 R4(blocking 3)適用 — [R4-01] §8.26 (N5)
  none の routing を lane 別に(bounded_c0 → (N7′)/(N8′) T2c 床、
  order_drop → (N7)/(N8) deep-flat 床 — c₀ → 0 列を固定 c₀ 床へ送らない)
  reviewer 指示の in-place 訂正。[R4-02] 未定義だった (N8′) を fixed-chart
  lane の HEAD9 outcome として定義追加((N8) と同一 object、床の種類のみ
  異なる、lane 不一致は fail-closed)。[R4-03] restrict_carrier_witness
  (carrier_witness-v1, cs_selector-v1) adapter を登録((RS-3) の
  restrict_to_selector と同形)、(N5) は両 lane でその出力を消費。§8.27
  (OS-0)(b) を同期。

- v0.29.68(2026-09-03): R-T3A2 R3(blocking 1)適用 — [R3-01] §8.26 (N3)
  bounded_below/order_drop の接続先を「(N6) 直結」から「(N5) carrier
  vanish_flag 経由」へ reviewer 指示の in-place 配管訂正(audit marker)、
  (N5) の入力 lane を 2 本(bounded_c0 / order_drop)と明記、consult #20
  記録に annotation、§8.27 (OS-0)(b) の経路記述を (N3)→(N5)→(N6) に同期。

- v0.29.67(2026-09-03): R-T3A2 R2(blocking 3)適用 — [R2-01] (OS-0)(b) の
  「係数 → 0 ⟹ ‖B̂₂‖ → 0」導出を撤回(ρ_n に下界なし — 反例 B̃₁ = 1 −
  e^{τz}、B̃₂ = τ(e^{q₃}+e^{q₄}))、order_drop → one_sided は (N5)
  carrier_witness-v1 の消費に変更、one_sided_evidence の第 1 field を
  carrier_witness ref に。[R2-02] S_n/W_n を window_contract の S/W のみで
  定義し、(F2²-3) の J_k・zf_witness の S_zf との同一視を撤回(長さ ρ vs
  ρ/13 の矛盾)、(OS-2) は (F2²-3)(a) の証明の逐語再利用(窓長非依存)、
  零点自由性は不消費。[R2-03] §8.3 (F2²-2) の「有理型関数として除去可能」
  に reviewer 指示の in-place 訂正マーカー(ℂP¹ 写像の連続延長へ読替)、
  (OS-1)/(OS-3) の pointwise 不等式を共通零点で非厳密形に。

- v0.29.66(2026-09-03): R-T3A2 R1(blocking 4)適用 — [R1-01] 境界規約を
  D := max(|H|, 1/|H|) で block_dominant: D ≥ e / inner_window: D < e に
  排他化し、§8.3 (F2²-3)(b)・§8.26 (N6)・consult #20 記録に reviewer 指示の
  audit-marked annotation で同期。[R1-02] §8.3 (F2²-2) に「延長は ℂP¹ 写像
  [B₁:B₂] でありスカラー商ではない」の annotation、(OS-1) で D を ℂP¹ 上
  [1, ∞] 値で定義し H = 0, ∞ と jet 値を統一。[R1-03] S_n を window_
  contract の閉区間に固定し、zf_witness の半開区間との closure 同一・
  右端点の (ZF-3) collar 保証・F2 の I_k/J_k 対応を明記。[R1-04] (OS-3a) を
  正規化明示(ρ_n、C_n = U_nB̂_n)の上で「成分 Gram 床 λ_χ は frame 幾何
  のみに依存し c₀ 非依存 ⟹ 正規化後 frame 係数は λ_χ^{−1/2} で有界 ⟹
  raw strong 極限」に書き直し(係数球有界性からの導出を撤回)。

- v0.29.65(2026-09-03): **§8.27 GC-5-T3a-2 ONE-SIDED-INNER 起草** — (OS-0)
  到達性注記と order_drop → one_sided evidence(atlas 一致検証は
  fail-closed)、(OS-1) S 上の exact 二分法、(OS-2) block_dominant の吸収
  ((F2²-3)(a) + 正規化違反度 → ∞ との 1 行矛盾)、(OS-3a) Gram 床なしの
  成分 raw strong 極限補題(frame 係数の有界性)、(OS-3) inner_window
  局在補題(s_n → 0、中心 → 生存成分の零点、一致定理)、(OS-4)
  inner_window_record-v1 と t3b_handoff、(OS-5) 出力契約。

- v0.29.64(2026-09-03): **GC-5-T3a-1 PTN22-ROUTE-SPEC accepted**(R-T3A1
  R6、受理 SHA `6557d6b`、全 6 ラウンド — 全て型配管: route_context /
  cs_selector adapter、absorb_via_t3a0 消費条件、(CC-6a) identity、
  deep_flat_floor-v1、fail-closed gate、violation_sequence-v2 union と
  field 対応表、not_proven-v1)。次: T3a-2 ONE-SIDED-INNER(§8.27)。

- v0.29.63(2026-09-03): R-T3A1 R5(blocking 1)適用 — [R5-01]
  violation_sequence-v2 の deep_flat / scale variant に chart_context ref
  (直接供給 field の実体: θ 列・atlas witness 列・carrier_witness-v1・
  head_outcome-v1)と raw_restatement 検証 ref(carrier_witness-v1 の (CC-6)
  flag — scale_floor-v1.proven には無いため variant 側で束縛)を明示し、
  checked_same_provenance の対象を chart_context 全 ref に拡張。

- v0.29.62(2026-09-03): R-T3A1 R4(blocking 2)適用 — [R4-01] 「3 variant が
  同一 field を供給」の主張を撤回し、violation_sequence-v1 の必須 field
  全列挙に対する deep_flat / scale の field 単位対応表(直接供給 / 置換 /
  adapter 義務 — head_to_sigma・scale_chain_adapter は T3b 義務)に置換、
  not_proven-v1(不足 field 列挙・発生 node・selector・lane)を定義して
  unresolved に束縛。[R4-02] §4 T3c 行を violation_sequence-v2 の各 variant
  実行に同期。

- v0.29.61(2026-09-03): R-T3A1 R3(blocking 2 + 軽微 1)適用 — [R3-01]
  消費型を violation_sequence-v2 := fixed_chart(v1)| deep_flat | scale の
  versioned union として登録(§8.23 本文不変更)、各 variant が列-矛盾
  schema に必要な同一 field を供給することを明示し schema 実行は T3c
  義務、変換不能時は unresolved で fail-closed、floor_certificate の 3
  variant と一対一。[R3-02] (N1) lower-rank の nogo に (N4) と同じ
  反例 → detected 変換 adapter(T3a-4 義務、不能なら unresolved)。軽微:
  (RS-3) 見出しの marker 更新。

- v0.29.60(2026-09-03): R-T3A1 R2(blocking 4 + 軽微 1)適用 — [R2-01]
  route_context-v1 を base_context | chart_context の段階型に分離
  (lower-rank / exact-QR 枝は chart 専用 witness を要求しない)。[R2-02]
  (N4) に face_approach の nogo → t3_gate.nogo 写像を追加(反例 → detected
  変換は T3a-4 義務)。[R2-03] deep_flat_floor-v1 に M_C・ν ≤ 9・両側
  eventual chain・raw_restatement を追加し floored と field 一対一に、
  certificate_adapter で量化域(chart 一様 vs 選択部分列)を明示し
  consumer interface を selected_sequence 形に統一。[R2-04] consult #20
  記録の gate 行に「正本は (RS-3)」の annotation(記録本文は不変)。
  軽微: c0_witness-v2 の定義箇所参照を §8.25 に訂正。

- v0.29.59(2026-09-03): R-T3A1 R1(blocking 7)適用 — [R1-01][R1-05]
  ptn22_countersequence-v1 に raw/reduced pair・g_n 定義・L_{C,n} を束縛、
  独立型 cs_selector-v1 と route_context-v1(上流 witness の同一列
  adapter)を登録。[R1-02] (N1)/(N4) の不等式主張を absorb_via_t3a0-v1
  (identity_adapter + 矛盾導出は T3a-4 義務)の消費条件登録に置換。
  [R1-03] (N8) を (CC-6a) の f_n^{raw} と同一 object に是正し必須 field
  (N_n ≢ 0・ζ_n・raw_restatement・provenance)を追加。[R1-04]
  deep_flat_floor-v1 を定義、remez_ready に T3c 完了・route closure・C₂₂・
  checked_clear を必須化、t2cov_handoff / t3b_handoff constructor を追加。
  [R1-05] RS-6 参照を RS-3 に修正、終端集合を gate の 7 constructor に統一。
  [R1-06] c0_dichotomy-v1(selector・下界 evidence・排他)を型化。[R1-07]
  §4 集約行に子行 4 つを blocking dependency として列挙、T3a-1 依存に
  §8.17/§8.21/§8.22 を追加。

- v0.29.58(2026-09-03): **§8.26 GC-5-T3a-1 PTN22-ROUTE-SPEC 起草**(登録
  のみ)— (RS-1) ptn22_countersequence-v1(floor 非依存)と violation_
  sequence-v1 への adapter、(RS-2) 決定 list (N1)–(N8)(atlas outcome →
  c₀ 二択 → ratio_branch / carrier flag → one_sided_route / fixed_geometry
  / HEAD9 exact-norm lane)、(RS-3) floor_certificate-v1 と t3_gate-v1、
  (RS-4) PS-9 写像(unresolved は object 未生成状態)、(RS-5) 排他・網羅は
  T3a-4 義務として登録。

- v0.29.57(2026-09-03): **consult #20(Sol、T3a 骨格裁定)記録**(§8.25
  追記)— one_sided ⇒ c₀→0 吸収補題を CONF 反例で撤回(#19 追記の推論を
  annotation、CC-3/CC-7 は不変)、one_sided_route(block_dominant |
  inner_window → T3b)、deep-flat は HEAD9 exact norm 正規化を消費、
  ptn22_countersequence-v1 を violation_sequence-v1 の前に置く、t3_gate /
  floor_certificate の共通 interface、T3a を 4 分割(§4 台帳 4 行追加、
  計 14–24R)。

- v0.29.56(2026-09-03): **GC-5-T3a0 PTN-LOWER-FACE accepted**(R-T3A0 R8、
  受理 SHA `ca11257`、全 8 ラウンド: R1–R2 数学的再構成(単位 cell dilation
  座標・moving-center TN-3 系・単一原子直接定義・raw 箱前提・chordal
  Lipschitz 二側比較)、R3–R7 型配管(synthetic_face / face_hypotheses /
  relabel_witness / ratio_branch / v2 型群 / AT-0 ledger 追記))。PTN_r
  (two_children、ν_r = 5、C_r は c₀ 非依存、(L_C/s)⁵ 形)が確立、face_approach
  は (α) C_face = 3 / (β) face_deep_flat routing / order_drop の三分岐。
  次: GC-5-T3a PTN22-ROUTE(c₀ → 0 枝 = face_deep_flat の消費、one_sided ⇒
  c₀ → 0 吸収補題、排他的 routing、T3 入口 gate)。claim 水準は不変。

- v0.29.55(2026-09-03): R-T3A0 R7(blocking 1 + 軽微 1)適用 — [R7-01]
  reviewer 指示により §8.17 (AT-0) の step0_record 出力型に in-place 追記
  (audit marker、前例 [R-T2BII R1-02][R-T2C R7-01]): 合算係数 field は
  全類 ledger(prune 済み類も合算値 0 entry として保持)で、active 類集合と
  分離 — prune_record-v1 / lower_rank_record-v1 の導出元を正本側で保証。
  §8.25 synthetic 側の参照を同追記に向けた。軽微: lower_face_input-v2 の
  face_hypotheses-v1 表記統一。

- v0.29.54(2026-09-03): R-T3A0 R6(blocking 4)適用 — [R6-01]
  synthetic_step0 に全類の合算係数 ledger(消去類は 0 と親元値 ref を
  保持)を導入し、prune_record-v1 の射影が ledger から pruned_classes と
  zero evidence を型付きに読めるように。[R6-02] face label を AT-0/AT-2 の
  順序付き再適用(rank ≤ 3 ⟹ 常に lower-rank exit label)に修正、exact-QR
  flag / qr_global_witness の生成を撤回(1+1 の exact 相殺は F̃ ≡ 0 自明枝)。
  [R6-03] lower_face_input-v2 の field 置換(origin・rank_r_config-v2・
  window_contract_r-v2・face_approach_witness-v2)を明示。[R6-04] 比較
  statement を v2 の versioned replacement(部分列三分岐 — v1 limsup 形は
  α 全域の場合の系)と明示し、出力契約と一致させた。

- v0.29.53(2026-09-03): R-T3A0 R5(blocking 4)適用 — [R5-01]
  synthetic_step0 を AT-0 全 field の意味的再生成規則(所属写像 cls・原子/
  類の除去・生存 edge の係数 witness/相殺 flag 継承・face label 規則の
  再適用・exact-QR flag → F̃ ≡ 0 自明枝)で規定。[R5-02] rank_r_config-v2 を
  明示定義し stratum_record_r を生存構造条件付き field に(one_component
  で not_needed を合法化 — versioned)。[R5-03] relabel_witness に
  selector_transport(k_min/mate/drop_set/origin/rank config は再導出せず
  transport、checked_selector_valid)を追加し、可換性検証対象に
  synthetic_step0・rank_r_config-v2・origin を追加。[R5-04] 非 exit rank-4
  では mate が必ず存在することを型で明記(none 枝除去)、比較契約を
  「任意の部分列のさらなる部分列上でちょうど一つ」+ subsequence_transport
  (違反度・c0_seq_ref の制限)で T3c schema に束縛。

- v0.29.52(2026-09-03): R-T3A0 R4(blocking 5 + nonblocking 1)適用 —
  [R4-01] synthetic_records を drop_set 依存にし、one_component では
  stratum_record_r := not_needed(one_component)。[R4-02] step0_record_syn を
  constructor synthetic_step0 で生成する正式な step0_record(係数 0 置換・
  M 再計算・型検証)とし、prune_record-v1 は既存射影 derived_from_step0 で
  接続(親の exact cancellation ではない旨明記)。[R4-03] relabel_witness
  の π 適用対象に box_fit・rescale_record・drop_set・synthetic_records・
  face_hypotheses・face_approach を追加し checked_relabel_commutes を導入。
  [R4-04] 分母を 𝔇 := max(|B₁|,|B₂|) と別記号化し「点ごとに > 0、一様下界
  非主張、係数比は κ_B で相殺」に修正。[R4-05] dominant_ratio を
  ratio_branch := vanishing | bounded_below(部分列 selector・provenance
  再検証付き)に置換。nonblocking: lower_face_input-v2 の定義文を「AT-2 exit
  witness は origin に置換」で統一。

- v0.29.51(2026-09-03): R-T3A0 R3(blocking 5)適用 — [R3-01] v1 → v2 で
  AT-2 exit witness field を origin に置換(保持ではない)と明示し、
  synthetic_face に synthetic_records(step0_syn・prune・lower_rank・
  stratum_record_r の導出)を必須化。[R3-02] face_hypotheses (H1) を
  (H1a) 2 原子 + F2 record | (H1b) 単一原子直接定義に分岐し、(LF-4) が
  child 1 を「F̃ = raw 原子和」以外に使わないことを明示して 1+1 枝を閉じる。
  [R3-03] relabel_witness-v1(child 交換 π の全 record 適用 + 不変量検証)を
  定義し、WLOG を provenance 込みの構成子に置換。[R3-04] rescale_record
  から T₀ を除去。[R3-05] order_drop の対象を drop_set = child 全類の
  synthetic one_component face として実構成。同期: §4 T3a0 依存に
  synthetic_face の親(chart 枝の非 exit config)を明示; v0.29.50 の
  「R_ℱ のみ」は正確には K_face・C_box が (δ_ℱ, R_ℱ) に依存の意。

- v0.29.50(2026-09-03): R-T3A0 R2(blocking 5)適用 — [R2-01] box_fit の
  参照先を親 common_gauge_record-v1.1 の standard_box_premise(raw 箱前提)
  の部分集合継承に是正(all_atoms_in_K は変換後原子で不適)。[R2-02] T₀ を
  撤廃 — 箱前提を t₀ 中心座標の線形係数 B^{(t₀)} で受け取り、dilation 後
  |B̂| ≤ R_ℱ L_C ≤ R_ℱ で一様(K_face・C_box も R_ℱ のみ)。[R2-03]
  rank_r_config-v2 に origin := exit_face | synthetic_face を追加し、face
  列は synthetic_face で構成; (LF-4) が使う仮定を face_hypotheses-v1
  (H1–H4)として列挙し t3_witness を face に要求しない。[R2-04]
  c0_witness-v2(argmin 類 id・class-mate 係数)を導出型として追加、
  dominant 条件を比 |ε_n|/|ĉ_n| → 0(dominant_ratio)で型化。[R2-05]
  (LF-4) の大 ŝ 域を中心部分区間 Ŝ₀ ⊂ Ŝ への再適用で閉じる。

- v0.29.49(2026-09-03): R-T3A0 R1(blocking 8)適用 — §8.25 全面改稿。
  [R1-04][R1-05] cell を単位長に dilation する座標 (LF-0) を導入し、TN-3 の
  箱充足・中心域・(L_C/s)⁵ 形を構成的に同時充足(物理 s⁻⁵ と λ 換算を
  撤回、domain_fit 不要化、(LF-3) 適用域 ŝ ≤ 1/2 ≤ R = 1)。[R1-02] moving-
  center 系 (LF-0′) を K_face 上で (T1-2) 逐語 + (B3-4) の任意中心性から
  証明(箱定数非依存の instance として)。[R1-01] 単一原子は F2 record を
  使わず P₂ := ĉ₂、V₂ := 1、r₂ := q̂₂ と直接定義。[R1-03] box_fit を親の
  all_atoms_in_K(raw)の部分集合継承に変更し、同一関数 evidence
  ((F2²-1) の cell 上等式)を明示 — gauge 後箱は参照しない。[R1-06]
  face_approach (α) を G の chordal Lipschitz 性で二側比較 limsup R₄ ≤
  3 limsup R₃ として証明、dominant_atom_floor を型付き前提化し不成立は
  order_drop 構成子。[R1-07] face_deep_flat-v1 に face_approach_witness-v2
  ref を含め、ŝ_n の一様性非主張を明記。[R1-08] lower_face_input-v2 /
  window_contract_r-v2 / face_approach_witness-v2 / ptn_lower_face-v2 を
  明示定義し v1 からの constructor 写像を記載。

- v0.29.48(2026-09-03): **§8.25 GC-5-T3a0 PTN-LOWER-FACE 起草** — (LF-0)
  jet→区間 sup 補題(Taylor/Cauchy + deg ≤ 5 多項式のノルム同値)、(LF-1)
  rank ≤ 3 two_children では単一原子 child が F2 の D1/D2 枝で cell 上非零
  ⟹ H entire・κ_B は c₀ 非依存、(LF-2) face 側 field の discharge
  (denominator_nonvanishing 構成子・not_needed・box_fit 部分集合継承・
  domain_fit)、(LF-3) PTN_r 証明: (a) block 支配は (F2²-3) 逐語、(a) 否は
  TN-3 (T1-1) の J⁵ 床 + (LF-0) で sup_S|F̃| ≥ c_* s⁵ M ⟹ ‖g‖_W ≤
  (eκ_B/c_*) s⁻⁵ ‖g‖_S、ν_r = 5、chart 座標換算は λ record 内完結、(LF-4)
  one_component 契約、(LF-5) face_approach: (α) 非 deep-flat を C_face = 4 で
  証明、(β) deep-flat は face_deep_flat-v1 で T3a へ typed routing、(LF-6)
  出力契約(§8.24 型への versioned 追加)。

- v0.29.47(2026-09-03): **§8.24 GC-5-T3 statement 登録 accepted**(R-T3S
  R7、受理 SHA `dfc572b`、全 7 ラウンド: R1 closed-world 化・window_contract
  継承の field 分離・rescale schema・拡大 bubble 被覆、R2–R6 は上流型との
  参照整合 — one_component の total 化、stratum_record_r、c0_witness-v1 /
  prune_record-v1 / lower_rank_record-v1 の導出型登録、(CC-3) 座標の固定、
  §8.19 実 field への provenance 是正)。TS-1/TS-2 は登録のみで証明未着手
  (T3a0 / T3b)。次: T3a0 PTN-LOWER-FACE 起草(consult #19 の順序)。

- v0.29.46(2026-09-03): R-T3S R6(blocking 2)適用 — [R6-01] c̃ の導出元を
  §8.19 の実 field に合わせ scalar_absorption_table(係数吸収)+
  transformed_atom_table(原子パラメータ・類対応)の両参照に是正、
  constructor 入力に scalar_absorption_table を追加。[R6-02]
  face_approach_witness-v1 の c0_seq_ref 記述(active interface)を現行
  constructor の provenance に同期。

- v0.29.45(2026-09-03): R-T3S R5(blocking 2)適用 — [R5-01]
  prune_record-v1 を「消去 ≃ 類 list(空可、within-child 含む)」に一般化
  し、AT-2 行 (i) exit の全域型 lower_rank_record-v1 := (prune_record,
  support_rank_record (m₁, m₂), 生存構造 導出)を登録 — child 恒等零と
  両 child 非零 rank ≤ 3 の両 sub-case を覆う。redispatch record への
  必須化・one_component・出力契約・two_children evidence の参照先をこれに
  統一。[R5-02] c0_witness-v1 の c₀(config) を (CC-3) と同一座標で定義
  (transformed_atom_table による scalar absorption 後の係数を係数単位球で
  正規化)、constructor を derived_from(step0, transformed_atom_table,
  AT-2 判定)に是正、座標同一性を定義で固定し T3a 義務を inf 関係の照合
  のみに縮小。

- v0.29.44(2026-09-03): R-T3S R4(blocking 2)適用 — [R4-01] config-level
  `c0_witness-v1` を §8.24 冒頭に登録(step0_record の合算係数 exact 値から
  c₀(config) := min|c̄_k| を導出、rank_drop_flag = true でも構成可能 —
  (CC-3) の chart-level witness はその inf 側で、整合検証は T3a 義務)。
  c0_seq_ref はこの型を参照(v0.29.43 の「(CC-3) の config ごとの構成」
  という記述は誤りで、本版で訂正)。[R4-02] `prune_record-v1` を
  step0_record の射影として登録(消去 child・類ごとの合算 = 0 の exact
  evidence・前後 support・active_children_nonzero 判定 ref)、(AT-2) 行 (i)
  exit の redispatch record に必須 field として下流契約で要求(§8.17 本文は
  不変更)。one_component(i*) と出力契約の参照先を prune_record-v1 に統一。

- v0.29.43(2026-09-03): R-T3S R3(blocking 4 + 補足)適用 — [R3-01] 出力
  契約の構成子名を trivial_one_component(i*, prune record ref)に統一。
  [R3-02] one_component を生存 label i* ∈ {1,2} で total 化(零 child は
  step-0 除去済みのため保持せず、dead_child label + prune record ref で
  表現)。[R3-03] c₀ evidence を floor_input-v1 参照から切り離し、要素ごとの
  (CC-3) c₀ witness への identity ref 列 c0_seq_ref + chart 枝一定の
  atlas_witness ref に束縛(固定 c₀ 量化外の c₀ → 0 列に producer を与える)。
  [R3-04] §4 T3a0 依存に GC-5-T2a/T2b-ii/T2c を明示。補足: face record を
  (PS-2) と同名 field の stratum_record_r(cell_id_r・divisor_record_r・
  d₀,r・ord 対・gcd-jump provenance)に改名。

- v0.29.42(2026-09-03): R-T3S R2(blocking 4)適用 — [R2-01] 生存構造を
  排他的・total な two_children | one_component 構成子にし、one_component
  専用契約(g_r ≡ 1 連続延長・face_wzf_cover = not_needed・AT-3 不適用・
  trivial_one_component)を定義。[R2-02] D_r を divisor_record_r((PS-2)
  同型)+ checked_face_exactness + not_parent_reuse で型束縛。[R2-03]
  face_approach の c₀ evidence を floor_input-v1 の c₀ witness への
  identity ref(c0_ref)+ checked_same_c0_provenance に接続。[R2-04]
  window_contract_r で (PS-4) 全 field を列挙し群割当、relation flag を
  face_relation_flag として再導出群に追加、checked_inherited が全 field の
  群割当を検証。補足: 被覆集合を同一 n に添字束縛。

- v0.29.41(2026-09-03): R-T3S R1(blocking 5)適用 — [R1-01] TS-1 を
  closed-world 化(rank_r_config-v1: r ∈ {1,2,3}・生存 raw/reduced pair・
  面上再計算の D_r・two_children | single_child 構成子; g_r の定義と
  single_child 自明枝; ν_r は r のみ依存の一様指数; face_approach_witness-v1
  の型と nogo 構成子)。[R1-02] window_contract_r を (PS-4) と field 単位で
  整合: 幾何は同一オブジェクト継承(W/S/s/λ/ℓ_ext/r_S + zf_witness 制限)、
  pair 依存 field(W_zf 被覆・we9/d10 類似物)は face 側再導出義務、
  inherit_identity_ref + checked_inherited。[R1-03] TS-2 に
  rescale_input-v1(rescale map・n 一様 compact 域・値保存/norm 非保存の
  記録・零点 margin κ・core 非空 evidence)を追加、ρ ≤ r_{S,n} evidence の
  代替 witness を明示。[R1-04] 被覆を ρ_n-拡大 bubble U_c⁺/Σ⁺ で張り
  erosion band を塞ぐ(bounded overlap は拡大族に対して主張)。[R1-05]
  §4 台帳の T3a0 依存から親行を除去(包含であって依存ではない)。

- v0.29.40(2026-08-22): **consult #19(Sol、T3 骨格裁定)記録**(§8.23
  追記)— 単一 T3 却下、T3a0 LOWER-FACE / T3a ROUTE / T3b SCALE-HOP /
  T3c REMEZ-CLOSE の 3+1 分割(§4 台帳に 4 行追加、見積計 14–24R)。
  最危険点は固定 (c₀,ρ) 床の境界一様化(ρ/scale 縮退 > c₀→0 lower-rank
  循環 > cover > one_sided)。指数 9 は J⁹ + ν ≤ 9 + Remez 一回払い —
  補題 G は指数源ではない(用語注意)。**§8.24 起草**: 着工指示に従い
  TS-1(lower-face PTN statement — window 継承・face_approach・一様予算
  9)/ TS-2(scale-covariant floor — ρ_n ≍ s_n・m̄_C の s 非依存・
  bounded overlap)を登録のみ(証明非主張)で追加。

- v0.29.39(2026-08-22): **GC-5-T2c BORD22-FLOOR accepted**(R-T2C R8、
  受理 SHA `15b272e`、全 8 ラウンド: R1-R2 数学的再構成(σ₀ 量化型・
  raw 側 m_C・ρ-erosion core・移動円板 Hurwitz・defect-order ν・eventual
  連鎖)、R3-R7 型配管(core-interior 中心・c₀ 固定・floor_input-v1・
  violation_sequence-v1・provenance 束縛・admissible_pair_ρ・vanish_flag
  伝播)。**BORD-22(T2 chain: T2a ATLAS → T2b-0/i/ii → T2c FLOOR)
  完成**。次: GC-5-T3 PTN-22(二窓 Remez 合成)と GC-5-T2c-ov
  OVERFLOW-PS9-BRIDGE。claim 水準は不変: 証明ドラフト・複数 LLM の
  fixed-SHA 査読+数値診断のみ・人間による査読は未実施。

- v0.29.38(2026-08-22): R-T2C R7(blocking 2)適用 — [R7-01]
  vanish_flag = none 限定を最終消費型まで伝播: violation_sequence-v1 に
  floor_input-v1 ref を必須化(provenance 束縛で継承)、§8.22 (CC-7) の
  消費宣言に reviewer 指示の in-place 追記(audit marker、前例
  [R-T2BII R1-02])、§4 台帳の消費契約を同期。[R7-02] admissible_pair_ρ
  型を導入し m_C の set-builder と floor_witness の量化 field を型束縛
  (evidence なし pair は量化外 — routing は T3 義務)。

- v0.29.37(2026-08-22): R-T2C R6(blocking 3)適用 — [R6-01]
  floor_input-v1 に provenance(θ 列・ζ 列・部分列 selector)と
  checked_same_provenance constructor を追加(FL22-3/4 の分子・分母の
  同一列消費を型で保証)、violation_sequence-v1 にも同 constructor。
  [R6-02] ρ の量化域を「十分先で ρ ≤ r_{S,n} の evidence を持つ pair」に
  限定(r_S の共通下界は仮定しない — eventual 条件を witness 化)、
  (b) の margin を min(ρ, r_{S,n}) = ρ(threshold 以降)に更新。[R6-03]
  floor input を vanish_flag = none に限定 — one_sided は K_χ(c₀) 係数
  下界との両立未証明のため消費対象外、routing は T3 明示義務。FL22-4 の
  one_sided 消費記述を撤回。

- v0.29.36(2026-08-22): R-T2C R5(blocking 4)適用 — [R5-01] §4 台帳を
  (χ, c₀) パラメータ表記(σ₀(χ,c₀)/2・m_C(χ,c₀,ρ)/2)に同期(補記:
  v0.29.35 の [R4-01] 同期は上界 M_C = C_R 全 n pointwise を含む)。
  [R5-02] floor_input-v1 バンドル型を導入 — 上流 accepted 型は不変更の
  まま c₀ witness((CC-3) 構成)を第一級 field 化し、chart 参照を全て
  バンドル経由に。[R5-03] violation_sequence-v1 に head_outcome =
  head_good(good_witness ref)を必須化(head_overflow 列への床誤適用を
  型で排除)+ 同一 pair への raw_restatement link。[R5-04] 同型に θ 列
  (t3_witness・window_geometry・checked_zero_free evidence)・ζ 列
  (中心域所属)・core 非空性の同一 ρ/threshold eventual 条件を追加。

- v0.29.35(2026-08-22): R-T2C R4(blocking 3)適用 — [R4-01] §4 台帳の
  carrier 床を eventual 形 m_C(ρ)/2(min_{W_core,n(ρ)}、十分先)に同期。
  [R4-02] c₀ を admissible pair 量化の固定パラメータに昇格(両対角列が
  単一 compact K_χ(c₀) に残留 — c₀^{(k)} → 0 列は量化外)。[R4-03] 消費
  契約に violation_sequence-v1 型を登録(共通 c₀・threshold・core 非空・
  core-interior 中心 flag・違反度記録)— witness 構成不能な違反列
  (c₀ → 0 / core 空 / 中心 core 外)の routing を T3 明示義務化。

- v0.29.34(2026-08-22): R-T2C R3(blocking 4)適用 — [R3-01] ν 主張を
  core-interior 中心 pair(十分先で ζ_n ∈ W_core,n(ρ)、witness flag)に
  型限定し、固定円板 D(ζ_*,ρ/2) の Hurwitz で min ord = 0 を導出。
  [R3-02] carrier 床を eventual 形 m_C(ρ)/2 に半減(inf-liminf の
  pointwise 使用を撤回、M_C は RKHS で全 n)。[R3-03] 両対角列の添字選択
  を K_χ(c₀) 所属 threshold 以降に明示(liminf の無限個実現)。[R3-04]
  floor_witness の消費を列-矛盾 schema に型固定 — eventual 床から
  pointwise (PS-7) への橋は「違反列抽出 → chart 安定化 → tail で矛盾」で
  有限初期区間吸収を schema に内蔵、導出実行は T3 義務。

- v0.29.33(2026-08-22): R-T2C R2(blocking 5)適用 — [R2-01][R2-02]
  (FL22-2) を ρ-erosion core W_core,n(ρ)(compact・min 達成・左閉右開は
  closure 処理)+ 点ごとの円板 D(t,ρ) zero-freeness(U_c membership と
  t 側の erosion 距離で成立)+ 移動円板 Hurwitz(固定円板 D(t_*,ρ/2) 上
  の矛盾論法 — 可変 W_reg,n 上の Hurwitz を撤回)に再構成。core 非空性・
  帯域 routing は T3 義務として witness 記録。[R2-03] (FL22-5) と §4 台帳
  の stale 強形を eventual σ₀/(2C_R) 形に同期(有限初期区間は T3 吸収の
  型付き契約)。[R2-04] ν を defect-order 形で直接定義(和の極限 F_* を
  撤回 — δ_n 下界は非主張、δ は二窓比相殺で和の ord は不要)。[R2-05]
  σ₀=0 対角列の atlas 再通過を撤回 — 量化が χ 枝限定なので対角列は構成上
  全要素 χ で frame_input-v2.1 の型を直接満たす。

- v0.29.32(2026-08-22): R-T2C R1(blocking 5)適用 — [R1-01] σ₀ の量化を
  admissible pair(実 config 列 × 中心列)に型固定(閉包点は量化外 —
  稠密性不要)、σ₀ = 0 の対角列構成(chart 残留は要求しない)。[R1-02]
  [R1-03] m_C を raw 正規化 pair で直接証明(raw Gram 鎖 + 実部距離が複素
  距離を抑える complex 帯 zero-freeness + Hurwitz + sequence-inf 型一様化
  — carrier は二択不要で無条件正)。[R1-04] 連鎖を eventual 形 σ₀/2 に修正
  + g = δ|f|/max|B̂| の恒等式と二窓比での δ 厳密相殺を明示。[R1-05] ν ≤ 9
  の主張域を W_reg に限定(bubble 域の還元文言を撤回 — T3 の (PS-5) 消費
  に送る)。

- v0.29.31(2026-08-22): **§8.23 GC-5-T2c BORD22-FLOOR 起草** — chart 別
  σ₀ の二択(床 or 実 config 由来 overflow candidate — 空性証明はしない)、
  carrier 床 m_C(Hurwitz + 単位 norm + 下半連続 inf)、量的連鎖(raw
  座標)、ν ≤ 9((HA-3) 消費 — 3+1 valuation lemma obligation を不要化で
  解消、初等証明付記)、対偶 headline、floor_witness-v1(floored |
  deferred)。

- v0.29.30(2026-08-22): **GC-5-T2b-ii CARRIER-CHART 受理**(R-T2BII R3
  PASS、fixed SHA `ccb1b6d`、3 round)。**T2b chain 完結**(T2b-0 3R /
  T2b-i 1R / T2b-ii 3R = 計 7R — consult #18 見積 6–10R 内、2 経路撤回
  込み)。次 = T2c BORD22-FLOOR(head_good × carrier_witness の消費)。

- v0.29.29(2026-08-22): R-T2BII R2(blocking 4)適用 — [R2-01] d₀ ≤ t₀/√5
(帯全体で (B3-4a) 適用域を保証)。[R2-02] K_χ(c₀) の閉集合族化(係数
  下界 c₀ witness — 除外でなく被覆、rank-drop 面はどの K_χ(c₀) にも
  現れない)。[R2-03] v1.1 の不変 field 列挙に section_param_bound_ref を
  明示。[R2-04] vanish_flag = none も checked 化(両成分非消滅 + routing
  不在の evidence)。

- v0.29.28(2026-08-22): R-T2BII R1(blocking 5)適用 — [R1-01] carrier
  chart constructor(SEP/CONF の閉集合型・重複帯被覆・rank-drop 面の
  atlas exit 明示)。[R1-02] B bound を明示(C_B = R_ℱ/Δ + 2R_ℱ/√Δ、
  Δ = δ_ℱ(2−δ_ℱ))+ frame_input-v2.1 の完全型(v1.1 record・型不変条件・
  consumer 置換 — §8.21 の参照を v2.1 へ、[R-GC4A5A0 R3-01] 前例)。
  [R1-03] center_scale_map 案を撤回し **raw 再主張系**へ(defect は raw で
  (HA-3) 逐語適用、carrier は U_n^{-1} 引き戻し — pointwise gauge 移送の
  全面禁止、EW-B 準拠)。[R1-04] carrier_witness を checked constructor 化
  (floor_checked / vanish_flag の atlas 一致検証)+ T2c 消費 branch の型
  明示。[R1-05] 台帳同期(T2b-ii 行の obligation 解消・依存追加、T2b-0 行
  pointer 更新)。

- v0.29.27(2026-08-22): **§8.22 GC-5-T2b-ii CARRIER-CHART 起草** —
  成分直交 block 対角の正式消費、成分別 frame(単原子 / 分離 2 原子 /
  (B3-4a))、chart 一様 Gram 床(下半連続 inf — carrier に overflow locus
  なし)、**箱供給補題**(Möbius margin 1−|A′| ≥ δ_ℱ²/2 — T2b-0 の半箱
  前提を standard box + 本補題の frame_input-v2.1 で versioned 置換、
  obligation 解消)、center_scale_map、carrier_witness-v1。

- v0.29.26(2026-08-22): **GC-5-T2b-i HEAD9-ACTUAL 受理**(R-T2BIA R1
  PASS、fixed SHA `e5de2f6`、**1 round**)。consult #18 の弱体化再設計が
  一発通過 — 実 defect 限定 + weak/compact-open で crux が閉じた。次 =
  T2b-ii CARRIER-CHART。

- v0.29.25(2026-08-22): **§8.20 HEAD9-FRAME 撤回**(R-T2BI R1 blocking 5
  — tail-tightness recurrence の反例ほか)+ consult #18(Sol)記録:
  full-span strong compactness は PTN-22 非消費の過剰目標として非目標化、
  実 defect 限定の weak compactness へ再設計、PS-9 bridge の独立 packet 化
  (T2c-ov 新設)、係数規約 q = (A/2)z² + Bz 正本化、weighted Fock 型登録、
  packet 再編(T2b-i HEAD9-ACTUAL / T2b-ii CARRIER-CHART / T2c /
  T2c-ov)。**§8.21 GC-5-T2b-i HEAD9-ACTUAL 起草** — β_n = ‖J⁹_{ζ_n}f_n‖
  の head_good | head_overflow 二択、weak/compact-open 極限(f_* ≠ 0・
  ord ≤ 9)、typed overflow candidate、head_outcome-v1。

- v0.29.24(2026-08-22): **§8.20 GC-5-T2b-i HEAD9-FRAME 起草** — α_n(J⁹
  最小特異値)の framed | overflow 二択、W_c(4) 消費による有限 n 単射性、
  graph operator frame(G ≥ I 自動)、**tail-tightness 補題**(分離
  cluster 角度下界 + cluster 内定数係数 annihilator ODE の係数 recurrence
  幾何減衰 + e^{Az²} の δ_ℱ margin 移送)、overflow witness(no-go bridge
  — 消費規則で循環切断)、frame_outcome-v2 / frame_witness-v2。

- v0.29.23(2026-08-22): **GC-5-T2b-0 GAUGE-SCALE-ADAPTER 受理**(R-T2B0
  R3 PASS、fixed SHA `7103b2e`、3 round)。半箱前提の供給は T2b-ii
  obligation として open(adapter は条件付き constructor)。次 = T2b-i
  HEAD9-FRAME(crux)。

- v0.29.22(2026-08-22): R-T2B0 R2(blocking 3)適用 — [R2-01] 撤回 marker
  を (B22-2b) 直前へ移動(派生 claim 全体を効力なしに)。[R2-02] bridge の
  d を変換後差分から再計算する d_frame に変更(d_parabolic は参考値 —
  gauge 前後の保存を主張しない、EW-B 整合)。[R2-03] 半箱前提の供給主張を
  撤回し(F2²/A.0 は sup|η̃| ≤ 1/8 のみ)、供給 obligation を T2b-ii の
  chart 箱定義に登録 — adapter は条件付き constructor として fail-closed。

- v0.29.21(2026-08-22): R-T2B0 R1(blocking 5)適用 — [R1-01] §8.18 の
  撤回範囲を (B22-2b)〜(B22-5) 全体に拡大(派生 claim・TR3 deg ≤ 4 も
  効力なし明示)。[R1-02] node_scale_bridge を合流 node 限定にし
  verified: d ≤ 1 を必須 field 化。[R1-03] box 所属を半箱前提
  (|A| ≤ (1−δ_ℱ)/2 — F2²/A.0 供給の verified premise)+
  section_param_bound_ref で証明構造化。[R1-04] pivot と node 代表葉対の
  tie-break を label 全順序で決定的に。[R1-05] root_scale_limit :=
  far | collapse の typed constructor と chart_sublabel field を追加。

- v0.29.20(2026-08-22): **§8.19 GC-5-T2b-0 GAUGE-SCALE-ADAPTER 起草** —
  frame_input-v2 / common_gauge_record-v1 / node_scale_bridge の型定義、
  bridge 不等式 d²/2 ≤ t ≤ (√5/2)d(初等証明、二側比較は非主張)、
  pivot 決定的規約と U_n 共通適用の前処理補題(box 所属・scalar 吸収・
  strong section)、TR3(root_far | root_collapse) versioned sublabel。

- v0.29.19(2026-08-22): **§8.18 tree-Newton 経路撤回**(R-T2B R1 blocking
  6 — 独立性論法の反例・停止測度未定義)。consult #17(Sol)裁定を §8.18
  追記に記録: J⁹-SVD/graph frame + framed | overflow 二択(循環の切り方
  込み)、tail-tightness 補題、d/t 型分離 + node_scale_bridge、TR3 二分岐
  (root_far deg ≤ 5 / root_collapse deg ≤ 9)、frame_input-v2 adapter、
  chart 一様 Gram floor 条件、**T2b の 3 分割**(T2b-0/T2b-i/T2b-ii —
  §4 台帳に行追加、T2c に 3+1 mixed-span valuation lemma 義務追加)。

- v0.29.18(2026-08-22): **§8.18 GC-5-T2b BORD22-FRAME 起草** — 構造原理 =
  「carrier は ℱ⊕ℱ 成分直交で Gram block 対角(成分別 ≤ 2 原子 = BORD-3
  資産)/ 新規性は defect(和)側の ≤ 4 原子 cluster frame に集中」。
  二段正規化(B22-0)、成分別 carrier frame(B22-1)、tree-Newton frame +
  方向衝突 sub-recursion(B22-2b — 新規補題)、chart 別 frame 族
  (B22-2c)、Gram 鎖の J⁹ 版(B22-3)、exact limit span 表(B22-4)、
  frame_witness-v1(B22-5)。ord 上界・m_C・床は T2c 送り(非主張)。

- v0.29.17(2026-08-22): **GC-5-T2a BORD22-ATLAS 受理**(R-T2A R9 PASS、
  fixed SHA `08c2d0e`、9 round)。被覆完備性 (AT) が確定 — T3 列は
  lower-rank / exact-QR / 有限 chart 族 𝒜₂₂ = {PL4, CF1, CF2, XC1, XC2,
  TR3, RTC, QRT, CZB} のいずれかへ必ず入る。次 = T2b FRAME(crux)。

- v0.29.16(2026-08-22): R-T2A R8(blocking 3)適用 — [R8-01] 残存 U_j
  表記を cluster 化(row 4 predicate・W-relevance 見出し)、(δ) の検証行
  を membership 形(Re z_j ∈ U_{c(j)})に変更(中点偏差で distance 形が
  破れる問題の解消)。[R8-02] handoff を option 型化(None | Some、
  total accessor Σ(None) = ∅ / transfer_clusters(None) = ∅)、
  receiver_check を pending | checked(evidence) の union 化。[R8-03]
  **C_atlas := C ∖ dom(transfer_clusters)** を明示し U_c/r_c/radii/
  (α)(δ)(γ) の全 domain を C_atlas に限定(transfer cluster は U も r も
  持たない — r_c → 0 参照の消滅)。

- v0.29.15(2026-08-22): R-T2A R7(blocking 3)適用 — [R7-01] cluster 表記
  を被覆定義全体に伝播(U_c/r_c/⋃U_c/W_reg/端点表/record field)。
  [R7-02] handoff を単一 record 型に再構成(Σ を record レベルで束縛、
  transfer_clusters map で複数 cluster 対応、receiver_check を field と
  して明示)。[R7-03] 境界接近 cluster(r_c → 0)を transfer_clusters へ
  移管し (γ) の正値条件との矛盾を解消(W = [0,1), Re z_n = 1 − 1/n 反例
  の収容)。

- v0.29.14(2026-08-22): R-T2A R6(blocking 2)適用 — [R6-01] Re 投影
  clustering を導入(投影衝突対は 1 cluster に統合 — 例 P̃₁ = t(t−i) の
  零点 0, i を収容。U・radii・invariants を cluster 単位に変更、cluster 間
  距離は構成から正)。[R6-02] handoff を discriminated branch 化
  (boundary_margin | exterior_zero(影響域 ⊂ Σ evidence))、(α)/(γ) の
  index 集合から exterior_zero cluster を evidence 付きでのみ除外可能に。

- v0.29.13(2026-08-22): R-T2A R5(blocking 3)適用 — [R5-01] Σ 精密化を
  §8.16 追記(consult 記録)と §4 台帳行に同期(audit marker 付き)。
  [R5-02] (AT-4) の invariant 参照を (α)(δ)(γ) に修正(削除済み (β) への
  参照を除去)。[R5-03] 半径規約の精密化: 全項 Re 投影後の実距離、空集合
  規約(min 対象が空 = 項が落ちる)、Re z_j ∉ W の W-relevant 零点は境界
  分岐へ routing、(δ) の検証行を dist(Re z_j, W_reg) ≥ r_j 形に変更。

- v0.29.12(2026-08-22): R-T2A R4(blocking 4)適用 — [R4-01] 入力を
  window_geometry(W_zf field を除いた部分型)に分離し循環を排除(完全な
  window_contract は wzf_cover と合成して下流が構成)。[R4-02] 零点対距離
  を chordal(ℂP¹)距離に変更(「discriminant → 0 と同値」を撤回 —
  P̃₁ = 1 + εt² 反例は degree-drop へ routing、消滅 flag は有限極限点のみ
  発火、Re は有限 affine chart 限定)。[R4-03] W_reg を補集合として定義、
  Σ を移管領域と明示((AT) は「W ∖ Σ の被覆 + Σ の帰属排反」に精密化、
  pending receiver で Σ を被覆済みに数えることを型上不可能化、
  receiver_check constructor(Σ ⊂ W′ evidence))。[R4-04] invariants を
  引数型・結合条件込みの constructor に固定((β) checked_cover を (δ)
  checked_zero_free に置換 — 証書対象は W_reg の零点自由性)。

- v0.29.11(2026-08-22): R-T2A R3(blocking 4)適用 — [R3-01] 再判定の
  well-founded measure を Σm_i に固定(発火は within-child pruning のみ、
  部分的 cross-child 相殺は発火させない)。[R3-02] same-side 零点対距離を
  compact 化量に追加(重根化 flag は係数退化と独立 — 反例
  P̃₁ = (t−2)² − ε² を収容)+ routing predicate 明示(chart 割当不変・
  被覆側で重複度統合)。[R3-03] W-relevance 前置と
  U_j := B(Re z_j, r_j) ∩ W の構成的定義(⊂ W 自明化)、handoff に
  receiver_ref(pending 可・A.5c 消費時必須の fail-closed 規則)。
  [R3-04] invariants を typed constructor 化(checked_subset /
  checked_cover(端点表 evidence)/ checked_positive)。

- v0.29.10(2026-08-22): R-T2A R2(blocking 5)適用 — [R2-01] s_ab を §6
  の d_w = max(|ΔA|^{1/2}, |ΔB|) と同一物として型接続(A = 二次係数、
  root 正規化 s₀ = max s_ab、未 matched 対の s_ab > 0)。[R2-02] support
  rank := within-child 安定化後の ≃ 類総数(cross-child 相殺は数えない)
  — exact-QR(rank 4)と行 1 の排反を確定。[R2-03] 零点衝突を cross-side
  (→ CZB)と same-side 重根化(→ 重複度付き U_j + 係数退化 flag)に分離。
  [R2-04] r_j に dist(z_j, ∂W) を追加(U_j ⊂ W が定義から従う)、handoff
  を型付き record 化(margin Σ・target cell_id・帰属排反)、invariant (β)
  に Σ を明示。[R2-05] exit を discriminated union 化(exact_qr は
  qr_global_witness ref を constructor 引数に)、invariants を checked
  constructor 化。

- v0.29.9(2026-08-22): R-T2A R1(blocking 5)適用 — [01] constant-gauge
  同値・matching edge・係数 witness の型定義、exact-QR exit に
  qr_global_witness ref 必須化。[02] rate atlas を child 割当と独立な
  4 点 cluster tree に一般化(反例の cross-child 細 scale cluster を
  XC1/XC2 類として chart 族に追加、全 internal node に scale)。[03]
  compact 化対象量の型固定(係数単位球・ℂP¹ 零点・[0,∞] 比)+ 割当を
  決定 list 化(SD の (i) 終端性 = rank 厳減、全域性 = 木型の有限網羅)。
  [04] W_zf 被覆の部分列一様化(分離極限 = n 一様半径 / 衝突 = CZB
  routing / 境界 = handoff / S̄ 接近 = zf invariant (i))+ wzf_cover の
  verified invariants (α)(β)(γ)。[05] atlas_witness に window_contract
  identity ref 追加、g → 1 の越境主張を削除、fail-closed を invariant
  検証込みに強化。

- v0.29.8(2026-08-22): **§8.17 GC-5-T2a BORD22-ATLAS 起草** — 被覆完備性
  (AT) の一主張(step-0 有限安定化 + cross-child matching、cluster tree
  有限再帰 blow-up、chart 割当表 PL4/CF1/CF2/RTC/SD/QRT/CZB、W_zf 静的
  被覆(|V| ≥ 0.27 全 branch cell 全域 ⇒ 零点 ≤ 4)、atlas_witness-v1)。
  **§9 BORD22-FLOOR-PROBE 記録**(結果の正本は §9)。

- v0.29.7(2026-08-22): **consult #16(BORD-22 骨格、Sol)記録** — §8.16
  追記(二段正規化 carrier/defect、cross-child matching(合算禁止)、
  3-scale rate atlas、床 ν_ζ ≤ 9(予算)、W_zf 帰属分割、no-go 監視点)。
  §4 台帳: GC-5-T2 を **T2a ATLAS / T2b FRAME / T2c FLOOR** に 3 分割
  (+T3 で計 4 packet)。次の着工 = T2a(被覆完備性の一主張のみ)。

- v0.29.6(2026-08-22): **GC-4A.5a1 PBK22-PTN-SPEC 受理**(R-GC4A5A1 R4
  PASS、fixed SHA `5d7400a`、4 round)。BORD-22/PTN-22 の interface 型が
  固定され、次の着工対象は GC-5-T2 BORD-22 本体(T3 = 2|2 限定 border
  分類 — crux)。

- v0.29.5(2026-08-22): R-GC4A5A1 R3(blocking 2)適用 — [R3-01] (PS-9) の
  相互排他を branch constructor で型表現(valid.scan = checked_clear 専用 /
  nogo.scan = detected 専用 — prose 後置き制約を廃止)。[R3-02] テストを
  構造化: PS block 単位の分割検査(PS-3 の active_children_nonzero と生成
  禁止条件の結合、PS-5 被覆条件、PS-9 の valid/nogo sub-block に対する
  constructor 排他(valid 側に detected 不在・nogo 側に checked_clear
  不在)、消費規則の同一 block 内結合)。

- v0.29.4(2026-08-22): R-GC4A5A1 R2(blocking 3)適用 — [R2-01] (PS-3) の
  required keys 列挙に active_children_nonzero を消費条件付きで追加。
  [R2-02] nogo_scan record を checked_clear | detected の discriminated
  status 化(valid は checked_clear 必須 — detected は nogo variant へ強制)。
  [R2-03] テストに active_children_nonzero / common gauge quotient /
  (PS-5) 2 chart / (PTN-22) statement / v ≡ 0 生成禁止 / checked_clear
  必須 / nogo 消費禁止の検証を追加。

- v0.29.3(2026-08-22): R-GC4A5A1 R1(blocking 6)適用 — [R1-01] 𝐁 を §8.3
  の未約分 pair に戻し raw/reduced の 2 層型化(d₀ = ord D は未約分 pair と
  同一オブジェクト、𝐁̃ の近接共通零点は別 field)。[R1-02] zf_scope 分割
  (A.3a の保証域は S/collar のみ — W_zf 被覆 witness を独立 field 化、供給
  は BORD-22/A.5b の義務)+ we9/d10/λ/ℓ_ext の同一オブジェクト参照明示。
  [R1-03] t3_witness を GC-3 D-PBK-22 required keys への identity ref に変更
  (自由 flag 禁止)、台帳依存に GC-3/GC-4C.0 追加。[R1-04][R1-05]
  ptn22_witness-v1 を valid | nogo の discriminated union 化(valid は
  v ≢ 0 必須 + nogo_scan record、nogo は証明経路での消費禁止)。[R1-06]
  (PS-4)・v0.29.2 の probe 結果再記述を削除(正本 = §9)。テストを実質化。

- v0.29.2(2026-08-22): **§8.16 GC-4A.5a1 PBK22-PTN-SPEC 起草**(consult #15
  の再設計第一歩 — BORD-22/PTN-22 interface 型の固定、proof claim なし):
  raw projective pair(gcd 大域連続化の放棄)、stratum_record(d₀ 同一
  オブジェクト)、t3_witness、window_contract(zf 条件型必須・disjoint
  禁止・λ/s 換算閉包)、projective common-zero 拡張(outer/inner 2 chart)、
  exact QR exit、(PTN-22) statement 登録、ptn22_witness-v1(no-go field
  付き)。§4 台帳に A.5a1 / GC-5-T2 BORD-22 / GC-5-T3 PTN-22 行を追加。
  **§9 BORD22-PROBE 行を記録**(結果の正本は §9 — 本欄では再記述しない
  [R-GC4A5A1 R1-06] で数値の再記述を削除)。

- v0.29.1(2026-08-19): **COND9 定理 draft 撤回** — R-GC4A5A R1(blocking 7:
  gcd 遷移の config 連続性反例・metadata/関数族 compactness 混同・Taylor 剰余
  の W-norm 流用・W branch 未定義・d₀/λ/s interface・型/台帳)により
  (C9-3)〜(C9-5) の証明経路は不成立(失敗経路として記録保存)。consult #15
  (Sol、`sol-cond9-consult.md`): 必要資産 = **PTN-22**(projective/weighted
  二窓比較)+ **BORD-22**(T3 = 2|2 限定 border 分類 — full FR4 の前倒しは
  不要、T3 で閉じなければ昇格)。gcd 遷移は raw projective pair + inner
  bubble chart で扱う。COND9 は reduction packet に降格、BORD-22/PTN-22 を
  A.5a の blocking obligation に登録。リスク: COND9 定理自体は黄〜橙(反例
  なし — §9 COND9-PROBE 整合)、no-go 判定基準を明文化(exponent > 9 bubble
  または定数 0 落ち列)。

- v0.29.0(2026-08-19): **GC-4A.5a0 PBK22-QRG 受理**(R-GC4A5A0 R4 PASS、
  fixed SHA `68d114a`、4 round — R3 で reviewer 明示指示による WE9 v4 置換を
  含む)。**§8.15 GC-4A.5a PBK22-COND9 起草** — g の三分法(g < 1/2 ⟹
  |H| ∈ (1/2,2) ⟹ g ≍ |1+H|)、列コンパクト性(固定 scale = 一様連続 +
  恒等定理、縮小 scale = (p, v) 分解: p は C₂-Markov (L/s)²、v は正規化極限の
  S-消滅次数 ≤ 9(W_c(4)/W_CONFL/混合/Π₄/ZG-NF/A.5a0 の strata 被覆)+
  compact 下半連続 inf)、cond9_witness 契約。

- v0.28.9(2026-08-19): R-GC4A5A0 R3(blocking 1)適用 — **WE-0/WE-4 の
  GCRouteRecord 参照を v3 から v4 へ本文置換**(accepted §8.13 内の参照
  2 箇所 + 目的文 1 箇所。R2 の宣言型追記では consumer 型が閉じないという
  reviewer 明示指示による編集 — inline marker [R-GC4A5A0 R3-01] を各所に
  付し、§8.13 追記を「置換済み」に更新。数学的内容・v3 定義は不変)。テストを
  consumer 型検証に強化(WE9 節内に v3 生参照が残らないこと)。

- v0.28.8(2026-08-19): R-GC4A5A0 R2(blocking 1)適用 — §8.13 追記(accepted
  本文不変)で WE-0/WE-4 の record 参照を GCRouteRecord-v4 に versioned 更新
  (消費契約の型整合)。整合検出テストを追加(§8.13 節内に v4 参照が存在する
  こと)。§9 に COND9-PROBE 診断行を追加(one-hop 比 R(s) の実測: adversarial
  slope ≈ 1 ≪ 9、confluent 許容でも max ~10³ vs 予算 10¹⁸⁺ — no-go 信号
  なし。Nelder-Mead は ord-9 同調方向を見つけにくいため sharp 指数の証明
  代替ではない)。

- v0.28.7(2026-08-19): R-GC4A5A0 R1(blocking 5)適用 — [01] QRG-1 の成立域を
  実区間 W に訂正(恒等定理は零集合の集積点形で適用 — A.2a は複素 collar 上の
  v ≡ 0 を供給しない)。[02] WE-3 接続を型付き field 化(source 一致 +
  I_k 接続 — Log 不要の恒等式形が要求より強いことを明記)。[03]
  **GCRouteRecord-v4** を versioned 宣言(v3 不変 + JF₉ 分岐 flag +
  qr_global_witness required — closed-world fail-closed)、α は v3 field への
  同一オブジェクト参照に(独立値を持たせない)。[04] A.5 を集約
  {A.5a0, A.5a, A.5b, A.5c} として §4 で正式定義(accepted 本文の旧「A.5」
  参照を有効なまま保つ)、A.6 依存を更新。[05] claim-surface テストに QRG
  schema 存在検査を追加(「29 tests」を QRG の検証根拠として引用しない)。

- v0.28.6(2026-08-19): consult #14(Sol、`sol-boot-consult.md` — A.5 設計):
  生 Taylor hop は**棄却**(剰余が chart スケールで支配)、full-tube root
  repulsion は**反例で偽**(paired complex roots の G/gcd-near 配置 —
  H = −(t−iδ)/(t−i(δ+η)) は η ≪ δ で任意深平坦のまま root が実軸接近)。
  採用骨格 = **projective one-hop conditioning(主)+ 有限次元 norm 比較
  (従)+ RESTART/CHAIN(外側)**。κ-small ⇒ parameter-distance small は
  accepted 資産から出ない(A.2c は κ ≤ C·dist のみ — 逆向き不成立)ことを
  確認。A.5 を **A.5a0 QRG / A.5a COND9(黄赤 — 最大 no-go gate)/
  A.5b RESTART / A.5c CHAIN** に再分解(§4 台帳)。予想 round 合計 8–13。
  §8.14 A.5a0 を起草(恒等定理による exact QR 大域化 — H = −e^p の pole 除去
  可能性・分枝不要化・WE-3 閉鎖)。

- v0.28.5(2026-08-19): **GC-4A.4 PBK22-WE9 受理** — R-GC4A4 R2 PASS(luna
  gpt-5.6-luna xhigh、fixed SHA `9f1a18d`、blocking なし、2 round)。
  we9_witness-v1(κ_WE 式・二次比枝 kernel 6600ρ⁻²)が A.5/A.6 の入力として
  確定。GC-4A 残 = A.5(BOOT)・A.6(ASM)。

- v0.28.4(2026-08-19): R-GC4A4 R1(blocking 5)適用 — [01] WE-3 の展開中心を
  c_k = center(J_k) に変更(t₀ = center(S) ≠ center(J_k) — 任意中心 Markov で
  処理、t₀ は WE-3 で不使用)。[02] WE-1 の係数を中心 Taylor 係数として明示。
  [03] we9_witness-v1 に d₀ の型付き provenance(divisor_record 参照・S 中心
  読み直し・gcd transition 時の current rank 指名)。[04] §4 依存欄に
  A.0/A.1 追加。[05] v0.28.0 記載の旧 ℓ_ext 式に訂正注記。

- v0.28.3(2026-08-19): GC-4A.4 PBK22-WE9 起草 — §8.13: (WE-1) Chebyshev
  係数補題(‖T_k‖₁ 表による初等自己完結、C₉ = 4756、C₂ = 10)、(WE-2)
  深平坦 ⇒ κ ≤ κ_WE(θ; σ)(JF₉ target v ≢ 0 枝 + d10 R̂(θ) の消費 —
  定量的 near-QR)、(WE-3) 二次比枝の kernel 不等式 ‖g‖_I ≤ 6600ρ⁻²‖g‖_J
  (分枝接続は A.5 供給の型付き条件)、(WE-4) we9_witness-v1 契約。

- v0.28.2(2026-08-19): **GC-4A.3b PBK22-D10 受理** — R-GC4A3B R2 PASS(luna
  gpt-5.6-luna xhigh、fixed SHA `b75aa85`、blocking なし、2 round)。
  d10_witness-v1(collar 10 階上界・scale cap)が WE₉(A.4)の入力として確定。

- v0.28.1(2026-08-19): R-GC4A3B R1(blocking 5)適用 — [01] λ の向きを訂正
  (A.2b は y = λ(t−t₀) — 外挿半径は ℓ_ext = min(r_S/2, **1/λ**)、正規化座標
  |y| = λ|x−t₀| ≤ θ)、(N-0) r ≥ 2 の前提を明記(低 arity は適用外)。
  [02] D1/D2 の数値を厳密値で評価(e^{−7/8}/(1−e^{−7/8}) = 0.7149 ≤ 0.72 —
  0.42/0.58 = 0.724 の丸め破綻を修正)。[03] M_r′ を検証式付きで定義
  ((δa,δb) = r 係数の exact 減算、T_C = collar sup、M_r′ = |δa|T_C+|δb|)。
  [04] branch を pair ごとに独立化(branch_1, branch_2、per-branch
  M_{logV,i}′、M₁ の per-branch 式)。[05] Taylor 適用域を契約化(t₀ =
  center(S)、実軸、線分 ⊂ S — ℓ_ext ≤ ρ/52 < |S|/2)。d10_witness-v1 に
  versioned 化、§4 依存欄を同期(A.1/A.2a 追加)。

- v0.28.0(2026-08-19): GC-4A.3b PBK22-D10 起草(orange GO — GC-4A 鎖の完成を
  GC-5 本体より先行する裁定)— §8.12: collar unit 両側 bound(E-branch の
  初等場合分け |E| ∈ [1/25, 48]、D1/D2 の指数評価、数値診断で margin 確認)、
  reduced 零点距離 ρ/26 による log 微分 bound、**u′ 経由の Cauchy 10 階**
  (log の分枝定数を回避)、scale cap ℓ_ext = min(r_S/2, λ)(→ v0.28.1 で min(r_S/2, **1/λ**) に訂正)と正規化剰余
  R̂(θ) = (M₁r_S/10240)θ¹⁰、型付き d10_witness 契約。

- v0.27.8(2026-08-19): **GC-5-T1 TN-3 受理** — R-TN3 R2 PASS(luna
  gpt-5.6-luna xhigh、fixed SHA `906bd1a`、blocking なし)。**TN-3 blocking
  downstream obligation は解消** — §8.9 追記 2 で (AD-2) N_T < ∞ の無条件化
  と (AD-4) 条件充足(B.0 = feasibility go)を記録、§4 台帳(GC-5 受理条件・
  B.0 行)を同期。go/no-go 最小集合の唯一の条件付き要素が外れ、**第一段 go
  判定は無条件化**。

- v0.27.7(2026-08-19): R-TN3 R1(blocking 1)適用 — §8.9 末尾に**追記**
  (accepted 本文 `eee39bf` は不変): (2c) の K の「閉 chart 箱」を Fock 可容
  箱(|A| ≤ 1−δ_ℱ、|B| ≤ R_ℱ — K_{δ,R} と同じ束縛)に固定。未指定だった
  chart 箱定数の指定であり受理済み主張の変更ではない。T1-1 に接続を明示、
  T1-2 の sup 定義域を明記(minor)。

- v0.27.6(2026-08-19): **GC-5-T0 BORD-3 受理** — R-BORD3 R6 PASS(luna
  gpt-5.6-luna xhigh、fixed SHA `87863cc`、blocking なし)。6 round の主要
  訂正史: R1 = frame span 吸収と定量鎖への転換、R2 = Fock ノルム正規化
  (dilation 全廃)、R3 = P3/P4 の raw-gauge (L-d) 分類 + (B3-4a) 自前証明、
  R4 = Gram 鎖・RKHS 評価式・chart 包含の明記、R5 = 表記修正。**§8.11
  GC-5-T1 TN-3 を系として起草**(BORD-3 の (B3-2)–(B3-4) が任意列で成立する
  ため curve selection・部分解析幾何は不要化 — consult #13 α′ の簡約)。

- v0.27.5(2026-08-19): R-BORD3 R5(blocking 2 — 表記レベル)適用 — [01] P4 の
  t_m ≍ τ/s を撤回し 0 < t_m ≤ C·(τ_m/s_m) → 0 に(純二次差分 δB = 0 で ≍ は
  偽 — 包含には上界で十分)。[02] unitary section の式を訂正:
  w_{ℓ,n} := U_n^{-1}v_{ℓ,n} → U_*^{-1}P_ℓ = Q_ℓΦ(ξ*)(U_nU_n^{-1} は
  書き誤り)。

- v0.27.4(2026-08-19): R-BORD3 R4(blocking 3 — いずれも記述不足の明記要求)
  適用 — [01] B3-6 の F3′ witness と z_c の接続(ζ_n = z_c(p_n) ∈ {βω^j} →
  0 = ord-5 点)。[02] 係数有界性の Gram 鎖(G_n → G_* > 0、
  1 = b^*G_nb ⟹ b 有界 ⟹ strong 極限 ‖v‖ = 1)と P3/P4 の unitary section
  経由の frame 収束鎖を明記。[03] moving-center RKHS 連続性の評価式
  (微分評価核の norm 連続性・有界性)と P4 の 𝒦_{η,t₀} 包含
  (η = (N0) 部分列下界、t₀ = min(1/4, η²/8)、t_m → 0 ≤ t₀)を明記。

- v0.27.3(2026-08-19): R-BORD3 R3(blocking 5)適用 — [01] P4 の W′ 適用を
  撤回(raw 極限で r ≡ 0 — R3 反例)。P3/P4 を **FR raw-gauge (L-d) 分類**に
  再構成: SVD frame の strong unitary section(FR §8.4/§9.3–9.5、A′-4)で
  raw ℱ-strong 極限 Q_ℓΦ(ξ*)(deg Q_ℓ ≤ 5)— 多項式次数から任意中心
  ord ≤ 5。[02] (A″1) の root-normalized 資産を raw scale に流用せず、
  **2 原子 confluent 補題 (B3-4a) を自前で証明**(積分表示 + Fock 入力条件で
  ℱ-strong 連続)— P2/m=2 の frame を閉鎖。[03] Fock 入力条件(|A| ≤ 1−δ_ℱ、
  |B| ≤ R_ℱ — FR K_{δ,R} と同じ束縛)を (B3-1) の型に明記。[04] merge/prune
  を反復安定化(合併係数零 c_a + c_b = 0 の pattern 固定)。[05] λ_n → |λ_n|
  表記修正。非 blocking: B3-6 に F3′ witness の (B3-1) 形対応を記載、§4
  依存列を拡張。

- v0.27.2(2026-08-19): R-BORD3 R2(blocking 3)適用 — [01] 証明 step 0 に
  exact-merge routing を復元(部分列で一致/零係数 pattern 固定 → 合併・
  prune、m ∈ {1,2,3}、m ≤ 2 の低 arity 鎖を明示 — raw K の exact-merge 面で
  d/s 比・Newton frame が未定義になる漏れを解消)。[02][03] w/x 座標 dilation
  を全廃(向きが逆・正しい向きでは raw jet に s⁵ 重み — R2 反例 ‖J⁵‖ ≍ s²)
  — **Fock ノルム正規化**に置換: RKHS 評価 sup ≤ C_R‖f‖_ℱ + 単位 ℱ-球面上の
  moving-center jet floor(背理法: 各 pattern の frame の strong 収束
  ((A″1)/A′-4)+ 極限 span 分類(W_c(3)/W′/FR-S1′ e^qΠ₅)+ RKHS jet 連続性
  で床)。FR-S1′ の消費を復活(P3 の limit span ⊆ e^qΠ₅)。

- v0.27.1(2026-08-19): R-BORD3 R1(blocking 5)適用 — 証明核を全面改稿。
  [01] 係数退化 × λ_n 射影発散の組合せ(R1 反例 span{e^p, qe^p, e^{q₀}})は
  **frame 係数の span 吸収**で処理(分類は距離 pattern のみ、係数は関与
  しない)。[02][03] 「極限を affine 変換で正規形へ」の reduction を撤回
  (h(ζ) = 0 で rescale が h を殺す欠陥)— **列の各項への compact chart 上の
  定量鎖(sup 上界 + moving-center head floor)+ 対偶**に置換。極限の Fock/
  limit span 所属は不要になり、FR-S1′ の消費も不要化(FR-S1″ は (A″1) chart
  連続性のみ消費)。[04] η = 1 主張を撤回し、pivot と ζ_n の不一致は**中心を
  chart の独立座標に含める**ことで解消。[05] K/z_c/Z₀ の型を自己完結に
  (merge/prune 前処理を課さない raw 公式)。FR-S1′ の「等号→包含」も修正
  (minor)。

- v0.27.0(2026-08-19): GC-5 着工(orange GO)— consult #13(Sol、
  `sol-tn3-route-consult.md`): TN-3 証明経路は α′(curve selection + 弧
  leading-term + BORD-3 消費)を採用、**BORD-3 を独立 packet として先行**、
  J⁵ は minimal sharp のまま維持(m > 5 への弱化は不採用)、β(Turán–Nazarov
  拡張)/γ(ODE 零点計数)は反証時の fallback。§8.10 GC-5-T0 BORD-3 を起草
  (sequence/moving-center 形、5 stratum 被覆表、topology 橋、chart 包含)、
  §4 台帳に GC-5-T0/T1 行を追加。

- v0.26.9(2026-08-19): GC-5 前診断 2 本の結果を §9 に記録 — SING-FRONTIER
  (係数消滅・gcd-jump plateau / confluent 帯内部のみ σ_eff ~ d³ = handoff
  定数 ε_G³ の設計入力、blocking 信号なし)、TN3-RATIO 新設(3 族 δ 対数列
  plateau + adversarial 崩壊なし — c_TN > 0 に整合)。実測ベンチマーク候補の
  pointer(PR #179 brief)を §9 末尾に追加。いずれも診断であり証明の代替では
  ない(TN-3 の GC-5 証明義務は不変)。

- v0.26.8(2026-08-19): **GC-4B.0 ADAPT31 受理** — R-GC4B0 R8 PASS(luna
  gpt-5.6-luna xhigh、fixed SHA `eee39bf`、blocking なし、29 tests 通過)。
  受理は**条件付き go の feasibility packet** として: AD-2 の定理文は
  「TN-3 成立 ⇒ N_T < ∞」の条件付き主張、AD-4 は条件付き go、TN-3 は §4
  GC-5 受理条件の blocking downstream obligation。これにより **go/no-go
  最小集合 {A.0, A.1, A.2a, A.3a, A.2b, A.2c(core+Z), B.0, C.0} は 8/8
  受理** — 第一段 go 判定の成立条件を満たす(判定記録は別途)。

- v0.26.7(2026-08-19): R-GC4B0 R7(blocking 2)適用 — [01] AD-2 の定理文
  自体を条件付きに訂正(「TN-3 が成立すれば N_T < ∞」— 証明状態注記のみの
  条件付けでは headline が無条件主張のままという指摘)。[02] claim-surface
  テストの FR §7 pointer 検査を (2c) 節切り出しに強化(文書全体の pointer
  では (2c) の pointer 削除を検出できないため)。

- v0.26.6(2026-08-19): R-GC4B0 R6(blocking 4)適用 — [01] TN-3 の位置付けを
  訂正: witness 生成義務と同列とした R5 の扱いを撤回し、**blocking downstream
  obligation** として §4 GC-5 受理条件に登録。AD-4 を**条件付き go** へ降格
  (TN-3 未解消の間 3|1 counting は未確立。反例が出れば B.0 撤回 = GC-4
  no-go 信号)。[02] z_c の型を閉鎖: z_c : K → 閉 chart 箱 ⊆ D̄(t₀, R_col)、
  tie 規則 = ≺ 辞書式、連続性は主張せず — jet ノルム 1 継承は compact 選択 +
  部分列 + Weierstrass(全階導関数の局所一様収束)で閉じる。[03] tagged union
  variant の「compact 型」主張を撤回(record 割当専用)— counting 用 compact
  空間は (2c) の K の閉包で、record domain と分離。[04] claim-surface テスト
  に F3′ 意味的検査を追加(FR §7 pointer の存在 + 固有式・profile の非再掲)、
  (2c) の F3′ 参照に pointer を付加。

- v0.26.5(2026-08-19): R-GC4B0 R5(blocking 4)適用 — [01] (iii) に W_c(3)
  適用前提(merge/prune 後ちょうど 3 相異 class・非零係数)を型として昇格、
  lower-arity route を明示。[02] raw exact-merge(実入力 — selector 以前に
  route)と counting 閉包の直径 0 blow-up face(jets 正規化極限対象)を分離。
  [03] (2c) を関数族ベースの 2 段分解に全面改稿 — 段 1(Z₀ 外・raw 連続族の
  Rouché 有限被覆)は無条件、段 2(Z₀ 近傍)は比較補題 **TN-3**(jet ノルム
  vs sup ノルムの一様比較)に条件付き。TN-3 は導出義務として GC-5 へ送る
  (候補経路: curve selection / Turán–Nazarov 型 doubling / 多項式係数 ODE
  零点評価。支持: 1-パラメタ弧解析・§9 TRIPLE-VALENCY 診断)。AD-2/AD-4/
  scope の主張文を条件付きに同期。[04] F3′ 再記述を FR 文書 §7 正本への
  pointer に統一(§3・§3.1・§8.9、v0.26.4 記載の表記修整を含む)、本文書を
  claim-surface テスト PR158_CLAIM_DOCS へ追加。

- v0.26.4(2026-08-19): R-GC4B0 R4(blocking 3)適用 — [01] (iii) の「deg ≤ 2
  prefactor」を F3′ 反例(正本: FR 文書 §7)により撤回し、**cluster 中心 jets 0..5 の
  ℓ² 正規化族**に置換(δ > 0 で W_c(3) が非全零を保証、δ = 0 まで連続延長・
  極限は球面上 deg ≤ 5 多項式 × 指数で ≢ 0 — jet cap 5 = D_W(3)・F3′ sharp)。
  [02] tagged union (iii) を jets 球面 ∈ ℂ⁶ + 直径 [0, 2ε_T] + 中心閉円板に
  (内部座標撤廃、直径 0 = exact-merge route)。[03] root list に「D(t₀,R_col)
  内部・相異・B の解析領域・R_col > 0 固定」条件を追加(外部根反例の排除 —
  (a)(b)(c) ⟺ unit が成立)。

- v0.26.3(2026-08-19): R-GC4B0 R3(blocking 4 + minor 1)適用 — [01] chain
  cluster(段 (3) 補集合の実体 — 直径 < 2ε_T の三角不等式)を (iii) の再正規化
  scale = cluster 直径で処理、[02] 計数半径を certificate の D̄(t₀, R_col) に
  一致させ外側 buffer R_out = 2R_col を導入、[03] tagged union の (ii) を ℂ³ に
  訂正 + 全 variant に閉値域(compact 型として閉鎖)、[04] root-coincidence
  witness を検証式 3 点(ord 一致・偏角計数一致・境界非零)で型化、[minor]
  AD-4 の数値再掲を §9 pointer に。

- v0.26.2(2026-08-19): R-GC4B0 R2(blocking 4)適用 — [01] counting の証明域を
  閉包 box の有限閉被覆に分離(半開 band は record 割当専用 — §8.7 (FL-0)
  方式)。[02] 3-class selector 述語表(d_min band 判定 + 第三 class 距離、
  段 (3) 補集合で網羅・排他)。[03] 非零性を球面 face の場合分けで補完
  (係数ベクトル非零 + W_c(3)/混合消去/単独項)。[04] V を商として定義し
  identity を root-coincidence witness で型化(§7.1 規約整合)、
  triple_membership_witness を chart label の tagged union に。[minor] v0.26
  履歴の Hurwitz 記述に撤回注記。

- v0.26.1(2026-08-19): R-GC4B0 R1(blocking 4)適用 — [01] A.2b からの「導出」を
  撤回し 3-class mini-atlas((i) plain / (ii) 片側 confluent divided-difference /
  (iii) 全 confluent、半開 band first-match)を本 packet 内に定義、luna 反例
  f_ε(0 退化)は再正規化 + **零点集合の scalar 不変性**で処理。[02] Hurwitz の
  不正確な言明を撤回し Rouché による**局所有界性**(R′ 円上非零 →
  N(g,R) ≤ N(f,R′))+ compact 有限被覆に置換。[03] triple_membership_witness を
  fail-closed 入力型として要求(導出義務は GC-5/GC-6 送り — 供給源の受理内容を
  超える主張を撤回)。[04] certificate 型に leading scalar s・monic P・
  deg r ≤ 2 明示・重複度付き根リスト・identity 検証 flag を追加(A.1/A.3a 整合)。

- v0.26(2026-08-19): GC-4B.0 ADAPT31 を §8.9 として起草 — (AD-1)
  TripleWeierstrassCert 型(fail-closed)、(AD-2) counting 補題(正規化 chart
  族の compact 性 + Hurwitz 上半連続性で N_T < ∞ — A.2b atlas を基盤に消費
  【注記(2026-08-19 追記): この Hurwitz 言明と A.2b 導出主張は R-GC4B0 R1 で
  撤回され v0.26.1 の Rouché/mini-atlas 版に置換済み】)、
  (AD-3) 供給源 2 系統(SPLIT4 tree triple / SIG-AUDIT radial 混成)の被覆、
  (AD-4) feasibility go 判定。§9 TRIPLE-VALENCY に数値結果(正規化 max 5、
  非正規化はスケール増大 — 非有界反例なし)を記録。

- v0.25(2026-08-19): **GC-4A.2c 確定** — A.2c-core 受理(R-GC4A2CCORE R4、fixed
  SHA `c0c9e05`)+ A.2c-Z 受理済み(`5ea87ec`)により、トップレベル A.2c(chart
  床・c_J = min c > 0)が component 両受理で完成。go/no-go 最小集合は
  A.0/A.1/A.2a/A.3a/A.2b/A.2c/C.0 = **7/8**、残り **B.0(ADAPT31)のみ**。

- v0.24(2026-08-19): **GC-4A.2c-Z 受理** — R-GC4A2CZ R3 ACCEPTED、fixed SHA
  `5ea87ec`(confluent Hermite Vandermonde・決定的 matching・SS 1/12・r_pole
  算術・NF-7 条件付き合成すべて検算通過)。core 側 R3(blocking 2 — stale
  (FL-7) label 3 箇所と Z/G 残骸の non-operative 化)を適用。

- v0.23.4(2026-08-18): R-GC4A2CZ R2(blocking 2 + minor 2)適用 — [B3] double
  root の列一致問題を **confluent(Hermite)Vandermonde**(対称座標の中心/
  判別式方向 = ζ^{−(n+1)} と (n+1)ζ^{−(n+2)} の微分列対、base 節点相異 +
  総列数 ≤ 4 ≤ 行数 5 で非特異)で解消。[B2] occurrence を (side, 値, 重複
  index) でラベル付けし辞書式最大 max-weight matching として決定化。[m1]
  単独根定数を M₀ に統一 + [r_pole, r₀) 帯 = Taylor box 担当を明記。[m2]
  §8.7 consult 記録を純 pointer 化。

- v0.23.3(2026-08-18): R-GC4A2CCORE R2(blocking 3)適用 — [01] 依存方向を
  「ZG-NF が core の generic (FL-6) を消費」の一方向に統一(NF-6 の逆向き参照
  文を修正)、[02] §8.7 目的文から global c_J を除去(core = per-box 供給)+
  FL-0 の旧 FL-7 参照を NF-7 へ、[03] FL-4 の Z/G 固有部と零点近接ブロックを
  historical/non-operative と明示(正本 = §8.8)。

- v0.23.2(2026-08-18): R-GC4A2CCORE R1(blocking 2 + minor 2)と R-GC4A2CZ R1
  (blocking 3 + minor 2)を適用 — core: [01] §8.7 の FL-7 を core 供給
  (FL-7′)に縮小し global c_J を §8.8 (NF-7) に一本化、[02] FL-6 を非 Z/G
  strata の generic 補題に scope 限定(依存方向 core → ZG-NF を明記)、[m1][m2]
  見出し・台帳の状態/依存を更新。Z: [B1] S_i 閾値を r₀ に統一(annulus gap
  排除)+ pole-face 床を結合評価(SS は小さい方の冪で下界 — ρ₂ 非依存)+
  r_pole = min(r₀, [24(M₀+1)]^{−1/3})、[B2] max-weight matching(exact 対
  重み 2 で最優先)+ multiplicity 付き occurrence multiset 型、[B3]
  **defect-kernel 補題の証明**: defect 全微分は n!ζ^{−(n+1)} の generalized
  Vandermonde(≤ 4 列・≥ 5 行・節点相異非零 ⇒ 単射 — unit 干渉は構造的に不在)
  ⇒ defect-normal に kernel なし、compactness は (v-d) 次元帰納で供給、
  [m1] consult 記録の技術骨格重複を §8.8 pointer に縮小、[m2] NF-7 を
  「core 受理前提の条件付き合成」に整合。

- v0.23.1(2026-08-18): §8.8 GC-4A.2c-Z ZG-NF を consult #12 骨格どおり起草 —
  (NF-1) 固定閾値 r₀/M₀/r_pole(循環解消)、(NF-2) bipartite 同時最大 matching、
  (NF-3) projective 因子正規化と片側 κ 評価(Remez 不要)、(NF-4) 正しい恒等式
  Φ_Q(x) = A₂Φ_Q(x′) + (A₁−A₂)B₁(x′) と exact jet defect による Δ_ZG 二分法、
  (NF-5) 補題 SS(1/12、3 ≤ n ≤ 8、初等証明)、(NF-6) strata 列挙・対称係数
  座標・defect-normal 横断性(既存 collapse 参照)、(NF-7) 最終合成。

- v0.23(2026-08-18): **Sol consult #12(Z/G 床の裁定)を §8.7 冒頭に記録し、A.2c を
  component 分割** — A.2c-core(W_CONFL・mixed・collapse・Z/G 以外)と A.2c-Z
  (ZG-NF: 同時 matching + projectivized defect、§8.8 起草予定)。§4 台帳を 2 行に
  分割。トップレベル A.2c は A.2c-Z 完了まで未受理(「条件付き受理」とは記録
  しない — Sol 裁定)。no-go 評価 amber(中低 → 中)。R14 の 6 blocking のうち
  Z/G 固有分は A.2c-Z の全面書き直しに吸収、core 側は次 round で査読。

- v0.22.11(2026-08-18): R-GC4A2C R13 findings(blocking 8 + minor 1)適用 — 構造的
  鍵: **(ZF-1) により collar 内零点は P̃ 由来 ≤ 2/side・計 ≤ 4** — cluster は高々
  2 元で多重スケール階層は生じない。[01] first-match 順序(4a exact → 4b same-side
  → 4c cross-side)。[02] 「同符号強め合い」三角不等式を撤回し、2 元 cluster の
  **連続 2 指数評価** max(|xⁿ+1|, |x^{n+1}+1|) ≥ 1/4 に置換。[03] S_small の
  形の分類(空/単独/same-side 2 元)+ r_pole に band 上限 ε_G/2 を追加(幾何的
  保証)+ M の有限性根拠。[04] C_pert の明示(C_jet = Cauchy、C_box = 乗法
  sup-norm 摂動)。[05] η ≳ κ 帯の被覆を摂動補題から gcd-jump stratum tube
  ((v-d) 帰納の正式な一員)に移管。[06] x∖pair = 因子除去の低 deg-branch box、
  base case = collar 零点 0 個。[07] Z/G proof box を Taylor box に正式再構成
  (C₂ は Taylor box 上の sup — pole zone は直接床で proof box 外)。[08] slice
  変換を線形床→線形床の形で書き直し。[minor] B_CONFL status 注記(正本 = §8.7
  (FL-2)、§8.6 の「目標」表記は受理時点のまま不変)。

- v0.22.10(2026-08-18): R-GC4A2C R12 findings(blocking 4 + minor 2)適用 — [01]
  零点近接を §8.6 routing と整合する 3 分割に再構成(相殺は cross-side のみ —
  same-side は同符号で強め合い Z sub-box でも発散 genuine)。[02] 定量的発散
  (remainder 上界 M の有限性根拠 = band 分離 + (ZF-1) collar 有界 + jets ≤ 9 のみ
  必要、閾値 r_pole = (2M)^{−1/3})。[03] G-box を摂動補題に格上げ(cross-side 対 =
  unit 因子 1 + O(η)、φ・κ とも η-摂動、零点個数の有限帰納で低 box の床へ移送、
  半開 band で排他的)。[04] Z-core を pole zone(直接床 φ ≥ M — Taylor 不要)と
  Taylor zone(C₂ 有限 — tube 帰納の適用域)に分離し FL-6 との衝突を解消。
  [m5] slice 変換式(φ 不変・κ 1 次同次 ⇒ 損失は s_max の 1 乗 — 旧 (定数)^9 は
  撤回)。[m6] §4 A.2c 行の B_CONFL 記載を「正本 = §8.7 (FL-2)、status = state 列」
  に統一。

- v0.22.9(2026-08-18): R-GC4A2C R11 findings(blocking 2)適用 — [B2] 旧「P 閉箱の
  面」列挙の残骸を撤回(境界は anchor 円板球面のみ)、C_i の c_a = 0 面の routing を
  joint 球面の対称 face として明示、§8.6 受理済み ‖·‖_∞ 正規化と proof cover の
  ℓ² slice の norm 同値変換を明記。[B4] 「ζ_j → 0 で必ず発散」を撤回(モーメント
  相殺反例 — 零点対距離 ε^{N+1})し、selector band 分割に置換: Z-box core(零点
  相互分離 ≥ ε_G band)では相殺 partner が不在で発散 genuine((0,∞] 値連続)、
  collision 帯は G/D box の divided-difference/divisor 座標が相殺後の有限値を
  正則値として扱う — 被覆は半開分割で排他的。

- v0.22.8(2026-08-18): R-GC4A2C R10 findings(blocking 5 + minor 2)適用 — [B1]
  主張域参照を v3 に統一 + 型不変条件(v2/v3 の α 同一値、α_k = p_k/λᵏ・p = T₂u・
  global λ への依存を field 制約として明示)。[B2] C 家族の scale データを
  **joint ℓ² 球面**(plain 係数 + prefactor 係数を同一球面で正規化 — P_i = 0 と
  c_a = 0 が同種 face に統一、旧「P 閉箱の面」列挙を撤回、P_i = 0 face の
  routing(残存 class の再正規化 + label drop)を定義)。[B4] C̃ の正規化を
  ℓ²(degree-drop 面でも定義)に変更、面延長補題の値域を **[0, +∞] 値連続**に
  修正(ζ_j → 0 は principal part 発散側 — 床に無害、compactness は正値性 +
  下半連続で走る)。[m1] §4 A.2c 行の「terminal chart」表記を structural proof
  box に同期。[m2] C 家族 joint 球面の norm 同値定数(≤ √6)を (6-iv) に補記。

- v0.22.7(2026-08-18): R-GC4A2C R9 findings(blocking 3 + minor 1)適用 — [B1]
  GCRouteRecord-v3 を正式宣言(α_k := p_k/λᵏ の等式を型定義に内蔵、flag
  |α_k| ≤ R_Q/2、v2 不変・強化方向の versioned 拡張)し、主張域 = 「v3 record が
  生成し得る配置」と厳密化。[B2] ambient を box 家族別に分離(plain 家族は
  P 因子なし・実次元 19、C 家族は P も ℓ² 球面・実次元 30 — (0,0) 零面を球面で
  排除、片側零は support-drop stratum)。[B4] Z/G jet map を log 微分の
  scale-free 形で評価(C_i′/C_i は係数 scalar 不変 — R9-B4 の ε 倍反例は jet 値に
  影響しない)、分母下界は正規化 C̃_i に対する collar 距離 + unit 有界性のみ。
  [m1] collar 距離の表記を正規化座標 |ζ_j| ≥ λρ/13 に統一。

- v0.22.6(2026-08-18): R-GC4A2C R8 findings(blocking 3)適用 — [B1] C_p の解析的
  supply chain 主張を撤回し、band 所属を **fail-closed witness の定義的保証**に
  還元(margin 版 q_band_witness-v3 を versioned 拡張で宣言 — 境界 stratum は
  域上空(定義的)。充足可能性は GC-5/GC-6 の義務として scope に明示)。[B2]
  ambient を ℓ² 球面 slice に変更(tie 面問題回避、N_amb = 31 明示)、境界 strata
  を列挙、gcd-jump 条件を **t₀ での座標消滅(線形条件)**に簡素化(d₀ は点での
  ord — subresultant 撤回)。[B4] 面延長補題を box 家族別に分岐(M/R/S/D = ε_Z、
  Z/G = divisor 除去後 C_i(t₀) と collar 距離・unit 有界性による下界)。

- v0.22.5(2026-08-18): R-GC4A2C R7 findings(blocking 5)適用 — [B1] 主張域を
  A.2a-admissible 窓上の非終端配置に明示(u の branch は A.2a 決定で固定 ⇒ p(x)
  一価 — 円筒 quotient は撤回、𝒬_band は §8.6 の ℂ³ polydisc のまま)、C_p の
  supply を実 interface(位相差 ≤ 2 + log(P̃比)/log(V比) の collar Cauchy 評価
  (zf_witness/divisor_record)+ |u| の record witness)に接続。[B2] 固定 compact
  ambient X_amb の明示 + 離散 label による局所閉有限分割 + frontier 型別の
  余次元表(gcd-jump は subresultant 型多項式 S_k、恒等零でない解析関数の零集合
  = 次元 strict 減)。[B4] 「終端 box 評価」を撤回し**面延長補題**で置換: φ は
  log の定数・二次成分を T₂ が exact に消すため、κ は min-sup の連続性により、
  ともに box 閉座標域全体へ連続延長 ⇒ 床は閉域全体で成立し被覆は有限 compact 和
  (renormalize 間比較も不要 — intrinsic 量)。[B3a] 被覆段落の撤回済み c_side
  依存を除去(R6 との矛盾解消)。[B3b] κ の Lipschitz 性の証明を supply(compact
  上の導関数上界 + min の 1-Lipschitz 性)。

- v0.22.4(2026-08-18): R-GC4A2C R6 findings(blocking 3 + minor 1)適用 — [B1]
  incidence を内在的 fitted p(x) = T₂u で定義(min 選択・canonical strip を撤廃、
  α₀ は Φ_p の 2πi 不変性により円筒 ℂ/2πiℤ 上の量 — 半開 strip の非 compact 性
  minor も解消)、係数比 gap の supply 元を A.0/A.1 held-cell 有界性 witness に
  変更(未定義 ε_band 依存を撤回)、C_p := max(2, C_H + 2π)。[B2] stratification を
  raw 係数の固定 ambient に変更(P̃/deg 分枝は派生量 — coprime 自己矛盾を回避)、
  gcd-jump は subresultant rank 条件で proper 性を証明。[B4] side 全滅面の
  κ ≥ c_side 主張を撤回(交差退化の反例 — R6-B4)し、終端 box 評価方式
  (boundary_routes 有限鎖の終端で全退化が box 正規化により解消 — skip-(3)
  first-match の返す box)に置換。

- v0.22.3(2026-08-18): R-GC4A2C R5 findings(blocking 4 + minor 1)適用 — [B1]
  canonical strip(Im α₀ ∈ [0, 2π))で incidence の 2πik 周期を切り、C_p を明示式
  (α₂,α₁ ≤ 2 × 箱半径、|Re α₀| ≤ log(1/ε_band))に置換(Cauchy 評価の宣言を撤回)、
  R_Q := 2C_p の §8.6 整合(存在宣言のみ受理・値指定は緩む方向の拡張)を明記。
  [B2] frontier 型別の次元表(追加方程式 × 拘束される自由パラメタ × proper 性根拠)
  で dim strict 減を証明。[B3] **mixed C_i box の内部に QR 点が存在しない**こと
  (3 相異 class の prefactor 付き独立性で全係数零)を証明し、mixed 型 collapse を
  不要化(d₀ = 2 比較懸念も消滅)。[B4] 床の定義域を非終端(r ≥ 2・両 side 非空)に
  限定、side 全滅面には Z_QR が接近しない(|e^Q| ≤ e^{3R_Q} 有界 ⇒ κ ≥ c_side > 0)
  ことを証明、intra-side 係数面は intrinsic 量の chart 非依存性で box 跨ぎ移送。
  [m1] §8.7 の数値再掲を削除(authoring location = §9 のみ)。

- v0.22.2(2026-08-18): R-GC4A2C R4 findings(blocking 3 + minor 2)適用 — [01][02]
  (6-v) を精密化: (v-a) R_Q := 2C_p の宣言で Q-band 境界 strata を空に(tangent
  cone 場合分けの循環懸念を根絶)、(v-b) 帰納順序を A.2c 内部の **stratum 次元**に
  変更(frontier は追加の閉条件で dim strictly 減 — §8.6 rank との混同を解消)、
  (v-c) collapse 二分法が全 frontier 型(gcd-jump/degree-drop/support-drop)で
  成立することを明記、(v-e) 一様 Taylor 定数 C₂ の定義。[03→R4-03] proof box を
  K_{C,k}(d₀ 分枝のみ — σ は Z_QR 内部 stratification の label に降格、Q-band
  face 添字は (v-a) で不要化)の**有限閉被覆**に変更し、一意割当を撤廃(床は
  box ごとの主張なので被覆で十分 — 被覆補題)。[m1] QC-TRANSV の数値再掲を削除。
  [m2] FL-7 の合成対象を structural proof box のみに明記(Q_C 除外)。

- v0.22.1(2026-08-18): R-GC4A2C R3 findings(blocking 3 + minor 2)適用 — [01]
  (6-iii) を stratum 別に修正: regular stratum は pair ごと collapse で 2 指数
  deg ≤ 2 系(prefactor 定数なので P·δq 上昇なし)→ W_CONFL bound 6 < 10、
  C stratum は 1 指数 Π₄ → ord ≤ 4 < 10。[02] (6-v) を有限 poset 上の tube 帰納に
  改稿(基底 = 閉 strata、帰納段 = frontier tube を除いた compact 部で σ₀ > 0、
  被覆と定数移送を明示)、SING-FRONTIER を「open no-go」から「帰納の数値検証
  (診断)」に再位置づけ。[03] (6-i) 接空間式を smooth stratum 内部・非特異
  branch に限定(境界は tangent cone — frontier stratum 送りで (6-v) は不使用)。
  [m1] skip-(3) first-match による proof cover への写像と網羅補題、K_{C,d₀,σ,f}
  記法。[m2] QC-TRANSV の authoring location を §9 に一本化、DEG4-SHARP の
  「QR 横断に現れない」を (6-iii) 依存の裁定として明示。

- v0.22(2026-08-18): Sol consult #11(confluent-QR 角の裁定)適用 — §8.7 を
  stratified transversality architecture に改稿: (FL-0) proof cover の selector
  からの分離(Q_C は簿記専用に降格、(support, deg, d₀, QR pairing σ, Q-band face)
  の有限細分、零集合一致 {φ=0} = {κ=0}、frontier の rank 帰納)、(FL-2)/(FL-2b) の
  床変換の結論を「Φ_p ≡ 0 ⇒ κ = 0」に訂正(「係数全零」は誤り — W_CONFL の役割は
  零集合分類)、(FL-6) を 6 段に改稿(incidence 接空間の陽式・rescaling ⊂ T Z_QR
  (⊕ は二重計上で撤回)・stratum 分類・**QR collapse による核特徴づけ
  (δΦ_p = e^qR、R ∈ Π₄ ⇒ ord ≤ 4 vs 橋 ord ≥ 10)**・‖c‖₂ slice・相対床)、
  §9 に DEG4-SHARP(sharp = 2d+2、d=4 の 10 は QR 横断に現れない)と
  SING-FRONTIER(残存 no-go test、A.2c 受理後最優先)を登録。

- v0.21.2(2026-08-18): R-GC4A2C R1 findings(blocking 5 + minor 2)適用 — [01] FL-4 の
  モーメント Vandermonde を撤回(unit-jet 相殺・重複度を扱えない)し「Z/G 内点 =
  genuine 配置の座標表示 ⇒ FL-1 適用、固有の極限対象クラスなし」の帰着に置換。
  [02][05] FL-6 を 5 段の局所商空間証明に全面改稿(Z_QR の W_c(4) 対形成による明示
  パラメタ化、ker J = T Z_QR ⊕ rescaling の W_CONFL 特徴づけ(Q₀ 選択写像不使用)、
  法束球面の compactness、κ の Lipschitz 上界(下界不要)、C² 一様 Taylor)。FL-0 に
  (chart, d₀) 対ごとの床と φ の連続性根拠、Q_C の κ=0 除外を明記。[03] gcd 記号を
  A.1 に整合(D = gcd(P₁,P₂)、P̃ 互いに素、deg P̃ ≤ 2 − deg D)。[04] FL-5 に exact
  極限写像(D: E_i 線形収束、S: cosh/sinh 恒等式 + weighted witness 一様収束 →
  FL-2b 対象)を供給し QR5 外部参照を撤去。[06] T 単射性の a = 0 分岐と c₄ = 0 枝の
  訂正。[07] scope の「C 系」表記衝突を解消(dispatch 経路 B/C と C chart は別物)。

- v0.21.1(2026-08-18): §8.7 起草直後の self-review 修正(査読前)— d₀ の構造的
  上界を 2 に訂正(deg gcd(P̃₁,P̃₂) ≤ 2 — v0.21 の「≤ 3」と書きかけ文は誤り)、
  (FL-2)/(FL-2b) の床変換を d₀ 場合分け(gcd 除去で reduced prefactor 次数が
  d₀ だけ下がる: d₀=1 ⇒ deg≤1 bound、d₀=2 ⇒ 定数 ⇒ W_c(r))で全ケース直接
  閉鎖に書き換え、(FL-4) の short-range 委譲を撤回(d₀ ≥ 3 生成禁止)。

- v0.21(2026-08-18): GC-4A.2c CONFL22 ドラフト起草(§8.7)— (FL-0) 床の統一形式、
  (FL-1) genuine 配置(compactness + EX-3/EX-4 + W_c(r))、(FL-2) **W_CONFL(2,2) v2 の
  消去法証明**(1 回微分の交差消去 + 次数勘定 + 補題 EL、B = 6 / deg≤1 は 4 —
  fixture ⑥ の sharp 値と一致)、(FL-2b) 片側混合系の逐次消去(ord ≤ 8)、
  (FL-3) W_c(r) 帰着、(FL-4) Z/G(collar の E-零点排除 → ≤4 極の 7 連続モーメント
  Vandermonde + d₀ ≥ 4 生成禁止【注記(2026-08-18 追記): この Vandermonde 論法は
  R-GC4A2C R1 [01] で撤回され v0.21.2 の帰着に置換済み】)、(FL-5) D/S 低 arity
  帰着、(FL-6) Q_C
  transversality(exact QR の位相対形成 → 線形化が 2-class deg≤2 系に collapse →
  W_CONFL 適用 + σ_eff compactness。QC-TRANSV 数値診断を §9 に登録)、(FL-7) 合成
  c_J = min c_C > 0(K = 1)。§4 A.2c 行 → drafted。

- v0.20(2026-08-18): **GC-4A.2b 受理** — R-GC4A2B R9 ACCEPTED、fixed SHA `a2302f3`
  (blocking/minor なし、8 責務 8/8)。§8.6 は以後 immutable(status 注記を除く)。
  go/no-go 最小集合の受理状況: A.0/A.1/A.2a/A.3a/A.2b/C.0 = 6/8、残り A.2c・B.0。

- v0.19.7(2026-08-18): R-GC4A2B R8 findings(blocking 3 + minor 1)適用 — [B01]
  R7 の 4 項恒等式論法は Φ_Q の向き(e^Q は B₂ 側)を取り違えており撤回。sup ノルム
  化した (6b) では κ = 0 が一致定理で関数レベルの Φ_{Q₀} ≡ 0 を与えるため、
  −B₁/B₂ = e^{Q₀} ⇒ u = Q₀ + 2πik ⇒ v ≡ 0 の**直接論法**に全面置換(chart 場合分け・
  L0・有理性がすべて不要になったことを明記)。[B04] boundary_route_chain の
  rank_after を union 型(∪ {exit})にし、終端 entry(exit-v0/exit-low-arity)は
  strict 降下条件の対象外・chain 終端と定義。[B05] 段 (4) の段内順序(4a exact →
  4b ε_Z → 4c ε_G)、段 (6) の λ_i 定義(pair 内差の weighted max — global λ と別物)、
  段 (7) の index tie-break を追加。[minor] v0.19.5 の撤回済み有理式主張に追記注記。

- v0.19.6(2026-08-18): R-GC4A2B R7 findings(blocking 5)適用 — [B01] **数学的訂正**:
  V_i = E(z_i) は超越的整関数で v0.19.5 の「多項式比 = 有理式」主張は誤り(撤回)。
  confluent (6c) は z₁z₂ 払いの 4 項指数多項式恒等式 + L0 型完全対消滅の場合分け
  (pairing 2 通り、E(−z) = e^{−z}E(z))で v ≡ 0 を再証明。[B02] κ = 0 を exact QR
  exit として分離(Q_C 適用域 = 0 < κ < ε_Q、0/0 排除、route 表に行追加)。
  [B03] α(Q₀) を chart 座標から record 注記に降格(網羅性補題は structural 座標 +
  κ の連続量のみで走る — 選択写像の連続性不要)。[B04] GCChartIdEnum(21 値)/
  FaceIdEnum/rank 型 + strict 降下 flag で record schema を完備化。[B05] selector を
  first-match 方式の段別 predicate 表として完備化(網羅性 = 段 (8) 補集合)。

- v0.19.5(2026-08-18): R-GC4A2B R6 対応。**工程ミスの記録**: v0.19.4 の適用スクリプトが
  途中 assert で write 前に停止し、[B04 の一部]/[B05]/[B06]/[B07]/[B08] が
  ディスク未反映のまま R6 に出た(v0.19.4 の版履歴記載は先行して書かれており不正確
  だった — 本版で実体を適用)。加えて R6 新規 findings: [R6-04] Q_C jet map の κ 付き
  再定義の残骸を raw 𝒥_n に統一、[R6-06] confluent (6c) の式に V_i を含めて修正
  (P₁V₁/P₂V₂ も有理式 — 補題 EL の適用は不変)、[R6-07] Q₀ の決定的 tie-break
  (argmin compact 上の辞書式最小)を定義。

- v0.19.4(2026-08-18): R-GC4A2B R5 findings(blocking 8 + minor 2)適用 — [B01] R_Q を
  global 定数に、[B02] p(t) と Q(y) の座標接続(α_k := p_k/λᵏ)で witness を型付け、
  [B03] κ の定義を係数ベクトルから閉円板 sup ノルムに変更(merge 次元問題の根絶、
  一致定理で κ=0⟺Φ_{Q₀}≡0)、[B04] 𝒥_n := v⁽ⁿ⁾/λⁿ に一本化(κ は床の式の側)、
  [B05] boundary_routes 全列挙表 + r≤1 exit を jet/overlap 契約から除外 + r/d₀ 単調性
  明示、[B06] GCRouteRecord-v2(q_band_witness/zero_flag_witness/boundary_route_chain
  の型)を versioned 拡張として宣言、[B07] anchor 差座標を値域表・N-2 表に波及、
  [B08] ε_Z を selector 定数列と stage (4) 述語に実装。

- v0.19.3(2026-08-18): R-GC4A2B R4 findings(blocking 5 + minor 1)適用 — [01] 𝒬_band の
  閉 polydisc 明示 + `q_band_witness`(p ∈ 𝒬_band の fail-closed 型保証)+ κ の連続性/
  min 到達(chart 別固定次元)+ κ=0⟺v≡0 の双方向証明(confluent 側は補題 EL)、
  [02] QR-near 述語 = (κ < ε_Q) の定義的下限、R_C を diagnostic に降格し κ_C := κ∘param_C
  (恒等)、[03] λ_C := global λ に統一 ⇒ K_λ = K_κ = 1・global K = 1(overlap 移送無損失、
  実値表)、[04] anchor を ≺(Re, Im 辞書式)の一意最小 class として決定的に定義、
  【注記(2026-08-18 追記): 本版の R6-06 対応に含まれた「P₁V₁/P₂V₂ は有理式」主張は
  誤りであり v0.19.6/v0.19.7 で撤回・置換済み】、
  [05] D3 を閉円板に修正(E_i = 0 は boundary route)+ 網羅性補題に rank (r, 9−d₀) の
  strict 降下による境界鎖の停止証明 + M_r jet map(ε_Z 下限)供給、[06] status surface
  同期(R5 査読対象)。

- v0.19.2(2026-08-18): R-GC4A2B R3 findings(blocking 5)適用 — [01] κ の統一親定義
  (band 内二次 gauge 上の最小化 — 全 chart 共通、κ_R ≡ 1 規約を撤回)、[02] 遷移損失を
  K¹⁰ に訂正 + λ_C の定義と overlap certificate の実体化、[03] C^{(2)} sub-chart の
  正式登録(β 判定不等式・半開規約・閉箱)、[04] §4 A.2c 行と chart 表を W_CONFL v2
  (deg ≤ 2、B_CONFL = 6)に同期、[05] gauge anchor(lexicographic 最小 class)の明示。

- v0.19.1(2026-08-18): R-GC4A2B R2 findings(blocking 5 + minor 1)適用 — [R2-01]
  係数正規化を ‖c‖_∞ = 1 球面へ変更(pivot=1 の非コンパクト性を撤回)+ 座標値域表 +
  band 半開規約、[R2-02] R_C を全 8 chart 家族で具体化 + fail-closed 未固定禁止 +
  overlap/遷移比較補題(隣接対 ≤ 7、K 比)、[R2-03] jets の chart 非依存性による遷移
  恒等式(床の移送 ≤ K⁹ 損失)、[R2-04] Z/G chart の jet map 供給(C_i(t₀) ≠ 0 exact +
  log principal part 公式)、[R2-05] **prefactor gate を二分岐に弱化**(affine-dominant
  deg ≤ 1 / quadratic-degenerate corner deg ≤ 2 — luna の反例 β = ΔB + ΔA·t₀ ≈ 0 を
  受諾)+ W_CONFL v2(deg ≤ 2、sharp 目標 6 — 数値 200/200、**A.2c は消去法必須で
  難度上方修正**)、[R2-06] 実験台帳の crude ≤ 11 表記を v2 結果に同期 + 本 resolution
  対応の記録。

- v0.19(2026-08-18): consult #10(Sol — A.2b アーキテクチャ裁定)により §8.6 を v2 へ
  全面改稿: 大域 X̄/metric/大域 J を撤回し QR5 P2 型の有限 chart atlas へ(merge-first
  前処理で λ > 0、ChartSpec 8 家族、ζ = λ(z−t₀) の collar scaling 訂正、gcd-transition
  record と jet range 埋め込み、決定的 selector + 部分列網羅性補題、chart-local κ_C と
  overlap 比較、chart 別 jet map、confluent prefactor deg ≤ 1 gate の証明、
  W_CONFL(2,2) statement 確定(crude ≤ 7・sharp ≤ 4 骨格))。R1 の 6 blocking は
  全てこの再構成で responsibility が固定された。

- v0.18(2026-08-18): GC-4A.3a accepted(R-GC4A3A R2 PASS、fixed SHA `926093c` — 最小集合
  6/8)。§8.6 GC-4A.2b JF9-NORM draft — global scale λ(weighted 座標 max、λ > 0)、
  adapted residual κ(QR locus への距離 — jet 逆算禁止)、compact 配置空間 X̄
  (confluent 面は divided-difference chart で付加)、境界面 closure 表(10 面)、
  A.2c への修正床 statement 宣言(J ≥ c_J·κ)。

- v0.17.2(2026-08-18): R-GC4A3A R1 findings 適用 — [01] D1/D2 の z=0 を実部勘定
  (collar 上 |Re z| ≥ 7/8)で閉鎖、E 零点の純虚性による除外表現に修正、[02] 帯上
  drift の Taylor 根拠を明示、[03] zf_witness を invariants 付きの型付き契約に、
  [04] scope に「D の零点は d₀ で保持(collar 対象外)」を明記。

- v0.17.1(2026-08-18): §8.5 (ZF-2) の鳩ノ巣を狭義判定で厳密化(各零点の排除 ≤ 3 窓、
  境界配置込み。draft の導出痕跡を除去)。
- v0.17(2026-08-18): GC-4A.2a accepted(R-GC4A2A R2 PASS、fixed SHA `5bb69af` — 最小集合
  5/8)。§8.5 GC-4A.3a PBK22-ZF draft — V 単位の graded 零点自由 collar(h_V)、
  SN-2|2 鳩ノ巣(N_A = 13、dist ≥ ρ/13 の source 窓)、zf_witness 出力契約。

- v0.16.1(2026-08-18): R-GC4A2A R1 findings 適用 — [01] (b) を「定数差(c=0 一致を
  含む constant-gauge equivalence)」に拡張し網羅化(v0.16 の「exact 一致」表現を上書き)、
  [02] 三角再帰を (n+1)b_{n+1} = Σ ℓ_j b_{n−j} に訂正(B=e^s 検算付き)+ u 係数式の
  添字修正、[03] W の連結性(区間)を明記。

- v0.16(2026-08-18): §8.4 GC-4A.2a JF9-EXACT draft — Taylor gauge(v = u − T₂u)、
  橋の恒等式 Φ_p = De^pC₂(1−e^v)、消滅次数の橋(ord ≥ d₀+N+1)、有限 m 二分岐
  (v ≡ 0 の二次比枝 or jet 3..9−d₀ 非全零 — shifted 一致は exact merge で W_c(c′) へ、
  全相殺は v ≡ 0 に回収)、jet の exact 三角再帰。

- v0.15.1(2026-08-18): JF-NONCOMPACT fixture ⑥ の初期結果を記録(confluent (1,1) 面の
  genuine ord ≤ 4 — no-go 信号なし。診断)。

- v0.15(2026-08-18): consult #9(Sol — JF₉ 設計)反映: 生 JF₉ の反例(二次比枝)と
  修正 target(v ≡ 0 or 横断残差 κ 床)、Φ_p 橋(ord ≥ d₀+N+1、予算は ord_{t₀}D)、
  confluent 面の主境界性と W_CONFL(2,2) 義務、A.2/A.3 の循環解消再分解
  (A.2a/A.3a/A.2b/A.2c/A.3b — go/no-go 最小集合を更新)、JF-NONCOMPACT の
  boundary-continuation fixture 6 本。

- v0.14(2026-08-18): GC-4A.1 accepted(R-GC4A1 R2 PASS、fixed SHA `50a4e45`)。
  最小集合 3/6(C.0・A.0・A.1)。次 = A.2 JF₉(設計 consult #9 → draft)。

- v0.13.1(2026-08-18): R-GC4A1 R1 findings 適用 — [01] g を ℂP¹ 値有理型 H の連続関数
  G(H) として再定義(共通零点で well-defined、恒等式は共通零点外で exact、検算例付き)、
  [02] c₁ の standing ceiling (0, 10⁻²] を PBK22 用に独立宣言(場合分けの排反・網羅を
  任意の c₁ で保証)、[03] divisor_record の cell 局所性と境界規約、[04] lead 下界は
  「候補解消経路」に訂正(obligation は A.2 受理まで open — v0.13 の「解消経路」表現を
  本版で上書き)。

- v0.13(2026-08-18): GC-4A.0 accepted(R-GC4A0 R4 PASS、fixed SHA `742c96a`)。
  §8.3 GC-4A.1 PBK22-F2 draft — double F2、対称正規化恒等式 g = |1+H|/max(1,|H|)
  (exact 天井 2)、case (a)/(b)/(c-ii) の初等完結、divisor 層別(共通因子の exact
  相殺 g = g̃、片側零点の排除観察、lead 下界 obligation の構造的解消経路)、
  深平坦窓の u-形。

- v0.12.3(2026-08-18): R-GC4A0 R3 findings(BLOCKED)適用 — [R3-01] accepted §7.1 を
  逐語復元し、拡張を versioned schema(GCDomainSchemaEnum-v2 = v1 + D-PBK-22v2/31v2/Mv2、
  resolved 行は v2 のみ使用・v1 凍結)へ変更、[R3-02] bi-graded に 0 < C_BRF < ∞ の
  正値性拘束、[R3-03] s_i(m) → 0 の入力仮定(SPLIT4 の child 形成から)を明記し
  閾値の非空性を根拠づけ。

- v0.12.2(2026-08-18): R-GC4A0 R2 findings 適用 — [R2-01] §7.1 canonical schema 表へ
  child_collision_witness_i を追補マーカー付きで反映、[R2-02] 一般 w_i child の witness
  型(全内部対の差分列挙)、[R2-03] 差分の座標束縛(§6 共通 gauge 後)、[R2-04]
  C_led := 3C_BRF の導出と正値性、[R2-05] BRF 閾値を m_BRF0/m_BRF1/m_BRF に改名
  (§6.3 の m₁ との衝突解消)。

- v0.12.1(2026-08-18): R-GC4A0 R1 findings(blocking 5)適用 — [01] 閾値を δ/(32C_led)
  へ(pair 数 2 の係数)+ 吸収算術の明示、[02] m₀/m₁ を eventual 量化(∀m ≥ M)へ、
  [03] pair 別 collision witness の定義と D-PBK-22/31/M への key 追加、[04]
  recenter_witness を cell 粒度の有限 map 型へ、[05] GCCostSpecEnum の closed-world
  新設と GCRouteSpec への結合明記。

- v0.12(2026-08-18): GC-4C.0 accepted(R-GC4C0 R3 PASS、fixed SHA `aa95124`)。
  §8.2 GC-4A.0 PBK22-BRF draft — 勾配評価・held 化 cell cover(sup|η̃| < 1/8 検証)・
  共通細分 graded 勘定(N_cell ≤ 19(1+Λ₁+Λ₂))・ray-wide ledger(≤ 3(sT + s²T²))・
  budget 吸収(m₀′ 存在)+ §8.2.5 spec 追補(bi-graded cost variant、recenter_witness、
  二重計上禁止)。

- v0.11.2(2026-08-18): R-GC4C0 R2 findings 適用 — [R2-01] §4 台帳 GC-4C.0 行を
  8 signature 表記へ同期、[R2-02] tie-break を孤立交差点・cell 境界帰属まで拡張、
  [R2-03] η̃ の正式定義(FR の η^C と対応)を記号定義に追加。

- v0.11.1(2026-08-18): R-GC4C0 R1 findings(blocking 6 + minor 2)適用 — [01] signature を
  t₀ 定義 + margin 安定性証明へ、[02] 原子レベル 8 signature に統一・2|1|1 を GC-4C
  endpoint に復元・dispatch 完全表・B.0 の供給源 2 系統化、[03] W_c は ord 上界のみで
  lead 下界は open obligation と訂正(A.1/A.2 + GC-3 改訂先行)、[04] 19 cell と bi-RF
  graded 細分の分離(共通細分の graded 勘定、FR 条件 2 は A.0 義務)、[05] go/no-go の
  二段階化(「go 確定」撤回)、[06] held = 値条件・RECENTER 後 dispatch と記号定義、
  [07] tie-break、[08] AUTO-HELD-22 の正本一元化。

- v0.11(2026-08-18): consult #8(Sol — GC-4 証明設計)を反映: GC-4 を A.0–A.6/B.0/C.0 に
  分解(§4 台帳)、go/no-go 最小集合 = {A.0–A.3, B.0, C.0}(§1 改訂)、§8 設計記録
  (held 自動性の棄却 AUTO-HELD-22 + bi-RF 修復)、§8.1 GC-4C.0 SIG-AUDIT draft
  (12 signature 列挙、dispatch 条件固定、irreducible endpoint、transition 有界性の計数
  証明)、実験台帳に反例仮説 6 本追加。

- v0.10(2026-08-18): GC-3 accepted(R-GC3 R4 PASS、fixed SHA `dc6cac9`)。次 = PBK22-ADV
  実験(GC-4A feasibility 入力)→ GC-4A/B/C。

- v0.9.1(2026-08-18): R-GC3 R3 findings 適用 — [GC3R3-01] D-PBK-31/M の collision-scale
  witness を明記(「同上」全廃)、[GC3R3-02] GCRouteSpec 表を列定義付きで実体化
  (resolved 0 行、追加は GC-4 受理と同時のみ)。
- v0.9(2026-08-18): R-GC3 R2 findings(3 blocking)適用 — [GC3R2-01] GC 側 authoring
  構造の新設(GCRouteSpec 表 = §7.1 唯一 authoring、GCRouteRecord の arity 判別
  node_functions、GCCoverageManifest)、[GC3R2-02] ChildCertificate source_ref を
  5 要素 tuple で実在資産 1:1 に(N-P3 `f86acae`、W2 `a0fcd10`、K2 `eb1804a`、
  FR-S1′ `ed25401`、FR-S1″ `61111cc`、FR-S4c `b6bbe01`)、[GC3R2-03] D-PBK-31/M の
  key 完全列挙 + deep_vanishing_witness の型・検証規則・schema 結合・closed enum。
- v0.8(2026-08-18): R-GC3 R1 findings(8 blocking)適用 — §7 を closed-world 型拡張へ
  全面書き直し: [GC3-01] GC 拡張 enum(GCCategoryEnum/GCArityEnum 等、新設 3 category は
  unresolved 登録)、[GC3-02] 記法分離(η_dw)と FR の (I_k,J_k,ε_chain) への統一、
  [GC3-03] ChildCertificate を実在資産と 1:1 の variant 表に(K2/W2 は jet frame +
  強形包絡 — J^d-SVD ではない)、[GC3-04] provenance 分離の fail-closed 化、
  [GC3-05] zero-pruning 継承の明示、[GC3-06] 床の前提訂正(C0 terminal window 相対下界)+
  deep_vanishing_witness 型 + D_W(w_i)/D_W(4) 区別 + Remez は GC-4 義務、
  [GC3-07] reserve_witness 型新設(§4.3.5.3 は historical 参照に降格、正は FR §10.8)、
  [GC3-08] 許可語彙の fail-closed 列挙。
- v0.7(2026-08-18): GC-2 accepted(R-GC2 R3 PASS、fixed SHA `5bbf183`)。§7 GC-3
  PBK-SPEC draft — PBKNode/Child/PBKResult 型、node envelope と common-zero 規約
  (同時零点は valuation 床 + 深消滅区間の単離)、graded cost 台帳(γ 値は GC-4 の
  証明対象)、reserve 契約(root-only public step)。
- v0.6(2026-08-18): R-GC2 R2 findings 適用 — [GC2R2-01] w ≤ 3 の dispatch を statement に
  明記(5 topology は w=4 限定)、[GC2R2-02] 有限入れ子部分列抽出(最大実現対の鳩ノ巣 +
  逐次 BW + node 数有界)を証明に明示、[GC2R2-03] η := η_*/2 と m₁ 一様性、
  [GC2R2-04] 補題 G を node 子数 q ごとに c=q で適用(B = qQ)。
- v0.5(2026-08-18): R-GC2 R1 findings 適用 — [GC2-01] `1|1|1`/`2|1` の資産帰属を
  「c=3 FR program 複合(単独 3-ary kernel は存在しない)」に訂正、[GC2-02] go/no-go
  規則を GC-4A/B/C に統一(§1 改訂)、[GC2-03] 補題 SPLIT4 を生入力からの木構成に
  書き直し(正下限は導出、FR §2 規約との整合注記)、[GC2-04] 補題 G の前提充足
  (M*=16、Q≥2、B=cQ)を明示、[GC2-05] 等間隔反例を閾値分割に限定し最大値 1 に訂正、
  [GC2-06] topology 表に内部 node 全列挙(個数)を追加。
- v0.4(2026-08-18): GC-1 accepted(R-GC1 R3 PASS、fixed SHA `957b252`)。§6 GC-2 SPLIT4
  draft — c=4 topology 5 種の列挙、node 型在庫(新規 kernel 義務 `2|2`/`3|1` +
  多分岐 `2|1|1`/`1|1|1|1` — GC-4C 新設)、安定 binary gap の棄却(SPLIT-EQ)と
  修正版二分法(補題 SPLIT4 — スケール分離は木の辺、node は comparable-gap 多分岐)。
- v0.3(2026-08-18): R-GC1 R1 findings 適用 — [GC1-01] D_W(上界値)/D_W*(sharp 最大値)の
  記法分離、[GC1-02] Wronskian 判定の連結成分明示、[GC1-03] adapted basis 構成と
  「ord f ∈ profile」の根拠追加、[GC1-04] §5 見出しの状態同期。
- v0.2(2026-08-18): GC-0 accepted(R-GC0 R1 PASS、fixed SHA `b8167d1`、findings なし)。
  §3.1 補題 W_c(GC-1)draft — 一般 valuation identity + Wronskian 次数勘定 +
  自己完結の解析的 Wronskian 判定。
- v0.1(2026-08-18): 新設。route 決定記録(Sol consult #7 + orange GO)、三層
  アーキテクチャ、GC-0〜GC-12 台帳、GC-0 consumer audit draft、W4-JET 初期結果、
  リスク台帳。
