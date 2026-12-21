Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873227;
	b=r3vCU2MoslBgVD0XWe7bJ3WVPowr0UWWWPHWlro73cWAtBkLDKCCjSuCfSxPZy3F701P
	 97J0Zf1OQILPGt+li1Z9KeSym5N4pUaG/js+Pi7BfNqY+ajnLitRjWDWzsCFg890Gipfg
	 labl38l1/IJv1EuDzdyXL6QK8qttSwVd/Szau/A6pH7Xyl4np+D7Vhu/RR6ovftEGumTY
	 y9iajHRf88hQmiYCyZIU0NIUMWDxxeQ3k9VtJseB6XV0uu+OCTQhpZjBcXggaHIa43+4v
	 8EnE8LhYAVo0kDeHlgK0Io03GNLFnVwyZHUWmLdHGdW7FaZmgyBvhkkU89y9XjzYkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=F/UYd5RrGScd0qsVRGgcyAdvixtDoE7hLuikI7go/Kc=;
	b=PpimdrJLKQn6DGXos1+1wVod8+DaaKN1p/F1mn52KWTm6B9LswqN8M5SbDeCv6tFuEev
	 Z/f6GFuT9EJFnzDp79eYtUIkuXtk6V8XK6ikQyv9lskqZB1JnYrO3xrJprKBw72+a+o2L
	 G6rQ+9uLTXjIu6SG213BPGgkyEb07eWChWi07l7CyQQHLEG8cr+msIjoidY8OKvNHAmEl
	 w5IwkoU/RGeix+msLU+F227SuLCRvUcb/Rn6aXWIbvtMuU1x3jalBzZX7pESDiRp8MFdJ
	 p8a3IE1U412syA+76cqkxSEi5dXbC4mgyrALyqBpTvFMbMe9ROwyVbJewHXderGcrDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQpOhmt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3940A606A6AD;
	Mon, 21 Dec 2026 17:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQpOhmt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4E81F000DB;
	Mon, 21 Dec 2026 17:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873226;
	bh=F/UYd5RrGScd0qsVRGgcyAdvixtDoE7hLuikI7go/Kc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WQpOhmt2pS2DDbMJ+m5hhRMB7UaG3Afc67KgIXzm61qLer+zczOGLmq3jaXs/+BGD
	 HEt8mbtHg0umc6KXrKSXS/kEYXecu1x185KC5s6bagJM3mdav3Sm7ncuJyP6k+a/tV
	 aHkSBSLkso31d2xQ4OO5Q0z1LGP5MSFpVokRPTO0xVS/3wIC0O6KMIgV7ANu4ByHZ/
	 8ELG4NnC1OEL+lh9jSr32ImCZ+tDkwITKPy+YN9wuql0S0/la+8sI0ihWlQgOMANYB
	 vZ2sbpqfEbY1oUYUL4ERy2lHBpfqH0ec84oN5Oexg7FaqBtuxoLzLJ+P2N00zab7k5
	 qWjrjMpFwvnbQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: bestcomm: gen_bd: fix out-of-bounds access in PSC parameter lookup
Date: Mon, 21 Dec 2026 11:48:52 -0500
Message-ID: <20261221171316.1184659-17-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit a8d1f582fae8231bd0cf66164ef140cd410382d4 ]

The bcom_psc_params[] array has 6 entries (indices 0-5), but
bcom_psc_gen_bd_rx_init() checked against MPC52xx_PSC_MAXNUM which can
be 12 when CONFIG_PPC_MPC512x is set, allowing indices 6-11 to pass
and read past the array. The tx init function had no bounds check at
all.

A malformed device tree with a large cell-index could therefore trigger
an out-of-bounds read. The garbage initiator and ipr values would then
be used for MMIO writes via out_8(&bcom_eng->regs->ipr[...], ...),
potentially causing out-of-bounds MMIO accesses.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260915072608.57887-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a8d1f582fae82` to the checked-out Linux v7.3.6 tree**
(`1a0388846138e`). Its MPC5200 audio probe calls both BestComm helpers
with the same device-tree index before checking either result. The patch
makes both helpers reject an invalid index before reading the six-entry
table. It applies cleanly, cross-compiles for PowerPC, and passed a
boundary test for both helpers.

### Phase 1 — Commit message

- **1.1 Record:** `dmaengine: bestcomm: gen_bd` · `fix` · bound the
  receive and transmit PSC parameter lookups.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: Rosen Penev <rosenp@gmail.com>`, `Reviewed-by: Frank Li
  <Frank.Li@nxp.com>`, the `Link` below, and `Signed-off-by: Vinod Koul
  <vkoul@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, or stable `Cc` trailer. [Original submission](https://patc
  h.msgid.link/20260915072608.57887-1-rosenp@gmail.com)
- **1.3 Record:** The author identifies two defects. RX uses a platform
  limit that can exceed the table length. TX reads the table without
  checking the index. The message describes a possible invalid MMIO
  write and gives no observed crash, trace, or affected release.
- **1.4 Record:** This is an explicit bounds fix. The diff directly
  addresses both reads described in the message.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/dma/bestcomm/gen_bd.c`, with four
  lines added and one removed across two initialization helpers.
- **2.2 Record:** In `bcom_psc_gen_bd_rx_init()`, the rejection
  threshold changes from `MPC52xx_PSC_MAXNUM` to
  `ARRAY_SIZE(bcom_psc_params)`. In `bcom_psc_gen_bd_tx_init()`, the
  same check now precedes the first lookup. Both return `NULL` on
  rejection. [Local helper definitions](/home/sasha/linux-
  cve/drivers/dma/bestcomm/gen_bd.c:315)
- **2.3 Record:** The table has entries 0–5. With `CONFIG_PPC_MPC512x`,
  the old RX limit is 12, so it admits 6–11. TX lacks a guard in either
  configuration. Both reset routines subsequently use the retrieved
  initiator to index the 32-byte `ipr` register array. An invalid MMIO
  write is therefore possible if initialization reaches that write and
  the retrieved initiator is out of range. [Platform
  limit](/home/sasha/linux-
  cve/arch/powerpc/include/asm/mpc52xx_psc.h:27) · [Register
  definition](/home/sasha/linux-
  cve/arch/powerpc/include/asm/mpc52xx.h:92)
- **2.4 Record:** The checks precede task allocation and use the
  caller’s existing failure convention. The valid path retains the same
  lookup and arguments. Regression risk is low.

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `7ba6d6dc8d58` as introducing the
  six-entry table, RX check, and unchecked TX lookup in v2.6.27. The RX
  limit first widened in v2.6.34 through `e9cb0a49247e`. Both commits
  are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes` trailer to follow. The two origins
  above were independently verified against adjacent release tags.
- **3.3 Record:** Local file history shows the driver move, an SPDX
  edit, and `adec566b05288`, which changed descriptor clearing to
  `memset_io()`. None corrected the PSC lookups.
- **3.4 Record:** Rosen Penev has other DMA contributions, including
  BestComm changes. Local `MAINTAINERS` lists Vinod Koul as the DMA
  maintainer and Frank Li as reviewer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:7700)
- **3.5 Record:** Two nearby upstream commits, `152fd3f4a2456` and
  `1ff9bed1b5547`, split the table declaration and made the generic init
  helpers static, respectively. Neither is a prerequisite. The bounds
  patch applied and compiled against the local definitions without
  either cleanup.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v4 by patch ID. Its revision search
  found v2–v4, and a subject search recovered v1. Frank Li requested
  that v2’s changes be split, then specifically questioned v3’s omission
  of the TX check. V4 restored that check and received his review. An
  automated v4 comment flagged the placement of the pre-existing `struct
  psc;` declaration. The reviewed thread contains no NAK or stable
  nomination.
  [v1](https://patch.msgid.link/20260530030152.49759-1-rosenp@gmail.com)
  · [v2 review](https://lore.kernel.org/r/aqQncwl99bTdW3av@SMW015318/) ·
  [v3 review](https://lore.kernel.org/r/aqga2QY7UyRQuold@SMW015318/) ·
  [v4 thread](https://lore.kernel.org/r/20260915072608.57887-1-
  rosenp@gmail.com/)
- **4.2 Record:** `b4 dig -w` identified Koul, Li, `dmaengine`, and
  `linux-kernel` among the recipients. Li supplied the review and Koul
  confirmed mainline application.
- **4.3 Record:** The commit link leads to the patch submission.
  Searches found patch discussion but no independent incident report,
  hardware test result, or affected-user count.
- **4.4 Record:** The maintainer’s reply identifies the patch as 1/1.
  The earlier revisions are alternatives to the final patch, with no
  companion patch required.
- **4.5 Record:** Searches by stable list ID, stable recipient, subject,
  and table name found no stable-specific discussion. This did not
  affect the recommendation.

### Phase 5 — Code semantics

- **5.1 Record:** The only modified functions are
  `bcom_psc_gen_bd_rx_init()` and `bcom_psc_gen_bd_tx_init()`.
- **5.2 Record:** A checkout-wide C-source search found one direct
  caller of each, `mpc5200_audio_dma_create()`. It calls RX, then TX,
  then tests both task pointers. **An RX rejection alone cannot protect
  TX.** [Call sequence and error handling](/home/sasha/linux-
  cve/sound/soc/fsl/mpc5200_dma.c:353)
- **5.3 Record:** Each wrapper passes its table values to the
  corresponding generic initializer. That initializer allocates a task,
  saves the initiator and priority, and calls reset. Both resets use the
  saved values in `out_8()`. [RX write](/home/sasha/linux-
  cve/drivers/dma/bestcomm/gen_bd.c:151) · [TX write](/home/sasha/linux-
  cve/drivers/dma/bestcomm/gen_bd.c:235)
- **5.4 Record:** The MPC5200 I²S and AC’97 platform probes both call
  `mpc5200_audio_dma_create()`. It checks the presence and length of
  `cell-index`, reads its value, and passes it to both helpers without a
  range check. With the patch, an invalid index reaches the caller’s
  existing `-ENODEV` path. This establishes device-probe reachability.
  No ordinary unprivileged userspace trigger was verified. [Property
  handling](/home/sasha/linux-cve/sound/soc/fsl/mpc5200_dma.c:337) ·
  [I²S probe](/home/sasha/linux-cve/sound/soc/fsl/mpc5200_psc_i2s.c:171)
  · [AC’97 probe](/home/sasha/linux-
  cve/sound/soc/fsl/mpc5200_psc_ac97.c:269)
- **5.5 Record:** RX and TX account for all accesses indexed by
  `psc_num` in this table. Nearby BestComm FEC and ATA register writes
  use fixed initiator constants.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, and the
  Makefile confirms 7.3.6. Both faulty lookups are present in its
  source.
- **6.2 Record:** `git apply --check --verbose` accepted the exact
  upstream diff. Both hunks matched four lines earlier in the local
  file. No edit or prerequisite was needed.
- **6.3 Record:** Inspection of the current helpers, the caller, and
  path-limited history found no equivalent guard.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL.** The affected code is the Freescale
  MPC5200 BestComm DMA driver, reached here through PSC audio. Both
  audio configurations select `PPC_BESTCOMM_GEN_BD`. [Audio
  Kconfig](/home/sasha/linux-cve/sound/soc/fsl/Kconfig:227) · [BestComm
  Kconfig](/home/sasha/linux-cve/drivers/dma/bestcomm/Kconfig:6)
- **7.2 Record:** The last 20 local BestComm changes show intermittent
  maintenance. The most recent change to `gen_bd.c` in this checkout was
  the unrelated 2021 descriptor-clearing fix.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified population is systems probing MPC5200
  BestComm PSC audio. The RX mismatch additionally requires
  `CONFIG_PPC_MPC512x`; the TX defect is independent of that option.
- **8.2 Record:** The trigger is an out-of-range firmware-supplied PSC
  index during device probe. The call sequence requires no race. Its
  frequency in deployed device trees is unknown.
- **8.3 Record:** **HIGH** for the affected probe path. The out-of-
  bounds table read follows directly from the code. An unintended MMIO
  write is a conditional consequence. No hardware corruption or system
  crash was verified.
- **8.4 Record:** The benefit is eliminating a reachable memory-safety
  fault before hardware initialization. The risk is low because both
  checks derive from the actual table length, preserve valid ports, and
  use error handling the caller already implements.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the verified probe
  path, both defects in local source, subsystem review, clean
  application, a PowerPC cross-build, and passing boundary tests. The
  limiting factors are the platform-specific exposure and lack of a
  documented field incident. Hardware behavior after an erroneous MMIO
  access remains unverified.
- **9.2 Record:** The six requested criteria were checked against the
  local rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both patched wrappers passed
valid- and invalid-index checks. Driver and callers cross-compiled for
PowerPC. |
| Fixes a real bug affecting users | PASS | Both audio probes pass a
firmware value to the unchecked TX lookup. |
| Important issue | PASS | Out-of-bounds read feeding hardware register
programming. |
| Small and contained | PASS | One file, two helpers, +4/−1 lines. |
| No new feature or API | PASS | Existing signatures and `NULL` failure
convention are preserved. |
| Applies to this tree | PASS | Exact upstream diff passed the forward
applicability check. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness fix.
- **9.4 Record:** The standalone patch is suitable for the checked-out
  v7.3.6 tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe HEAD`, the Makefile, and `git show -s
--format=fuller` for the candidate. These established the target,
subject, body, author, committer, and trailers. The matching project
directory had no memory index. |
| 2 | Inspected the upstream diff and numstat, local table, both
wrappers, both resets, and the PowerPC register and limit definitions.
Verified the line counts, both guard changes, and conditional MMIO
consequence. |
| 3 | Ran line-limited blame on the wrappers, table, and platform limit.
Checked ancestry against HEAD and adjacent release tags. Read path-
limited file and author histories, the nearby diffs, and `MAINTAINERS`.
|
| 4 | Ran `b4 dig` in lookup, revision, recipient, and mbox modes. Read
the archived revisions and replies and searched for related reports and
stable-list messages. Direct web fetches failed. b4 recovered the
archive evidence, including after initializing its configuration for the
supplemental searches. |
| 5 | Semcode was unavailable. Used `git grep` and direct source
inspection to verify callers, probe ordering, property handling, error
propagation, reset operations, and sibling driver patterns. |
| 6 | Checked the upstream diff with `git apply --check --verbose`,
applied it without fuzz to a disposable source copy, and checked local
history for an equivalent change. |
| 7 | Inspected the BestComm and audio Kconfig entries, Makefiles, and
the last 20 path-limited BestComm commits. |
| 8 | Cross-compiled the patched driver, shared DMA caller, and both
audio probe objects. After correcting the initial test configuration,
verified that `PPC_MPC52xx`, `PPC_MPC512x`, both audio drivers, and
`PPC_BESTCOMM_GEN_BD` were enabled together. A separate host test using
the patched wrapper bodies and stubbed hardware callees verified correct
forwarding for all six valid IDs and rejection of all eight invalid test
cases before delegation. |
| 9 | Compared the evidence with the local stable rules. Removed the
disposable build and test files and verified the reviewed driver files
were unchanged. Initial sandbox launches had failed from temporary inode
exhaustion; the checks subsequently completed. |

**Unverified:** No physical-board run, field-incident count, observed
hardware corruption, or unprivileged trigger was established. The
decision rests on the verified out-of-bounds lookup in the local probe
path.

**YES**

 drivers/dma/bestcomm/gen_bd.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/bestcomm/gen_bd.c b/drivers/dma/bestcomm/gen_bd.c
index 61b5746e1a972..7bbe9cd7b39ce 100644
--- a/drivers/dma/bestcomm/gen_bd.c
+++ b/drivers/dma/bestcomm/gen_bd.c
@@ -321,7 +321,7 @@ static const struct bcom_psc_params bcom_psc_params[] = {
 struct bcom_task * bcom_psc_gen_bd_rx_init(unsigned psc_num, int queue_len,
 					   phys_addr_t fifo, int maxbufsize)
 {
-	if (psc_num >= MPC52xx_PSC_MAXNUM)
+	if (psc_num >= ARRAY_SIZE(bcom_psc_params))
 		return NULL;
 
 	return bcom_gen_bd_rx_init(queue_len, fifo,
@@ -342,6 +342,9 @@ EXPORT_SYMBOL_GPL(bcom_psc_gen_bd_rx_init);
 struct bcom_task *
 bcom_psc_gen_bd_tx_init(unsigned psc_num, int queue_len, phys_addr_t fifo)
 {
+	if (psc_num >= ARRAY_SIZE(bcom_psc_params))
+		return NULL;
+
 	struct psc;
 	return bcom_gen_bd_tx_init(queue_len, fifo,
 				   bcom_psc_params[psc_num].tx_initiator,
-- 
2.53.0

