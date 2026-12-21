Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875193;
	b=Yxio8F69pxwDFtRr2Sr7yxQVFazlKIMjVaOPFcU4/Q5cECDeK+MnFK4EUcx25Ne4BUeG
	 Yg4qYXfflGguDNiAy8+5etHli25jnndnGjESGraldo2yU4ECj0YvlNalQvsZey4Fn0hXn
	 JaWx5DQSfqPUffkQA52XKu2i272fA9U/mdJVibBgobNZ1ML1a+8YvSVH1qNuuoWSgTbqq
	 /Nretv1ryP1fidiq69DEJlJNNQmJtKbOc14JaTVr0U5MfSSYtxYqxoKgqM8InoRN+Zf0i
	 s4tcyaopgx/UKChdiGYHUz6AW8uutuehLj//vRVZzujI5QtzR6+yR1F+1BKehYDErrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=awdRwdIdjmkfwsgA4VkwGswwb85f9zk349bJncTueNg=;
	b=GITQf3/OxWtMWeZ2Br/aJ0oW9CeJJWagD0wjNRO1axoa+1W6Oz1TS1QrwRA9zl/zHYzS
	 yWp8g6egjATkfpEgrWAqs/d9XetMH4cIeDn3SqV8xKNGMYGtVb4PcLj2qRfc4oV5cXjhM
	 ho8JGXmCn2yF511Gs1AE97lqrldKqOUOsP+9ayz9O+ePZtk4fu6XfHiptBzciX9iwiPRc
	 bGc/4VI1PLfuwX+JjSbFrmO3AD8McYtaV1Mxx1K0yaA8Icp0Xsc3GM9r9NecL5CD+juER
	 PCv/cRpTK9rtZXulBNuwYvmCHJuSmD6c2PON0/+PFjDweF36xXyBZX8Zk80ZoYnE/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAElE80X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7595260D0469;
	Mon, 21 Dec 2026 17:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAElE80X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 977C31F000E8;
	Mon, 21 Dec 2026 17:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875193;
	bh=awdRwdIdjmkfwsgA4VkwGswwb85f9zk349bJncTueNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LAElE80XDBRvEP4UywJnkgCb1E2jlRAlxRoPVOkcL0sGvTlSIVIuoeM3djF44NGPf
	 xYdG+yQ9+ez4uiEX496aw1g56rTEgXkgCmI6Ik5tdrhC9cYyKf9RqdlZiEwuzMjy7/
	 ZG0lBmdgvuY9pxwnmY3B1fDxDyA84snQLWDhOXRWw8G9FSfrRxy+bmYzhHj71fKJgH
	 U6LqmvlBBgLM+rVzmLR+eJ/KUrC5WviMVW5y/hSzcsX8POsYY/OmPZfeEvofF6KWK4
	 VzmPqRdQipREkpQzbhXjZI6tVepjVD1kpKakqFlgmXwlXQfgyn8n5NUqIH6Ixx1eR9
	 cElqWMr02BLSg==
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: iwlwifi: dbg: validate dram_alloc_id from debug TLV
Date: Mon, 21 Dec 2026 12:06:47 -0500
Message-ID: <20261221171316.1184659-1092-sashal@kernel.org>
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

[ Upstream commit 5450e8b28cb4bae56dbf6027541668c2312608bf ]

iwl_dbg_tlv_alloc_region() did not validate reg->dram_alloc_id for
IWL_FW_INI_REGION_DRAM_BUFFER regions, and the DRAM monitor dump
consumers in fw/dbg.c used it directly to index the fw_mon_ini array.

Check that dram_alloc_id is in range at TLV parse time, and add bounds
checks in iwl_dump_ini_mon_dram_iter(), iwl_dump_ini_mon_dram_ranges()
and iwl_dump_ini_mon_dram_get_size() before accessing the array.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260921233730.4c896fab0bb7.I3296a5523ce58df085ea0867694ea157c00945bd@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y (YES). It's a small, purely
additive bounds check that applies cleanly to v7.3.6 and needs nothing
else first. The bug is real but only triggers with a malformed firmware
or debug file, so the benefit is moderate and the risk is close to zero.

## Phase 1: Commit message
- **1.1** Subsystem `wifi: iwlwifi: dbg:`. Verb "validate", which here
  means adding a missing bounds check. Intent: reject an out-of-range
  `dram_alloc_id` before it is used as an array index.
- **1.2** Tags: author Emmanuel Grumbach (Intel iwlwifi developer),
  `Link:` to patch.msgid.link, committed by Miri Korenblit (iwlwifi
  maintainer). There are no Reported-by, Tested-by, Reviewed-by, Fixes
  or Cc: stable tags.
- **1.3** The bug: `dram_alloc_id` comes from a region TLV in the
  firmware or debug file. It was never checked, and three dump functions
  in `fw/dbg.c` use it directly as an index into `fw_mon_ini[]`, which
  has 5 entries. The result is an out-of-bounds read. The message gives
  no symptom or version.
- **1.4** Not a hidden fix. It openly adds input validation that was
  missing.

## Phase 2: Diff
- **2.1** Two files, 21 lines added, none removed. In `fw/dbg.c` (+9) it
  adds a `WARN_ON_ONCE` bounds check to `iwl_dump_ini_mon_dram_iter()`,
  `iwl_dump_ini_mon_dram_ranges()` and
  `iwl_dump_ini_mon_dram_get_size()`. In `iwl-dbg-tlv.c` (+12) it adds a
  parse-time check in `iwl_dbg_tlv_alloc_region()`.
- **2.2** Before: a DRAM_BUFFER region with any `dram_alloc_id` was
  stored, and the error dump read `fw_mon_ini[alloc_id]`. After: the
  region is rejected unless 1 ≤ id < 5, and each consumer checks again
  before indexing.
- **2.3** Category: out-of-bounds read from untrusted input. With an id
  of 5 or more, `num_frags` and the `frags` pointer are read from past
  the end of the array. `iter()` then does `memcpy(range->data,
  frag->block, frag->size)` through that garbage pointer. That means an
  oops, or kernel memory copied into the devcoredump.
- **2.4** Obviously correct. The new returns are already handled by the
  callers. A `get_size()` of 0 hits "size didn't include space for
  header" and the region is skipped. `fill_range() < 0` leads to `goto
  out_err`. A rejected TLV only sets the cfg state to CORRUPTED, which
  appears only in the dump header. Regression risk is close to zero; the
  worst case is a debug-only region being dropped.

## Phase 3: Git history
- **3.1** The indexing lines come from 593fae3e5e905 ("iwlwifi: dbg_ini:
  add monitor dumping support"), merged in the v5.5 cycle (2019). The
  bug is present in this tree.
- **3.2** There is no Fixes: tag. The effective origin is 593fae3e5e905,
  which is in 7.3.y.
- **3.3** It is patch 10/15 of an iwlwifi-next batch. Related hardening
  patches in the same batch: 56fe437aef2dc (INI dump size overflow),
  ef292778d590e (TLV length before field reads) and 1f602dd4678ab (alloc
  id 0). None of them is a prerequisite. ef292778d590e only changes
  context: it moves `type = reg->type;`.
- **3.4** The author is a long-time iwlwifi developer, and the patch
  went through the maintainer's tree.
- **3.5** No dependencies. `git apply --check` on v7.3.6 succeeds
  (offsets -17 and -6, no fuzz). No upstream commit has a Fixes:
  pointing at 5450e8b28cb4b.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` shows a single v1 in "[PATCH iwlwifi-next 00/15]
  updates - 2026-09-21". The thread mbox has 16 messages and no replies,
  so there was no review discussion, no NAK and no stable nomination.
- **4.2** Posted by the maintainer.
- **4.3** No bug report or reporter.
- **4.4** The related batch patches are listed in 3.3; this one stands
  alone.
- **4.5** A `lei` search found no stable-list discussion; the results it
  returned were unrelated.

## Phase 5: Code analysis
- **5.1** Functions: `iwl_dbg_tlv_alloc_region` and the three `mon_dram`
  dump operations.
- **5.2** `iwl_dbg_tlv_alloc_region` is reached from
  `iwl_dbg_tlv_alloc()`. That is called from the `.ucode` TLV parser in
  `iwl-drv.c:1399` when `enable_ini` is set, which is the default
  (`ENABLE_INI`). It is also called from `iwl_dbg_tlv_load_bin()` for
  `iwl-debug-yoyo.bin`. The dump operations run from
  `iwl_dump_ini_mem()` during a firmware-error dump or a debug collect.
- **5.3/5.4** Input source: firmware files under /lib/firmware, which
  only root can write. It is not reachable by an unprivileged user. The
  trigger is a corrupt or crafted firmware or debug file, followed by
  any firmware dump.
- **5.5** The failed-alloc cleanup at `iwl-dbg-tlv.c:1356` also uses
  `BIT(dram_alloc_id)` without a check. It is covered by the new parse-
  time check.

## Phase 6: This tree (v7.3.6)
- **6.1** The buggy code is present at `fw/dbg.c:347`, `:960` and
  `:1071`.
- **6.2** Applies cleanly. No stable-side changes to these files since
  v7.3.
- **6.3** No equivalent fix is already present.

## Phases 7–8: Impact
- **7** Peripheral but widely used: the Intel Wi-Fi driver, found in
  most x86 laptops. The subsystem is actively developed and the code has
  been stable since 2019.
- **8.1** Users of iwlwifi.
- **8.2** Needs malformed firmware or debug TLVs. Root-only, and rare in
  practice.
- **8.3** Out-of-bounds read, then a wild-pointer memcpy during the
  dump. That is an oops, or a kernel memory leak into the devcoredump.
  Severity is HIGH when triggered, but the trigger is unlikely.
- **8.4** Benefit is moderate: it hardens firmware parsing against an
  out-of-bounds access. Risk is very low: 21 additive lines that only
  reject invalid ids.

## Phase 9: Synthesis
- **For:** a real out-of-bounds access, present since v5.5. Small,
  obviously correct, applies cleanly, no prerequisites. Firmware-input
  validation fixes are routinely taken into stable.
- **Against:** only root-controlled firmware files can trigger it. It
  went through -next with no report or review discussion.
- **Unresolved:** whether any shipped firmware has a DRAM region with id
  0 (now rejected). Even if one does, only a debug dump region is lost.
- **Stable rules:** (1) correct: PASS. (2) real bug: PASS. (3)
  important: PASS, it is a memory-safety issue (out-of-bounds read, wild
  pointer). (4) small: PASS, +21 lines. (5) no new features: PASS. (6)
  applies: PASS.
- **Exception category:** none.

## Verification
- [Phase 1] `git log --grep` found 5450e8b28cb4b in origin/master and
  an/linus-next. It is an ancestor of v7.4-rc1. Tags read via `git
  show`.
- [Phase 2] Read the local `iwl_dbg_tlv_alloc_region()`,
  `iwl_dump_ini_mem()` (error handling at 1391–1418), the `get_size`
  gating at 1314–1318, `iwl_dbg_tlv_alloc()` (sets CORRUPTED on error),
  and the enum (`IWL_FW_INI_ALLOCATION_NUM` = 5).
- [Phase 3] `git blame` traces the indexing lines to 593fae3e5e905
  (2019, v5.5 cycle). `git log v7.3..origin/master` on the touched files
  lists the sibling patches. `git show` of ef292778d590e shows it only
  moves the `type` read.
- [Phase 3] `git apply --check` of the format-patch on v7.3.6 succeeds.
- [Phase 4] `b4 dig -a`: one revision, iwlwifi-next 10/15. `b4 mbox`: 16
  messages, no replies. `lei` stable search: nothing relevant.
- [Phase 5] `grep`: TLV sources are `iwl-drv.c:1399` (ucode,
  `enable_ini` default on) and `iwl_dbg_tlv_load_bin` (yoyo.bin).
- [Phase 6] `git describe`: v7.3.6. No changes to these files in
  v7.3..HEAD.
- UNVERIFIED: no reproducer or crash report exists. The oops-versus-leak
  outcome is inferred from reading the code, not observed.

**YES**

 drivers/net/wireless/intel/iwlwifi/fw/dbg.c      |  9 +++++++++
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
index a314fabbf06dc..8c8d15ac71ac0 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
@@ -344,6 +344,9 @@ iwl_dump_ini_mon_dram_iter(struct iwl_fw_runtime *fwrt,
 	struct iwl_dram_data *frag;
 	u32 alloc_id = le32_to_cpu(reg->dram_alloc_id);
 
+	if (WARN_ON_ONCE(alloc_id >= ARRAY_SIZE(fwrt->trans->dbg.fw_mon_ini)))
+		return -EINVAL;
+
 	frag = &fwrt->trans->dbg.fw_mon_ini[alloc_id].frags[idx];
 
 	range->dram_base_addr = cpu_to_le64(frag->physical);
@@ -957,6 +960,9 @@ iwl_dump_ini_mon_dram_ranges(struct iwl_fw_runtime *fwrt,
 	u32 ranges = 0, alloc_id = le32_to_cpu(reg->dram_alloc_id);
 	int i;
 
+	if (WARN_ON_ONCE(alloc_id >= ARRAY_SIZE(fwrt->trans->dbg.fw_mon_ini)))
+		return 0;
+
 	fw_mon = &fwrt->trans->dbg.fw_mon_ini[alloc_id];
 
 	for (i = 0; i < fw_mon->num_frags; i++) {
@@ -1085,6 +1091,9 @@ iwl_dump_ini_mon_dram_get_size(struct iwl_fw_runtime *fwrt,
 	u32 size = 0, alloc_id = le32_to_cpu(reg->dram_alloc_id);
 	int i;
 
+	if (WARN_ON_ONCE(alloc_id >= ARRAY_SIZE(fwrt->trans->dbg.fw_mon_ini)))
+		return 0;
+
 	fw_mon = &fwrt->trans->dbg.fw_mon_ini[alloc_id];
 
 	for (i = 0; i < fw_mon->num_frags; i++) {
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
index 11763dec77eca..7f2e157ceec39 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
@@ -223,6 +223,18 @@ static int iwl_dbg_tlv_alloc_region(struct iwl_trans *trans,
 		return -EINVAL;
 	}
 
+	if (type == IWL_FW_INI_REGION_DRAM_BUFFER) {
+		u32 alloc_id = le32_to_cpu(reg->dram_alloc_id);
+
+		if (alloc_id <= IWL_FW_INI_ALLOCATION_INVALID ||
+		    alloc_id >= ARRAY_SIZE(trans->dbg.fw_mon_ini)) {
+			IWL_ERR(trans,
+				"WRT: Invalid dram_alloc_id %u for region %u\n",
+				alloc_id, id);
+			return -EINVAL;
+		}
+	}
+
 	if (type == IWL_FW_INI_REGION_INTERNAL_BUFFER) {
 		trans->dbg.imr_data.sram_addr =
 			le32_to_cpu(reg->internal_buffer.base_addr);
-- 
2.53.0

