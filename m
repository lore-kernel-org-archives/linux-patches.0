Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873472;
	b=Rzqv9Vw+kqkiKWMHckgEqzPJvXB6znEDGozbnOv6J0vwIesPJ3oV3JzVdQmuyXTQio5i
	 r550t87qb1+rdZ+DkN9wOiITcfycgdpC0mRisZNNLWivdxWFEXNCnocOldTIe+v+S9T1w
	 LZ/G07Xo+kiyRNwbz0tsmBJ9tPSzFxY/ssk3z23M1R7dfKU+9Q85xTJ0n8pdN+ZQXuDQ1
	 85QBqoQP60RtVOI/9CHkff+kg75NmgLCczMeaDF8W5Z3ghDlBiuWyz8PqAa/3d24XE3Zd
	 5g6kfV6O3k3vCBShAD/u9l+Eid+YFE71VdgvaMR2CCcBMU9GFj/KBf0MCyqcj+ZEaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=taPJmgSxQzQ8vYj1YErdRiWAiaILx1m6sTsa7vWXk9E=;
	b=2bpQjIMzSX3y4M/g2QDqyJKyhfEbHIduJ2c0R0OZX9LmEInkRS9e+iUrHP1FFT3uBklG
	 NiDvtdRHx4QRm5UTcV19dQ4eM2oZLdIaepFryNtm3h6b7f6Kp3Yf6W2j0SS5eO16VEDFB
	 7t+Z8L8FxKL2ZkPRegODMsbRU8ARfe5k4tpR5DvWmpD+fS0cxcrPMBYc+h2sB1Y4hstvS
	 TFoEiNfrR4cVNqgaVqkQcaufWTc9lZVp2xYQai2GtUfkfxs31XiEmTMUp6PGsxj3mJ/H2
	 HOJyrFPoegwoGSHlxRR1Vktk8EhjoTjy+b2v6LGgGHHbRoVm4F8P7CSwbNkS5UmLNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBmaObEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1596072072;
	Mon, 21 Dec 2026 17:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBmaObEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A8D1F000DB;
	Mon, 21 Dec 2026 17:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873472;
	bh=taPJmgSxQzQ8vYj1YErdRiWAiaILx1m6sTsa7vWXk9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DBmaObEgowq5ibipRTFCxmB32cQ2sGonTsRUpd4yzVDzr6VweVU8GVBr5o22hrqF9
	 5DkHVaqQEyV5MACGb3r8GOUhhUySub6oqAXZzIyL27TWrg9SNtOfEVN7nYu30fH5UK
	 6Z9+/IaBkx11inPcIx08VrzklIBEfqitA6pbGZUXjFeOHLwb3vFiyFMT/zTu6GES1x
	 lRC2BRYlQgicg4ihsROFVSahKiMpZ7fVftIs7Stt0Gl9NEQrO22QAoTTBRWs6rSLz0
	 5K0RqvyztpMYKhTnm26MWTjuIBObKYse87Ae2CihZlIw58dlzenRkxDhiesCOngz0t
	 pPum2xpr0ZVNw==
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: iwlwifi: pcie: fix TSO page leak in iwl_pcie_prep_tso()
Date: Mon, 21 Dec 2026 11:51:02 -0500
Message-ID: <20261221171316.1184659-147-sashal@kernel.org>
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

[ Upstream commit e9531438f55097aa9f5f37e495b799803afe71b1 ]

iwl_pcie_prep_tso() obtains a TSO header page via
iwl_pcie_get_page_hdr(), which stores the page in skb->cb
and increments its internal reference count.
If skb_to_sgvec() or dma_map_sgtable() then fails, the
function returns NULL without calling iwl_pcie_free_tso_pages()
or otherwise dropping the page reference and/or DMA mapping.

Fix this page leak.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260922144819.9f5a0b76e75e.Ic7d2303cb85a6de5158a713f57d4366c7b0d93b0@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Analysis of e9531438f5509 ("wifi: iwlwifi: pcie: fix TSO page leak in
iwl_pcie_prep_tso()") for the local v7.3.6 tree**

## Phase 1: Commit message forensics
- **1.1 Subject:** subsystem `wifi: iwlwifi: pcie`; verb "fix"; it fixes
  a leaked TSO header page reference when `iwl_pcie_prep_tso()` fails.
- **1.2 Tags:** the author's SoB (Emmanuel Grumbach, a long-time iwlwifi
  developer); the iwlwifi maintainer's SoB (Miri Korenblit); a `Link:`
  to patch.msgid.link. There is no Reported-by, Tested-by, Reviewed-by,
  Fixes: or Cc: stable.
- **1.3 Body:** `iwl_pcie_get_page_hdr()` stores the TSO page in
  `skb->cb` and takes an internal reference. If `skb_to_sgvec()` or
  `dma_map_sgtable()` then fails, the function returns NULL and the
  reference is never dropped. The result is a page leak, plus the page's
  DMA mapping, which is only removed when the refcount reaches zero.
- **1.4 Hidden fix?** No, this is an explicit resource-leak fix.

## Phase 2: Diff analysis
- **2.1 Scope:** one file, gen1_2/tx.c, +11/−2, in `iwl_pcie_prep_tso()`
  only. It is a single-function surgical fix.
- **2.2 Change:** the two `return NULL` statements after the page is
  obtained become `goto err_cleanup`. That label calls
  `iwl_pcie_free_tso_pages(trans, skb, cmd_meta)` and returns NULL.
- **2.3 Mechanism:** a refcount/resource leak on an error path.
- **2.4 Quality:**
  - `iwl_pcie_free_tso_pages()` (tx.c:227) sets the `skb->cb` page
    pointer to NULL first, then drops the page references.
  - `cmd_meta->sg_offset` is still 0 at this point, because every caller
    zeroes `out_meta` (tx.c:2200, tx-gen2.c:772). So no attempt is made
    to unmap an sg table that was never mapped.
  - The per-CPU `p->page` still holds its own base reference, so the
    page is not freed under the allocator's feet.
  - Gen2's caller already calls `iwl_pcie_free_tso_pages()` in its own
    `out_err` (tx-gen2.c:349-350). Since the first call NULLs the
    pointer, the second call becomes a no-op rather than a double free.
  - Regression risk is very low.

## Phase 3: Git history
- **3.1 Blame:** `iwl_pcie_prep_tso()` and its skb->cb page refcounting
  came from 7f5e3038f0290 ("map entire SKB when sending AMSDUs", the
  v6.11 merge window). It was adjusted later by 38c8d02501c09
  (v6.11-rc4), 3640dbc1f75ce and bbb18f7e23a3f (v6.14-rc7). The gen1
  `out_err` path (tx.c:2310-2313) only calls `iwl_txq_gen1_tfd_unmap()`,
  never `iwl_pcie_free_tso_pages()`.
- **3.2 Fixes: tag:** none. Effectively the bug dates from 7f5e3038f0290
  (v6.11), which is in this tree.
- **3.3 Related:** recent neighbours in mainline are 90f99edd71697 and
  a552da3e4fd01 (not in this tree) and 0ba1b366185b7 (in this tree).
  None of them is a prerequisite. Upstream later reverted the gen1_2
  folder move (fb15d5e114151), but that does not matter here because
  this tree uses the gen1_2 path.
- **3.4 Author:** Emmanuel Grumbach is a long-standing iwlwifi
  developer. The patch went in through the iwlwifi maintainer, Miri
  Korenblit.
- **3.5 Dependencies:** none. `iwl_pcie_free_tso_pages()` already exists
  in this tree with the same semantics.

## Phase 4: Mailing list
- **4.1:** `b4 dig` places it as patch 07/15 of "[PATCH iwlwifi-next
  00/15] wifi: iwlwifi: updates - 2026-09-22". The thread has 16
  messages: the cover letter plus 15 patches, with no replies, NAKs or
  objections. Only one revision exists.
- **4.2:** it was posted by the iwlwifi maintainer to linux-wireless.
- **4.3 Bug report:** there is no report for the leak itself. However, a
  lore search found "kernel 6.13.3 WARNING: iwlwifi/pcie/tx.c:1889
  iwl_pcie_prep_tso" from 2025-02-18, on a Wireless-AC 9560 with iwlmvm,
  which is a gen1 device. That warning is the `WARN_ON_ONCE(orig_nents
  <= 0)` branch, which is one of the two leaking paths. So that error
  path has been reached on real hardware. Its root cause was fixed by
  bbb18f7e23a3f, but it shows the path is not merely theoretical.
- **4.4:** the patch is standalone; the other patches in the series are
  unrelated.
- **4.5:** no stable discussion found.

## Phase 5: Semantics
- **5.1 Function modified:** `iwl_pcie_prep_tso()`.
- **5.2 Callers:**
  - gen1 `iwl_fill_data_tbs_amsdu()` → `iwl_trans_pcie_tx()`. This is
    the per-packet TX hot path for A-MSDU TSO on 7000/8000/9000-series
    cards.
  - gen2 `iwl_txq_gen2_build_amsdu()`.
- **5.3 Callee:** `iwl_pcie_free_tso_pages()` walks the page chain,
  unmaps the sgt only when `sg_offset != 0`, and drops the page
  references.
- **5.4 Reachability:**
  - On gen1, `iwl_trans_pcie_tx()` `out_err` does not free the TSO
    pages. The skb then goes back to the op_mode and is freed, so the
    page reference is lost for good.
  - Any TCP traffic over A-MSDU can reach this path when the DMA mapping
    fails, for example under IOMMU or swiotlb exhaustion.
  - On gen2 the caller already cleaned up, so the leak there was only
    latent.
- **5.5 Similar patterns:** the gen2 `build_tx_amsdu` already has the
  equivalent cleanup.

## Phase 6: Local tree
- **6.1:** the buggy code is present at
  drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c:1869-1909 and has
  been since v6.11.
- **6.2:** `git apply --check` succeeds; hunk 1 applies at offset −8.
- **6.3:** no equivalent fix is already in this tree.

## Phase 7: Subsystem
- **7.1:** iwlwifi is IMPORTANT: Intel Wi-Fi is extremely common in
  laptops, and gen1 includes the 8265, 9260 and 9560.
- **7.2:** the driver is actively developed.

## Phase 8: Impact and risk
- **8.1 Who is affected:** users of gen1 iwlwifi PCIe devices
  (7000/8000/9000 series with iwlmvm) sending TSO traffic.
- **8.2 Trigger:** a DMA mapping failure or an `skb_to_sgvec` failure
  during A-MSDU TX. Each one is rare, but they happen under IOMMU or
  swiotlb pressure, and the WARN path has been seen in the wild. An
  unprivileged user cannot directly cause the mapping failure.
- **8.3 Failure mode:** each failure leaks a 4K page plus a live DMA
  mapping. These accumulate under repeated failures, and repeated
  failures are most likely exactly when mapping resources are already
  scarce. Severity MEDIUM.
- **8.4 Benefit vs risk:** moderate benefit for very low risk (11 lines,
  error path only, idempotent cleanup that is already used by gen2).

## Phase 9: Synthesis
- **For:**
  - It is a real leak of a page plus its DMA mapping on gen1 devices.
  - The fix is small, surgical and obviously correct, and it comes from
    the maintainer team.
  - It applies cleanly and has no dependencies.
  - The bug exists in this tree (since v6.11), and the error path has
    been hit on real hardware.
- **Against:**
  - The trigger is rare, there is no direct report of the leak, and it
    is not a crash.
  - The fix is partial: other failures in gen1
    `iwl_fill_data_tbs_amsdu()` after prep_tso succeeds still go to an
    `out_err` that does not free the TSO pages. That does not make this
    fix wrong.
- **Stable rules:**
  1. Correct: PASS, verified by reading the code; it is in
     mainline/next.
  2. Real bug: PASS.
  3. Important: PASS, borderline. It is a hot-path resource leak, rarely
     triggered.
  4. Small: PASS (+11/−2).
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** none applies.

## Verification
- [Phase 1] Read the commit via `git show e9531438f5509`: tags are as
  listed above, no Fixes:/Reported-by.
- [Phase 2] Read `iwl_pcie_get_page_hdr()`, `iwl_pcie_free_tso_pages()`
  and `iwl_pcie_prep_tso()` in the local tree. Confirmed that the
  internal reference is taken, the error returns skip it, and the
  cleanup NULLs `skb->cb` first.
- [Phase 2] grep for memset of `out_meta`: zeroed at tx.c:2200 and tx-
  gen2.c:772, so `sg_offset == 0` on the error path.
- [Phase 3] `git blame` plus `git describe --contains`: 7f5e3038f0290 is
  from the v6.11 merge window, bbb18f7e23a3f from v6.14-rc7, and the
  gen1 `out_err` dates back to 2012/2020 commits.
- [Phase 3] `git merge-base --is-ancestor`: 0ba1b366185b7 is in the
  tree; 90f99edd71697 and a552da3e4fd01 are not, and neither is needed.
- [Phase 4] `b4 dig -a` and `-m`: patch 07/15 of the iwlwifi-next
  2026-09-22 series, single revision, no replies.
- [Phase 4] `lei q` for "iwl_pcie_prep_tso": found the original posting
  and the 2025 Fedora 6.13.3 WARN report on a 9560 (gen1).
- [Phase 5] Read tx-gen2.c: `out_err` at 349-350 already frees the TSO
  pages, so the new call is an idempotent no-op there. The gen1
  `out_err` at tx.c:2310-2313 does not free them.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` on the format-
  patch: clean, offset −8.
- UNVERIFIED: how often `dma_map_sgtable` actually fails in the field; I
  found no report of the leak itself.

The fix closes a real page-plus-DMA-mapping leak on the gen1 TX error
path. It is small, self-contained, obviously correct and applies cleanly
to this tree.

**YES**

 drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c b/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c
index ac6c82ba6f78b..21e1b41135dd2 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c
@@ -1894,18 +1894,27 @@ struct sg_table *iwl_pcie_prep_tso(struct iwl_trans *trans, struct sk_buff *skb,
 	/* Only map the data, not the header (it is copied to the TSO page) */
 	orig_nents = skb_to_sgvec(skb, sgt->sgl, offset, skb->len - offset);
 	if (WARN_ON_ONCE(orig_nents <= 0))
-		return NULL;
+		goto err_cleanup;
 
 	sgt->orig_nents = orig_nents;
 
 	/* And map the entire SKB */
 	if (dma_map_sgtable(trans->dev, sgt, DMA_TO_DEVICE, 0) < 0)
-		return NULL;
+		goto err_cleanup;
 
 	/* Store non-zero (i.e. valid) offset for unmapping */
 	cmd_meta->sg_offset = (unsigned long) sgt & ~PAGE_MASK;
 
 	return sgt;
+
+err_cleanup:
+	/*
+	 * Since cmd_meta->sg_offset is not set yet, iwl_pcie_free_tso_pages
+	 * will only free the page without unmapping the SG table (which hasn't
+	 * been successfully mapped yet anyway).
+	 */
+	iwl_pcie_free_tso_pages(trans, skb, cmd_meta);
+	return NULL;
 }
 
 static int iwl_fill_data_tbs_amsdu(struct iwl_trans *trans, struct sk_buff *skb,
-- 
2.53.0

