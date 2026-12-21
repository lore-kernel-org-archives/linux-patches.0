Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873961;
	b=gAz7W1xgpONorQoprUHpnovRSN+NwtnSuHsK8GAI8vm0HsRIg+CXRi55wTpaBR5kthIe
	 T6mpzgUrnKh08FO3B5Be30UQMBqmdcVYbxruC3SFysoO+pMQgjbC25ZmmQu8lVhDBLV10
	 gv10z+YjMeKUdV6wmd1ZTEXnCYvx3vFS6S6jnm0vzlyw2UdJ76Rfcuua/k9UB2mMcyFjf
	 h9hjFwQfzL7rlTSJLjo11z/RrvtaPcgduEyDC2tvVn0+4DP4so4oFAtGXbKZ91zxDBQ4r
	 P07z/UCHyuBy9TtgdqaOHmgjLZzqgozop1V61W652yVKULcPL1UK+RlKIJ9RRMLj8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uG2WiN1qQPgI7FFLF1XeDER+TE5OhldUFKEoXhl6lVc=;
	b=vX0S8Cx3lD1xWM+aT4CUO/elQWAmLqWx+qPanjILGzWodZMWLYD8nZlZE5UiUOrj8j03
	 egqYvafr5pulzGB6uz64v3cX8/r3jI7JpCGpzUJWhX4hRkKvxUqHkKAIrF0+LXH99nWLt
	 XctBjIt6QmgmhENGrt+lVmJtNnfzwuvDvITgfKLeuZSGPssrQ5x+2RPArwgzCe+/PQ5su
	 ac+dpgeczSD/3NdZfDDSLk71Pjv/zPfAMUu4AasLl8DUQ85PntvdgLdKGE+t6D19iKYpY
	 ym7llRfxPv8HRTvxG7/BO9NlfjXt8sWc4tqiyXz8vmwuLOAI8xle0OhTdE5+74M2PsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NH+rDSaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7684A606AB17;
	Mon, 21 Dec 2026 17:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NH+rDSaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342A11F000D9;
	Mon, 21 Dec 2026 17:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873961;
	bh=uG2WiN1qQPgI7FFLF1XeDER+TE5OhldUFKEoXhl6lVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NH+rDSaSegyN56XXa/VKx6hNqzohbwbSVBKYNpLMODptxvvmn7AYXuY5OyZ6FfWq+
	 UFX91K38XyXZ3faq7MO0Ooi0WRINBFp/EKSB/kCib14QITYefxK1khHoFs9xyIldp2
	 Py9VIVOg+AtKBr9QPhwl2naVBwhmVP6scbRyCpu7A7EL3ekT+lcqmXrAW3dCUt5nUi
	 NMmIIHPf34OiBJQzOYXnlSXfzM41xMPfCt1JYdUZpHOVBQ9oDVF3eWm+wsyyG4yAZb
	 DxPwJ5xWvDWI7FU/WxT1hDBXraN8BauK8jBqj3zE1113GpXxbNB0NDn7WcY2Spqobz
	 3AxeBgu3+xTYQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stefan Binding <sbinding@opensource.cirrus.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	james.schulman@cirrus.com,
	david.rhodes@cirrus.com,
	tanureal@opensource.cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	patches@opensource.cirrus.com
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Add common wait_for_boot api and reset_and_boot api
Date: Mon, 21 Dec 2026 11:55:23 -0500
Message-ID: <20261221171316.1184659-408-sashal@kernel.org>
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

From: Stefan Binding <sbinding@opensource.cirrus.com>

[ Upstream commit 9bfbc1af07137f5d4792de282091d16ac36f6ea5 ]

Both the ASoC CS35L41 and HDA CS35L41 drivers currently use
regmap_read_poll_timeout() calls to wait for the chip to boot.
However, this macro will exit immediately if one of the regmap_read()
calls fail. This could be cause by the hardware not being ready yet
after a reset, which then breaks the loop early and leads to probe
and resume calls failing.

This patch replaces the existing code in the HDA driver with a
function with a loop which does not break on regmap_read() failure.
Since both drivers need to do this, make a common function in
cs35l41-lib.c to be called from both drivers.
This patch only updates the HDA driver, a separate patch will update
the ASoC driver.

In addition, before the call to wait to boot, the HDA driver also
does a software reset to ensure the device is in a known state before
probe or resume (for example, if there is no reset gpio). Since this
write could fail for the same reason, add a common api to do this
with a retry mechanism.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261030171045.469944-2-sbinding@opensource.cirrus.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the CS35L41 boot-retry fix to the checked-out v7.3.6 tree,
with one polling adjustment.** A transient register-read error currently
aborts amplifier probe or resume. An HP Spectre user reported that exact
error and a right speaker that stayed silent until reboot. The upstream
patch recovers from the error, but its polling loop can also time out
using a stale register value. I reproduced both behaviors and verified a
one-file HDA backport that preserves the final register read. [Hardware
report and Cirrus maintainer reply](https://lore.kernel.org/r/4cab016c-
bfec-40a5-9ed4-f80949e1dc8a@opensource.cirrus.com/) · [Verified v7.3.6
backport](/tmp/cs35l41-review.EzZIFJXP/hda-stable.diff)

### Phase 1 — Commit message

- **1.1 Record:** `ALSA: hda: cs35l41`, verb `Add`. Commit
  `9bfbc1af07137` introduces common reset and boot-wait helpers and
  switches HDA probe and system resume to them.
- **1.2 Record:** The complete trailers are `Signed-off-by: Stefan
  Binding <sbinding@opensource.cirrus.com>`, `Signed-off-by: Takashi
  Iwai <tiwai@suse.de>`, and `Link: https://patch.msgid.link/20261030171
  045.469944-2-sbinding@opensource.cirrus.com`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
  trailers on this commit. [Original submission](https://patch.msgid.lin
  k/20261030171045.469944-2-sbinding@opensource.cirrus.com)
- **1.3 Record:** The author describes two operations that can fail
  while the chip is coming out of reset. A failed status read ends the
  boot wait immediately. A failed software-reset write is ignored. The
  stated symptoms are probe and resume failure. The message gives no
  affected version, stack trace, or reproduction procedure.
- **1.4 Record:** The API-oriented subject understates the behavioral
  fix. The local polling macro explicitly stops on `__ret || (cond)`, so
  one bus error defeats the intended 100 ms wait. [Local regmap
  macro](/home/sasha/linux-cve/include/linux/regmap.h:134)

### Phase 2 — Diff analysis

- **2.1 Record:** `include/sound/cs35l41.h` changes by +2/−0,
  `sound/hda/codecs/side-codecs/cs35l41_hda.c` by +2/−31, and
  `sound/soc/codecs/cs35l41-lib.c` by +67/−0. Total **+71/−31**. The
  change spans one amplifier driver and its shared library.
- **2.2 Record:** The header adds two declarations. HDA drops its
  private `cs35l41_wait_boot_done()` and replaces the open-coded reset
  sequences in `cs35l41_hda_probe()` and `cs35l41_system_resume()`. The
  library adds the timing constants and both helpers.
  `cs35l41_wait_boot_done()` polls `IRQ1_STATUS4` with 1–2 ms sleeps
  against a 100 ms deadline, then checks `IRQ1_STATUS3` for
  `OTP_BOOT_ERR`. `cs35l41_reset_and_boot()` tries the reset write,
  waits for boot and retries once if the write fails, then preserves the
  existing 2–2.1 ms settling delay before checking boot completion.
  [Upstream diff](https://git.kernel.org/linus/9bfbc1af07137f5d4792de282
  091d16ac36f6ea5)
- **2.3 Record:** This is a hardware-readiness and error-handling bug.
  The affected I²C/SPI regmap read path updates the output value only
  after a successful transfer, and the status registers are volatile.
  The new loop can therefore tolerate a transient read error. Persistent
  failure still times out, a failed second reset write returns its
  error, and a chip-reported OTP error returns `-EIO`. [Regmap read
  implementation](/home/sasha/linux-
  cve/drivers/base/regmap/regmap.c:2807) · [CS35L41 volatile
  registers](/home/sasha/linux-cve/sound/soc/codecs/cs35l41-lib.c:376)
- **2.4 Record:** The upstream loop has a reproducible regression. If
  the task is delayed **after a status sample and before its next
  deadline check**, it can return `-ETIMEDOUT` without rereading the
  chip. A delay during the sleep alone does not cause this, because a
  read follows the sleep. Using the local `read_poll_timeout()` with
  `!read_ret && (status & CS35L41_OTP_BOOT_DONE)` preserves both the
  retry and the final sample. [Local polling
  implementation](/home/sasha/linux-cve/include/linux/iopoll.h:35) ·
  [Review that raised the issue](https://lore.kernel.org/r/sashiko-
  outbox-191337@kernel.org/)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the probe poll to `7b2f3eb492da`, present
  by v5.17-rc1. `881b7bce0c25` extended the boot check to system resume,
  and `2ee06ff5d7cf` added the unconditional software reset. Both are
  present by v6.7-rc1. All three are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  `2ee06ff5d7cf` independently confirms why HDA performs the software
  reset, including on systems without a dedicated reset GPIO.
- **3.3 Record:** Recent local changes include an ACPI reference fix on
  probe failure and register-default sorting. Neither changes boot
  polling. The candidate is patch 1 of 2 and implements the complete HDA
  change.
- **3.4 Record:** Stefan Binding is a regular CS35L41 contributor and
  authored both earlier reset/resume changes. `MAINTAINERS` lists David
  Rhodes and Richard Fitzgerald for Cirrus audio codecs, and Takashi
  Iwai and Jaroslav Kysela for sound. [Cirrus
  maintainers](/home/sasha/linux-cve/MAINTAINERS:6245) · [Sound
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** No missing prerequisite was found. The ASoC
  conversion, `a04a1a820f373`, consumes the new helpers. HDA already
  selects the shared library, and the candidate builds independently of
  the ASoC conversion. [Local Kconfig](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/Kconfig:43)

### Phase 4 — Mailing lists and hardware reports

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search found v1 only. Takashi Iwai replied that he applied both
  patches. The automated review raised the final-read concern verified
  above. The six-message thread contained no human NAK or stable
  nomination. [Submission](https://patch.msgid.link/20261030171045.46994
  4-2-sbinding@opensource.cirrus.com) · [Maintainer
  reply](https://lore.kernel.org/r/87mrrtrgsy.wl-tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` identified Stefan Binding, Mark Brown,
  Jaroslav Kysela, Takashi Iwai, `linux-sound`, `linux-kernel`, and the
  Cirrus patches list. Mark Brown’s acknowledgment was specifically for
  **patch 2**, the ASoC change. [Acknowledgment](https://lore.kernel.org
  /r/a1813064-d449-4859-993d-6db89c452a34@sirena.org.uk/)
- **4.3 Record:** The clearest matching report is from one HP Spectre
  x360 owner. The second amplifier logged `-121` (`-EREMOTEIO`) during
  three of 25 resumes on one boot. The user reported loss of the right
  speaker until reboot. Cirrus maintainer David Rhodes agreed that a
  read while shared reset was asserted could end the poll early and
  proposed retrying it. A separate Lenovo report records probe error
  `-11` and silent internal speakers, but recovery with this patch was
  unverified. [HP report and maintainer diagnosis](https://lore.kernel.o
  rg/r/4cab016c-bfec-40a5-9ed4-f80949e1dc8a@opensource.cirrus.com/) ·
  [Lenovo probe report](https://lore.kernel.org/r/e93b780f-2989-4353-
  9316-71df451f7da7@pm.me/)
- **4.4 Record:** A later series addresses a distinct SPI problem: bus
  activity during software reset can itself prevent boot. Its SPI patch
  names this candidate in `Fixes`. An ASUS user confirmed recovery with
  the candidate **plus six subsequent patches**. That verifies the
  combination only. The local HDA driver already issues the SPI software
  reset before this candidate. [SPI follow-up](https://lore.kernel.org/r
  /20261125115124.9130-3-sbinding@opensource.cirrus.com/) · [Hardware
  test, comment
  30](https://bugzilla.kernel.org/show_bug.cgi?id=221161#c30)
- **4.5 Record:** Stable-archive searches found an earlier proposal to
  skip software reset when a hardware reset was available. Binding
  objected because the software reset was intentional. The subject and
  patch-ID searches found no stable-specific nomination or rejection of
  this exact candidate. [Earlier proposal](https://lore.kernel.org/r/202
  60302121106.66805-1-zhangheng@kylinos.cn/) · [Binding’s response](http
  s://lore.kernel.org/r/fb78b03e-8b8d-41b2-999f-
  3e7c327391d7@opensource.cirrus.com/)

### Phase 5 — Code semantics

- **5.1 Record:** The affected functions are `cs35l41_hda_probe()`,
  `cs35l41_system_resume()`, `cs35l41_wait_boot_done()`, and the new
  `cs35l41_reset_and_boot()`.
- **5.2 Record:** Both I²C and SPI probe callbacks call
  `cs35l41_hda_probe()`. Both bus drivers register `cs35l41_hda_pm_ops`,
  which selects `cs35l41_system_resume()` for system sleep. These are
  sleepable device-management paths. [I²C driver](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda_i2c.c:31) · [SPI
  driver](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda_spi.c:27) · [PM registration](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda.c:2112)
- **5.3 Record:** The reset helper calls `regmap_write()`, the boot-wait
  helper, and `usleep_range()`. The wait helper reads the boot-done and
  boot-error registers. Its normal callers already sleep and perform bus
  I/O.
- **5.4 Record:** A probe error branches to cleanup before
  `component_add()`, so the amplifier cannot register as an HDA
  component. A resume error returns before `pm_runtime_force_resume()`.
  Both chains account for user-visible amplifier failure. [Probe
  path](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda.c:2011) · [Resume path](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda.c:1023)
- **5.5 Record:** The local ASoC CS35L41 driver contains the same early-
  exit boot poll. The sibling CS35L56 driver already uses the lower-
  level `read_poll_timeout()` for firmware boot. [ASoC
  CS35L41](/home/sasha/linux-cve/sound/soc/codecs/cs35l41.c:1254) ·
  [CS35L56](/home/sasha/linux-cve/sound/soc/codecs/cs35l56-shared.c:438)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The Makefile confirms 7.3.6. Both affected HDA call
  sites contain the unchecked write and early-exit wait.
- **6.2 Record:** All three local blobs exactly match the candidate’s
  preimages. `git apply --check` passed, and both changed objects
  compiled with the CS35L41 I²C and SPI configurations enabled. The
  polling adjustment is for correctness. Source divergence requires no
  adaptation.
- **6.3 Record:** Path-limited history and direct inspection found no
  equivalent retry in this tree. The supplied one-file HDA backport also
  applies cleanly and compiles against v7.3.6. It keeps the helpers
  private, so a later patch written against the upstream shared-library
  exports would need adjustment. The checkout was unchanged by testing.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  impact is specific to systems using the Cirrus CS35L41 HDA speaker
  amplifier.
- **7.2 Record:** The HDA side-codec directory is actively maintained.
  Its recent history includes ACPI lifetime, firmware, and device-
  specific fixes. Blame establishes that the affected polling behavior
  predates those changes.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users have a supported CS35L41 HDA system
  with the I²C or SPI side-codec driver enabled. The strongest direct
  evidence for transient read failure is on I²C.
- **8.2 Record:** The trigger is a register access while the amplifier
  is still coming out of reset during device enumeration or system
  resume. It is intermittent on the reported HP. No direct unprivileged
  trigger was established, and no fleet-wide incidence is known.
- **8.3 Record:** **MEDIUM** severity overall, with a substantial
  functional impact on affected machines. A speaker channel can remain
  unusable until reboot. The evidence establishes amplifier failure,
  with no demonstrated kernel crash, corruption, or security impact.
- **8.4 Record:** The benefit is high for affected users. The upstream
  change introduces a verified polling-boundary regression; the adjusted
  backport removes it. Remaining risks are extra wait time on a
  genuinely failed bus and the separate SPI reset issue. A failed first
  write can lead to two nominal 100 ms waits if the first boot completes
  and the reset retry succeeds.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a matching hardware
  report, a maintainer-confirmed mechanism, longstanding affected code,
  an exact preimage match, successful compilation, and a demonstrated
  recovery from transient errors. Evidence against taking the upstream
  diff verbatim includes the reproducible false timeout, its size, and
  the two exported helpers. Standalone hardware validation and the
  incidence of the deadline edge remain unverified.
- **9.2 Record:** The six criteria below distinguish the submitted
  commit from the verified HDA-only backport. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

| Criterion | Upstream candidate | Verified HDA backport |
|---|---|---|
| Obviously correct and tested | **FAIL** — mock testing exposed a false
timeout | **PASS** for verified control flow — object build and mock
tests pass, including the deadline case. Physical hardware testing
remains unverified. |
| Fixes a real user bug | **PASS** — transient read error aborts
amplifier initialization | **PASS** — recovers from the same error |
| Important issue | **PASS** — documented loss of speaker output |
**PASS** — same user impact |
| Small and contained | **FAIL** on the local rules’ literal 100-line
limit — 139 diff-body lines with standard context | **PASS** — one HDA
file, +34/−12, 76 lines with context |
| No new features or APIs | **FAIL** under a literal API criterion — two
new GPL-exported kernel helpers, no userspace interface | **PASS** —
private helpers only |
| Applies to v7.3.6 | **PASS** — exact preimages, clean apply,
successful build | **PASS** — clean apply and successful build |

- **9.3 Record:** This is a hardware reset-timing workaround for an
  existing amplifier. It also qualifies on the ordinary grounds of
  restoring a user-visible function.
- **9.4 Record:** Select the fix for v7.3.6 using the HDA backport that
  retries transient reads and still samples hardware at expiry.
  [Verified backport](/tmp/cs35l41-review.EzZIFJXP/hda-stable.diff)

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by subject in path-limited history. `git show`
and trailer parsing confirmed the author, committer, message, and
complete trailer list. |
| 2 | Examined every hunk and `--numstat`. Read the local regmap poll,
bus-read implementations, register configuration, and timeout macro.
Confirmed the error handling and the difference in final-sample
semantics. |
| 3 | Ran line-range blame, inspected the introducing commits, and
checked ancestry against `HEAD` and release boundaries. Reviewed path-
limited file, author, and function history plus `MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`, then read the saved thread. A
combined `-w -m` invocation was rejected and both succeeded separately.
Direct web views returned access errors; lore’s mbox endpoints and
Bugzilla’s REST endpoint supplied the messages and test report. Searched
the stable archive by subject, patch ID, and boot-error terms. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace both bus probes, PM registration, helper callees, error exits, and
sibling polling implementations. |
| 6 | Checked the tag, Makefile, ancestry, blob IDs, working diff, and
clean applicability. Built both affected objects in isolation and
confirmed the upstream HDA object references the reset helper exported
by the library. Built the HDA-only variant separately. |
| 7 | Inspected path-limited recent history for HDA side codecs and the
shared CS35L41 library to establish maintenance activity and distinguish
it from the origin of the bug. |
| 8 | Cross-checked the reported errno and speaker symptoms against the
local error paths. A compiled harness exercised successful boot,
transient and persistent read errors, reset retry success and failure,
OTP error, and status-read error. The candidate and adjusted backport
passed all eight reset/boot scenarios. |
| 9 | In a separate timing test, the simulated chip was ready at 50 ms
and the task resumed after its first sample at 101 ms. Stock v7.3.6
succeeded, the upstream candidate timed out, and the adjusted backport
succeeded. Checked patch sizes with context and confirmed the working
files still matched `HEAD`. |

**Unverified:** No physical-hardware test of either patch in isolation
was available. The ASUS hardware result covered a larger series. The
verdict rests on the documented I²C failure, local code, and the tested
retry behavior.

**YES**

 include/sound/cs35l41.h                    |  2 +
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 33 +----------
 sound/soc/codecs/cs35l41-lib.c             | 67 ++++++++++++++++++++++
 3 files changed, 71 insertions(+), 31 deletions(-)

diff --git a/include/sound/cs35l41.h b/include/sound/cs35l41.h
index 7542cabfa7266..b6b338c55ff0b 100644
--- a/include/sound/cs35l41.h
+++ b/include/sound/cs35l41.h
@@ -924,5 +924,7 @@ bool cs35l41_safe_reset(struct regmap *regmap, enum cs35l41_boost_type b_type);
 int cs35l41_mdsync_up(struct regmap *regmap);
 int cs35l41_global_enable(struct device *dev, struct regmap *regmap, enum cs35l41_boost_type b_type,
 			  int enable, struct cs_dsp *dsp);
+int cs35l41_wait_boot_done(struct device *dev, struct regmap *regmap);
+int cs35l41_reset_and_boot(struct device *dev, struct regmap *regmap);
 
 #endif /* __CS35L41_H */
diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index d50c3d8f5303c..6fbc194d33473 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -974,30 +974,6 @@ static int cs35l41_system_suspend(struct device *dev)
 	return ret;
 }
 
-static int cs35l41_wait_boot_done(struct cs35l41_hda *cs35l41)
-{
-	unsigned int int_status;
-	int ret;
-
-	ret = regmap_read_poll_timeout(cs35l41->regmap, CS35L41_IRQ1_STATUS4, int_status,
-				       int_status & CS35L41_OTP_BOOT_DONE, 1000, 100000);
-	if (ret) {
-		dev_err(cs35l41->dev, "Failed waiting for OTP_BOOT_DONE\n");
-		return ret;
-	}
-
-	ret = regmap_read(cs35l41->regmap, CS35L41_IRQ1_STATUS3, &int_status);
-	if (ret || (int_status & CS35L41_OTP_BOOT_ERR)) {
-		dev_err(cs35l41->dev, "OTP Boot status %x error\n",
-			int_status & CS35L41_OTP_BOOT_ERR);
-		if (!ret)
-			ret = -EIO;
-		return ret;
-	}
-
-	return 0;
-}
-
 static int cs35l41_system_resume(struct device *dev)
 {
 	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
@@ -1020,10 +996,7 @@ static int cs35l41_system_resume(struct device *dev)
 
 	regcache_cache_only(cs35l41->regmap, false);
 
-	regmap_write(cs35l41->regmap, CS35L41_SFT_RESET, CS35L41_SOFTWARE_RESET);
-	usleep_range(2000, 2100);
-
-	ret = cs35l41_wait_boot_done(cs35l41);
+	ret = cs35l41_reset_and_boot(cs35l41->dev, cs35l41->regmap);
 	if (ret)
 		return ret;
 
@@ -2004,11 +1977,9 @@ int cs35l41_hda_probe(struct device *dev, const char *device_name, int id, int i
 		gpiod_set_value_cansleep(cs35l41->reset_gpio, 1);
 	}
 
-	usleep_range(2000, 2100);
-	regmap_write(cs35l41->regmap, CS35L41_SFT_RESET, CS35L41_SOFTWARE_RESET);
 	usleep_range(2000, 2100);
 
-	ret = cs35l41_wait_boot_done(cs35l41);
+	ret = cs35l41_reset_and_boot(cs35l41->dev, cs35l41->regmap);
 	if (ret)
 		goto err;
 
diff --git a/sound/soc/codecs/cs35l41-lib.c b/sound/soc/codecs/cs35l41-lib.c
index b0fa80705be7d..973713626ebd4 100644
--- a/sound/soc/codecs/cs35l41-lib.c
+++ b/sound/soc/codecs/cs35l41-lib.c
@@ -17,6 +17,8 @@
 #include <sound/cs35l41.h>
 
 #define CS35L41_FIRMWARE_OLD_VERSION 0x001C00 /* v0.28.0 */
+#define CS35L41_GLOBAL_BOOT_DONE_TIMEOUT_US 100000
+#define CS35L41_GLOBAL_BOOT_DONE_SLEEP_US 2000
 
 static const struct reg_default cs35l41_reg[] = {
 	{ CS35L41_PWR_CTRL1,			0x00000000 },
@@ -1586,6 +1588,71 @@ int cs35l41_exit_hibernate(struct device *dev, struct regmap *regmap)
 }
 EXPORT_SYMBOL_GPL(cs35l41_exit_hibernate);
 
+int cs35l41_wait_boot_done(struct device *dev, struct regmap *regmap)
+{
+	ktime_t timeout;
+	unsigned int val = 0;
+	int ret = 0;
+
+	/*
+	 * The chip could NAK a read request while it is booting so ignore
+	 * errors from regmap_read.
+	 */
+	timeout = ktime_add_us(ktime_get(), CS35L41_GLOBAL_BOOT_DONE_TIMEOUT_US);
+	regmap_read(regmap, CS35L41_IRQ1_STATUS4, &val);
+	while (!(val & CS35L41_OTP_BOOT_DONE) && !ktime_after(ktime_get(), timeout)) {
+		usleep_range(CS35L41_GLOBAL_BOOT_DONE_SLEEP_US / 2,
+			     CS35L41_GLOBAL_BOOT_DONE_SLEEP_US);
+		regmap_read(regmap, CS35L41_IRQ1_STATUS4, &val);
+	}
+
+	if (!(val & CS35L41_OTP_BOOT_DONE)) {
+		dev_err(dev, "Timeout waiting for OTP_BOOT_DONE\n");
+		return -ETIMEDOUT;
+	}
+
+	ret = regmap_read(regmap, CS35L41_IRQ1_STATUS3, &val);
+	if (ret || (val & CS35L41_OTP_BOOT_ERR)) {
+		dev_err(dev, "OTP Boot status %x error\n",
+			val & CS35L41_OTP_BOOT_ERR);
+		if (!ret)
+			ret = -EIO;
+		return ret;
+	}
+	return 0;
+}
+EXPORT_SYMBOL_GPL(cs35l41_wait_boot_done);
+
+int cs35l41_reset_and_boot(struct device *dev, struct regmap *regmap)
+{
+	int ret;
+
+	ret = regmap_write(regmap, CS35L41_SFT_RESET, CS35L41_SOFTWARE_RESET);
+	if (ret) {
+		dev_warn(dev, "Failed to write software reset: %d\n", ret);
+
+		/*
+		 * If the write failed, it is likely because the chip is still booting after a
+		 * reset. Wait for boot, then retry the software reset. If the initial write failed
+		 * for another reason, then either waiting for boot, or the second write will fail,
+		 * So we can return the error then.
+		 */
+		ret = cs35l41_wait_boot_done(dev, regmap);
+		if (ret)
+			return ret;
+
+		ret = regmap_write(regmap, CS35L41_SFT_RESET, CS35L41_SOFTWARE_RESET);
+		if (ret) {
+			dev_err(dev, "Failed to write software reset on retry: %d\n", ret);
+			return ret;
+		}
+	}
+	usleep_range(2000, 2100);
+
+	return cs35l41_wait_boot_done(dev, regmap);
+}
+EXPORT_SYMBOL_GPL(cs35l41_reset_and_boot);
+
 MODULE_DESCRIPTION("CS35L41 library");
 MODULE_AUTHOR("David Rhodes, Cirrus Logic Inc, <david.rhodes@cirrus.com>");
 MODULE_AUTHOR("Lucas Tanure, Cirrus Logic Inc, <tanureal@opensource.cirrus.com>");
-- 
2.53.0

