Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874864;
	b=CZsaY05v/ctLWZbFOCeFwdegNoD6lt5jotzQpvSNyN3SHy/wNNP95z8pJ7Ii9Hxni/+/
	 Fd4zkcnyTB9BC9KttCGb7BDv+fsMabaVYmuYNPKHVZOfRl/Qc2hb7CIf3KiiAc9JKBMDF
	 CKlr9bd34lCVrBpN4jDt9oZlTboQM8cNFNa4FbTxgGS+EYL04w0QVY0pOCR043pbOpx3X
	 iYWafmtaA/Q9rcxgoqzsvjIoWcsk66pO0xO59AJqDaVc2BG4Cu4ydVAIbzRnmpY1j//xg
	 5i3v7pX7VWDJKDzUD9UElF8sDqP4ot3aAgMe5GzY5T0uCtYUpveJoVh0/iABAjYa8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PR8VZzLhmdJKypRqAdbr9ieizeSU5t3i24bW7WIZUiM=;
	b=16+9boaciA2uRWv33WK2GLSh2AmQMvtsSci3oF6m2ubBxTV9kQ6d3Z6zCfQW9s1lIrrh
	 xySuOj7GYr5EYzpoYmKpo5cUaQFRRJ/3LSFhFd3Wt3U3aPlnkOpf2H2yLJRV7k8GSOqdh
	 RXqonQkotwVnPKUyLyC/WINFtsPQNXwn7rjN90GH7hoqKuIWoElqKJIzAf7wRWS1JtiNN
	 3Sw6smTgr/v4YEDEPuJCPX8L+vPYcLNyttm0a3H0PEfnBwRHzXefyogSRr+G76DW2aHvh
	 qNsUVZnFAu7h0iUC4bmu3DbVMoyESueYQNV6Fplny44XeH50cWg23JSN++2+p/NQ7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+P20dV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729876157C25;
	Mon, 21 Dec 2026 17:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+P20dV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427151F000D9;
	Mon, 21 Dec 2026 17:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874864;
	bh=PR8VZzLhmdJKypRqAdbr9ieizeSU5t3i24bW7WIZUiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D+P20dV173HTuFGM+Vn1V4OCPXAxVcfRkjeOI94QxEbaAL1CV5PO7fGhbENvIRaUj
	 cTw1xJoDmjq5Cb+6jqo/+THgrX4Q1NCegXYZuC0LhvB1wW0r1op0YmqLOkjy4u+j4e
	 dCLTpamq4EUOy+RHAkzjYNMntfteHZzLjs0BxUZE5NtCynLuCKolhzvt3/11ykiXrx
	 6Ve6U9DH+VMwfK7B+Hv786lM3cErfrE/j15Y344fS9EUThntHtuaCpHzJUbkRiBYpR
	 n6gjReac0HwBUAPUQEIw7DfqI72BwpJj78dFGCRaVG9pRy4241jknncBLhxniqO+Tc
	 GUygaDQFVF4xw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Cemin <dcemin@nvidia.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/acpi: add runtime PM suspend/resume to the ACPI controller
Date: Mon, 21 Dec 2026 12:03:40 -0500
Message-ID: <20261221171316.1184659-905-sashal@kernel.org>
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

From: David Cemin <dcemin@nvidia.com>

[ Upstream commit a41da0bb086e7c170755c4d2bbb0520e82a2a738 ]

The hda-acpi platform driver never enables runtime PM, so
pm_runtime_force_suspend() in hda_acpi_suspend() skips the runtime
callbacks. On resume the controller is therefore never re-initialised:
azx_init_chip() is called only at probe time, so after S3 the codec
verbs time out and audio is dead until the driver is rebound.

Add explicit runtime_suspend/runtime_resume callbacks and invoke them
from the system-sleep paths, mirroring the pattern used by snd-hda-intel.
Tested on an arm64 platform with the NVDA2014 controller: resume latency
drops from 81.5 s to 3.6 s and audio is live immediately after wake.

Signed-off-by: David Cemin <dcemin@nvidia.com>
Link: https://patch.msgid.link/20260912182120.1156356-1-dcemin@nvidia.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a41da0bb086e` to the checked-out **Linux v7.3.6** tree
(`1a0388846138e`). Its ACPI HDA driver can mark the sound card awake
without restarting the controller that carries codec commands. The
author tested the fix on arm64 `NVDA2014` hardware and reported working
audio immediately after S3, with resume time falling from **81.5 seconds
to 3.6 seconds**. The patch applies cleanly to this checkout. [Local
resume path](/home/sasha/linux-cve/sound/hda/controllers/acpi.c:282) ·
[Hardware test report](https://lore.kernel.org/linux-
sound/20260912182120.1156356-1-dcemin@nvidia.com/)

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `ALSA: hda/acpi`; the verb is `add`.
  The stated intent is to stop the controller on system suspend and
  reinitialize it on resume.
- **1.2 Record:** The complete trailers, in order, are `Signed-off-by:
  David Cemin <dcemin@nvidia.com>`, `Link:
  https://patch.msgid.link/20260912182120.1156356-1-dcemin@nvidia.com`,
  and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. The hardware test
  is in the body. There is no separate reporter, tester, reviewer,
  acknowledgment, `Fixes:`, or stable trailer.
- **1.3 Record:** The author reports codec-command timeouts after S3 and
  loss of audio until driver rebind. The diagnosis is that the system-
  sleep path relies on runtime-PM callbacks while the driver never
  enables runtime PM. The message identifies the tested controller and
  architecture, gives before-and-after measurements, and specifies no
  affected kernel version.
- **1.4 Record:** Despite the verb `add`, this repairs an existing
  operation. The driver already implements system suspend and resume,
  and the author demonstrated a failure of that operation on supported
  hardware. [Original submission](https://lore.kernel.org/linux-
  sound/20260912182120.1156356-1-dcemin@nvidia.com/)

### Phase 2 — Diff

- **2.1 Record:** One file changes, `sound/hda/controllers/acpi.c`, with
  **41 additions and zero deletions**. The patch adds
  `hda_acpi_runtime_suspend()` and `hda_acpi_runtime_resume()`, modifies
  `hda_acpi_suspend()` and `hda_acpi_resume()`, and registers the
  callbacks in `hda_acpi_pm`.
- **2.2 Record:** The first hunk adds two helpers guarded by `chip &&
  chip->running`. Suspend sets the codec wake bits in `WAKEEN`, stops
  the chip, and enters link reset. Resume requests full chip
  initialization and clears those wake bits. The second and third hunks
  call the respective helper after the existing force-PM call succeeds
  and before publishing ALSA state D3hot or D0. The fourth hunk installs
  the runtime callbacks. The existing force-PM error returns still take
  effect.
- **2.3 Record:** This is a hardware-state restoration bug. The PM core
  initializes runtime status to `RPM_SUSPENDED`, and force-suspend
  checks that **status** to decide whether it can skip the callback. The
  driver never marks the controller runtime-active. Stopping the chip
  also clears `bus->chip_init`, which matters because the shared init
  routine otherwise returns early. On wake, full initialization resets
  the link, restores codec command and response I/O, and enables
  interrupts. [PM core](/home/sasha/linux-
  cve/drivers/base/power/runtime.c:2014) · [HDA chip initialization and
  stop](/home/sasha/linux-cve/sound/hda/core/controller.c:615)
- **2.4 Record:** The fix is contained and the ordering is correct for
  this driver. The explicit calls deliver both hardware transitions even
  when the PM core skips dispatch. The main regression consideration is
  that the same system-sleep callbacks also serve hibernation. The
  reported hardware test covers S3. [PM callback
  mappings](/home/sasha/linux-cve/include/linux/pm.h:314)

### Phase 3 — Git history

- **3.1 Record:** Blame traces both force-PM calls and the probe-time
  `azx_init_chip()` to `4b214c9bbe26b`, Daniel Dadap’s original ACPI HDA
  driver. Ancestry checks place it in v6.16-rc1 and v6.16, outside
  v6.15, and in the checked-out HEAD. Its first mainline release was
  v6.16.
- **3.2 Record:** There is no `Fixes:` target. Inspection of the blame-
  identified introduction independently confirmed the original sleep
  handlers and probe-only initialization.
- **3.3 Record:** The intervening file history changes the sleep-PM
  macro (`ebaa3bf415e7f`), makes match data static and const
  (`aca89f1be6bd3`), and moves the driver (`2d9223d2d64cb`). None
  supplies controller restoration on resume. The candidate is
  standalone.
- **3.4 Record:** The bounded HDA author history identified this patch
  as David Cemin’s contribution in the searched range. `MAINTAINERS`
  lists Jaroslav Kysela and Takashi Iwai for sound. Iwai signed off and
  committed the change. [Sound maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25610)
- **3.5 Record:** No prerequisite surfaced. The register mask, register-
  access macros, and stop, reset, and init helpers all exist locally.
  The subsequent upstream change to this file through the inspected
  `origin/master` only converts allocations in probe.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search returned a single standalone v1. The retrieved two-message
  thread contains the submission and Iwai’s reply accepting it for his
  `for-next` branch. The reply raises no objection, requests no
  revision, and makes no stable nomination. [Maintainer
  reply](https://lore.kernel.org/linux-sound/87jyopwrsw.wl-
  tiwai@suse.de/)
- **4.2 Record:** The submission went to Iwai, with Kysela, `linux-
  sound`, and `linux-tegra` copied. Iwai’s reply establishes maintainer
  involvement. Recipient status alone supplies no independent testing
  evidence. [Submission and recipients](https://lore.kernel.org/linux-
  sound/20260912182120.1156356-1-dcemin@nvidia.com/)
- **4.3 Record:** The linked submission is the firsthand bug report and
  test result. It documents one `NVDA2014` platform. The thread provides
  no affected-user count or independent hardware reproduction.
- **4.4 Record:** The revision and author/subject searches found the
  patch and its reply. There is no numbered series or companion patch
  identified by either source.
- **4.5 Record:** Stable-list-filtered searches found no matching
  discussion by exact subject or by `NVDA2014` plus `resume`. Some
  direct archive requests failed, so archive-wide absence is unverified.
  The verdict does not depend on nomination history.

### Phase 5 — Code semantics

- **5.1 Record:** The four affected functions are the two existing
  system-sleep handlers and the two new runtime handlers listed in 2.1.
- **5.2 Record:** The platform driver exposes the system handlers
  through `hda_acpi_pm`. Each system handler directly calls its
  corresponding new helper. `RUNTIME_PM_OPS` also exposes the helpers to
  runtime-PM dispatch. Probe work sets `chip->running` after successful
  card registration. [Driver registration and PM
  table](/home/sasha/linux-cve/sound/hda/controllers/acpi.c:295) ·
  [Probe work](/home/sasha/linux-cve/sound/hda/controllers/acpi.c:151)
- **5.3 Record:** The relevant callees are `azx_stop_chip()`,
  `azx_enter_link_reset()`, and `azx_init_chip(chip, 1)`. These reach
  shared HDA controller operations. By comparison,
  `snd_power_change_state()` updates the ALSA software state and wakes
  waiters. Calling it alone cannot restore codec I/O. [HDA controller
  wrappers](/home/sasha/linux-cve/sound/hda/common/controller.c:1020) ·
  [ALSA power-state helper](/home/sasha/linux-
  cve/include/sound/core.h:184)
- **5.4 Record:** A system suspend request reaches `pm_suspend()`,
  `suspend_devices_and_enter()`, and device-PM dispatch. The ACPI PM
  domain can forward suspend and resume through the generic driver
  callbacks. This places the failure on an ordinary system-sleep path.
  The direct `/sys/power/state` interface has mode `0644`, with root
  ownership by default. [Suspend entry](/home/sasha/linux-
  cve/kernel/power/main.c:799) · [Device suspend and
  resume](/home/sasha/linux-cve/kernel/power/suspend.c:508) · [ACPI
  forwarding](/home/sasha/linux-cve/drivers/acpi/device_pm.c:1192)
- **5.5 Record:** The local Tegra HDA driver uses the same wake-bit,
  stop, link-reset, and reinit sequence. Intel HDA also explicitly shuts
  down and restores the controller across system sleep. Tegra enables
  runtime PM in its probe path, a relevant difference when comparing its
  system-sleep wrappers. [Tegra callbacks](/home/sasha/linux-
  cve/sound/hda/controllers/tegra.c:157) · [Intel
  callbacks](/home/sasha/linux-cve/sound/hda/controllers/intel.c:1056)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** The bug is present in v7.3.6. Its driver calls
  `azx_init_chip()` during probe work. Its resume handler calls
  `pm_runtime_force_resume()` and then announces D0, with no controller-
  init call and no driver runtime-resume callback. [Local
  driver](/home/sasha/linux-cve/sound/hda/controllers/acpi.c:282)
- **6.2 Record:** The local file and the candidate’s parent have the
  identical Git blob `505cc97e0ee9a7dbf0452488dae3ceed2d5443d5`. `git
  apply --check --index` succeeded. The patched driver object also
  compiled against this checkout’s configured x86-64 headers. No
  backport adaptation is needed.
- **6.3 Record:** Inspection of the actual PM table and both sleep
  handlers, together with history searches across the current and
  previous filenames, found no equivalent local fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by affected scope. This is the ALSA HDA
  ACPI platform-controller driver. The patch changes neither shared HDA
  core code nor generic PM code.
- **7.2 Record:** The 20-entry controller-directory history shows active
  Intel, Tegra, and other controller work. The ACPI driver’s own history
  is sparse, and its original sleep behavior survived the directory
  move.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is hardware- and configuration-specific. The
  driver requires ACPI and `CONFIG_SND_HDA_ACPI`; its match table
  contains `NVDA2014` and `NVDA2015`. Hardware confirmation is for
  `NVDA2014`. The workspace’s x86-64 `.config` leaves this driver
  disabled, so the local build check explicitly compiled its object.
  [Kconfig](/home/sasha/linux-cve/sound/hda/controllers/Kconfig:48) ·
  [ACPI match table](/home/sasha/linux-
  cve/sound/hda/controllers/acpi.c:305)
- **8.2 Record:** The demonstrated trigger is S3 followed by wake with
  the controller running. It needs no reported race or exceptional error
  condition. Ordinary audio clients experience the outcome after the
  system wakes. The default sysfs permissions restrict who can directly
  request system sleep.
- **8.3 Record:** **HIGH functional severity on the tested platform.**
  Wake took 81.5 seconds and audio remained unusable until rebind. The
  author measured 3.6 seconds and immediate audio after the fix.
  [Hardware results](https://lore.kernel.org/linux-
  sound/20260912182120.1156356-1-dcemin@nvidia.com/)
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The fix restores a lost device function using existing HDA
  operations, and the local source is an exact match. The limits of the
  hardware evidence are `NVDA2015` and hibernation.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for inclusion is the measured device failure
  and recovery, the missing local resume operation, the matching HDA
  helper semantics, maintainer acceptance, clean application, and
  successful object build. Evidence tempering confidence is the single
  tested hardware ID and sleep mode. I did not independently run a
  hardware suspend cycle.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Stop clears `chip_init`,
  resume restores command I/O, and the author verified the result on
  hardware. |
  | Fixes a real user-visible bug | PASS | Audio remained dead after
  wake until driver rebind. |
  | Important issue | PASS | Loss of the sound device’s function and a
  measured 81.5-second resume. |
  | Small and contained | PASS | 41 additions in one driver, 73 lines
  for the standard diff including headers and context. |
  | No new feature or public API | PASS | Restores the existing system-
  sleep behavior using internal callbacks. |
  | Applies to this tree | PASS | Identical preimage, successful indexed
  apply check, successful object compilation. |

- **9.3 Record:** No exception is needed. This is an ordinary
  correctness fix for an existing driver.
- **9.4 Record:** The demonstrated recovery of audio after S3 justifies
  backporting the commit as written to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe HEAD`, the Makefile version, and the HEAD
SHA. Located the candidate by path-scoped subject search and read its
full message, authorship, and trailers. |
| 2 | Read the patch, `--numstat`, both sleep handlers, PM force-helper
predicates, and HDA stop/init implementations. Confirmed four hunks, 41
insertions, the `chip_init` guard, and restoration of command I/O and
interrupts. |
| 3 | Ran line-range blame, followed the rename, read the introducing
commit, and used `merge-base --is-ancestor` for the release boundary and
local HEAD. Checked path-limited file, function, and author history,
maintainer entries, and the later upstream file diff. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both messages from the
retrieved mbox. Direct web fetches were inaccessible, direct archive
GETs returned HTTP 403, and some broader queries returned 503. List-
filtered `liblore` searches returned no match; the exact-subject search
returned the submission and reply. |
| 5 | Used source searches and function-body inspection for driver
callers, PM registration and dispatch, ACPI forwarding, `WAKEEN`,
`chip->running`, ALSA state updates, sysfs permissions, and sibling HDA
drivers. Initial controller-header and PM-source path guesses missed;
the definitions were located in `sound/hda/common/` and
`drivers/base/power/common.c`. |
| 6 | Compared both blob IDs, inspected the local driver, searched both
filenames for related fixes, ran `git apply --check --index` and `git
diff --check`, and compiled the patched source as a temporary Kbuild
object. `file` confirmed x86-64, and `nm` confirmed all four PM
functions. The tracked driver remained clean. |
| 7 | Read the `SOUND` maintainer entry, controller Kconfig and
Makefile, and the last 20 path-limited controller commits. |
| 8 | Cross-checked the supported IDs, configuration, system-sleep entry
and permissions against the author’s test report. **Unverified:**
independent hardware reproduction, `NVDA2015` behavior, hibernation
behavior, and total affected users. |
| 9 | Read the checkout’s stable rules, verified the candidate is in the
inspected upstream history, measured the standard diff, and checked each
criterion against the findings above. |

**YES**

 sound/hda/controllers/acpi.c | 41 ++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/sound/hda/controllers/acpi.c b/sound/hda/controllers/acpi.c
index 505cc97e0ee9a..04b261dde22ea 100644
--- a/sound/hda/controllers/acpi.c
+++ b/sound/hda/controllers/acpi.c
@@ -266,6 +266,38 @@ static void hda_acpi_shutdown(struct platform_device *pdev)
 		azx_stop_chip(chip);
 }
 
+static int hda_acpi_runtime_suspend(struct device *dev)
+{
+	struct snd_card *card = dev_get_drvdata(dev);
+	struct azx *chip = card->private_data;
+
+	if (chip && chip->running) {
+		/* enable controller wake up event */
+		azx_writew(chip, WAKEEN, azx_readw(chip, WAKEEN) |
+			   STATESTS_INT_MASK);
+
+		azx_stop_chip(chip);
+		azx_enter_link_reset(chip);
+	}
+
+	return 0;
+}
+
+static int hda_acpi_runtime_resume(struct device *dev)
+{
+	struct snd_card *card = dev_get_drvdata(dev);
+	struct azx *chip = card->private_data;
+
+	if (chip && chip->running) {
+		azx_init_chip(chip, 1);
+		/* disable controller wake up event */
+		azx_writew(chip, WAKEEN, azx_readw(chip, WAKEEN) &
+			   ~STATESTS_INT_MASK);
+	}
+
+	return 0;
+}
+
 static int hda_acpi_suspend(struct device *dev)
 {
 	struct snd_card *card = dev_get_drvdata(dev);
@@ -274,6 +306,12 @@ static int hda_acpi_suspend(struct device *dev)
 	rc = pm_runtime_force_suspend(dev);
 	if (rc < 0)
 		return rc;
+	/*
+	 * Runtime PM is never enabled for this device, so the force_suspend
+	 * above does not reach the runtime callback; stop the controller
+	 * explicitly.
+	 */
+	hda_acpi_runtime_suspend(dev);
 	snd_power_change_state(card, SNDRV_CTL_POWER_D3hot);
 
 	return 0;
@@ -287,6 +325,8 @@ static int hda_acpi_resume(struct device *dev)
 	rc = pm_runtime_force_resume(dev);
 	if (rc < 0)
 		return rc;
+	/* See hda_acpi_suspend(): re-init the controller explicitly. */
+	hda_acpi_runtime_resume(dev);
 	snd_power_change_state(card, SNDRV_CTL_POWER_D0);
 
 	return 0;
@@ -294,6 +334,7 @@ static int hda_acpi_resume(struct device *dev)
 
 static const struct dev_pm_ops hda_acpi_pm = {
 	SYSTEM_SLEEP_PM_OPS(hda_acpi_suspend, hda_acpi_resume)
+	RUNTIME_PM_OPS(hda_acpi_runtime_suspend, hda_acpi_runtime_resume, NULL)
 };
 
 static const struct hda_data nvidia_hda_data = {
-- 
2.53.0

