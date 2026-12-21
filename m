Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874293;
	b=DWpmMNIkznzEQQAzHAkGOoFXEkQk+zoESZjbYsd7MJGqiMJptJMBceXCy7+jNamIfvYS
	 poeAoT2PRSoc+Js9TJb7nDz+mnBpk/cT15F1PzFL4CCBAN8YQr0UK0gv48/kSXqJcTCDH
	 ZSm5tvdXQjzJtAvpitcZ+rOc1rac5dxwr27FRk433fK9B+d3vOvp8ufnUd/PLxKLXDP9I
	 8Mtoi2LmwATwXVPsHuYQ6D0ACz72V4IXqTSNE+v70+ZPFlQJpnEuvxs/WAiMUIFwkujUo
	 QPUmv6okUNwf4I22EuySI6tArtEyjv4wScts2vurrc/LkUf7G8gEy1rREnNoFM5CAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=edeFsPdlpbi2sRrsJ6WboAEXAraelAP/+7ZDOdWV+kQ=;
	b=fklQFD9733iBKKWEH+ua1acg8mrV8wKLejrg8+p0RFYzF0r7vZY8Oj130mYW4VJIZon9
	 DF1NPnAln7SuiaGrcaV5OPvRyerrTr4DmcdMj2r9O2uSPShawZsaiD3DGylPkrpXOqAGW
	 hrbY0vSB2Au7OXkNKHucd88ZuvEoy+6C+SclE/HobEETvum5XYTECRb+fbnjDSMrrGp6o
	 G+B4CgvEoFRnZqKpcz9CT2+nTp/f8vzhOS76d7EBEGMW+z14g8hDG52eVHmsxIwDPpVxR
	 W2lxJS7q5Qoyc37DJba2OJvVrLn0Y/b7RE6Mxp/aKLq93RioOP7hfwTURLPFHKHfJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjZLCyWh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE56609AACE;
	Mon, 21 Dec 2026 17:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjZLCyWh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166E31F000D9;
	Mon, 21 Dec 2026 17:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874292;
	bh=edeFsPdlpbi2sRrsJ6WboAEXAraelAP/+7ZDOdWV+kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jjZLCyWhdtMLaINuOACHJKsaM3XaI190Yw1Er232K9GkSr3mXXb3+MuPdIGDq0E9n
	 ih5Nb5vzWYJMF6d7pdI7bdWF4WefTg0FqVFxNRtXyfysNUTms8F6sZoKW1r6+iJwgy
	 PTBwu2GdcyA1eArswAQZbqTEX5zZH7iAjX83cgM/FkmcyCJOCGMW6UmFPRXNwUPPy2
	 8hoSR7D0ic1NNChKEY55jawutKCSOcrHtBHfhEAy9X3Scmm1Sc8LpXCjCaFfPJsljg
	 R5C8ByR1RIhH6H+q5Y/1Im5P9mJbGdK28JTmL7smhll5rT/BHyEGemaUXwPxmHCk7J
	 W35N8QPQVwKUw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Frank Li <Frank.Li@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] spi: ingenic: remove dmaengine_desc_free()
Date: Mon, 21 Dec 2026 11:58:19 -0500
Message-ID: <20261221171316.1184659-584-sashal@kernel.org>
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

From: Frank Li <Frank.Li@nxp.com>

[ Upstream commit 69338914b1d98d2c0dcd6e9617c56907a1b3e2db ]

dmaengine_desc_free() is designed for DMA_CTRL_REUSE. If DMA_CTRL_REUSE
is not set, dmaengine_desc_free() will return -EPERM.

	if (!dmaengine_desc_test_reuse(desc))
		return -EPERM;

So calling dmaengine_desc_free() does nothing.
dmaengine_terminate_(a)sync() will free all already allocated descriptors.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260929190621.3516424-1-Frank.Li@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# spi: ingenic: remove dmaengine_desc_free(): backport review for 7.3.6

The commit message calls this a cleanup ("calling dmaengine_desc_free()
does nothing"). On this hardware the second removed call is also a use-
after-free read. On Ingenic SoCs, `dmaengine_terminate_async()` frees
`rx_desc` immediately. The old code then reads `rx_desc->flags` from
that freed memory, and with slab poisoning on it calls a garbage
function pointer.

## Phase 1: Commit message

- **1.1** Record: subsystem `spi: ingenic:`; verb "remove"; claimed
  intent is to drop no-op `dmaengine_desc_free()` calls.
- **1.2** Record: Signed-off-by Frank Li (author) and Mark Brown (SPI
  maintainer); Link:
  patch.msgid.link/20260929190621.3516424-1-Frank.Li@oss.nxp.com. There
  is no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3** Record: the message says `dmaengine_desc_free()` only works
  for `DMA_CTRL_REUSE` descriptors and returns -EPERM otherwise, and
  that terminate_(a)sync already frees every descriptor. It does not
  mention the freed-memory access.
- **1.4** Record: this is a hidden bug fix. In `spi_ingenic_dma_tx()`
  the removed call runs right after
  `dmaengine_terminate_async(ctlr->dma_rx)`, which frees `rx_desc`
  synchronously on dma-jz4780 (Phase 5).

## Phase 2: Diff analysis

- **2.1** Record: one file, `drivers/spi/spi-ingenic.c`, +1/−4.
  Functions touched: `spi_ingenic_prepare_dma()` and
  `spi_ingenic_dma_tx()`. A single-file surgical change.
- **2.2** Record:
  - **Hunk 1** (`dma_submit_error` path): the old code called
    `dmaengine_desc_free(desc)`, a no-op because REUSE is never set, and
    then returned an error. The new code just returns the error.
    Behaviour is unchanged. `vchan_tx_submit()` never fails, so the path
    is effectively dead anyway.
  - **Hunk 2** (tx prep failure path): the old code ran
    `dmaengine_terminate_async(dma_rx)` (which frees `rx_desc`) and then
    `dmaengine_desc_free(rx_desc)` (which reads `rx_desc->flags`). The
    new code only runs the terminate.
- **2.3** Record: memory safety, a use-after-free read.
  `dmaengine_desc_free()` evaluates `tx->flags & DMA_CTRL_REUSE` (bit 6,
  0x40). `flags` sits at offset 4 of `struct dma_async_tx_descriptor`.
  - Normally the stale flags read gives -EPERM and nothing else happens.
  - KASAN reports a slab-use-after-free.
  - With slab poisoning (0x6b bytes), bit 6 is set, so the code calls
    `desc->desc_free`, which holds a poison pointer. That is an oops.
    This is my own reasoning from the struct layout and was not
    reproduced.
- **2.4** Record: the fix is obviously correct. It only deletes calls
  that cannot do anything legitimate, because the driver never sets
  REUSE. Regression risk is effectively zero.

## Phase 3: Git history

- **3.1** Record: `git blame` puts all the removed lines in
  ae5f94cc00a7f ("SPI: add Ingenic JZ47xx driver."), first in v5.16. The
  buggy code has been present since then.
- **3.2** Record: there is no Fixes: tag. The effective origin is
  ae5f94cc00a7f, which is in this tree.
- **3.3** Record: the file's history in this tree runs up to
  3974a585be78a. Upstream, bb308b27016c9 (rx-request error path) sits
  between this tree and the fix, but it touches a different hunk. The
  fix is standalone (series of 1/1).
- **3.4** Record: Frank Li (NXP) sent the same cleanup to other drivers:
  0f6be986ad0eb (i2c: imx-lpi2c) and 71a77ab76e741 (net: allwinner).
  None of them depend on each other.
- **3.5** Record: no dependencies. `git apply --check` of the upstream
  diff succeeds on v7.3.6.

## Phase 4: Mailing list

- **4.1** Record: `b4 dig` found a single revision, v1 [PATCH 1/1],
  dated 2026-09-29. The thread holds only the patch and Mark Brown's b4
  "Applied" reply. There was no review discussion, no NAK and no stable
  nomination.
- **4.2** Record: sent To: Mark Brown, Cc: Vinod Koul (dmaengine
  maintainer), linux-spi, imx and LKML. The SPI maintainer applied it.
- **4.3** Record: no bug report; there is no Reported-by or Link: to
  one.
- **4.4** Record: sibling per-driver patches exist (Phase 3.4); each is
  independent.
- **4.5** Record: a `lei` search turned up no stable-list discussion.
  That search may simply have missed, so this is unverified.

## Phase 5: Code semantics

- **5.1** Record: functions touched are `spi_ingenic_prepare_dma()` and
  `spi_ingenic_dma_tx()`.
- **5.2** Record: `spi_ingenic_dma_tx()` is called from the transfer_one
  path (line 250) when `can_dma` allows DMA. That covers every DMA SPI
  transfer on these SoCs.
- **5.3** Record: `dmaengine_terminate_async()` calls
  `device_terminate_all` directly, which is
  `jz4780_dma_terminate_all()`. That function then:
  - collects every descriptor list with `vchan_get_all_descriptors()`,
    including `desc_submitted`, where `rx_desc` sits after submit;
  - frees each descriptor through `vchan_dma_desc_free_list()` →
    `vchan_vdesc_fini()` → `jz4780_dma_desc_free()` → `kfree()`. The
    free is synchronous.
- **5.4** Record: the bad path runs only when tx descriptor preparation
  fails after rx succeeded. The realistic trigger is a `GFP_NOWAIT`
  failure of `kzalloc` or `dma_pool_alloc` in `jz4780_dma_desc_alloc()`,
  i.e. memory pressure on small embedded boards. The descriptor-count
  limit cannot trigger it, because `can_dma` caps the length using
  `max_sg_burst`. The path is reachable from ordinary SPI I/O, but
  rarely.
- **5.5** Record: the jz4780, x1000 and x1830 SPI nodes in the DTs use
  `ingenic,*-dma` controllers, and all of those are handled by dma-
  jz4780.c. So the synchronous free applies on every supported board.

## Phase 6: This tree

- **6.1** Record: this is v7.3.6, and both removed calls are present at
  lines 168 and 189.
- **6.2** Record: clean apply.
- **6.3** Record: there is no other fix for this here. None of the
  sibling patches are in v7.3..HEAD.

## Phase 7: Subsystem

- **7.1** Record: SPI controller driver for Ingenic MIPS SoCs.
  Criticality: PERIPHERAL (driver-specific, embedded).
- **7.2** Record: low activity; only a handful of commits to this file
  since 2021.

## Phase 8: Impact and risk

- **8.1** Record: affects users of Ingenic JZ47xx, X1000 and X1830 SPI
  with DMA.
- **8.2** Record: needs a tx descriptor allocation failure after rx
  succeeded. That is rare, not directly controllable by unprivileged
  users, and depends on memory pressure.
- **8.3** Record: KASAN UAF report, or an oops when slab poisoning is
  on. The probability is low but the failure is a crash. Severity:
  MEDIUM.
- **8.4** Record: benefit is low to moderate, since this is a UAF on an
  error path. Risk is effectively none, since it only deletes calls that
  do nothing on this hardware. The ratio is favourable.

## Phase 9: Synthesis

**For backporting:**
- It removes a real use-after-free read of a just-freed descriptor,
  present since v5.16.
- The change is tiny (−4/+1), applies cleanly, has no dependencies and
  was applied by the SPI maintainer.

**Against backporting:**
- The commit is framed as a cleanup and has no bug report.
- The trigger is rare (an allocation failure) and the driver is niche.

**Unresolved:**
- No reproduction or KASAN log exists.
- The slab-poison crash scenario is inferred from code, not observed.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (trivially correct deletion; in
   mainline/next since next-20261001).
2. Fixes a real bug: PASS (the UAF read of `rx_desc` on the tx-failure
   path).
3. Important issue: PASS, marginally (memory-safety bug; crash under
   poisoning; rare trigger).
4. Small and contained: PASS (5 lines, one file).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (`git apply --check` succeeds).

**Exception categories:** none apply.

**Decision:** this is a zero-risk, tiny change that removes a genuine
use-after-free on an error path in code present since v5.16. The benefit
is modest but the risk is nil, so I lean YES.

## Verification
- [Phase 1] Read the upstream commit 69338914b1d98 (`git show`): tags
  are only the two SoBs and the Link.
- [Phase 2] `include/linux/dmaengine.h:1735-1747`:
  `dmaengine_desc_free()` reads `tx->flags`, returns -EPERM unless REUSE
  is set, and otherwise calls `desc->desc_free`. `DMA_CTRL_REUSE` =
  1<<6. `flags` is the second field of `struct dma_async_tx_descriptor`
  (line 624).
- [Phase 3] `git blame -L 160,192`: the removed lines come from
  ae5f94cc00a7f, which `git describe --contains` places in the v5.16
  merge window.
- [Phase 3] `git log v7.3..HEAD` for this file and the sibling drivers'
  files: nothing related.
- [Phase 3] `git show bb308b27016c9`: an independent hunk in
  `spi_ingenic_request_dma()`, not needed.
- [Phase 3] Upstream siblings 0f6be986ad0eb and 71a77ab76e741 exist and
  are independent.
- [Phase 4] `b4 dig -a`: single v1 1/1. `b4 dig -m`: the thread has 2
  messages (patch plus Mark's Applied). Vinod Koul was on Cc.
- [Phase 4] `lei` search for stable discussion: no results (UNVERIFIED
  whether any exists).
- [Phase 5] `drivers/dma/dma-jz4780.c:574-598`: `terminate_all` collects
  all lists and frees them synchronously. `virt-dma.h:185-195` shows
  `desc_submitted` is included. `virt-dma.c:112-120` with `virt-
  dma.h:116-129` shows `desc_free`/`kfree` is reached when REUSE is
  clear. `jz4780_dma_desc_free()` calls `kfree(desc)`.
- [Phase 5] `jz4780_dma_desc_alloc()` uses `GFP_NOWAIT` for both
  allocations, so a NULL return from prep is possible.
  `spi_ingenic_can_dma()` bounds `len` by `max_sg_burst`.
- [Phase 5] DTs `jz4780.dtsi`, `x1000.dtsi` and `x1830.dtsi`: the SPI
  nodes use `ingenic,*-dma` controllers, all matched in `dma-
  jz4780.c:1106-1118`.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` of the
  upstream diff passes.
- UNVERIFIED: the oops under slab poisoning comes from code reasoning
  about the 0x6b pattern having bit 6 set; it was not run.

I couldn't delete the scratch directory `/tmp/ingenic-dig`, which holds
the downloaded lore thread. The safety check blocked it because it had
become the working directory. You can remove it with `rm -r
/tmp/ingenic-dig`.

**YES**

 drivers/spi/spi-ingenic.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/spi/spi-ingenic.c b/drivers/spi/spi-ingenic.c
index adcf85bccbcc0..65a7be2c70a19 100644
--- a/drivers/spi/spi-ingenic.c
+++ b/drivers/spi/spi-ingenic.c
@@ -164,10 +164,8 @@ spi_ingenic_prepare_dma(struct spi_controller *ctlr, struct dma_chan *chan,
 	cookie = dmaengine_submit(desc);
 
 	ret = dma_submit_error(cookie);
-	if (ret) {
-		dmaengine_desc_free(desc);
+	if (ret)
 		return ERR_PTR(ret);
-	}
 
 	return desc;
 }
@@ -186,7 +184,6 @@ static int spi_ingenic_dma_tx(struct spi_controller *ctlr,
 					  &xfer->tx_sg, DMA_MEM_TO_DEV, bits);
 	if (IS_ERR(tx_desc)) {
 		dmaengine_terminate_async(ctlr->dma_rx);
-		dmaengine_desc_free(rx_desc);
 		return PTR_ERR(tx_desc);
 	}
 
-- 
2.53.0

