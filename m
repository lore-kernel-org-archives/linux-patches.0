Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874739;
	b=g/wWejYgH3tC5Q3gPPE8y8IgYNgrMLgKfCDWDpgjnnYmUDTwPtFn7Y81ibVxIxT1cpVo
	 9MxJNtWyMorNT8Nu/yk0AaP4KCwgS2xJRtGhg3FrUWnXMa9Cz7IZCG8L8I2Y8SCoQTB3T
	 cgY/MYkUj+xRDg9j23GyoIgfsrvsXkpvZFMCzyS4H8dWHRWyKHXlVYJbMIGPLTisms+14
	 g59q7V67dUtpDCCmMaMb+E7bGuu2QrxPftynozw/4QL864Fq0/wbDozVMBoAupB9laRPF
	 O4gsN70O0fQEzczFuwTRJyhUZ2HyEgxEP9Me8ov7d3kPuBe7V1L/wPhXvaSAYGSwhTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZGNzEyXGhm7ySCej7nA/oZHSeuyaEhpyuhVBY5oL6Cw=;
	b=3ufoDe9oUb2noZWNdy0pyAE8oNbhy6x66n0JuCXs1OkyG1Vpa2OghlpnOjweX3ODrMQ0
	 //QGPje/Y8q+NO57L6FSe8kqI607tuVft8WgT+cHWxK5Bt/9ZPLWScILa+YnBOQLjhMzF
	 lGQtWKofs5PGX3FYMxAAS2pazoDNjMuxYtdyvC97glxYBSAtVdDwQ8jklrwBO8JwWCqBJ
	 Ss7Vf+1PeOIrsYE4hPYR/TQtsrnjHXvr0ZK3mLV/+uraR1GQn6LMGEtEXZ/OxML06VZP7
	 faPMrkb6e0RnHRSu1NtDQbh5kupR0SqxOmXXXu99yogUBIElr9wWtrQoRTZWJTPW8Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfKYERVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33A560B83CC;
	Mon, 21 Dec 2026 17:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfKYERVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8131F000DA;
	Mon, 21 Dec 2026 17:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874739;
	bh=ZGNzEyXGhm7ySCej7nA/oZHSeuyaEhpyuhVBY5oL6Cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WfKYERVhzQ4juu9JFcJMCP6HW3LGGZVr6DxttBYC4g6H17AsAMGkvEU2sKi3yUShq
	 AKstSpP5OqAizkRYoett+hEq0nQA/LzuNJ9s4yKX+1q9NdP0BRPvElaJenmGbqjAXP
	 iGylt2y80rhlgbX2ECSE04b1sPgRIdPpZoGcKPwNsAVC8TtcpiPVLQyloGjidoYKLG
	 5P/BxjGEMSHKOvdGSYWrtkGYOkXwOpNArZLg/ePMnCdmXu0hCygo6QL+f4dn0jHDOk
	 ouaQ2+dljI4gPsivD0DgLQ5h2nVGlrOXW3kdNXLNMp+rFFVj8cyyN2NO5F72pbAxXI
	 1BzVtECQ022KA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: amd: yc: Fall back to DMI quirk table when _WOV returns 0
Date: Mon, 21 Dec 2026 12:02:29 -0500
Message-ID: <20261221171316.1184659-834-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit cadc502ad7ec4246b7c2e482c071b77ae856c295 ]

Not all BIOS implementations report _WOV correctly. The DMI quirk
table already serves as a fallback for machines with broken ACPI
values (the _WOV read-failure path already falls through to it).
Extend the same fallback to the _WOV=0 case so that DMI overrides
can take effect for machines whose BIOS reports _WOV incorrectly.

Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261105063153.353012-1-zhangheng@kylinos.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `cadc502ad7ec4` to the checked-out v7.3.6 tree.** Its Yellow
Carp audio driver returns `-ENODEV` before consulting the DMI quirk
table when firmware reports `_WOV=0`. The one-line fix lets a matching
machine reach microphone registration. For the ASUS TUF Gaming A16
FA607NUQ that demonstrated the bug, also take companion commit
`dfab155ecc7b2`. Its model entry is missing locally. Both patches apply
cleanly. [Local probe](/home/sasha/linux-
cve/sound/soc/amd/yc/acp6x-mach.c:964) · [Hardware test
report](https://bugzilla.kernel.org/show_bug.cgi?id=222214#c17)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: amd: yc:`. Action “Fall back.” The
  stated intent is to honor existing DMI overrides when a BIOS
  incorrectly returns zero from `_WOV`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Zhang Heng
  <zhangheng@kylinos.cn>`, the `Link` to the original submission, and
  `Signed-off-by: Mark Brown <broonie@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  `Cc` trailers. [Original submission](https://patch.msgid.link/20261105
  063153.353012-1-zhangheng@kylinos.cn)
- **1.3 Record:** The message identifies the firmware error and the
  difference between a failed read and a successful read of zero. It
  gives no model, kernel version, trace, or test result. The companion
  submission identifies the missing internal digital microphone as the
  user-visible symptom. [Companion submission](https://patch.msgid.link/
  20261105063230.353658-1-zhangheng@kylinos.cn)
- **1.4 Record:** This is an explicit probe-logic fix. A valid DMI entry
  can be unreachable under the old branch.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/amd/yc/acp6x-mach.c`, one
  function, `acp6x_probe()`, one insertion and one deletion.
- **2.2 Record:** The sole hunk replaces `return -ENODEV` with `goto
  check_dmi_entry`. A zero result skips the `AcpDmicConnected` enable
  path and goes directly to DMI matching. A match supplies the card for
  registration. A miss on a fresh probe still returns `-ENODEV`. Read
  failure already used that label, and a nonzero result retains its
  existing behavior. [Probe and registration](/home/sasha/linux-
  cve/sound/soc/amd/yc/acp6x-mach.c:964)
- **2.3 Record:** The bug is incorrect precedence between two hardware-
  detection mechanisms. The early return gives faulty firmware an
  unconditional veto over a machine-specific override.
- **2.4 Record:** The change reuses the existing lookup, card
  validation, and registration code. The regression risk is confined to
  a matching DMI entry taking precedence when firmware returns zero
  intentionally. An unlisted machine cannot gain a card through this
  fallback.

### Phase 3 — Git history

- **3.1 Record:** `4095cf872084` introduced the zero-value bypass in
  v6.13-rc1. It returned success without registering a card.
  `984795e76def` introduced the literal `-ENODEV` return and the read-
  failure fallback in v6.13-rc3. Both commits are ancestors of local
  `HEAD`.
- **3.2 Record:** The candidate has no `Fixes` trailer. Blame and the
  two historical diffs establish the origin independently.
- **3.3 Record:** Recent local file history includes DMI entries for the
  HP OmniBook 3, Acer Aspire Go 15, and Lenovo V15 G6 ARP. The candidate
  was submitted as patch 1/2. Patch 2/2 adds the ASUS entry.
- **3.4 Record:** Zhang Heng is a recurring AMD audio contributor. Local
  history includes his Alienware m18 R1 and MSI Raider A18 quirks.
  `MAINTAINERS` lists Vijendar Mukunda as AMD ASoC maintainer and
  Venkata Prasad Potturu as reviewer. [AMD ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:1047)
- **3.5 Record:** The candidate has no missing code prerequisite. The
  dependency runs in the other direction for the reported ASUS laptop.
  Its DMI entry needs this fallback to take effect when `_WOV=0`.

### Phase 4 — Mailing list and hardware report

- **4.1 Record:** `b4 dig` matched the exact patch ID and found v1 of
  the split series. An earlier submission combined the two changes.
  Vijendar Mukunda requested the split, and Mark Brown’s reply records
  acceptance of both patches. The retrieved threads contain no technical
  NAK or stable nomination. [Maintainer’s split request](https://lore.ke
  rnel.org/all/8bf1a5de-0f7d-4db9-b607-d44979fdbb4f@amd.com/) ·
  [Acceptance reply](https://lists.openwall.net/linux-
  kernel/2026/11/09/2636)
- **4.2 Record:** `b4 dig -w` listed Vijendar Mukunda, Venkata Prasad
  Potturu, Liam Girdwood, Mark Brown, Jaroslav Kysela, Takashi Iwai,
  `linux-sound`, and `linux-kernel`, alongside the author. The review
  evidence is Mukunda’s reply and Brown’s acceptance.
- **4.3 Record:** Bug 222214 documents one reporter whose ASUS laptop
  exposed only the HDA capture device. Adding the ASUS DMI match alone
  did not restore the ACP microphone. The reporter then tested the same
  one-line fallback with a board-name quirk and confirmed working
  recording after reboot. An intermediate module-unload test produced an
  oops. The report does not establish its cause. [DMI-only
  test](https://bugzilla.kernel.org/show_bug.cgi?id=222214#c8) · [Tested
  patch](https://bugzilla.kernel.org/attachment.cgi?id=311371) · [Unload
  report](https://bugzilla.kernel.org/show_bug.cgi?id=222214#c15) ·
  [Successful
  capture](https://bugzilla.kernel.org/show_bug.cgi?id=222214#c17)
- **4.4 Record:** The submitted companion matches board vendor and
  product name. The reporter supplied both strings. The hardware-tested
  variant used board vendor and board name, so the tested fallback line
  is identical, while the DMI entry differs. [Reported DMI
  values](https://bugzilla.kernel.org/show_bug.cgi?id=222214#c2) ·
  [Patch 2/2](https://patch.msgid.link/20261105063230.353658-1-
  zhangheng@kylinos.cn)
- **4.5 Record:** Stable-list searches for the fallback subject and
  `FA607NUQ` returned no results. I found no stable-specific nomination
  or objection in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** `acp6x_probe()` is the only modified function.
- **5.2 Record:** Its caller is the platform bus through
  `acp6x_mach_driver.probe`. This is device binding, outside the audio
  capture hot path. [Driver callback](/home/sasha/linux-
  cve/sound/soc/amd/yc/acp6x-mach.c:998) · [Platform bus
  dispatch](/home/sasha/linux-cve/drivers/base/platform.c:1507)
- **5.3 Record:** `acpi_dev_get_property()` reads `AcpDmicConnected`,
  `acpi_evaluate_integer()` reads `_WOV`, and `dmi_first_match()` finds
  the override. The selected card goes to
  `devm_snd_soc_register_card()`. The card defines one capture-only
  link. [Card definition](/home/sasha/linux-
  cve/sound/soc/amd/yc/acp6x-mach.c:30)
- **5.4 Record:** In PDM mode, `snd_acp6x_probe()` registers the
  `acp_yc_mach` child. Binding that child invokes the affected probe.
  Users encounter the result when listing or recording from capture
  devices. Opening a recording stream does not invoke this probe. [PCI
  child registration](/home/sasha/linux-cve/sound/soc/amd/yc/pci-
  acp6x.c:237) · [Reporter’s capture-device
  listing](https://bugzilla.kernel.org/show_bug.cgi?id=222214)
- **5.5 Record:** Renoir, ACP legacy, and Pink Sardine also read `_WOV`,
  with different device-selection logic. Within Yellow Carp, the direct
  precedent is the existing read-failure branch to `check_dmi_entry`.
  [Local fallback](/home/sasha/linux-
  cve/sound/soc/amd/yc/acp6x-mach.c:969)

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is exactly `v7.3.6`, commit `1a0388846138`. The
  buggy return is at line 968, before the DMI lookup at line 979. [Local
  source](/home/sasha/linux-cve/sound/soc/amd/yc/acp6x-mach.c:968)
- **6.2 Record:** `git apply --check --verbose` succeeded at a 28-line
  offset, with no edits needed. The differences between the candidate’s
  parent file and the local file are in the DMI table. The patched local
  driver object compiled successfully. The companion also applied
  cleanly, including after the candidate in a temporary copy.
- **6.3 Record:** Local source and scoped history show no equivalent
  zero-value fallback. The local table also lacks a match for the
  reported ASUS identity.

### Phase 7 — Subsystem context

- **7.1 Record:** **Peripheral, platform-specific.** This is the AMD
  Yellow Carp ASoC machine driver for the internal digital microphone.
  `CONFIG_SND_SOC_AMD_YC_MACH` depends on ACP6x and ACPI.
  [Kconfig](/home/sasha/linux-cve/sound/soc/amd/Kconfig:105)
- **7.2 Record:** The last 20 local changes under `sound/soc/amd/yc/`
  show active maintenance, including model quirks, a resume fix, and PDM
  DMA fixes. Blame dates this particular probe decision to 2024.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users have an ACP6x digital microphone,
  firmware that incorrectly returns zero, and a matching DMI entry once
  the relevant quirks are installed. The FA607NUQ is the verified
  hardware example.
- **8.2 Record:** The trigger is deterministic at device binding. It
  requires no recording operation or timing race. An ordinary user
  observes the missing microphone. The driver core exposes explicit
  rebinding through an owner-write-only sysfs attribute. [Bind
  attribute](/home/sasha/linux-cve/drivers/base/bus.c:277)
- **8.3 Record:** **Medium severity.** The affected user loses the
  internal microphone as a capture source. The hardware report verifies
  loss and recovery of that function. It does not attribute the
  separately observed unload oops to the early return.
- **8.4 Record:** **High benefit on the affected machine, low backport
  risk.** The patch restores access to the existing hardware workaround.
  Its only broadened behavior is allowing a table match after a zero
  result. No hardware evidence established how many other listed
  machines need this behavior.

### Phase 9 — Synthesis

- **9.1 Record:** The local defect, the reporter’s failed DMI-only test,
  successful recording with the fallback, and clean local application
  support backporting. The principal limitation is that the candidate
  alone cannot restore the demonstrated ASUS laptop until its entry is
  added. The number of other affected models and the cause of the unload
  oops remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Existing fallback reused,
  exact branch change hardware-tested with a matching quirk, local
  object build and mocked probe checks passed |
  | Fixes a real user bug | PASS | Reporter verified that the internal
  microphone disappeared and that recording returned |
  | Important issue | PASS | Complete loss of a hardware capture
  function, covered by the hardware-quirk rule |
  | Small and contained | PASS | One line replaced in one probe |
  | No new feature or API | PASS | Reuses the existing table, card, and
  registration interface |
  | Applies to this tree | PASS | Clean application to v7.3.6 and
  successful compilation |

- **9.3 Record:** The applicable exception is a **hardware firmware
  workaround**. The candidate corrects when existing DMI overrides are
  honored. The companion supplies the model entry.
- **9.4 Record:** Take the fallback for v7.3.6 and include the companion
  to deliver the verified ASUS microphone fix.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact commit with a file-scoped subject search on
`origin/master`. Read its complete message and trailers with `git show`.
|
| 2 | Inspected the full hunk, `--numstat`, local probe, capture link,
and DMI table. Confirmed one branch replacement and the final missing-
card guard. |
| 3 | Ran line-limited blame, read both historical diffs, and checked
release-tag and `HEAD` ancestry with `git merge-base --is-ancestor`.
Reviewed file-, author-, and function-scoped history and `MAINTAINERS`.
|
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read both
threads. The web frontend failed to open several primary URLs. Direct
HTTP retrieved the lore submission, earlier review, Bugzilla comments,
and test attachments. Retried stable archive searches returned explicit
no-results pages. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to trace
PCI child creation, platform callback dispatch, ACPI/DMI selection, card
registration, and sibling `_WOV` checks. |
| 6 | Checked the exact tag, Makefile version, ancestry, local table,
and file differences. Dry-ran both patches and applied them in order to
a temporary copy. Built the candidate’s `acp6x-mach.o` with local Kbuild
and confirmed it contains `acp6x_probe`. |
| 7 | Read the AMD audio Kconfig, Makefiles, maintainer entries, and the
last 20 Yellow Carp directory commits. |
| 8 | Ran the actual probe body and local DMI table with mocked firmware
and registration. All 54 cases passed across baseline, candidate alone,
and both patches. Cases covered failed, zero, and nonzero `_WOV` reads,
both `AcpDmicConnected` values, an existing match, an unlisted system,
and the reported ASUS identity. Physical capture on this exact checkout
was not tested. |
| 9 | Checked the findings against the local stable rules. The
recommendation relies on the verified probe defect and hardware
workaround. Neither the unload oops nor an estimate of other affected
machines contributed to the verdict. |

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 9fe154de2ec69..64e5620c7ceb2 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -1007,7 +1007,7 @@ static int acp6x_probe(struct platform_device *pdev)
 	if (!ACPI_FAILURE(ret)) {
 		wov_en = dmic_status;
 		if (!wov_en)
-			return -ENODEV;
+			goto check_dmi_entry;
 	} else {
 		/* Incase of ACPI method read failure then jump to check_dmi_entry */
 		goto check_dmi_entry;
-- 
2.53.0

