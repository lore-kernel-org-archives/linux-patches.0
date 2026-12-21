Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873723;
	b=rRt7MG7aUNg6g9cXj0UhttSzE54yO93qIo0Hr64d3eX2UpVqeNSAoiWSOS8ysZxPeF8O
	 XqzXC1b0VV0rxy+S/yE7x9FMF6TWlaBwYIG3Q7PwUECkZA9ldxbQkeY643Hykn7zbiOEY
	 J4iJsFLnOO/hjWKmY24xDPYLtRBLyiieWPJjRusjIzPWqNkichGIqyNGDBBPpZMccmwDU
	 naqUNRPbB0F4eTs9rzfeP3dEHM8j3CWVCaoo/qcEaU0ExG/u7W8KQFIPNBkUXHV2a6Yjx
	 3HiCnAKY4fd8LS4vhi2jWxqhhl364c7BUbWr62rJfUcBpTtODEuB/ly7yHEJj2/7syQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=F69pPnR9HsqF8lzUpsLKaxJTIxt6O3BVCQ/RVtYVCeo=;
	b=ysDGZS/+XWRn0POx4+UfH3dt/cWtkNcTSmpC+WNqpaBUfzPWeDE58mkBN5G9QZMLpyK2
	 N+KQ59m/m2yMIt6E7QfWXoEbS5QINvlM33udj3nViQRhefeW6kSloPN8k2FHkWKpD1GKC
	 SLCfCLpsMPAsn0HKffdoG2l2ejoUz6f5yC6CbBSZJXZViDwwLUUxPR4a1vMWouRfGmImr
	 HRNrCT+iYxm6JlhA7XZREcnswMNAOgNGGUrJ7h2H27NLZCTEV/gFPxixy0L5fOTxj0/5G
	 RPU7DgpREnha4zELTsucegkVnJzQdKFsB2vstLizZCGPD7USux4gd4sJc30zzcB6RTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4G8JGkw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B69606A60F;
	Mon, 21 Dec 2026 17:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4G8JGkw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3DF1F000DA;
	Mon, 21 Dec 2026 17:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873723;
	bh=F69pPnR9HsqF8lzUpsLKaxJTIxt6O3BVCQ/RVtYVCeo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M4G8JGkwXzDdTpSpFLywnDav6P13L9HlP6Fjlz9N2pemwf+UsPL+74wOEubDE0+A9
	 TNUm6vYDzXqsItPiRy88Vkw+E+oc3GrovLou1UbMchCe3snNktphCl734oy6DU2O9/
	 dGE34fjkC9vBEaf5iJbOBhR6u96WU3TDAhnZMTshF88djgxkey9Khfm0asgkNIVbel
	 6yqj7t0DmjI7gz+BtvJD3OOTVQY0LCn0uuVQMmrKIgkd0HEj4LlnWekKMC+/GVyRdH
	 mnZIjU/G3ZAdZZ+QpMQ/0ZJaP3YwGvZzWD0/gVTKPOMyf3vZbIoAWSnuRAbpaEYtd6
	 YeTDJr82CQr3A==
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: iwlwifi: validate TLV length before reading fields
Date: Mon, 21 Dec 2026 11:53:21 -0500
Message-ID: <20261221171316.1184659-286-sashal@kernel.org>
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

[ Upstream commit ef292778d590e9db4a4620175221786f84d6c34c ]

The INI/Yoyo debug TLVs are parsed from an untrusted firmware-debug
file. The dispatcher only guarantees that the
TLV length covers the 8-byte common header, yet several per-type
handlers dereferenced fields located beyond that header before
checking the TLV length.

Add the missing minimum-length check in iwl_dbg_tlv_config_set() so
the short TLV is rejected before it is stored, and move the field
reads in the other handlers to after their existing length checks so
no field is dereferenced before the buffer is known to be large
enough.

Signed-off-by: Shahar Tzarfati <shahar.tzarfati@intel.com>
Assisted-by: GitHub-Copilot:claude-opus-4-8
Link: https://patch.msgid.link/20260921233730.6127e849e40a.If963f766dbe29cbb8c226e163ab678be97240730@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# wifi: iwlwifi: validate TLV length before reading fields (upstream
ef292778d590e): backport review for v7.3.6

The local tree is **v7.3.6**. The upstream commit is ef292778d590e,
first in v7.4-rc1. `iwl-dbg-tlv.c` here is the same blob (11763dec77eca)
as the patch's parent, and `git apply --check` succeeds. Recommendation:
backport. The `iwl_dbg_tlv_config_set()` part fixes a real heap out-of-
bounds read and a near-unbounded register-write loop that a malformed
debug TLV can trigger.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `wifi: iwlwifi:` (the debug TLV parser).
  The verb is "validate", so it adds a missing safety check.
- **1.2 Tags.**
  - Author SoB: Shahar Tzarfati (Intel).
  - Committer SoB: Miri Korenblit (iwlwifi maintainer).
  - `Assisted-by: GitHub-Copilot:claude-opus-4-8`.
  - `Link:` to patch.msgid.link.
  - There are no Reported-by, Tested-by, Reviewed-by, Fixes or Cc:
    stable tags.
- **1.3 Body.** Debug TLVs come from an untrusted file. The dispatcher
  only guarantees the 8-byte common header, but per-type handlers read
  fields past it before checking the length. The patch adds the missing
  length check in `iwl_dbg_tlv_config_set()` and moves field reads after
  the existing checks in the other handlers.
- **1.4 Hidden fix?** It is an explicit input-validation fix. The
  changelog plays down the config-set consequence, which turns out to be
  the serious part (see 2.3).

## Phase 2: Diff analysis

**2.1 Scope.** One file, +24/−10, four functions:
`iwl_dbg_tlv_alloc_hcmd`, `iwl_dbg_tlv_alloc_region`,
`iwl_dbg_tlv_alloc_trigger` and `iwl_dbg_tlv_config_set`. It is a
surgical single-file change.

**2.2 Hunks.**
- **hcmd, region, trigger:** the field reads (`time_point`, `id`,
  `type`, `reset_fw`) move from before the existing `tlv->length` check
  to after it. Logic is otherwise identical, including the region id
  masking by `hdr.version`, which is inside the 8-byte header.
- **config_set:** there was no length check at all. It now rejects TLVs
  with `length < sizeof(struct iwl_fw_ini_conf_set_tlv)` (20 bytes:
  header 8 + time_point + set_type + addr_offset).

**2.3 Bug mechanism.**
- **hcmd, region, trigger:** a read of a few bytes past the TLV payload,
  whose value is thrown away because the length check then rejects the
  TLV. This only matters if the TLV is the last one in the firmware
  buffer, and then mostly as KASAN noise.
- **config_set is a real bug.** A conf-set TLV of 8 to 19 bytes with a
  valid time point and type is stored by `iwl_dbg_tlv_add()`, which
  allocates exactly `len` payload bytes. Later,
  `iwl_dbg_tlv_apply_config()` (iwl-dbg-tlv.c:874) computes `len =
  (le32_to_cpu(node->tlv.length) - sizeof(*config_list)) / 8` in u32.
  - For a 16-byte TLV this underflows to about 0x1FFFFFFF iterations.
  - Each iteration reads `addr_val[count]` beyond the heap node and
    writes the values through `iwl_trans_write_prph()`,
    `iwl_trans_write_mem32()` or `iwl_write32()`.
  - In the PERIPHERY_MAC case the loop runs with NIC access held.
  - It also reads `addr_offset` out of bounds.
  - The result is a heap OOB read that runs off the slab, giving an oops
    or lockup, plus garbage writes to device registers.

**2.4 Quality.** The fix is obviously correct. Well-formed TLVs are
never rejected:
- `apply_config` already assumes `length >= 20`, so any shipped firmware
  with a shorter conf-set TLV would already crash today.
- Moving reads after the checks cannot change behaviour for valid input.

Regression risk is negligible.

## Phase 3: Git history

- **3.1 Blame.** `iwl_dbg_tlv_config_set()` and
  `iwl_dbg_tlv_apply_config()` came from f21baf244112e6 (Mukesh
  Sisodiya, 2021-10) and 1a5daead217c4b (2021-10). The
  hcmd/region/trigger ordering dates back to a9248de42464e5 (2019-07).
  All of it is present in this tree.
- **3.2 Fixes tag.** None; the buggy code is from 2021, so it is in this
  tree.
- **3.3 File history.** Since v7.3 upstream touched this file with:
  - ef292778d590e (this commit)
  - 5450e8b28cb4b ("dbg: validate dram_alloc_id from debug TLV")
  - 1f602dd4678ab ("Don't allocate a DRAM buffer with an invalid ID")
  - 80f864fa6fa79 and 27a4816f37ce9 (refactors)

  The siblings are independent hardening; 5450e8b28cb4b sits on top of
this one but is not needed by it. Earlier hardening already in the tree:
856ab29632c50 ("bound aligned TLV walk length") and 9318bc0c41b24
("guard against division by zero…").
- **3.4 Author.** Intel iwlwifi developer with several recent input-
  validation fixes (e.g. 56fe437aef2dc, a31b0e535fd11, 9d7657aae8c15).
  Applied by the subsystem maintainer.
- **3.5 Dependencies.** None. The patch only uses existing struct fields
  and applies to the identical blob.

## Phase 4: Mailing list

- **4.1 Submission.** `b4 dig` found it as `[PATCH iwlwifi-next 07/15]`
  in the "wifi: iwlwifi: updates - 2026-09-21" batch. That batch is
  unrelated patches, not a dependent series. Only v1 exists, and the
  applied version matches it.
- **4.2 Recipients.** To the maintainer (Miri), Cc linux-wireless.
- **4.3 Bug report.** None; the problem was found by code inspection.
- **4.4 Related patches.** Patches 06, 08, 10 and 11 in the same batch
  are other independent validation fixes. Patch 07 stands alone.
- **4.5 Discussion.** The saved thread had 16 messages (cover plus 15
  patches) and no replies. A lei search for the subject turned up only
  that thread, with no stable discussion.

## Phase 5: Code semantics

- **5.1 Functions.** The four handlers above, plus the consumer
  `iwl_dbg_tlv_apply_config()`.
- **5.2 Callers.** Handlers are reached through the `dbg_tlv_alloc[]`
  table from `iwl_dbg_tlv_alloc()`, which has two callers:
  - `iwl-drv.c:1399` parses TLVs from the main `.ucode` file when
    `enable_ini` is set. `enable_ini` defaults to `ENABLE_INI`, i.e. on.
  - `iwl_dbg_tlv_parse_bin()` parses the optional `iwl-debug-yoyo.bin`.
- **5.3 Consumer.** `apply_config` runs from `_iwl_dbg_tlv_time_point()`
  (iwl-dbg-tlv.c:1392–1415), which is fired automatically during
  firmware bring-up time points.
- **5.4 Reachability.** Triggered by a malformed firmware or debug file
  in the firmware search path. That needs root, not an unprivileged
  user. Once present, it fires on every device start.
- **5.5 Similar patterns.**
  `IWL_FW_INI_CONFIG_SET_TYPE_PERIPH_SCRATCH_HWM` reads `addr_val[0]`
  even when the TLV is exactly 20 bytes. This patch leaves that alone;
  it is a minor 4–8 byte over-read.

## Phase 6: Local tree

- **6.1** All the buggy code is present in v7.3.6.
- **6.2** The patch applies cleanly (identical blob, `git apply --check`
  OK).
- **6.3** No equivalent fix is in this tree.

## Phase 7: Subsystem

- **7.1** iwlwifi is IMPORTANT: it is the most common laptop Wi-Fi
  driver.
- **7.2** It is actively developed, with steady recent firmware-input
  hardening.

## Phase 8: Impact and risk

- **8.1 Who is affected:** every iwlwifi user with family > 8000. Debug
  TLVs in the main `.ucode` are parsed by default.
- **8.2 Trigger:** a malformed or crafted firmware or debug file. It
  needs root to install, and is unlikely with official linux-firmware.
- **8.3 Failure:** heap OOB read leading to an oops, a long loop holding
  NIC access, and arbitrary register writes. Severity is HIGH for
  robustness; security impact is limited by the root precondition.
- **8.4 Balance:** benefit is moderate (it closes a crash and memory-
  corruption path from malformed firmware input). Risk is very low (24
  lines, reordering plus one bounds check that valid TLVs always pass).

## Phase 9: Synthesis

**Evidence for:**
- A concrete u32 underflow leading to an out-of-bounds heap walk and
  device writes.
- Tiny, obviously correct and self-contained.
- Applies cleanly.
- The code has existed since 2021.
- Applied by the maintainer, and it matches the earlier dbg-tlv
  hardening already in this tree.

**Evidence against:**
- Needs a root-supplied malformed file.
- No user report.
- No public review discussion.

**Unresolved:**
- Whether any shipped firmware contains a conf-set TLV shorter than 20
  bytes. This is very unlikely, since current code would already
  misbehave on one.

**Stable rules:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct | PASS (verified by reading) |
| 2 | Real bug | PASS (underflow in `apply_config`) |
| 3 | Important | PASS (OOB read/oops and arbitrary register writes on
malformed input) |
| 4 | Small | PASS (+24/−10, one file) |
| 5 | No new features | PASS |
| 6 | Applies | PASS |

**Exception category:** none. This is a plain bug fix.

## Verification

- [Phase 1] Ran `git show ef292778d590e` on origin/master: tags as
  listed. `git describe --contains` gives next-20261014; `merge-base
  --is-ancestor` puts it in v7.4-rc1.
- [Phase 2] Read the local handlers (iwl-dbg-tlv.c:166–311): they are
  identical to the pre-patch code. Struct layouts in `fw/api/dbg-tlv.h`
  confirm `iwl_fw_ini_conf_set_tlv` = 8 + 12 = 20 bytes.
- [Phase 2] Read `iwl_dbg_tlv_apply_config()` (iwl-dbg-tlv.c:866–960):
  confirmed the unsigned `len` underflow and the per-iteration writes
  through prph, mem32 and CSR.
- [Phase 2] Read `iwl_dbg_tlv_add()`: the node payload is exactly
  `tlv->length` bytes.
- [Phase 3] Ran `git blame`: f21baf244112e6 and 1a5daead217c4b (2021)
  for config set, a9248de42464e5 (2019) for the other handlers.
- [Phase 3] Ran `git log v7.3..origin/master` on the file: sibling fixes
  listed, none needed as prerequisites.
- [Phase 3] Author history via `git log --author`.
- [Phase 4] `b4 dig -a`: single v1, patch 07/15 of an iwlwifi-next
  batch. Saved mbox: 16 messages, no replies, no stable Cc. A lei search
  for the subject returned only that thread.
- [Phase 5] Callers via `git grep`: `iwl-drv.c:1399` (gated on
  `enable_ini`, default `ENABLE_INI`) and `iwl_dbg_tlv_parse_bin()`. The
  `apply_config` call sites are in `_iwl_dbg_tlv_time_point()`.
- [Phase 5] The `iwl-drv.c` TLV walker bounds `tlv_len` against the
  remaining data (lines 846–858).
- [Phase 6] `git describe HEAD` = v7.3.6. The file blob equals
  `ef292778d590e~1`'s blob, and `git apply --check` passed.
- UNVERIFIED: that no shipped Intel firmware carries a conf-set TLV
  shorter than 20 bytes. This is reasoned from the existing
  `apply_config` assumption, not checked against linux-firmware blobs.

**YES**

 .../net/wireless/intel/iwlwifi/iwl-dbg-tlv.c  | 34 +++++++++++++------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
index 7f2e157ceec39..5576598cc6e7b 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
@@ -167,11 +167,13 @@ static int iwl_dbg_tlv_alloc_hcmd(struct iwl_trans *trans,
 				  const struct iwl_ucode_tlv *tlv)
 {
 	const struct iwl_fw_ini_hcmd_tlv *hcmd = (const void *)tlv->data;
-	u32 tp = le32_to_cpu(hcmd->time_point);
+	u32 tp;
 
 	if (le32_to_cpu(tlv->length) <= sizeof(*hcmd))
 		return -EINVAL;
 
+	tp = le32_to_cpu(hcmd->time_point);
+
 	/* Host commands can not be sent in early time point since the FW
 	 * is not ready
 	 */
@@ -194,9 +196,14 @@ static int iwl_dbg_tlv_alloc_region(struct iwl_trans *trans,
 {
 	const struct iwl_fw_ini_region_tlv *reg = (const void *)tlv->data;
 	struct iwl_ucode_tlv **active_reg;
-	u32 id = le32_to_cpu(reg->id);
-	u8 type = reg->type;
 	u32 tlv_len = sizeof(*tlv) + le32_to_cpu(tlv->length);
+	u32 id;
+	u8 type;
+
+	if (le32_to_cpu(tlv->length) < sizeof(*reg))
+		return -EINVAL;
+
+	id = le32_to_cpu(reg->id);
 
 	/*
 	 * The higher part of the ID from version 2 is debug policy.
@@ -205,9 +212,6 @@ static int iwl_dbg_tlv_alloc_region(struct iwl_trans *trans,
 	if (le32_to_cpu(reg->hdr.version) >= 2)
 		id &= IWL_FW_INI_REGION_ID_MASK;
 
-	if (le32_to_cpu(tlv->length) < sizeof(*reg))
-		return -EINVAL;
-
 	/* for safe use of a string from FW, limit it to IWL_FW_INI_MAX_NAME */
 	IWL_DEBUG_FW(trans, "WRT: parsing region: %.*s\n",
 		     IWL_FW_INI_MAX_NAME, reg->name);
@@ -217,6 +221,8 @@ static int iwl_dbg_tlv_alloc_region(struct iwl_trans *trans,
 		return -EINVAL;
 	}
 
+	type = reg->type;
+
 	if (type <= IWL_FW_INI_REGION_INVALID ||
 	    type >= IWL_FW_INI_REGION_NUM) {
 		IWL_ERR(trans, "WRT: Invalid region type %u\n", type);
@@ -263,13 +269,14 @@ static int iwl_dbg_tlv_alloc_trigger(struct iwl_trans *trans,
 				     const struct iwl_ucode_tlv *tlv)
 {
 	const struct iwl_fw_ini_trigger_tlv *trig = (const void *)tlv->data;
-	u32 tp = le32_to_cpu(trig->time_point);
-	u32 rf = le32_to_cpu(trig->reset_fw);
+	u32 tp, rf;
 	struct iwl_ucode_tlv *new_tlv;
 
 	if (le32_to_cpu(tlv->length) < sizeof(*trig))
 		return -EINVAL;
 
+	tp = le32_to_cpu(trig->time_point);
+
 	if (tp <= IWL_FW_INI_TIME_POINT_INVALID ||
 	    tp >= IWL_FW_INI_TIME_POINT_NUM) {
 		IWL_ERR(trans,
@@ -278,6 +285,8 @@ static int iwl_dbg_tlv_alloc_trigger(struct iwl_trans *trans,
 		return -EINVAL;
 	}
 
+	rf = le32_to_cpu(trig->reset_fw);
+
 	IWL_DEBUG_FW(trans,
 		     "WRT: time point %u for trigger TLV with reset_fw %u\n",
 		     tp, rf);
@@ -300,8 +309,13 @@ static int iwl_dbg_tlv_config_set(struct iwl_trans *trans,
 				  const struct iwl_ucode_tlv *tlv)
 {
 	const struct iwl_fw_ini_conf_set_tlv *conf_set = (const void *)tlv->data;
-	u32 tp = le32_to_cpu(conf_set->time_point);
-	u32 type = le32_to_cpu(conf_set->set_type);
+	u32 tp, type;
+
+	if (le32_to_cpu(tlv->length) < sizeof(*conf_set))
+		return -EINVAL;
+
+	tp = le32_to_cpu(conf_set->time_point);
+	type = le32_to_cpu(conf_set->set_type);
 
 	if (tp <= IWL_FW_INI_TIME_POINT_INVALID ||
 	    tp >= IWL_FW_INI_TIME_POINT_NUM) {
-- 
2.53.0

