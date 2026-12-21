Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874214;
	b=eKn3kARwAEC/YfbsHMLEc0gSWrsWjEHzGA5+dY/XOCPN61i2OTaqMPr19gRQDBClESLz
	 U0WtwNKpQ3JivXIYuPvxcgPSCLNd9EDiXs02WCJIMBeUMdTbrenkQbg5eqGvCad5Fe6hC
	 9pF+YJ2sLfx45K+eTBhzca7yaYIZ14kZFTD5bpz8qNaD02YGqrHI4evePoJWH/RBBkPbF
	 EY/qHFowPvntDSwu2jl9wAvz7D6paW3F133RS1tE0ZkKUWThpT8gzhEUWHkxmi2P5+NNU
	 ujNacMU3zrtPA+Z42EVS+ISvmOiR0QBhu6eEfqo8Eimu9jh1w+C6a0BNXT18p/hmPlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EVsju+21E/m5B/QlFy690kanPdPjox45GLzePK6zaSw=;
	b=qwIyoav0+Y1zcYlKeXbiihnbY1Mv+FFLTVQl+/Gtbalvp+XoholVjGOQhBll8fx9NStf
	 JGNrqk4+LvjB0fjlAGRu9J+zesO4OAFxqxas4xR4GbgngDD/JDjsY/gqPh+U8YHo7sE4k
	 99BeOLCGdM8k5S5j3qsHRGY1tbU5My+bpnUYXYESXIcukcXzpU6O7lyUp9JSddn/PtVqC
	 PHf/m8TT9Nda6M3G2xMvPhnamG4H5/kVVuWXU4XztU3I7lwW92/805nCJpgkF2LSvcWFf
	 beKICui6ZATJnOfCUgdA8D7+8rByQfbzZ8HhV06nhX3al/DbNNwjjITGylLePbqY8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqVPpXxH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2889660795B4;
	Mon, 21 Dec 2026 17:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqVPpXxH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983581F000DB;
	Mon, 21 Dec 2026 17:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874214;
	bh=EVsju+21E/m5B/QlFy690kanPdPjox45GLzePK6zaSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CqVPpXxHQSIeyUh6yRzdAnLxBu+LFkYuLANKc3wGLtMt/CtLfpgG0gO4lC/lKrCBd
	 ZTht0HOj6UVn8yYDyxzdgH5j2CLRpGkYpPh4iV+PGLLQzRF3Ll3vVyVckbGHrli+Sq
	 VW4clk8Qu+Zp/pZ2Il7JdW9gLnL4zCE8tFqA6B5lM1HqbNG07xGqTxE7qITNrsaJ27
	 5lO8c67w8kX51DbDI0tDGBYiwdBxMAFCYPm1WMqrSLTXsic8X6CM9tUpepuJxFNUMd
	 xn+q4gzXVINJSDBUMoa90ufIG5Id+0CovVhXKTuBDoRbxuIrbBPMaJVMTD1wNZ22Xq
	 DGtGAP8CAdOkg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: iwlwifi: fw: fix dbg dest TLV size check by version
Date: Mon, 21 Dec 2026 11:57:37 -0500
Message-ID: <20261221171316.1184659-542-sashal@kernel.org>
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

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

[ Upstream commit b6b944fe45cbb30e4a9ddbd30b0f86290f3db5da ]

Validate FW_DBG_DEST TLV size before using it:
Validate the version byte first, then check the length of each version
of the payload.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Link: https://patch.msgid.link/20260922144819.7eb8d71ff962.I81295f046c785da613331c6a619897ccf66007d6@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: wifi: iwlwifi: fw: fix dbg dest TLV size check by version
(local tree: v7.3.6)

### Phase 1: Commit message
- **1.1** Subsystem `wifi: iwlwifi: fw:`. The verb is "fix": validate
  the FW_DBG_DEST TLV length before using it.
- **1.2** Tags: author SoB (Pagadala Yesu Anjaneyulu, Intel), Link:
  patch.msgid.link, maintainer SoB (Miri Korenblit, iwlwifi maintainer).
  There is no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3** The message says the version byte has to be checked first,
  then the payload length for each version. It gives no symptom and no
  trace.
- **1.4** Record: this is an openly labelled bounds-check fix, not a
  hidden one.

### Phase 2: Diff
- **2.1** One file, `iwl-drv.c`, +7 lines in `iwl_parse_tlv_firmware()`,
  case `IWL_UCODE_TLV_FW_DBG_DEST`. Surgical.
- **2.2** Before the patch, the code read the version byte, then
  `monitor_mode`, then computed `n_dest_reg = tlv_len - offsetof(...,
  reg_ops)` without checking `tlv_len`. After the patch it rejects
  (`goto invalid_tlv_len`, so the firmware load fails with -EINVAL) any
  TLV shorter than 1 byte, any version-1 TLV shorter than `sizeof(struct
  iwl_fw_dbg_dest_tlv)` (18 bytes), and any version-0 TLV shorter than
  `sizeof(struct iwl_fw_dbg_dest_tlv_v1)` (22 bytes).
- **2.3** Bug class: out-of-bounds read plus unsigned underflow.
  - `n_dest_reg` is a `u8` (`fw/img.h:167`). With `tlv_len < 22`
    (version 0), `tlv_len - 22` wraps. Truncated to u8 and divided by
    12, it gives up to 21 register ops.
  - Later, at `iwl-drv.c:1749-1780`, `kmalloc(22 + 12*n)` and `memcpy`
    read that many bytes from the TLV start. That is up to about 250
    bytes past a short TLV, and past the end of the firmware buffer if
    the TLV sits at the end of the file.
  - Those garbage `reg_ops` then reach `trans->dbg` (`mvm/ops.c:1440`)
    and are written to device registers (`pcie/gen1_2/trans.c:881`).
  - A zero-length TLV at the end of the file also reads the version byte
    out of bounds.
- **2.4** The fix is obviously correct: the struct mapping is right
  (version 1 → `dest`, version 0 → `dest_v1`), and both structs are
  `__packed`, so `sizeof` equals `offsetof(reg_ops)`. After the check,
  `22 + 12*n <= tlv_len` holds. The only behaviour change is rejecting
  malformed TLVs, which real Intel firmware never contains. Regression
  risk is negligible.

### Phase 3: Git history
- **3.1** Blame: the block comes from 490fefebb6db4 (v3.19, the "debug
  .ucode format"), fd527eb5d2293 (v4.16), 17b809c9b22e3 (v4.20) and
  73c289bac0591 (v5.19). The missing check has existed for about 10
  years.
- **3.2** There is no Fixes: tag. The unchecked code goes back to
  490fefebb6db4, which is in this tree.
- **3.3** This is a standalone hardening change, the same type as
  acad742714bdc ("bound aligned TLV advance in FW parser") and
  d13d5d299c11b ("validate SEC_RT TLV minimum size"). Both are already
  in v7.2 and in HEAD. The fix has no prerequisites.
- **3.4** The author is an Intel iwlwifi developer and the commit went
  through the iwlwifi maintainer's tree. Several other validation fixes
  landed in the same period (NVM read length, empty UEFI DSM bitmap, TAS
  response bounds).
- **3.5** No dependencies; it only uses existing locals and the existing
  label.

### Phase 4: Mailing list
- **4.1** `b4 dig` finds `[PATCH iwlwifi-next 14/15]` from 2026-09-22,
  v1 only. The saved thread has 16 messages (cover letter plus 15
  patches) and no replies: no review, no NAK, no stable nomination.
- **4.2** It was posted by the iwlwifi maintainer as part of a routine
  pull series.
- **4.3** There is no bug report; the fix appears to come from code
  audit.
- **4.4** The other patches in the series are unrelated and this one
  does not depend on them.
- **4.5** A lore search hit a stable release shortlog that lists this
  subject. Per instructions, I did not use that as a decision input. I
  found no objections anywhere.

### Phase 5: Code semantics
- `iwl_parse_tlv_firmware()` runs from the async firmware-load callback
  at device probe or reload, which is common for every iwlwifi user.
- The bad path is reachable only with a malformed `.ucode` file in the
  firmware path. Installing one needs root or a compromised firmware
  supply, so unprivileged users cannot trigger it.
- The sibling pattern (a TLV case consuming a fixed header without
  checking its length) has already been fixed elsewhere in this parser,
  e.g. SEC_RT and IWL_UCODE_TLV_FW_VERSION's exact-length check.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. The buggy code is present verbatim at
  `iwl-drv.c:1101-1149`.
- **6.2** `git apply --check` of the upstream commit (b6b944fe45cbb, in
  v7.4-rc1) passes cleanly.
- **6.3** No equivalent fix is present. The only iwlwifi changes between
  v7.3 and v7.3.6 are two unrelated mld/mvm commits.

### Phase 7: Subsystem
iwlwifi is IMPORTANT: it is the Intel Wi-Fi driver on a very large share
of laptops. It is actively developed.

### Phase 8: Impact and risk
- **8.1** Affected: users of iwlwifi hardware.
- **8.2** Trigger: a malformed or crafted firmware file. Root-only and
  rare.
- **8.3** Failure mode: out-of-bounds read of up to about 250 bytes,
  which can oops if it crosses the end of the vmapped firmware buffer,
  plus garbage values programmed into device debug registers. Severity
  is MEDIUM given the trusted-input threat model.
- **8.4** Benefit is low to medium and risk is very low: 7 lines that
  only add rejection of impossible input. The ratio is favourable.

### Phase 9: Synthesis
- **For backporting:** a real OOB read and underflow with memory-safety
  consequences; a trivially correct, self-contained 7-line fix; a clean
  apply; code present for a decade; the maintainer-tree commit is in
  v7.4-rc1 with no follow-up fixes. The sibling parser-hardening fix
  acad742714bdc was taken into the 6.12.y, 6.18.y and 7.2.y stable
  trees, which is precedent for this class.
- **Against:** firmware is a trusted, root-controlled input; there is no
  user report; nobody reviewed the patch on the list.
- **Stable rules:**
  1. Obviously correct: PASS. The bounds match the packed struct sizes.
  2. Real bug: PASS. Underflow leads to OOB read and garbage register
     writes on malformed input.
  3. Important: PASS, at moderate strength (memory-safety OOB read,
     trusted-input trigger).
  4. Small: PASS (+7 lines).
  5. No new features: PASS.
  6. Applies: PASS (clean).
- **Exception category:** none.

The fix closes a real out-of-bounds read in the firmware TLV parser at
essentially zero regression risk, and it matches parser-hardening fixes
the stable trees already took.

### Verification
- [Phase 1] Read the full commit message: no Reported-by, Tested-by or
  Fixes: tags; maintainer SoB from Miri Korenblit.
- [Phase 2] Read `fw/file.h`: `iwl_fw_dbg_dest_tlv_v1` is 22 bytes
  packed, `iwl_fw_dbg_dest_tlv` is 18 bytes packed, `iwl_fw_dbg_reg_op`
  is 12 bytes. `fw/img.h:167`: `n_dest_reg` is a u8.
- [Phase 2] Read `iwl-drv.c:1749-1793`: `kmalloc` and `memcpy` are sized
  by `n_dest_reg`, so a short TLV causes an over-read.
- [Phase 2] Read `iwl-drv.c:846-868`: the loop only checks `tlv_len`
  against the remaining file, not against the per-type minimum.
- [Phase 3] `git blame`: the lines come from 490fefebb6db4 (v3.19),
  fd527eb5d2293, 17b809c9b22e3 and 73c289bac0591.
- [Phase 3] Located the upstream commit b6b944fe45cbb in linux-
  next/master. `git merge-base` shows it is in v7.4-rc1. No commits
  reference it as Fixes:.
- [Phase 4] `b4 dig -a`: the patch is 14/15 of the iwlwifi-next series
  from 2026-09-22, v1 only. `b4 dig -m`: the thread has 16 messages and
  no replies.
- [Phase 4] `lei q`: found no discussion or objection.
- [Phase 5] Grepped `n_dest_reg` consumers: `mvm/ops.c:1440` and
  `pcie/gen1_2/trans.c:881`, where the register ops are written to
  hardware.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` of the upstream
  patch succeeds.
- [Phase 6] Sibling acad742714bdc is present in stable/linux-6.12.y
  (528fa9eb14c20), stable/linux-6.18.y (7aa9097623afb) and 7.2.y.
  d13d5d299c11b is in neither 6.12.y nor 6.18.y.
- UNVERIFIED: no build or runtime test, and no reproduction with a
  crafted firmware file. Whether the over-read crosses a page boundary
  depends on the file layout.

**YES**

 drivers/net/wireless/intel/iwlwifi/iwl-drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
index 7f1515dfc5bf9..c4167eb677105 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
@@ -1103,10 +1103,17 @@ static int iwl_parse_tlv_firmware(struct iwl_drv *drv,
 			const struct iwl_fw_dbg_dest_tlv_v1 *dest_v1 = NULL;
 			u8 mon_mode;
 
+			if (tlv_len < sizeof(*pieces->dbg_dest_ver))
+				goto invalid_tlv_len;
+
 			pieces->dbg_dest_ver = (const u8 *)tlv_data;
 			if (*pieces->dbg_dest_ver == 1) {
+				if (tlv_len < sizeof(*dest))
+					goto invalid_tlv_len;
 				dest = (const void *)tlv_data;
 			} else if (*pieces->dbg_dest_ver == 0) {
+				if (tlv_len < sizeof(*dest_v1))
+					goto invalid_tlv_len;
 				dest_v1 = (const void *)tlv_data;
 			} else {
 				IWL_ERR(drv,
-- 
2.53.0

