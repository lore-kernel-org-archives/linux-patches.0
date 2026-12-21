Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873636;
	b=h9xwh2oHXMONbGYxGbGSf7Gu1k8Ip68qe4UzGgWM+DJu0SOE5hU7DlYL/O24ZIli22Ev
	 d0+APnDC5aq7fEdHN2kRKATK3jGyOX4aAltRyWMR5EbXolq2sUOA8LixDzukzH325y7Ey
	 YmuGDpBV6KH+fHrGIMQJuYvhK7DCLyrwiA690algLlXL4xOXcPbrpz6Dfo0QdFM8GITMJ
	 bdZ9Wyt9YOZLe+wuDna1uFRJ1pdL4Z9KTYdsDBGpndHHvdkVeJ7QevHq/CRh5EBCcg4Xj
	 BUV0p6OAlQtlyDJOSQTKSuoPBKptnJK8xQgTNdXBVFYLktk46lSRht1puDXK2twbHEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=p8Ow00jVV9ZpGJoah0ixQqvVvyHgIjw7lMMqOD3bRxs=;
	b=pTK5uOeFzoQ++NXASbtSaLftVv86ffkuTm4oXEHR3fbNLLggVcjWU44GVdGtYF57LaGh
	 ZPIXAX+SB67k0TvMqGQx14xTrf6nK1BZGKv+J/iisPB0ETYUENZi1JJCyBK8ZJQHK5YPt
	 NXUX49uU5XF0DeFYx44HCoraD1qjtYNmkVdYdcShpiXXvsStrqAIKEyyMabx60StMPrzQ
	 /YLsx6Ck79fW55QXNsMvgXPVAwSaLTmjcENc5SHyChskh35n+r4f5B9lYkD2qIGmKj2Ep
	 z7VniropKFg4BGDbstISmnSspq0WLBhJLX47CR9T+ts0U+nKUFpLXXSjrE7WKrmfiRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVrRpUvI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03425606A653;
	Mon, 21 Dec 2026 17:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVrRpUvI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E331F00ACA;
	Mon, 21 Dec 2026 17:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873635;
	bh=p8Ow00jVV9ZpGJoah0ixQqvVvyHgIjw7lMMqOD3bRxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SVrRpUvIwZpEPmbHS43HyjuwXIpeTbq3CvHQMhXLqGwgfjXAuRY6R7/VlXnTcQCDx
	 JeTcacCVQckTsd3Fgaqm9x8H6xzIcnEBWlcO5/O5myv31nhBFm1Lxy5LXPK8Xyjs1E
	 dXxZiPQveDRax/2ag4CnMlw8p//mXk2Q299Ufz452/C1XVstcs76C9fP37LrfwP6Aa
	 x5adUdMALw+7ZvAas5BPwb7TDRXwH0aVyMSasBQZHmTu+YAjlhymKZBDV1LsR/SIyl
	 DAOLPZvW0vBi6m5wShdJkVexhfm2IU/EB7968Ite/P/oO8G/yHZXrCKL1FEfsRUI4w
	 wYGyRTXaR6VDA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xiang Liu <xiang.liu@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/ras: skip poison banks read through the UE channel
Date: Mon, 21 Dec 2026 11:52:33 -0500
Message-ID: <20261221171316.1184659-238-sashal@kernel.org>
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

From: Xiang Liu <xiang.liu@amd.com>

[ Upstream commit 004ffd7af49eca3f3e5bb5b4a67ae931165856d1 ]

Outside of UMC a bank with the poison bit set describes the consumption
of an error that was already reported, not a new uncorrectable one.
Injecting an uncorrectable error while a workload is running therefore
buries the real bank under a dump of GFX poison banks collected from
every other device of the hive.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The poison-bank filter belongs in this 7.3.6 tree. A UE read currently
logs non-UMC poison-consumption banks in the same batch as the real
uncorrectable error, and the five-line skip uses symbols that are
already here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amd/ras] [skip] [do not treat non-UMC poison
banks read on the uncorrectable-error channel as new errors]

**Step 1.2:** Record: Reviewed-by: Hawking Zhang
<Hawking.Zhang@amd.com>. Signed-off-by: Xiang Liu <xiang.liu@amd.com>.
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>. No Fixes:,
Reported-by:, Tested-by:, Link:, or Cc: stable tag (expected for this
review). No syzbot report.

**Step 1.3:** Record: Outside UMC, a bank with the poison bit set is
consumption of an error that was already reported, not a new
uncorrectable error. Injecting an uncorrectable error while a workload
is running dumps GFX poison banks from every other device in the XGMI
hive and buries the real bank. No kernel version range is named. Root
cause, as stated by the author: the UE bank walk does not distinguish
poison consumption from a new UE.

**Step 1.4:** Record: This is an explicit filter, not a disguised
cleanup. The subject verb is "skip".

## Phase 2: Diff analysis

**Step 2.1:** Record: One file, `drivers/gpu/drm/amd/ras/core/aca.c`.
About +7 lines inside `aca_banks_update`. Single-function, single-
subsystem change.

**Step 2.2:** Record: Before, every bank returned on the UE query is
parsed, given a sequence number, written into the RAS log batch, printed
(`aca_bank_log`), and, when a block matches, counted
(`aca_log_bad_bank`). After, a bank is ignored when all three are true:
the query is `RAS_ERR_TYPE__UE`, `ACA_REG_STATUS_POISON` is set, and the
bank is not `RAS_BLOCK_ID__UMC` (or it matches no block). UMC poison
banks and non-poison UEs still go through the old path. This is the
normal UE-query path, not an error path.

**Step 2.3:** Record: Logic/correctness fix. Non-UMC poison banks are
consumption records. In this tree `aca_parse_bank_default` already turns
the poison bit into `de_count` rather than `ue_count`, but the bank is
still stored in the same log batch and fully dumped.
`ras_cper_generate_cper` types a whole batch from `trace_list[0].event`
("All the batch traces share the same event"), so a poison bank logged
as `RAS_LOG_EVENT_DE` and a real UE logged as `RAS_LOG_EVENT_UE` in one
batch produce one mis-typed CPER. UMC poison is left alone because that
is a real deferred memory error (`aca_log_bad_bank` only retires pages
for UMC deferred counts).

**Step 2.4:** Record: The predicate is obviously correct and matches an
earlier amdgpu ACA filter (July 2025, "Skip poison aca bank from UE
channel"). `aca_get_bank_aca_block` only returns a block whose
`blk_info` is non-NULL (`aca_match_bank` rejects a NULL `blk_info`), so
`aca_blk->blk_info->ras_block_id` is safe; a NULL block short-circuits.
No new API, lock, or structure. Regression risk is low: the only
behavior change is dropping banks the driver already does not treat as
new UEs. Side effect in this tree: those banks no longer pop a poison-
consumption sequence number. The consumption interrupt path already
discards one stale sequence number when the ACA read did not pop it
(`amdgpu_ras_process_handle_consumption_interrupt`).

## Phase 3: Git history

**Step 3.1:** Record: `aca_banks_update` comes from `88e379e5b82e09`
("drm/amd/ras: Add aca common ras functions", author date 2025-03-17,
committer date 2025-10-13), moved by `d95700604fbc6` (2026-08-06
rename). The unfiltered loop has been in this file since the RAS core
was added. `git blame` on the loop shows only that original commit.

**Step 3.2:** Record: No Fixes: tag. Not applicable.

**Step 3.3:** Record: History of this file in this tree is the original
add plus the 2026-08-06 rename. No later local fix of the same loop.
Upstream yocto history places this commit on 2026-09-02, after an
2026-08-25 series (MCE error type, notification events, socket
accounting) that is not in v7.3.6. The new lines do not reference MCE.
Standalone.

**Step 3.4:** Record: Xiang Liu is an AMD RAS author; other commits of
his in `drivers/gpu/drm/amd/ras/` in this tree are CPER and EEPROM
correctness fixes. Hawking Zhang reviewed. Alex Deucher committed it. A
July 2025 patch by the same author added the same poison-bit skip to the
old `amdgpu_aca.c` path, which this tree no longer has.

**Step 3.5:** Record: The added condition uses `RAS_ERR_TYPE__UE`,
`ACA_REG_STATUS_POISON`, `ACA_REG_IDX__STATUS`, and `RAS_BLOCK_ID__UMC`,
all present. `RAS_ERR_TYPE__MCE` appears only in the patch context and
does not exist in this tree. No prerequisite commit is required for the
filter itself.

## Phase 4: Mailing list and external research

**Step 4.1:** Record: No commit SHA was provided, so `b4 dig -c` could
not be run. lore.kernel.org returned 403. The July 2025 predecessor is
https://lists.freedesktop.org/archives/amd-gfx/2025-July/127952.html
("Avoid GFX poison consumption errors logged when fatal error occurs"),
later committed as openSUSE `8e8e08c831f0` with Reviewed-by: Tao Zhou.
The ras-core commit is listed in the September 2026 drm-next-7.4 pull
and in linux-yocto-dev `aca.c` history dated 2026-09-02. Series
revisions and any NAK could not be read.

**Step 4.2:** Record: `b4 dig -w` could not be run without a SHA. The
committed tags show Hawking Zhang reviewed and Alex Deucher applied it.
The 2025 predecessor went to amd-gfx.

**Step 4.3:** Record: No Reported-by and no bugzilla/syzbot link. The
reproduction in the message is UE injection while a workload runs. The
same walk runs for a real UE: `amdgpu_ras_do_recovery` calls
`amdgpu_ras_mgr_update_ras_ecc` on every hive device.

**Step 4.4:** Record: yocto lists this as its own commit, next to
scrubber-bank logging and batch-id changes, not as "patch N/M". The
filter does not depend on those neighbors.

**Step 4.5:** Record: No stable-list discussion was retrieved (lore
403). Nothing found that says this was rejected for stable.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: Only `aca_banks_update` is modified.

**Step 5.2:** Record: `aca_banks_update` is called only from
`ras_aca_update_ecc`. That is called only from
`ras_core_update_ecc_info`, which queries CE and then UE. Callers:
`ras_process_umc_event` (UMC interrupt / deferred-error harvest) and
`amdgpu_ras_mgr_update_ras_ecc`, called from `amdgpu_ras_do_recovery`
for every device in the XGMI hive when uniras is enabled. Not a syscall
hot path. It runs on RAS recovery and ECC update.

**Step 5.3:** Record: The loop calls `aca_dump_bank`,
`aca_get_bank_aca_block`, `aca_parse_bank`, `aca_get_bank_seqno`,
`aca_log_bank_data`, `aca_bank_log`, `aca_log_bad_bank`. Logging goes to
the radix-tree batch (`MAX_RECORD_PER_BATCH` 32) and to dmesg. CPER
export is `ras_cmd_get_cper_records` → `ras_cper_generate_cper`. MP1
rejects the whole UE query when the bank count is `>=
MAX_UE_BANKS_PER_QUERY` (12) before the loop; this skip does not change
that early failure.

**Step 5.4:** Record: Reachable from GPU RAS recovery on multi-GPU
hives, which is the path the commit describes. Not reachable from an
unprivileged syscall by itself. Config-specific: the new RAS core
(`amdgpu_uniras_enabled`).

**Step 5.5:** Record: The same predicate already existed for the removed
`amdgpu_aca.c` path. No second copy remains under
`drivers/gpu/drm/amd/ras/`. `aca_check_bank_is_de` still classifies
poison as deferred for non-UMC blocks; it does not stop the UE-channel
dump.

## Phase 6: This tree

**Step 6.1:** Record: Local tree is v7.3.6 (`git describe HEAD`,
Makefile `VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`).
`drivers/gpu/drm/amd/ras/core/aca.c` exists. `aca_banks_update` still
logs every UE bank. The bug is present. `amdgpu_aca.c` is gone, so the
2025 filter is not in this tree.

**Step 6.2:** Record: Minor context conflict, not a rewrite. The
upstream hunk context has an MCE-only batch tag and
`ras_core_event_notify` inside `aca_banks_update`. This tree always
creates the batch tag and does not notify from this function;
`RAS_ERR_TYPE__MCE` is absent. The insertion point is the same:
immediately after `aca_blk = aca_get_bank_aca_block(...)`. A backport is
those new lines only.

**Step 6.3:** Record: `git log --grep='poison bank' --
drivers/gpu/drm/amd/ras/` found nothing. No equivalent skip is in this
file.

## Phase 7: Subsystem

**Step 7.1:** Record: AMD GPU RAS (`drivers/gpu/drm/amd/ras/`).
Important for users of datacenter AMD GPUs with the new RAS core;
peripheral for everyone else.

**Step 7.2:** Record: The file in this tree has little local churn (add
plus rename). Upstream kept changing it through August 2026; those
commits are not in v7.3.6. The buggy loop itself is unchanged since the
subsystem was introduced.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config-specific. AMD GPUs
using the uniras RAS core, especially multi-GPU XGMI hives, during
uncorrectable-error recovery.

**Step 8.2:** Record: Trigger is a UE query while poison-consumption
banks are present, which the commit reproduces by injecting a UE under
load and which `amdgpu_ras_do_recovery` also does by updating ECC on
every hive device. Not an unprivileged userspace trigger. Common for
that hardware fault, not on every boot.

**Step 8.3:** Record: Failure mode is a wrong RAS record, not an oops.
Poison banks share the UE log batch, so CPER severity follows whichever
event was stored first, and `aca_bank_log` prints a full register dump
per bank over the real one. Deferred counters for non-UMC blocks are
also incremented for consumption events. Severity HIGH for RAS diagnosis
on affected GPUs, not CRITICAL (no panic, no general memory corruption,
no privilege boundary).

**Step 8.4:** Record: Benefit is high for hive RAS: the real UE bank
stays visible and the CPER batch stays one event type. Risk is low: five
lines, UMC preserved, no locking or API change. The sequence-number fifo
(128 entries) can retain a consumption seqno that this tree used to pop
during parse; the interrupt path already handles one unpopped seqno.
Ratio favors backport.

## Phase 9: Synthesis

**Step 9.1:** For: real mis-reporting of uncorrectable errors; small and
reviewed by the AMD RAS maintainer and the amdgpu maintainer; same
filter already shipped for the old ACA path; buggy loop and all symbols
exist in v7.3.6; reachable from hive RAS recovery. Against: not a crash
or security bug; the full hunk does not cherry-pick because MCE/notify
context is missing; skipping the banks also skips the poison-consumption
seqno pop. Unresolved: full lore thread and any NAK (no SHA, lore 403);
exact number of poison banks firmware returns per hive.

**Step 9.2:**
1. Obviously correct and tested? PASS. Predicate matches the existing
   poison-bit meaning and a previously merged AMD fix; Reviewed-by
   Hawking Zhang.
2. Fixes a real bug that affects users? PASS. UE recovery logs
   consumption banks into the same batch and dmesg dump as the real
   error.
3. Important issue? PASS as an "oh, that's not good" RAS reporting bug
   (wrong CPER event type and a buried UE bank). Not an oops or security
   issue.
4. Small and contained? PASS. One function, a handful of lines.
5. No new features or APIs? PASS.
6. Can apply to the local tree? PASS with a trivial context edit. The
   new lines apply at the existing `aca_get_bank_aca_block` call.

**Step 9.3:** Record: Not a device ID, quirk table, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport it to v7.3.6. The unfiltered UE walk is in this
tree, the helpers the check uses are in this tree, and the later MCE
commits are only hunk context.

Verification:
- [Phase 1] Parsed subject and tags from the given message: Reviewed-by
  Hawking Zhang, SOB Xiang Liu and Alex Deucher; no Fixes/Reported-
  by/Link/Cc stable
- [Phase 2] Read `aca_banks_update` (aca.c:359–412),
  `aca_parse_bank_default` / `aca_check_bank_is_de`
  (aca_v1_0.c:243–276), `aca_log_bank_data`, `aca_log_bad_bank`,
  `aca_get_bank_seqno`, and `ras_cper_generate_cper`
  (ras_cper.c:255–309). Confirmed one batch mixes DE poison banks with
  UE banks and CPER uses `trace_list[0].event`
- [Phase 2] Confirmed `aca_match_bank` returns false when `blk_info` is
  NULL, so the new dereference is safe
- [Phase 3] `git blame -L 370,450 -- drivers/gpu/drm/amd/ras/core/aca.c`
  → `88e379e5b82e09`. `git log --oneline --
  drivers/gpu/drm/amd/ras/core/aca.c` → only `d95700604fbc6` after that.
  No Fixes: SHA to show
- [Phase 3] `git log --oneline --author='Xiang Liu' --
  drivers/gpu/drm/amd/ras/` shows his other RAS fixes in this tree. `git
  log --grep='poison bank' -- drivers/gpu/drm/amd/ras/` returned nothing
- [Phase 4] Web search found the July 2025 predecessor and the
  2026-09-02 yocto history. `b4 dig` not run: no SHA. lore fetch
  returned 403
- [Phase 5] Grep callers: `ras_aca_update_ecc` ←
  `ras_core_update_ecc_info` ← `ras_process_umc_event` and
  `amdgpu_ras_mgr_update_ras_ecc` ← `amdgpu_ras_do_recovery` (hive
  device list)
- [Phase 5] `MAX_RECORD_PER_BATCH` is 32 (log_ring.h).
  `MAX_UE_BANKS_PER_QUERY` is 12 and rejects the query before the loop
  (ras_mp1_v13_0.c:67–69). The skip does not change that reject
- [Phase 6] `git describe HEAD` = v7.3.6. Makefile
  VERSION/PATCHLEVEL/SUBLEVEL = 7/3/6. Poison skip is absent at
  aca.c:392. `RAS_ERR_TYPE__MCE` is absent. `ACA_REG_STATUS_POISON` is
  aca_v1_0.h:43. `amdgpu_aca.c` is not in the tree
- [Phase 8] Seqno fifo size is 128 × sizeof(uint64_t) (core.c:27).
  Stale-seqno discard is amdgpu_ras_process.c:122–136
- UNVERIFIED: mailing-list replies, NAKs, and whether firmware returns
  more than 12 poison banks on a hive (that count would fail the query
  before this fix runs)

**YES**

 drivers/gpu/drm/amd/ras/core/aca.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras/core/aca.c
index fa7cb32775786..51da5310b0058 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.c
+++ b/drivers/gpu/drm/amd/ras/core/aca.c
@@ -390,6 +390,13 @@ static int aca_banks_update(struct ras_core_context *ras_core,
 
 		memset(&bank_ecc, 0, sizeof(bank_ecc));
 		aca_blk = aca_get_bank_aca_block(ras_core, &bank);
+
+		/* Outside of UMC a poison bank is a consumption, not a new error. */
+		if (ecc_type == RAS_ERR_TYPE__UE &&
+		    ACA_REG_STATUS_POISON(bank.regs[ACA_REG_IDX__STATUS]) &&
+		    (!aca_blk || aca_blk->blk_info->ras_block_id != RAS_BLOCK_ID__UMC))
+			continue;
+
 		if (aca_blk)
 			ret = aca_parse_bank(ras_core, aca_blk, &bank, &bank_ecc);
 
-- 
2.53.0

