Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875422;
	b=Kmqb24pbDbPRmwQIis2SDtE8W+Xq3aaTes1EpNw9iQr9D5wdupb9drU3QNjEpQRnGInd
	 UQr/2CbKqJ+y8EuS6n8xAt9ruuZ8oSBi/PiXeeoXoQivCQ/E/GXLnSYMn8SyO4BR/qdh4
	 98/YHojlD0GYiGpNrUvix90BX0VVnEuhiq3VOASepLcpshvLqyCwkU6RWIeE8TfymNER3
	 6ET1FUvc9VLpZ8WGDkhIdoGimJx8bwVbjJWQbUNdk809Rb3YUhKLjSe4kKqjS9n4X2hor
	 D+rw/JHeztLUMuCsagmyQtKpZipA6bPeJRB9dOl+lMmOgLfg07mzpmAw6WUTnYs6WIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=F38i6asvEhEYbdRWS/aMLDaU5nHy8wg0dX5kfqw0Gss=;
	b=BzBKVsESNk1WHIwv1G9vggbgX1mqumcg+q0LSbN3RHlphKsgim9sctEx3woSN22Q6Gs2
	 roDcSjMFMSgtlxHViAjrSyayFI0twB2NVpy2pUVKJYLAdHn8nj3q5yy0je8aSLpo1S088
	 1L9nukPm0I11KOPSui9cuB1K4Cf7dGJ4EKXy0Af8azi+EfwA5ow2NGx4gTZ23ccIYKqVF
	 5fOKjmro/mbE8Hvhj1oKAN5VDbPTPNaZPo9s+R6B25ExC4nWkRuKKX2tUYtSOfIWe6nmG
	 w+jBn0s9z24eybRM8E0hyuHsHDAhZUkiaH+edmACPfnEENXLzqswRsHQo7KVvkWD+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaGmBRrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0649606BA77;
	Mon, 21 Dec 2026 17:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaGmBRrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B602F1F000D9;
	Mon, 21 Dec 2026 17:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875421;
	bh=F38i6asvEhEYbdRWS/aMLDaU5nHy8wg0dX5kfqw0Gss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WaGmBRrWkpkNZhLMOzAdaqcNpDDpzN+YP/GeTeOgSf7HqGYyUMpmva9A0FQyDnlWZ
	 iUF8yKCiE2BFIv1dDN4ayO09T5QwTHqbLvaL0pE2UMOOxIdpCjp60niW8aBWJizATn
	 nlJuE1sfjQGE7IiL26wj7dAx6r6XLw+CQgvtjn2FY9KMYLP7mUvQD69lKVswX6bssz
	 jJZLNaY1Tf5fgm1Ucky44lAxX042KHlojxtRKCZ+IJDgYURTFmP0xAabbO7w3JUlRs
	 FxT45LYbZCVELEJ04U0XRY/HhIZZtlwQ17nRG3+8vnfxoekRwNjWKDaEHe33hDeumn
	 zYsE3RNZHv38w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Navon John Lukose <navonjohnlukose@gmail.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: ideapad-laptop: Add Yoga Pro 7 14IAH10 Mode key
Date: Mon, 21 Dec 2026 12:08:46 -0500
Message-ID: <20261221171316.1184659-1211-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Navon John Lukose <navonjohnlukose@gmail.com>

[ Upstream commit 995b085f0e287fcab7075d635580dcf436cc8bab ]

The F9 "Mode" key emits WMI fn-key event 0x46, which the keymap does not
cover, so it reaches userspace as KEY_UNKNOWN and cannot be remapped from
there. Under Windows it opens a performance profile chooser. The Fn+Q
button already cycles platform_profile through
ideapad_check_special_buttons(), so map 0x46 to KEY_PROG4 as a
user-assignable key rather than cycling the profile a second way.

Signed-off-by: Navon John Lukose <navonjohnlukose@gmail.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Link: https://patch.msgid.link/20260914134216.1295740-1-navonjohnlukose@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `995b085f0e287` to the checked-out Linux `v7.3.6` tree.** The
Yoga Pro 7 14IAH10’s F9 Mode key produces a firmware event the driver
already receives. The missing keymap entry makes Linux report
`KEY_UNKNOWN` and reject attempts to remap that scancode. I verified
both behaviors against the local code. With the candidate applied to an
isolated copy, the same test produced a `KEY_PROG4` press and release
and successfully remapped the key. The patch applies cleanly. [Hardware
measurements and patch](https://lore.kernel.org/all/20260914134216.12957
40-1-navonjohnlukose@gmail.com/)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `platform/x86`, driver `ideapad-laptop`,
  verb `Add`. The stated intent is to make the existing F9 Mode key
  assignable on the Yoga Pro 7 14IAH10.
- **1.2 Record:** The commit has five trailers, in order: `Signed-off-
  by: Navon John Lukose <navonjohnlukose@gmail.com>`, `Reviewed-by: Hans
  de Goede <johannes.goede@oss.qualcomm.com>`, `Link:` to the v2
  submission, `Reviewed-by: Ilpo Järvinen
  <ilpo.jarvinen@linux.intel.com>`, and `Signed-off-by: Ilpo Järvinen
  <ilpo.jarvinen@linux.intel.com>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailers. [Linked v2 submissio
  n](https://patch.msgid.link/20260914134216.1295740-1-
  navonjohnlukose@gmail.com)
- **1.3 Record:** The author reports that F9 emits WMI event `0x46` and
  opens a profile chooser under Windows. Linux lacks the mapping. Fn+Q
  already cycles profiles through a separate path. The message specifies
  the laptop model but gives no affected kernel version or crash report.
- **1.4 Record:** The subject describes an addition, but the body
  identifies a concrete failure: an ordinary keypress reaches the input
  subsystem, yet the standard keymap interface cannot assign it a usable
  keycode.

## Phase 2 — Diff

- **2.1 Record:** One file, one hunk, **2 insertions, 0 deletions**. The
  additions are a comment and one `KE_KEY` initializer in
  `ideapad_keymap[]`. No function changes. [Local keymap](
  /home/sasha/linux-cve/drivers/platform/x86/lenovo/ideapad-
  laptop.c:1317)
- **2.2 Record:** Before the change, the normal F9 input path looks up
  `0x146` (`0x46 | IDEAPAD_WMI_KEY`), misses, and emits `KEY_UNKNOWN`.
  Afterward, that lookup finds `KEY_PROG4` and emits its press and
  release. The new entry also gives the remapping code a scancode it can
  update. [Sparse-keymap reporting](/home/sasha/linux-
  cve/drivers/input/sparse-keymap.c:273) ·
  [Remapping](/home/sasha/linux-cve/drivers/input/sparse-keymap.c:133)
- **2.3 Record:** This is a hardware input mapping omission. The driver
  already decodes the firmware event, and the input subsystem already
  defines and handles `KEY_PROG4`. [WMI dispatch](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/ideapad-laptop.c:2300) · [Input
  keycode definition](/home/sasha/linux-cve/include/uapi/linux/input-
  event-codes.h:281)
- **2.4 Record:** The fix is surgical. The main scope consideration is
  that the table is shared: any machine using this driver’s WMI fn-key
  path and emitting `0x46` gets the mapping. The patch adds no model
  check, profile operation, locking, or error path.

## Phase 3 — Git history

- **3.1 Record:** Blame traces the WMI scancode dispatch to
  `f32e02417614`, present by `v6.2-rc1`, and the neighboring `0x44`,
  `0x45`, and `0x3d` mappings to `02c6e43397c39`. Both commits are
  ancestors of local `HEAD`. This dates the event path. The first kernel
  used on hardware emitting `0x46` is unverified.
- **3.2 Record:** No `Fixes:` target exists to follow. The evidence
  establishes a missing mapping, with no identified commit that removed
  it.
- **3.3 Record:** Local file history includes a screenshot-key
  reassignment, driver unregistration fix, and ACPI serialization
  change. A nearby upstream patch, `ccc8c8481c1fc`, maps Smart Connect
  scancode `0x48`. Its diff is independent of F9.
- **3.4 Record:** The path-limited author search found this candidate as
  Navon John Lukose’s only matching `drivers/platform/x86` commit on
  `origin/master`, and none on local `HEAD`. `MAINTAINERS` lists Ike
  Panhc for this driver and both reviewers, Hans de Goede and Ilpo
  Järvinen, for x86 platform drivers. [Driver
  maintainership](/home/sasha/linux-cve/MAINTAINERS:12571) · [Subsystem
  maintainership](/home/sasha/linux-cve/MAINTAINERS:29629)
- **3.5 Record:** The local tree supplies the WMI dispatch, scancode
  namespace, sparse-keymap support, and keycode. The candidate is
  standalone.

## Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to v2 and found
  two revisions. On v1, Hans asked whether F9 should cycle profiles and
  whether another key already did so. The author measured the two keys
  separately and clarified the rationale in v2. Hans reviewed v2. Mark
  Pearson preferred allowing either key to cycle profiles and suggested
  `KEY_PERFORMANCE` as another possibility. His concern was the default
  action. The retrieved threads contain no formal NAK or stable
  nomination. [v1 review](https://lore.kernel.org/all/2eab84cb-6d2f-
  4ec3-9869-e2aa9c1d75da@kernel.org/) · [Hans’s v2
  review](https://lore.kernel.org/all/33b9e7fb-
  be66-4680-b0c0-8c3f6cfa2671@kernel.org/) · [Mark’s reply](https://lore
  .kernel.org/all/3c345c9f-ca1b-4f77-9641-
  cb026704c6c1@app.fastmail.com/)
- **4.2 Record:** `b4 dig -w` identified the author, Ike Panhc, Hans de
  Goede, Ilpo Järvinen, Mark Pearson, Derek John Clark, `platform-
  driver-x86`, and `linux-kernel` as original participants or
  recipients. The driver and subsystem maintainers were included.
- **4.3 Record:** The author tested a **Yoga Pro 7 14IAH10, machine type
  83KF, BIOS QGCN35WW**, using dynamic debug and a probe on
  `platform_profile_cycle()`. Two F9 presses produced two `0x46` events
  and no profile change. Two Fn+Q presses produced two profile-cycle
  calls from the ACPI path and no WMI fn-key event. This establishes one
  observed machine. [Author’s measurements](https://lore.kernel.org/all/
  20260914134216.1295740-1-navonjohnlukose@gmail.com/)
- **4.4 Record:** v1 and v2 are revisions of one patch. The review
  record identifies it as `1/1`. No companion patch is needed.
- **4.5 Record:** Focused stable-archive searches for `14IAH10` with
  `Mode` in the subject, and for `14IAH10` with `KEY_PROG4` in the
  message, returned zero results. I found no stable-specific technical
  objection or nomination. [Stable archive
  search](https://lore.kernel.org/stable/?q=s%3A14IAH10+AND+s%3AMode)

## Phase 5 — Code semantics

- **5.1 Record:** The only modified symbol is the data table
  `ideapad_keymap[]`.
- **5.2 Record:** During platform probe, `ideapad_acpi_add()` calls
  `ideapad_input_init()`, which installs the table with
  `sparse_keymap_setup()` and registers the “Ideapad extra buttons”
  input device. [Probe call](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/ideapad-laptop.c:2405) · [Input
  setup](/home/sasha/linux-cve/drivers/platform/x86/lenovo/ideapad-
  laptop.c:1375)
- **5.3 Record:** At runtime, `ideapad_input_report()` calls
  `sparse_keymap_report_event()` with autorelease enabled. Separately,
  `sparse_keymap_setkeycode()` requires an existing `KE_KEY` entry and
  returns `-EINVAL` when lookup fails. This explains why the missing row
  affects both reporting and remapping. [Driver
  reporting](/home/sasha/linux-cve/drivers/platform/x86/lenovo/ideapad-
  laptop.c:1419) · [Sparse-keymap setter](/home/sasha/linux-
  cve/drivers/input/sparse-keymap.c:133)
- **5.4 Record:** A physical F9 press reaches the WMI notification
  callback, which passes the tagged scancode to the input device. The
  separate Fn+Q path observed on this model is consistent with
  `ideapad_acpi_notify()` calling `ideapad_check_special_buttons()`,
  which can call `platform_profile_cycle()`. [WMI
  callback](/home/sasha/linux-cve/drivers/platform/x86/lenovo/ideapad-
  laptop.c:2275) · [ACPI dispatch](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/ideapad-laptop.c:1976) · [Special-
  button handler](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/ideapad-laptop.c:1439)
- **5.5 Record:** The same table maps WMI `0x44` to `KEY_PROG1`, `0x45`
  to `KEY_PROG3`, and `0x3d` to `KEY_PROG4` when that event reaches
  input reporting. The WMI profile-cycle branch specifically checks
  `0x3d` and `priv->dytc`. [Neighboring mappings](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/ideapad-laptop.c:1361) · [Profile-
  cycle condition](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/ideapad-laptop.c:2309)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The Makefile independently reports `7.3.6`. This
  checkout contains the affected driver and WMI input path and lacks a
  `0x46` entry. [Kernel version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check --verbose` passed for both the
  upstream diff and the expanded 20-line context supplied in the
  question. Both matched with a four-line offset. No edit or
  prerequisite is needed.
- **6.3 Record:** Local source, path-limited history, and the baseline
  behavioral test agree: local `HEAD` reports `KEY_UNKNOWN` for `0x146`
  and rejects its remapping with `-EINVAL`. There is no equivalent fix
  on this path.

## Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** under the requested classification. The
  affected code is the Lenovo IdeaPad x86 platform driver’s hotkey
  table. [Driver configuration](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/Kconfig:6)
- **7.2 Record:** The subsystem is active. The 20-entry local Lenovo
  history includes recent ACPI, notifier, input, and device-specific
  fixes. The relevant keymap and dispatch behavior were checked
  directly.

## Phase 8 — Impact and risk

- **8.1 Record:** The verified population is users of the reported Yoga
  model with `CONFIG_IDEAPAD_LAPTOP` and the ACPI WMI path enabled.
  Behavior on other models emitting the same code is unverified.
  [Kconfig](/home/sasha/linux-cve/drivers/platform/x86/lenovo/Kconfig:6)
  · [WMI configuration guard](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/ideapad-laptop.c:2248)
- **8.2 Record:** The trigger is pressing the physical Mode key. An
  ordinary laptop user can trigger it during normal use. The author
  observed the same result on both presses.
- **8.3 Record:** **LOW system severity.** The user loses normal use and
  remapping of one dedicated key. The observed failure is an input-
  function loss. There is no crash, data loss, or security impact in the
  report.
- **8.4 Record:** The benefit is concrete for affected users and the
  regression risk is low. In an isolated test using the local sparse-
  keymap routines, the patched table emitted `KEY_PROG4`, accepted
  reassignment to `KEY_F20`, and then emitted `KEY_F20`. Control
  scancodes `0x3d`, `0x45`, and `0x47` retained their expected reporting
  behavior.

## Phase 9 — Synthesis

- **9.1 Record:** Supporting evidence includes measured hardware events,
  a reproduced local remapping failure, a successful before-and-after
  test, two maintainer reviews, and clean applicability. The
  considerations against are the limited affected population, the shared
  keymap, and the reviewer preference for a different default action.
  The outstanding uncertainty is behavior on other hardware using
  `0x46`. I did not boot a patched kernel on the laptop.
- **9.2 Record:** The local stable rules explicitly recognize hardware
  quirks and fixes for real problems that bother users. The candidate
  also exists in mainline, as verified against `origin/master`. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Hardware measurements
establish the scancode. The isolated local test verifies reporting and
remapping before and after the patch. |
| 2. Fixes a real user-visible bug | PASS | The physical key produces
`KEY_UNKNOWN`; its scancode cannot be assigned through the driver’s
keymap. |
| 3. Important enough for stable | PASS | A dedicated hardware control
is unusable through normal key mapping. This qualifies under the
hardware-fix criterion despite low system severity. |
| 4. Small and contained | PASS | One table entry and one comment,
`+2/−0`. |
| 5. No new feature or API | PASS | Uses the existing driver, input
interface, and `KEY_PROG4` definition. |
| 6. Applies to this tree | PASS | Both patch-context checks passed on
`v7.3.6`. |

- **9.3 Record:** The applicable exception is a **hardware-specific
  keymap correction in an existing driver**.
- **9.4 Record:** The tested mapping restores an assignable hardware key
  with a two-line backport and preserves the measured Fn+Q behavior.

## Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the exact subject with a path-limited `origin/master`
search. `git show --format=fuller` verified the commit identity, body,
author, committer, and five trailers. |
| 2 | `git show --numstat --patch` verified one table hunk and `+2/−0`.
`git diff --check` passed. Read the local keycode definitions and input
implementation. |
| 3 | Ran bounded `git blame`, path-limited file, author, and symbol
history, inspected the neighboring commits, checked release ancestry
with `git merge-base --is-ancestor`, and read both relevant
`MAINTAINERS` entries. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Retrieved all three v1 messages
and all four v2 messages with `b4 mbox`. Searched lore with `lei`.
Direct web fetches failed, and the initial `lei` attempt hit `/tmp`
inode exhaustion. The archive queries succeeded on retry using workspace
temporary storage. |
| 5 | Semcode was unavailable. Source searches and reads verified probe
registration, WMI notification, ACPI special-button handling, sparse-
keymap lookup and reporting, and the evdev keycode-setter path. |
| 6 | Checked `HEAD`, `git describe`, Makefile version, driver contents,
file history, and both `git apply --check` variants. The final scoped
status check showed no review artifacts or driver edits. Initial sandbox
startup failed because `/tmp` had no free inodes; the repository checks
succeeded on retry. |
| 7 | Read the driver Kconfig, Makefile, and the 20 most recent local
Lenovo-subsystem history entries. |
| 8 | Compiled and ran the local reporting and remapping routines with a
captured input-event sink, first against `HEAD`, then against a patched
copy. The first test attempt stopped at source extraction. The corrected
test passed for both versions, including press, release, reassignment,
and control scancodes. |
| 9 | Read the checkout’s stable rules, confirmed mainline ancestry, and
weighed the reproduced functional benefit against the shared mapping and
the documented default-action disagreement. **Unverified:** a patched-
kernel hardware boot, other models’ use of `0x46`, and the first
affected hardware/kernel combination. |

**YES**

 drivers/platform/x86/lenovo/ideapad-laptop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 1335f4e488702..63186d655b34f 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1364,6 +1364,8 @@ static const struct key_entry ideapad_keymap[] = {
 	{ KE_KEY,	0x45 | IDEAPAD_WMI_KEY, { KEY_PROG3 } },
 	/* Performance toggle also Fn+Q, handled inside ideapad_wmi_notify() */
 	{ KE_KEY,	0x3d | IDEAPAD_WMI_KEY, { KEY_PROG4 } },
+	/* Mode, opens a profile chooser; the Fn+Q button cycles the profile */
+	{ KE_KEY,	0x46 | IDEAPAD_WMI_KEY, { KEY_PROG4 } },
 	/* shift + prtsc */
 	{ KE_KEY,   0x2d | IDEAPAD_WMI_KEY, { KEY_SELECTIVE_SCREENSHOT } },
 	{ KE_KEY,   0x29 | IDEAPAD_WMI_KEY, { KEY_TOUCHPAD_TOGGLE } },
-- 
2.53.0

