Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874724;
	b=WRphzX68aOLe0IHRMZ+j5cGpXB8+t2+U8XjQHngXiXEvlvPwU+PrllPfCPMjSfh9kHlS
	 Lnfmyi7Dazma5NlrnbLe02lg4Gr0uvmYUGeigfWCD5yiCjIV/qM/T8eWdawG0uUAqbdRe
	 yfQadX7gRkiDP0xIEfJM0I/YdR948fluFbtT2smk/mTnCgKGjNxE5MYyRNZvrPpKIUIY6
	 wZqbuzYgTaHQYojLnY6as5zHa1Y4iK6i0dDpdGbTj9tMeU7uksxyrB6ilm8QX3Fft0VI5
	 YUwtO0Fe9LAzPZg7JRd1/ZkRaJ+GErH8JHeAyyW7128gYt1v1nxybuNxM2vEbpKqpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lUGX+00yyoz89kJzuf83GDiu0r5qWb6D62y9W5vEyQE=;
	b=trhKMuYoO7mZ4Jez6p68HcJ4iBjxnDBUadfoyzRbqqFOw0zRfNf6GzwTTeuM+fGoqbkh
	 y3bX2ixKAvCrWNS0uBu7JAqcHDqmdSisWlR2TXB95EzldcpfkoYAEAtu1N0Ye9KLCrehD
	 8OcaV2RIEhSTZzR+hDoCC3r6xTWmbyydQiWgLLAizzB5gvshrqTjFwyW2gXR/kgaqjrep
	 MOWEyG7g5oyrK/E735wi/BDKL2jK8/spEMyUrgPHInjggzNBV/gwh1sUz55BKw7CI5ZMk
	 aFgbZ9ssZjcGB6CD5NWdIsIZSKok6g5t7H9hw311iShKgFhrOpn2mTue/6c+wWLyHVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/rYdZS+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5407A60B703C;
	Mon, 21 Dec 2026 17:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/rYdZS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1BAA1F000DD;
	Mon, 21 Dec 2026 17:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874724;
	bh=lUGX+00yyoz89kJzuf83GDiu0r5qWb6D62y9W5vEyQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/rYdZS+R5PonwyJAhQ3T54+aJ6tAcsXpG8Ap4jNzZH8Ic/l7jgTqKs0mydn9QG38
	 6z889Y7VMnLKZRkivHZXIfaSvEvop7ea5yDYSsjXsWWxNj1sIsyjOXrH0iltsLXBbQ
	 EnnSK9C9FQoToY0aIsLb/PZcFAzHqYDlsWvFBmoae5ICfD002SI4z/H/GxthB37tTL
	 vLgZEEoKhM1p2Uc1zj06npTNTl32rZc0Ejevzied8fMMcFy8jatLFZXZX9kEOhODGx
	 ii8cgoX7XilciQS39eXf1/gIxcMC8s2wO9lGtKHxWEDWQBCtNuRXsZad/H70oYRgNI
	 sjji2jLRBt7Sw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	gregory.greenman@intel.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: iwlwifi: pcie: order RX reads after the write pointer
Date: Mon, 21 Dec 2026 12:02:20 -0500
Message-ID: <20261221171316.1184659-825-sashal@kernel.org>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

[ Upstream commit cc014b0cb9b65e0dff8febee69265d4273b1f5b7 ]

iwl_pcie_rx_handle() reads the last closed RB index from rb_stts and
then reads the completion descriptor and the RB contents that this
index makes visible. Nothing orders those two reads: there is no
barrier, the descriptor address derives from rxq->read rather than
from the index just read, so there is no address dependency, and the
"while (i != r)" test is only a control dependency, which does not
order loads on arm64.

The CPU can therefore speculate past the loop test, perform the
completion descriptor load early and sample the value from before
the device's DMA, then resolve the rb_stts load to the value from
after it. On arm64 (Jetson AGX Orin) this showed up as recurring
"Invalid rxb from HW <vid>" naming an in-range rbid the driver still
owned, and "frame on invalid queue" for an RB tagged with the queue
that used it before the wrap. Both force an NMI and a firmware
restart. x86 never shows it because loads are not reordered with
loads there.

Add a dma_rmb() after reading the write pointer, as other NIC drivers
do when consuming a DMA descriptor ring. It is a no-op on x86 and a
dmb on arm64. Verified to stop the warnings on Orin.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Assisted-by: GitHub-Copilot:claude-opus-5
Link: https://patch.msgid.link/20260926201527.1bff8cebef69.I24dec81516e37a33674e87ed3359c41e59d12e5e@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should go to 7.3.y. The patch adds a single `dma_rmb()` to
iwlwifi's main RX path. On arm64 that stops the CPU from reading an RX
descriptor before it has read the write pointer that makes the
descriptor valid, which causes repeated warnings and firmware restarts
on Jetson Orin. On x86 it compiles to nothing.

## Phase 1: Commit message

- **1.1** Subsystem `wifi: iwlwifi: pcie:`. The verb is "order", which
  is a memory-ordering fix. Claimed intent: make the reads of RX
  descriptors and buffer contents happen after the read of the device's
  write pointer.
- **1.2** Tags:
  - Author SoB: Emmanuel Grumbach, a long-time iwlwifi developer.
  - Committer SoB: Miri Korenblit, the iwlwifi maintainer.
  - `Assisted-by: GitHub-Copilot:claude-opus-5`.
  - Link to the msgid on patch.msgid.link.
  - No Fixes:, Reported-by:, Tested-by: or Reviewed-by:.
  - Record: no notable tag pattern; the author tested it on Orin himself
    ("Verified to stop the warnings").
- **1.3** The `rb_stts` load (`r`) and the load of the completion
  descriptor `used_bd[i]` (with `i = rxq->read`) are ordered by nothing:
  - no barrier;
  - no address dependency;
  - only a control dependency, which arm64 does not honour for load-to-
    load ordering.

  Symptom on Jetson AGX Orin: repeated `"Invalid rxb from HW <vid>"` and
`"frame on invalid queue"` warnings. Both force an NMI and a firmware
restart. x86 is not affected.
- **1.4** Not a hidden fix: it says plainly what it fixes.

## Phase 2: Diff

- **2.1** One file, 5 lines added (3 of them comment), in
  `iwl_pcie_rx_handle()` only. A surgical fix.
- **2.2** Before: read `r` from `rb_stts`, then read `used_bd[i]` and
  the RB page, with no ordering between them. After: a `dma_rmb()`
  between the `rb_stts` read and every later descriptor or buffer read.
- **2.3** Category: memory ordering, a race between device DMA and the
  CPU. In the local tree:
  - `iwl_pcie_get_rxb()` indexes `cd[i]` with `i` from `rxq->read`, not
    from `r`, so the commit's "no address dependency" claim holds.
  - `iwl_get_closed_rb_stts()` is a plain `READ_ONCE`, not an acquire.
  - Both `rb_stts` and `used_bd` come from `dma_alloc_coherent`.

  A stale descriptor read gives either an rbid the driver still owns
(`rxb->invalid` → WARN plus `iwl_force_nmi()`) or a stale RB from before
the ring wrapped.
- **2.4** Obviously correct: this is the standard consume-a-DMA-ring
  pattern. `dma_rmb()` is `dmb(oshld)` on arm64
  (`arch/arm64/include/asm/barrier.h:68`) and a compiler barrier on x86.
  It sits once per poll, outside the per-packet loop. Regression risk is
  close to zero.

## Phase 3: Git history

- **3.1** Blame: the `rb_stts`/`used_bd` read logic comes from
  `ab697a9f1e73` (pre-v4) and `5eae443eb5e2b` (v4.6, 2016). The bug is
  present in every multi-queue (mq-RX) iwlwifi kernel.
- **3.2** No Fixes: tag. The ordering gap is as old as the mq-RX
  descriptor path.
- **3.3** Mainline history of `pcie/rx.c`: the commit lands right after
  `fb15d5e114151` (the revert that moved `gen1_2/` back to `pcie/`).
  Later commits (`a1cbc81c1278d`, `b4f714ea8feba`, …) are refactors that
  don't touch these lines. There are no follow-ups or Fixes: referencing
  `cc014b0cb9b65`. It is standalone, not a series dependency.
- **3.4** The author has a run of recent pcie fixes (TSO page leak,
  ctxt-info UAF, txq_id validation). He is a core iwlwifi developer.
- **3.5** No prerequisites. `dma_rmb()` and every touched symbol exist
  in 7.3.6.

## Phase 4: Mailing list

- **4.1** `b4 dig` matched the wrong patch: it keys on the Change-Id,
  which this patch shares with 01/15. A `lei` search found:
  - v1 08/15, 2026-09-24:
    `<20260924133942.bb2e30eca4c0.I24dec…@changeid>`
  - v2 08/15, 2026-09-26:
    `<20260926201527.1bff8cebef69.I24dec…@changeid>`

  The v1 and v2 bodies and diffs are identical. The only replies in the
v2 thread are about 06/15 (UEFI TLV); 08/15 got no review comments,
objections or NAKs in either thread.
- **4.2** The series went through the iwlwifi maintainer's pull-request
  process (iwlwifi-next).
- **4.3** No external bug report. The report is the author's own Orin
  observation.
- **4.4** The rest of the 15-patch series is unrelated (SAR, UEFI, BAID,
  refactors).
- **4.5** No stable-list discussion found.

## Phase 5: Code semantics

- **5.1** Changed function: `iwl_pcie_rx_handle()`.
- **5.2** Its only callers are `iwl_pcie_napi_poll()` and
  `iwl_pcie_napi_poll_msix()` (`gen1_2/rx.c:1015`, `:1042`). This is the
  hot RX path for every frame and every firmware notification.
- **5.3** It calls `iwl_pcie_get_rxb()`, which reads `used_bd[i]` and
  does the `global_table` lookup, and `iwl_pcie_rx_handle_rb()`, which
  holds the `"frame on invalid queue"` WARN at `gen1_2/rx.c:1337`.
- **5.4** Any arm64 system with an mq-RX Intel WiFi card hits this path
  on normal traffic, with no special privileges needed.
- **5.5** Not checked for the same bug elsewhere; the commit fixes the
  one consumer.

## Phase 6: Local tree

- **6.1** The local tree is v7.3.6. The code is identical, but the file
  lives at `drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/rx.c`,
  because the folder move in `c8a00a6e89ffe` is in 7.3 and its mainline
  revert is not.
- **6.2** With only the path rewritten, `git apply --check` passes
  cleanly. A cherry-pick with rename detection should also handle it.
- **6.3** No equivalent fix is present.

## Phase 7: Subsystem

- **7.1** iwlwifi is IMPORTANT: one of the most common WiFi drivers.
  This specific bug only affects arm64 and other weakly ordered
  architectures.
- **7.2** The subsystem is very active, but these lines have been
  unchanged for years.

## Phase 8: Impact and risk

- **8.1** Affected: arm64 (and other weakly ordered) hosts with mq-RX
  Intel WiFi (9000-series and later, AX210, BZ). Jetson Orin is a
  confirmed case.
- **8.2** Triggered by ordinary RX traffic, timing-dependent, and
  recurring according to the author.
- **8.3** Each hit gives a WARN, a forced NMI and a firmware restart,
  which drops the connection. A stale RB could also be processed.
  Severity: HIGH.
- **8.4** Benefit is high for arm64 users. Risk is very low: one barrier
  per poll, and no code change at all on x86.

## Phase 9: Synthesis

**For backporting:**
- It fixes a real ordering bug that causes firmware restarts, observed
  on real hardware.
- It is a 2-line fix, obviously correct, and the standard pattern.
- It was verified on Orin by the author.
- It has no dependencies and applies cleanly once the path is changed.

**Against:**
- Only weakly ordered architectures are affected.
- There was no formal review reply on the list.

**Rules checklist:**

| Rule | Result |
|---|---|
| Obviously correct and tested | PASS |
| Fixes a real bug | PASS |
| Important issue (firmware restart, possible stale-RB processing) |
PASS |
| Small and contained | PASS |
| No new feature or API | PASS |
| Applies to this tree (path change only) | PASS |

No exception category applies. It is a plain bug fix.

## Verification

- [Phase 1] `git show cc014b0cb9b65`: message and tags as above;
  committed 2026-10-14, first in `next-20261014`.
- [Phase 2] Read `iwl_pcie_get_rxb()` and `iwl_get_closed_rb_stts()`
  (`gen1_2/internal.h:195`): `cd[i]` is indexed by `rxq->read`, and the
  `rb_stts` read is a plain `READ_ONCE`. Confirmed the "Invalid rxb"
  WARN plus `iwl_force_nmi()` and the "frame on invalid queue" WARN at
  `gen1_2/rx.c:1337`.
- [Phase 2] `dma_rmb()` is `dmb(oshld)` on arm64 (`barrier.h:68`); the
  generic version is `rmb()`.
- [Phase 3] `git blame`: the logic comes from `ab697a9f1e73` and
  `5eae443eb5e2b` (v4.6).
- [Phase 3] `git log cc014b0cb9b65..origin/master` on `rx.c`: later
  commits are refactors only, and nothing references this sha.
- [Phase 4] `b4 dig -a` returned a series match on 01/15 (same Change-
  Id). A `lei` search found v1 (09-24) and v2 (09-26) of 08/15 with
  identical diffs, and no replies to 08/15 in either thread.
- [Phase 5] `git grep`: the only callers are the two NAPI poll
  functions.
- [Phase 6] `git describe`: v7.3.6. The file is at `pcie/gen1_2/rx.c`,
  with the same hunk context as upstream. `git apply --check` with the
  path rewritten passed.
- UNVERIFIED: whether the reordering also happens on other arm64 SoCs;
  the only evidence is the commit's Orin report.

**YES**

 drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/rx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/rx.c b/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/rx.c
index 4631e11f2a964..e1f7c58251527 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/rx.c
@@ -1519,6 +1519,11 @@ static int iwl_pcie_rx_handle(struct iwl_trans *trans, int queue, int budget)
 	r = iwl_get_closed_rb_stts(trans, rxq);
 	i = rxq->read;
 
+	/* Order the read of the write pointer before any read of the
+	 * completion descriptors and of the RB contents it makes visible.
+	 */
+	dma_rmb();
+
 	/* W/A 9000 device step A0 wrap-around bug */
 	r &= (rxq->queue_size - 1);
 
-- 
2.53.0

