Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875058;
	b=4XIp18Kq7gZUg/1jY+Y9mualuCa8suhYAekYYzUrauAd56ZIrxIeS9F6vZ1/nRUORDhz
	 itGvL/qpvIu9Foz91D8yAzfdI5MFJoCWT2zfCMCAUVt/PfvXU9fCvvhy1klhEb1JT9t05
	 /5sxjPJn1JoPjpJcXlICweU7Txz/LE0xJLdkJp7tq5sxkaOkgUm/eKIpzJ5a58A5LLs4L
	 L4+jAZOFUKYG/7AQCigVH11dLMLmAKA+E+GsOqlJ0fg71q6fIyurSn/NS1zw726a7bliE
	 PRqX1EZlp7eDA9ATHblTQ2qLoKkPIfj19/y5L9GHBSLMviWu7GYgepqTNCdYd7Kznag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gNo6GduUztXaGT0HS1wPmYy0zH41x8KfiSDwtTb7VhA=;
	b=zANJM/akOwYTsBGY1v3KBD2Q0m7QWLODCTd5mbsbv1MnW4dbiYUf1wIkZFpvdv/LWliA
	 Q8+yptg1msuJjT8VpUdeNnGmoCr3fTxwAVId1NyJFo3AT4NDQQjVieZwhHeok9FlW453P
	 vJgvZHiKyKQrdv8+2FuZ1wxGpGwY6Pug9/Zr2hwz3hmcdAFPhmi6dn3F7vqXuMr1zAsVv
	 0F0e5E5u3DQ7YJba/pmwKldQpmBA5jpqcoA+d/CrPIb2hQVrsm94cHdOcb7XtwmLYDklw
	 FSDPZ5keI5mcfBqAiuaM/4Zuhi4IAZtHOudgVNnxnI/WNS8kUZo0SzWrm8lcbO5jSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AtiDoJ3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB306175E68;
	Mon, 21 Dec 2026 17:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtiDoJ3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA081F000DE;
	Mon, 21 Dec 2026 17:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875058;
	bh=gNo6GduUztXaGT0HS1wPmYy0zH41x8KfiSDwtTb7VhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AtiDoJ3/zndv9cu3YCKdxBDfBSBriEwFHXIIjpEkyWcflGgXkVGtZwRF/7F/07TEE
	 sfAbnv5KyMItr6N2eYW56OMyuicYnrJVKUuAvMhXwWEeftFxfI7ZY7cXksnlUR4lls
	 sG56bxZUE7XKj/pbSYB+VCMz0TGsdsYu/PJ+jDw24P4jDGiDYy92FhxjfmLfTYRAbQ
	 oDHs5dsNB1QPrsuk5pXRV2xVs3mNoIZRk2GaprJwz/sdFhDM4Qx3FSp4bq4rJvrZQd
	 OPD1lsoBJKjqsZTIFS2fnhOfy6/9P9SGNSGPqplB7vgW2qYppd/lDiPfVzgz90636s
	 qtlX3ojxE7mCw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Thierry Reding <treding@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	thierry.reding@gmail.com,
	jonathanh@nvidia.com,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] arm64: tegra: Add missing *-cells properties for I2C controllers
Date: Mon, 21 Dec 2026 12:05:32 -0500
Message-ID: <20261221171316.1184659-1017-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Thierry Reding <treding@nvidia.com>

[ Upstream commit b385a7d1fa071363433ddfc3c848de46e0c4e7ce ]

The I2C controllers on Tegra264 are missing the #address-cells and
devices are added below them.

Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b385a7d1fa07` to the checked-out **Linux v7.3.6** tree. All 15
Tegra264 I²C controllers have the omission. On both local board
descriptions, adding the Jetson module EEPROM reproduced a device-tree
compiler warning about its valid four-byte `reg` property. The candidate
eliminated the warning and passed the same check with warnings promoted
to errors. The demonstrated benefit is correct validation of populated
buses. A runtime probe failure was not established.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `arm64: tegra`, verb `Add`. The stated intent
is to supply missing I²C controller cell properties. |
| 1.2 Tags | The sole trailer is `Signed-off-by: Thierry Reding
<treding@nvidia.com>`. There are no reporter, tester, reviewer,
acknowledgment, `Fixes`, `Link`, or `Cc` trailers. |
| 1.3 Body | The commit message is incomplete. The series cover letter
explains that both properties were omitted and that the omission went
unnoticed while the buses had no clients. Neither message identifies an
affected kernel version, crash, or hardware failure. [Series cover lette
r](https://lore.kernel.org/all/20260918-tegra264-i2c-v1-0-
3adac7aae717@nvidia.com/) |
| 1.4 Hidden fix | The subject says “Add,” but the patch corrects how
existing controllers describe child addresses. The local compiler test
reproduces the defect independently of the later client patches. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, 30 insertions, zero deletions, zero
functions modified. [tegra264.dtsi](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra264.dtsi:3329) |
| 2.2 Hunks | The three supplied hunks cover controllers `2, 3`; `14,
15, 16`; and `0, 1, 4, 6, 7, 8, 9, 10, 11, 12`. Each node goes from
unspecified child-address geometry to `#address-cells = <1>` and `#size-
cells = <0>`. |
| 2.3 Mechanism | For missing properties, `dtc` defaults to two address
cells and one size cell. It consequently diagnoses a normal one-cell I²C
child `reg` as having invalid length. The candidate supplies the values
defined by the common I²C binding. [Compiler checks](/home/sasha/linux-
cve/scripts/dtc/checks.c:762) · [Common I²C
binding](https://raw.githubusercontent.com/devicetree-org/dt-
schema/main/dtschema/schemas/i2c/i2c-controller.yaml) |
| 2.4 Quality | The fix is narrowly scoped. Comparing decompiled board
DTBs before and after showed exactly 15 additions of each property.
Controller status, resources, and client addresses were identical. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All 15 nodes trace to Kartik Rajput’s `e1899da95f592`
(“arm64: tegra: Add I2C nodes for Tegra264”). The original diff omits
both properties. The commit first appeared in the v6.18 release cycle
and is an ancestor of local `HEAD`. |
| 3.2 Introduction | There is no `Fixes:` target. Inspecting the blame-
identified commit and subsequent path-limited history established the
introduction directly. |
| 3.3 File history | Recent local changes include PCIe ports, PWM
controllers, and property ordering. Upstream, the immediately preceding
file change adds the FUSE block. None supplies the I²C cell properties.
|
| 3.4 Author | Thierry Reding is a listed Tegra architecture maintainer.
His local history includes the Jetson AGX Thor Developer Kit and
Tegra264 controller descriptions. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:26866) |
| 3.5 Dependencies | The controller nodes are the only required context.
The candidate applies independently. The aliases, EEPROMs, and thermal
sensor follow it in the series. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the exact patch ID to v1, patch 1/5,
posted September 18, 2026. It found one revision. The seven-message
thread contains no objection, requested change, or stable nomination for
patch 1. [Original submission](https://lore.kernel.org/all/20260918-
tegra264-i2c-v1-1-3adac7aae717@nvidia.com/) |
| 4.2 Review | Recipients included Tegra maintainer Jonathan Hunter, DT
maintainers Rob Herring, Krzysztof Kozlowski, and Conor Dooley, and the
`devicetree`, `linux-tegra`, and `linux-kernel` lists. The thread
records no independent review or test of patch 1. |
| 4.3 Bug report | The submission links no separate report. The cover
letter identifies how the omission was discovered. A count of affected
users is unavailable. |
| 4.4 Series | Patch 2 adds aliases, patches 3 and 4 add module and
system EEPROMs, and patch 5 adds a thermal sensor. The only reply
corrects a typo in patch 5’s subject. [Series discussion](https://lore.k
ernel.org/all/20260918-tegra264-i2c-v1-0-3adac7aae717@nvidia.com/) |
| 4.5 Stable history | A stable-list topic search returned release
announcements and replies. None of the 16 messages mentioned the
candidate hash or subject. I found no stable-specific technical
objection or nomination. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The diff modifies only DT nodes. The relevant compiler
functions are `check_reg_format()` and `check_i2c_bus_bridge()`. |
| 5.2 Callers | `dtc` invokes `process_checks()` during compilation. The
I²C bus check skips childless buses, which explains why both stock board
descriptions compile quietly. [I²C bus check](/home/sasha/linux-
cve/scripts/dtc/checks.c:1030) |
| 5.3 Callees | The format check reads the parent’s cell counts and
checks the length of the child’s `reg`. At runtime, Linux’s
`of_i2c_get_board_info()` reads the child’s `reg` directly as a `u32`.
[Format check](/home/sasha/linux-cve/scripts/dtc/checks.c:767) · [I²C
address parsing](/home/sasha/linux-cve/drivers/i2c/i2c-core-of.c:35) |
| 5.4 Reachability | A board author reaches the defect by compiling a
DTS with an addressed child on one of these controllers. The runtime
path goes from `tegra_i2c_probe()` through adapter registration to
`of_i2c_register_devices()`. That trace provides no evidence that the
missing properties prevent ordinary Linux I²C enumeration. [Tegra
probe](/home/sasha/linux-cve/drivers/i2c/busses/i2c-tegra.c:2358) · [OF
enumeration](/home/sasha/linux-cve/drivers/i2c/i2c-core-of.c:84) |
| 5.5 Similar patterns | Tegra234 I²C nodes and the local Tegra
controller binding example use the same `1, 0` pair. [Tegra234
DTSI](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra234.dtsi:2841) · [Tegra
binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/i2c/nvidia,tegra20-i2c.yaml:222) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. In both DTBs listed for Tegra264, all 15 target
controllers are disabled, childless, and missing both properties. [Board
build list](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/Makefile:39) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted all
15 hunks with a 12-line offset. No source adjustment or prerequisite
patch is needed. |
| 6.3 Related fixes | The local file history and compiled DTBs confirm
the omission persists. Neither local board description overrides the
properties. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** under the requested classification.
The affected file describes a specific ARM64 SoC. |
| 7.2 Activity | The latest 20 NVIDIA DTS commits in the checkout
include Tegra264 board support, PCIe and PWM additions, and DT
corrections. This is an actively maintained platform description. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Tegra264 board authors and users building DTBs with
I²C children. Both stock local boards compile cleanly as shipped. |
| 8.2 Trigger | Adding an addressed child is sufficient. The Jetson
module EEPROM at `0x50` reproduced the issue on both local boards. This
is deterministic at build time. No syscall or timing condition is
involved. |
| 8.3 Severity | **LOW** for the normal build, which emits warnings and
produces a DTB. With `reg_format` and `i2c_bus_bridge` promoted to
errors, the populated-board build exits 2 before the fix and succeeds
afterward. |
| 8.4 Trade-off | The benefit is specific and reproducible. Regression
risk is low because the patch supplies the prescribed child-address
format, and the compiled comparisons isolate its effect to those
properties. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** the defect exists locally, the compiler
reproduces it, the binding confirms the values, and the patch applies
independently. **Against:** the two stock DTBs have no affected clients,
so their normal builds already succeed. **Unresolved:** hardware impact
and the number of affected downstream boards. |
| 9.2 Stable criteria | **1. PASS** — binding values and before/after
builds verify correctness. **2. PASS** — a real Jetson EEPROM
description exposes the defect. **3. FAIL** — the evidence establishes a
DT validation issue of low severity. **4. PASS** — one file, 30 added
property lines. **5. PASS** — no feature or API addition. **6. PASS** —
clean application and successful local DTB builds. |
| 9.3 Exception | The requested **device-tree correction for existing
hardware** applies. The default three-line-context diff has 120 content
lines because the edit repeats across 15 nodes. The identical change
with one line of context is 79 lines including headers and also passes
`git apply --check`. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:13) |
| 9.4 Decision | The reproduced validation defect and low regression
risk justify taking the controller correction alone for v7.3.6. |

### Verification

- **Phase 1.** Matched the subject and blob IDs, read the candidate with
  `git show`, and compared its complete body and trailer with the
  original email and cover letter.
- **Phase 2.** Checked `--numstat`, all 15 hunks, the common binding,
  and decompiled DTB differences. Each comparison showed exactly 30
  added properties.
- **Phase 3.** Ran line-limited blame, inspected the introducing diff,
  and used ancestry checks against v6.17, v6.18-rc1, v6.18, and `HEAD`.
  Checked path-limited file and author history, neighboring commits, and
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, then read
  all seven messages. Direct web access to lore failed. The `b4` archive
  lookup recovered the thread. The exact stable-list query returned HTTP
  404, so I checked the broader stable-list results. An exhaustive
  absence of other discussion is unverified.
- **Phase 5.** Traced compiler checks and Tegra/OF adapter registration
  in local source. Compared sibling controller nodes and the binding
  example. Semcode was unavailable.
- **Phase 6.** Verified the release tag, Makefile version, local nodes,
  board build list, file history, ancestry, and patch applicability. All
  builds used temporary copies of `HEAD`; the checkout’s Tegra264
  sources had no changes afterward.
- **Phase 7.** Read the Tegra and DT maintainer entries and the latest
  20 commits under `arch/arm64/boot/dts/nvidia`.
- **Phase 8.** Compiled both boards before and after the fix, stock and
  with the module EEPROM from `056329beb73e9`, using normal and strict
  checks. An initial fixture used the wrong parent bus and was
  discarded. The corrected fixture used the actual `&i2c1` controller. A
  separate test populated all 15 controllers and produced 15
  `reg_format` warnings before the patch and zero diagnostics afterward.
- **Phase 9.** Checked the local stable rules, mainline ancestry,
  compact-diff size, and compact-diff applicability. Testing covered
  `dtc` compilation and DTB comparison. Full `dtbs_check` and physical-
  hardware behavior remain unverified.

**YES**

 arch/arm64/boot/dts/nvidia/tegra264.dtsi | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/nvidia/tegra264.dtsi b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
index db2ce0aa410e0..3a8fc61949847 100644
--- a/arch/arm64/boot/dts/nvidia/tegra264.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
@@ -3331,6 +3331,8 @@ i2c2: i2c@c600000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x0 0x0c600000 0x0 0x10000>;
 			interrupts = <GIC_SPI 532 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_AON_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLAON>;
@@ -3346,6 +3348,8 @@ i2c3: i2c@c610000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x0 0x0c610000 0x0 0x10000>;
 			interrupts = <GIC_SPI 533 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_AON_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLAON>;
@@ -3643,6 +3647,8 @@ i2c14: i2c@c410000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c410000 0x0 0x10000>;
 			interrupts = <GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3658,6 +3664,8 @@ i2c15: i2c@c420000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c420000 0x0 0x10000>;
 			interrupts = <GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3673,6 +3681,8 @@ i2c16: i2c@c430000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c430000 0x0 0x10000>;
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3748,6 +3758,8 @@ i2c0: i2c@c630000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c630000 0x0 0x10000>;
 			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3763,6 +3775,8 @@ i2c1: i2c@c640000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c640000 0x0 0x10000>;
 			interrupts = <GIC_SPI 132 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3778,6 +3792,8 @@ i2c4: i2c@c650000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c650000 0x0 0x10000>;
 			interrupts = <GIC_SPI 135 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3793,6 +3809,8 @@ i2c6: i2c@c670000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c670000 0x0 0x10000>;
 			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3808,6 +3826,8 @@ i2c7: i2c@c680000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c680000 0x0 0x10000>;
 			interrupts = <GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3823,6 +3843,8 @@ i2c8: i2c@c690000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c690000 0x0 0x10000>;
 			interrupts = <GIC_SPI 137 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3838,6 +3860,8 @@ i2c9: i2c@c6a0000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c6a0000 0x0 0x10000>;
 			interrupts = <GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3853,6 +3877,8 @@ i2c10: i2c@c6b0000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c6b0000 0x0 0x10000>;
 			interrupts = <GIC_SPI 138 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3868,6 +3894,8 @@ i2c11: i2c@c6c0000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c6c0000 0x0 0x10000>;
 			interrupts = <GIC_SPI 133 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
@@ -3883,6 +3911,8 @@ i2c12: i2c@c6d0000 {
 			compatible = "nvidia,tegra264-i2c";
 			reg = <0x00 0x0c6d0000 0x0 0x10000>;
 			interrupts = <GIC_SPI 134 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			clock-frequency = <400000>;
 			clocks = <&bpmp TEGRA264_CLK_TOP_I2C>,
 				 <&bpmp TEGRA264_CLK_PLLP_OUT0>;
-- 
2.53.0

