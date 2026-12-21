Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873704;
	b=2MvSUg4HOXkwFeuDDhIukisEg2gyR8n6/r4ADRkyX8aOjhfRCEh+8/zldPRNnB0OqNA0
	 xJXEE3VKd4RbyWS0vXpF6YZnD/jaY5bHM2EdKrXw3R35SJsfZg6xJEc4mHNdyLt6N1six
	 aHpIiOIOe9A9OPuRv/RenL/1AZP7uHSqIekoqmXMsmE8nOjiTYLM8mGle3WpS2T/CznTd
	 tYC38wVJQ5g+Q0bxE74GaVCzDFOiu0E7x0ArE7TNGBC9dvLuG8TKij6GJ2aDTAp7eIP/j
	 Nc/JRNI64ZfnEwttbKFqaqpWqOEYsaZmlBkHzvnlhpMf93bOSJEU8SBvSwTXxzTp5rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=rJyEOf3/P6vDSE9oI0Ik0uBAi7HwwXaPeUvB9JuCgY8=;
	b=Q3Apb3fOgUBudsRh5PtXYZ4ZDiMIpVDmeFAqmZ55PqRWKFXwJgdrs7FREDblmu3IeG2h
	 C1OOFLKpYQlxFB8H3nwXXWtyLluEuQQIgXCl4Sdp4Vt+lHYqhnpMTdkB3QbKBzSRPV5wy
	 HS2KPKT7fOjvU/xM0VduaZfOPCL9I5By/QPydzu1GF/tAXOixRIM2ajTe2Z8rRrJHqw4v
	 cGrGklwIzwXSZSFsvvP145ZJQ+vPrfMqtnxmiN5HNGr8+MawtQT105jVrVmHFe4ql5Fdf
	 4o920Unm6Enmq9f52e6dzH3VloTH/tIk2dKTrA4KNyn60HBlzZfeGoYNru5VkmwSeqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSLKqu8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9299606EB3F;
	Mon, 21 Dec 2026 17:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSLKqu8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBB81F00ACA;
	Mon, 21 Dec 2026 17:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873704;
	bh=rJyEOf3/P6vDSE9oI0Ik0uBAi7HwwXaPeUvB9JuCgY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XSLKqu8NDoFK1esooaVg4VAHHUuc1lHo8kpnZo2NnuVz22UUoQbVww1RLMo21IhSO
	 DM5rUeTxkVVaSZzERG9iAw1kYD2fnUgxI712KW+7uHmXBKsub9Evqylgk7OVl80E+o
	 E1+J7wfeUBjO+1JEvFzg2a19vhvmREH66UcYihKMePVPOavirRQ3tEf+e4/v7UWE43
	 4/v9aP6NReXJB/Umys4/5boRHTZoy7XicOV/gcsoyTAz4GduVnitBnnQG4YeNcF5UC
	 J2h6wwee10D84J2T+N06P1ZVoFXX+ER4ysZFGqD+fEkjFEmJsC4m+Kl7DRhM1D4Gas
	 WlKFcu4e+fLZg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dirga Yuza <dirgayuza123@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ACPI: video: add backlight=native DMI quirk on Acer Nitro AN515-58
Date: Mon, 21 Dec 2026 11:53:10 -0500
Message-ID: <20261221171316.1184659-275-sashal@kernel.org>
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

From: Dirga Yuza <dirgayuza123@gmail.com>

[ Upstream commit efed63bc78ede446f8bdc3b7b1730882016d332d ]

The Acer Nitro AN515-58 requires the same quirk entry as AN515-46, since
its firmware also advertises the NVIDIA WMI EC backlight GUID. However,
on this hybrid graphics setup, the internal display is wired to the
Integrated GPU (Intel Iris Xe Graphics).

As a result, the nvidia_wmi_ec_backlight driver fails to probe, leaving
no backlight device registered and rendering the brightness keys and
desktop brightness slider non-functional.

Setting acpi_backlight=native allows intel_backlight to register its
backlight interface and restoring brightness control. Add a DMI
quirk entry so this model uses the native backlight by default.

Signed-off-by: Dirga Yuza <dirgayuza123@gmail.com>
Link: https://patch.msgid.link/20260911143306.49015-1-dirgayuza123@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `efed63bc78ede` to the checked-out v7.3.6 tree.** On the
reported Acer Nitro AN515-58, the default backlight selection leaves the
user unable to adjust panel brightness. The author reports that
`acpi_backlight=native` restores it. This eight-line quirk selects that
same setting automatically for the matching laptop. The patch applies
cleanly, and the patched source compiles against the local kernel
configuration. [Original hardware report](https://lore-
kernel.gnuweeb.org/linux-
acpi/20260911143306.49015-1-dirgayuza123@gmail.com/T/)

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ACPI: video`. Action `add`. The stated intent
is to select native backlight control by default on the Acer Nitro
AN515-58. |
| 1.2 Tags | `Signed-off-by: Dirga Yuza <dirgayuza123@gmail.com>` ·
`Link:
https://patch.msgid.link/20260911143306.49015-1-dirgayuza123@gmail.com`
· `Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>`. These
are the complete commit trailers. |
| 1.3 Body | The author reports an Intel Iris Xe–wired internal panel,
an unsuccessful NVIDIA WMI EC backlight probe, and no registered
backlight device. Both the brightness keys and desktop slider stop
working. Forcing native control restores `intel_backlight` and
brightness adjustment. The message gives no affected kernel version,
probe error code, or firmware trace. |
| 1.4 Hidden fix | The subject says “add,” but the body documents a
failure and a working override on existing hardware. The addition makes
that workaround the default. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/acpi/video_detect.c`, with 8
additions and 0 deletions. One hunk adds an initializer to
`video_detect_dmi_table[]`. No function body changes. |
| 2.2 Before and after | Previously the AN515-58 had no entry in this
table and proceeded to autodetection by default. The new entry invokes
`video_detect_force_native()` when both vendor and product match. During
normal initialization, the selector then returns `acpi_backlight_native`
ahead of the NVIDIA EC choice. An explicit command-line choice still has
higher priority. |
| 2.3 Mechanism | This is a firmware-selection quirk. The local detector
queries the NVIDIA WMI brightness **source** and recognizes EC ownership
only when the query succeeds and returns `WMI_BRIGHTNESS_SOURCE_EC`. The
report establishes the failed probe and working override. It does not
provide the raw source-query result from the laptop. |
| 2.4 Quality | The callback sets the same backlight type as the working
boot option. The entry follows the neighboring Acer quirk and changes no
shared algorithm. The scope caveat is that `DMI_MATCH` uses substrings,
so product-name suffix variants also match. [Selection
order](/home/sasha/linux-cve/drivers/acpi/video_detect.c:1037) · [DMI
matching](/home/sasha/linux-cve/drivers/firmware/dmi_scan.c:847) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `fe7aebb40d42b` introduced NVIDIA EC detection. Ancestry
places it after v6.0 and in v6.1-rc1. `3bd6bce36975f` introduced the
native callback, and `525ba51157ac6` added the neighboring AN515-46
entry. All three are ancestors of local `HEAD`. This dates the selection
mechanism. The first release affected on the AN515-58 itself is
unverified. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. |
| 3.3 File history | The local history includes analogous Acer, HP and
Dell native-backlight quirks. The more recent `3d7ed9b8ef47b` fixes PCI
reference handling in the same file. The candidate changes only the
table entry. |
| 3.4 Author | A path-limited author search through the candidate found
only this commit by Dirga Yuza under `drivers/acpi`. Local `MAINTAINERS`
lists Rafael J. Wysocki as ACPI maintainer and Len Brown as reviewer.
Wysocki signed off the commit. [ACPI maintainers](/home/sasha/linux-
cve/MAINTAINERS:278) |
| 3.5 Prerequisites | The DMI table, callback, native enum value,
selection logic, and neighboring context all exist locally. No
prerequisite patch or adaptation is needed. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the patch ID. Its revision
search found one v1 dated September 11, 2026. The retrieved mailbox and
archive mirror contain the submission with zero replies. There was no
NAK, requested revision, or reviewer stable nomination in that thread.
[Original thread](https://lore-kernel.gnuweeb.org/linux-
acpi/20260911143306.49015-1-dirgayuza123@gmail.com/T/) |
| 4.2 Recipients | `b4 dig -w` and the mail headers identify Rafael J.
Wysocki and Len Brown as direct recipients. The author copied `linux-
acpi` and `linux-kernel`. The commit has the maintainer’s sign-off and
no independent `Reviewed-by` or `Tested-by` trailer. |
| 4.3 Bug report | The submission itself records the symptoms and
successful boot-option workaround. It links no separate bug tracker or
sanitizer report. The number of affected users is unknown. |
| 4.4 Series | The archive and `b4` identify a standalone `[PATCH]`. An
author-and-subject search found one matching ACPI submission. |
| 4.5 Stable discussion | A stable-list message about the AN515-46
mentions the AN515-58 as a sibling with the same failure mode. The
search found no separate nomination or objection specific to this
candidate. [Stable-list message](https://lore-
kernel.gnuweeb.org/stable/20261019135441.1420968-190-sashal@kernel.org/)
|

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The existing functions that give the new
table entry its effect are `video_detect_force_native()` and
`__acpi_video_get_backlight_type()`. |
| 5.2 Callers | On the first backlight-type query, the selector calls
`dmi_check_system(video_detect_dmi_table)`. The DMI walker invokes the
callback on a match. Both Intel backlight registration and NVIDIA WMI
probe consult this selector. [Detector
initialization](/home/sasha/linux-cve/drivers/acpi/video_detect.c:1013)
|
| 5.3 Callees | The quirk callback assigns `acpi_backlight_native` and
returns zero. The Intel driver checks
`acpi_video_backlight_use_native()` before calling
`backlight_device_register()`. The NVIDIA probe checks the selected type
and can return on a brightness-level query error before registering its
device. [Intel registration](/home/sasha/linux-
cve/drivers/gpu/drm/i915/display/intel_backlight.c:946) · [NVIDIA
probe](/home/sasha/linux-cve/drivers/platform/x86/nvidia-wmi-ec-
backlight.c:90) |
| 5.4 Reachability | Intel connector registration calls
`intel_panel_register()`, which calls
`intel_backlight_device_register()`. Provider selection happens during
device registration. An ordinary desktop user encounters the consequence
afterward when trying to adjust brightness. [Connector
registration](/home/sasha/linux-
cve/drivers/gpu/drm/i915/display/intel_connector.c:154) · [Panel
registration](/home/sasha/linux-
cve/drivers/gpu/drm/i915/display/intel_panel.c:607) |
| 5.5 Similar patterns | The local table already groups native overrides
for machines with unsuitable NVIDIA EC backlight selection, including
the Dell G15 5515, HP OMEN 16-n0xxx, and Acer Nitro AN515-46. [Existing
quirk group](/home/sasha/linux-cve/drivers/acpi/video_detect.c:887) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. Its ACPI video detector contains the relevant selection
path and has no AN515-58 entry. |
| 6.2 Application | The local file and the candidate’s parent have the
identical Git blob `e3b69f876d247`. `git apply --check --index` passed.
A temporary copy of the patched file compiled to an x86-64
`video_detect.o` against the local configuration, and the object
contains the new model string. |
| 6.3 Equivalent fix | The model-specific ACPI video history search
found none. There is an AN515-58 entry in `acer-wmi.c`, but its data
sets `predator_v4` and `pwm`. It does not select the ACPI backlight
provider. [Existing Acer platform quirk](/home/sasha/linux-
cve/drivers/platform/x86/acer-wmi.c:458) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** ACPI video selects the system’s
backlight provider. This change affects that decision only for matching
DMI strings. |
| 7.2 Activity | The latest 20 local `drivers/acpi` commits include
active fixes to video, platform profiles, PCI, and ACPICA. The video
detector’s own history shows repeated use of this model-specific quirk
mechanism. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of matching Acer Nitro AN515-58 systems with
the reported Intel-driven panel and ACPI video/backlight support. |
| 8.2 Trigger | Normal device initialization with default provider
selection is sufficient on the reported configuration. No privileged
user action or timing race is required. Frequency across firmware and
hardware variants is unverified. |
| 8.3 Severity | **MEDIUM.** The reported failure removes both ordinary
ways to adjust internal panel brightness. The author demonstrated the
functional impact and recovery with the native override. |
| 8.4 Benefit and risk | **High benefit for affected users, low
regression risk.** The quirk restores a routine laptop function without
a boot parameter. The main residual uncertainty is coverage of variants
sharing the product-name substring. An explicit boot override remains
available. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a concrete hardware failure, a reported
working override, matching local code, an established callback, a clean
application, and a successful object build. **Residual risk:** hardware
coverage beyond the reported configuration is unknown. I did not boot
the patched kernel on an AN515-58. |
| 9.2 Stable checklist | **1. Correct and tested — PASS.** The quirk
selects the author-tested setting, and the patched object builds. **2.
Real user bug — PASS.** Keys and slider lose brightness control. **3.
Important issue — PASS.** Complete loss of panel brightness adjustment
qualifies as a hardware quirk under the local rules. **4. Small and
contained — PASS.** Eight added lines in one table. **5. No new feature
or API — PASS.** The existing provider and callback are reused. **6.
Applies locally — PASS.** Identical preimage and successful apply check.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9) |
| 9.3 Exception | Model-specific hardware workaround for an existing
driver. The local stable rules explicitly include hardware quirks. |
| 9.4 Decision | Include the commit unchanged in the checked-out v7.3.6
tree. |

### Verification

- **Phase 1:** Established the checkout from `git describe`, `HEAD`, and
  the Makefile. Located the candidate by its exact subject in
  `drivers/acpi/video_detect.c` and read its full commit message and
  trailers.
- **Phase 2:** Inspected the complete diff, `--numstat`, the parent’s
  table and callback, the selector precedence, and the DMI matcher.
  Confirmed one initializer, two substring matches, and no function
  changes.
- **Phase 3:** Ran line-limited blame, inspected the originating and
  neighboring commits, checked ancestry with `git merge-base --is-
  ancestor`, and searched path-limited file, function, and author
  history. Checked the ACPI maintainer listing.
- **Phase 4:** The initial `b4 dig` request returned HTTP 503. The retry
  and `-a`, `-w`, and mailbox retrieval succeeded. Direct lore web
  requests were blocked; the archive mirror independently confirmed the
  message, recipient list, zero replies, and stable-list cross-
  reference.
- **Phase 5:** Semcode was unavailable. Used source searches and
  function bodies to trace DMI dispatch, Intel connector-to-backlight
  registration, NVIDIA probe exits, and the existing userspace
  brightness attribute.
- **Phase 6:** Compared Git blob IDs, checked the patch against the
  index, searched for an equivalent model fix, compiled the candidate
  source with local Kbuild, and inspected the resulting object.
- **Phase 7:** Read `MAINTAINERS` and the latest 20 path-limited
  subsystem and file commits to verify ownership, activity, and
  comparable quirks.
- **Phase 8:** Cross-checked the author’s hardware report against
  Kconfig, the registration paths, and DMI matching semantics. The
  laptop’s raw WMI response, exact probe error, and behavior across all
  matching variants remain unverified.
- **Phase 9:** Read the checkout’s stable rules and confirmed the
  candidate is in mainline history. Hardware validation rests on the
  author’s reported native-override result. Local validation covered
  application and compilation.

**YES**

 drivers/acpi/video_detect.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
index e3b69f876d247..3037fd18d4206 100644
--- a/drivers/acpi/video_detect.c
+++ b/drivers/acpi/video_detect.c
@@ -929,6 +929,14 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
 		DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-46"),
 		},
 	},
+	{
+	 .callback = video_detect_force_native,
+	 /* Acer Nitro AN515-58 */
+	 .matches = {
+		DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+		DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-58"),
+		},
+	},
 
 	/*
 	 * x86 android tablets which directly control the backlight through
-- 
2.53.0

