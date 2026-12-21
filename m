Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874507;
	b=5YghDzDadi0HoMNh3yVPxwa5c/0PgW9gFcPXnDdZw2e8A5sPoBSZ2zmCMx+RyYNWK5le
	 dE7FJ1FnJl7P6kMFrnKCYsaNAQN19ItyNyRUZxAziT0VefC7sIwP0VXQ7sUYsYZb3M/vQ
	 eEtdxZPdc/wEzDiZiZ5v41Qxi0HHAluS0Lzi0X0rkuK9cQ38wi+/aDXHS0gEvGhMyax6w
	 YXT+t8oliQblVT1Rk9mzfj6ujOBXLTxvQHFRBso1X4DEIP+wpC/YeiJybdnUYI8U3GX5e
	 Dm60fjUnAN7AyqD+M921BPR5BSTd7smILPbW2s4xcnccjMCdIO8eyWQ0y4/VWdf0E9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=12vsP0xrsaVmr8DzHYYcYzNq2EA//5BUeBC6AXXWTmo=;
	b=zz7XSRQAy8UXMeyXDmX+iC5AX45gooDO/y0e+LFIczI99kfgrHk2ZxOTCJL0M64dniRG
	 FolKphYNwenIlXRTyO02eJfsOYC4NWvpHlB9O4zygYXbiwYyzQ6yHZdxdrlLIhhXzZexj
	 f1wBBSLrjrf9WmOXFXzhfy/uQsZ8m4dQLZDLUCS4z005jh7l9Sugkxmo388yHnMcs2nqG
	 LvJX8LGt2LEzGLr5r+uMXAbEX6yu6PDHPVafpa+/2t1jBuwFgEOGIXu3bvQe/kWEJyLdb
	 Fqn4XDCrii6SqusTs9T98RSufPfBQcAUHeLw6qVGLR+M9v0gjPlGUKAQNc4iNwDlu2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGRmMkaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90839606EB20;
	Mon, 21 Dec 2026 17:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGRmMkaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CAB81F000DA;
	Mon, 21 Dec 2026 17:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874507;
	bh=12vsP0xrsaVmr8DzHYYcYzNq2EA//5BUeBC6AXXWTmo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oGRmMkaQPNkLRaMgXVfrCoq/TYfQZbYSxolUKNoybP9cdfNtyQIXG2ZpdVi9z4F8o
	 7Dur1MduVoi/k/2/ej7nM3vgcQYaTVECOAteJcbKdeqPnXWt5JqU/vdjswSEK+Jo/L
	 bFAFbCXgLS5eQkvLAOP3edsYFzv7JgL+0XXSiLsUNAUnyJod0wN67wtu+GbaHxJIr8
	 PMnJeMdAi4uW1sXkYdoBxjPLO9oSPrj/4mV5zEiGYiPbpRnvuqZJOfK4LgmxNZgamL
	 52hkupOBytWkTOERHgb1ptJ5PMrgIm/2zzMGZdPeFnrXi+xH5FRLvjQalKWdqR+SsI
	 mO73JpSA77avw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kate Hsuan <hpa@redhat.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] media: i2c: cvs: Add Lattice device quirk for VID:0x2ac1 PID:0x20d1
Date: Mon, 21 Dec 2026 12:00:22 -0500
Message-ID: <20261221171316.1184659-707-sashal@kernel.org>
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

From: Kate Hsuan <hpa@redhat.com>

[ Upstream commit 7c68f23334a6a0b8b5a1f90dee753b5cfad83304 ]

On Dell laptops such as the XPS 14 (DA14250), the IPU6 camera fails to
initialize due to a missing device quirk for the Lattice device. The
kernel logs the following error during probe:

[  7.299665] intel_cvs i2c-INTC10E0:00: No quirks for device (VID:0x2ac1 PID:0x20d1)
[  7.299976] intel_cvs i2c-INTC10E0:00: error -EREMOTEIO: get caps failed
[  7.300026] intel_cvs i2c-INTC10E0:00: probe with driver intel_cvs failed with error -121

Add a matching quirk entry for VID 0x2ac1 and PID 0x20d1 to allow
intel_cvs to configure the device properly and enable the camera.

Link: https://bugzilla.redhat.com/show_bug.cgi?id=2526246
Signed-off-by: Kate Hsuan <hpa@redhat.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7c68f23334a6` to the checked-out **Linux v7.3.6** tree. Its
Intel CVS driver lacks the `2ac1:20d1` entry, so it sends a capability
query that aborts camera probe on the Dell XPS 14 DA14250. A reporter
tested the proposed quirk and confirmed that the camera produced an
image. The seven-line patch applies cleanly to this checkout. [Hardware
test](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c6) · [Local
probe path](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:765)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `media: i2c: cvs`. Action `Add`. The patch
  maps one Lattice product ID to an existing device quirk.
- **1.2 Record:** The complete trailers are `Link:
  https://bugzilla.redhat.com/show_bug.cgi?id=2526246`, `Signed-off-by:
  Kate Hsuan <hpa@redhat.com>`, and `Signed-off-by: Sakari Ailus
  <sakari.ailus@linux.intel.com>`. Hardware test evidence comes from the
  bug report. [Bug
  report](https://bugzilla.redhat.com/show_bug.cgi?id=2526246)
- **1.3 Record:** The Dell’s `INTC10E0:00` controller reports VID
  `0x2ac1`, PID `0x20d1`. The log records a quirk lookup miss, `get caps
  failed`, and probe failure with `-EREMOTEIO` (`-121`). The built-in
  camera is unavailable. The commit message gives the laptop model but
  no kernel version. [Original
  submission](https://lore.kernel.org/linux-
  media/20260904034344.105034-1-hpa@redhat.com/)
- **1.4 Record:** Although the subject says “Add,” the body documents a
  reproducible loss of existing camera functionality. The reporter
  observed it at boot and confirmed recovery with the quirk. [Failure
  report](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c0) ·
  [Test result](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c6)

### Phase 2 — Diff analysis

- **2.1 Record:** One hunk, one file, **7 additions, 0 deletions** in
  `drivers/media/i2c/cvs/core.c`. Only the static `cvs_quirk_table[]`
  initializer changes. [Submitted
  diff](https://lists.openwall.net/linux-kernel/2026/09/07/1254)
- **2.2 Record:** Before the change, lookup leaves `ctx->quirks` zero
  for `2ac1:20d1`. The new row assigns the same three flags as
  neighboring Lattice PID `20d0`, a mask of `0x105`. The lookup occurs
  during normal I²C initialization. [Local lookup](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:92) · [Flag
  definitions](/home/sasha/linux-cve/drivers/media/i2c/cvs/icvs.h:137)
- **2.3 Record:** This is a hardware protocol quirk. `ICVS_NO_CAPS`
  makes the capability read and subsequent host-ID configuration return
  success without issuing those commands. `ICVS_NO_MIPI_CONFIG`
  suppresses the MIPI configuration write. `ICVS_NO_FW_UPDATE` is
  defined and recorded in this tree, but I found no executable check of
  that flag. The capability-read bypass addresses the logged failure.
  [Capability read](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:335) · [Host-ID
  configuration](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:628)
  · [MIPI write](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:288)
- **2.4 Record:** Regression risk is very low. The matcher requires
  equality on both IDs, the flag combination already has a working
  implementation, and the reporter tested it on the affected hardware.
  The match applies to every controller reporting this pair,
  irrespective of laptop model. [Matcher](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:96) · [Hardware
  test](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c6)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the original table to Miguel
  Vadillo’s `8e2b43d2c10b`, which introduced the CVS driver with `20d0`
  as its only Lattice entry. Ancestry checks place it in **v7.2-rc1**,
  outside v7.1, and in the local v7.3.6 `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` trailer to follow.
  Blame, the driver introduction, and release ancestry establish when
  the omission first appeared.
- **3.3 Record:** Local `core.c` history includes a wake-IRQ fix
  (`fe3dcbd26122`), an ACPI ID (`4ececf7d42f7`), and an IPU PCI ID
  (`a8fec4b13dd5`). The candidate’s upstream context also contains an
  IPU lookup change (`fd6d6d2ace9e`). Those changes do not supply the
  new row or its flags.
- **3.4 Record:** Kate Hsuan is a media I²C contributor and the listed
  maintainer of the IMX471 and T4KA3 sensor drivers. Miguel Vadillo is
  the listed CVS maintainer. Kate’s path-limited history includes both
  sensor drivers and an IMX471 register-size fix. [CVS
  maintainer](/home/sasha/linux-cve/MAINTAINERS:13030) · [IMX471
  maintainer](/home/sasha/linux-cve/MAINTAINERS:25568) · [T4KA3
  maintainer](/home/sasha/linux-cve/MAINTAINERS:27671)
- **3.5 Record:** The table, exact-ID matcher, and all three flag
  definitions exist locally. The patch needs neither the upstream IPU
  lookup change nor the series’ rotation change. The local applicability
  check passed. [Local table](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:68)

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig` matched v1 from September 4 and v2 patch 1/2
  from September 7, 2026. Both have the same patch ID as the commit. The
  retrieved v1 thread contains one message and v2 contains three, all
  from the author. Neither thread contains a review objection, NAK, or
  stable nomination. V2 was the latest revision found.
  [V1](https://lore.kernel.org/linux-
  media/20260904034344.105034-1-hpa@redhat.com/) ·
  [V2](https://lore.kernel.org/linux-
  media/20260907102504.60512-2-hpa@redhat.com/)
- **4.2 Record:** Original recipients included CVS maintainer Miguel
  Vadillo, Sakari Ailus, Mauro Carvalho Chehab, Hans de Goede, Hans
  Verkuil, `linux-media`, and `linux-kernel`. Sakari signed off the
  commit. The retrieved threads contain no formal review or test reply.
  [Submission headers](https://lists.openwall.net/linux-
  kernel/2026/09/07/1254)
- **4.3 Record:** Red Hat Bugzilla records three distinct users
  reporting the failure. The original reporter described it as always
  reproducible, then confirmed detection and image capture with the
  quirk build. Later reports reproduce the lookup miss and `-121` on
  Fedora 7.3.3 and 7.3.4 kernels. The ticket severity is *medium*.
  [Original
  report](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c0) ·
  [Test build and
  result](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c5) ·
  [Second
  report](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c13) ·
  [Third
  report](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c28)
- **4.4 Record:** Patch 2/2 changes sensor rotation in `ipu-bridge.c`.
  The reporter obtained an image with the first quirk and then reported
  it was upside down. That establishes that rotation is independent of
  camera detection. [Series cover](https://lore.kernel.org/linux-
  media/20260907102504.60512-1-hpa@redhat.com/) · [Reporter’s
  observation](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c7)
- **4.5 Record:** I found no stable-specific nomination or objection.
  Direct stable-archive searches returned HTTP errors or no usable
  results, so the wider stable-list history remains unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No function is added or modified. `cvs_set_quirks()`
  is the function that consumes the changed table.
  [Lookup](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:92)
- **5.2 Record:** `cvs_hw_init()` is the only direct caller of
  `cvs_set_quirks()`. The I²C probe path and system resume with an I²C
  client both call `cvs_hw_init()`. The GPIO-only platform probe skips
  the lookup. [Hardware initialization](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:366) · [Resume](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:906) · [Platform
  entry](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:978)
- **5.3 Record:** `cvs_hw_init()` reads the device identity over I²C.
  The matcher stores and logs the selected mask. `cvs_core_probe()` then
  calls `cvs_get_device_caps()` and `cvs_configure_dev_caps()` before
  `cvs_csi_init()`. A failed capability read returns its error before
  V4L2 subdevice registration. [Probe sequence](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:765) · [V4L2
  registration](/home/sasha/linux-cve/drivers/media/i2c/cvs/v4l2.c:549)
- **5.4 Record:** The verified path is `i2c_device_probe()` →
  `cvs_probe()` → `cvs_core_probe()` → `cvs_hw_init()` →
  `cvs_set_quirks()`, followed by the capability check. Normal device
  binding triggers it. Userspace observes the failure when `cam -l`
  lists no camera. [I²C dispatch](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:593) · [CVS
  callback](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:968) ·
  [Userspace
  result](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c11)
- **5.5 Record:** The adjacent NX33 entry uses exactly these three
  flags. The Synaptics entry uses a different mask. The table therefore
  already distinguishes protocol behavior by device identity. [Sibling
  entries](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:68)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`; the Makefile also reports 7.3.6. The local table
  contains `2ac1:20d0` and lacks `2ac1:20d1`.
  [Version](/home/sasha/linux-cve/Makefile:2) · [Local
  table](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:68)
- **6.2 Record:** `git apply --check --index --verbose` succeeded on the
  exact upstream diff. Its sole hunk matched at line 70 with a one-line
  offset. No backport edits are needed.
- **6.3 Record:** The target-path history search found no equivalent
  fix. Inspection confirms that an unmatched ID still reaches the
  capability read and that its failure still aborts probe. [Error
  path](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:778)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, the Intel CVS media I²C camera bridge.
  Its reach is hardware-specific. On affected laptops it determines
  whether the built-in camera is usable. [Driver
  configuration](/home/sasha/linux-cve/drivers/media/i2c/cvs/Kconfig:3)
  · [Hardware
  report](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c14)
- **7.2 Record:** Local history shows active maintenance of media I²C
  and CVS, including wake-IRQ handling and sensor-node registration.
  Blame shows the Lattice row itself dates to the original driver.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems running
  `CONFIG_VIDEO_INTEL_CVS` with an I²C CVS controller reporting
  `2ac1:20d1`. The Dell XPS 14 / Dell 14 Premium DA14250 is confirmed.
  [Kconfig](/home/sasha/linux-cve/drivers/media/i2c/cvs/Kconfig:3) ·
  [Affected
  hardware](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c13)
- **8.2 Record:** Ordinary boot-time probe is sufficient. The original
  reporter reproduced it consistently. No userspace action or race is
  required to cause the failure. [Boot log and
  reproduction](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c0)
- **8.3 Record:** **HIGH functional impact for affected users** because
  they lose the entire built-in camera. The observed failure is confined
  to device initialization. [Failure log and empty camera
  list](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c11)
- **8.4 Record:** **High benefit for affected users, very low regression
  risk.** A hardware test demonstrates restored capture, and the
  behavior change is bounded by an exact two-field match. [Test
  result](https://bugzilla.redhat.com/show_bug.cgi?id=2526246#c6) ·
  [Match condition](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:96)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the missing entry in
  this tree, multiple matching failure reports, successful capture with
  the quirk, an existing identical flag combination, and a clean
  applicability check. The residual risk is variation among hardware
  sharing the same VID/PID. I did not build or hardware-test this exact
  v7.3.6 checkout. Broader stable-list discussion remains unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact ID match, existing flags,
hardware-confirmed image capture |
| Real user-visible bug | PASS | Failed probe and missing camera
reported by three users |
| Important issue | PASS | Complete loss of a built-in peripheral;
hardware quirks qualify under the local rules |
| Small and contained | PASS | One table row, seven lines added, one
file |
| No new feature or API | PASS | Reuses existing flag definitions and
handling |
| Applies to this tree | PASS | Exact upstream diff passed the indexed
applicability check |

- **9.3 Record:** The applicable stable exception is a device-specific
  hardware quirk in an existing driver.
- **9.4 Record:** Recommend taking `7c68f23334a6` unchanged for the
  checked-out v7.3.6 tree.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the commit by exact subject in path-limited
`origin/master` history. `git show` confirmed its author, subject, probe
log, and three trailers. |
| 2 | `git show --numstat --patch` confirmed one `+7/-0` hunk. Inspected
the local matcher, flag definitions, and consumers. `checkpatch.pl` on
`git format-patch` output reported zero errors and warnings; an initial
run on indented `git show` output misread the trailers. |
| 3 | Ran line-limited `git blame`, inspected the driver-introduction
commit, and checked release ancestry with `git merge-base --is-
ancestor`. Path-limited file, author, and keyword histories plus
`MAINTAINERS` established provenance and related changes. Inspected the
upstream IPU lookup diff for dependencies. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, fetched the v1 and v2
threads, and compared their patch IDs with the commit. All three IDs
were `59f21ff4a553593b960a43539661c1c02f1901c8`. Direct web fetches of
lore and Bugzilla failed; `b4` retrieved the submissions and Bugzilla’s
REST API supplied the ticket, comments, test result, and distinct
reporters. Stable-list searches with web, `lei`, and `b4` did not
establish a separate discussion. |
| 5 | Semcode was unavailable. `git grep` and source inspection traced
the matcher, probe and resume callers, capability and MIPI branches, I²C
dispatch, and V4L2 registration. The firmware-update flag search found
its definition and table use only. |
| 6 | Checked `HEAD`, `git describe`, Makefile version, target-file
status, table contents, and path-limited history. The indexed dry run
succeeded at a one-line offset. |
| 7 | Read CVS Kconfig, Makefile wiring, and maintainer entry. Examined
the latest 20 media I²C history entries and the available CVS history. |
| 8 | Cross-checked Bugzilla’s boot logs, camera enumeration, and
successful capture against the local error path and exact-ID matcher. |
| 9 | Compared the verified diff, hardware result, and clean apply
against the checkout’s stable rules. Local hardware execution and
exhaustive stable-list coverage remain unverified. |

**YES**

 drivers/media/i2c/cvs/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/i2c/cvs/core.c b/drivers/media/i2c/cvs/core.c
index 8d857bbd8ab51..048c87fd91887 100644
--- a/drivers/media/i2c/cvs/core.c
+++ b/drivers/media/i2c/cvs/core.c
@@ -70,6 +70,13 @@ static const struct icvs_device_quirk cvs_quirk_table[] = {
 			  ICVS_NO_CAPS |
 			  ICVS_NO_FW_UPDATE
 	},	/* Lattice NX33 */
+	{ 0x2ac1, 0x20d1, ICVS_NO_MIPI_CONFIG |
+			  ICVS_NO_CAPS |
+			  ICVS_NO_FW_UPDATE
+	},	/*
+		 * The Lattice device was found on a Dell laptop
+		 * XPS 14 (Dell 14 Premium) DA14250
+		 */
 	{ 0x06CB, 0x0701, ICVS_SKIP_FW_RESET |
 			  ICVS_HOST_SENSOR_PWR_CTRL |
 			  ICVS_HOST_PRIV_CTRL |
-- 
2.53.0

