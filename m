Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873743;
	b=zhlzDincXYNCBEQyx97vTu4QrWgWlZSO+TJocgmOqGfWUUKlznXtamUo/ZLAQYXQqnqM
	 iZa42z0s+NHja3lwkjY5x5pbUItm/4ElodIIAfuR8gzujZ3NN0XVPE1RWBrcWXDVVmaGu
	 gtYSDz2YxhL7O32+yRvLI3EEVp5wtiXDXBu5gtKJIvPMCtDeqgOlnl6BgttZuttZ28rs5
	 KTLuDMEymXyHkVugI2teDJKRcTE5CLnf/HQVDX+yOdJZWjILEfNfmg1yMfrVUAZ2dcJaA
	 CVmKAfcMpsm8vkjp9fGiEp4Rou7boz4TwBP1xGLP/wB0WiqQSiiuNbu+k/s14bBKxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=exv3fOTKGVe2kvycQFEK/kO5E1sLH2ISnkEQ4kcvGQg=;
	b=XePJrwBMQM5tAsk2TdGwTuxMlYMHEBdq5thtwNQIipk4bpEDK3JS2QHGWmaHbgj/MPcl
	 0NufQVQhrM2zB5rLO8yZhNJb2K6hu/TCiETy5YOuozFn3oCAzatMZWYi2ZuRVBffXRfdH
	 ubJyU1Cyr4fH8czW4uhsI7d+FrS81IRAiamAamJ2vGYWcs6Pus+tV6nzL7oKA/jluAZKE
	 ZKGZHdVrPTyFGb/0UyhcSt/xkygbggcf25J5nSQ43s88KJ1lj/zYen54JHvpGyERhR0Dc
	 bf/2rfbx3ACqUwXhWYKu2ibsssEznEfxzgpe9h1u97Z+DRY0C5zej4zKOvRGCjtiNnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9Dx5+nV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B31360B0267;
	Mon, 21 Dec 2026 17:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9Dx5+nV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5831F000DB;
	Mon, 21 Dec 2026 17:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873742;
	bh=exv3fOTKGVe2kvycQFEK/kO5E1sLH2ISnkEQ4kcvGQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i9Dx5+nVoVoni5+p9+ztEgjYoRis9buefYoQH6VGXSH9yLxGMGjq7VtOpVdfNpUXl
	 PuTHaPcIs7vpWBhqLsDEeXr4sSESvPA2si4Xhkb3ZSlF4E/aaCX+qhnfSOI8JqWWHB
	 9NQwYQ3m2JgqWEhcEdcpfELRB+m2tqWfXY7LCiO47MuRI5TkC4DmwHM2BIeWl0Gx4K
	 CwcxDzR5SYAZlax9QsmRT7C8c/TMKhciuQCHrFk/N7iUl9Dh4KrXVeAeIqFYos94eZ
	 1e6+VsBxwpGQNaJWbZS51A8R5a36bTFzofiiEX85JxiDbSfNjEqR2A1YDGigKOH2jE
	 BSLWGedpKq2Qg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: ath9k: refuse spectral scan control while the hardware is disabled
Date: Mon, 21 Dec 2026 11:53:33 -0500
Message-ID: <20261221171316.1184659-298-sashal@kernel.org>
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

From: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>

[ Upstream commit 59411703660919197234fa0ec80ee1a5bcbe4276 ]

The spectral_scan_ctl debugfs file drives PHY register writes, and
nothing checks whether the hardware is up. While the interface is down
the chip is asleep, and on the AR9271 those writes go over WMI to a
sleeping target and hang the firmware until the device is re-enumerated.

Refuse the write with -EBUSY while ATH_OP_INVALID is set. The reset
control already refuses on the same flag.

Assisted-by: LLM
Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/20260908180308.788642-1-nerijus.bendziunas@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5941170366091` to the checked-out v7.3.6 tree.** The local
driver accepts spectral-control writes after the AR9271 has entered full
sleep. The author reports that this can hang the adapter firmware until
USB re-enumeration. The patch applies cleanly and rejects the write
before it reaches either hardware callback. The patched object compiled,
and all 48 isolated handler checks passed. Hardware recovery was not
independently tested. [Original report and patch](https://patch.msgid.li
nk/20260908180308.788642-1-nerijus.bendziunas@gmail.com)

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `wifi: ath9k`. The action is “refuse”
  spectral-scan control writes while the hardware is disabled.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>`, `Acked-by:
  Toke Høiland-Jørgensen <toke@toke.dk>`, the `Link` to the original
  posting, and `Signed-off-by: Jeff Johnson
  <jeff.johnson@oss.qualcomm.com>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, or stable `Cc` trailers. [Original posting
  ](https://patch.msgid.link/20260908180308.788642-1-
  nerijus.bendziunas@gmail.com)
- **1.3 Record:** The author identifies the failure as PHY register
  traffic sent over WMI to a sleeping AR9271. The reported symptom is a
  firmware hang requiring re-enumeration. The message identifies the
  chipset and device state, but gives no affected kernel version, trace,
  or test log.
- **1.4 Record:** This is an explicit bug fix. The subject describes the
  rejected operation, and the body identifies the hardware failure that
  rejection prevents.

### Phase 2 — Diff and fix quality

- **2.1 Record:** One file, one hunk, nine insertions, zero deletions.
  The only modified function is `write_file_spec_scan_ctl()` in [common-
  spectral.c](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/common-spectral.c:790).
- **2.2 Record:** Before the patch, a successful user-buffer copy led
  directly to command parsing. The patch tests `ATH_OP_INVALID`
  immediately before parsing and returns `-EBUSY` when set. This also
  changes an unrecognized command in that state from `-EINVAL` to
  `-EBUSY`. The earlier TX99 and copy-fault checks retain precedence.
- **2.3 Record:** The defect is a missing device-state check. HTC
  initialization sets the flag, start clears it, and stop sets it after
  requesting `ATH9K_PM_FULL_SLEEP`. The new check covers a write made
  after stop completes. [HTC initialization](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/htc_drv_init.c:642) · [HTC
  start](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/htc_drv_main.c:957) · [HTC
  stop](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/htc_drv_main.c:1026)
- **2.4 Record:** The guard uses the same flag and errno as the existing
  reset control. One limitation matters: reset holds the driver mutex,
  while the proposed spectral check samples the flag once. A write that
  passes the check before stop sets the flag can still proceed. The
  reported case of a write to already-disabled hardware needs no
  concurrent stop. [Reset control](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/debug.c:790)

### Phase 3 — Git history

- **3.1 Record:** `e93d083f42a12` introduced the unguarded ath9k control
  in v3.9. Blame traces the current parser through `f65c0825512b7` and
  its shared helper calls through `67dc74f15f147`. The relevant
  introduction for the AR9271 is `3f2aa13f6d16a`, which exposed the
  shared debug interface through ath9k_htc in v3.19. That commit is an
  ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. The HTC
  introduction was identified independently from the history of
  `ath9k_cmn_spectral_init_debug()`.
- **3.3 Record:** Two earlier fixes have similar titles. `45c3d550b0684`
  skips a trigger when scanning is disabled in software, while
  `221b6ec69ed9c` fixes FFT relay-buffer handling. Neither guards mode
  configuration after hardware shutdown.
- **3.4 Record:** The path-limited author history returned only the
  candidate through the upstream commit and no earlier ath9k commit by
  Bendžiūnas. The local `MAINTAINERS` file identifies Toke Høiland-
  Jørgensen, who acknowledged the patch, as the ath9k maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:22328)
- **3.5 Record:** No prerequisite was identified. The handler already
  has `common`, the flag exists in this tree, and the local file is
  byte-identical to the candidate’s parent version.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` recovered the original September 8 posting.
  Its revision search found a single v1. Comparing the posted and
  committed diffs showed that the extra line in the commit comes from
  reformatting the opening comment. The executable change is identical.
  The three-message thread contains the submission, Toke’s
  acknowledgment, and Jeff Johnson’s application reply. It contains no
  objection, requested revision, or stable nomination. [Original
  discussion](https://lore.kernel.org/linux-
  wireless/20260908180308.788642-1-nerijus.bendziunas@gmail.com/) ·
  [Maintainer acknowledgment](https://lore.kernel.org/linux-
  wireless/878q5ag00v.fsf@toke.dk/)
- **4.2 Record:** `b4 dig -w` and the archived headers confirm the patch
  went to Toke and `linux-wireless`, with `linux-kernel` copied. Toke
  supplied an explicit acknowledgment.
- **4.3 Record:** The linked submission is the source of the AR9271
  failure report. The thread provides no independent hardware test or
  count of affected users.
- **4.4 Record:** The candidate was submitted as a standalone patch.
  Searches also found a later eight-patch series by the author on HTC
  register access and spectral filter handling. The candidate uses no
  change from that series. [Later series](https://lore.kernel.org/linux-
  wireless/20260916173429.403889-1-nerijus.bendziunas@gmail.com/)
- **4.5 Record:** The stable archive’s exact-subject search found no
  match. A broader AR9271/spectral-control search returned the separate
  register/filter series and replies. I found no stable-specific
  nomination or objection for this guard.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `write_file_spec_scan_ctl()` is the only changed
  function.
- **5.2 Record:** Its caller is the `.write` operation of
  `fops_spec_scan_ctl`. Both ath9k and ath9k_htc register the shared
  control through their debug initialization. The affected entry point
  runs on a file write. [File operations](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/common-spectral.c:829) · [ath9k
  registration](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/debug.c:1392) · [HTC
  registration](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/htc_drv_debug.c:490)
- **5.3 Record:** The handler calls either
  `ath9k_cmn_spectral_scan_trigger()` or
  `ath9k_cmn_spectral_scan_config()`. Configuration calls the power and
  PHY operations even for the disable mode on supported hardware.
  Trigger can return early when scanning is disabled in software. Thus
  the patch comment slightly overstates the old behavior: a recognized
  command *can* drive register I/O. [Trigger and configuration
  helpers](/home/sasha/linux-cve/drivers/net/wireless/ath/ath9k/common-
  spectral.c:715)
- **5.4 Record:** The userspace path leads from the mode-`0600` debugfs
  file to the handler, the AR9002 PHY operations used by AR9271, and the
  HTC register backend, which issues WMI commands. This verifies the
  host-side path described by the author. [Debugfs
  creation](/home/sasha/linux-cve/drivers/net/wireless/ath/ath9k/common-
  spectral.c:1064) · [PHY operations](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/ar9002_phy.c:477) · [HTC register
  backend](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/htc_drv_init.c:489)
- **5.5 Record:** The reset control provides a local precedent.
  Neighboring spectral count, period, FFT-period, and short-repeat
  writes update stored configuration. Other callers of the trigger
  helper, including channel-change paths, bypass the modified debugfs
  handler and retain their existing behavior.

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The local handler dispatches commands without testing
  `ATH_OP_INVALID`. The saved `.config` has both drivers disabled, but
  the affected configurations are supported by the checked-out source.
  [Local dispatch](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/common-spectral.c:808) · [Driver
  configuration](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/Kconfig:206)
- **6.2 Record:** The local file and the upstream parent both have blob
  ID `ca01a07f6630c`. `git apply --check --index` passed. No backport
  adjustment is needed.
- **6.3 Record:** Inspection of the current handler, both helpers, and
  path-limited history found no equivalent hardware-state guard on this
  write path.

### Phase 7 — Subsystem context

- **7.1 Record:** This is the Qualcomm Atheros ath9k wireless driver.
  For this defect, criticality is **PERIPHERAL**: the reported hang is
  specific to an adapter and an optional diagnostic control.
- **7.2 Record:** The driver remains maintained. Local history since
  v7.3 includes channel-context timer teardown and an RCU access fix.
  Neither touches this handler.

### Phase 8 — Impact and risk

- **8.1 Record:** The reported failure affects AR9271 users with
  ath9k_htc debugfs and common spectral support enabled. The guard also
  applies to native ath9k users of the shared file. The evidence
  establishes the firmware hang only for AR9271.
- **8.2 Record:** The reported condition is a spectral-control write
  while the device is already down. It requires write access to the
  owner-only control and does not require a timing race. Ordinary
  unprivileged users lack that access under default debugfs permissions.
  Trigger frequency is unquantified. [Control
  permissions](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/common-spectral.c:1064) · [Debugfs
  defaults](/home/sasha/linux-cve/fs/debugfs/inode.c:33)
- **8.3 Record:** **HIGH for the affected adapter.** The author reports
  loss of firmware operation until the device is re-enumerated. The
  report supplies no evidence of a host crash, data corruption, or
  privilege escalation. [Failure report](https://patch.msgid.link/202609
  08180308.788642-1-nerijus.bendziunas@gmail.com)
- **8.4 Record:** Benefit is high for affected users and regression risk
  is low. Two executable lines prevent dispatch in a known disabled
  state. The observable compatibility cost is that writes in that state
  return `-EBUSY`, including malformed commands and triggers that
  previously could have been no-ops.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the documented
  device hang, verified local hardware path, maintainer acknowledgment,
  exact preimage match, and successful handler tests. The limited
  population, changed errno while down, and lack of serialization with
  concurrent shutdown narrow the benefit. Independent hardware
  confirmation and the number of affected users remain unknown.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The patched object compiled. All
48 isolated handler cases returned the expected result and dispatch
count. These tests cover software behavior. |
| Fixes a real user-visible bug | PASS | The author reports a wedged
adapter, and the local code confirms register access is reachable in the
reported state. |
| Important issue | PASS | Recovering the affected adapter requires USB
re-enumeration according to the report. |
| Small and contained | PASS | One file, one function, nine added lines.
|
| No new feature or API | PASS | The change adds an error return to an
existing debugfs write operation. |
| Applies to the local tree | PASS | Identical preimage and successful
indexed apply check. |

- **9.3 Record:** This qualifies under the ordinary hang-fix rule. It
  needs no device-ID, quirk, build, device-tree, or documentation
  exception.
- **9.4 Record:** Backport the commit as written to v7.3.6. The guard
  directly covers the reported stopped-device case.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Read the full upstream commit object and compared its subject,
body, and trailers with the supplied candidate. They match. |
| 2 | Inspected `git show --numstat --patch`, the handler, both helpers,
start/stop, and reset. Confirmed the insertion point, error precedence,
and mutex distinction. |
| 3 | Used line-limited blame, path-limited history and author searches,
historical diffs, and ancestry checks. Verified the original ath9k
control first appeared in v3.9 and the HTC exposure in v3.19. The
candidate is in Torvalds’ `origin/master`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. The
patch-ID lookup returned a server error, but the author/subject lookup
recovered the thread. Compared the mailed diff with the commit and read
all three messages. Direct web access failed, so stable and related-
series searches were checked through the lore archive client. |
| 5 | Traced file operations, registration, helper callers, PHY
selection, register operations, and WMI dispatch in local source.
Checked neighboring spectral setters and the reset precedent. |
| 6 | Checked `HEAD`, the Makefile, `.config`, preimage hashes, local
history, and `git apply --check --index`. The patch applies to v7.3.6
without modification. |
| 7 | Read `MAINTAINERS` and the last 20 path-limited ath9k history
entries, including changes since v7.3. |
| 8 | Checked Kconfig, file permissions, debugfs defaults, and HTC
power-state transitions. The firmware failure and recovery requirement
are attributed to the original report. |
| 9 | Built the committed `common-spectral.o` against the local prepared
tree with spectral support enabled for the object. Exercised the exact
patched handler with stubbed hardware callbacks across five commands,
malformed input, device state, copy faults, and TX99. All 48 cases
passed. No AR9271 hardware test was performed. |

**YES**

 drivers/net/wireless/ath/ath9k/common-spectral.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/common-spectral.c b/drivers/net/wireless/ath/ath9k/common-spectral.c
index ca01a07f6630c..beedabee7d478 100644
--- a/drivers/net/wireless/ath/ath9k/common-spectral.c
+++ b/drivers/net/wireless/ath/ath9k/common-spectral.c
@@ -805,6 +805,15 @@ static ssize_t write_file_spec_scan_ctl(struct file *file,
 
 	buf[len] = '\0';
 
+	/*
+	 * Every command below drives PHY register writes. Refuse them while
+	 * the hardware is disabled (the interface is down): on the AR9271
+	 * that traffic hangs the firmware until the device is re-enumerated.
+	 * The reset control refuses on the same flag.
+	 */
+	if (test_bit(ATH_OP_INVALID, &common->op_flags))
+		return -EBUSY;
+
 	if (strncmp("trigger", buf, 7) == 0) {
 		ath9k_cmn_spectral_scan_trigger(common, spec_priv);
 	} else if (strncmp("background", buf, 10) == 0) {
-- 
2.53.0

