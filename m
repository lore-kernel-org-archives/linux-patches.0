Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873982;
	b=qHLqV4uTVaQCvMzoi0iECfH9sxohOBkUxW9xovN5wPejaCHxXEkztnBtXUTU9IutY2Wn
	 wazlsQpTun7kzE7yYJqSgnu1H+zI7+1mTUGfV+wL90wGQ7uxU6MtJRpZHl1BFRyC+Jp65
	 8v5vXu+9wRCCXxSKxO4vyTKTH2OXh7H1a3vjp8ROBIWbWKuDyAa0iWDoPqMFMXOltGOE5
	 JfJT5j2aXoMYF2icjkwJPSwG68Ci952/o3TExhA7QL4lc+5PVa6j0jxSM+iEqVlnlQaNr
	 ZBrPoI+rEitYj6pEzTZZNpE9az+FXzrYFLOKIiVo6w2nFNVj3of7BDgnaxKV0qWKMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uj0GA4gPJAokV8hbLFAY86Dbn8d/q2Fac4BO6FKZHoI=;
	b=tfpvAzoiEGqh/quZDM+m5xdAwE+efm869eOIPZQ6jHVBdgBRbUh7YUSkiMNW5m64B3nF
	 I2mwmx3qVOZSphmk715vvIbnXdVrffbamZVo+Ahf3mVcxJgt4TuZEfaT020dbZBz5Flcp
	 StnvQOcr7DdT416THoI68PY+WTVk0xG813bQH0xyBcK/PrUWeykCmzaqkm+Ma4VqFICG+
	 UXGAu9VtsGCqgP3ZRqdLO/cYGTWIGAQRM7x5xTMAzWaB2nNfkdVGLoOjYlaZn99aJ5NXV
	 dT2eOX0UdqSH7HD+MFiG+O8HVq6lZ4QSLs3uOHJOkxqoQ8z7rkritT9tlwox95T08qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLHuVidC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B470C606A336;
	Mon, 21 Dec 2026 17:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLHuVidC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85E11F000D9;
	Mon, 21 Dec 2026 17:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873982;
	bh=uj0GA4gPJAokV8hbLFAY86Dbn8d/q2Fac4BO6FKZHoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RLHuVidC5R12jOTAbZpYT50G3L/9hTd5bnV1hYrNBtqhKNWil/GeZ0ERjj94GFPlN
	 /9HmuTaR2hQjBo5c3Ml1AbNPhsnz6hZULa/tVOrycCYDa7IrjtLxJmfwRr0liOr6Gs
	 npEUuV/wZtj4KQws1nbhoH3wwJ81l0+dL/s24o+hvtrv2QQL/CYJ/eY+h4nI+Q29rr
	 unjeUi7EDhDiJI4ExybjJyYfSFw/kofNEfTGxlkhcLoSMIdTl1qcpLsiVWaj93ujpf
	 cHRZfjTIpHLTPcqfHLNUhJgx5d2iY4U77xqWAYm/uTcJ9cPm8X/ZmZXsPWDV4SSxia
	 M9KA3H/ICte2g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xuewen Wang <wangxuewen@kylinos.cn>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	haver@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] misc: genwqe: free DDCB wait queues
Date: Mon, 21 Dec 2026 11:55:33 -0500
Message-ID: <20261221171316.1184659-418-sashal@kernel.org>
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

From: Xuewen Wang <wangxuewen@kylinos.cn>

[ Upstream commit 01c2f21ae42938f3b06e2e8f19e613b55eaf5c27 ]

free_ddcb_queue() does not release the per-DDCB wait queues,
which leaks memory whenever the service layer is released.

Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
Link: https://patch.msgid.link/20260902075405.944687-1-wangxuewen@kylinos.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Analysis: should "misc: genwqe: free DDCB wait queues" (upstream
01c2f21ae429) go to the v7.3.6 tree?**

## Phase 1: Commit message
- **1.1** Subsystem `misc: genwqe`. Verb "free", meaning it adds a
  missing release. The stated intent is to free the per-DDCB wait-queue
  array in `free_ddcb_queue()`.
- **1.2** Tags: the author's SoB (Xuewen Wang, kylinos), Greg KH's SoB,
  and a Link: to the patch.msgid. It has no Reported-by, Tested-by,
  Reviewed-by, Fixes: or Cc: stable.
- **1.3** The message says `free_ddcb_queue()` never frees
  `ddcb_waitqs`, so memory leaks every time the service layer is
  released. It includes no stack trace and no version information.
- **1.4** Not hidden. This is an open memory-leak fix.

## Phase 2: Diff
- **2.1** One file, `drivers/misc/genwqe/card_ddcb.c`, with 3 lines
  added and none removed. The only function touched is
  `free_ddcb_queue()`. It is a surgical fix.
- **2.2** Before the change, `free_ddcb_queue()` freed `ddcb_req` and
  the coherent DDCB ring but not `ddcb_waitqs`. `setup_ddcb_queue()`
  allocates that array with `kzalloc_objs(wait_queue_head_t, ddcb_max)`.
  After the change, `kfree(queue->ddcb_waitqs); queue->ddcb_waitqs =
  NULL;` runs, mirroring the existing `ddcb_req` handling.
- **2.3** The bug is a memory leak (category a). The allocation is
  `GENWQE_DDCB_MAX` (32) × `sizeof(wait_queue_head_t)`, roughly 768
  bytes without lockdep and more with it.
- **2.4** The fix is obviously correct. I checked for a new use-after-
  free and found none:
  - `genwqe_stop()` runs `genwqe_finish_queue()`, which wakes and drains
    in-flight DDCBs. It then runs `genwqe_device_remove()`, which kills
    the processes holding the device open. Only then does it run
    `genwqe_release_service_layer()`.
  - `genwqe_release_service_layer()` does `free_irq()` and
    `kthread_stop(card_thread)` before calling `free_ddcb_queue()`. So
    no ISR, card thread or user waiter can touch `ddcb_waitqs` after it
    is freed.
  - When `genwqe_stop()` runs a second time, the
    `ddcb_queue_initialized()` checks (`ddcb_vaddr != NULL`) return
    early. `queue_wake_up_all()` therefore never sees the NULL array,
    and the double `kfree(NULL)` is harmless.
  - The regression risk is very low.

## Phase 3: Git history
- **3.1** `git blame`: the unfreed allocation came in with
  eaf4722d4645c6 (Frank Haverkamp, 2013, "kvm-3.14-2~36^2~30", so v3.14
  era). The free function is unchanged since that commit. The 7.3 tree
  has had the leak since the driver was added.
- **3.2** There is no Fixes: tag. Effectively it fixes the original
  driver commit eaf4722d4645c6, which is in this tree.
- **3.3** Recent file history in this tree is the kmalloc_obj
  conversions (69050f8d6d075, bf4afc53b77ae, 32a92f8c89326), all
  present. Upstream neighbours are d401772a9e18e (an unrelated SGL fix
  in `card_utils.c`, already AUTOSEL'd) and a017697fe2af5 (comment
  typos). The patch is standalone, not part of a series.
- **3.4** The author is not the maintainer. Their other commits are in
  unrelated areas (ntfs, damon).
- **3.5** There are no dependencies. `git apply --check` of 01c2f21ae429
  against v7.3.6 applies cleanly.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` finds one revision only: [PATCH v1], 2026-09-02, h
  ttps://patch.msgid.link/20260902075405.944687-1-wangxuewen@kylinos.cn.
  The saved thread contains only the patch, with no replies, no NAKs and
  no stable nomination.
- **4.2** `b4 dig -w` shows it was sent to haver@linux.ibm.com (the
  genwqe maintainer), Arnd, Greg and LKML. Greg applied it to char-misc.
- **4.3** There is no bug report. The leak was found by code inspection.
- **4.4** It is not part of a series.
- **4.5** A lore search of the stable list since 2026-09 finds only
  d401772a9e18e for genwqe. There is nothing for this commit and no
  record of it being rejected.

## Phase 5: Code semantics
- **5.1** The modified function is `free_ddcb_queue()`.
- **5.2** Its callers are `genwqe_release_service_layer()` and the error
  path of `genwqe_setup_service_layer()`.
  `genwqe_release_service_layer()` is called from `genwqe_stop()` and
  from the error path of `genwqe_start()`.
- **5.3** `genwqe_stop()` is called from:
  - `genwqe_remove()` (unbind or hot-unplug)
  - `genwqe_recover_card()`, via the health thread
  - `genwqe_platform_recovery()`
  - `genwqe_reload_bistream()`
  - `genwqe_err_error_detected()` (AER)
  - the error path of `genwqe_probe()`

  The recovery paths restart the card with `genwqe_start()`, which
allocates the array again.
- **5.4** The leak recurs on every bind/unbind, every error recovery or
  bitstream reload, and every AER event. Triggering it takes root (sysfs
  unbind) or a hardware error. Unprivileged users cannot trigger it.
- **5.5** The analogous `ddcb_req` array was always freed in the same
  function. Only `ddcb_waitqs` was missed.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6. The allocation is at
  `drivers/misc/genwqe/card_ddcb.c:1055` and `free_ddcb_queue()` is at
  `card_ddcb.c:1100`. The bug is present.
- **6.2** The patch applies cleanly.
- **6.3** `git merge-base --is-ancestor` confirms 01c2f21ae429 is not in
  this tree, and no alternative fix is present.

## Phase 7: Subsystem
- **7.1** `drivers/misc/genwqe` is the IBM GenWQE PCIe accelerator
  driver. It is PERIPHERAL.
- **7.2** The driver gets little activity, mostly treewide changes and
  small fixes.

## Phase 8: Impact and risk
- **8.1** Only users with GenWQE hardware are affected.
- **8.2** It triggers on each teardown cycle: driver unbind/rebind, PCI
  error recovery, health-thread recovery, or bitstream reload. There is
  no unprivileged trigger.
- **8.3** The failure is a small leak (under 1 KB) per cycle, which
  grows with repeated recovery or rebind. Severity is LOW-MEDIUM.
- **8.4** The benefit is modest but real. The risk is minimal: 3 lines
  that mirror the adjacent `ddcb_req` free, and I verified there is no
  UAF exposure. The ratio favours backporting.

## Phase 9: Synthesis
- **For:** it is a real, long-standing leak (present since v3.14) on
  remove and recovery paths, not a one-time init leak. The fix is
  trivially correct, applies cleanly, has no dependencies, and was sent
  to the maintainer and applied by Greg.
- **Against:** the driver is peripheral, the leak is small per
  occurrence, nobody reported it, and the patch has no review tags.
- **Unresolved:** none that affects the decision.

Stable rules checklist:
1. Obviously correct: PASS. It mirrors the existing `ddcb_req` free, and
   the teardown order rules out a UAF.
2. Fixes a real bug: PASS. The leak is confirmed in this tree's code.
3. Important issue: PASS, but marginal. It is a recurring leak on
   teardown and recovery paths, low severity.
4. Small and contained: PASS. 3 lines, one function.
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS. `git apply --check` succeeds.

No exception category applies. The decision is YES: a zero-risk,
obviously correct leak fix in a teardown path that repeats on recovery
and rebind cycles.

## Verification
- [Phase 1] Parsed the tags: author SoB, Greg SoB and Link: only. No
  Reported-by, Tested-by, Reviewed-by or Fixes:.
- [Phase 2] Read `setup_ddcb_queue()` and `free_ddcb_queue()` in the
  tree (`card_ddcb.c:1021-1114`). Confirmed `ddcb_waitqs` is allocated
  at line 1055 and never freed.
- [Phase 2] Read `genwqe_finish_queue()`,
  `genwqe_release_service_layer()` and `queue_wake_up_all()`
  (`card_ddcb.c:1305-1410`), and `genwqe_stop()` (`card_base.c:562`).
  Confirmed `free_irq`, `kthread_stop` and the device removal all happen
  before the free, and that the `ddcb_queue_initialized()` guards
  protect a second call.
- [Phase 3] `git blame`: the allocation and free logic come from
  eaf4722d4645c6 (2013), and `git describe --contains` places it in
  v3.14-era history.
- [Phase 3] `git log origin/master -- drivers/misc/genwqe/`: upstream
  commit is 01c2f21ae42938f3b06e2e8f19e613b55eaf5c27, first in
  next-20261002. It is standalone.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6
  succeeds.
- [Phase 4] `b4 dig -a`: single v1. `b4 dig -w`: the maintainer
  haver@linux.ibm.com, Arnd and Greg were on Cc. `b4 dig -m`: the thread
  has only the patch, no replies.
- [Phase 4] A lei search of card_ddcb.c patches since 2026-08 shows only
  this patch and comment-typo patches. A search of the stable list finds
  no genwqe item other than d401772a9e18e.
- [Phase 5] grep found the `free_ddcb_queue()` callers and the six
  `genwqe_stop()` callers in `card_base.c`.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git merge-base --is-
  ancestor 01c2f21ae429 HEAD` confirms it is not in the tree.
- [Phase 8] `GENWQE_DDCB_MAX` is 32 (`card_base.h:42`), so the leak is
  32 wait-queue heads per teardown.

**YES**

 drivers/misc/genwqe/card_ddcb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/misc/genwqe/card_ddcb.c b/drivers/misc/genwqe/card_ddcb.c
index 969178573940f..c7261b5883c55 100644
--- a/drivers/misc/genwqe/card_ddcb.c
+++ b/drivers/misc/genwqe/card_ddcb.c
@@ -1103,6 +1103,9 @@ static void free_ddcb_queue(struct genwqe_dev *cd, struct ddcb_queue *queue)
 
 	queue_size = roundup(queue->ddcb_max * sizeof(struct ddcb), PAGE_SIZE);
 
+	kfree(queue->ddcb_waitqs);
+	queue->ddcb_waitqs = NULL;
+
 	kfree(queue->ddcb_req);
 	queue->ddcb_req = NULL;
 
-- 
2.53.0

