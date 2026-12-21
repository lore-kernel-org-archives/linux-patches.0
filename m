Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873801;
	b=VpKkyEq+MZSHgbG7DGohJagObOhqaDmfNv08zCl0w5y97u+Um71R+ykBUb2JfZz9CKJn
	 UkmXr6WLvloejKo+l0L1FBJNXOTdmCJLDqKXVhb2Pw8R8rJmfC/wbjFZ4TxmLHPa1GPUt
	 Rg+lK6LClcfkiXGjQkvtDDy1t+ljHhtXU1yLOR/Br+CbgpeudzFWMuhVGhi+VDi29CaZF
	 oNvH0Xw+ziBKshX8i+HHLtZFdvDk/Dc7rPyZsqPyvVsy4Xd7lD2xHxFe/Xsiz2Q6/hMJI
	 IS0rXFFaGsOkXSlviRohJcHBmNEJjYELyPqc1dvI13JD1LMyQSKtqsVmUv/WEZRfzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BwfKXjCBxBaLVLxzrLPPPdZtvMoc2aBchzujwaVX37E=;
	b=eqMT2DUZXJr99LHksj8jkIDpiL1rH6WdyF2735NtAPc5iik2vvqedkZ4BsEen0nht0Y4
	 GpO13O9eOUs+IbUKvE6/xRPcQoVBDShtR4Q0Kh/Wm6uUO4BiqoKcHhownvqTUOV+efCiR
	 Pn5I75l0iHMlOSCgYW3z3z7Vi4mkCPTLAWdD6ALmb9Z3aQmCuTuuUNXZYZOR/W8ptiqZs
	 wicSuCDlg7VKgI3BancmL3QBfKW2t7877sBzRO/oKZJ/iNAksk9hxY8rkaV8y2iwe9Sa5
	 ezncwkZYYlMQKu4UL4YR8PhekvIOg6SqTZs9Er85sEHIfnp50bFiLcr/iwGlai8zRUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2u9wVgA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8839B606CB69;
	Mon, 21 Dec 2026 17:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2u9wVgA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7869B1F000DC;
	Mon, 21 Dec 2026 17:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873801;
	bh=BwfKXjCBxBaLVLxzrLPPPdZtvMoc2aBchzujwaVX37E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P2u9wVgA5ybvXm5aboTXu84dcw3ro/2KzIdI1Q3FhW4/d7u7BobAZQE6/EHnlfqiI
	 82qMeiilmysq2S+YrIQ5QAqPrPJw+Ype7hXazWuHGLDUPHDAx2BeYS7OToc8n5BISU
	 k229K6MqRkL0r/sr70NlJtP79tTmW53trPLS8pSBH2X5GxGyXbX6qwdCOLtnKlNtga
	 9+MBw1+lSr+RtJoXCdC/dsQLoMyQdmYs7W69ARG7lMLoWRiD6Tgy2rYMOMXzMcYOVQ
	 YAnqTSC8BoaHBDv3PcVmLigDeXH+DMiDO5K9fVjg3p4GRs2cTmbK8CxIMy7YIONn84
	 K1vctldPoYe6A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Minseo Kim <neck3922@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] USB: gadgetfs: Fix races and locking in asynchronous I/O
Date: Mon, 21 Dec 2026 11:54:04 -0500
Message-ID: <20261221171316.1184659-329-sashal@kernel.org>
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

From: Alan Stern <stern@rowland.harvard.edu>

[ Upstream commit 4ea75eeaf4e55ef0447037f552abbaba4af06144 ]

It has been known for a long time that the asynchronous I/O handling
in the gadgetfs driver is subject to multiple races and locking
issues.  Even the very first version of AIO support -- see:

https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git/commit/drivers/usb/gadget/inode.c?id=75787d943ab3770270c6c3f6e154ab8e59f693ef

-- had weird locking in ep_aio_cancel(), a tacit acknowledgment that
it wasn't being done correctly.  (I vaguely recall some discussion
about this on the linux-usb-devel mailing list, eventually concluding
that the problem was too hard to solve then.  See for example these
threads:

	https://marc.info/?l=linux-usb-devel&m=118530826204776&w=2
	https://marc.info/?l=linux-usb-devel&m=119129049420190&w=2

Note: usbfs2 was an attempt to update the usbfs API.  It never went
anywhere.)

Regardless, it's well past time to fix all these issues.  Minseo Kim
has done very thorough testing, and all the races he was able to find
are fixed by this patch.  So are the lockdep violations.

The key is keeping explicit track of the various stages of
asynchronous URB submission/completion as well as of AIO cancellation,
because bad interactions between those two are responsible for the
races.  Doing this required adding a new spinlock to serialize access
to the new state variables, as well as making local copies of values
belonging to a private data structure that could be deallocated at
unexpected times.

Fixing the lockdep problems required moving the usb_unlink_urb()
operation to a separate worker thread (see the comment added to
ep_aio_cancel()).  Aside from that, the overall structure of the code
was not changed very much, although there is quite a lot of churn in
several of the AIO-handling subroutines.

Reported-by: Minseo Kim <neck3922@gmail.com>
Closes: https://lore.kernel.org/CAFmvuTWc880R=mw7=kixfx3Yb8u9thLHPA7D=rm6a8p9dYBBDA@mail.gmail.com/
Tested-by: Minseo Kim <neck3922@gmail.com>
Signed-off-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/c06cb937-6872-401a-8c94-1944f2838007@rowland.harvard.edu
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# USB: gadgetfs: Fix races and locking in asynchronous I/O — backport
review for v7.3.6

**Recommendation: backport to this tree (v7.3.6).** The commit fixes a
reproducible KASAN null-pointer dereference and use-after-free in
`ep_aio_cancel()`, reachable through the `io_cancel()` syscall, plus a
self-deadlock in the same cancel path. The buggy code dates from before
git history (2005) and is present here. The patch applies cleanly to
this tree. Upstream it is 4ea75eeaf4e55, in mainline since v7.4-rc1,
with nothing in mainline marked as fixing it.

## Phase 1: Commit message

**Step 1.1 (subject).** Subsystem is "USB: gadgetfs:"
(`drivers/usb/gadget/legacy/inode.c`). The verb is "Fix": it fixes races
and lockdep-reported locking problems in the AIO submit, complete and
cancel paths.

**Step 1.2 (tags).**
- Reported-by and Tested-by: Minseo Kim.
- Closes: a lore link to the KASAN bug report.
- Author: Alan Stern. Committed by Greg Kroah-Hartman.
- Link: patch.msgid.link/c06cb937-....
- There is no Fixes: tag and no Cc: stable, which is expected for
  candidates under review.

**Step 1.3 (body).** The author says gadgetfs AIO has had races and
locking problems since AIO support was first added. The fix tracks
submit/complete state and cancel state under a new `aio_lock` spinlock.
It takes local copies of fields whose owning struct can be freed early.
It moves `usb_ep_dequeue()` out of the cancel callback into a work item,
because a synchronous giveback there deadlocks on the aio context lock.
All races the reporter found and all the lockdep violations are fixed.

**Step 1.4.** This is an explicit bug fix, not a disguised one.

## Phase 2: Diff analysis

**Step 2.1 (scope).** One file, +151/−33.
- New: the `aio_lock` spinlock, two state enums, and
  `ep_unlink_worker()`.
- Rewritten: `ep_aio_cancel()`, `ep_aio_complete()`, `ep_aio()`.
- Small change in `ep_user_copy_worker()`.

It is a single-file fix confined to the AIO path.

**Step 2.2 (before and after).**
- **`ep_aio_cancel()`:**
  - Before: it read `iocb->private` and `priv->epdata` with no lock that
    `ep_aio_complete()` also took, then called `usb_ep_dequeue()`.
    Meanwhile `ep_aio_complete()` could free `priv` before it cleared
    `iocb->private`, giving either a NULL dereference or a use-after-
    free.
  - After: it checks `priv` and its state under `aio_lock`, and runs the
    dequeue from a work item.
- **`ep_aio_complete()`:** it now clears `iocb->private` under
  `aio_lock` first. It frees `req`, `epdata` and `priv` only when no
  unlink is in flight; otherwise the unlink worker frees them.
- **`ep_aio()`:** it calls `kiocb_set_cancel_fn()` and `usb_ep_queue()`
  outside `dev->lock`, with `udc_usage` raised so unbind waits. It
  handles a cancel that arrives during submission by re-issuing it.

**Step 2.3 (bug type).** Race causing use-after-free and NULL
dereference, plus a deadlock caused by lock ordering. I confirmed the
deadlock in this tree:
1. `io_cancel()` and `free_ioctx_users()` call `->ki_cancel` while
   holding `ctx->ctx_lock` with IRQs off (`fs/aio.c:715-723` and
   `2263-2269`).
2. The old cancel callback calls `usb_ep_dequeue()`. In
   `dummy_dequeue()` that gives the request back synchronously
   (`dummy_hcd.c:812`).
3. The giveback calls `ep_aio_complete()`, which calls `ki_complete`,
   which is `aio_complete_rw()`.
4. `aio_complete_rw()` calls `aio_remove_iocb()`, which takes `ctx_lock`
   again (`fs/aio.c:1550`). That is a self-deadlock with IRQs off.

**Step 2.4 (quality).** The state machine is careful and was exercised
extensively by the reporter over about three months under KASAN and
lockdep.

Risk is moderate because of the size. One detail worth noting:
`ep_aio_complete()` reads `priv->epdata` after queueing `copy_work`. The
resulting code is identical to mainline, so this tree would get no extra
residual risk.

## Phase 3: Git history

**Step 3.1 (blame).** Most of `ep_aio_cancel()` and `ep_aio_complete()`
is from ^1da177e4c3f41 (v2.6.12-rc2, 2005). The bug is present in every
stable tree, including this one.

**Step 3.2 (Fixes target).** None. This is a long-standing bug.

**Step 3.3 (related commits).** This is patch 1/3 of a series.
- 2/3 is 6f41c4ff394f5, which adds `is_read`. It is an independent fix:
  AIO reads through `ITER_UBUF` have `to_free == NULL` (confirmed in
  `dup_iter()` in this tree), so their data is never copied back to
  userspace.
- 3/3 is dfb7052396e35, which adds a dedicated workqueue so module
  unload waits for work items. It depends on 1/3.
- The dummy_hcd companion b263ff9b0fc5c is already in this tree.

**Step 3.4 (author).** Alan Stern is the long-time USB core and gadget
reviewer.

**Step 3.5 (dependencies).** The patch applies on its own. 2/3 and 3/3
are not required for 1/3 to be correct.

## Phase 4: Mailing list

**Step 4.1.**
- `b4 dig` failed on the patch-id search ("Server returned an error").
  Its author+subject fallback found the series (v1 1/3 at
  patch.msgid.link/c06cb937-...).
- `b4 dig -a` showed only v1; the applied version is v1.
- I fetched the thread with lei: three patch messages, no replies, no
  objections or NAKs.

**Step 4.2 (reviewers).** None appear in the thread. I did not run `b4
dig -w`. Greg applied the series.

**Step 4.3 (bug report).** "[BUG] usb: gadgetfs: KASAN null-ptr-deref
and intermittent UAF in ep_aio_cancel()", reported on v7.2-rc1, with the
stack running from `io_cancel` into `ep_aio_cancel`. It is a 45-message
thread with Alan, including about two months of reproduction and testing
with each patch. Andrey Konovalov also took part.

**Step 4.4.** The series context is as in Step 3.3. The final thread
messages confirm the fixes work, with dummy_hcd plus the gadgetfs
patches.

**Step 4.5.** Grepping both mbox files for "stable" or "backport" found
nothing; there is no stable-specific discussion.

## Phase 5: Code reach

**Steps 5.1–5.4 (functions and callers).**
- `ep_aio()` is called from `ep_read_iter()` and `ep_write_iter()`
  (lines 635 and 697) for async kiocbs submitted through `io_submit`.
- `ep_aio_cancel()` is reached from the `io_cancel(2)` syscall, and from
  `free_ioctx_users()` on `io_destroy` or process exit with AIO still
  outstanding.
- `ep_aio_complete()` runs from UDC giveback, usually in IRQ context.

The bug is reachable from userspace by any process that can open
gadgetfs endpoint files, which in practice usually means root or the
gadget daemon.

**Step 5.5.** There are no other instances of this pattern in the file.

## Phase 6: This tree

**Step 6.1.** The tree is v7.3.6. The pre-image code exists here
unchanged. The only differences between 4ea75eeaf4e55^ and HEAD in this
file are the `__GFP_NOWARN` and `get_dev` stable backports, which are
unrelated.

**Step 6.2.** `git apply --check` passes cleanly. The
`kiocb_set_cancel_fn()` and `ki_cancel` aio API is the same as in
mainline.

**Step 6.3.** None of 4ea75eeaf4e55, 6f41c4ff394f5 or dfb7052396e35 is
in HEAD, and mainline has no follow-up commit citing 4ea75eeaf4e55.

## Phase 7: Subsystem

**Step 7.1.** USB gadget, legacy gadgetfs. It is peripheral but used on
embedded and Android-style gadget setups.

**Step 7.2.** Moderately active; several recent fixes in this file have
been backported to stable.

## Phase 8: Impact

**Step 8.1.** Affects systems that use gadgetfs with AIO
(`CONFIG_USB_GADGETFS`).

**Step 8.2.** Triggered by AIO cancel or io_destroy racing with
completion, or simply cancelling an in-flight AIO write. The reporter
reproduced it repeatedly. It needs access to gadgetfs files.

**Step 8.3.** Severity is HIGH to CRITICAL: NULL dereference or use-
after-free oops, and a hard self-deadlock with IRQs off.

**Step 8.4.** Benefit is high for gadgetfs users. Risk is moderate given
the ~180 changed lines, but it is confined to the AIO path, heavily
tested, and has been in mainline since v7.4-rc1 with no reported
regressions.

## Phase 9: Synthesis

**Step 9.1 (evidence).**
- For: a KASAN-confirmed use-after-free and NULL dereference reachable
  from a syscall; a self-deadlock I confirmed in this tree; a 20-year-
  old bug; the reporter's Tested-by after long testing; a maintainer-
  level author; a clean apply; no follow-up fixes needed.
- Against: the diff is fairly large; the hardware and config base is
  niche.
- Unresolved: no explicit reviewer acks are on list.

**Step 9.2 (stable rules).**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS: thoroughly tested by the
reporter, matches mainline |
| 2 | Fixes a real bug | PASS: reproduced KASAN reports |
| 3 | Important issue | PASS: use-after-free, oops, deadlock |
| 4 | Small and contained | PASS, borderline: one file, AIO path only |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS: clean |

**Step 9.3.** No exception category applies.

**Step 9.4 (decision).** Backport. Companions 6f41c4ff394f5 (AIO reads
with a single buffer lose their data) and dfb7052396e35 (work items can
outlive module unload) are worth taking alongside it as separate
candidates.

## Verification
- [Phase 1] Read the full upstream message with `git show
  4ea75eeaf4e55`; tags are as listed above.
- [Phase 2] Compared the diff with the code in this tree (`sed -n
  430,720p`). Confirmed the deadlock chain in `fs/aio.c` (lines 715-723,
  2263-2269, 1550) and in `dummy_hcd.c:812`.
- [Phase 3] `git blame`: the buggy lines come from ^1da177e4c3f41
  (2005).
- [Phase 3] `merge-base --is-ancestor`: none of the three series patches
  is in HEAD. 4ea75eeaf4e55 is in v7.4-rc1.
- [Phase 3] `git log --grep` on origin/master: nothing references
  4ea75eeaf4e55, 6f41c4ff394f5 or dfb7052396e35.
- [Phase 3] dummy_hcd companion b263ff9b0fc5c is present in HEAD.
- [Phase 4] `b4 dig -a`: v1 only, 1/3 of a 3-patch series (patch-id
  search failed; matched by author and subject). lei fetch: series
  thread (3 messages, no replies); report thread (45 messages, testing
  history, no stable mention).
- [Phase 5] Callers checked in `inode.c` and `fs/aio.c`; the cancel
  callback is reachable from `io_cancel` and `free_ioctx_users`.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` is clean. Diffed
  4ea75eeaf4e55^ against HEAD for this file (only unrelated hunks).
  `kiocb_set_cancel_fn` matches mainline. `dup_iter` returns NULL for
  UBUF, confirming the separate is_read bug.
- UNVERIFIED: I did not compile the patched file here. The pre-image is
  byte-identical in the touched hunks and the patch applies without
  fuzz, so build risk is minimal.
- UNVERIFIED: I did not run `b4 dig -w`, so the full Cc list on the
  submission is unchecked.

**YES**

 drivers/usb/gadget/legacy/inode.c | 184 ++++++++++++++++++++++++------
 1 file changed, 151 insertions(+), 33 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index 716c873233b28..46261bf4d0a07 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -236,6 +236,8 @@ static void put_ep (struct ep_data *data)
 static const char *CHIP;
 static DEFINE_MUTEX(sb_mutex);		/* Serialize superblock operations */
 
+static DEFINE_SPINLOCK(aio_lock);	/* Protect aio cancellation info */
+
 /*----------------------------------------------------------------------*/
 
 /* NOTE:  don't use dev_printk calls before binding to the gadget
@@ -433,40 +435,104 @@ static long ep_ioctl(struct file *fd, unsigned code, unsigned long value)
 
 /* ASYNCHRONOUS ENDPOINT I/O OPERATIONS (bulk/intr/iso) */
 
+enum aio_req_state {
+	AIO_SUBMITTING,
+	AIO_RUNNING,
+	AIO_COMPLETED,
+	AIO_GIVEN_BACK,
+};
+
+enum aio_cancel_state {
+	AIO_NOT_CANCELLED,
+	AIO_UNLINKING,
+	AIO_UNLINK_DONE,
+};
+
 struct kiocb_priv {
 	struct usb_request	*req;
 	struct ep_data		*epdata;
+	struct usb_ep		*ep;
 	struct kiocb		*iocb;
 	struct mm_struct	*mm;
-	struct work_struct	work;
+	struct work_struct	copy_work;
+	struct work_struct	unlink_work;
 	void			*buf;
 	struct iov_iter		to;
 	const void		*to_free;
 	unsigned		actual;
+	enum aio_req_state	req_state;
+	enum aio_cancel_state	cancel_state;
 };
 
-static int ep_aio_cancel(struct kiocb *iocb)
+static void ep_unlink_worker(struct work_struct *work)
 {
-	struct kiocb_priv	*priv = iocb->private;
+	struct kiocb_priv	*priv;
+	struct usb_request	*req;
 	struct ep_data		*epdata;
-	int			value;
+	struct usb_ep		*ep;
+	enum aio_req_state	req_state;
 
-	local_irq_disable();
+	priv = container_of(work, struct kiocb_priv, unlink_work);
+	req = priv->req;
 	epdata = priv->epdata;
-	// spin_lock(&epdata->dev->lock);
-	if (likely(epdata && epdata->ep && priv->req))
-		value = usb_ep_dequeue (epdata->ep, priv->req);
-	else
-		value = -EINVAL;
-	// spin_unlock(&epdata->dev->lock);
-	local_irq_enable();
+	ep = priv->ep;
 
-	return value;
+	usb_ep_dequeue(ep, req);
+
+	spin_lock_irq(&aio_lock);
+	req_state = priv->req_state;
+	priv->cancel_state = AIO_UNLINK_DONE;
+	spin_unlock_irq(&aio_lock);
+
+	/*
+	 * req and epdata are freed after unlinking and completion are both done.
+	 * priv is freed after unlinking and giveback are both done.
+	 */
+	if (req_state >= AIO_COMPLETED) {
+		/* priv may have been freed already, depending on req_state */
+		usb_ep_free_request(ep, req);
+		put_ep(epdata);
+		if (req_state == AIO_GIVEN_BACK)
+			kfree(priv);
+	}
+}
+
+static int ep_aio_cancel(struct kiocb *iocb)
+{
+	struct kiocb_priv	*priv;
+	unsigned long		flags;
+
+	spin_lock_irqsave(&aio_lock, flags);
+	priv = iocb->private;
+	if (!priv || priv->cancel_state != AIO_NOT_CANCELLED) {
+		spin_unlock_irqrestore(&aio_lock, flags);
+		return -EINVAL;		/* Already completed or cancelled */
+	}
+	if (priv->req_state == AIO_SUBMITTING) {
+		priv->cancel_state = AIO_UNLINK_DONE;
+		spin_unlock_irqrestore(&aio_lock, flags);
+		return 0;	/* ep_aio() will call us again if needed */
+	}
+
+	priv->cancel_state = AIO_UNLINKING;
+	spin_unlock_irqrestore(&aio_lock, flags);
+
+	/*
+	 * We are called with the aio core holding iocb's context lock.
+	 * usb_ep_dequeue() is allowed to run synchronously, calling the
+	 * completion handler ep_aio_complete() before it returns.
+	 * But ep_aio_complete() may call iocb->io_complete(), which
+	 * tries to acquire the context lock, leading to deadlock.
+	 * For this reason, do the dequeue operation in a work routine.
+	 */
+	INIT_WORK(&priv->unlink_work, ep_unlink_worker);
+	schedule_work(&priv->unlink_work);
+	return 0;
 }
 
 static void ep_user_copy_worker(struct work_struct *work)
 {
-	struct kiocb_priv *priv = container_of(work, struct kiocb_priv, work);
+	struct kiocb_priv *priv = container_of(work, struct kiocb_priv, copy_work);
 	struct mm_struct *mm = priv->mm;
 	struct kiocb *iocb = priv->iocb;
 	size_t ret;
@@ -488,19 +554,25 @@ static void ep_user_copy_worker(struct work_struct *work)
 
 	kfree(priv->buf);
 	kfree(priv->to_free);
-	kfree(priv);
+
+	spin_lock_irq(&aio_lock);
+	priv->req_state = AIO_GIVEN_BACK;
+	if (priv->cancel_state != AIO_UNLINKING)
+		kfree(priv);
+	spin_unlock_irq(&aio_lock);
 }
 
 static void ep_aio_complete(struct usb_ep *ep, struct usb_request *req)
 {
 	struct kiocb		*iocb = req->context;
 	struct kiocb_priv	*priv = iocb->private;
-	struct ep_data		*epdata = priv->epdata;
+	enum aio_req_state	new_req_state;
+	enum aio_cancel_state	cancel_state;
 
-	/* lock against disconnect (and ideally, cancel) */
-	spin_lock(&epdata->dev->lock);
-	priv->req = NULL;
-	priv->epdata = NULL;
+	/* Prevent future cancellation */
+	spin_lock(&aio_lock);
+	iocb->private = NULL;
+	spin_unlock(&aio_lock);
 
 	/* if this was a write or a read returning no data then we
 	 * don't need to copy anything to userspace, so we can
@@ -510,25 +582,35 @@ static void ep_aio_complete(struct usb_ep *ep, struct usb_request *req)
 		mmdrop(priv->mm);
 		kfree(req->buf);
 		kfree(priv->to_free);
-		kfree(priv);
-		iocb->private = NULL;
 		iocb->ki_complete(iocb,
 				req->actual ? req->actual : (long)req->status);
+		new_req_state = AIO_GIVEN_BACK;
 	} else {
 		/* ep_copy_to_user() won't report both; we hide some faults */
 		if (unlikely(0 != req->status))
-			DBG(epdata->dev, "%s fault %d len %d\n",
+			DBG(priv->epdata->dev, "%s fault %d len %d\n",
 				ep->name, req->status, req->actual);
 
 		priv->buf = req->buf;
 		priv->actual = req->actual;
-		INIT_WORK(&priv->work, ep_user_copy_worker);
-		schedule_work(&priv->work);
+		new_req_state = AIO_COMPLETED;
 	}
 
-	usb_ep_free_request(ep, req);
-	spin_unlock(&epdata->dev->lock);
-	put_ep(epdata);
+	spin_lock(&aio_lock);
+	priv->req_state = new_req_state;
+	cancel_state = priv->cancel_state;
+	spin_unlock(&aio_lock);
+
+	if (new_req_state == AIO_COMPLETED) {
+		INIT_WORK(&priv->copy_work, ep_user_copy_worker);
+		schedule_work(&priv->copy_work);
+	}
+	if (cancel_state != AIO_UNLINKING) {
+		usb_ep_free_request(ep, req);
+		put_ep(priv->epdata);
+		if (new_req_state == AIO_GIVEN_BACK)
+			kfree(priv);
+	}
 }
 
 static ssize_t ep_aio(struct kiocb *iocb,
@@ -539,11 +621,12 @@ static ssize_t ep_aio(struct kiocb *iocb,
 {
 	struct usb_request *req;
 	ssize_t value;
+	struct usb_ep *ep;
+	bool need_unlink = false;
 
 	iocb->private = priv;
 	priv->iocb = iocb;
 
-	kiocb_set_cancel_fn(iocb, ep_aio_cancel);
 	get_ep(epdata);
 	priv->epdata = epdata;
 	priv->actual = 0;
@@ -555,10 +638,12 @@ static ssize_t ep_aio(struct kiocb *iocb,
 	 */
 	spin_lock_irq(&epdata->dev->lock);
 	value = -ENODEV;
-	if (unlikely(epdata->ep == NULL))
+	ep = epdata->ep;
+	if (unlikely(ep == NULL))
 		goto fail;
+	priv->ep = ep;
 
-	req = usb_ep_alloc_request(epdata->ep, GFP_ATOMIC);
+	req = usb_ep_alloc_request(ep, GFP_ATOMIC);
 	value = -ENOMEM;
 	if (unlikely(!req))
 		goto fail;
@@ -568,12 +653,45 @@ static ssize_t ep_aio(struct kiocb *iocb,
 	req->length = len;
 	req->complete = ep_aio_complete;
 	req->context = iocb;
-	value = usb_ep_queue(epdata->ep, req, GFP_ATOMIC);
+
+	priv->req_state = AIO_SUBMITTING;
+	priv->cancel_state = AIO_NOT_CANCELLED;
+
+	/* Not allowed to manipulate the aio context while holding dev->lock */
+	++epdata->dev->udc_usage;
+	spin_unlock_irq(&epdata->dev->lock);
+
+	kiocb_set_cancel_fn(iocb, ep_aio_cancel);
+	value = usb_ep_queue(ep, req, GFP_KERNEL);
+
+	spin_lock_irq(&epdata->dev->lock);
+	--epdata->dev->udc_usage;
+
 	if (unlikely(0 != value)) {
-		usb_ep_free_request(epdata->ep, req);
+		spin_lock(&aio_lock);
+		iocb->private = NULL;
+		spin_unlock(&aio_lock);
+
+		usb_ep_free_request(ep, req);
 		goto fail;
 	}
 	spin_unlock_irq(&epdata->dev->lock);
+
+	spin_lock_irq(&aio_lock);
+	if (iocb->private != NULL) {
+		priv->req_state = AIO_RUNNING;
+
+		/* Cancelled before or just after submission? */
+		if (priv->cancel_state == AIO_UNLINK_DONE) {
+			priv->cancel_state = AIO_NOT_CANCELLED;
+			need_unlink = true;
+		}
+	}			/* Otherwise already completed */
+	spin_unlock_irq(&aio_lock);
+
+	if (need_unlink)	/* Redo cancel that was too early */
+		ep_aio_cancel(iocb);
+
 	return -EIOCBQUEUED;
 
 fail:
-- 
2.53.0

