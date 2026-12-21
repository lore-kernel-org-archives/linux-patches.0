Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873546;
	b=VoY966HPAxn/USjzi/39zB4UABVxmnOOf1yArv7GKpqPDpl7qYeqFp6okS1yHkCAxpTk
	 +k7jzNM6l7GLC/kmdwQG2Yeut8Gyint1A9xLco0mlwaTTGoynytrWL6m5TyXAF5dzi+t2
	 UU/7M2L9Pz4c0CbvNSp1u43hbGu0XoDMKL0jiWDXYlPA0h2Rp3d5L5n8wABFRXvkoXtQj
	 +7Arqz5wryb1eBnaUDM/2Iu0vyQaf2OQZxAb0GGww55X7Wv9EWdSFGHciWtFqu2LK/nzX
	 HydiWX5QMpJg9EEn5q+gN232oPkkMZDNk41CntDsRRAQswR4O/NZZMmlvUt4IBDsBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0y4iuJ/PIkzqzEZm6KJcRak0WZoCd422ydHwjJnqhwg=;
	b=eJlj3ISSAZq+CbwTn4wo+1iLdH+wmM4fQegMO0Xd6Vo6ptHshw86BvsegbnXuLElMK6S
	 9r8kfgKxaz3HuwUFOOyzanNOoYu8HIVPSAwfruKmtPJ0g8jALjr347zHAbcsO5de1ilfM
	 6t7gHg38g4QBDKfdwnXkAun+M8bXrpQa6V3JeFxglsMwIiqULnp1wNLoG9L+UqUMMtsjV
	 kiMd54i+1BANhu32zsVSZojd+0bU3tLsITqrxyhaqI/eieY1AbbO9PBoIfON1L7kYYiuT
	 YiHdeBADuUo+ke10t6rFNXuXho7U0GUC6c8bgqORkswaeVYPXnJv2mDFMB4cgDjWOsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fn/7TD1c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7116606C898;
	Mon, 21 Dec 2026 17:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fn/7TD1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38D91F000D9;
	Mon, 21 Dec 2026 17:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873546;
	bh=0y4iuJ/PIkzqzEZm6KJcRak0WZoCd422ydHwjJnqhwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fn/7TD1cqT5Dguq7K1JyrThxdentj2fKtR+WdAh4yyAER3K4Cm0TKWVg+nDitufRQ
	 TBENY9bzGF4YEltIw5Ft54Pvo+8r5TeTWBnkxaOecT0IjwJQOa5P3LMHEMpjTnIqwY
	 KEAx4uXG5rkQBWu33fNE+McsRB8rPnlLB3aN4u/U8O2ohqCDImvFueQYhGJJzoQFgZ
	 VJQixaj3wZAj9djUuOhADNDKro943pSsuN1f8SrG+ih4qXXMWMqYievKZ4DocCXBBU
	 Cm6Qk8S3y650Ve7mZ460NvCr7lvwT0rcHeMA9eBH0uEV+2mhC7JkU/QVN9c4yevXPp
	 eW3oWTbcQCbtg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shahar Tzarfati <shahar.tzarfati@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: iwlwifi: mvm: validate BAID from FW
Date: Mon, 21 Dec 2026 11:51:43 -0500
Message-ID: <20261221171316.1184659-188-sashal@kernel.org>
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

From: Shahar Tzarfati <shahar.tzarfati@intel.com>

[ Upstream commit 5c0c0c189bc74c599cb6ed4a7ad8651c75994ecc ]

The BAID from the ADD_STA response is used to access mvm->baid_map[]
without an upper bound check.
Check and reject an invalid value.

Signed-off-by: Shahar Tzarfati <shahar.tzarfati@intel.com>
Link: https://patch.msgid.link/20260923160318.22624c6dfa10.I9a99a140ab72cb1790a03a130ae7c8aa93cfac01@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: wifi: iwlwifi: mvm: validate BAID from FW (upstream
5c0c0c189bc74) for the v7.3.6 tree

**Phase 1: Commit message**
- 1.1 Record: subsystem `wifi: iwlwifi: mvm`; verb "validate"; intent is
  to bound-check the BAID that firmware returns in the ADD_STA response
  before it is used to index `mvm->baid_map[]`.
- 1.2 Record: tags are the author's SoB (Shahar Tzarfati, Intel), Link:
  to the patch.msgid, and the SoB of iwlwifi maintainer Miri Korenblit.
  There is no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- 1.3 Record: the bug is that the BAID from the ADD_STA response indexes
  `baid_map[]` without an upper bound check. No crash trace or version
  information is given.
- 1.4 Record: this is not hidden; it is plainly a bounds-check fix for
  an out-of-bounds index.

**Phase 2: Diff**
- 2.1 Record: one file, `mvm/sta.c`, +6/-2 (two of those lines are the
  copyright year). It touches only `iwl_mvm_fw_baid_op_sta()`. It is a
  single-function surgical change.
- 2.2 Record: before the patch, `return u32_get_bits(status,
  IWL_ADD_STA_BAID_MASK)` could return 0..127. After it, the value is
  stored in `ret`, and if `start && ret >= ARRAY_SIZE(mvm->baid_map)`
  the function prints a rate-limited `IWL_FW_CHECK` error and returns
  -EINVAL.
- 2.3 Record: this is an out-of-bounds fix.
  - `IWL_ADD_STA_BAID_MASK` is 0x7F00 (`fw/api/sta.h:199`), so values up
    to 127 are possible.
  - `baid_map` is `[IWL_MAX_BAID]`, which is 32 (`mvm.h:1225`,
    `datapath.h:494`).
  - In `iwl_mvm_sta_rx_agg()` an out-of-range BAID reaches
    `baid_data->rcu_ptr = &mvm->baid_map[baid]`,
    `WARN_ON(rcu_access_pointer(mvm->baid_map[baid]))` and
    `rcu_assign_pointer(mvm->baid_map[baid], baid_data)`. That is an OOB
    read plus an OOB pointer write into the fields of `struct iwl_mvm`
    after the array: `drop_bcn_ap_mode`, then `cs_tx_unblock_dwork`, a
    `delayed_work` that holds a function pointer and a timer.
  - The stop path later reads and frees `baid_map[baid]` with the same
    bad index.
- 2.4 Record: the fix is obviously correct. It mirrors the identical
  existing check in sibling `iwl_mvm_fw_baid_op_cmd()` (`baid >=
  ARRAY_SIZE(mvm->baid_map)` at sta.c:2853). The -EINVAL return goes
  through the existing `baid < 0` → `out_free` path, which frees the
  preallocated `baid_data`, so nothing leaks.
  - Small residual risk: the check also applies to old-RX-API devices on
    start. If their firmware ever set BAID bits ≥ 32 on success, BA
    sessions would now be refused. I could not verify this; mainline
    carries the same risk.

**Phase 3: Git history**
- 3.1 Record: blame points to 0f3a4e480c6ab5 ("iwlwifi: mvm: refactor
  iwl_mvm_sta_rx_agg()", in v5.19 per `git describe --contains`). The
  unchecked BAID use goes back to the original new-RX-API reorder code,
  so it has been in this tree for many releases.
- 3.2 Record: there is no Fixes: tag. The functional origin is
  0f3a4e480c6ab5, which is present here.
- 3.3 Record: the patch is 14/15 of an iwlwifi-next series, "updates -
  2026-09-23". Sibling "validate from FW" hardening patches in that
  series include `ce9a74d575297` (mpdu len) and `e8fa92f169ff5` (TAS).
  None of them is a prerequisite; this patch is standalone.
- 3.4 Record: the author is an Intel iwlwifi developer, and the patch
  was applied by the iwlwifi maintainer.
- 3.5 Record: the only dependency is `IWL_FW_CHECK` with format args
  (568db7fd27fad), which is present in `fw/dbg.h:339`. `git apply
  --check` on v7.3.6 reports APPLIES.

**Phase 4: Mailing list**
- 4.1 Record: `b4 dig -a` finds only v1, [PATCH iwlwifi-next 14/15]. The
  `lei` thread query returned only the series patches, with no review
  replies, NAKs or stable discussion.
- 4.2 Record: the patch went to linux-wireless via the iwlwifi
  maintainer.
- 4.3 Record: not applicable; there is no bug report.
- 4.4 Record: other series members are features or independent hardening
  patches, and none is needed.
- 4.5 Record: no stable-specific discussion found.

**Phase 5: Semantics**
- 5.1 Record: `iwl_mvm_fw_baid_op_sta()` is modified.
- 5.2 Record: the call chain is `iwl_mvm_fw_baid_op()` →
  `iwl_mvm_sta_rx_agg()` → mac80211's AMPDU RX start. That runs every
  time a peer starts an RX block-ack session, a routine part of
  802.11n/ac/ax traffic. The STA path is taken when firmware lacks
  `BAID_ML_SUPPORT`.
- 5.3 Record: the callee is `iwl_mvm_send_cmd_pdu_status`, and the
  response status comes from firmware.
- 5.4 Record: the trigger is a firmware response (a bug or a compromised
  device), not a direct userspace input.
- 5.5 Record: the RX paths already bound-check BAID (`rxmq.c:655` has
  `WARN_ONCE(baid >= IWL_MAX_BAID)`), as does the cmd path. The ADD_STA
  path was the only unchecked consumer.

**Phase 6: Local tree**
- 6.1 Record: the tree is v7.3.6. The buggy code is present, identical
  to mainline's parent (sta.c:2795).
- 6.2 Record: the patch applies cleanly.
- 6.3 Record: there is no prior BAID fix in this tree (the BAID grep
  over v7.2..HEAD came back empty).

**Phase 7: Subsystem**
- 7.1 Record: Intel WiFi driver; IMPORTANT tier, given widely deployed
  laptop hardware.
- 7.2 Record: actively developed, with an ongoing firmware-input
  hardening effort.

**Phase 8: Impact and risk**
- 8.1 Record: affects users of iwlmvm devices (9000/22000-class hardware
  and older firmware without `BAID_ML_SUPPORT`).
- 8.2 Record: the trigger is firmware returning BAID ≥ 32. It is rare,
  and an unprivileged user cannot cause it directly.
- 8.3 Record: the failure is a kernel memory write past the array into a
  `delayed_work`, i.e. memory corruption. Severity is HIGH when it
  triggers.
- 8.4 Record: benefit is medium (hardening against memory corruption).
  Risk is very low (a 4-line check mirroring existing code). Precedent
  supports it: the analogous iwlwifi firmware-input OOB fixes (SMEM lmac
  parsing, and the mld "validate sta_mask before ffs()" fix that became
  CVE-2026-64255) were treated as stable/CVE material.

**Phase 9: Synthesis**
- For backporting:
  - It is a real OOB write path.
  - It is tiny and mirrors the existing check in the sibling function.
  - It applies cleanly.
  - The buggy code has been here since v5.19.
- Against backporting:
  - The trigger needs firmware misbehaviour.
  - Nobody has reported hitting it.
- Unresolved: whether old firmware ever sets the high BAID bits (I
  consider it unlikely).
- Stable rules checklist:
  1. Obviously correct: PASS.
  2. Real bug: PASS, an unchecked index into a 32-entry array with a
     7-bit value.
  3. Important: PASS, memory corruption when triggered.
  4. Small: PASS.
  5. No new features: PASS.
  6. Applies: PASS.
- Exception category: none applies; it stands as a plain bug fix.

**Verification**
- [Phase 1] Parsed tags from `git show 5c0c0c189bc74`. There is no
  Reported-by, Fixes or stable tag.
- [Phase 2] Confirmed the mask is 0x7F00 in `fw/api/sta.h:199`,
  `baid_map[IWL_MAX_BAID]` at `mvm.h:1225`, and `IWL_MAX_BAID` = 32.
  Read the OOB write sites in `iwl_mvm_sta_rx_agg()` and the fields
  after `baid_map`.
- [Phase 3] `git blame`: the line comes from 0f3a4e480c6ab5 (v5.19).
  `IWL_FW_CHECK` exists in `fw/dbg.h`. `git apply --check` succeeds on
  v7.3.6.
- [Phase 4] `b4 dig -a`: single v1, patch 14/15. The `lei` thread query
  found no replies or objections.
- [Phase 5] Read `rxmq.c`: the RX paths already bound-check BAID, and
  the cmd path does too (sta.c:2853).
- [Phase 6] `git describe HEAD` = v7.3.6; no related BAID fix found in
  v7.2..HEAD.
- [Phase 8] Precedent comes from the memory index: the iwlwifi SMEM OOB
  and mld sta_mask (CVE-2026-64255) records.
- UNVERIFIED: whether pre-9000 firmware sets BAID bits ≥ 32 in
  successful ADD_STA responses, which would be a regression trigger.
  Mainline has the same exposure.

The fix is a 4-line bounds check that closes an out-of-bounds pointer
write into `struct iwl_mvm`. It matches the checks already on the other
BAID consumers and applies cleanly to this tree.

**YES**

 drivers/net/wireless/intel/iwlwifi/mvm/sta.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/sta.c b/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
index 2d0811be73462..a66128a62546b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
 /*
- * Copyright (C) 2012-2015, 2018-2025 Intel Corporation
+ * Copyright (C) 2012-2015, 2018-2026 Intel Corporation
  * Copyright (C) 2013-2015 Intel Mobile Communications GmbH
  * Copyright (C) 2016-2017 Intel Deutschland GmbH
  */
@@ -2792,7 +2792,11 @@ static int iwl_mvm_fw_baid_op_sta(struct iwl_mvm *mvm,
 		if (WARN_ON(start && iwl_mvm_has_new_rx_api(mvm) &&
 			    !(status & IWL_ADD_STA_BAID_VALID_MASK)))
 			return -EINVAL;
-		return u32_get_bits(status, IWL_ADD_STA_BAID_MASK);
+		ret = u32_get_bits(status, IWL_ADD_STA_BAID_MASK);
+		if (IWL_FW_CHECK(mvm, start && ret >= ARRAY_SIZE(mvm->baid_map),
+				 "invalid BAID %d from FW\n", ret))
+			return -EINVAL;
+		return ret;
 	case ADD_STA_IMMEDIATE_BA_FAILURE:
 		IWL_WARN(mvm, "RX BA Session refused by fw\n");
 		return -ENOSPC;
-- 
2.53.0

