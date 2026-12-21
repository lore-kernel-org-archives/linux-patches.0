Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874175;
	b=RXMqBcFNQeGZZWhzVXg/zhFqxOVw6RYqhxps7EQv+/S1q/+ZLIq1JqBM6ZYoVKxk27Ql
	 z+PFJCCgJYt8o7StMjSfR7/3X2keecuhxKK/3eQOgLKfa9RWicoR9jVtezvzyu/ita2YN
	 AvJcUBsh1ykUq3V7fPgbc/mQzSdS2A32fguFNgNuxG3nxXAwEj9VSVH3mH4rihM45YXoO
	 xCSlPSJBc8fGkcODqnUhVlOmInvXDu5OmK6N7xzPHXQ932iOqOyhDGf2PtMaQ0GF9/ovL
	 G8EDj5kVPG76aphyAI3M3nA2d6RlurDwNRApJe0W9Ivl8ATY2T080aN/Aei0fZ1a4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=tKKFn21k1R9kPg8BP0epKFsA0sBesU3A44vC4N7NcdM=;
	b=msQLWIwNETtshGU+lPrtLCKV+U1vVRrzF0CYjyQxZyEMnGaB1LBdlB5UShpG4vSNio5W
	 caCjguzsAjTLfmJK94xMwFttj56PqLKy4GizpdleKnLgA7AoDPDF1OBW4uAnG36uWkexm
	 zbmB2b8ZaIvKMvPhmIitYj9K63FKc3Ke9V4DDhF5oUfIEvkD+t1YhvKPufI5vzh0Mt950
	 30bWVuljMqtZNi9uOvcCajH0PDcsVstvqssIkIWZRiM4vOyxzQwWaenneIniNi6WiJz2K
	 CcUEKv1UsKvnB2dZDqmJJ9f/KDuc5tbyNFgCqdgdPAtCriSst9cN9kxZ7/dUk5oTgRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h407QMNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10006093171;
	Mon, 21 Dec 2026 17:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h407QMNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2C01F000D9;
	Mon, 21 Dec 2026 17:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874175;
	bh=tKKFn21k1R9kPg8BP0epKFsA0sBesU3A44vC4N7NcdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h407QMNtDIyTTvhOg9KEZB0tDarbgtVDPrSwjzRqKG2EMojlTYTu7M2DxrJPNCnb7
	 PBe0Oo9c1UV1gqKWAD8F05fsn7T2J7W4XDiHHMU/orFCvDPcJKLqdUza0RD0FRhQU5
	 xC0BuLXFYw9HBo/SwwFU6yBdSr7URYSJoiLD2Ftr6vauSzdYwIZlxNW3JCGxF6dssh
	 a/KmCFHlkTvMDe3u8fJRD980Re4RMP4v7V+SEXh4IeudHvS/1Hhjn0w0Beil5eyKGh
	 sgdYip/E/q1Igy/HrmOZkqOxzpstlbvI9exusi5GLMtovWtUTjp0tqI3RrsoCxM5kE
	 5WU33APv8Webw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefanghetu9@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pierre-louis.bossart@linux.intel.com,
	lgirdwood@gmail.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	daniel.baluta@nxp.com,
	perex@perex.cz,
	tiwai@suse.com,
	shawnguo@kernel.org,
	sound-open-firmware@alsa-project.org,
	alsa-devel@alsa-project.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: SOF: imx8: check imx_sc_pm_cpu_start() return value
Date: Mon, 21 Dec 2026 11:57:15 -0500
Message-ID: <20261221171316.1184659-520-sashal@kernel.org>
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

From: Ștefan Ghețu <stefanghetu9@gmail.com>

[ Upstream commit 88be49b2f8482a438068243e36b50debc56c4d4a ]

imx8_run(), imx8x_run() and imx8_shutdown() check the return value of
every imx_sc_misc_set_control() call but ignore the one from
imx_sc_pm_cpu_start(), which propagates errors from imx_scu_call_rpc()
and can fail with -ETIMEDOUT, -EINVAL or -EPERM.

Reporting success after a failed start leaves the caller loading
firmware onto a core that is not running, and a failed shutdown is
similarly hidden from imx_chip_core_shutdown() callers, which do act on
the return value.

Propagate the error, matching imx95_core_shutdown() in imx9.c.

Signed-off-by: Ștefan Ghețu <stefanghetu9@gmail.com>
Link: https://patch.msgid.link/20260902175517.209406-1-stefanghetu9@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The ignored `imx_sc_pm_cpu_start()` result is a real bug in this 7.3.6
tree. On i.MX8 and i.MX8X, a failed DSP stall is reported as success, so
suspend continues and the stall that protects the firmware image is
skipped.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ASoC: SOF: imx8] [check] [propagate
`imx_sc_pm_cpu_start()` failures from `imx8_run()`, `imx8x_run()`, and
`imx8_shutdown()`].

**Step 1.2.** Record: Tags present are `Signed-off-by: Ștefan Ghețu
<stefanghetu9@gmail.com>`, `Link: https://patch.msgid.link/2026090217551
7.209406-1-stefanghetu9@gmail.com`, and `Signed-off-by: Mark Brown
<broonie@kernel.org>`. There is no `Fixes:`, `Reported-by:`, `Tested-
by:`, `Reviewed-by:`, `Acked-by:`, or `Cc: stable`. Upstream object
`88be49b2f848` matches that message. Absence of a stable tag is expected
for this review.

**Step 1.3.** Record: The three helpers already check every
`imx_sc_misc_set_control()` call and ignore `imx_sc_pm_cpu_start()`,
which returns errors from `imx_scu_call_rpc()`. The stated failures are
`-ETIMEDOUT`, `-EINVAL`, and `-EPERM`. A failed start is reported as
success; a failed shutdown is hidden from `imx_chip_core_shutdown()`
callers that already use the return value. The patch propagates the
error, as `imx95_core_shutdown()` does. No stack trace, reproducer, or
version range is given.

The `-EPERM` claim does not match this tree. `imx_sc_to_linux_errno()`
maps `IMX_SC_ERR_NOACCESS` and `IMX_SC_ERR_LOCKED` to `-EACCES`.
Verified failures are `-ETIMEDOUT` (RPC wait), `-EINVAL` (bad arguments
or SCU version/config/parm), and the rest of that map (`-EACCES`,
`-EIO`, `-EBUSY`, and others).

The “loading firmware onto a core that is not running” sentence does not
match this tree’s order. `sof_probe_continue()` and
`snd_sof_boot_dsp_firmware()` call `snd_sof_load_firmware()` before
`snd_sof_run_firmware()`.

**Step 1.4.** Record: This is an explicit error-propagation fix, not a
cleanup disguised as one.

## Phase 2: Diff analysis

**Step 2.1.** Record: `sound/soc/sof/imx/imx8.c`, +19/−6. Functions
modified: `imx8_shutdown()`, `imx8x_run()`, `imx8_run()`. Single-file,
three identical checks. `imx8m_run()` and `imx8ulp_run()` are untouched;
they do not call this API.

**Step 2.2.** Record:
- `imx8_shutdown()`: called `imx_sc_pm_cpu_start(..., false, ...)` and
  always returned 0. Now returns the negative error after
  `dev_err("Error stalling DSP core %d")`.
- `imx8x_run()` and `imx8_run()`: same change on the `enable=true` call,
  message `"Error starting DSP %d"`. Success still returns 0.

**Step 2.3.** Record: [logic / ignored-error] The SCU start/stall result
was discarded. Callers that already branch on `< 0` never saw a stall or
start failure. The new checks match the `imx_sc_misc_set_control()`
checks in the same functions. `imx_sc_pm_cpu_start()` returns
`imx_scu_call_rpc()`, which returns 0 or a negative errno, so `ret < 0`
is the right test.

**Step 2.4.** Record: Obviously correct and limited to the failure path.
No new lock, API, or structure change. Regression risk is low: the
success path is unchanged; system suspend now fails instead of
continuing after a failed stall.

## Phase 3: Git history

**Step 3.1.** Record: `imx8_run()` / `imx8x_run()` ignoring the return
value come from `acfa52027bb64b` (2020-02-11, i.MX8QM ops) and
`202acc565a1f05` (2019-08-22, original i.MX8 SOF support), with the call
updated by `645753d01356f` (2025-02-07, common chip interface).
`imx8_shutdown()` was added by `b081d8564e4a3` (2025-06-16) and has
ignored the return since then. That shutdown commit is in this tree. Its
message says an unstalled i.MX8QM/QXP DSP can modify the firmware image
while it is being loaded, and the stall during suspend exists to prevent
that.

**Step 3.2.** Record: No `Fixes:` tag. The ignored start return dates to
the original driver; the ignored stall return dates to `b081d8564e4a3`,
which is an ancestor of HEAD.

**Step 3.3.** Record: Recent `imx8.c` history in this tree includes the
shutdown op, reset-controller conversion, and the imx8/imx8m/imx8ulp
merge. Not a numbered series. Upstream commit `a95505795efe9` (“remove
unused regmap field from imx8m_chip_data”) sits before `88be49b2f848`
and is not in HEAD. `git diff HEAD 88be49b2f848^ --
sound/soc/sof/imx/imx8.c` is only that unused `struct regmap *regmap`
line. The field has no readers in this file. It is not a functional
prerequisite.

**Step 3.4.** Record: Ștefan Ghețu is a SOF i.MX contributor. This tree
already contains his later fix `7e79f0a2da50e` (“Prevent stack OOB read
in DSP panic dump”). Daniel Baluta is the NXP SOF maintainer and was on
the original recipients; he did not send a public reply on this patch.
Mark Brown, the ASoC maintainer, applied it.

**Step 3.5.** Record: No dependency on another functional commit. `git
apply --check` of `88be49b2f848` against this tree succeeded (three
hunks, offset 1). Standalone.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c 88be49b2f848` found one revision, v1,
at
https://patch.msgid.link/20260902175517.209406-1-stefanghetu9@gmail.com
(2026-09-02). The thread has two messages: the patch, and Mark Brown
applying it to `broonie/sound.git for-7.4` as `88be49b2f848`
(2026-09-07). No NAK, no change request, no stable nomination.
lore.kernel.org itself returned 403 to direct fetch; the mbox from `b4
dig -m` is the discussion.

**Step 4.2.** Record: Original recipients include the SOF maintainers
(Liam Girdwood, Peter Ujfalusi, Bard Liao, Daniel Baluta), reviewers Kai
Vehmanen and Pierre-Louis Bossart, Mark Brown, and the `sound-open-
firmware`, `linux-sound`, and `linux-kernel` lists.

**Step 4.3.** Record: No `Reported-by` and no bug-tracker link. This was
found by reading the driver, not from a user or syzbot report.

**Step 4.4.** Record: Single patch, not part of a multi-patch functional
series. The regmap-field removal is a separate cleanup and is not
required here.

**Step 4.5.** Record: No stable-list discussion found. The maintainer
queued it for 7.4 rather than a 7.3 fix branch. `git merge-base --is-
ancestor 88be49b2f848 HEAD` is false, so 7.3.6 does not contain it.

## Phase 5: Call chain

**Step 5.1.** Record: `imx8_shutdown`, `imx8_run`, `imx8x_run`.

**Step 5.2.** Record:
- `imx8_chip_ops` uses `imx8_run` / `imx8_shutdown`. `imx8x_chip_ops`
  uses `imx8x_run` / `imx8_shutdown`. i.MX8M and i.MX8ULP use other ops.
- `imx_chip_core_kick()` is `sof_imx_ops.run`, invoked by
  `snd_sof_dsp_run()` from `snd_sof_run_firmware()`. That runs from
  `sof_probe_continue()` and from `snd_sof_boot_dsp_firmware()` on
  resume.
- `imx_chip_core_shutdown()` is called from `imx_common_suspend()`
  (system and runtime suspend) and from `imx_remove()`.

**Step 5.3.** Record: Both paths call `imx_sc_pm_cpu_start()` →
`imx_scu_call_rpc()` (mailbox RPC, completion timeout). The run helpers
also call `imx_sc_misc_set_control()` first and already abort on those
errors.

**Step 5.4.** Record: Reachable on DSP probe/boot and on suspend/remove
for `fsl,imx8qm-dsp` and `fsl,imx8qxp-dsp`. Not a direct unprivileged
syscall. If the SCU call fails, every boot or suspend of that DSP hits
it. `snd_sof_run_firmware()` treats `run()` `< 0` as immediate failure.
A return of 0 is treated as success and then waits `sdev->boot_timeout`
(`TIMEOUT_DEFAULT_BOOT_MS` is 2000) before returning `-EIO`. A failed
start is therefore a false success followed by a boot timeout, not a
completed boot. A failed shutdown returned as 0 makes
`imx_common_suspend()` free the MU channels and disable clocks, and
`imx_suspend()` does not abort. That skips the stall `b081d8564e4a3`
added so the DSP cannot modify the image during the next load.

**Step 5.5.** Record: `drivers/remoteproc/imx_dsp_rproc.c` already
returns `imx_sc_pm_cpu_start()` from both start and stop.
`imx95_core_shutdown()` returns its SCMI result directly. The SOF
i.MX8/i.MX8X helpers are the inconsistent callers.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`; Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. The three call sites
still ignore the return value (`sound/soc/sof/imx/imx8.c` lines 50–53,
92–95, 109–112). The bug is in this tree. The start-path half has been
there since 2019/2020; the shutdown half since June 2025.

**Step 6.2.** Record: Clean apply. `git apply --check` of `88be49b2f848`
succeeded with a one-line offset. The only nearby upstream delta is the
unused `regmap` member, and the hunks do not depend on deleting it.

**Step 6.3.** Record: `git log --grep='imx_sc_pm_cpu_start' --
sound/soc/sof/imx/` is empty. No other fix for this bug is in this tree.

## Phase 7: Subsystem

**Step 7.1.** Record: [ASoC SOF, i.MX8/i.MX8X DSP] [PERIPHERAL]. It
matters for those SoCs’ audio DSP, not for every kernel user. i.MX8M and
i.MX8ULP are unaffected.

**Step 7.2.** Record: `sound/soc/sof/imx/` is active (common-ops merge,
shutdown op, reset-controller conversion, panic-dump fix through 2026).
The buggy calls are old relative to 7.3 and are not code that appeared
after this branch.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific. Boards using the i.MX8QM/QXP
SOF DSP (`fsl,imx8qm-dsp`, `fsl,imx8qxp-dsp`).

**Step 8.2.** Record: Trigger is `imx_sc_pm_cpu_start()` failing: SCU
timeout, bad parameter, no access, no power, and the other
`imx_scu_call_rpc()` errors. That is the error path, not every boot. It
runs on DSP boot and on suspend/remove. A user who can suspend the
system can hit the stall path; a failed RPC at probe needs no extra
privilege.

**Step 8.3.** Record: [wrong DSP power state treated as success] [HIGH].
System suspend proceeds, clocks are gated, and IPC channels are freed
after a stall that did not happen. The in-tree reason for that stall is
to stop the DSP changing the firmware image during the following load. A
failed start becomes a 2-second boot timeout and `-EIO` instead of the
real errno. This is not, by itself, a host oops or a privilege
escalation.

**Step 8.4.** Record: Benefit is high for i.MX8/8X SOF users on the
suspend/boot failure path, and none elsewhere. Risk is very low: about
13 lines, failure path only, same pattern as the checks already in these
functions, applies cleanly. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: the bug is present and longstanding; callers of
shutdown already abort on error, so dropping the stall error defeats
them; the stall exists to protect the firmware image; the fix is tiny,
obvious, and applies cleanly; the ASoC maintainer applied it; sibling
drivers already propagate this return value.

Against: no user or syzbot report; the start-path wording in the commit
message does not match load-then-run order; `-EPERM` is not what this
tree returns; runtime suspend in `imx_runtime_suspend()` still logs a
shutdown error and returns the power-state result, so only system
suspend newly aborts; the failure is conditional on an SCU error.

Unresolved: no public test report beyond the maintainer applying the
patch. Direct lore fetch was 403; the thread contents come from `b4`.

**Step 9.2.**
1. Obviously correct and tested? PASS. The checks match the adjacent
   code and the function’s documented negative errnos. Mark Brown
   applied it. There is no separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Failed DSP start/stall on
   i.MX8 and i.MX8X is reported as success.
3. Important issue? PASS. A hidden stall failure lets suspend tear down
   around a DSP that is still allowed to run, which is the firmware-
   image corruption case `b081d8564e4a3` describes. Severity is high for
   that path, not a universal crash.
4. Small and contained? PASS. One file, +19/−6.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. `git apply --check` of `88be49b2f848`
   succeeded on v7.3.6.

**Step 9.3.** Record: No device-ID, quirk, DT, build, or documentation
exception. It qualifies as a bug fix.

**Step 9.4.** Backport it to this 7.3.6 tree. The success path does not
change. On SCU failure, DSP start fails immediately with the real errno,
and system suspend stops instead of continuing after a stall that did
not occur.

Verification:
- [Phase 1] Parsed `88be49b2f848`: SOB Ștefan Ghețu and Mark Brown,
  msgid link; no Fixes/Reported-by/Cc stable.
- [Phase 1] `imx_sc_to_linux_errno()` in `drivers/firmware/imx/imx-
  scu.c` maps permission errors to `-EACCES`, not `-EPERM`; timeout is
  `-ETIMEDOUT` at line 244.
- [Phase 2] Diff is three `ret < 0` returns in `imx8_shutdown`,
  `imx8x_run`, `imx8_run` only.
- [Phase 3] `git blame`: run-path ignore from 2019/2020
  (`202acc565a1f05`, `acfa52027bb64b`); shutdown from `b081d8564e4a3`
  (2025-06-16), whose message describes firmware-image modification if
  the DSP is not stalled.
- [Phase 3] `git diff HEAD 88be49b2f848^ -- sound/soc/sof/imx/imx8.c` is
  only the unused `regmap` field. `a95505795efe9` is not in HEAD and is
  not required.
- [Phase 4] `b4 dig -c 88be49b2f848`: v1 only, https://patch.msgid.link/
  20260902175517.209406-1-stefanghetu9@gmail.com
- [Phase 4] `b4 dig -w`: SOF and ASoC maintainers, including Daniel
  Baluta and Mark Brown, were addressed.
- [Phase 4] Thread mbox: author plus Mark Brown “Applied to … for-7.4”.
  No NAK and no stable nomination.
- [Phase 5] `imx_chip_core_shutdown()` callers: `imx_common_suspend()`
  (returns before clock gating on error) and `imx_remove()`.
  `imx_suspend()` returns that error. `.run` goes through
  `snd_sof_dsp_run()`; `ret >= 0` waits `boot_timeout` (default 2000
  ms).
- [Phase 5] remoteproc `imx_dsp_rproc_scu_api_start/stop` already return
  this call’s result.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Buggy calls still present.
  `git merge-base --is-ancestor 88be49b2f848 HEAD` exit 1.
- [Phase 6] `git apply --check` of `88be49b2f848` succeeded (offset 1).
  Worktree file left unmodified.
- [Phase 8] Failure mode: stall/start failure treated as success; system
  suspend continues and the firmware-stall guarantee is skipped.
  Severity HIGH on that path.
- UNVERIFIED: No user report that an SCU failure has corrupted a
  firmware image in the field. The consequence is the one documented by
  `b081d8564e4a3` plus the caller logic in this tree.

**YES**

 sound/soc/sof/imx/imx8.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/sound/soc/sof/imx/imx8.c b/sound/soc/sof/imx/imx8.c
index 7e9eab2e30347..f2ce65e6d0350 100644
--- a/sound/soc/sof/imx/imx8.c
+++ b/sound/soc/sof/imx/imx8.c
@@ -42,13 +42,18 @@ struct imx8m_chip_data {
 
 static int imx8_shutdown(struct snd_sof_dev *sdev)
 {
+	int ret;
 	/*
 	 * Force the DSP to stall. After the firmware image is loaded,
 	 * the stall will be removed during run() by a matching
 	 * imx_sc_pm_cpu_start() call.
 	 */
-	imx_sc_pm_cpu_start(get_chip_pdata(sdev), IMX_SC_R_DSP, false,
-			    RESET_VECTOR_VADDR);
+	ret = imx_sc_pm_cpu_start(get_chip_pdata(sdev), IMX_SC_R_DSP, false,
+				  RESET_VECTOR_VADDR);
+	if (ret < 0) {
+		dev_err(sdev->dev, "Error stalling DSP core %d\n", ret);
+		return ret;
+	}
 
 	return 0;
 }
@@ -89,8 +94,12 @@ static int imx8x_run(struct snd_sof_dev *sdev)
 		return ret;
 	}
 
-	imx_sc_pm_cpu_start(get_chip_pdata(sdev), IMX_SC_R_DSP, true,
-			    RESET_VECTOR_VADDR);
+	ret = imx_sc_pm_cpu_start(get_chip_pdata(sdev), IMX_SC_R_DSP, true,
+				  RESET_VECTOR_VADDR);
+	if (ret < 0) {
+		dev_err(sdev->dev, "Error starting DSP %d\n", ret);
+		return ret;
+	}
 
 	return 0;
 }
@@ -106,8 +115,12 @@ static int imx8_run(struct snd_sof_dev *sdev)
 		return ret;
 	}
 
-	imx_sc_pm_cpu_start(get_chip_pdata(sdev), IMX_SC_R_DSP, true,
-			    RESET_VECTOR_VADDR);
+	ret = imx_sc_pm_cpu_start(get_chip_pdata(sdev), IMX_SC_R_DSP, true,
+				  RESET_VECTOR_VADDR);
+	if (ret < 0) {
+		dev_err(sdev->dev, "Error starting DSP %d\n", ret);
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.53.0

