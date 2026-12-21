Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875392;
	b=ZIZOoiU2/Gx6RAK4+R1QIqX4RuWtqjj3C29KMQKNliFJEGg7pwjrRERSQ7CsyGGuUHYv
	 GYw77dDx1ZA9si1d8Fz0FO2cvpmiHsKPM8dhX74T3Y/2WujbzbDdDYlSVKwOc1Mkxcxq3
	 uWjRrL1CnwbG7JZve/7sPTqfwBewDE5PWJ8lmsl15Ovyz62Y7y06nQ3KguemOVcxZfM/D
	 0WF1jMIBctA9CnZQM7CQ2yyPQsEK5DEdKKZS0ESHVVypJkkn48XlALwQOA3pzsCUVXlDD
	 Hi1bXOOhntqNMAE20LX6iEDuukLIPjiVa+KC6DinjOoTOT2KEifCmbSXCzNgL1HLtrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ug/+nt1nMOM/nLSSmUDGQ3p/XM7GmEoigSdcFCzZ1Zs=;
	b=TkBR4Tscq57XK26/Z2tshv7CluSkcBjHTseHz9+YEGaYjH0pprnVJOED6ug2uwNc6+qA
	 c1okZeruhiyDOX3cFiwqfat7BorE24yO65/UcHWWAMtbFO4b5a51gPKVej3n57o8T24ut
	 CArMABCiPhG/er28dgyKLEtPXx+V48cCNfHwj9NkFp9aqnzNGwtdwggT0pDJ+YvxiT8QX
	 Ki7iXLjqQRcAPBXRKZ9l9x9A/l31kqD+mtX/efFgXZkwmBdMVIgNlWLeW81QmA/TInIV9
	 tS68pmVMuJ6SUVkj6xZgJppKcu2jfS15JaLgSZaOTLbp6ow1jGjXH6f3w9waEew8TkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHJjFDHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982B360D8AF2;
	Mon, 21 Dec 2026 17:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHJjFDHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0F51F000D9;
	Mon, 21 Dec 2026 17:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875392;
	bh=ug/+nt1nMOM/nLSSmUDGQ3p/XM7GmEoigSdcFCzZ1Zs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHJjFDHwVuDlPbH1ZCmUF8Cd7KuONxdwKwi5pW65eaT5UJMeMNsW/ChRXPCAFxbSt
	 2v0PJ5yTIJVbv15gxe1qtuoOahRe62ZQ8rZq6j0152X0CJvA7c8hwwcaNQD9okiKwX
	 KdDBoTiEX5X2tTDM3U4b/ptl90CQr8+uqc+Ex0xddRendqA+3lmRiKd6kK4yQxfrvr
	 /N1KY76fM/JYRcCbmKpQsXOTkxbZEWjnU6kE3J3XrUZm9lAPFrmLkYsO9YIHAfYX6Y
	 vVTnGBaF8pXQZWr+WdEAjHyCK/CKTTJ/2HYJsQGg/MOoqvUH1JzzseV6Gbq39CNPSa
	 Di5zwCBZMltjg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pierre-louis.bossart@linux.intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: intel: boards: Switch to use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 12:08:29 -0500
Message-ID: <20261221171316.1184659-1194-sashal@kernel.org>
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

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

[ Upstream commit e1aee48abfaeed1fe1a88018066d2f06c98c065f ]

Replace acpi_get_first_physical_node() that is slated for removal
with acpi_bus_get_primary_device() that takes a reference to the
device it is about to return.

This addresses a potential use-after-free that may occur if the
device returned by acpi_get_first_physical_node() is removed right
after dropping its ACPI companion's physical_node_lock in that
function.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
Acked-by: Mark Brown <broonie@kernel.org>
Link: https://patch.msgid.link/15844908.tv2OnDr8pf@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e1aee48abfaee` to the checked-out Linux v7.3.6 tree.** All
six affected sites still use a physical-device pointer after ACPI
releases the lock that protects the lookup. The replacement helper
already exists in this tree and takes the device reference while holding
that lock. The patch applies without edits, and all six patched objects
compiled. Hardware runtime behavior remains unverified.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 | **ASoC: intel: boards**. The action is “Switch.” The claimed
intent is to acquire a reference as part of locating the codec or
amplifier device. |
| 1.2 | `Signed-off-by` Rafael J. Wysocki
`<rafael.j.wysocki@intel.com>`. `Acked-by` Cezary Rojewski
`<cezary.rojewski@intel.com>` and Mark Brown `<broonie@kernel.org>`.
There are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, or
stable `Cc` tags. The sole `Link` identifies the [original submission](h
ttps://patch.msgid.link/15844908.tv2OnDr8pf@rafael.j.wysocki). |
| 1.3 | The author describes a potential use-after-free if the physical
device disappears after `acpi_get_first_physical_node()` releases
`physical_node_lock`. The message gives no observed crash, stack trace,
reproducer, or affected release. |
| 1.4 | This is a lifetime fix behind an API-migration subject. Moving
the reference acquisition under the lock closes a specific interval in
which the returned pointer can become stale. |

### Phase 2 — Diff analysis

**2.1–2.2 Record:** The seven hunks change six files under
`sound/soc/intel/boards`, with **11 insertions and 12 deletions**. Every
change affects device discovery during probe or card setup.

| Local file and changed function | +/− | Before and after |
|---|---:|---|
| [bytcht_es8316.c](/home/sasha/linux-
cve/sound/soc/intel/boards/bytcht_es8316.c:604),
`snd_byt_cht_es8316_mc_probe` | 2/2 | Previously took a reference after
the lookup and `acpi_dev_put(adev)`. Now stores the reference returned
by the lookup in `priv->codec_dev`. |
| [bytcr_rt5640.c](/home/sasha/linux-
cve/sound/soc/intel/boards/bytcr_rt5640.c:1747),
`snd_byt_rt5640_mc_probe` | 2/2 | Makes the same ownership transfer on
the successful ACPI path. A missing ACPI physical device still takes the
existing Android-tablet I²C fallback. |
| [bytcr_rt5651.c](/home/sasha/linux-
cve/sound/soc/intel/boards/bytcr_rt5651.c:963),
`snd_byt_rt5651_mc_probe` | 2/2 | Stores the already-referenced codec. A
missing device still defers probe. |
| [cht_bsw_rt5645.c](/home/sasha/linux-
cve/sound/soc/intel/boards/cht_bsw_rt5645.c:587), `snd_cht_mc_probe` |
2/3 | Removes the old declaration and borrowed-reference comment. The
replacement local owns a reference across both `rt5645_components()`
calls and releases it on function exit via `__free(put_device)`. |
| [sof_cirrus_common.c](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_cirrus_common.c:171),
`cs35l41_compute_codec_conf` | 1/1 | Replaces
`get_device(acpi_get_first_physical_node(adev))` with one locked lookup
per amplifier. The old nested expression still called `get_device()`
*after* the inner function unlocked. |
| [sof_es8336.c](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_es8336.c:705), `sof_es8336_probe` | 2/2 |
Transfers the lookup reference to `priv->codec_dev`. The existing error
and remove paths continue to release it. |

| Step | Record: |
|---|---|
| 2.3 | **Reference acquisition race with potential use-after-free.**
Both helpers select the same first physical node. Only
`acpi_bus_get_primary_device()` executes `get_device()` under
`physical_node_lock`. `acpi_unbind_one()` removes the node under that
same lock and subsequently drops its device reference. The separate
reference to `adev` protects the ACPI companion. [ACPI lookup
helpers](/home/sasha/linux-cve/drivers/acpi/bus.c:778) · [ACPI
unbind](/home/sasha/linux-cve/drivers/acpi/glue.c:324) · [Companion
reference handling](/home/sasha/linux-cve/include/acpi/acpi_bus.h:934) |
| 2.4 | The four private-pointer paths retain their existing release
sites. RT5645’s scoped release is appropriate because
`rt5645_components()` reads the device and returns a static string
buffer. Cirrus retains one reference per successful lookup in both
versions and stores `dev_name()` pointers. Its helper has no matching
`put_device()` for that reference, a pre-existing lifetime concern
outside this change. [RT5645 component handling](/home/sasha/linux-
cve/sound/soc/codecs/rt5645.c:3979) · [Cirrus
configuration](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_cirrus_common.c:157) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame, introduction diffs, and release-tag ancestry trace the
borrowed lookup to `d3409eb20d3ed` for ES8316, RT5640, and RT5651
(v5.15-rc1), `42302b205f03c` for SOF ES8336 (v5.18-rc1), `1ca726424a129`
for Cirrus (v6.1-rc1), and `f87b4402163be` for CHT RT5645 (v6.8-rc1).
All four commits are ancestors of this checkout. |
| 3.2 | There is no `Fixes` target to follow. Examining the introduction
diffs distinguished the original borrowed lookups from later changes to
`acpi_dev_put()` and the RT5640 fallback. |
| 3.3 | Recent file history includes clock-error fixes and board quirks.
`058924644f959` added a missing-device check to the Cirrus helper, but
retained its unlocked `get_device()`. `1b41beaa7a584` fixed delayed-work
cancellation in SOF ES8336 removal, a separate lifetime issue. |
| 3.4 | Rafael J. Wysocki is the ACPI maintainer and authored both the
replacement helper and related ACPI consumer conversions. The two
acknowledgments cover Intel ASoC and the ASoC core. [ACPI
maintainers](/home/sasha/linux-cve/MAINTAINERS:278) · [Intel ASoC
maintainers](/home/sasha/linux-cve/MAINTAINERS:12988) · [ASoC
maintainers](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 | The functional prerequisite is `72530e1f72b05`, which introduced
and exported `acpi_bus_get_primary_device()`. It is an ancestor of
`HEAD`. The local tree also defines `__free(put_device)`. The series-
wide header change is addressed below. [Helper and
export](/home/sasha/linux-cve/drivers/acpi/bus.c:801) · [Cleanup
definition](/home/sasha/linux-cve/include/linux/device.h:1369) |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID to **v1 15/17**, posted
September 21, 2026. Its revision search found only v1. The two replies
to patch 15 were acknowledgments. Neither requested changes, raised an
objection, or nominated it for stable. [Patch thread](https://lore.kerne
l.org/all/15844908.tv2OnDr8pf@rafael.j.wysocki/) |
| 4.2 | Original recipients included `linux-acpi`, `linux-sound`, LKML,
Cezary Rojewski, Mark Brown, and the Intel ASoC maintainers. Both
acknowledgments were confirmed in the replies. [Rojewski’s reply](https:
//lore.kernel.org/all/eda00412-92f6-4fce-b5d9-95e278aca04c@intel.com/) ·
[Brown’s
reply](https://lore.kernel.org/all/arI6QPLCu5zU0N3j@sirena.co.uk/) |
| 4.3 | The commit link leads to the patch submission. The thread and
targeted archive search yielded no independent Intel-board crash report,
sanitizer trace, affected-user count, or hardware test result. |
| 4.4 | The cover letter identifies patch 1, `e7280ab196ba4`, as
preparation for exposing the helper with `CONFIG_ACPI=n`. That commit is
absent from local ancestry. Every affected machine-driver configuration
here requires ACPI, including the SSP amplifier driver that selects the
Cirrus helper. With ACPI enabled, the local header already supplies the
declaration. Patch 15 therefore builds independently. [Series cover lett
er](https://lore.kernel.org/all/7995179.EvYhyI6sBW@rafael.j.wysocki/) ·
[Local ACPI include](/home/sasha/linux-cve/include/linux/acpi.h:30) ·
[Board Kconfig](/home/sasha/linux-
cve/sound/soc/intel/boards/Kconfig:466) |
| 4.5 | A stable-list search specific to Intel ASoC and the helper found
no patch-specific discussion. The broader search found general review
traffic. No technical objection or independent stable nomination was
identified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The changed functions are the five platform probes and one
Cirrus configuration helper listed in Phase 2. |
| 5.2 | Each of the five probes is registered as its platform driver’s
`.probe`. For Cirrus, the verified chain is `sof_ssp_amp_probe()` →
`sof_card_dai_links_create()` → `cs35l41_set_dai_link()` →
`cs35l41_compute_codec_conf()`, on the `CODEC_CS35L41` branch. [Platform
probe dispatch](/home/sasha/linux-cve/drivers/base/platform.c:1481) ·
[SSP amplifier caller](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_ssp_amp.c:98) · [Cirrus helper
caller](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_cirrus_common.c:190) |
| 5.3 | The four private-pointer probes look up the ACPI companion and
use the physical device during card setup. RT5645 reads codec
configuration through `rt5645_get_pdata()`. Cirrus reads the physical
device name for the DAI link and codec configuration. |
| 5.4 | The competing removal path exists in this tree. ACPI removal can
lead to I²C client unregister. Device deletion invokes ACPI unbinding,
and the I²C client release callback frees the client when the last
reference goes away. A platform probe can also be initiated through the
owner-write-only driver `bind` attribute. Direct unprivileged triggering
was not established. [I²C ACPI removal](/home/sasha/linux-
cve/drivers/i2c/i2c-core-acpi.c:500) · [Device
unregister](/home/sasha/linux-cve/drivers/base/core.c:4005) · [I²C
client release](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:661) ·
[Driver binding](/home/sasha/linux-cve/drivers/base/bus.c:258) |
| 5.5 | The two AMD ES83xx ASoC paths in this checkout already use the
reference-taking helper. All six Intel sites still use the borrowed
lookup. [AMD ES8336 example](/home/sasha/linux-cve/sound/soc/amd/acp-
es8336.c:201) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138e`.
All six vulnerable call sites are present at the local source lines
linked in Phase 2. |
| 6.2 | `git apply --check --verbose` succeeded for all six files. The
RT5651 hunk applied with a 17-line offset caused by a Chuwi Hi8 DMI
entry elsewhere in the file. No edits were required. All six patched
objects compiled with the affected drivers configured as modules. |
| 6.3 | Direct source inspection and path-limited history found no
equivalent fix at these sites. The existing Cirrus NULL check cannot
protect a non-NULL pointer whose lifetime has ended. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL**, in the requested impact classification. These
are Intel ASoC machine drivers and an amplifier helper. The patch
changes no shared ACPI or driver-core implementation. |
| 7.2 | The last 20 commits under `sound/soc/intel/boards/` show active
maintenance, including board quirks, codec support, and error-path
fixes. The introduction history establishes that this lifetime issue
predates that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is hardware- and configuration-specific. It covers the
listed Bay Trail/Cherry Trail codec drivers, SOF ES8336/ES8326 boards,
and the SOF SSP amplifier path using CS35L41. |
| 8.2 | The timing condition is physical-device removal during probe-
time lookup or use. The code establishes both sides of that race. Its
frequency on deployed hardware and unprivileged reachability are
unverified. |
| 8.3 | **HIGH severity** if triggered. A stale `struct device` can be
used to acquire a reference or read codec properties. The evidence
establishes a potential kernel use-after-free. I found no confirmed
Intel-board crash or privilege escalation. |
| 8.4 | **High benefit on exposed systems, low regression risk.** The
fix acquires the reference while ACPI still guarantees the device is on
the protected list. It changes 23 source lines, preserves the existing
missing-device handling, and introduces no public interface. |

### Phase 9 — Stable-rule decision

**9.1 Record:** The strongest evidence for backporting is the verified
lookup/removal race, the presence of the required helper, and a clean
six-object build. The limits are the narrow hardware scope, unknown
incidence, and lack of a hardware runtime test. The pre-existing Cirrus
reference retention does not change the benefit of acquiring that
reference safely.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The shared mutex establishes
the lifetime guarantee. All six patched objects compiled. Testing was
compile-only. |
| Fixes a real bug | **PASS.** The local lookup and teardown paths
permit a physical-device pointer to outlive its reference. |
| Important issue | **PASS.** Potential kernel use-after-free during
device probe. |
| Small and contained | **PASS.** Six Intel board files, seven hunks,
+11/−12, or 77 source lines including standard diff context. |
| No new features or APIs | **PASS.** Uses an existing exported helper
and existing cleanup support. |
| Applies to the local tree | **PASS.** Clean application and successful
compilation against v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as a
memory-safety fix.

**9.4 Record:** Apply the candidate by itself to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository identity, `git describe HEAD`, Makefile version
fields, and the upstream commit message. Located `e1aee48abfaee` on
`origin/master` and verified its ancestry there. |
| 2 | Inspected `git show`, `--numstat`, each hunk, the board
error/remove paths, both ACPI lookup implementations, unbinding, and the
cleanup definition. Counted seven hunks and 77 source lines with three
lines of context. |
| 3 | Ran line-range `git blame` on all six files, path-limited `git log
-S`, introduction diffs, author and related-fix searches, and `git
merge-base --is-ancestor` against release boundaries and `HEAD`. Checked
maintainer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. The installed version
required the latter modes as separate invocations. Direct web access
failed and raw HTTP returned 403. `b4` recovered the 38-message thread,
including the cover letter and both replies. Used `lei` for targeted
revision, bug-report, and stable-list searches. [Retrieved
thread](/tmp/asoc-736-review.wFZZYKa9/thread.mbox) |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to trace platform probe dispatch, the Cirrus caller chain,
codec access, ACPI/I²C removal, physical-device release, and sibling
ASoC users. |
| 6 | Compared `HEAD` with the candidate parent, checked application
against the checkout, then applied the patch to an isolated copy of the
v7.3.6 sources. The checkout’s saved config had ASoC disabled, so I
enabled the relevant drivers in the temporary build config. Initial
snapshot/build attempts lacked build inputs. After restoring those
inputs from `HEAD`, all six objects compiled. `nm -u` confirmed every
object references the replacement helper and RT5645 references
`put_device`. [Successful build
log](/tmp/asoc-736-review.wFZZYKa9/compile3.log) |
| 7 | Inspected board Kconfig and Makefile selections, `MAINTAINERS`,
and the last 20 path-limited board commits. |
| 8 | Checked the trigger against probe registration, ACPI notification,
I²C unregister and release, and driver-bind permissions. Hardware
incidence, an observed Intel crash, and unprivileged triggering remain
**unverified**. |
| 9 | Compared the findings with the checked-out stable rules. Verified
the reviewed source files have no tracked changes from this
investigation. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6) |

**YES**

 sound/soc/intel/boards/bytcht_es8316.c     | 4 ++--
 sound/soc/intel/boards/bytcr_rt5640.c      | 4 ++--
 sound/soc/intel/boards/bytcr_rt5651.c      | 4 ++--
 sound/soc/intel/boards/cht_bsw_rt5645.c    | 5 ++---
 sound/soc/intel/boards/sof_cirrus_common.c | 2 +-
 sound/soc/intel/boards/sof_es8336.c        | 4 ++--
 6 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/sound/soc/intel/boards/bytcht_es8316.c b/sound/soc/intel/boards/bytcht_es8316.c
index ea387dc742738..4d8d1d176a49f 100644
--- a/sound/soc/intel/boards/bytcht_es8316.c
+++ b/sound/soc/intel/boards/bytcht_es8316.c
@@ -601,11 +601,11 @@ static int snd_byt_cht_es8316_mc_probe(struct platform_device *pdev)
 		return -ENOENT;
 	}
 
-	codec_dev = acpi_get_first_physical_node(adev);
+	codec_dev = acpi_bus_get_primary_device(adev);
 	acpi_dev_put(adev);
 	if (!codec_dev)
 		return -EPROBE_DEFER;
-	priv->codec_dev = get_device(codec_dev);
+	priv->codec_dev = codec_dev;
 
 	/* override platform name, if required */
 	byt_cht_es8316_card.dev = dev;
diff --git a/sound/soc/intel/boards/bytcr_rt5640.c b/sound/soc/intel/boards/bytcr_rt5640.c
index 40da3eea5fa72..c84b9a0fe65a0 100644
--- a/sound/soc/intel/boards/bytcr_rt5640.c
+++ b/sound/soc/intel/boards/bytcr_rt5640.c
@@ -1744,11 +1744,11 @@ static int snd_byt_rt5640_mc_probe(struct platform_device *pdev)
 		return -ENOENT;
 	}
 
-	codec_dev = acpi_get_first_physical_node(adev);
+	codec_dev = acpi_bus_get_primary_device(adev);
 	acpi_dev_put(adev);
 
 	if (codec_dev) {
-		priv->codec_dev = get_device(codec_dev);
+		priv->codec_dev = codec_dev;
 	} else {
 		/*
 		 * Special case for Android tablets where the codec i2c_client
diff --git a/sound/soc/intel/boards/bytcr_rt5651.c b/sound/soc/intel/boards/bytcr_rt5651.c
index c9b1053205de5..fbfaf0b351c9f 100644
--- a/sound/soc/intel/boards/bytcr_rt5651.c
+++ b/sound/soc/intel/boards/bytcr_rt5651.c
@@ -960,11 +960,11 @@ static int snd_byt_rt5651_mc_probe(struct platform_device *pdev)
 		return -ENOENT;
 	}
 
-	codec_dev = acpi_get_first_physical_node(adev);
+	codec_dev = acpi_bus_get_primary_device(adev);
 	acpi_dev_put(adev);
 	if (!codec_dev)
 		return -EPROBE_DEFER;
-	priv->codec_dev = get_device(codec_dev);
+	priv->codec_dev = codec_dev;
 
 	/*
 	 * swap SSP0 if bytcr is detected
diff --git a/sound/soc/intel/boards/cht_bsw_rt5645.c b/sound/soc/intel/boards/cht_bsw_rt5645.c
index 249be121be157..4f20928a3604a 100644
--- a/sound/soc/intel/boards/cht_bsw_rt5645.c
+++ b/sound/soc/intel/boards/cht_bsw_rt5645.c
@@ -529,7 +529,6 @@ static int snd_cht_mc_probe(struct platform_device *pdev)
 	const char *platform_name;
 	struct cht_mc_private *drv;
 	struct acpi_device *adev;
-	struct device *codec_dev;
 	bool sof_parent;
 	bool found = false;
 	bool is_bytcr = false;
@@ -583,8 +582,8 @@ static int snd_cht_mc_probe(struct platform_device *pdev)
 		return -ENOENT;
 	}
 
-	/* acpi_get_first_physical_node() returns a borrowed ref, no need to deref */
-	codec_dev = acpi_get_first_physical_node(adev);
+	struct device *codec_dev __free(put_device) = acpi_bus_get_primary_device(adev);
+
 	acpi_dev_put(adev);
 	if (!codec_dev)
 		return -EPROBE_DEFER;
diff --git a/sound/soc/intel/boards/sof_cirrus_common.c b/sound/soc/intel/boards/sof_cirrus_common.c
index 88fc6cb2bfd49..a4ecb1f9a6154 100644
--- a/sound/soc/intel/boards/sof_cirrus_common.c
+++ b/sound/soc/intel/boards/sof_cirrus_common.c
@@ -168,7 +168,7 @@ static int cs35l41_compute_codec_conf(void)
 				 cs35l41_name_prefixes[uid]);
 			continue;
 		}
-		physdev = get_device(acpi_get_first_physical_node(adev));
+		physdev = acpi_bus_get_primary_device(adev);
 		acpi_dev_put(adev);
 		if (!physdev) {
 			pr_devel("Cannot find physical node for HID %s UID %u (%s)\n", CS35L41_HID,
diff --git a/sound/soc/intel/boards/sof_es8336.c b/sound/soc/intel/boards/sof_es8336.c
index f1e62c2e79fef..d40f10c6ae54a 100644
--- a/sound/soc/intel/boards/sof_es8336.c
+++ b/sound/soc/intel/boards/sof_es8336.c
@@ -702,11 +702,11 @@ static int sof_es8336_probe(struct platform_device *pdev)
 		return -ENOENT;
 	}
 
-	codec_dev = acpi_get_first_physical_node(adev);
+	codec_dev = acpi_bus_get_primary_device(adev);
 	acpi_dev_put(adev);
 	if (!codec_dev)
 		return -EPROBE_DEFER;
-	priv->codec_dev = get_device(codec_dev);
+	priv->codec_dev = codec_dev;
 
 	ret = snd_soc_fixup_dai_links_platform_name(&sof_es8336_card,
 						    mach->mach_params.platform);
-- 
2.53.0

