Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873493;
	b=I9cM2TfjWe+uoJjLbw5fApIRFhrZqJ01oJrJASgN9enobHxFQcPWL9B1N88KiT7iyiWa
	 OI/aUzohYykS++cPFEaCaXtsw0d3gxWqau6GHyN5e9JGhNjZWoIpAn661CqXe3FING9Qu
	 uxNHx4LZye017JS/Hj2IAzncSh3o3rjdniZRXhyevBGzgYa9eFhyrbLZ6nRvMf14pc+XW
	 3zVg0cABhNeO3RIy6c+1RW44WnpxONkmVyp+BeKJf/g5RV0RyWfF8oyV0DfBe5c7D9OR2
	 Ycbh/MDm5vzMqB5Qu2fKh+JPUy6sE7BNbvvjDy3/wOX8ZA7U88n0PP9NV2n1Gx5UBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=phG47wOXy/Ty2zAwgrqHbmyksaXiLpczJshrK9KwHR0=;
	b=zO6klRVTJmFqVcXXQCOwck3+3hC3QxlAtc2c+QSRwKm3G8wcb+FrB1v84OwJBYuaowht
	 DHurvbUFcsalQbmxwVhuQoNrbRp8X7IVjX3BQP4zqxi6jAFINwUziEyhaa8vwaTwuAwji
	 dT/aeOBVx7KvaSRYKbSoxBGQyEDAaTvNEh3dR85cRMd+HXJ6fgbYZNtcLyQAM0GGaMbZe
	 8teIn1vhqty5ZDvSH75q0JAKaWEGolUR+7rthLp+3wRVQCNgpRuwQEz6SopUIA39DttPY
	 MhLkkyeUeIJ2BIZbYd4S5f3UapWbS+23EV6U0mfy5FkPEFCyuRsTUUPsHf2phfja5ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx1uVnBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115A460A2637;
	Mon, 21 Dec 2026 17:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx1uVnBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE77C1F00AC4;
	Mon, 21 Dec 2026 17:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873492;
	bh=phG47wOXy/Ty2zAwgrqHbmyksaXiLpczJshrK9KwHR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wx1uVnBzjjSahefZNVKqQOqNfXzXHG7tfYWZywmJbF9gtCs9QTRfUFeP9uMPPMUZg
	 3Th5jyoVDHr9nzeSdAvPIM9NhSHwbjGWlV7/hFNUgPS7m2VIMjy2Iu2hSsIH1VCswu
	 dNQY8P8qcTR2iiTbuHZ9KUsocZhm7tSe4Xd1mtV/VuJ468szTmwovJcyc02ALmVfiV
	 W0W7lr7oqaKSglWuI6YwsrG4+e8GuLGPr1Y+ELyX0hXZ+2EH6kZ5A6gcDVklJTzjzi
	 MKwEZXovjAb/etKQoxgPRjPl/k4BP7IlKEhihRPBe0ET5rWl7wyuvEpmlW5ldTidDC
	 qlbyzXUOZx3MA==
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
Subject: [PATCH AUTOSEL 7.3-6.6] arm64: tegra: Fix up cooling map names on Tegra210
Date: Mon, 21 Dec 2026 11:51:14 -0500
Message-ID: <20261221171316.1184659-159-sashal@kernel.org>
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

[ Upstream commit 936029c7c1ccc18decc0e79f360bc90121ef7676 ]

Cooling map nodes should be prefixed with map-, so make the necessary
adjustments on Tegra210.

Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `936029c7c1ccc` to the checked-out Linux v7.3.6 tree.** I
compiled all seven Tegra210 board DTBs listed in this checkout and
validated them against its thermal-zone binding. The originals produced
nine diagnostics for invalid cooling-map names. With the patch, the same
check produced zero. Comparing the decompiled DTBs showed that only the
six source node names changed. The benefit is a verified Device Tree
correction for existing hardware. The thermal driver already reads the
mappings correctly.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `arm64: tegra`. Action “Fix up.” The stated
intent is to give Tegra210 cooling-map children the `map-` prefix. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Thierry Reding
<treding@nvidia.com>`. There are no reporter, tester, reviewer,
acknowledgment, link, fixes, or stable trailers. |
| 1.3 Body | The author identifies a node-naming requirement. The
message gives no affected release, runtime symptom, error output, or
reproduction procedure. |
| 1.4 Hidden fix | The naming change corrects a reproducible schema
violation. The local binding accepts names matching `^map[-a-zA-Z0-9]*$`
and sets `additionalProperties: false` on `cooling-maps`. The old
`cpu-*` and `dram-*` names fail that rule. [Thermal-zone
binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/thermal/thermal-zones.yaml:187) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | The P3450 board DTS changes four lines, `+4/−4`. The
Tegra210 SoC DTSI changes two, `+2/−2`. This is a two-file DT fix with
no modified functions. |
| 2.2 Board hunk | Under `cpu-thermal/cooling-maps`, `cpu-critical`,
`cpu-hot`, `cpu-active`, and `cpu-passive` become `map-critical`, `map-
hot`, `map-active`, and `map-passive`. Each entry keeps its original
trip and fan state, respectively `3`, `2`, `1`, and `0`. [Board
mappings](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra210-p3450-0000.dts:1970) |
| 2.2 SoC hunk | Under `mem-thermal/cooling-maps`, `dram-passive` and
`dram-active` become `map-passive` and `map-active`. The `dram_nominal`
trip still selects EMC state `0`, and `dram_throttle` still selects
state `1`. [SoC mappings](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra210.dtsi:2166) |
| 2.3 Mechanism | The defect is in the DT description. The validator
rejects the child names. Both original and patched DTBs compile
successfully. |
| 2.4 Quality | All replacement names satisfy the existing binding. The
decompiled output confirms that the trip phandles, cooling-device
phandles, state limits, and thresholds are preserved. The compatibility
consideration is that the six node paths change. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origins | Ordinary blame points to the board-node sort
`79ed18d9ece47`. Move-aware blame and the original diff trace the four
CPU names to `6f78a9460f275`, “Enable PWM fan on Jetson Nano,” first
released in v5.6. The two DRAM names came from `e12325f699e6f`, “Hook up
EMC cooling device,” first released in v5.8. The binding acquired its
explicit `additionalProperties: false` in `e62fc18213632`, first
released in v6.4. All three changes are ancestors of local `HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. The origin findings
above come from the affected lines and release ancestry. |
| 3.3 File history | Recent changes to the target files include a P3450
USB mode correction and Tegra210 clock and interconnect edits. The
adjacent upstream cooling-map patches touch Tegra194 and Tegra186 files.
Neither is needed for the Tegra210 patch. |
| 3.4 Author | Thierry Reding and Jonathan Hunter are listed as Tegra
architecture maintainers. Reding also authored the two sibling cooling-
map patches and earlier Tegra DT binding corrections. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:26866) |
| 3.5 Prerequisites | The patch uses only existing DT nodes and
properties. Applying this commit alone to v7.3.6 was sufficient to build
and validate all seven DTBs. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to
patch 3/3, submitted September 2, 2026. `b4 dig -a` found one revision,
v1. The recovered thread contains the three patches and Reding’s
September 10 application acknowledgment. It contains no technical
objection, requested revision, or stable nomination. [Original
submission](https://lore.kernel.org/linux-
tegra/20260902144240.766879-3-thierry.reding@kernel.org/) · [Maintainer
reply](https://lore.kernel.org/linux-
tegra/178904710146.3571688.13279984161484177172.b4-ty@b4/) |
| 4.2 Recipients | `b4 dig -w` identifies Thierry Reding, Jon Hunter,
and `linux-tegra@vger.kernel.org`. The thread records no independent
review or test result. |
| 4.3 Bug report | The commit and recovered thread contain no linked bug
report or report of cooling failure. The schema diagnostics were
reproduced locally. |
| 4.4 Series | Patches 1/3 and 2/3 make corresponding corrections on
Tegra194 and Tegra186. Their diffs touch disjoint files. |
| 4.5 Stable discussion | Searches of the stable archive for the exact
subject and for Tegra210 cooling-map terms both returned “No results
found.” This finding is limited to those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions changed | None. The runtime consumer examined was the OF
thermal binding code. |
| 5.2 Callers | `tegra_soctherm_probe()` calls
`devm_thermal_of_zone_register()`. Zone registration installs
`thermal_of_should_bind` as the callback. The thermal core calls it when
binding a cooling device to a trip. [Tegra probe](/home/sasha/linux-
cve/drivers/thermal/tegra/soctherm.c:2202) · [Callback
registration](/home/sasha/linux-cve/drivers/thermal/thermal_of.c:423) ·
[Thermal core](/home/sasha/linux-cve/drivers/thermal/thermal_core.c:923)
|
| 5.3 Callees | `thermal_of_should_bind()` looks up the parent named
`cooling-maps`. `thermal_of_cm_lookup()` iterates its children and
matches the `trip` phandle. `thermal_of_get_cooling_spec()` reads
`cooling-device` and its state arguments. None of those operations tests
the child’s name. [Map lookup](/home/sasha/linux-
cve/drivers/thermal/thermal_of.c:295) · [Cooling
specification](/home/sasha/linux-cve/drivers/thermal/thermal_of.c:243) |
| 5.4 Reachability | Device registration reaches the runtime parser with
either spelling. The demonstrated failure occurs when a user runs DT
schema validation, with no device access or timing condition required. |
| 5.5 Similar patterns | The local Tegra210 DTSI already uses the
schema-valid name `map0` for other maps. The Tegra186 and Tegra194 files
contain the same `cpu-*` pattern addressed by the sibling commits.
[Tegra210 example](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra210.dtsi:2125) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and defect | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138e`. All six offending names and the binding that rejects
them are present in this checkout. |
| 6.2 Backport difficulty | `git apply --check` passed for the upstream
diff. It also applied cleanly to isolated copies of the two files from
`HEAD`. No context adjustment or prerequisite patch was needed. |
| 6.3 Equivalent fix | The local file history and source show the
original names. Testing the unmodified DTBs reproduced the diagnostics,
ruling out an effective local fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. Its scope is NVIDIA
Tegra210 platform descriptions, including the Jetson Nano Developer Kit.
The patch changes no thermal-core code. |
| 7.2 Activity | The last 20 local NVIDIA DT commits include PCIe and
fan additions, interrupt corrections, and schema-related edits. The
affected map definitions themselves date to the origin commits in step
3.1. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | All seven Tegra210 DTBs listed by the local Makefile
inherit the two DRAM maps. P3450 and P3541 also contain the four CPU
maps. The before-and-after validation confirmed that distribution.
[Board targets](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/Makefile:20) |
| 8.2 Trigger | Validating these DTBs against the local thermal-zone
binding reproducibly emits one memory-zone diagnostic per board and one
additional CPU-zone diagnostic on each of P3450 and P3541. The check ran
unprivileged. |
| 8.3 Severity | **LOW.** The verified failure is nine schema
diagnostics. Both sets of DTBs compile, and the runtime parser accepts
both naming schemes. The investigation found no evidence of lost fan
control, incorrect memory cooling, or a crash. |
| 8.4 Trade-off | The validation benefit is concrete and the backport
risk is low. An external overlay targeting an old node by literal path
would need updating. The kernel supports such `target-path` lookups. A
scoped in-tree search found no reference to the affected paths. External
overlay use is unverified. [Overlay target
resolution](/home/sasha/linux-cve/drivers/of/overlay.c:694) |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** reproducible binding violations on seven
existing board targets, a standalone clean apply, and a before-and-after
test showing only the intended name changes. **Against:** low
operational severity and a change to six DT paths. **Unverified:**
physical-board behavior and out-of-tree consumers of those paths. |
| 9.2 Stable rules | **PASS** — correctness and testing, with nine
thermal diagnostics reduced to zero. **PASS** — real defect affecting
users who validate these DTBs. **FAIL** — the ordinary serious-runtime-
issue criterion. **PASS** — small and contained at `+6/−6`. **PASS** —
no new feature or API. **PASS** — clean applicability to the local tree.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9) |
| 9.3 Exception | The review criteria supplied here explicitly allow DT
corrections for existing hardware. This qualifies because it repairs a
tested violation of the binding shipped in v7.3.6. |
| 9.4 Decision | Include the standalone Tegra210 change for this
checkout. The demonstrated benefit is sufficient under the DT exception,
and the compiled output bounds the change to the intended node names. |

### Verification

- **Phase 1.** Read the local commit object, message, trailers, and
  binding. A path-limited search of local `master` missed the commit.
  The same search on `v7.4-rc1` located `936029c7c1ccc`, whose subject,
  message, and diff match the candidate.
- **Phase 2.** Inspected `git show --stat --patch` and both local DT
  definitions. Compared decompiled before-and-after DTBs for every
  listed Tegra210 board. Every difference was one of the specified
  renames.
- **Phase 3.** Used bounded `git blame`, move-aware blame, path-limited
  history and pickaxe searches, the originating diffs, release ancestry
  checks, author history, and `MAINTAINERS`. These distinguished the
  board-node move from its introduction and established the release
  boundaries and sibling patch scope.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and
  read all four recovered messages. Direct browser and raw archive
  fetches failed, and mirror attempts did not supply the thread. The
  `b4` mbox supplied it. The stable archive’s public-inbox search
  endpoint returned no matches for either query.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced the Tegra probe, callback registration,
  thermal-core caller, map iteration, and phandle parsing. Sibling DT
  searches confirmed the naming patterns.
- **Phase 6.** Checked `HEAD`, the Makefile version, the target files,
  their recent history, `git apply --check`, and actual application to
  isolated copies. The two repository files matched `HEAD` after
  testing.
- **Phase 7.** Examined the board model, DT include relationships, local
  board Makefile, Tegra maintainer entry, and the last 20 NVIDIA DT
  commits.
- **Phase 8.** Compiled all seven DTBs before and after, including the
  Makefile’s per-board symbol flags. Ran an isolated `dt-validate`
  against the checkout’s `thermal-zones.yaml` and compared complete
  decompilations. The validator reported nine diagnostics before and
  none after. A separate P3450 compile showed the same two unrelated USB
  unit-address warnings on both sides. Checked overlay target resolution
  and searched in-tree for literal uses of the old map paths.
- **Phase 9.** Compared the observed results with the local stable rules
  and the requested existing-hardware DT exception. Testing covered
  compilation and thermal-schema validation. Physical hardware and
  third-party overlays were outside the verified evidence.

**YES**

 arch/arm64/boot/dts/nvidia/tegra210-p3450-0000.dts | 8 ++++----
 arch/arm64/boot/dts/nvidia/tegra210.dtsi           | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra210-p3450-0000.dts b/arch/arm64/boot/dts/nvidia/tegra210-p3450-0000.dts
index d78b9bd45df6c..6db23cc7ce7a7 100644
--- a/arch/arm64/boot/dts/nvidia/tegra210-p3450-0000.dts
+++ b/arch/arm64/boot/dts/nvidia/tegra210-p3450-0000.dts
@@ -1968,22 +1968,22 @@ cpu_trip_passive: passive {
 			};
 
 			cooling-maps {
-				cpu-critical {
+				map-critical {
 					cooling-device = <&fan 3 3>;
 					trip = <&cpu_trip_critical>;
 				};
 
-				cpu-hot {
+				map-hot {
 					cooling-device = <&fan 2 2>;
 					trip = <&cpu_trip_hot>;
 				};
 
-				cpu-active {
+				map-active {
 					cooling-device = <&fan 1 1>;
 					trip = <&cpu_trip_active>;
 				};
 
-				cpu-passive {
+				map-passive {
 					cooling-device = <&fan 0 0>;
 					trip = <&cpu_trip_passive>;
 				};
diff --git a/arch/arm64/boot/dts/nvidia/tegra210.dtsi b/arch/arm64/boot/dts/nvidia/tegra210.dtsi
index 67a70ac41114b..e044627d38614 100644
--- a/arch/arm64/boot/dts/nvidia/tegra210.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra210.dtsi
@@ -2165,12 +2165,12 @@ mem-shutdown-trip {
 			};
 
 			cooling-maps {
-				dram-passive {
+				map-passive {
 					cooling-device = <&emc 0 0>;
 					trip = <&dram_nominal>;
 				};
 
-				dram-active {
+				map-active {
 					cooling-device = <&emc 1 1>;
 					trip = <&dram_throttle>;
 				};
-- 
2.53.0

