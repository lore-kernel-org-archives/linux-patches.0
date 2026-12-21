Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873479;
	b=J5UO23VPHMVF1lMn+3jy6Ww7Hc8g2OPN4er/iB4MY3xsNA+wKG96k9qB7HuLC3r+dPOt
	 3DFTErqKO0BSxxSBmOxQLJ2Z+HeGjQ3WY5pXJ7pvzv+dYucApUlU0pnqORsOMSgqZHXED
	 3rjaQHiiFPCfaPC+C9IOFEy4GyVWV8cvVWkX6SJ4+Y7z5L5gf4JDCg5rXeJTxJPkgt5dm
	 kkfPq38Ig1+El5CL65FXcOamD1+LnBTWTSk3NVmekt3txl3m3ciT1zLTAQsaTEVzI+lwH
	 n2iQjf+0nmrkC4ZrxoP3CgsQernFllMPLY/ZgqkzUXg6eA0Gd5luhSNff0nYFhYAdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hxjFRsd1o7yjPvYqFQLbD1abjp2yHZ1WHW70JooLqFI=;
	b=ooYc1mo82lM6Jq8w6bzNXp0M77mKnV3Zr42FGqz15mDT7F4Ziempzo0C/eJBZhhzlC3c
	 xGinojbvgxKmu5FwcQ1n4bMxcVYxNT9c6DV5GLEKzKk9EbjJmgefekeUqHy5w4PtyWVw4
	 5TQ3dOxOv88YUYtKx3ze9FxzgIFG/lxOdZiAQoJmdcNAuxnjvCcP2QYDpcU0K7uMrtQQH
	 xNdINmCXouUL3p25j0/TUzG1Z/cxymzeV+XHSBGD/QkOqIFHRhVAPd1pdp4MHiNcigO2Z
	 w8vz63PGIPRg7rj9FulBKbeE5knKzBZXJscF7CGqHXJp0GylfvIKfYAi2MtRmPG7C/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GN9PBSC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518F96072A26;
	Mon, 21 Dec 2026 17:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GN9PBSC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0CD1F00AC4;
	Mon, 21 Dec 2026 17:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873479;
	bh=hxjFRsd1o7yjPvYqFQLbD1abjp2yHZ1WHW70JooLqFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GN9PBSC14DxKVOBI0vHe4Ct2l2UD1id/Mqn+Eg7byXqspHyXXm8Y25lcGqtVcd27g
	 PqmymgVPn9kvjYvYbqjZMKIoxbdCGZjop+tpjuWcLu/3/mKKkYH0q8VmiJ0wQEJJxg
	 4hSSlh+iyZNXqbPh+N8acSvumEx/k5ZaiG5uwSILsa0vYgNUzCR1BflivJa0/LMONd
	 X3nbETYR2WpRk2qkiFg4l3G92d/45XPqhMZEkATfxM2n/m7a61QWoBX0Sxv9F0t9/2
	 NBw4uFela/NmByZDv/SJLZJUWvJl7U5lm7cJABdm9foiqfnTAvJvg7+oW96NTYcOPF
	 qkAhqeD+op9LA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eli Billauer <eli.billauer@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] char: xillybus: Remove duplicate error path code
Date: Mon, 21 Dec 2026 11:51:06 -0500
Message-ID: <20261221171316.1184659-151-sashal@kernel.org>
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

From: Eli Billauer <eli.billauer@gmail.com>

[ Upstream commit ca263d97a83cd6e2e646197e46396519ac57dcb6 ]

Remove dedicated code for the error path, which is both redundant and
incorrect: It calls kref_put() before mutex_unlock(&chan->lock). As
kref_put() may result in releasing the memory containing the mutex, this
could lead to UAF.

Assisted-by: Deepseek:v4-pro Kimi:K2.6 ChatGPT:GPT-5.5 Claude:Sonnet-4.6
Assisted-by: Sashiko-0.2.5:gemini-3.1-pro-preview
Signed-off-by: Eli Billauer <eli.billauer@gmail.com>
Link: https://patch.msgid.link/20261009074557.19996-3-eli.billauer@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Analysis: char: xillybus: Remove duplicate error path code (upstream
ca263d97a83cd)

The local tree is **v7.3.6**. The buggy error path is present here and
the patch applies cleanly.

## Phase 1: Commit message forensics
- **1.1** Record: subsystem is `char: xillybus` (the XillyUSB driver).
  The verb is "Remove", which reads like a cleanup, but the body says it
  is a UAF fix.
- **1.2** Record: tags are two Assisted-by (LLM tools plus Sashiko), the
  author's SoB (Eli Billauer, the driver author), Greg KH's SoB and a
  Link to the v6 2/7 posting. There is no Fixes:, Reported-by:, Tested-
  by: or Cc: stable.
- **1.3** Record: in the `unmutex_fail` path, `kref_put(&xdev->kref,
  cleanup_dev)` runs before `mutex_unlock(&chan->lock)`. If that put
  drops the last reference, `cleanup_dev()` frees `xdev->channels`,
  which holds the mutex. The unlock then writes to freed memory.
- **1.4** Record: yes, this is a hidden bug fix. Up to v3 the author's
  changelog said the ordering "makes no difference". Greg pointed to
  Sashiko's review of v3, and from v4 on the changelog names the UAF.

## Phase 2: Diff analysis
- **2.1** Record: one file, `xillyusb.c`, +1/−5, all in
  `xillyusb_open()`. Surgical.
- **2.2** Record:
  - Before: the early-failure gotos (device error, bad mode, O_NONBLOCK
    rejection, -EBUSY) jump to `unmutex_fail`, which does kref_put and
    then mutex_unlock.
  - After: the `unmutex_fail` label moves in front of the existing
    `mutex_unlock(); kref_put(); return rc;` tail, so the unlock comes
    first.
- **2.3** Record: the bug class is UAF from lock/refcount ordering. The
  fix unlocks the mutex before the put that can free it.
- **2.4** Record: obviously correct. The shared tail is the same
  sequence the other error paths already use, and the fix adds no new
  locking. Regression risk is close to zero.

## Phase 3: Git history
- **3.1** Record: `git blame` shows the misordered `kref_put` came from
  282a4b71816b6, "Prevent use-after-free due to race condition" (2022).
  That commit moved `kref_get` to the top of open and added the put in
  `unmutex_fail` in the wrong place. The label itself dates from
  a53d1202aef12 (v5.14, driver introduction).
- **3.2** Record: no Fixes: tag. The effective culprit, 282a4b71816b6,
  is in this tree.
- **3.3** Record: this is patch 2/7 of the "Harden driver" series. Patch
  1/7 (305876de50cc6) touches `fifo_init()` and `setup_channels()`,
  which are separate hunks. `git apply --check` on v7.3.6 succeeds with
  only a 3-line offset, so the patch stands alone.
- **3.4** Record: Eli Billauer wrote the driver and maintains it.
- **3.5** Record: no dependencies.

## Phase 4: Mailing list
- **4.1** Record:
  - `b4 dig -a` found v1 (2026-06-30), v3, v4, v5 and v6 (2026-10-09,
    the applied version).
  - Greg's reply to v3 2/7 said "some sashiko comments seem like this
    might not be the correct changelog text". The changelog was
    rewritten in v4 to describe the UAF.
  - There were no NAKs. Greg's other comments were about a clang build
    error in v1 (6/7) and guard()+goto in 1/7, neither of which touches
    this patch.
- **4.2** Record: Greg (char/misc maintainer) reviewed and applied the
  series.
- **4.3** Record: there is no external bug report. The bug was found by
  AI-assisted review and Sashiko.
- **4.4** Record: the series is 7 patches. The other six are hardening
  and arithmetic changes and are not needed for this one.
- **4.5** Record: a lei search of the stable list for xillybus since
  2026-07 found nothing.

## Phase 5: Code semantics
- **5.1** Record: only `xillyusb_open()` is modified.
- **5.2** Record: the only caller is `.open` in the driver's fops
  (xillyusb.c:1897), so any `open()` of a /dev/xillyusb_* node reaches
  it.
- **5.3** Record: `cleanup_dev()` deallocates the endpoints, destroys
  the workqueue, calls `usb_put_dev()`, then `kfree(xdev->channels)` and
  `kfree(xdev)`. `chan->lock` lives inside `xdev->channels[]`.
- **5.4** Record: the race goes like this:
  1. `open()` takes its reference under `kref_mutex`, then gets
     preempted before `mutex_lock(&chan->lock)`.
  2. `xillyusb_disconnect()` runs to completion. It sets `xdev->error`
     through `report_io_error()`, which takes an extra reference for the
     work item. Its per-channel lock loop goes through uncontended, and
     it drops its own reference.
  3. `wakeup_all()` drops the work item's reference. The open's
     reference is now the last one.
  4. `open()` locks `chan->lock`, sees `xdev->error`, jumps to
     `unmutex_fail`, and its `kref_put` calls `cleanup_dev`, which frees
     the channels.
  5. `mutex_unlock()` then runs on freed memory.

  The trigger is open() racing with USB unplug. Any user with access to
the device node can hit it.
- **5.5** Record: every other kref_put in the driver is already ordered
  correctly (lines 609, 1421, 1772, 2262).

## Phase 6: Local tree
- **6.1** Record: the buggy code is at xillyusb.c:1425-1428 in v7.3.6
  and has been there since 282a4b71816b6 (2022).
- **6.2** Record: applies cleanly (offset 3).
- **6.3** Record: no earlier fix for this is in the tree.

## Phase 7: Subsystem
- **7.1** Record: a peripheral driver, used only with XillyUSB FPGA
  hardware.
- **7.2** Record: mature, low-churn code, with occasional fixes from its
  author.

## Phase 8: Impact and risk
- **8.1** Record: only users of XillyUSB hardware are affected.
- **8.2** Record: needs open() racing with a device unplug. The window
  is narrow but real, and it can be reached without privileges beyond
  device node access.
- **8.3** Record: UAF on a mutex in freed slab memory, which can corrupt
  memory or oops. Severity HIGH.
- **8.4** Record: benefit is moderate (a real UAF in a niche driver) and
  risk is negligible (a 1-line label move), so the ratio is clearly
  favorable.

## Phase 9: Synthesis
- **For:** it fixes a real UAF, and the change is tiny and obviously
  correct. It came from the driver author and was applied by Greg.
  Sashiko and Greg's review confirmed the problem. It applies
  standalone.
- **Against:** a niche driver, a narrow race, and no in-the-field
  report.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Fixes a real bug: PASS. The race path was traced in code.
  3. Important issue: PASS. It is a UAF.
  4. Small and contained: PASS. +1/−5.
  5. No new features: PASS.
  6. Applies to the local tree: PASS.
- **Exception category:** none applies.

## Verification
- [Phase 1] Read the upstream commit ca263d97a83cd in linux-next/master:
  the tags are as listed and there is no Fixes: tag.
- [Phase 2] Read `xillyusb_open()` in v7.3.6: `unmutex_fail` does
  kref_put and then mutex_unlock (lines 1425-1428).
- [Phase 3] `git blame`: the put in `unmutex_fail` came from
  282a4b71816b6 and the label from a53d1202aef12.
- [Phase 3] `git show 305876de50cc6` (1/7): it changes different
  functions, so it is not a prerequisite.
- [Phase 3] `git apply --check`: succeeds on v7.3.6, Hunk #1 at offset
  3.
- [Phase 4] `b4 dig -a`: v1 through v6 found. Thread mboxes for v1, v3,
  v4 and v6 were downloaded and the replies read. Greg's v3 2/7 reply
  cited Sashiko on the changelog. No NAKs.
- [Phase 4] `lei` search of the stable list: no prior discussion.
- [Phase 5] Read `cleanup_dev()`: it frees `xdev->channels`, which
  contains `chan->lock`.
- [Phase 5] Read `xillyusb_disconnect()`, `report_io_error()` and
  `wakeup_all()`: confirmed how the reference counts drop, which makes
  the open's reference the last one in the race.
- [Phase 5] Read `xillybus_find_inode()` and the fops wiring: open is
  reachable from userspace.
- [Phase 6] `git describe`: v7.3.6, and the buggy code is present.
- UNVERIFIED: nobody has reproduced the race. The case rests on code
  reading and on Sashiko's and the maintainer's confirmation.

This is a one-line reordering that fixes a real use-after-free in the
XillyUSB open error path. It is self-contained, applies cleanly to
v7.3.6 and carries essentially no regression risk.

**YES**

 drivers/char/xillybus/xillyusb.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/char/xillybus/xillyusb.c b/drivers/char/xillybus/xillyusb.c
index 34e7ad3bcab36..4215a936bc9e0 100644
--- a/drivers/char/xillybus/xillyusb.c
+++ b/drivers/char/xillybus/xillyusb.c
@@ -1416,16 +1416,12 @@ static int xillyusb_open(struct inode *inode, struct file *filp)
 	if (filp->f_mode & FMODE_WRITE)
 		chan->open_for_write = 0;
 
+unmutex_fail:
 	mutex_unlock(&chan->lock);
 
 	kref_put(&xdev->kref, cleanup_dev);
 
 	return rc;
-
-unmutex_fail:
-	kref_put(&xdev->kref, cleanup_dev);
-	mutex_unlock(&chan->lock);
-	return rc;
 }
 
 static ssize_t xillyusb_read(struct file *filp, char __user *userbuf,
-- 
2.53.0

