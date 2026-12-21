Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873290;
	b=aqpMOrDJeqK3SvBVAq255fAvzX/4W0g+M4bk8g8VrvxXp8xIroi4iGBS6yrDAWLxq7iL
	 xebgbzveCCuV5JZZwTR9vGg3ZZFl9bcdm9dmkd9UaQjLrB1RcRLMr7CV8ejzZXfVEs5tb
	 PWTX2Z8UrtxLHaJzi7e+ONn5WOtqHNaJWB7Pjy5hv10TeHBjN65zdiWCZuV6gaaajWt9m
	 yzIotErh614vTVMy6uZvDKy2cRwRZSI3ZTtbmJRaTKe2qq3jBKiSP+dr7jU8CtE92Bs5e
	 xfhLyPZ2JOAI9/vOCRqL45DrlBYJ71uKEKsQtZeZYFsMKOwcN9SiuStCC9gxxkIkH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qP15DTsqZDWdh7ciMjXuWoD7eSfZSejT9Tu4IuEMBWQ=;
	b=d9ZHobSPBaLcSSgWxyVeRZ8vMbLfBSb4OOnSWZ9jxNmFAR2VSP237Og6BdKhk62gUt3m
	 j1k/LIcpppIMzAqt/wu1pmxaiEKQxT2AZJYxbxsm3RXMTqWYd13wu9T/c6SgC4ztBi3H4
	 PmE978Ge/pS0w5qt2iVKCh/GkKRz1BTO89s5WIHq2BNzIOMpi/LgRztSsfDZ0G0ZHK+eq
	 JMnAfPDEBuEfqAmSaT08bR7quoiN+kgAsurORo7BGQisJCDNBxFAg32t7xJ1tRbtrKIvW
	 kDIB0UHg9wYWdpp8/afd/xG5FKyc4t3aLgrGRzAhAvNm+KL5LchrTSSThorEo4DMtQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKmnu0Gf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7660460A2628;
	Mon, 21 Dec 2026 17:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKmnu0Gf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BFD1F000DA;
	Mon, 21 Dec 2026 17:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873290;
	bh=qP15DTsqZDWdh7ciMjXuWoD7eSfZSejT9Tu4IuEMBWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WKmnu0GfnokHsQmKoYQsNIM84PfBdd9kKZFpPAw8jbdH+0ouFYMMjDB6BibnIBQJa
	 2QL/hgpAd8DDyQQhgD9VktN62zFYbsMeDY4Dmhd/Hw+MFZUGIY8gNuXsSbPw1w59PW
	 SvETSl2k/VVHac1uxPeNe5m6XmG9ZaoOrsKxyk79Q/ZSA1kIV8KYJIIqviPJd0/n92
	 O3PhrzzadzYRMIUqGq4JcBsDnGYBsMFiNn6GBiEf3yO2DDxUToBOsyVINcX0JYp6mL
	 JcG/Ud/3VapXtJ65neMWQDIZIXICQiHioSJNDtIGAN5nL+DQkVmF8jo9oBnpAkpzqe
	 V4SWnr/YPj0XQ==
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
Subject: [PATCH AUTOSEL 7.3-6.1] arm64: tegra: Fix up cooling map names on Tegra186
Date: Mon, 21 Dec 2026 11:49:25 -0500
Message-ID: <20261221171316.1184659-50-sashal@kernel.org>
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

[ Upstream commit f8f8ded3b8dc1328c41cca139fe8d0ddf965178d ]

Cooling map nodes should be prefixed with map-, so make the necessary
adjustments on Tegra186.

Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `f8f8ded3b8dc` to the checked-out **v7.3.6**
tree. I compiled the Jetson TX2 NX board DTB before and after the
change. The local thermal schema reported all four original cooling-map
names in one diagnostic. The patched DTB passed the same check.
Comparing the decompiled DTBs showed exactly four node renames, with
identical trip phandles and fan states. The stable benefit is a
verifiable device-tree correction. I found no evidence of a fan-control
failure.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `arm64: tegra:` · “Fix up” · Correct the names of
Tegra186 cooling-map nodes. |
| 1.2 Tags | The sole trailer is `Signed-off-by: Thierry Reding
<treding@nvidia.com>`. There are no reporter, tester, reviewer,
acknowledgment, `Fixes`, `Link`, or stable trailers. |
| 1.3 Body | The author says cooling-map nodes should use the `map-`
prefix. The message gives no kernel version, runtime symptom, error log,
or user report. |
| 1.4 Hidden fix | The message understates one concrete effect. The
local binding rejects the old names, and the validator reproduces the
problem on the compiled board DTB. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `tegra186-p3509-0000+p3636-0001.dts`, with 4
additions and 4 deletions in one hunk. No function changes. |
| 2.2 Before and after | Under `cpu-thermal/cooling-maps`, `cpu-
critical` becomes `map-critical` with fan state `3..3`, `cpu-hot`
becomes `map-hot` with `2..2`, `cpu-active` becomes `map-active` with
`1..1`, and `cpu-passive` becomes `map-passive` with `0..0`. Each
retains its original trip reference. |
| 2.3 Mechanism | DT binding violation. The `cooling-maps` schema
defines the child-name pattern `^map[-a-zA-Z0-9]*$` and sets
`additionalProperties: false`. All four replacements match. |
| 2.4 Quality and risk | The compiled comparison confirms that the edit
is confined to those four names. An external overlay using an old
absolute node path would need the new path. I found no such reference in
the searched kernel sources and did not verify downstream overlays. |

[Board cooling maps](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra186-p3509-0000+p3636-0001.dts:1178)
· [Thermal binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/thermal/thermal-zones.yaml:187) ·
[Overlay path lookup](/home/sasha/linux-
cve/Documentation/devicetree/overlay-notes.rst:87)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame points to `79ed18d9ece47`, which sorted
the file in 2022. Reading the original board-support commit,
`8a9dee7e7beb5`, shows all four `cpu-*` names already present. Ancestry
checks place their first released appearance in **v5.15**. The binding
already had the `^map` pattern then. `e62fc1821363` subsequently added
the explicit rejection of unmatched properties. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. The board
introduction and binding history independently establish the origin.
Both commits are ancestors of local `HEAD`. |
| 3.3 Related history | `fe57ff5365c9a` renamed the enclosing thermal
zones. `79ed18d9ece47` moved the declarations. Neither corrected the map
names. The neighboring upstream commit `7a58d9c9d7c15` changes separate
Tegra194 files. |
| 3.4 Author | The local `MAINTAINERS` file lists Thierry Reding and
Jonathan Hunter for Tegra architecture support. The author-filtered
history also shows Reding contributing NVIDIA board DTS changes,
including the companion Tegra194 rename. |
| 3.5 Prerequisites | None identified. The local board file is byte-for-
byte identical to the candidate’s parent blob, `d9aafe0531121`, and `git
apply --check` succeeds. |

[Tegra maintainers](/home/sasha/linux-cve/MAINTAINERS:26866)

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by patch ID.
It was submitted on September 2, 2026 as patch 2/3. The revision search
found v1 only. The four-message thread contains the three submissions
and Reding’s acknowledgment that he applied the series. It contains no
objection, requested change, or stable nomination. |
| 4.2 Recipients and review | The original recipients were Thierry
Reding, Jon Hunter, and `linux-tegra@vger.kernel.org`. Both listed
maintainers were included. The thread records no independent review or
test from Hunter. |
| 4.3 Bug report | There is no linked bug report or reporter trailer.
The retrieved thread gives no affected-user count or hardware failure
report. |
| 4.4 Series context | Patch 1 changes Tegra194, patch 2 this Tegra186
board, and patch 3 Tegra210. Their file sets are separate. Patch 2
passed the local application and validation checks on its own. |
| 4.5 Stable discussion | Exact-subject searches of the stable archive
found no match. A broader search by board and node name recovered the
earlier node-sorting patch. I found no stable-specific objection or
nomination concerning these four renames. |

[Original submission and thread](https://lore.kernel.org/linux-
tegra/20260902144240.766879-2-thierry.reding@kernel.org/) · [Maintainer
reply](https://lore.kernel.org/linux-
tegra/178904710146.3571688.13279984161484177172.b4-ty@b4/)

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The diff changes DT data only. The relevant runtime
consumers are `thermal_of_should_bind()`, `thermal_of_cm_lookup()`, and
`thermal_of_get_cooling_spec()`. |
| 5.2 Callers | Thermal-zone registration installs
`thermal_of_should_bind` as the `should_bind` callback. The core calls
it from `__thermal_zone_cdev_bind()` when matching a zone and cooling
device during registration. |
| 5.3 Callees | `thermal_of_should_bind()` looks up the parent named
`cooling-maps`. `thermal_of_cm_lookup()` iterates its children and
matches the `trip` phandle. `thermal_of_get_cooling_spec()` reads the
`cooling-device` phandle and state cells. None of those decisions
examines the child node’s name. |
| 5.4 Reachability | The board’s CPU zone references the BPMP thermal
sensor. `tegra_bpmp_thermal_probe()` registers the zone, and the PWM fan
driver registers the cooling device. This traces the runtime consumer to
device registration. The reproduced naming diagnostic is triggered by
running DT validation from userspace. |
| 5.5 Similar patterns | Source searches found the same old names in
Tegra194 and Tegra210 board descriptions, consistent with the other two
series patches. |

[OF map lookup](/home/sasha/linux-cve/drivers/thermal/thermal_of.c:295)
· [Thermal core callback](/home/sasha/linux-
cve/drivers/thermal/thermal_core.c:906) · [BPMP zone
registration](/home/sasha/linux-cve/drivers/thermal/tegra/tegra-bpmp-
thermal.c:274) · [Fan registration](/home/sasha/linux-
cve/drivers/hwmon/pwm-fan.c:693)

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The local board file contains all four original names,
and its compiled DTB produces the diagnostic. |
| 6.2 Backport difficulty | Clean application. The preimage matches
exactly, and the patched board compiled against this checkout’s
includes. No adaptation is needed. |
| 6.3 Equivalent fix | The current source, path-limited history, and
before-patch validation agree that the naming defect remains in this
tree. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | ARM64 NVIDIA Tegra board device trees. **PERIPHERAL**
scope for this change: one Jetson TX2 NX Developer Kit DTB. |
| 7.2 Activity | The latest 20 local NVIDIA DTS history entries include
board additions, interrupt corrections, and controller changes. The
affected board file’s history separately traces these four names back to
its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Developers and integrators validating the
Jetson TX2 NX Developer Kit DTB. The board build entry is selected by
`CONFIG_ARCH_TEGRA_186_SOC`. |
| 8.2 Trigger | Checking that DTB against the local thermal-zone schema
reproduces the diagnostic without hardware or elevated privileges.
Ordinary DT compilation succeeded for both versions. |
| 8.3 Severity | **LOW.** One reproducible schema diagnostic identifies
four invalid names. The runtime lookup uses the preserved phandles and
state cells. No crash, loss of cooling, or other runtime failure was
established. |
| 8.4 Risk and benefit | The benefit is narrow and directly tested.
Regression risk is low. The concrete compatibility consideration is an
external consumer that identifies a renamed node by its full path. |

[Board build selection](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/Makefile:28)

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for backporting is the reproduced defect in
this checkout, the clean validation result after the edit, and the exact
preimage match. The limiting factors are low severity and the change to
four DT paths. Hardware operation and downstream overlay use were
unverified and did not drive the decision.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both DTBs compiled. Targeted
validation reported the original names and produced no diagnostic after
the rename. |
| Fixes a real bug affecting users | PASS | Integrators checking this
board encounter a reproducible violation of the tree’s own binding. |
| Important runtime issue | FAIL | Severity is low. The evidence
establishes a validation defect. |
| Small and contained | PASS | Four substitutions in one board file. |
| No new feature or API | PASS | The compiled DTB comparison showed only
the four node-name changes. |
| Applies to the local tree | PASS | Identical preimage and successful
`git apply --check`. |

**9.3 Record:** The applicable exception is a **device-tree correction
for existing hardware**. Ordinary DT compilation already succeeds, so a
compilation failure is not part of the justification. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

**9.4 Record:** The existing-hardware DT exception supports taking this
independently applicable and directly tested correction in v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and diff to `f8f8ded3b8dc` in path-
limited upstream history. `git show -s --format=fuller` verified the
author, body, and sole trailer. |
| 2 | Inspected the full hunk, `--numstat`, and the local schema.
Preprocessed both board sources against local includes and compiled them
with the tree’s `dtc` and the board’s `-@` flag. Both compiled without
diagnostics. Decompiled both DTBs and diffed them. Only the four node
names differed. |
| 3 | Ran line-limited blame, inspected the introductory, sorting, zone-
renaming, and schema commits, checked release ancestry, and searched
board- and author-scoped history. Compared the candidate-parent and
local board blob IDs. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes and
read all four messages. Direct web access to lore failed, with HTTP 403
from `curl`. The `b4` and `liblore` archive queries recovered the thread
and allowed the stable-list searches. |
| 5 | Semcode was unavailable. Used source searches and function bodies
to trace BPMP and fan registration through the thermal core to phandle
matching. Searched NVIDIA DTS files and thermal code for sibling names,
and `arch`, `drivers`, and `Documentation` for old literal map paths. |
| 6 | Verified the tag, Makefile version, `HEAD`, board contents, clean
patch application, and path-limited history. Ran `dt-validate` against
the checkout’s `thermal-zones.yaml` on each compiled DTB. The original
produced one diagnostic naming all four children. The patched DTB
produced none. |
| 7 | Read the board model, its Makefile entry, the Tegra maintainer
entry, and the most recent 20 commits under
`arch/arm64/boot/dts/nvidia`. |
| 8 | Compared validator output, ordinary compiler output, decompiled
properties, and the runtime consumer. Checked the overlay documentation
for explicit target-path support. No hardware test or downstream overlay
audit was performed. |
| 9 | Compared the observed results with the checked-out stable rules
and the requested existing-hardware DT exception. Validation was scoped
to the thermal-zone binding. |

**YES**

 .../boot/dts/nvidia/tegra186-p3509-0000+p3636-0001.dts    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra186-p3509-0000+p3636-0001.dts b/arch/arm64/boot/dts/nvidia/tegra186-p3509-0000+p3636-0001.dts
index d9aafe0531121..4b2fa1a49f051 100644
--- a/arch/arm64/boot/dts/nvidia/tegra186-p3509-0000+p3636-0001.dts
+++ b/arch/arm64/boot/dts/nvidia/tegra186-p3509-0000+p3636-0001.dts
@@ -1176,22 +1176,22 @@ cpu_trip_passive: passive {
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
-- 
2.53.0

