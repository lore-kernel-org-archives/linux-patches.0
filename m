Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874665;
	b=POEKgTU307mK4dCaISRKD34FZRzPggf02biFRjr9M+XiwFkqylz70anHMbJfI9XKB2Yn
	 J2daYmSs7oUgZN635sv7VOs++ZrOr7KRMcyxXxDr7USw1HbicAaHk61EZPFHVs46Icj+g
	 cTjrJf78PIIaOSpnxMcMLCMWwZmWjiY01EimH/Hq3+Rza5zjR5vDAyaLrDtrjdmn7vDsg
	 tAIqAIbf+oxFuqq1sAxlE38Alv8HwPGUZtAr48/hUlcNyimG6eHT7yst9S8kSEvR4/u/M
	 V+Wr4lSZp4DopNlWvk2xN9NZL/cxrqAGb27+Xb325gPYGPriU8LHApHt1JUXuvU1INQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DpHMLpmF40yX7hDF5SYyEoeuy13ZiVg63S/kEQvCujw=;
	b=Q4yijtewIkm4yqDA39mGqdaDMAj2kna467mGj6MoV7K3xZMiryAI7oMw30NAQjBQxq8c
	 QqK3N4/wmVtJKYwWIqt6f5wUlkTskcYPArzEO3epJv+5RFmxZhZ93cncrWzj2yMkAZ6Pc
	 v9xs6m5fywbQJcpa0lbPjOLf+Z9kTjDx7TeFXX+khrSK7sA4+mt3FW93ZHb9LZZ+gf0vz
	 U22rtQ7x9y17KtbsOqd0tzQZtTxYM2kmMgc9+ovXhUO4PX119V/T2VHQy3BVHo6pniZaP
	 v8G8Kan7xQE25g2yQ7FG15X/a35tKDQBUetDoavjspNnXyRYDZleJ9RQ7Aa3xHEuGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqu2QaAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A5661395F9;
	Mon, 21 Dec 2026 17:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqu2QaAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12B9F1F000DA;
	Mon, 21 Dec 2026 17:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874664;
	bh=DpHMLpmF40yX7hDF5SYyEoeuy13ZiVg63S/kEQvCujw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kqu2QaAx34la6e3xn05Fx4Ko9mChttsKA3Jx0YB8cpplFBd2LPSo+M3vNJCXmwBzW
	 3V2vHPCryXC9bXjRuwdBLrKdDeHing4hFJN+p4F4lmCzJ3xHnbZkQW36HmrVxhjee9
	 YT+cz8pJEA4Pbe1eQeC7hMuicZrpiu1O2XOZphJAfjPRJpiJPHtq7BeC9ERWVaU5P6
	 ZZMBHCnZ1nTrKtOhpj9M2TfNR0pE2HnDArHjVUB2BzqJDUcs9If0vODf47BdaLnSP5
	 Q2TTlJ7dIDuHUDtNmxIwxLloDucryfHPeLRQyVU7/YORlidGDNNUXhv54Ra3zOcF/r
	 EhT1DnsD1irkQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Sasha Levin <sashal@kernel.org>,
	stefanr@s5r6.in-berlin.de,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] firewire: ohci: run work immediately when re-enabled in packet cancellation
Date: Mon, 21 Dec 2026 12:01:49 -0500
Message-ID: <20261221171316.1184659-794-sashal@kernel.org>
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

From: Takashi Sakamoto <o-takashi@sakamocchi.jp>

[ Upstream commit c94caec799b7173bfa2eef0f4cac01872d6d62ba ]

During packet cancellation, the work item for the AT request context is
disabled. As a result, packets for request subactions are not processed
by the work item even if they finished, since the work item can not be
scheduled from hardIRQ handling.

Run the work item immediately after re-enabling it.

Link: https://lore.kernel.org/r/20260927044407.65497-3-o-takashi@sakamocchi.jp
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c94caec799b7` to the checked-out `v7.3.6` tree.** Cancelling
one FireWire packet can leave another packet’s completed transmission
waiting for a later interrupt. On a quiet bus, an application can remain
blocked even though the controller finished its work. The one-line fix
applies cleanly and the patched driver object compiles. Hardware runtime
testing remains unverified.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | `firewire: ohci` is the subsystem and `run` is the
action. The intent is to schedule the asynchronous transmit (AT) request
worker when cancellation re-enables it. |
| 1.2 Tags | The complete trailer list is `Link: https://lore.kernel.org
/r/20260927044407.65497-3-o-takashi@sakamocchi.jp` and `Signed-off-by:
Takashi Sakamoto <o-takashi@sakamocchi.jp>`. |
| 1.3 Body | The author describes a completion interrupt arriving while
cancellation has disabled the worker. The hardware finishes a request,
but the interrupt handler cannot schedule its processing. The message
gives no affected version, trace, or test result. |
| 1.4 Hidden fix | The subject uses `run`, but the body explicitly
identifies a lost completion notification. This is a correctness fix.
[Original submission](https://lore.kernel.org/r/20260927044407.65497-3-
o-takashi@sakamocchi.jp) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/firewire/ohci.c`, one function,
`ohci_cancel_packet()`, one insertion and one deletion. |
| 2.2 Before and after | Both successful cancellation and the already-
acknowledged `-ENOENT` path reach the same `out` label. Previously,
`enable_work()` only decremented the disable count.
`enable_and_queue_work(card->async_wq, &ctx->work)` also requests an
asynchronous run when that count reaches zero. |
| 2.3 Mechanism | `disable_work_sync()` cancels pending work and drains
a running instance. The IRQ handler clears `reqTxComplete` before trying
to queue the worker. A queue attempt while disabled fails, and the old
exit leaves no scheduled run to inspect completed descriptors. [IRQ
handler](/home/sasha/linux-cve/drivers/firewire/ohci.c:2061) ·
[Workqueue implementation](/home/sasha/linux-
cve/kernel/workqueue.c:2491) |
| 2.4 Quality | The fix uses the same work item and queue as the
completion IRQ. The cost is an extra worker pass when nothing finished.
The descriptor walker stops at unfinished work, and the packet handler
skips a cancelled descriptor whose packet pointer was cleared.
[Workqueue helper](/home/sasha/linux-cve/include/linux/workqueue.h:780)
· [Descriptor handler](/home/sasha/linux-
cve/drivers/firewire/ohci.c:1356) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `aef6bcc0f278` converted AT completion from tasklets to
workqueues. It introduced both the IRQ queue operation and the bare re-
enable in cancellation. Ancestry checks place it after `v6.16`, in
`v6.17-rc1`, and in local `HEAD`. Its first final release was `v6.17`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspection of `aef6bcc0f278` independently confirms the origin
identified by blame. |
| 3.3 Related history | The candidate is patch 2/2. Patch 1,
`87a48a22b380`, simplifies timestamp handling in
`fw_cancel_transaction()` in a different file. It does not supply
anything used by this hunk. |
| 3.4 Author | Takashi Sakamoto is the listed FireWire maintainer,
authored the original workqueue conversion, and also authored the local
split-transaction fix `7f9f2d6abc40`. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:10174) |
| 3.5 Dependencies | The request worker, `card->async_wq`, and
`enable_and_queue_work()` exist locally. Patch 1 is absent from local
ancestry, and the candidate applies and compiles without it. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the patch ID. Revision
lookup found v1 only. The recovered four-message thread contains the
cover letter, both patches, and Sakamoto’s follow-up confirming
application to `for-next`. It contains no objection, requested revision,
test report, or stable nomination. [Series discussion](https://sourcefor
ge.net/p/linux1394/mailman/linux1394-devel/thread/20260927044407.65497-
1-o-takashi%40sakamocchi.jp/) |
| 4.2 Recipients | The original mail was from Sakamoto to
`linux1394-devel@lists.sourceforge.net`, copying `linux-
kernel@vger.kernel.org`. No independent reviewer replied in the
recovered thread. |
| 4.3 Bug report | The commit link leads to the patch. A targeted lore
search found the submission and later callback-development patches. It
yielded no separate user report, reproducer, or affected-user count. |
| 4.4 Series | The posted diffs confirm that patch 1 changes core
timestamp handling and patch 2 changes OHCI work scheduling. The later
callback series is separate. [Posted series](https://sourceforge.net/p/l
inux1394/mailman/linux1394-devel/thread/20260927044407.65497-1-o-
takashi%40sakamocchi.jp/) |
| 4.5 Stable discussion | Stable-list searches by subject and by
cancellation/completion terms returned “No results found.” No stable-
specific rationale entered the decision. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `ohci_cancel_packet()` is the sole modified
function and implements the OHCI card’s `cancel_packet` operation.
[Driver operation](/home/sasha/linux-cve/drivers/firewire/ohci.c:3518) |
| 5.2 Callers | Two core functions call the operation.
`fw_cancel_transaction()` handles explicit cancellation, including SBP-2
cancellation. `fw_core_handle_response()` also calls it after matching
an incoming response, because request processing may still be pending.
Thus ordinary response traffic enters this path. [Explicit
cancellation](/home/sasha/linux-cve/drivers/firewire/core-
transaction.c:128) · [Response handling](/home/sasha/linux-
cve/drivers/firewire/core-transaction.c:1199) |
| 5.3 Callees | Cancellation disables the worker and, for an
unacknowledged packet, unmaps any mapped payload, clears the
descriptor’s packet pointer, timestamps the cancellation, and calls its
callback. The requeued `ohci_at_context_work()` separately retires
descriptors and delivers callbacks for other completed packets.
[Cancellation](/home/sasha/linux-cve/drivers/firewire/ohci.c:2567) ·
[Worker](/home/sasha/linux-cve/drivers/firewire/ohci.c:988) |
| 5.4 User impact | A FireWire character-device request registers
`complete_transaction()` as its callback. For an `ACK_COMPLETE` request,
retiring the transmit descriptor closes the transaction and invokes that
callback. The callback queues the userspace event and wakes a closing
client. Until it runs, an event reader or a close waiting for outbound
transactions can remain blocked. Synchronous kernel clients also use
`wait_for_completion()`. [Request submission](/home/sasha/linux-
cve/drivers/firewire/core-cdev.c:695) · [ACK
handling](/home/sasha/linux-cve/drivers/firewire/core-transaction.c:193)
· [Close wait](/home/sasha/linux-cve/drivers/firewire/core-cdev.c:1950)
· [Synchronous wait](/home/sasha/linux-cve/drivers/firewire/core-
transaction.c:494) |
| 5.5 Similar patterns | `at_context_flush()` also uses `enable_work()`,
but explicitly runs the descriptor worker before re-enabling it.
Cancellation has no corresponding descriptor pass. [AT
flush](/home/sasha/linux-cve/drivers/firewire/ohci.c:1333) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agrees. The affected bare `enable_work()`
is present at [ohci.c line 2595](/home/sasha/linux-
cve/drivers/firewire/ohci.c:2595). |
| 6.2 Application and build | `git apply --check --verbose` accepted the
upstream hunk with an 84-line offset. I applied it to a temporary copy
of the local driver and built `ohci.o` against this checkout’s x86-64
headers. No source adjustment was needed. |
| 6.3 Alternative fixes | Local `7f9f2d6abc40` fixes ownership of a
split transaction during a timer race. It does not reschedule the OHCI
worker. The local cancellation exit still exhibits the loss described
above. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** This is the PCI OHCI-1394 controller
driver. Its Kconfig entry depends on PCI and FireWire. [Driver
configuration](/home/sasha/linux-cve/drivers/firewire/Kconfig:99) |
| 7.2 Activity | The last 20 local FireWire changes include OHCI
receive-context fixes, transaction handling, character-device fixes, and
tests. The subsystem is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of OHCI FireWire controllers performing
asynchronous requests are affected. The checkout’s saved `.config` has
FireWire disabled, so that particular configuration is unaffected. The
source tree supports the driver. |
| 8.2 Trigger | Cancellation must overlap pending completion work or an
attempt by the IRQ handler to schedule it. Ordinary matched responses
invoke cancellation. A process with permission to open the FireWire
device can submit requests through the ioctl. Trigger frequency is
unmeasured. |
| 8.3 Severity | **HIGH for affected I/O.** A completed request can
remain outstanding in software until another event services the context.
The character-device close path waits for outstanding transactions
without a timeout. This establishes a FireWire I/O stall by code
inspection. |
| 8.4 Risk and benefit | **High benefit for affected clients, low
regression risk.** The change restores progress using the existing
completion path and respects nested disables. The concrete cost is an
additional queue operation and potentially an empty descriptor scan. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the verified lost
notification, a user-facing wait that depends on its handling, a one-
line repair, and a clean local application and object build. The costs
are possible empty worker runs and limited runtime evidence. Hardware
behavior, incidence, and affected-user count remain unverified.

**9.2 Record:** I applied the requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7).

| Criterion | Result |
|---|---|
| Obviously correct and tested | **FAIL on runtime-test evidence.** The
helper semantics establish correctness and the compile check passed.
Neither the recovered thread nor this review provides a hardware test
result. |
| Fixes a real user-affecting bug | **PASS.** The IRQ is cleared,
queueing can fail, and client completion depends on the missed worker
run. |
| Important issue | **PASS.** FireWire I/O and client close can stall
after hardware completion. |
| Small and contained | **PASS.** One line replaced in one OHCI
function. |
| No new feature or API | **PASS.** It uses the existing helper, queue,
and worker. |
| Applies to this tree | **PASS.** The upstream diff applies unmodified
and the patched object builds. |

**9.3 Record:** No exception category applies. This qualifies on the
merits of the driver correctness fix.

**9.4 Record:** The verified completion loss and its effect on waiting
clients justify backporting this patch independently to `v7.3.6`.

### Verification

- **Phase 1.** Matched the supplied subject to `c94caec799b7` with path-
  limited `git log`. `git show` confirmed the author, body, and two
  trailers.
- **Phase 2.** Inspected the upstream diff, local cancellation exits,
  IRQ acknowledgement, descriptor walker, and workqueue implementations.
  `git diff --check` passed.
- **Phase 3.** Blamed the cancellation and IRQ lines locally and the
  cancellation lines in the upstream parent. Inspected the introducing
  commit and series sibling. Checked release and local ancestry with
  `git merge-base --is-ancestor`, and inspected path-limited file,
  function, and author history plus `MAINTAINERS`.
- **Phase 4.** The initial `b4 dig` thread fetch returned HTTP 503.
  Subsequent `-a`, `-w`, and `-m` lookups succeeded. I read the
  recovered thread and checked the raw submission and list archive.
  Direct web and Atom requests encountered access errors. Subsequent
  lore HTML searches returned the patch-related matches and explicit
  empty stable-list results. The upstream pull’s KUnit discussion
  concerned configuration ROM tests. [Mailing-list thread](https://sourc
  eforge.net/p/linux1394/mailman/linux1394-
  devel/thread/20260927044407.65497-1-o-takashi%40sakamocchi.jp/) ·
  [Maintainer pull request](https://lists.openwall.net/linux-
  kernel/2026/10/24/483)
- **Phase 5.** Semcode was unavailable. `git grep`, `rg`, and source
  inspection traced both cancellation callers, the IRQ and worker
  registrations, SBP-2, the character-device ioctl and callback, the
  synchronous wait, and the analogous flush paths.
- **Phase 6.** Verified the tag, Makefile version, generated release
  header, and unmodified local driver. Checked the patch, applied it in
  `/tmp`, and compiled `ohci.o` with the FireWire module build settings.
  `file` and `nm` confirmed an x86-64 object containing
  `ohci_cancel_packet`. Inspected `7f9f2d6abc40` for overlap.
- **Phases 7–8.** Checked Kconfig, `.config`, PCI matching, device open
  and ioctl dispatch, completion and close waits, and the last 20
  subsystem changes. A PCI class query listed no FireWire controller on
  the review host. Runtime behavior and frequency remain **unverified**.
- **Phase 9.** Compared the evidence with the checked-out stable rules
  and confirmed the candidate is in upstream mainline ancestry. The
  recommendation rests on local code and applicability, with compile
  testing as the extent of local validation.

**YES**

 drivers/firewire/ohci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 88eaa0566d3eb..e051236c10125 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2600,7 +2600,7 @@ static int ohci_cancel_packet(struct fw_card *card, struct fw_packet *packet)
 	packet->callback(packet, &ohci->card, packet->ack);
 	ret = 0;
  out:
-	enable_work(&ctx->work);
+	enable_and_queue_work(card->async_wq, &ctx->work);
 
 	return ret;
 }
-- 
2.53.0

