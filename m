Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873753;
	b=cSV8nXSgwBvoWPif1ZRVY0UP8wBg8jT6dnvjUSsOB8ISHWxCoSJzFkUn68Ez+B+TanB8
	 oJ4X4Td3uInyOBbtES3+B1sgFy5eBnyG+XKWwfvrq5WDNaZ6pCN9aomGno0vOaXfovhoX
	 UqAuzLuSZ5BpL3J1QUhFAKDZN3SI8sJJla6SuLtWhs2mSNkftSGlL4Vh/+srtJBlY2/qq
	 PU7p/LhGmui/8yfID4DseEWmo/Qe9jxxVboAf01N0Bn9RWA9RF70w2672drid/8S5PGn7
	 MlNl1oOeTFQn9T0czZOf8zGy/6wudNRne5iDUFIb9NELZzYMCSm1lEytQF31q6DWsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Q8Gx9cVOu2ZUjQ2/JozGehexohGasw72RI6ynPyoYPo=;
	b=LX2kdMh1T7VvB1veC7ZIdmaI9HwTMZYGnZeupgDziI8HMUnTGs5ihzkvGf2fKwa3qlR4
	 Gt6Ca8+LptDIkagoyKg3kbUK4/m1vy0omgkCI3DRsSqCEUC6wFYJFgNxCQEJJGKMvBYWG
	 sw/bOhrrn31nh0E+b/Sgka+uG1erH0NuUZqA9+J5LD1MVE9MwTm3NgTzLIwLuvOpR9266
	 v5M87Mj6MH0/2XKKWePxTlStjBfhLiMkelMUdZokIF9AGWFScBI8vnXmWrBNN0jlGGpHu
	 Iuwo13T4W6JHa3QCKs/h2oSuYhV1pg4Pabg93ztjT2Mo5JJ2uRhzbvAmPFIuBlNNq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6RGNLoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B04D606B869;
	Mon, 21 Dec 2026 17:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6RGNLoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E611F000D9;
	Mon, 21 Dec 2026 17:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873753;
	bh=Q8Gx9cVOu2ZUjQ2/JozGehexohGasw72RI6ynPyoYPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H6RGNLozPOm7ex2JCRUYOO0rbw+1qtuBucD4A5t2eR5A2LfivSv0siJEAySb3dCsY
	 QtKtBWup6F5hJ1YJX9vJwZX+ukLrR7UHfp2up/k5/TOpbHqYKz2+JvmxJVW5KbtMJJ
	 5OR06Jd/hs22mDP6MLhJWEUzDisqFOCTB7u/CwyM/nnA/GywUGQG1YUIT7x4dUZB+n
	 Db/G8wQV2j6BeY0UabsKLo18pDgVPJEeoK1reVL//PSwXip8rtltRlcDHI39WuBPp+
	 LmeGvsaBfHDxA8dsjbvNh5kC41eVpFFPQF/p0HD0ZKyGnfR4iWGC0GNyC43BGOgY6+
	 JxiF2zzAEnuVg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sergey Lebedev <lsa.uz@pm.me>,
	Fernando Rimoli <fernandorimoli11@gmail.com>,
	German Pablo Lindo <germanpapulindez@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] media: ipu-bridge: Add OV13858 sensor config
Date: Mon, 21 Dec 2026 11:53:38 -0500
Message-ID: <20261221171316.1184659-303-sashal@kernel.org>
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

From: Sergey Lebedev <lsa.uz@pm.me>

[ Upstream commit 2ee01a094aba05fb0fc41dbe0c5ddb1a62eeaec5 ]

The Microsoft Surface Pro 11 for Business (Intel Lunar Lake, IPU7) carries
an OV13858 as its rear sensor, enumerated as ACPI device OVTID858. That HID
is not in ipu_supported_sensors[], so ipu_bridge_connect_sensors() passes
over it without logging anything and the IPU is left with an empty graph:

  intel-ipu7 0000:00:05.0: no subdev found in graph

Add the entry, with the two link frequencies ov13858 declares. The bridge
then connects the sensor:

  intel-ipu7 0000:00:05.0: Found supported sensor OVTID858:00
  intel_ipu7_isys: bind ov13858 1-0010 nlanes is 4 port is 0

This machine needs two further fixes before the sensor streams, neither of
them a prerequisite for this entry to be correct: "platform/x86: int3472:
support the POWER1 GPIO type" from Jakob Berg Jespersen, and power
sequencing the in-tree ov13858 driver does not do on this platform. With
all three, libcamera streams SGRBG10 at 4224x3136, 29.95 fps.

Signed-off-by: Sergey Lebedev <lsa.uz@pm.me>
Tested-by: Fernando Rimoli <fernandorimoli11@gmail.com> # Surface Pro 9, IPU6 Alder Lake-P (8086:465d)
Tested-by: German Pablo Lindo <germanpapulindez@gmail.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2ee01a094aba` to the checked-out v7.3.6 tree.** The OV13858
driver already recognizes `OVTID858`, but the Intel IPU bridge omits
that ID when building the camera graph. The two-line patch supplies the
missing entry with the exact frequencies the local sensor driver
declares. It applies cleanly, and the patched bridge object compiles.
The benefit is sensor discovery. The reported Surface Pro 11 still needs
separate power fixes before it can stream.

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `media: ipu-bridge`. Action `Add`. The claimed
intent is to connect the existing OV13858 rear sensor to the IPU graph.
|
| 1.2 Tags | `Signed-off-by: Sergey Lebedev <lsa.uz@pm.me>` · `Tested-
by: Fernando Rimoli <fernandorimoli11@gmail.com> # Surface Pro 9, IPU6
Alder Lake-P (8086:465d)` · `Tested-by: German Pablo Lindo
<germanpapulindez@gmail.com>` · `Signed-off-by: Sakari Ailus
<sakari.ailus@linux.intel.com>`. These are all four trailers. |
| 1.3 Body | On the Intel Surface Pro 11 for Business, ACPI enumerates
`OVTID858`, but IPU7 reports `no subdev found in graph`. The author
shows sensor discovery and binding after adding the entry. The reported
4224×3136 capture at 29.95 fps used the entry **plus** POWER1 support
and sensor power sequencing. The commit names no affected kernel
release. [Author’s v3 submission](https://lists.openwall.net/linux-
kernel/2026/09/19/431) |
| 1.4 Hidden fix | The subject describes a table addition. The before-
and-after logs establish its corrective purpose. An installed sensor
with an existing driver was missing from the graph. |

### Phase 2 · Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/media/pci/intel/ipu-bridge.c`,
**+2/−0**. The single hunk adds a comment and one
`ipu_supported_sensors[]` initializer. No function body changes. |
| 2.2 Before and after | Previously neither table walk considered
`OVTID858`. With the entry, the IVSC readiness check considers a
matching sensor, and normal bridge initialization can construct its
endpoints and publish `link-frequencies`. [Bridge table and
consumers](/home/sasha/linux-cve/drivers/media/pci/intel/ipu-
bridge.c:877) |
| 2.3 Mechanism | A missing ACPI ID in the bridge’s supported-device
table. The local sensor driver already matches that ID and declares
**540 MHz, then 270 MHz**. The proposed count of two fits the bridge’s
three-element array. [Sensor ACPI match](/home/sasha/linux-
cve/drivers/media/i2c/ov13858.c:1757) · [Frequency
menu](/home/sasha/linux-cve/drivers/media/i2c/ov13858.c:940) · [Bridge
configuration type](/home/sasha/linux-cve/include/media/ipu-
bridge.h:118) |
| 2.4 Quality | Low regression risk. The existing matching code checks
the HID and skips disabled devices. The initializer uses the existing
macro, changes no interface, and follows the same registration and error
paths as neighboring sensors. [Matching and
registration](/home/sasha/linux-cve/drivers/media/pci/intel/ipu-
bridge.c:805) |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | The sensor driver’s `OVTID858` match dates to
`5fcf092e0c9f` (v4.13). The original bridge allowlist in `803abec64ef9`
(v5.12) omitted it. The shared IPU bridge name came with `881ca25978c6`
(v6.6). For the reported IPU7 path, both the bridge caller and empty-
graph diagnostic were present by v6.17-rc1, when the bridge still lacked
the ID. This is a longstanding omission with no identified commit
removing working support. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. Blame, historical
file contents and release-tag ancestry establish the relevant history
independently. |
| 3.3 File history | `d6576b85d3fe` added OV5675 in the same two-line
form. Recent local changes include another sensor entry, rotation quirks
and IVSC fixes. The OV13858 submission was a standalone patch. |
| 3.4 Author | Sergey Lebedev also authored `b238116ccd4b`, the separate
Surface Pro 11 rotation quirk. `MAINTAINERS` lists signatory Sakari
Ailus for OV13858 and the IPU6/IPU7 input drivers. [OV13858
maintainership](/home/sasha/linux-cve/MAINTAINERS:20184) · [IPU
maintainership](/home/sasha/linux-cve/MAINTAINERS:13238) |
| 3.5 Prerequisites | The local macro, table, graph builder and sensor
driver supply everything the hunk uses. The newer per-IPU matching
refactor is unnecessary. POWER1 commit `34e31390a3b9` and sensor power
sequencing address a separate streaming dependency. The local INT3472
code lacks POWER1 and the local sensor probe assumes ACPI has already
powered the device. [INT3472 GPIO types](/home/sasha/linux-
cve/include/linux/platform_data/x86/int3472.h:25) · [Sensor
probe](/home/sasha/linux-cve/drivers/media/i2c/ov13858.c:1658) |

### Phase 4 · Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v2 by patch ID.
Reading the archived messages established **v1 → v2 → v3**, with v3 the
latest revision found. All three diffs and the commit have the same
patch ID. v2 shortened log excerpts after a CI line-length warning. v3
rebased the hunk and corrected the logs, capture figures and description
of the power dependencies. [Original
thread](https://lore.kernel.org/linux-
media/20260913100932.92087-1-lsa.uz@pm.me/) · [v3
changelog](https://lists.openwall.net/linux-kernel/2026/09/19/431) |
| 4.2 Review and testing | Original recipients included Sakari Ailus,
Mauro Carvalho Chehab, Hans de Goede, Dan Scally, `linux-media` and
`linux-kernel`. Ailus signed the commit. Rimoli and Lindo supplied the
two test endorsements. The retrieved discussion contains no NAK. |
| 4.3 Hardware reports | Lindo reported a failed rear-camera probe on a
Surface Pro 11 running 7.2.2. That report documents the separate POWER1
problem. He later tested the bridge entry with companion patches. Rimoli
tested the exact entry on a working Surface Pro 9 setup and captured 60
frames at 29.95 fps. His setup also had a chip-ID retry that he reported
was needed for reliable probe. Neither test establishes streaming with
this patch alone on stock v7.3.6. [Original bug
report](https://lore.kernel.org/linux-
media/20260903081557.16603-1-germanpapulindez@gmail.com/) · [Surface Pro
11 test](https://lore.kernel.org/linux-
media/20260913144127.17995-1-germanpapulindez@gmail.com/) · [Surface Pro
9 test](https://lists.openwall.net/linux-kernel/2026/09/14/3017) |
| 4.4 Related work | The thread distinguishes graph registration, sensor
power, chip-ID retries and image rotation. The table entry can be
applied independently. The Surface Pro 11 and Pro 9 rotation quirks
modify a different table. [Author’s follow-up on the two probe
failures](https://lore.kernel.org/linux-
media/20260915072917.85476-1-lsa.uz@pm.me/) |
| 4.5 Stable discussion | Searches of the stable archive for `OVTID858`
and for both `OV13858` and `ipu-bridge` in the subject returned no
matching messages. No reviewer nomination or objection to a stable
backport appeared in the retrieved threads. |

### Phase 5 · Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The changed object is
`ipu_supported_sensors[]`. |
| 5.2 Callers | Its two direct consumers are
`ipu_bridge_ivsc_is_ready()` and `ipu_bridge_connect_sensors()`, both
called by `ipu_bridge_init()`. Local bridge-init callers exist in IPU3
CIO2, IPU6, IPU7, AtomISP, MEI CSI and CVS. [Bridge
initialization](/home/sasha/linux-cve/drivers/media/pci/intel/ipu-
bridge.c:947) |
| 5.3 Callees | `ipu_bridge_connect_sensor()` matches enabled ACPI
devices, parses firmware data, creates endpoint properties and
connection nodes, then registers the software-node group. The supplied
frequencies become a two-element `link-frequencies` property. [Endpoint
properties](/home/sasha/linux-cve/drivers/media/pci/intel/ipu-
bridge.c:543) · [Node registration](/home/sasha/linux-
cve/drivers/media/pci/intel/ipu-bridge.c:836) |
| 5.4 Reachability | On IPU7, PCI probe calls `ipu7_isys_init()`, which
calls the bridge when it needs a graph. The ISYS notifier looks up
remote endpoints. An empty waiting list emits the reported warning and
lets probe continue without the camera. This occurs during device
initialization, before a camera application opens the device. [IPU7
bridge call](/home/sasha/linux-
cve/drivers/staging/media/ipu7/ipu7.c:2146) · [Notifier
warning](/home/sasha/linux-
cve/drivers/staging/media/ipu7/ipu7-isys.c:240) |
| 5.5 Similar patterns | OV5675 uses the same HID-entry pattern. Other
local entries already specify multiple frequencies. Searching local
media and staging-media code found `OVTID858` only in the sensor
driver’s ACPI match table. |

### Phase 6 · Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Target and bug presence | `git describe HEAD` returned **v7.3.6**,
at `1a0388846138`. The local bridge table goes directly from OV08x40 to
OV13B10. The IPU6 and IPU7 callers and the OV13858 driver are present.
[Local insertion point](/home/sasha/linux-
cve/drivers/media/pci/intel/ipu-bridge.c:90) |
| 6.2 Application | `git apply --check --verbose` accepted the upstream
hunk at line 88, offset −14. Applying it to a scratch copy with zero
fuzz also succeeded. That patched source compiled to an x86-64 `ipu-
bridge.o` against the checkout’s prepared headers. |
| 6.3 Equivalent local fix | The candidate is not an ancestor of `HEAD`.
Source inspection and a path-limited `-S'OVTID858'` search of the bridge
and its predecessor found no equivalent entry. |

### Phase 7 · Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | **PERIPHERAL** in system-wide scope. The changed file
is the shared Intel camera bridge under `drivers/media/pci/intel`. The
affected IPU7 caller is under staging. IPU6 also uses the shared file. |
| 7.2 Activity | The latest 20 local Intel media commits include sensor
additions, orientation quirks, IVSC fixes and IPU6 fixes. The table is
actively maintained. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Hardware- and configuration-specific. The affected
systems have an enabled `OVTID858` device and rely on
`CONFIG_IPU_BRIDGE` for their camera graph. The documented platforms are
the Intel Surface Pro 11 for Business and Surface Pro 9. |
| 8.2 Trigger | Normal probe on matching hardware that needs a
synthesized graph. The lookup is deterministic. It requires neither a
timing race nor an unprivileged syscall. |
| 8.3 Severity | **MEDIUM** overall. The omission prevents the rear
sensor from appearing in the camera graph. IPU7 explicitly continues
probing after the warning, so the user-visible failure is loss of camera
functionality. |
| 8.4 Trade-off | High benefit for discovery on affected machines and
low regression risk from a single HID-specific entry. The practical
limit is that a correctly populated graph cannot power the sensor or
repair a failed chip-ID read. |

### Phase 9 · Synthesis and stable rules

**9.1 Record:** The evidence for backporting is the verified local
omission, an exact match to the existing sensor driver, hardware testing
on two IPU generations, a clean application and a successful object
build. The limitation is end-to-end capture on the stock target. Both
hardware reports describe companion changes. That limits the benefit
attributable to this patch, while leaving its graph correction
independently testable.

**9.2 Record:** The checkout’s stable rules expressly admit device-ID
additions. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:12)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | HID, count and frequencies agree
with the local driver. Two hardware testers endorsed the identical
change. |
| Fixes a real user problem | PASS | The rear sensor is omitted from the
graph on reported hardware. |
| Important issue | PASS | Loss of rear-camera discovery is a material
hardware failure. The device-ID provision also applies. |
| Small and contained | PASS | One table initializer and its comment,
+2/−0 in one file. |
| No new feature or API | PASS | Uses the existing bridge mechanism for
an existing sensor driver. |
| Applies to this tree | PASS | Clean apply check, zero-fuzz scratch
application and successful object compilation. |

**9.3 Record:** The applicable exception is an **ACPI device-ID addition
to an existing driver’s hardware table**, with the frequency metadata
that the bridge stores alongside each ID.

**9.4 Record:** The technical evidence supports backporting the entry to
v7.3.6 for sensor discovery.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git rev-parse`, `git describe HEAD`
and the Makefile version fields. A path-limited subject search on
`origin/master` found `2ee01a094aba`. `git show` verified the message
and all trailers. |
| 2 | Inspected `git show --numstat --patch`, the bridge macro and array
bounds, both table consumers, the sensor ACPI table and frequency menu.
`checkpatch.pl` produced no diagnostics. |
| 3 | Ran line-limited blame on the bridge, sensor and IPU7 notifier.
Checked the introducing commits, historical source and release
boundaries using `git merge-base --is-ancestor`. Reviewed path-limited
file and author histories, the rotation and POWER1 commits, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w` and `-m` separately because this
b4 version rejects their combination. Direct web access to Lore failed,
and `-a` alone underreported revisions. `b4 mbox`, `lei q --no-save`,
and the archived v3 and tester emails recovered the threads. `git patch-
id --stable` returned `13ef322304ff7ee58be51fe3e729d80d0b77a0c5` for v1,
v2, v3 and the commit. Targeted stable-list searches returned no
matches. |
| 5 | Semcode was unavailable. `git grep`, `rg` and direct source reads
identified both table walks, the bridge callers, property creation, node
registration, IPU7 notifier behavior and neighboring sensor entries. |
| 6 | Checked candidate ancestry, searched local source and path-limited
history for an equivalent entry, and ran both application checks.
Compiled the patched bridge object in scratch with the bridge enabled
for that compilation. The checkout’s saved configuration disables media.
The tracked source remained clean. |
| 7 | Read the bridge and receiver Kconfig/Makefile entries,
maintainership records and the latest 20 commits under
`drivers/media/pci/intel`. |
| 8 | Cross-checked the probe path and disabled-device guard against the
hardware reports. Inspected local INT3472 GPIO handling and the sensor’s
power assumptions and single chip-ID read. |
| 9 | Checked the six criteria against the local stable rules and the
findings above. **Unverified:** no camera was exercised on this exact
checkout, and the object build was not a boot or streaming test. The
decision relies on the independently verified discovery fix. |

**YES**

 drivers/media/pci/intel/ipu-bridge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 90aa67c5b9ab0..c8eaeaea04eb7 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -89,6 +89,8 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	IPU_SENSOR_CONFIG("OVTI08A1", 1, 500000000),
 	/* Omnivision OV08x40 */
 	IPU_SENSOR_CONFIG("OVTI08F4", 3, 400000000, 749000000, 800000000),
+	/* Omnivision OV13858 */
+	IPU_SENSOR_CONFIG("OVTID858", 2, 540000000, 270000000),
 	/* Omnivision OV13B10 */
 	IPU_SENSOR_CONFIG("OVTI13B1", 1, 560000000),
 	IPU_SENSOR_CONFIG("OVTIDB10", 1, 560000000),
-- 
2.53.0

