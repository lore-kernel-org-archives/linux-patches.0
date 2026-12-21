Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875176;
	b=apKvphegQKZ9xu3t5toNJDiKKdBpy9g3SC/9DiE0Ddq3odeoCpGwSG0j1rpg48F6gBxP
	 vQjOg+BJVXeXAeCmYZgJhCiWqQmT9LjbQyoh+bYU9QM+vii/kh6A+7/TDenQkTYjiWy1n
	 CvK/7FiX7UVGTtkKE9C0qd192+rwFPm8YDqaoAChu9iY4sJwlXMJkcXW5XdoF7Pu4dHkP
	 Gi3Fq/hcC+EUpEu4a+pZUJDjBDTRpp9Xs5y2dgJl28FvMh405XQuvfQDYPodYEgkXaVIA
	 OvgZS3Y8fNUjiuHyYvfJcKqZ8ktNOskhXcv8Hhjk+b1v5sy6byJ775J/jBDg91MObqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=igQCyOJOdDcIAaCQhPs7fGsvtKzCJCmgbq/ANM9xzG8=;
	b=nM5mrwP6USGjbfZxxZ9L3Y/8zlyGUWSFeOXx27rvsjmh+hPQtfILtKMSJqJjOKlUbdAm
	 Lncw8YHyJbH3OWOtLSeTAesXDSqD9fFjdRvAu/yKAW2lkN2Pk067dT5BM1rlD3EL4GDUn
	 uLRkH4Qj+lzapnCi/wJ5CVSiNyzJCubs310bqfj808q1WUXRK5xE5ZHC8vC9zwEbmSB6r
	 JpAX51pkT+1FkCKj8rNXjhDjWsi+cRYBobxelAFiFp2nqbqY2Ms5lTrfFsCCgv63nAZ4l
	 +BXFmHyE4II1zWuvQyFL5Gtjgv7r1IvcISCAVGEE68ZcdH3NOCSzVsoeS+xXlJqAqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdXrDMPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA25618830B;
	Mon, 21 Dec 2026 17:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdXrDMPm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD0A1F000D9;
	Mon, 21 Dec 2026 17:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875176;
	bh=igQCyOJOdDcIAaCQhPs7fGsvtKzCJCmgbq/ANM9xzG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OdXrDMPm3YVNt/2yHZ/2vAqVRZCnyhB2LJ7PrehqIQOJzgZwfVP9a1wRzRycHYex6
	 MSmYLJQ4K3VOv70G48agD59AY1lWQdfinTRglYCg7qiZ8sTlWWYMUneXQ9nB1GeGSa
	 Ouf/iPFSHOwf8s0nIUlSzGc1mTl212h6/Z1vF8wyuuzpnmno+pDr7NB0UaYMf5C4ca
	 PLm4/MG/rEf8lBhVi5Ymvg2Cw8ux2pby7sbo8t4fQ5hrfa4uid5H/51evCQIW+fGM3
	 weeKsWH4yQ9SepUYsUnVZku/EE7+mvIbibaCF3uRqf7cFC8O93txIb1QjfY8ULq4D0
	 KnZsodZA/IeaQ==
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
Subject: [PATCH AUTOSEL 7.3-6.18] arm64: tegra: Add I2C aliases for Tegra264
Date: Mon, 21 Dec 2026 12:06:38 -0500
Message-ID: <20261221171316.1184659-1083-sashal@kernel.org>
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

[ Upstream commit f9c64aeacd1f0d19c718e8f15350a8a0dfdab284 ]

List all aliases for the I2C controllers found on Tegra264 so that they
are numbered according to the TRM.

Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f9c64aeacd1f0` to the checked-out v7.3.6 tree.** Both
Tegra264 board DTBs in this checkout expose a BPMP I2C controller whose
firmware bus ID is 5, but neither gives it a fixed Linux adapter number.
The patch assigns it `i2c-5` and supplies the hardware numbers for the
other 15 controllers. I compiled both board DTBs before and after
applying the candidate alone. All 16 aliases resolved, and the aliases
were the only node or property differences.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `arm64: tegra:` is the subsystem prefix. The verb is
`Add`. The stated intent is to number Tegra264 I2C controllers according
to the technical reference manual (TRM). |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Thierry Reding
<treding@nvidia.com>`. There are no reporter, tester, reviewer,
acknowledgement, link, fixes, or stable trailers. |
| 1.3 Body | The author identifies a controller-numbering problem. The
message gives no affected release, crash, failed transfer, or
reproduction report. |
| 1.4 Hidden fix | The word “Add” describes a functional correction.
Linux reads these aliases when allocating adapter numbers, so the change
affects the names users see. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in
`arch/arm64/boot/dts/nvidia/tegra264.dtsi`, **19 insertions, 0
deletions**. No functions change. |
| 2.2 Before and after | The hunk adds 16 properties under `/aliases`,
covering `i2c0`–`i2c12` and `i2c14`–`i2c16`. Fifteen reference
controller labels. `i2c5` references `/bpmp/i2c`. There is no `i2c13`
controller node in the local DTS. |
| 2.3 Mechanism | This fixes adapter-number allocation during
registration. In particular, `nvidia,bpmp-bus-id = <5>` selects the bus
for firmware transfers. The Linux adapter number is allocated
separately, so that property alone cannot assign `i2c-5`. |
| 2.4 Quality and risk | Every alias resolves to the intended existing
node in both compiled DTBs. The compatibility risk is renumbering.
Software that hard-codes a formerly dynamic `/dev/i2c-N` path may need
to change. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `65ef237e4810f` introduced the Tegra264
description and BPMP bus in v6.17. `e1899da95f592` added the MMIO I2C
controllers in v6.18. Blame attributes the current BPMP lines to
`96c5696a58fa5`, a later device reorder. A path-limited history search
traced the property back to its introduction. |
| 3.2 Fixes target | No `Fixes:` trailer. The introducing commits above
were identified from the code history. |
| 3.3 Related changes | The preceding upstream change, `b385a7d1fa071`,
adds `#address-cells` and `#size-cells` to describe I2C children. The
alias hunk references only the controller nodes themselves. |
| 3.4 Author | `MAINTAINERS` lists Thierry Reding as a Tegra
architecture maintainer. His local subsystem history includes Jetson AGX
Thor board support and Tegra264 PCIe and PWM changes. |
| 3.5 Prerequisites | All target nodes and the alias-consumption code
exist at local `HEAD`. The preceding cells patch is absent from `HEAD`,
and the standalone DTB builds verify that the alias patch works without
it. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the exact patch ID to **v1,
patch 2/5**, posted September 18, 2026. It found one revision. The only
reply in the retrieved thread concerns a subject typo in patch 5. There
was no objection, requested change, or stable nomination for patch 2 in
that thread. [Original submission](https://lore.kernel.org/all/20260918-
tegra264-i2c-v1-2-3adac7aae717@nvidia.com/) |
| 4.2 Recipients and review | The original recipients included Tegra
maintainers Thierry Reding and Jonathan Hunter, DT maintainers Rob
Herring, Krzysztof Kozlowski, and Conor Dooley, and the `devicetree`,
`linux-tegra`, and `linux-kernel` lists. The retrieved thread records no
independent review or test of patch 2. |
| 4.3 Bug report | The submission links no separate report. A published
Jetson AGX Thor adapter listing independently shows the BPMP adapter at
`i2c-5`. It corroborates that numbering on hardware. It does not
establish a failure in v7.3.6 or a count of affected users. [Jetson AGX
Thor adapter
listing](https://forums.developer.nvidia.com/t/i2c-810c680000-i-o-
expander-detection/366126) |
| 4.4 Series context | The cover letter identifies consistent numbering
as patch 2’s purpose. Patch 1 describes child address cells, patches 3
and 4 add EEPROMs, and patch 5 adds a thermal sensor. None is needed to
resolve the aliases. [Series cover letter](https://lore.kernel.org/all/2
0260918-tegra264-i2c-v1-0-3adac7aae717@nvidia.com/) |
| 4.5 Stable discussion | Targeted stable-list searches for the exact
subject and for Tegra264 I2C alias or numbering subjects returned no
matches. I found no stable-specific technical objection or nomination. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified functions | None. The relevant existing consumers are the
OF alias scanner, the Tegra adapter probes, and the I2C core. |
| 5.2 Callers | `tegra_bpmp_i2c_probe()` calls `i2c_add_adapter()`
directly. `tegra_i2c_probe()` calls `i2c_add_numbered_adapter()` with
`pdev->id`. For these DT-created platform devices the ID is `-1`, which
routes registration through `i2c_add_adapter()`. |
| 5.3 Callees | `of_alias_scan()` records the node and numeric suffix.
`i2c_add_adapter()` calls `of_alias_get_id()` and passes the result into
adapter registration. With no alias, `i2c_allocate_adapter_id()`
allocates from the dynamic range. `i2c_init()` places that range above
the highest I2C alias, so this patch raises its lower bound to at least
17 on these boards. |
| 5.4 Reachability | Numbering occurs at driver probe. Registration
names the adapter `i2c-N`. With `i2c-dev` enabled, opening `/dev/i2c-N`
selects the adapter by that number. No userspace action is needed to
trigger allocation. |
| 5.5 Similar patterns | The local Tegra234 SoC DTS already assigns I2C
aliases, including its BPMP adapter. Tegra194 board descriptions also
alias `/bpmp/i2c`. |

### Phase 6 — Applicability to the checked-out tree

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. Both local Tegra264 DTBs contain all 16 target nodes and
start with zero I2C aliases. Of those controllers, only `/bpmp/i2c` is
enabled in the two stock board descriptions. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted the upstream hunk with a three-line offset. Both
board trees compiled without warnings before and after. No edit to the
patch was required. |
| 6.3 Equivalent fix | The local path history showed no equivalent
numbering change. Inspection of the unpatched compiled DTBs also ruled
out aliases supplied by a board include. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, under the requested classification.
The change is confined to the arm64 NVIDIA Tegra264 hardware
description. |
| 7.2 Activity | The latest 20 local NVIDIA DTS commits include Tegra264
PCIe, PWM, pinctrl, and interrupt changes. The platform description is
actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Tegra264 systems booting a DTB with this change. The
BPMP mapping matters on both stock board descriptions. The MMIO mappings
take effect for those controllers when a board enables them. |
| 8.2 Trigger | Normal adapter registration with the corresponding
driver enabled. An unprivileged process need not trigger the condition.
Access to the resulting device node is a separate matter. |
| 8.3 Severity | **LOW.** The verified defect is that Linux does not
guarantee the documented hardware bus number. Neither the code change
nor the retrieved discussion establishes a failed transfer, crash, or
corruption. |
| 8.4 Trade-off | **Modest benefit, low but real compatibility risk.**
Users can identify a bus by its hardware number. In exchange, an
existing numeric device path can move, including the path of an
unrelated dynamically numbered adapter on the same board. The correction
is confined to Tegra264 DTBs. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** existing hardware, a verified userspace-
visible numbering effect, all 16 targets present, successful standalone
builds, and only the intended properties changed. **Against:** low
severity and possible disruption to hard-coded bus paths.
**Unverified:** a boot of this exact patch on v7.3.6 hardware, the full
mapping against the TRM itself, and the number of affected deployments.
|
| 9.2 Stable rules | **1. Correct and tested — PASS** for the DT change,
through compilation and property-level comparison on both boards. **2.
Real user-visible issue — PASS** because the alias controls the adapter
number exposed to userspace. **3. Serious failure — FAIL** because the
demonstrated issue is numbering. **4. Small and contained — PASS**, 19
added lines in one DTSI. **5. No new feature or API — PASS**, existing
controllers and an existing alias mechanism. **6. Applies locally —
PASS**, verified with the exact upstream diff. |
| 9.3 Exception | **Device-tree correction for existing hardware.** The
BPMP controller provides a concrete local case for applying that
exception. |
| 9.4 Decision | Backport the standalone commit to v7.3.6. The tested
mapping corrects the platform description without pulling in the rest of
the series. |

### Verification

- **Phase 1.** Located the exact subject with a path-limited Git search
  and read `git show --format=fuller`. The commit, body, trailer, and
  before/after blob IDs match the supplied candidate.
- **Phase 2.** Inspected the complete hunk and `--numstat`. Compared
  alias indices with controller labels, reset names, and the BPMP
  firmware bus property. [Local Tegra264 DTSI]( /home/sasha/linux-
  cve/arch/arm64/boot/dts/nvidia/tegra264.dtsi:4293)
- **Phase 3.** Ran line-limited blame, path-limited file and author
  histories, a property-origin search, and `merge-base --is-ancestor`
  checks against release tags and local `HEAD`. Read the adjacent cells
  patch and the Tegra maintainer entry. [Tegra
  maintainers](/home/sasha/linux-cve/MAINTAINERS:26866)
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms, then
  read all seven messages in the saved thread. Direct Lore web requests
  failed. The `b4` retrieval succeeded, and targeted archive queries
  supplied the stable-list search results. The separate Thor board
  listing corroborated BPMP bus 5.
- **Phase 5.** Semcode was unavailable. Traced OF platform creation,
  alias lookup, both Tegra probes, I2C registration, and `i2c-dev` by
  source inspection. Checked sibling Tegra DTS aliases. [BPMP
  probe](/home/sasha/linux-cve/drivers/i2c/busses/i2c-tegra-bpmp.c:299)
  · [MMIO probe](/home/sasha/linux-
  cve/drivers/i2c/busses/i2c-tegra.c:2349) · [I2C alias
  lookup](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:1685)
- **Phase 6.** Verified the tag and Makefile version, dry-ran the patch,
  then applied it to a temporary copy of the `HEAD` sources. Compiled
  the P3971 and P4071 board DTBs before and after. The auxiliary
  `fdtget` build and an initial text-decoding check failed, so I
  compared the binary DTB node and property records directly. Both
  comparisons passed with exactly 16 alias additions and zero other
  differences. The checkout’s DTSI was unchanged. [Local DTB
  targets](/home/sasha/linux-cve/arch/arm64/boot/dts/nvidia/Makefile:39)
- **Phase 7.** Checked the file scope, `MAINTAINERS`, and the latest 20
  path-limited NVIDIA DTS commits.
- **Phase 8.** Checked controller status in both DTBs, the driver
  Kconfig entries, the dynamic allocation bound, and how `i2c-dev` opens
  an adapter by minor number. These establish the conditional
  renumbering risk. [Dynamic allocation bound](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:2122) · [Userspace
  interface](/home/sasha/linux-cve/Documentation/i2c/dev-
  interface.rst:26)
- **Phase 9.** Compared the verified scope, build results, user-visible
  behavior, and compatibility risk with the local stable rules and the
  requested existing-hardware DT exception. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

**YES**

 arch/arm64/boot/dts/nvidia/tegra264.dtsi | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/nvidia/tegra264.dtsi b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
index 3a8fc61949847..26994402a2682 100644
--- a/arch/arm64/boot/dts/nvidia/tegra264.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
@@ -14,6 +14,25 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
+	aliases {
+		i2c0 = &i2c0;
+		i2c1 = &i2c1;
+		i2c2 = &i2c2;
+		i2c3 = &i2c3;
+		i2c4 = &i2c4;
+		i2c5 = &{/bpmp/i2c};
+		i2c6 = &i2c6;
+		i2c7 = &i2c7;
+		i2c8 = &i2c8;
+		i2c9 = &i2c9;
+		i2c10 = &i2c10;
+		i2c11 = &i2c11;
+		i2c12 = &i2c12;
+		i2c14 = &i2c14;
+		i2c15 = &i2c15;
+		i2c16 = &i2c16;
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
-- 
2.53.0

