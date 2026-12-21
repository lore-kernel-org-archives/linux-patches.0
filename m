Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874600;
	b=a7YgCoY5UJJqsAIzWBK9AVOI+Z3k7cfIWjwvV1R0hAWR3m3+9hesA8KWLoNZ+OzwTH9d
	 DgeWMpErKPCpCJI0mxg8/SwQCTRC6KZIA8qPbRQnt91y2bYil2ng4WgjG2Csciy+FJjjM
	 AHqUupiR0TX2MxgXU6p5E0jmgaqqOGszy7wDuvWbE2ywcbUtgLnwAX0M8QEY9JScjHrQ4
	 pSuDT2v7sVlXvCQLlSWGfDU7EiMWCb6XQ0efnDoGaVfQfhkC91S1mY1kOa6FPySgmUQRV
	 at19q3IlwTGfRk+9kiNbD1YglehW4Ilj9mL/OHOVuWimCklELWITPgZb11FMMhfj3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PRiY6a4vCgVpw+HLBvYB3W/5SkM3rQns6V+kZrxUKVo=;
	b=pmXxsZStpG+mLXajLvItDF1Y6VyNJzINpepWw5SScpOpPUm6nO6w0RmmqTu7glO3fOMe
	 tbELgOHon1+60MeKHCTKLjrXKx4RnEhV6muxm8O1MmxsqgrO8ipLCrn8rR2bK3k3hjsd5
	 iIUJTYn1DmjgXS54GIr1ojuNP5NhJOkzyoI2NeQbfi4z7kGcbyg4iK+frbtwxgQs/MJwV
	 gsVKborV3jg+K8phVYclclsnOoa/nDAS8jjsJEbG4wtwkGad/nSFIWRx+yl90HMAnqKeY
	 TlkuijKmpYa5pgpdKnNRQVGl0bu5efSCJG3I2kJG/kM9PugQmhv2TQcBvzLxT8fwQwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuXUlFIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014266130B8E;
	Mon, 21 Dec 2026 17:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuXUlFIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0F11F008B5;
	Mon, 21 Dec 2026 17:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874599;
	bh=PRiY6a4vCgVpw+HLBvYB3W/5SkM3rQns6V+kZrxUKVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OuXUlFIsLxEb7I5FyUeu0yjJQLxMnAvfD4tQ4l2RECDmuoTVJBTnSQmixiOopxaAN
	 Tpr6CjvNrfs63NyoZj63ypMZRl8AYdlF4oW1ExRLJ/QBPe7gw3QQRjGKl5rWbTYMA4
	 jWWBeVCItrbjGqvl2SNaWOxk2z+UYNOibNzcUOSBwnjsJT+6FB47n2gWFn6NZgdlof
	 MCWVKFw47DUvGIG3rBYPTmHvvucRs1347Y+hZClvCIdn5HT1a/1hxkxBtYgt0jVMii
	 XfrzEFS0/nD40xvIUc6OIcGhBF16qN8V9BDpjT5FGqi7g5wziVMEqnjx6pIkMbyhq7
	 dlCxVWKx1cZyA==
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
Subject: [PATCH AUTOSEL 7.3-6.1] arm64: tegra: Fix up cooling map names on Tegra194
Date: Mon, 21 Dec 2026 12:01:12 -0500
Message-ID: <20261221171316.1184659-757-sashal@kernel.org>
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

[ Upstream commit 7a58d9c9d7c15ec804c7a3cacdc39b6a4b0b93fb ]

Cooling map nodes should be prefixed with map-, so make the necessary
adjustments on Tegra194.

Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7a58d9c9d7c1` to the checked-out **Linux v7.3.6** tree. I
compiled all three affected Jetson board DTBs before and after the
change. The local thermal-zone schema reported four invalid cooling-map
names on each original DTB and produced no diagnostics on any patched
DTB. The decoded trees differed only in those four names. This is a
verified Device Tree correction for existing hardware, with low
regression risk.

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | Subsystem `arm64: tegra`. Action `Fix up`. The stated
intent is to correct Tegra194 cooling-map node names. |
| 1.2 Tags | The sole trailer is `Signed-off-by: Thierry Reding
<treding@nvidia.com>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers. |
| 1.3 Body | The author says cooling-map nodes should use the `map-`
prefix. The message gives no affected version, runtime symptom, crash,
or user report. The local schema and validation results establish the
specific defect. |
| 1.4 Hidden fix | The naming change fixes a reproducible schema
violation. Inspection of the thermal driver found no dependency on the
individual map names that would explain a fan-control failure. |

### Phase 2 — Diff analysis

| Step | Record: finding |
|---|---|
| 2.1 Inventory | `tegra194-p2972-0000.dts` and
`tegra194-p3509-0000.dtsi` each change by `+4/−4`, for `+8/−8` total.
There is one hunk per file. Both edit board data. No function changes. |
| 2.2 Before and after | Each hunk renames `cpu-critical`, `cpu-hot`,
`cpu-active`, and `cpu-passive` to their `map-*` equivalents. The four
`trip` phandles still refer to the same trips, and the respective fan
state pairs remain `3/3`, `2/2`, `1/1`, and `0/0`. |
| 2.3 Mechanism | The local `cooling-maps` schema sets
`additionalProperties: false` and defines map children with
`^map[-a-zA-Z0-9]*$`. All four original names fail that expression. All
four replacements match. |
| 2.4 Quality and risk | The change is minimal. Comparing the complete
decompiled DTBs confirmed that only the four node names changed per
board. The compatibility consideration is software or an overlay that
addresses a node by its old literal path. I found no such reference in
the searched kernel sources. |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame and first release | On P2972, blame traces the names to
`cfe3af19d958`, first released in v5.0. On P3509, current-file blame
points to `1cab0a51f62a`, which moved existing data into the shared
include in v5.12. Blaming the preceding board file traces the names to
`3f9efbbe57bc`, first released in v5.9. The schema gained its explicit
rejection of unmatched children in `e62fc1821363`, first released in
v6.4. |
| 3.2 `Fixes` target | No `Fixes` trailer was supplied. Blame and
release-ancestry checks independently established the provenance above.
|
| 3.3 File history | `fe57ff5365c9` previously corrected thermal
**zone** names. The current checkout still contains all eight old
**map** names. The more recent board-file history includes interrupt-
flag and whitespace changes. |
| 3.4 Author | `MAINTAINERS` lists Thierry Reding and Jonathan Hunter
for Tegra architecture support. Reding authored the original P2972
thermal-zone commit and has recent NVIDIA DTS contributions in this
checkout. |
| 3.5 Prerequisites | Both local file blobs exactly match the upstream
patch preimages. The patch applies independently of the other two
submissions in its series. |

### Phase 4 — Mailing-list research

| Step | Record: finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
`b4 dig -a` found one revision, v1, posted September 2, 2026 as patch
1/3. The retrieved thread contains the three submissions and Reding’s
application acknowledgment. It contains no objection, requested
revision, or stable nomination. [Original submission and thread](https:/
/lore.kernel.org/all/20260902144240.766879-1-thierry.reding@kernel.org/)
|
| 4.2 Recipients and review | `b4 dig -w` identified Thierry Reding, Jon
Hunter, and `linux-tegra@vger.kernel.org`. Both listed Tegra maintainers
were included. The retrieved thread contains no independent review or
test acknowledgment. |
| 4.3 Bug report | The commit has no report link or reporter trailer,
and the original thread describes no field failure. The schema
diagnostic was independently reproduced locally. |
| 4.4 Series | Patches 2/3 and 3/3 make analogous changes to Tegra186
and Tegra210 in separate files. The Tegra194 validation test passed with
patch 1/3 alone. |
| 4.5 Stable discussion | The stable-inbox subject query and stable-
recipient searches returned no matching messages. Direct web access to
the archive was unavailable, so I also queried it with the public-inbox
client used by `b4`. No stable-specific rationale was verified. |

### Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 Modified functions | None. The relevant consumer is the existing
OF thermal cooling-map parser in `drivers/thermal/thermal_of.c`. |
| 5.2 Callers | During thermal zone or cooling-device registration,
`__thermal_zone_cdev_bind()` invokes `tz->ops.should_bind` for each
trip. The OF registration code assigns `thermal_of_should_bind()` to
that callback. |
| 5.3 Callees | `thermal_of_should_bind()` looks up the parent named
`cooling-maps`. `thermal_of_cm_lookup()` walks its children and reads
`trip`. `thermal_of_get_cooling_spec()` reads `cooling-device` and its
state arguments. None of these functions matches the individual child by
name. |
| 5.4 Reachability | The Tegra BPMP thermal probe registers the zone,
and the PWM fan probe registers the cooling device. The naming defect is
directly observable when validating the board DTB. No unprivileged
runtime trigger or cooling malfunction was established. |
| 5.5 Similar patterns | The local Tegra186 and Tegra210 board sources
also contain `cpu-*` map names. Their separate patches explain the
series structure. Searches of the Tegra sources, thermal driver, and PWM
fan driver found the old names only in board declarations. |

### Phase 6 — Applicability to the checkout

| Step | Record: finding |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both affected files contain all four original names, and
this checkout’s binding rejects them. |
| 6.2 Backport difficulty | Clean application. `git apply --check
--verbose` accepted both hunks. No context adjustment or prerequisite
commit is needed. |
| 6.3 Equivalent fix | The original DTBs still produced the diagnostic
on all three boards. The earlier thermal-zone rename did not resolve
this map-name violation. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL** under the requested classification.
The change is confined to arm64 NVIDIA Tegra194 board descriptions. |
| 7.2 Activity | The last 20 local NVIDIA DTS commits include board
additions, interrupt fixes, and Tegra194 and Tegra264 updates. The
directory is active. Blame separately establishes the age of these
particular mappings. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Three DTBs selected by `CONFIG_ARCH_TEGRA_194_SOC`
consume these files: Jetson AGX Xavier Developer Kit, Jetson Xavier NX
Developer Kit with SD card, and Jetson Xavier NX Developer Kit with
eMMC. |
| 8.2 Trigger | Validating any of the three original DTBs against the
local thermal-zone binding reproduced the diagnostic. The check requires
neither Tegra hardware nor a timing condition. |
| 8.3 Severity | **LOW.** Each original DTB compiled successfully and
generated one thermal-schema diagnostic listing the four invalid names.
No runtime failure was verified. |
| 8.4 Risk–benefit | The benefit is concrete for board maintainers and
users validating these DTBs. Regression risk is low because the compiled
cooling properties and the driver’s lookup inputs are preserved. Out-of-
tree consumers of literal node paths remain unverified. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes a reproduced local
binding violation, a clean standalone application, and successful
before-and-after tests on every affected DTB. The limiting consideration
is low severity. Hardware fan operation and out-of-tree overlay
compatibility were not tested, and neither is needed to establish the
validation fix.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | All three compiled DTBs passed
the targeted thermal-schema check after the rename. |
| Fixes a real bug affecting users | PASS | The validator identified the
four invalid names on each affected board before the change. |
| Fixes an important runtime issue | FAIL | The demonstrated impact is a
schema diagnostic. No crash, corruption, hang, or hardware malfunction
was established. |
| Small and contained | PASS | Eight names across two board files,
`+8/−8`. |
| No new features or APIs | PASS | The change corrects existing node
names and preserves the compiled property values. |
| Applies to the local tree | PASS | Exact preimage matches and
successful `git apply --check`. |

**9.3 Record:** The applicable exception is a **Device Tree correction
for existing hardware**. Ordinary DTB compilation already succeeded. The
demonstrated improvement is conformance to the binding shipped in this
tree.

**9.4 Record:** The verified DT defect, low regression risk, and absence
of prerequisite changes justify backporting this commit to v7.3.6.

### Verification

- **Phase 1.** Checked the repository root, Makefile version, `git
  describe HEAD`, and commit identity. Path-limited subject searches
  located the upstream commit on `origin/master`. `git show
  --format=fuller` verified its author, body, and sole trailer. The
  matching project directory had no memory index.
- **Phase 2.** Inspected both Git hunks, their blob IDs, and the diff
  statistics. Read the local map-name expression and its
  `additionalProperties` constraint. [Thermal-zone
  binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/thermal/thermal-zones.yaml:187)
- **Phase 3.** Ran line-limited blame on both current files and the
  P3509 predecessor. Inspected the introducing, move, binding, and
  earlier zone-rename commits. Used `git merge-base --is-ancestor`
  against release tags and `HEAD`, path-limited file and author
  histories, and `MAINTAINERS` to verify release boundaries, local
  ancestry, and ownership. [Tegra maintainers](/home/sasha/linux-
  cve/MAINTAINERS:26866)
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and `-m`, then read all four
  messages in the saved thread. Direct archive web requests failed,
  including HTTP 403 on the stable search. After correcting an initial
  client-configuration error, the public-inbox subject search retrieved
  the original thread and the stable-specific queries returned no
  matches. [Patch thread](https://lore.kernel.org/all/20260902144240.766
  879-1-thierry.reding@kernel.org/)
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection verified the probe, callback assignment, child
  iteration, phandle comparisons, and state decoding. Searched for
  sibling declarations and literal old paths. [Thermal core
  binding](/home/sasha/linux-cve/drivers/thermal/thermal_core.c:906) ·
  [OF map lookup](/home/sasha/linux-
  cve/drivers/thermal/thermal_of.c:295)
- **Phase 6.** Compared `HEAD` blobs with the upstream parent, searched
  local file history for related fixes, and ran `git apply --check
  --verbose`. Both preimages matched and both hunks passed. A final
  scoped `git diff` confirmed the board sources were untouched.
- **Phase 7.** Inspected the last 20 commits under
  `arch/arm64/boot/dts/nvidia`, the board model properties, the P3509
  include sites, and the three configured DTB targets. [NVIDIA DTB
  targets](/home/sasha/linux-cve/arch/arm64/boot/dts/nvidia/Makefile:29)
- **Phase 8.** Used the checkout’s `dtc` to compile the three DTBs
  before and after in a temporary directory. Decompiled all six and
  compared each pair. Normalizing exactly four child names made each
  pair identical. Ran `dt-validate` with the checkout’s `thermal-
  zones.yaml` and inspected its output: three diagnostics before, zero
  after. This test covered the thermal binding. Hardware behavior and
  external overlays remain unverified.
- **Phase 9.** Compared those results with the checkout’s stable rules
  and the requested existing-hardware DT exception. The decision rests
  on the reproduced validation defect and measured patch scope. [Local
  stable-kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

**YES**

 arch/arm64/boot/dts/nvidia/tegra194-p2972-0000.dts  | 8 ++++----
 arch/arm64/boot/dts/nvidia/tegra194-p3509-0000.dtsi | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra194-p2972-0000.dts b/arch/arm64/boot/dts/nvidia/tegra194-p2972-0000.dts
index 5462200f11767..478464464bcba 100644
--- a/arch/arm64/boot/dts/nvidia/tegra194-p2972-0000.dts
+++ b/arch/arm64/boot/dts/nvidia/tegra194-p2972-0000.dts
@@ -2450,22 +2450,22 @@ cpu_trip_passive: passive {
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
diff --git a/arch/arm64/boot/dts/nvidia/tegra194-p3509-0000.dtsi b/arch/arm64/boot/dts/nvidia/tegra194-p3509-0000.dtsi
index 6f4879c49da24..569d181b2ad2d 100644
--- a/arch/arm64/boot/dts/nvidia/tegra194-p3509-0000.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra194-p3509-0000.dtsi
@@ -2433,22 +2433,22 @@ cpu_trip_passive: passive {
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

