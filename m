Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873603;
	b=xt6Rm8JDbOn/n6vJxiENRL7/StpMy4XMra9VhSVdojYfOFkSX18nJrCLDgd/+aAEfH5H
	 p36cOv6sjFq4u/ZUuzbrVFJAKq0WCxY8+tnc9BBFN79tYVPbkZKgC0/mXBctSyo+Q6rCo
	 k41F6xV2jnNY8I0Q7X94Fq5wNOLBcrRdtdawxBMJyYaX1bfvSrOb89sUY7iy2H2tJbSzx
	 4lJGl/vZ/AhlhQbQkUCZFbuB1bs+Z0O5CRKa+udTqEK8tOQdyNjwSKbnok5MqlR4HrsS1
	 VnvRny9nnJH3yKKApibEA7rG/fluxEoaXhMtYnl8AJzaOV0m+sDmJEgSmlzFUi/+08Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gv/oJYQXDFATA241BUiXVrZoswUED1xEb8bsjgAuc/g=;
	b=m++pWWJe5nigrSF2iC1dts2JwPffJtw0mKXgwQGc1CS2wSKPaMA3dm00F72EpFgEiJ4Y
	 HNPM8f0AwoqgquafM9evnuWkJccvKSsC0XE7AsfOYShMCPJDuWgp4ABrRaaCXMN3coBWH
	 ztobOiYt1MNUHRtck0quOn7Ve5Vx7L7+15rDhQ8f4sblFm88x0JF5ja9z9BdEOsbELyFA
	 qaJC4E089ojRrMQhdGAMIcUtNqWTsRWHBoEBJNOMFSm+wK5DYaOuzfyF8+0RYiU/Q+X0w
	 8MkZxweP7nU7oOojoZXXfdeTnTvoJno4XCEp9mLv01V3KROmC+wYDvyUPhV/m7D17IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbUAVYiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F64C6079600;
	Mon, 21 Dec 2026 17:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbUAVYiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F501F000E8;
	Mon, 21 Dec 2026 17:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873602;
	bh=gv/oJYQXDFATA241BUiXVrZoswUED1xEb8bsjgAuc/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EbUAVYiTRBU/pjpH/IIDa84a/DdbC41nVgu8lRFq4O9ewG5LeCuENSXBlehFhofas
	 1APDB3iTg71fDuHOzl05Mmq2kGqwx7NnrFCGyIxk1WHmtxY4jsBSXTmzxzT/JOFfFo
	 P+Q6THVCNX3d19I68yC1cmEsgHWk3VDw5+UifPiQvs4FoIAh+ffXSOe3u4DAz2+yxn
	 0SU8bWPfUM9TlQ1e5ArM4Z8E36BNhHYbBEeMq1oMmd6iySmd9JXzJscyjZmx6LboRW
	 ttePFLpZGfnEVTYy4xmSPa0ukQ0vJifXfGMEeXg5/8WWblEF8HHmD1fcieYMw/thaR
	 qNeBZATIWob2Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	mathias.nyman@intel.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] usb: xhci: Guarantee URB giveback on Ring Underrun/Overrun
Date: Mon, 21 Dec 2026 11:52:14 -0500
Message-ID: <20261221171316.1184659-219-sashal@kernel.org>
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

From: Michal Pecio <michal.pecio@gmail.com>

[ Upstream commit 535faefca4029de000a4f76b7025e683e918f413 ]

In this case we know that the xHC has released ownership of all missed
TDs, we only don't know which were missed and which were queued later.

URBs are queued atomically, so we can safely give back all TDs of the
currently executing URB. Unlike the previous policy, this does actually
ensure that the class driver will learn about the error and won't see
all of its URBs still in progress when all TDs are missed on xHCI 1.0.

Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261009151624.618967-7-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: "usb: xhci: Guarantee URB giveback on Ring
Underrun/Overrun" for the 7.3.6 tree

**Short answer:** backport it. The fix is small, applies cleanly here,
and closes a hole where an isochronous stream (audio, webcam) on an xHCI
1.0 host can stall for good. One counterpoint: the xHCI maintainer
called the series "non-urgent" and sent it to usb-next without a stable
tag. I did not build it.

## Phase 1: Commit message

**1.1 Subject.** Record: subsystem `usb: xhci:`; verb "Guarantee", which
signals a fix. The claimed intent is to always give back the URB on Ring
Underrun/Overrun ("xrun").

**1.2 Tags.** Record:
- `Signed-off-by`: Michal Pecio (author), Mathias Nyman (xHCI
  maintainer), Greg Kroah-Hartman.
- `Link`: 20261009151624.618967-7-mathias.nyman@linux.intel.com.
- There are no Reported-by, Tested-by, Fixes or Cc: stable tags.

**1.3 Body.** Record: when skipping is deferred, the host is xHCI 1.0,
whose Missed Service Error events can have a zero TRB pointer. The xHC
has released every missed TD, but the driver can't tell which TDs were
missed and which were queued after the xrun. The old policy gave back
one TD per xrun. Because URBs are queued atomically, all TDs of the
first pending URB can safely be given back. Without that, the class
driver "will see all of its URBs still in progress when all TDs are
missed on xHCI 1.0". The symptom is an isoc stream that stops for good.

**1.4 Hidden fix?** Record: yes. The cover letter of the original series
says: "The first two patches fix bugs, because I found another obscure
one." This is patch 2.

## Phase 2: Diff

**2.1 Scope.** Record: one file, `drivers/usb/host/xhci-ring.c`,
+19/−13. Only `handle_tx_event()` changes, inside the isoc TD-skip
branch. It is a single-function surgical fix.

**2.2 Before and after.**
- **Before:** in the skip branch, the code dequeued the first TD. If the
  list was not empty and this was an xrun event, it returned. So exactly
  one TD was skipped per xrun.
- **After:** on an xrun, the first TD's URB is recorded in `missed_urb`.
  TDs keep being dequeued while they belong to that URB, and the code
  returns at the first TD of a different URB.
- **Unchanged:** non-xrun skip paths still dequeue and continue, and
  still clear `skip` when the list empties.

**2.3 Bug mechanism.** Record: a logic/liveness bug.
- `xhci_td_cleanup()` gives back the URB only when `num_tds_done ==
  num_tds` (checked at `xhci-ring.c:908`).
- An isoc URB with N packets therefore needs N xrun events before it
  completes.
- An xrun means the ring is empty. When all of the driver's URBs were
  missed, it never resubmits, so no new doorbell rings and no further
  xrun comes.
- The URBs then stay "in flight" forever.

**2.4 Quality.** Record: the safety argument holds.
- `giveback_first_trb()` publishes a whole URB at once.
- The first TD is still always dequeued (`missed_urb` starts as NULL),
  so the new code does a superset of what the old code did.
- xHCI uses `HCD_BH` (`xhci.c:5610`), so completions run deferred and
  the same URB can't be resubmitted inside this loop.
- Regression risk is low and limited to xHCI 1.0 isoc xrun-with-skip
  events.

## Phase 3: Git history

**3.1 Blame.** Record: the one-TD policy comes from fe1ccba52a8d9 "usb:
xhci: Skip only one TD on Ring Underrun/Overrun" (v6.15 merge window).
It is present here. Its own message assumes "one more TD is queued
before any subsequent doorbell ring", which is not true when every URB
was missed.

**3.2 Fixes tag.** Record: none. The behaviour being fixed is from
fe1ccba52a8d9, which is in this tree.

**3.3 File history.** Record:
- In mainline it is one of a 5-patch series:
  - patch 1: 3d9eeb336131b "Handle bogus TRB pointers in Missed Service
    Error events"
  - patch 2: this commit
  - patches 3–5: 6814c2152d5dd, f7845f604ea11, 0c6d9901ea97b (refactors)
- Patch 1 is already in this tree. Patches 3–5 build on this one, not
  the other way round.
- It is standalone.

**3.4 Author.** Record: Michal Pecio is the main recent contributor to
the xHCI isoc/TD-skip logic, and also wrote fe1ccba52a8d9. The patch
went through the maintainer, Mathias Nyman.

**3.5 Dependencies.** Record: it uses only `xhci_dequeue_td`,
`ring_xrun_event` and `td->urb`, all of which exist here. `git apply
--check` succeeds (both hunks, offset −11).

## Phase 4: Mailing list

**4.1 Thread.** Record: `b4 dig -a` found the original "[PATCH 2/5]" in
"xhci: Sort out the TD skipping business" (2026-08-04), then v2 "[PATCH
v2 06/11] xhci features and fixes for usb-next" (2026-10-09). The patch
is unchanged between the two.

Review history:
- Mathias took patch 1 to 7.3 as a fix and called patch 4 "much needed
  refactoring".
- The patch 5 discussion did not touch this patch.
- Sashiko AI review: "found no issues".
- There were no NAKs.

**4.2 Reviewers.** Record: the maintainer applied it. Mathias's v2 cover
letter says "xhci improvements and non-urgent fixes for usb-next". Two
other patches in the same pull carry Cc: stable; this one does not.

**4.3 Bug report.** Record: none for this patch. Michal found it
himself. The reporter in the thread (Bart Nagel) tested patch 1, not
this one.

**4.4 Series.** Record: patch 1 is already here. Patches 3–5 are not
needed.

**4.5 Stable list.** Record: a lore search found no stable discussion.
There are no follow-up fixes (`--grep=535faefca402` found nothing).

## Phase 5: Semantics

**5.1–5.3 Functions and calls.** Record: only `handle_tx_event()`,
called from the transfer-event handler in IRQ context. The relevant
callees are `xhci_dequeue_td` → `xhci_td_cleanup` →
`xhci_giveback_urb_in_irq`.

**5.4 Reachability.** Record: any isoc device (USB audio, UVC webcam) on
an xHCI 1.0 controller whose queued TDs are all missed, for example
under system latency. It is not something an unprivileged user can
trigger on purpose.

**5.5 Similar patterns.** Record: none relevant.

## Phase 6: This tree

**6.1 Code present?** Record: the tree is v7.3.6. The "Skipped one TD"
code at lines 2866–2876 matches the pre-image exactly. The bug has been
here since v6.15.

**6.2 Backport difficulty.** Record: clean apply.

**6.3 Related fixes present?** Record: 3d9eeb336131b (patch 1) and
e95ace4abebd5 (the bounce buffer fix from the same pull) are present.
Nothing else addresses this.

## Phase 7: Subsystem

**7.1 Criticality.** Record: USB host (xHCI), important; it drives the
USB ports on nearly every x86 machine.

**7.2 Activity.** Record: active, with ongoing TD-skip rework.

## Phase 8: Impact and risk

**8.1 Who is affected.** Record: users of xHCI 1.0 controllers with isoc
devices.

**8.2 Trigger.** Record: every queued isoc TD is missed, then an xrun
event arrives with the skip flag still set. That is uncommon but
realistic under load.

**8.3 Severity.** Record: MEDIUM-HIGH. An audio or video stream stops
for good, and only closing and reopening the device recovers it.

**8.4 Benefit vs. risk.** Record: medium benefit, low risk. The change
is small, the path is narrow, and it is a strict superset of the old
giveback.

## Phase 9: Synthesis

**9.1 Evidence.**
- **For:** a real liveness bug that the author identifies as a bug fix;
  small and self-contained; clean apply; the policy it fixes is in this
  tree; sound safety argument; no follow-up fixes in mainline.
- **Against:** the maintainer called it "non-urgent" and sent it to
  -next without a stable tag; no user report; the TD-skip logic has had
  regressions before.

**9.2 Stable rules.**
1. Obviously correct and tested: PASS (sound reasoning, author-tested
   series, in mainline since 7.4-rc1).
2. Fixes a real bug: PASS.
3. Important issue: PASS (a device-level hang of isoc streams).
4. Small and contained: PASS (32 lines, one function).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

**9.3 Exception category.** Record: none.

**9.4 Decision.** Record: YES. The fix closes a permanent isoc stall
that the one-TD policy from v6.15 left open, at low risk.

## Verification

- [Phase 1] Read commit 535faefca4029 in `origin/master` (v7.4-rc5).
  Tags as listed above.
- [Phase 2] Read `xhci_td_cleanup`. Giveback happens only when
  `num_tds_done == num_tds`. Confirmed `HCD_BH` in `xhci.c:5610`.
- [Phase 3] `git blame`: the one-TD code is from fe1ccba52a8d9 (v6.15),
  and I read that commit. Confirmed patch 1 (3d9eeb336131b) is in HEAD.
  `git apply --check` is clean.
- [Phase 3] Sibling tags: only the bounce-buffer and sideband patches
  have Cc: stable.
- [Phase 4] `b4 dig -a` and `lei` fetched the v1 thread (15 messages)
  and the v2 thread (26 messages). Read the cover letters, Mathias's
  replies and the Sashiko verdict.
- [Phase 4] A lore subject search found no stable discussion. Mainline
  `--grep` for the SHA found no follow-up fixes.
- [Phase 6] `git describe` reports v7.3.6. The local pre-image matches
  the diff.
- UNVERIFIED: no compile test was done. The patch applies to byte-
  identical context and uses only existing identifiers.
- UNVERIFIED: no real-world user report of the stall was found. The
  impact is based on the author's analysis and the code mechanism above.

**YES**

 drivers/usb/host/xhci-ring.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index af2190d671a17..43afaf0eaef9c 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -2689,6 +2689,7 @@ static int handle_tx_event(struct xhci_hcd *xhci,
 	unsigned int slot_id;
 	int ep_index;
 	struct xhci_td *td = NULL;
+	struct urb *missed_urb = NULL;
 	dma_addr_t ep_trb_dma;
 	union xhci_trb *ep_trb;
 	int status = -EINPROGRESS;
@@ -2909,26 +2910,31 @@ static int handle_tx_event(struct xhci_hcd *xhci,
 					return 0;
 
 				/*
-				 * TD was missed, skip it. Core already initialized frame->status
-				 * to -EXDEV and frame->actual_length to 0, nothing more to do.
+				 * If skip flag is still set at xrun, we are on xHCI 1.0 and our TRB
+				 * pointer is zero again. All missed TDs can be given back, but we
+				 * don't know which were missed and which were queued after the xrun
+				 * occurred. We can safely give back the first pending URB.
 				 */
-				xhci_dequeue_td(xhci, td, ep_ring, 0);
+				if (ring_xrun_event) {
+					if (!missed_urb)
+						missed_urb = td->urb;
 
-				if (!list_empty(&ep_ring->td_list)) {
-					if (ring_xrun_event) {
-						/*
-						 * If we are here, we are on xHCI 1.0 host with no
-						 * idea how many TDs were missed or where the xrun
-						 * occurred. New TDs may have been added after the
-						 * xrun, so skip only one TD to be safe.
-						 */
-						xhci_dbg(xhci, "Skipped one TD for slot %u ep %u",
+					if (td->urb != missed_urb) {
+						xhci_dbg(xhci, "Skipped one URB for slot %u ep %u",
 								slot_id, ep_index);
 						return 0;
 					}
-					continue;
 				}
 
+				/*
+				 * TD was missed, skip it. Core already initialized frame->status
+				 * to -EXDEV and frame->actual_length to 0, nothing more to do.
+				 */
+				xhci_dequeue_td(xhci, td, ep_ring, 0);
+
+				if (!list_empty(&ep_ring->td_list))
+					continue;
+
 				xhci_dbg(xhci, "All TDs skipped for slot %u ep %u. Clear skip flag.\n",
 					 slot_id, ep_index);
 				ep->skip = false;
-- 
2.53.0

