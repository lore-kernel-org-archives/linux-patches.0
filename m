Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874658;
	b=q5+S1+bZOUQL9h91PKuaiYUAY7PmWyup06VR+yboJpXs4gO4I/6i2SeDwcCp8Gaq6s85
	 BGse33JxwKFAQF66cEICyRxhtKlEZmC1CJnpguZRSur0D/e7mUeqK0mBHIsw3EmbqC9Oo
	 h7UT5JbxiihZ4bpDAkADXweWCPuFAc374Q+RG7wpaWwzW4k0b/V/rKMXKCGkgGxC60N1W
	 S2P92s3jtqR3Kq4aVnnys68iBpXwIrKfHdZWWTkc8Qomq6toZpSdWKAGRsRoNSdiRMKyU
	 xLBD2Ac0zPhxWK2qYnk9xA0VbBe7bTswCmzLtZGxgNUx9UQRo+eVEnT6cNVYh2m4/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IgD3hWHqnW4lWo9G7+smsJr0xr5SyPDtXpPMaCPbWWY=;
	b=aDijW/VzTHVcZn8aiQrZEDb2vRFgzN5lcPJPym7gnQudVMufTkxaDOXgM/slMRHTB4K7
	 foP4ZCSbWZIgya83jykl62EPFr8VkFo6lwUcsc8C7oNg2xfrJA3p9noUBZcnn/v58kj0q
	 nDpWakKhexi+UpXoH4j1tBGSFgKe16rGIt6CU1ZZ5lF9ueVDxH2zlLNbRVcEEH231FmPK
	 iCBnARb1XufAohkN9r70o6c1zoDz49o9yx2fkY6baVbne8dSKZM2HM4m4x2y2ed0Xuy6z
	 /sSvlx85hJiWi6zsgJxpVUs6XWwtMVp8Egoc5M7Da6/KR5hfqc1aIrIuJzfa9la765g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1kXKc7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09A761395CD;
	Mon, 21 Dec 2026 17:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1kXKc7L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395A71F000DB;
	Mon, 21 Dec 2026 17:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874658;
	bh=IgD3hWHqnW4lWo9G7+smsJr0xr5SyPDtXpPMaCPbWWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L1kXKc7L5yJL4HowaYlXA1N+z8PWemjgw2V1xoYH5+YIQE9x5wZmj4jAxOs7B5Gf2
	 hqKLUv392uLykJ5gn0Clx9cEqPmMPXt6GIqVpNRh//to6wQ4tzd09oOIptMhYo2z44
	 59Y5+lHlrDcu8KduHbeICFP3hdSkssGvoPc5p4G9ZFj/tDbXIGbwW5lMMrORhevXrF
	 iccCzCwO7isQwgi9FPJljcTwWetoSZDfTFSbN4mrlYXyNCEyPdgDY5lImCLT7W7SFl
	 ry1Y5wLX5QxYPFUqP2SPEtj/mIsTut7u9h/4LGtYA1yXkl7mBH9MZgd03dqwoKDx+p
	 0IvDp6nYrUrfg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rodnei Cilto <rcilto1@lenovo.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: amd: yc: Add DMI quirk for Lenovo V15 AMN G6
Date: Mon, 21 Dec 2026 12:01:45 -0500
Message-ID: <20261221171316.1184659-790-sashal@kernel.org>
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

From: Rodnei Cilto <rcilto1@lenovo.com>

[ Upstream commit ac0113d24575f56678c1d39891fadba3002ddbdb ]

The Lenovo V15 AMN G6 (product name 83VD and 84CS) uses the ACP6x PDM
interface for its internal digital microphone array.

Its firmware exposes neither the AcpDmicConnected _DSD property
nor the _WOV method, causing acp6x_probe() to fall through to
the DMI check and return -ENODEV. As a result, acp_yc_mach.0
is not bound and no capture device is registered.

Add a DMI quirk entry for this model. With it, the machine
driver binds correctly and the DMIC capture device becomes
available.

Capture was verified working with arecord and PipeWire.

Signed-off-by: Rodnei Cilto <rcilto1@lenovo.com>
Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Link: https://patch.msgid.link/20261030-ideapad-mic-support-v1-1-7677371af384@lenovo.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `ac0113d24575` to the checked-out **Linux
v7.3.6** tree (`1a0388846138`). On the reported Lenovo firmware, the
local driver returns `-ENODEV` before registering the internal
microphone. The patch adds the two missing DMI matches, applies cleanly,
and uses the capture card already present in this tree. The author
verified recording with `arecord` and PipeWire. [Original submission and
review](https://lore.kernel.org/linux-sound/20261030-ideapad-mic-
support-v1-1-7677371af384@lenovo.com/T/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: amd: yc`. Action `Add`. The stated
  intent is to enable the existing ACP6x microphone driver on two Lenovo
  V15 AMN G6 machine types.
- **1.2 Record:** The complete trailers, in order, are `Signed-off-by:
  Rodnei Cilto <rcilto1@lenovo.com>`, `Reviewed-by: Vijendar Mukunda
  <Vijendar.Mukunda@amd.com>`, `Link:
  https://patch.msgid.link/20261030-ideapad-mic-
  support-v1-1-7677371af384@lenovo.com`, and `Signed-off-by: Mark Brown
  <broonie@kernel.org>`. There is no separate reporter or tester
  trailer. The author records the capture test in the body.
- **1.3 Record:** The author reports that firmware supplies neither the
  `AcpDmicConnected` property nor the `_WOV` method. Without a DMI
  match, `acp_yc_mach.0` fails to bind, leaving applications without the
  internal microphone capture device. The report names both product IDs
  and gives no affected kernel version. [Patch
  submission](https://patch.msgid.link/20261030-ideapad-mic-
  support-v1-1-7677371af384@lenovo.com)
- **1.4 Record:** This is a functional fix under an “Add” subject. The
  symptom is observable before the change, and the author reports
  successful recording afterward.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, **14 additions and zero
  deletions**. The only modified object is `yc_acp_quirk_table[]` in
  `sound/soc/amd/yc/acp6x-mach.c`. No function changes.
- **2.2 Record:** Before the patch, neither `84CS` nor `83VD` has a
  matching entry. Afterward, each has a row pairing its product name
  with board vendor `LENOVO` and selecting `&acp6x_card`. The affected
  path is machine-driver initialization.
- **2.3 Record:** This is a hardware-detection quirk. When `_WOV`
  evaluation fails, the local probe jumps directly to `check_dmi_entry`.
  Without a selected card, it returns `-ENODEV`. A matching row supplies
  the card and lets the probe reach `devm_snd_soc_register_card()`. An
  explicit firmware `_WOV` value of zero still exits before DMI lookup.
  [Local probe](/home/sasha/linux-cve/sound/soc/amd/yc/acp6x-mach.c:964)
- **2.4 Record:** Regression risk is low. Both DMI fields must match.
  The qualification is that `DMI_MATCH` uses substring matching, so a
  longer Lenovo product string containing either ID can also match. The
  adjacent Lenovo entries use the same convention. [DMI
  implementation](/home/sasha/linux-cve/drivers/firmware/dmi_scan.c:847)

### Phase 3 — Git history

- **3.1 Record:** Blame and release ancestry trace the DMI gate and
  `-ENODEV` return to `fa991481b8b22`, the original YC machine driver,
  first released in v5.16. The current missing-`_WOV` fallback comes
  from `984795e76def5`, first released in v6.13. These dates establish
  the driver history. The first kernel used on the affected laptop is
  unverified.
- **3.2 Record:** The commit has no `Fixes:` target to investigate.
  Blame identifies the origin of the detection mechanism; the evidence
  identifies a missing model entry rather than a particular regression
  that removed support.
- **3.3 Record:** The closest local precedent is `d395e1b62d969`, which
  added `83UU` for the V15 G6 **ARP**. That entry does not cover either
  **AMN** ID. Recent file history also includes separate Acer, HP, and
  ThinkPad quirks.
- **3.4 Record:** The path-limited author search found Rodnei Cilto’s
  candidate in its upstream history and no earlier commit by him under
  `sound/soc/amd/` in the checked-out history. The local `MAINTAINERS`
  file identifies reviewer Vijendar Mukunda as the AMD ASoC maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:1047)
- **3.5 Record:** No prerequisite patch is needed. The table, card,
  matching macros, probe fallback, and neighboring entry all exist
  locally. The upstream submission is a single patch.

### Phase 4 — Mailing list and hardware evidence

- **4.1 Record:** `b4 dig` matched the submission by patch ID. Its
  revision search found v1 only. The three-message thread contains the
  submission, Mukunda’s review, and Brown’s upstream application notice.
  Neither reply requests changes, raises an objection, or nominates it
  for stable. [Review thread](https://lore.kernel.org/linux-
  sound/20261030-ideapad-mic-support-v1-1-7677371af384@lenovo.com/T/)
- **4.2 Record:** Original recipients included Mukunda, Venkata Prasad
  Potturu, Liam Girdwood, Mark Brown, Jaroslav Kysela, Takashi Iwai,
  `linux-sound`, and `linux-kernel`. Mukunda supplied the explicit
  review.
- **4.3 Record:** The submission is the firsthand failure and test
  report. Lenovo’s product catalog independently lists both `83VD` and
  `84CS` under the V15 G6 AMN. The thread gives neither a user count nor
  separate test results for each machine type. [Lenovo model
  catalog](https://psref.lenovo.com/Product/Lenovo_V15_G6_AMN?tab=model)
- **4.4 Record:** Brown’s reply identifies the submission as `[1/1]`.
  The revision and author searches found no companion patch required for
  the fix.
- **4.5 Record:** Stable-archive searches for the exact model subject
  and for both IDs with `DMIC` or `acp6x` returned no matches. A control
  search for the local release returned stable-list messages. No stable-
  specific endorsement or objection was found in those searches.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The diff changes only `yc_acp_quirk_table[]`. Its sole
  direct consumer in this driver is `acp6x_probe()`.
- **5.2 Record:** `acp6x_probe()` is the `.probe` callback of
  `acp6x_mach_driver`. The platform bus invokes it when binding
  `acp_yc_mach`. [Driver registration](/home/sasha/linux-
  cve/sound/soc/amd/yc/acp6x-mach.c:998)
- **5.3 Record:** The relevant calls are `acpi_dev_get_property()`,
  `acpi_evaluate_integer()`, `dmi_first_match()`, the platform driver-
  data accessors, and `devm_snd_soc_register_card()`. The selected card
  has one capture-only link, `acp6x-dmic-capture`. [Card
  definition](/home/sasha/linux-cve/sound/soc/amd/yc/acp6x-mach.c:31)
- **5.4 Record:** In PDM mode, `snd_acp6x_probe()` registers the PDM
  DMA, DMIC codec, and `acp_yc_mach.0` platform devices. Machine-driver
  binding then reaches the DMI lookup. The failure occurs during device
  discovery, before an application can open this capture device. [PCI
  parent probe](/home/sasha/linux-cve/sound/soc/amd/yc/pci-acp6x.c:238)
- **5.5 Record:** Nearby Lenovo entries for `83Q2`, `83Q3`, and `83UU`
  pair the same vendor field with a product code and select the same
  card. [Existing Lenovo entries](/home/sasha/linux-
  cve/sound/soc/amd/yc/acp6x-mach.c:378)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, consistent with
  the Makefile. The checkout contains the failing fallback, and a search
  of `HEAD` found neither product ID in `sound/soc/amd/`.
- **6.2 Record:** `git apply --check --whitespace=error` passed for the
  upstream diff. I also applied it to a temporary copy of the file from
  `HEAD`. All 127 original table rows retained their order. A static
  matching check changed both target IDs from unmatched to matched, kept
  `LENOVO`/`83UU` matched, and kept a different vendor paired with
  `84CS` unmatched. No backport adjustment is needed.
- **6.3 Record:** Path-limited history and source inspection found no
  equivalent local fix. The nearby `83UU` quirk covers a different
  machine type.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in the requested classification. This
  is the AMD Yellow Carp ASoC machine driver.
  `CONFIG_SND_SOC_AMD_YC_MACH` depends on `SND_SOC_AMD_ACP6x` and ACPI.
  [Local Kconfig](/home/sasha/linux-cve/sound/soc/amd/Kconfig:105)
- **7.2 Record:** The local YC history shows active maintenance,
  including laptop DMI additions, a PCI resume fix, and a PDM DMA
  rollback fix. The candidate touches only the machine table.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of the two Lenovo
  machine types with the reported firmware and the YC driver enabled.
- **8.2 Record:** The trigger is ordinary driver binding on that
  hardware. Given the reported missing firmware indicators, the local
  failure follows deterministically. An unprivileged recording
  application encounters the missing device without needing to trigger a
  race or an error-recovery path.
- **8.3 Record:** **MEDIUM severity, complete loss of one hardware
  function.** The internal digital microphone is unavailable for
  recording. The evidence establishes that functional loss; it contains
  no crash or data-corruption report.
- **8.4 Record:** **High benefit for affected owners, low backport
  risk.** Two narrowly qualified entries restore access to the built-in
  microphone through an existing, author-tested capture path. The
  residual risk is the substring matching described in step 2.4.

### Phase 9 — Stable criteria and synthesis

- **9.1 Record:** Evidence for backporting includes a verified failure
  path in this tree, vendor-reported recording success, subsystem-
  maintainer review, existing driver support, and a clean apply. The
  limitations are substring matching and the absence of separate
  hardware test results for each ID. I did not build or boot the patched
  kernel or independently repeat capture on hardware.
- **9.2 Record:** The six requested criteria are assessed below. The
  local stable rules explicitly include hardware quirks. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both entries select the existing
capture card. The author verified `arecord` and PipeWire capture. |
| Fixes a real user-visible bug | PASS | The local probe exits before
registering the internal microphone on the reported firmware. |
| Fixes an important issue | PASS | A built-in hardware function is
wholly unavailable on the affected machines. |
| Small and contained | PASS | One constant table, one hunk, 14 added
lines. |
| No new feature or API | PASS | Existing card, codec, DMA path, and
registration interface. |
| Applies to this tree | PASS | Strict dry-run and application to a
temporary copy of the `HEAD` file both succeeded. |

- **9.3 Record:** The applicable exception is a model-specific hardware
  quirk in an existing driver.
- **9.4 Record:** The technical evidence supports taking the upstream
  change as written for the checked-out v7.3.6 tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show --format=fuller` verified the commit identity, author, committer,
body, and four trailers. |
| 2 | `git show --numstat --patch` verified the single `+14/−0` hunk.
Read the local table, probe, DMI macros, and `dmi_matches()` to verify
selection and substring semantics. |
| 3 | Ran line-limited blame, inspected the originating driver and
neighboring Lenovo commit, and used release ancestry checks for the
historical dates. File-, function-, and author-scoped history verified
the precedents and contributor findings. |
| 4 | Ran `b4 dig -c ac0113d24575` and its `-a`, `-w`, and `-m` forms.
Read all three messages from the saved thread. Direct archive GETs
failed, including an HTTP 403 on retry; an alternate mirror also failed.
Lore’s mailbox search succeeded and verified the subject, author,
hardware-ID, and stable-list search results. Checked Lenovo’s catalog
for both model prefixes. |
| 5 | Semcode was unavailable. `git grep` and direct source reads traced
the PCI parent, platform-bus callback, DMI lookup, card registration,
and capture-only link. |
| 6 | Checked the release, Makefile, target-file status, IDs, ancestry,
and file differences against the candidate’s parent. Ran the clean-apply
check and isolated before/after table checks described above. |
| 7 | Read `MAINTAINERS`, Kconfig, and the YC Makefile. Inspected the
latest 20 path-limited history entries for YC and AMD ASoC. |
| 8 | Compared the reported recording failure with the local return path
and the published post-fix test. Physical testing on each machine type
and the total number of affected users remain unverified. |
| 9 | Read the checkout’s stable rules and verified the candidate is an
ancestor of the local `origin/master` ref for Torvalds’ tree. Assessed
the six criteria against the local code, patch, and test report. |

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 4a5a05877ce67..baaf9d0a46a97 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -395,6 +395,20 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "83UU"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "84CS"),
+		}
+	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83VD"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

