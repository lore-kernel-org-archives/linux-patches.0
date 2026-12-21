Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873552;
	b=G8rNqSEhz9p2CinyDaB9hiEMokWAMkVpB+6rV1/KFC/fOnxRDZM38+T6mZXNOoKTNZLm
	 D9bHjmAqtdptsCi/nko2UxHz/AlCC0EVW0hZUw9hQKf2lbe3dE5/3iYKASBQ8gZ3JsSUi
	 ua93kvjGND5PdxOh3/J+BSfo/jKc7rDjjsZ208LG6cZ9aFu65S3dwTbA7ITUGpcBjtcut
	 7SyAYuyHykSDv/DdiMxkduEayb6HN6hDhze3egnF+Z0DTi9BU3uDzOf/Hh5Vg58FP0r7G
	 wFFWaMGV0mVJPXARFDmAWJ25PPj4aJCskOY1NYYE6wDUa63G9lUEHQLvqSN0xP/oeyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=o4lktDaGomXGR+wVOJIf30N9pgXtRCp6DhHF1hX4Y3U=;
	b=NAg7ifi0QFZu9FxCXnOeB7BgdJi9+It1dfl126NsEMjNIHsW21e9asmnLvav14Ywqcaj
	 E/owM0ewg14+92zmSHCuFVfAZImn+Mf4JdEeZEdB3AMVRodpeNDxS2rZFSQjdFV4SxoSG
	 kMpuWvhjk6+HMCntTMMiwfSwChkq5QON6IgOoRrJiO7fXfViB1u3imVNwYFgrd18sBSEW
	 awQjcmP0hKuOhtCuSHk1Muu57ZDtCC8hye7mjAdzeYcsHCkkeCWrsYNhd35Zx2SeVEd4k
	 x7MS/JdGv2I3zzxLg7v10K01dZxrkojByYfPOHlA2az+H+POUsurLI517UlMDL0i4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RTgH/91U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038DD606C8B5;
	Mon, 21 Dec 2026 17:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTgH/91U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705F41F000DA;
	Mon, 21 Dec 2026 17:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873551;
	bh=o4lktDaGomXGR+wVOJIf30N9pgXtRCp6DhHF1hX4Y3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RTgH/91UOTiNQEY9iskcokV/oyLyPHmtS2WFfiKnGxxC82MxNRRJXBdNmKldmT4+L
	 qsii+zPXpdl0WUYCF4KaZEonD/GkKhexDMQr1D6sa6fpe3S8XmeIslOgZq8RdIww0Q
	 VaQn1an4/lQmsVw09o9BOrtM+A6X2XhlpfIaYrEoYKcMsK0dXiqSCA4CZaCVeoflE6
	 d0taeZgS04zQnQVneounorOd9G9ZIrwpboHXvWiXoNppnGlXWutMmrq6nbVBuf6Iv9
	 XPFKvkOAt3d2wxFcx7vaJpCOA0T30fV8tIrLzYkRJG61I297DUfxO0asA3Vbe7A0o8
	 AHpIIwQPQpscQ==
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: iwlwifi: fw: harden UEFI reduced-power TLV parsing
Date: Mon, 21 Dec 2026 11:51:46 -0500
Message-ID: <20261221171316.1184659-191-sashal@kernel.org>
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

[ Upstream commit c9e7a64a7376700f712642cf8b4a122faad47069 ]

UEFI reduced-power parsing advanced by ALIGN(tlv_len, 4) but
validated only tlv_len. When remaining bytes were between these
values, len could underflow and parsing could continue past the
buffer boundary.

Validate remaining bytes against the aligned length before
advancing in both TLV walkers.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Assisted-by: GitHubCopilot:GPT-5.3-Codex
Link: https://patch.msgid.link/20260926201527.2552432e98e8.I570750f27d9530d4c76922d2699a272d9c60a0ab@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Phase 1: Commit message**
- 1.1 Record: subsystem `wifi: iwlwifi: fw:`. The verb is "harden": it
  adds bounds validation to the UEFI reduced-power TLV parser.
- 1.2 Record: tags are the author's SoB (Pagadala Yesu Anjaneyulu,
  Intel), `Assisted-by: GitHubCopilot:GPT-5.3-Codex`, a Link to
  patch.msgid.link, and the SoB of iwlwifi maintainer Miri Korenblit.
  There are no Reported-by, Tested-by, Fixes: or Cc: stable tags.
- 1.3 Record: both walkers check `len < tlv_len` but then subtract
  `ALIGN(tlv_len, 4)`. When 1–3 bytes are missing, `len` (a size_t)
  wraps to a huge value and the walk continues past the end of the
  buffer.
- 1.4 Record: this is a real bounds bug fix (size_t underflow leading to
  an out-of-bounds read), even though the subject says "harden".

**Phase 2: Diff**
- 2.1 Record: one file, `fw/uefi.c`, about +27/−8. It touches
  `iwl_uefi_reduce_power_section()` and `iwl_uefi_reduce_power_parse()`.
  Surgical, single file.
- 2.2 Record: both walkers now compute `tlv_len_aligned` once. They
  reject a u32 ALIGN wrap and require `len >= tlv_len_aligned` before
  advancing. The SKU debug print moves after the existing length check,
  and two `%d` formats become `%u`. Nothing else changes.
- 2.3 Record: bounds / integer-underflow bug. Example: remaining len =
  13 and tlv_len = 13. The old check passes, then `len -= 16` wraps.
  `data` now points past the kmemdup'd buffer, and the loop keeps
  reading TLV headers from adjacent heap memory.
- 2.4 Record: obviously correct. The only behaviour change is that an
  image whose last TLV is unpadded is now rejected. With the old code
  such an image already underflowed and walked into garbage, so a
  working image cannot rely on that. Regression risk is very low.

**Phase 3: Git history**
- 3.1 Record: blame shows every changed line comes from 9dad325f9d575
  ("iwlwifi: support loading the reduced power table from UEFI"), which
  landed in v5.14. The bug has been present in every tree since then.
- 3.2 Record: there is no Fixes: tag. The implied origin is
  9dad325f9d575, which is in this tree.
- 3.3 Record: sibling fix f051995c53958 ("validate UEFI reduced-power
  SKU TLV length") is in v7.3 and in HEAD. The diff's context includes
  its check, so that prerequisite is present. There were no follow-up
  fixes upstream after c9e7a64a73767.
- 3.4 Record: the author is an Intel iwlwifi developer who sent several
  validation fixes in the same cycle, for example "reject empty UEFI DSM
  query bitmap".
- 3.5 Record: no other dependencies. `git apply --check` applies cleanly
  to 7.3.6; all hunks land at offset −78.

**Phase 4: Mailing list**
- 4.1 Record: `b4 dig` matched patch 06/15 of "[PATCH v2 iwlwifi-next
  00/15] wifi: iwlwifi: updates - 2026-09-24".
  - Dan Carpenter's smatch run reported a duplicate `tlv_len < 12` check
    in the linux-next version.
  - Miri replied she would fix it. The committed version c9e7a64a73767
    contains only one SKU length check, at line 344.
  - Nobody NAKed the patch.
- 4.2 Record: the patch went to linux-wireless and was applied by the
  iwlwifi maintainer.
- 4.3 Record: there is no bug report; the issue was found by AI-assisted
  code review.
- 4.4 Record: the patch stands alone. The other 14 patches in the series
  are unrelated.
- 4.5 Record: lei found that sibling f051995c was taken into 6.18.61 as
  46403a03d416e. This commit itself appears only in the "Networking for
  7.4" pull request.

**Phase 5: Semantics**
- Record: the call chain is mvm/mld firmware start → `iwl_pnvm_load()` →
  `iwl_pnvm_load_reduce_power_to_trans()` →
  `iwl_uefi_reduce_power_parse()`.
- Record: parsed MEM_DESC chunks are later copied into DMA memory by
  `memcpy(dram->block, …)` in `pcie/ctxt-info-v2.c`. So an out-of-bounds
  walk can either oops on an unmapped page or copy adjacent heap memory
  to the device.
- Record: the input is the UEFI variable `UefiCnvWlanReducedPower`. It
  is supplied by the OEM BIOS or written by root through efivarfs;
  unprivileged users cannot set it.
- Record: `pnvm.c` has the same ALIGN pattern for the firmware-file
  parser. Upstream has not fixed that one yet, and this commit does not
  depend on it.

**Phase 6: Local tree**
- Record: the tree is v7.3.6. The buggy code is present unchanged, and
  the sibling prerequisite is already in.
- Record: no earlier version of this fix is in the tree, and the patch
  applies cleanly.

**Phase 7: Subsystem**
- Record: iwlwifi, an IMPORTANT driver. Intel Wi-Fi is very common on
  laptops, and the UEFI PNVM/reduced-power path applies to AX210 and
  later.

**Phase 8: Impact**
- Record: affects users of Intel AX210+ cards whose platform provides
  the UEFI variable.
- Record: the trigger is a malformed UEFI variable, from a buggy BIOS or
  a root user.
- Record: the failure is a heap out-of-bounds read during Wi-Fi bring-
  up: an oops, or adjacent heap contents copied to the device. Severity
  is MEDIUM-HIGH, with low likelihood.
- Record: benefit is moderate and risk is very low. The same class of
  fix, the SKU-length check, was already accepted into stable.

**Phase 9: Synthesis**
- For backporting:
  - It fixes a real size_t underflow that leads to an out-of-bounds
    read.
  - The code has existed since v5.14.
  - The fix is small, obviously correct, maintainer-applied, applies
    cleanly, and has no follow-up fixes.
  - A sibling fix to the same parser was already taken into stable.
- Against: there is no real-world report, the trigger needs malformed
  firmware data or root, and the patch includes some debug-format churn.
- Stable rules:
  1. Obviously correct and tested: PASS.
  2. Fixes a real bug: PASS (out-of-bounds read).
  3. Important issue: PASS (memory safety).
  4. Small and contained: PASS (about 35 lines, one file).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- No exception category applies.

**Verification**
- [Phase 1] Read the commit message of upstream c9e7a64a73767; its tags
  are as listed above.
- [Phase 2] Read the local walkers at `fw/uefi.c:169-283` and confirmed
  the `len < tlv_len` / `len -= ALIGN()` mismatch.
- [Phase 3] `git blame` traced the lines to 9dad325f9d575, first in the
  5.14 merge window.
- [Phase 3] `git merge-base --is-ancestor` showed f051995c53958 is in
  v7.3 and HEAD, and c9e7a64a73767 is in v7.4-rc1 but not in HEAD.
- [Phase 3] No commits touch `uefi.c` after c9e7a64a73767 other than an
  unrelated io-helper move.
- [Phase 4] `b4 dig -a` found v2 patch 06/15. `b4 dig -m` produced the
  thread; I decoded Dan Carpenter's smatch report and Miri's reply.
- [Phase 4] Confirmed the committed file contains a single
  `sizeof(*tlv_sku_id)` check.
- [Phase 4] `lei q` found the sibling in 6.18.61-rc1 as 0158/1005, and
  this commit only in the 7.4 networking pull.
- [Phase 5] `git grep` found the `iwl_pnvm_load` callers in mvm/fw.c and
  mld/fw.c, and the chunk memcpy in `ctxt-info-v2.c:381`.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds
  with all hunks at offset −78.
- UNVERIFIED: whether any shipping BIOS actually carries a malformed or
  unpadded reduced-power variable. I did not build-test the patched
  file.

This is a small, correct bounds-check fix for an out-of-bounds read in
firmware-data parsing. It has been present since 5.14, applies cleanly
to this tree, and has a sibling fix already in stable.

**YES**

 drivers/net/wireless/intel/iwlwifi/fw/uefi.c | 47 ++++++++++++++------
 1 file changed, 33 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/uefi.c b/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
index 7c290b526383d..519524cd66842 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
@@ -173,15 +173,24 @@ static int iwl_uefi_reduce_power_section(struct iwl_trans *trans,
 	memset(pnvm_data, 0, sizeof(*pnvm_data));
 
 	while (len >= sizeof(*tlv)) {
-		u32 tlv_len, tlv_type;
+		u32 tlv_len, tlv_type, tlv_len_aligned;
 
 		len -= sizeof(*tlv);
 		tlv = (const void *)data;
 
 		tlv_len = le32_to_cpu(tlv->length);
 		tlv_type = le32_to_cpu(tlv->type);
+		tlv_len_aligned = ALIGN(tlv_len, 4);
 
-		if (len < tlv_len) {
+		/* Make sure ALIGN() did not overflow for a malformed TLV length. */
+		if (tlv_len_aligned < tlv_len) {
+			IWL_ERR(trans,
+				"TLV len overflows on alignment: %u\n",
+				tlv_len);
+			return -EINVAL;
+		}
+
+		if (len < tlv_len_aligned) {
 			IWL_ERR(trans, "invalid TLV len: %zd/%u\n",
 				len, tlv_len);
 			return -EINVAL;
@@ -200,13 +209,13 @@ static int iwl_uefi_reduce_power_section(struct iwl_trans *trans,
 				     "New REDUCE_POWER section started, stop parsing.\n");
 			goto done;
 		default:
-			IWL_DEBUG_FW(trans, "Found TLV 0x%0x, len %d\n",
+			IWL_DEBUG_FW(trans, "Found TLV 0x%0x, len %u\n",
 				     tlv_type, tlv_len);
 			break;
 		}
 
-		len -= ALIGN(tlv_len, 4);
-		data += ALIGN(tlv_len, 4);
+		len -= tlv_len_aligned;
+		data += tlv_len_aligned;
 	}
 
 done:
@@ -227,15 +236,24 @@ int iwl_uefi_reduce_power_parse(struct iwl_trans *trans,
 	IWL_DEBUG_FW(trans, "Parsing REDUCE_POWER data\n");
 
 	while (len >= sizeof(*tlv)) {
-		u32 tlv_len, tlv_type;
+		u32 tlv_len, tlv_type, tlv_len_aligned;
 
 		len -= sizeof(*tlv);
 		tlv = (const void *)data;
 
 		tlv_len = le32_to_cpu(tlv->length);
 		tlv_type = le32_to_cpu(tlv->type);
+		tlv_len_aligned = ALIGN(tlv_len, 4);
+
+		/* Make sure ALIGN() did not overflow for a malformed TLV length. */
+		if (tlv_len_aligned < tlv_len) {
+			IWL_ERR(trans,
+				"TLV len overflows on alignment: %u\n",
+				tlv_len);
+			return -EINVAL;
+		}
 
-		if (len < tlv_len) {
+		if (len < tlv_len_aligned) {
 			IWL_ERR(trans, "invalid TLV len: %zd/%u\n",
 				len, tlv_len);
 			return -EINVAL;
@@ -245,22 +263,23 @@ int iwl_uefi_reduce_power_parse(struct iwl_trans *trans,
 			const struct iwl_sku_id *tlv_sku_id =
 				(const void *)(data + sizeof(*tlv));
 
-			IWL_DEBUG_FW(trans,
-				     "Got IWL_UCODE_TLV_PNVM_SKU len %d\n",
-				     tlv_len);
 			if (tlv_len < sizeof(*tlv_sku_id)) {
 				IWL_ERR(trans, "invalid PNVM SKU TLV len: %u\n",
 					tlv_len);
 				return -EINVAL;
 			}
 
+			IWL_DEBUG_FW(trans,
+				     "Got IWL_UCODE_TLV_PNVM_SKU len %u\n",
+				     tlv_len);
+
 			IWL_DEBUG_FW(trans, "sku_id 0x%0x 0x%0x 0x%0x\n",
 				     le32_to_cpu(tlv_sku_id->data[0]),
 				     le32_to_cpu(tlv_sku_id->data[1]),
 				     le32_to_cpu(tlv_sku_id->data[2]));
 
-			data += sizeof(*tlv) + ALIGN(tlv_len, 4);
-			len -= ALIGN(tlv_len, 4);
+			data += sizeof(*tlv) + tlv_len_aligned;
+			len -= tlv_len_aligned;
 
 			if (sku_id[0] == tlv_sku_id->data[0] &&
 			    sku_id[1] == tlv_sku_id->data[1] &&
@@ -274,8 +293,8 @@ int iwl_uefi_reduce_power_parse(struct iwl_trans *trans,
 				IWL_DEBUG_FW(trans, "SKU ID didn't match!\n");
 			}
 		} else {
-			data += sizeof(*tlv) + ALIGN(tlv_len, 4);
-			len -= ALIGN(tlv_len, 4);
+			data += sizeof(*tlv) + tlv_len_aligned;
+			len -= tlv_len_aligned;
 		}
 	}
 
-- 
2.53.0

