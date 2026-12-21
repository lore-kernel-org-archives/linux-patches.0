Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873831;
	b=O8s79b7BLdOKbrKpcNtCpeLPO+9AW7Y4cn2uW1vwi67YqUquFG+f7LvCSTMrenuMe6Sb
	 3LIm0eQoryyaAl6KIBtWMbpcjV8oXKXyEIgfvSsL7qX2b6hjKHYphNTij1+u95w0z1YUE
	 MlACdE8EmKUmgnfX9mq2pmvQ1ev8dipMqVZ4NOR9k18JY2PolzD/heIicrSrsfBj7XBBT
	 4154FEVwabbpPQEh04S8gWi3yRzdRHF+kfqd2jkImOUfuqD1gFZLG6y0E5JpY2PLlrKH5
	 6/wLnedFZvdiqXbXGsfqrPuGlDw7RdvN++lekxV9Joe1WEGCt5pqN1tE777EHGQHFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XG216PvwYCyRbGlhTZb77GGcBtjlNzOj918/qSWxGIM=;
	b=LGjUm2SM4lDN2VwW/mFon315Md+5U9bgYg6OBMpHNGeo/IDqhgzLzU9AskWjUzjFK+Gl
	 3FiJExYuU2JHYIHGxAQbsvw4WAxuu7jas27gq7p41iO2JEULbopUQgGgZsPLle3SZw7CZ
	 E4fCQBMElH/oDRoqSha76KFbigUI6tsdvit7Cdh4ZcZO9w1fChB1Ujn9dUPuYnh2QNKFR
	 x46VkgXSgveexwQBgPKIw+ELg24+WKqRTpWbideccyw88P48nZAz5CcQGtBOELbJZsbLj
	 a0XTsxUivN5AkjHMgjq/Yn4QG/g6vbNFjergfSlbhkUnqu5+vt0mb1dtTZUt4Fd8tfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXsacF3L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFB3606A337;
	Mon, 21 Dec 2026 17:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXsacF3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E6A1F008B4;
	Mon, 21 Dec 2026 17:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873831;
	bh=XG216PvwYCyRbGlhTZb77GGcBtjlNzOj918/qSWxGIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OXsacF3Lq/oWZ6s0cNSPHWk5w52Foevu6Cq0XJc5P3upsOmSL+LP/kFiwaQDP4oe2
	 3cYEb6Ukf5C0K8W1Khr7JZ7egtokwilfhg0WkwwrF6cGTOcqsGUJw3OLneEIxwCyda
	 7ryG1qmbnEc3cW3hl7fELb2e9M2PH5pfqXrh16/i6tDed+r2OxKDqNuWDrV4fJMDaa
	 ZBBJd7K7NUEbK+Igg6tZ5UjMtnKjmZV/LAwBezQJ7wuUEc4M4cUogwSmmrc4LRJCmI
	 NG7l1Y8Q9vAnJuGZ57Qsj7+HFX6a91vrDcYaoZN7kimeqo4onu7ln0U0V8O9+YZYA1
	 mmmnGa9nfxDiw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tao Zhou <tao.zhou1@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/ras: set pa base and lfb size for uniras
Date: Mon, 21 Dec 2026 11:54:20 -0500
Message-ID: <20261221171316.1184659-345-sashal@kernel.org>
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

From: Tao Zhou <tao.zhou1@amd.com>

[ Upstream commit 9a94a53ba0706a5c7a0abcaa4a15a9d3944829fd ]

Avoid hardcode, get the parameters from amdgpu(retire SOCKET_LFB_SIZE
macro).
For the algorithms of ras address conversion and get_die_id,
not only pa, (pa + pa_base) is also needed.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The UMC v12 RAS address conversion in this 7.3.6 tree still treats every
socket as 192GB of HBM and ignores the node’s hive physical-address
base. That mis-maps ECC bad pages on GPUs whose framebuffer is not
192GB, and on multi-GPU XGMI nodes. The patch replaces those constants
with the sizes the rest of amdgpu already uses, and it applies to the
code that is in this tree.

## Phase 1: Commit message

**Record:** [drm/amd/ras] [set] Replace the hardcoded per-socket
framebuffer size with the device’s PA base and local framebuffer size
for unified RAS address conversion.

Tags present:
- Signed-off-by: Tao Zhou <tao.zhou1@amd.com> (author)
- Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
- No Fixes:, Reported-by:, Tested-by:, Cc: stable, or Link:. Absence of
  those tags is expected for this review.

The body says the 192GB `SOCKET_LFB_SIZE` macro must go, and that RAS
address conversion and `get_die_id` need `(pa + pa_base)`, not `pa`
alone. The failure mode is a wrong system physical address and a wrong
die id when replaying legacy EEPROM bad-page records. No stack trace or
version range is given.

This is a bug fix written as “avoid the hardcode.” Wrong PA or die id
retires the wrong HBM page.

## Phase 2: Diff

**Record:** Six files, about +30/−13. Functions touched:
`ras_umc_eeprom_rec2nps_addr_legacy`, `ras_umc_hw_init`,
`umc_v12_0_ma2pa`, `umc_v12_0_get_die_id`,
`amdgpu_ras_mgr_init_umc_config`. Internal structs `ras_umc_config`,
`ras_umc`, and the `get_die_id` function pointer. Single-subsystem,
surgical.

Before, `umc_v12_0_ma2pa` adds and subtracts `socket_id * 0x3000000000`
(192GB) around the channel hash, and NPS2/4/8 section offsets are
fractions of that same constant. `umc_v12_0_get_die_id` XORs bits of the
node-local PA only. After, both use `pa_base` (`physical_node_id *
node_segment_size`) and the NPS offsets use `lfb_size` from
`adev->gmc.xgmi.node_segment_size`. The function pointer gains a
`ras_core` argument so `get_die_id` can see `pa_base`.

**Record:** Logic/correctness fix. The channel-hash comment already says
the hash is computed on the absolute address. The absolute offset was a
fixed 192GB times `socket_id`. The die-id hash (bits 12, 13, 20, 27, 28,
34, 41, 42) was missing that base. One implementation and one caller of
`get_die_id` are both updated. No new userspace API. Regression risk is
limited to NPS2/4/8 driver-side conversion if `node_segment_size` is
still 0 (XGMI LFB not programmed); NPS1 and a zero `pa_base` match
today’s socket-0 behavior. The value is the same one
`amdgpu_xgmi_get_relative_phy_addr()` already uses for hive PAs.

## Phase 3: Git history

**Record:** `SOCKET_LFB_SIZE` and the `ma2pa` offset were introduced by
`8bd7fe95a4990` (“drm/amd/ras: Add umc v12_0 ras functions”, YiPeng
Chai, 2025-03-17, committed 2025-10-13). `umc_v12_0_get_die_id` was
added by `220b9c3ad727b` (Tao Zhou, 2026-07-27, committed 2026-08-06)
and is an ancestor of HEAD. Both commits are in this tree. There is no
Fixes: tag. Recent history on these files is the uniras UMC v12 series
by the same author (`220b9c3ad727b`, `bbda86fdf2e4f`, `2844ade998974`).
This patch is a follow-up to that series, not patch N of a set, and it
does not need a later commit. Tao Zhou is the UMC v12 RAS author;
Hawking Zhang reviewed it.

`amdgpu_xgmi_get_relative_phy_addr()` and `gmc.xgmi.node_segment_size`
already exist. `ras_umc_get_ip_func()` binds this code to UMC 12.0 and
12.5 only. The patch stands alone on this tree.

## Phase 4: Mailing list

**Record:** Submitted to amd-gfx on 2026-08-10 by Tao Zhou. Hawking
Zhang replied the same day with Reviewed-by and no comments or NAKs. It
was a single patch (30 insertions, 13 deletions), not a multi-version
series. Alex Deucher included it in the drm-next-7.4 pull on 2026-09-10,
next to a separate EEPROM `hw_init` fix that is not a prerequisite.
linux-yocto-dev records the commit on 2026-08-25, after the 7.3 RAS
renames that are already in this tree. No stable nomination and no
objection turned up. `b4 dig` could not be run because the commit is not
in this checkout. lore.kernel.org returned 403; the thread content came
from the amd-gfx archive mirror and the 7.4 pull message.

## Phase 5: Call paths

**Record:** Modified functions are `umc_v12_0_ma2pa`,
`umc_v12_0_get_die_id`, `ras_umc_hw_init`,
`ras_umc_eeprom_rec2nps_addr_legacy`, `amdgpu_ras_mgr_init_umc_config`.

`umc_v12_0_ma2pa` is reached from `ras_umc_ma2pa()` only when the RAS
trusted application does not support `QUERY_ADDRESS`
(`ras_psp_check_supported_cmd()` is true only if the TA was preloaded).
Callers are bank-to-EEPROM conversion during ECC retirement and EEPROM
record replay. `get_die_id` runs for legacy EEPROM records (no saved
NPS, no channel-index v2), which the in-tree comment limits to NPS1, 16
UMCs, HBM. `amdgpu_ras_mgr_lookup_bad_pages_in_a_row()` is called from
address-validity checks used by error injection. Uniras itself is
enabled only for MP0 13.0.6, 13.0.12, and 13.0.14
(`amdgpu_ras_mgr_sw_init`). No second `get_die_id` implementation
exists. The only config writer is `amdgpu_ras_mgr_init_umc_config()`.

## Phase 6: This tree

**Record:** HEAD is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). `SOCKET_LFB_SIZE` is still `0x3000000000ULL` in
`ras_umc_v12_0.h`, and `get_die_id` still takes only `(mca_addr, pa)`.
The bug is present. The pre-change lines match this checkout, and the
helpers the patch calls are already here, so it should apply cleanly.
Nothing else in this tree replaces the hardcode (`git log -S
SOCKET_LFB_SIZE` on the RAS and UMC v12 files finds only
`8bd7fe95a4990`).

## Phase 7: Subsystem

**Record:** `drivers/gpu/drm/amd/ras/` plus the amdgpu RAS manager.
Important for users of AMD datacenter GPUs with UMC 12 and uniras,
peripheral for everyone else. The subsystem is under active development
in this release; the buggy hardcode has been there since the UMC v12 RAS
code was added, and the missing `pa_base` in `get_die_id` landed in 7.3
itself.

## Phase 8: Impact and risk

**Record:** Driver-specific. Trigger is an ECC event, bad-page
retirement, or replay of a legacy bad-page EEPROM on an uniras UMC
12.0/12.5 GPU, especially when HBM size is not 192GB or the GPU is not
XGMI node 0. Not an unprivileged syscall attack. Hardware ECC and root-
only injection reach it.

Failure mode: the retired physical page and, for legacy records, the die
id are wrong, so a bad HBM page stays in use or a good page is offlined.
That is GPU memory data corruption, severity HIGH. It is not a kernel
oops.

Benefit is high for those GPUs and low for everyone else. Risk is low:
small, internal, reviewed by the RAS maintainer. The residual risk is
NPS2/4/8 driver-side math if `node_segment_size` was never filled in
(`gfxhub_v1_2_get_xgmi_info()` sets it only when `PF_MAX_REGION != 0` or
the GPU is connected to the CPU). In that case `pa_base` is 0, which
matches a socket-0 hash, and NPS1 does not use `lfb_size`.

## Phase 9: Synthesis

For backporting: the wrong constant is in this tree; `get_die_id`
without `pa_base` was added in this tree; wrong retirement addresses
corrupt GPU memory results; the change is small and internal; Hawking
Zhang reviewed it and it shipped in 7.4; required helpers already exist.

Against: no crash report or syzbot hit; the message says “avoid
hardcode”; a zero `node_segment_size` changes NPS2/4/8 offsets versus
the old 192GB constant when the TA is not preloaded; only uniras
MI300-class parts hit the path.

Stable checklist:
1. Obviously correct and tested: PASS. Straight substitution of the
   constant with the driver’s existing hive PA base and LFB size;
   maintainer Reviewed-by.
2. Fixes a real bug: PASS. Address conversion and die id use the wrong
   base and size.
3. Important: PASS. Wrong ECC page retirement on HBM (data integrity),
   severity HIGH.
4. Small and contained: PASS. About 30 lines, one driver, no UAPI.
5. No new features or APIs: PASS. Internal struct fields and an internal
   function-pointer argument.
6. Applies to this tree: PASS. Pre-image matches v7.3.6.

Not a device-ID, quirk, DT, build, or documentation exception. It
qualifies as a normal bug fix.

This should be backported to 7.3.6. It corrects ECC bad-page addresses
for the UMC v12 uniras path that this tree already ships.

Verification:
- [Phase 1] Parsed subject and body; tags are author SOB, Hawking Zhang
  Reviewed-by, Alex Deucher SOB; no Fixes/Reported-by/Cc stable
- [Phase 2] Diff matches the six RAS files; `SOCKET_LFB_SIZE` is
  `0x3000000000ULL`; `get_die_id` has one definition and one caller
- [Phase 2] Channel hash uses PA bits 19–21, 26–28, 33–35, 40–42, 47
  (`UMC_V12_0_CHANNEL_HASH_*`), so a non-192GB base changes the hash
- [Phase 3] `git blame`: hardcode from `8bd7fe95a4990`; `get_die_id`
  from `220b9c3ad727b`; both `git merge-base --is-ancestor` of HEAD
  succeed
- [Phase 3] `amdgpu_xgmi_get_relative_phy_addr()` returns `addr +
  physical_node_id * node_segment_size` (amdgpu_xgmi.c)
- [Phase 4] amd-gfx submission 2026-08-10, Reviewed-by Hawking Zhang the
  same day, no NAK; included in drm-next-7.4 pull 2026-09-10
- [Phase 4] lore.kernel.org fetch returned 403; `b4 dig` not run (commit
  is not in this checkout)
- [Phase 5] `ras_umc_ma2pa` uses driver `ma2pa` only when TA
  `QUERY_ADDRESS` is unsupported; uniras gated on MP0 13.0.6/12/14; UMC
  ops only for IP 12.0 and 12.5
- [Phase 5] `gfxhub_v1_2_get_xgmi_info()` stores `node_segment_size`
  only if `max_region` or `connected_to_cpu`
- [Phase 6] `git describe HEAD` is v7.3.6; `SOCKET_LFB_SIZE` still
  present; no later fix in this tree
- [Phase 8] Failure mode is wrong HBM page retirement, not a kernel oops
- UNVERIFIED: exact HBM size per MP0 13.0.12/13.0.14 SKU was not
  confirmed from this tree; the 192GB comment is the only in-tree size
  claim

**YES**

 drivers/gpu/drm/amd/ras/core/ras.h            |  4 ++++
 drivers/gpu/drm/amd/ras/core/ras_umc.c        |  7 +++++--
 drivers/gpu/drm/amd/ras/core/ras_umc.h        |  7 ++++++-
 drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c  | 20 ++++++++++++-------
 drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h  |  3 ---
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  |  2 ++
 6 files changed, 30 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index b4e40d7cc0e05..ea01944b08904 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -280,6 +280,10 @@ struct ras_psp_config {
 struct ras_umc_config {
 	uint32_t umc_vram_type;
 	uint32_t num_umc;
+	/* this node's base in the hive PA space: physical_node_id * lfb_size */
+	uint64_t pa_base;
+	/* local frame buffer size */
+	uint64_t lfb_size;
 };
 
 struct ras_eeprom_config {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 95a98b411fc79..2dc1c0b6ac496 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -411,8 +411,9 @@ static int ras_umc_eeprom_rec2nps_addr_legacy(struct ras_core_context *ras_core,
 	 * only ever existed on NPS1 systems)
 	 */
 	if (ras_core->ras_umc.ip_func && ras_core->ras_umc.ip_func->get_die_id) {
-		die_id = ras_core->ras_umc.ip_func->get_die_id(record->address,
-			RAS_PFN_TO_ADDR(EEPROM_RECORD_UMC_ADDR_PFN(record)));
+		die_id = ras_core->ras_umc.ip_func->get_die_id(ras_core,
+				record->address,
+				RAS_PFN_TO_ADDR(EEPROM_RECORD_UMC_ADDR_PFN(record)));
 	} else {
 		RAS_DEV_ERR(ras_core->dev, "get_die_id is not supported!\n");
 		return -EOPNOTSUPP;
@@ -855,6 +856,8 @@ int ras_umc_hw_init(struct ras_core_context *ras_core)
 			ras_umc->umc_vram_type);
 		return -ENODATA;
 	}
+	ras_umc->pa_base = ras_core->config->umc_cfg.pa_base;
+	ras_umc->lfb_size = ras_core->config->umc_cfg.lfb_size;
 
 	ras_umc->umc_ip_version = ras_core->config->umc_ip_version;
 	ras_umc->ip_func = ras_umc_get_ip_func(ras_core, ras_umc->umc_ip_version);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index af76de70ddd1d..63b6c4210964a 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -139,7 +139,8 @@ struct ras_umc_ip_func {
 		uint32_t nps);
 	uint64_t (*nps_pa_to_row_pa)(struct ras_core_context *ras_core,
 		uint64_t pa, enum umc_memory_partition_mode nps, bool zero_pfn_ok);
-	uint32_t (*get_die_id)(uint64_t mca_addr, uint64_t pa);
+	uint32_t (*get_die_id)(struct ras_core_context *ras_core,
+		uint64_t mca_addr, uint64_t pa);
 };
 
 struct eeprom_store_record {
@@ -168,6 +169,10 @@ struct ras_umc {
 	u32 umc_ip_version;
 	u32 umc_vram_type;
 	u32 num_umc;
+	/* this node's base in the hive PA space: physical_node_id * lfb_size */
+	u64 pa_base;
+	/* local frame buffer size */
+	u64 lfb_size;
 	const struct ras_umc_ip_func *ip_func;
 	struct radix_tree_root root;
 	struct mutex  tree_lock;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
index ccdbc5c4bab1a..4bf993325a3f6 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
@@ -243,6 +243,8 @@ static int umc_v12_0_ma2pa(struct ras_core_context *ras_core,
 	uint32_t socket_id = addr_in->socket_id;
 	uint32_t channel_index;
 	uint64_t err_addr = addr_in->err_addr;
+	uint64_t pa_base = ras_core->ras_umc.pa_base;
+	uint64_t lfb_size = ras_core->ras_umc.lfb_size;
 
 	if (node_inst != UMC_INV_AID_NODE) {
 		if (ch_inst >= UMC_V12_0_CHANNEL_INSTANCE_NUM ||
@@ -318,11 +320,11 @@ static int umc_v12_0_ma2pa(struct ras_core_context *ras_core,
 		OFFSET_IN_256B_BLOCK(na);
 
 	/* calc channel hash based on absolute address */
-	soc_pa += socket_id * SOCKET_LFB_SIZE;
+	soc_pa += pa_base;
 	/* the umc channel bits are not original values, they are hashed */
 	UMC_V12_0_SET_CHANNEL_HASH(channel_index, soc_pa);
 	/* restore pa */
-	soc_pa -= socket_id * SOCKET_LFB_SIZE;
+	soc_pa -= pa_base;
 
 	/* get some channel bits from na_nps directly and
 	 * add nps section offset
@@ -330,16 +332,16 @@ static int umc_v12_0_ma2pa(struct ras_core_context *ras_core,
 	if (nps == UMC_MEMORY_PARTITION_MODE_NPS2) {
 		soc_pa &= ~(0x1ULL << UMC_V12_0_PA_CH5_BIT);
 		soc_pa |= ((na_nps & 0x100) << 5);
-		soc_pa += (node_inst >> 1) * (SOCKET_LFB_SIZE >> 1);
+		soc_pa += (node_inst >> 1) * (lfb_size >> 1);
 	} else if (nps == UMC_MEMORY_PARTITION_MODE_NPS4) {
 		soc_pa &= ~(0x3ULL << UMC_V12_0_PA_CH4_BIT);
 		soc_pa |= ((na_nps & 0x300) << 4);
-		soc_pa += node_inst * (SOCKET_LFB_SIZE >> 2);
+		soc_pa += node_inst * (lfb_size >> 2);
 	} else if (nps == UMC_MEMORY_PARTITION_MODE_NPS8) {
 		soc_pa &= ~(0x7ULL << UMC_V12_0_PA_CH4_BIT);
 		soc_pa |= ((na_nps & 0x700) << 4);
-		soc_pa += node_inst * (SOCKET_LFB_SIZE >> 2) +
-			(channel_index >> 4) * (SOCKET_LFB_SIZE >> 3);
+		soc_pa += node_inst * (lfb_size >> 2) +
+			(channel_index >> 4) * (lfb_size >> 3);
 	}
 
 	addr_out->pa = soc_pa;
@@ -496,10 +498,14 @@ static void umc_v12_0_mca_ipid_parse(struct ras_core_context *ras_core, uint64_t
  * umc number: 16
  * hbm type: UMC_VRAM_TYPE_HBM
  */
-static uint32_t umc_v12_0_get_die_id(uint64_t mca_addr, uint64_t pa)
+static uint32_t umc_v12_0_get_die_id(struct ras_core_context *ras_core,
+		uint64_t mca_addr, uint64_t pa)
 {
 	uint32_t die = 0;
 
+	/* use absolute PA */
+	pa += ras_core->ras_umc.pa_base;
+
 	/* we only calculate die id for nps1 mode(save_nps == ch_idx_v2 == 0) */
 	die += (((pa >> 12) & 0x1ULL) ^
 			((pa >> 20) & 0x1ULL) ^
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h
index 034da843a0086..6bddb8d94d43b 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h
@@ -302,9 +302,6 @@
 #define UMC_V12_0_TOTAL_CHANNEL_NUM \
 	(UMC_V12_0_AID_NUM_MAX * UMC_V12_0_UMC_INSTANCE_NUM * UMC_V12_0_CHANNEL_INSTANCE_NUM)
 
-/* one device has 192GB HBM */
-#define SOCKET_LFB_SIZE   0x3000000000ULL
-
 extern const struct ras_umc_ip_func ras_umc_func_v12_0;
 
 int ras_umc_get_badpage_count(struct ras_core_context *ras_core);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index e039249b41afe..77daa4e5103db 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -285,6 +285,8 @@ static int amdgpu_ras_mgr_init_umc_config(struct amdgpu_device *adev,
 
 	umc_cfg->umc_vram_type = adev->gmc.vram_type;
 	umc_cfg->num_umc = adev->gmc.num_umc;
+	umc_cfg->lfb_size = adev->gmc.xgmi.node_segment_size;
+	umc_cfg->pa_base = amdgpu_xgmi_get_relative_phy_addr(adev, 0x0ULL);
 
 	return 0;
 }
-- 
2.53.0

