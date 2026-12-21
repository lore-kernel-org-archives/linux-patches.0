Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873583;
	b=WwPG0mijrAB8r8WXaUNr3pjib2d1kg5GBbV3j2ET5ZZUmfVa+FFQTS8jlDzrVTpXMSVZ
	 p/6Xp2iyw/v7fUNTipqIgFJSdoQBPwngsWz8ttEN2f2zTGuMm6HkqNh6oTUf6RAEXfRT9
	 +YtCl951NpGS8THLwuTyHkBUyR/NdKpu+VqKgL8X5Fr1CieSJMMW1Pag1snnrsxkdaU4m
	 30WFbMbkxAchQdcm4NJy4aZ3v7wGkP6DjtqRAcUDJfTzM/vmVSHleZsZ9z8A4nJP1KDip
	 dp4kHV9+COcvyOdI4ZKMPf+AhZotjoMCL5NO9yaVMbVFJvOrq1qV1tjWxaJWSxjvcFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4Z0O/AAIFG3AEp4r9oTQDanh1J8vNDmMzUy4HmW0RU0=;
	b=GMoW/Pl2dBkLM8NX/sTDULAZnd5wzP7Mh/nJ2Ge3ls1NJRgs8F3jGocztz3MSSB492NZ
	 e8mL30AFfei8XdTySkt52x8phoamjKVEK01J1TWy1lcP+Q5UtsodfDFR/Qkw8qRKJFBt9
	 D9/CW7NFD5jh79L7g39bxYGi8vbQuK6tUQLjsvcW6nIhODV+5l6hkIA4dba/BMK2+YoC+
	 YkRIk9xb4CCRrGQki8mYeXAY00ab1TPBVFtPZhLruDjWYHbZE6RTCUynDgMME9gylQeT7
	 jjfNaVeBK+rGx0J8pf9r3UeN6m5cBtv4w+ratjjKJln4BWa9RcI8GK44Q1IU80h8IyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvy3Fdn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDC86078420;
	Mon, 21 Dec 2026 17:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvy3Fdn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4541F000D9;
	Mon, 21 Dec 2026 17:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873582;
	bh=4Z0O/AAIFG3AEp4r9oTQDanh1J8vNDmMzUy4HmW0RU0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kvy3Fdn1pxflNgsFglIQDkSphDn2N5GlWP9ks2qZHkxWz+WpM2Nww84OV2mwoe37S
	 z4Cp4173DpaQ+PM0gjhUV/xNscF1RZt/NDzRGeXaYLoHJcpBHYmY1jt8vVJXYhHd+w
	 6+8+5zwybZR9/2UCKQKX50LM+muQzWW9Qxk3Uhz+lp/twHu5U4xvc83Ipxg+jt/JiO
	 AuKUytuZfXLVXQDTV/hsOBj6CAoSO52EcZzNeICU/mL0CJPPhrzYum+O8G+bTX9C2W
	 rSfPUUNdM59Fz/RSg0yqg1If0k6cmNvqX0aVOgEFAyCloDWqJjJ+MIDXfqRSWB3bZC
	 hHhQd/umzBqEA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] soundwire: dmi-quirks: Disable ghost rt711 on Lenovo Yoga Slim 7
Date: Mon, 21 Dec 2026 11:52:02 -0500
Message-ID: <20261221171316.1184659-207-sashal@kernel.org>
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

From: Bard Liao <yung-chuan.liao@linux.intel.com>

[ Upstream commit e0cb731652a1bebf962086f17d1b7c9d060cb7d6 ]

The device reports both cs42l43 and rt711. But the rt711 codec does not
physically exist. Adding a quirk to disable the ghost device.

Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Link: https://patch.msgid.link/20260928105640.3014318-3-yung-chuan.liao@linux.intel.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e0cb731652a1` to the checked-out **Linux v7.3.6**. This tree
already has the Lenovo `83R0` audio-topology quirk, but SoundWire still
registers the nonexistent RT711. On this model, that can select a
headset topology and leave the internal speaker and microphone
unavailable. A hardware tester verified that adding the proposed remap
exposed the correct audio devices. The upstream diff needs one context
adjustment. I verified the adjusted diff applies and compiled the
changed object. [Hardware
test](https://github.com/thesofproject/linux/issues/5948) · [Backport
diff for v7.3.6](/tmp/sdw-83R0-review.2CscoyVo/backport.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `soundwire: dmi-quirks`. Action `Disable`.
Suppress the firmware-described RT711 on the Lenovo Yoga Slim 7. |
| 1.2 Tags | `Signed-off-by: Bard Liao <yung-
chuan.liao@linux.intel.com>` · `Reviewed-by: Charles Keepax
<ckeepax@opensource.cirrus.com>` · `Link:
https://patch.msgid.link/20260928105640.3014318-3-yung-
chuan.liao@linux.intel.com` · `Signed-off-by: Vinod Koul
<vkoul@kernel.org>`. No other trailers. |
| 1.3 Body | The author says the machine advertises both CS42L43 and
RT711 although the RT711 is physically absent. The commit identifies the
firmware error and the intended workaround. It gives no kernel version,
crash trace, or playback test. |
| 1.4 Hidden fix | The subject explicitly describes a hardware
workaround. The user-visible consequence was established separately in
the hardware reports. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/soundwire/dmi-quirks.c`, **16
additions and 0 deletions** across two hunks. Both change static data.
No function changes. |
| 2.2 Before and after | Hunk 1 adds `ghost_rt711[]`, mapping link-0
address `0x000030025d071101` to zero. Hunk 2 selects that map when DMI
vendor matches `LENOVO` and product name matches `83R0`. Previously this
model passed the RT711 address through during ACPI enumeration. |
| 2.3 Mechanism | `find_slave()` rejects a zero address before
`sdw_slave_add()`. The CS42L43 has a distinct link-0 address,
`0x00003001fa424301`, so it remains eligible for registration. |
| 2.4 Quality and risk | The patch uses an existing suppression
mechanism. `DMI_MATCH` uses substring matching, so the regression risk
is a machine matching both DMI strings that also has a real RT711 at
that exact address. The hardware tester verified both DMI values on the
affected model. [Hardware
test](https://github.com/thesofproject/linux/issues/5948) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `f6594cdfec4c` introduced the DMI remapper and
`6558b667a729` introduced rejection of a zero override. Both first
appeared in v5.13. `4dab2b904414` added an analogous Realtek suppression
table. These dates establish the history of the workaround mechanism.
The first affected Lenovo firmware release is unknown. |
| 3.2 `Fixes:` target | No `Fixes:` trailer. The defect identified by
the author is a false hardware description in firmware. |
| 3.3 File history | The preceding series patch, `21f4552fbaaf`, adds
product `83SN` for the Yoga 7 Pro. The nearby Surface entry,
`d32e04c05234`, handles an RT1320. Neither supplies code this candidate
needs. |
| 3.4 Author | `MAINTAINERS` lists Bard Liao and Vinod Koul as SoundWire
maintainers. Bard also authored the local global ghost-address list,
`b7a5d101d7d2`. Charles Keepax, the reviewer, is listed as an SDCA
maintainer. |
| 3.5 Prerequisites | All SoundWire prerequisites are present. The
complementary ASoC fix `c26d18964a93`, which makes `83R0` skip the fixed
CS42L43 topology, is also an ancestor of local `HEAD`. |

### Phase 4 — Mailing list and hardware reports

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` identified the candidate as
patch 2/2. `-a` found v1. The cover letter identifies this patch as new
and patch 1 as a resend. Charles Keepax reviewed it and Vinod Koul
acknowledged applying the series upstream. The retrieved thread contains
no objection, requested revision, or stable nomination.
[Submission](https://patch.msgid.link/20260928105640.3014318-3-yung-
chuan.liao@linux.intel.com) ·
[Review](https://lkml.iu.edu/2609.3/09301.html) |
| 4.2 Recipients | `b4 dig -w` listed Vinod Koul, Pierre-Louis Bossart,
Peter Ujfalusi, Bard Liao, `linux-sound`, and `linux-kernel`. The saved
thread confirms Keepax’s review. |
| 4.3 Hardware evidence | Ari Sunarya verified `LENOVO`/`83R0` with
`dmidecode`. With the topology quirk alone, the laptop exposed phantom
jack outputs and lacked speaker and microphone endpoints. Adding the
RT711 remap produced speaker, HDMI, and digital microphone endpoints.
Separately, Krzysztof Hałasa reported ghost RT711 access on 7.3 and
working audio on patched 7.3.4 after also adjusting local audio
settings. A third reporter supplied a device listing showing both codecs
on `83R0`. [Controlled hardware
test](https://github.com/thesofproject/linux/issues/5948) · [7.3.4 field
report](https://lore-kernel.gnuweeb.org/linux-
sound/m31p8sx403.fsf@t19.piap.pl/T/) · [Additional device
listing](https://github.com/thesofproject/linux/issues/6064) |
| 4.4 Series context | Patch 1/2 is independent. The change that matters
for end-to-end audio is the separately submitted ASoC topology quirk
already present in v7.3.6. [ASoC
submission](https://lists.openwall.net/linux-kernel/2026/09/28/1254) |
| 4.5 Stable discussion | The direct stable archive returned HTTP 403.
Its public mirror returned no results for the subject, SHA, or `83R0`.
On `linux-sound`, Keepax specifically asked for a 7.3 test with this
commit. I found no formal stable nomination or objection in the material
retrieved. [Mailing-list exchange](https://lore-
kernel.gnuweeb.org/linux-sound/m31p8sx403.fsf@t19.piap.pl/T/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is modified. `sdw_dmi_override_adr()`
consumes the new table entry. |
| 5.2 Callers | Intel installs the helper as
`sdw_intel_ops.override_adr`. `find_slave()` invokes it during both ACPI
child discovery and duplicate checking. |
| 5.3 Callees | The helper calls `dmi_first_match()`, compares the full
address, and returns the remapped value. `sdw_acpi_find_one()` skips the
child when `find_slave()` returns false. Accepted children proceed to
`sdw_slave_add()` and `device_register()`. |
| 5.4 Reachability | `intel_link_probe()` → `sdw_bus_master_add()` →
`sdw_acpi_find_slaves()` → `sdw_acpi_find_one()` → `find_slave()`. This
runs during ordinary driver probe. SOF later uses the resulting
peripheral list for machine selection. [Intel probe](/home/sasha/linux-
cve/drivers/soundwire/intel_auxdevice.c:356) · [ACPI
discovery](/home/sasha/linux-cve/drivers/soundwire/slave.c:110) · [SOF
machine selection](/home/sasha/linux-cve/sound/soc/sof/intel/hda.c:1350)
|
| 5.5 Similar patterns | The local `ghost_realtek[]` already maps an
absent RT722 to zero on other systems. The global ghost list covers a
different address. Neither suppresses this RT711 on `83R0`. [Local quirk
tables](/home/sasha/linux-cve/drivers/soundwire/dmi-quirks.c:101) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The SoundWire table has no `83R0` entry. The local Lunar
Lake machine table still has an RT711 topology that matches the ghost’s
address. [Lunar Lake machine table](/home/sasha/linux-
cve/sound/soc/intel/common/soc-acpi-intel-lnl-match.c:745) |
| 6.2 Backport difficulty | **Minor context adjustment.** `git apply
--check` accepted the first upstream hunk and rejected the second
because its neighboring Surface entry is absent. Placing the same Lenovo
entry before the local table terminator passed `git apply --check`. The
resulting file’s blob ID begins `570ff05b8454`, matching the exact
postimage Bard supplied to the hardware tester. The object compiled
against the local tree. [Verified
diff](/tmp/sdw-83R0-review.2CscoyVo/backport.patch) · [Author’s
hardware-test diff](https://github.com/thesofproject/linux/issues/5948)
|
| 6.3 Existing related fix | `c26d18964a93` handles topology selection
for this model. Inspection of its code and the hardware comparison
establish that SoundWire address suppression is the missing part. [Local
ASoC quirk](/home/sasha/linux-cve/sound/soc/intel/common/soc-acpi-intel-
sdca-quirks.c:56) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral, platform-specific.** The affected code
is Intel SoundWire audio discovery on a particular laptop configuration.
|
| 7.2 Activity | The 20 most recent local `drivers/soundwire/` commits
include Intel probe and power-management work, bus fixes, and several
comparable hardware quirks. The remap mechanism predates those changes.
|

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Lenovo Yoga Slim 7 `83R0` systems whose firmware
advertises the absent link-0 RT711, using Intel SoundWire and ACPI. |
| 8.2 Trigger | Normal audio-driver probe reads the firmware entry. The
issue requires neither a timing window nor an unprivileged caller. |
| 8.3 Severity | **High for affected users.** Hardware testing showed
the wrong topology could leave the laptop without its internal speaker
and microphone endpoints. The NULL dereference mentioned in the later
mailing-list thread was investigated separately and does not contribute
to this rating. [Hardware
comparison](https://github.com/thesofproject/linux/issues/5948) ·
[Follow-up report](https://lore-kernel.gnuweeb.org/linux-
sound/m31p8sx403.fsf@t19.piap.pl/T/) |
| 8.4 Balance | High benefit on the affected model and low regression
risk. The change is restricted by two DMI fields and one full SoundWire
address. The local backport produces the same source file used for the
successful hardware test. |

### Phase 9 — Synthesis and stable criteria

| Step | Record: |
|---|---|
| 9.1 Evidence | The hardware comparison, matching local code, existing
ASoC companion, and successful object build support backporting. The
original diff needs a context adjustment. I did not boot v7.3.6 on
physical `83R0` hardware. The earliest affected BIOS and total affected
population remain unverified. |
| 9.2 Stable rules | **1. PASS** — verified zero-address handling and a
hardware-tested remap. **2. PASS** — users documented incorrect
enumeration and missing audio endpoints. **3. PASS** — loss of internal
audio is a material hardware failure. **4. PASS** — 16 additions in one
table file. **5. PASS** — no new feature or API. **6. PASS** — the
adjusted backport applies and compiles. |
| 9.3 Exception | **Hardware quirk.** The local stable rules explicitly
list hardware quirks as eligible fixes. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) |
| 9.4 Decision basis | This checkout contains the affected enumeration
path and the companion topology fix. Adding the tested model-specific
remap completes the correction. |

### Verification

- **Phase 1.** Located the exact non-merge commit by subject and file
  path. `git show` confirmed its author, body, four trailers, and
  upstream SHA.
- **Phase 2.** Compared the candidate’s parent and result blobs. `git
  show --numstat` confirmed two data-only hunks and `+16/−0`. Checked
  both codec addresses against the local Lunar Lake definitions.
- **Phase 3.** Ran bounded `git blame`, path-limited file and author
  histories, `git show` on neighboring changes, and `git merge-base
  --is-ancestor` for framework and companion commits. Checked maintainer
  roles in `MAINTAINERS`.
- **Phase 4.** The first `b4 dig` request returned HTTP 503. A retry
  succeeded. Ran `-a`, `-w`, and `-m` and read the five-message thread.
  Checked the hardware reports, the companion submission, and the stable
  archive queries. The GitHub API supplied the additional device report
  when the web view was unavailable.
- **Phase 5.** Semcode was unavailable. Used `git grep` and source
  inspection to trace the callback, zero-address rejection,
  registration, construction of the Intel peripheral list, and SOF
  machine matching. Checked DMI substring semantics and sibling quirks.
- **Phase 6.** Verified the tag, Makefile version, local tables, and
  path history. Tested the original and adjusted diffs, applied the
  adjustment to a temporary copy, and compared its blob ID with the
  published test diff. Kbuild produced `dmi-quirks.o`, and `nm`
  confirmed the new table in the object. The checked-out source file was
  unchanged.
- **Phase 7.** Checked the SoundWire `MAINTAINERS` entry, `Kconfig`,
  `Makefile`, and the 20 most recent subsystem commits.
- **Phase 8.** Cross-checked the reported endpoint loss and recovery
  against the DMI gate, ACPI probe path, and topology tables. The 7.3.4
  user also changed audio settings, so the controlled hardware
  comparison is the evidence for the quirk’s specific effect.
- **Phase 9.** Compared the verified change and test results with the
  local stable rules. Physical testing of this exact v7.3.6 build and
  exhaustive stable-list history remain unverified.

**YES**

 drivers/soundwire/dmi-quirks.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/soundwire/dmi-quirks.c b/drivers/soundwire/dmi-quirks.c
index 0daa877cd9055..62a10398a973d 100644
--- a/drivers/soundwire/dmi-quirks.c
+++ b/drivers/soundwire/dmi-quirks.c
@@ -130,6 +130,15 @@ static const struct adr_remap microsoft_sp11_intel[] = {
 	{}
 };
 
+static const struct adr_remap ghost_rt711[] = {
+	/* rt711 on link0 */
+	{
+		0x000030025d071101ull,
+		0x0000000000000000ull
+	},
+	{}
+};
+
 static const struct dmi_system_id adr_remap_quirk_table[] = {
 	/* TGL devices */
 	{
@@ -277,6 +286,13 @@ static const struct dmi_system_id adr_remap_quirk_table[] = {
 		},
 		.driver_data = (void *)microsoft_sp11_intel,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83R0"),
+		},
+		.driver_data = (void *)ghost_rt711,
+	},
 	{}
 };
 
-- 
2.53.0

