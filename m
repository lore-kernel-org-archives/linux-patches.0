Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874586;
	b=c+d2UfJDiblmS9qTsuF/CXkFMA6UdJRsiDq4omdTAPLuSGXRCLBrd/SBELHq6a28mGbF
	 sJGxH4rBdcagvbCq7M69cHi6D0nN7nLfDzZ19a3J0ivcWvlMWrGluq/CyJSLNdYpr2Tll
	 mmunKyG4ivmbGNwyt73YrbB0028lKyti6pLKWJy3TFIGtEHNuztQ8VDbps6YFeG2y3tjY
	 oYTZdqPWT9DIEJyRVo1fwuLaLHB/wY0rnthdXEZ1bOJQ4wz/jEfU05Kq7XN4prBdhdc9r
	 B4FTVy/dYGLPkjXQE76Gqs8orXKd9/1GDJmoA0tBwk6zFaGTxniA7IpjD1gQjSwSABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=VFaZqIDV5u/nF0OK0OgPRj3iTDW6Mb7g0w5URLakHMc=;
	b=t20TiHV+rn3DxyvtWx/cgZBlCTkgxYgMw2uzsMeypaSNNSS3oXuYTi5GHsW28HfUviLG
	 sTEKlm0YOTUCWPAN6feSvw8p+OqQ6kPkxozHoCjmhlgfF6PbwJIVo3lXrcGp0L6KldhLV
	 hCaWzQPgtMzl7e+JPKGVQXJ7ZlVmgUY4K86cK06WMBXrh6uf1Nl4SbXxuH6e2m3y6ucbr
	 C50wPz5pE+JguhZr1XhKXZDXDNf6WiKEeloiqlwrSDYpljPVDDDVz96nUKFYT7vfKEh2F
	 9eo4rtWzvBJJH71yV7f3Ji+ctRKoX4YtLlFji27P5C1EsVB/JlWwRHdt8kQl8js/upw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgbcJcne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B008B612EB0E;
	Mon, 21 Dec 2026 17:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgbcJcne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0BF1F000DC;
	Mon, 21 Dec 2026 17:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874586;
	bh=VFaZqIDV5u/nF0OK0OgPRj3iTDW6Mb7g0w5URLakHMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dgbcJcnel9fuLT+ghXNAR/KlzRv7p7SPhWzmosDhdaCxsHPXG4/Lne3zDEiO00wpF
	 dNsARrqnyoy5VMBF0EAR0xIZNyqDcjcujBbYfVUqPHJiPSfqyJnqa6Hd/wzsipRRG4
	 Vvm/nToAoO5fFX+2Sg6TsdygWkXzSNbPRFsyqBLvy0A1QxIr3ij9WNDF6ymXGyhBrL
	 wX9L8vbrNoDO+kItUiTqIRRN2cCEMrsW+8ukzrIsGkKmf4Koctbr9A5LH9/RLVIHFI
	 l4emMQj2QkKKsw7d+CzzQJKOWmsdQK9FGRidzChi+iS6iPE25rm3tHTjHv1yX9x1X8
	 i6hr9AIe7kAfA==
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: iwlwifi: fw: fix integer overflow in INI dump size calc
Date: Mon, 21 Dec 2026 12:01:05 -0500
Message-ID: <20261221171316.1184659-750-sashal@kernel.org>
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

[ Upstream commit 56fe437aef2dc9bd37ad2b0abd9404a65d69e102 ]

The INI debug dump get_size handlers compute the region size as
hdr_size + ranges * (size + sizeof(range)) using u32 arithmetic.
Both the per-range size and the number of ranges originate from
debug TLVs with no upper bound, so the multiplication and additions
can overflow u32. A small value passes the
size < sizeof(*header) check in iwl_dump_ini_mem_prep().

Add the size computation in each handler using
check_add_overflow()/check_mul_overflow() and return 0 when the
result would overflow. For the block handler the variable per-pair
sizes are summed with check_add_overflow() before computing size,
since that accumulation can overflow on its own.

Signed-off-by: Shahar Tzarfati <shahar.tzarfati@intel.com>
Assisted-by: GitHub-Copilot:claude-opus-4-8
Link: https://patch.msgid.link/20260921233730.0644f76cd8af.Id0d26b11fcdb33a5eff7824343caa6dc23385fd5@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Phase 1: Commit message forensics**

- **1.1 Subject.** Subsystem `wifi: iwlwifi: fw:`, verb "fix". It claims
  to fix u32 overflow in the INI debug-dump `get_size` handlers.
- **1.2 Tags.**
  - Signed-off-by: Shahar Tzarfati (Intel, the author) and Miri
    Korenblit (the iwlwifi maintainer who applied it).
  - Assisted-by: GitHub-Copilot.
  - Link: patch.msgid.link/20260921233730.0644f76cd8af…
  - There is no Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc:
    stable tag.
- **1.3 Body.** The region size is computed as `hdr + ranges * (size +
  sizeof(range))` in u32 arithmetic. Both `size` and `ranges` come from
  debug TLVs, and `size` has no upper bound. An overflow can produce a
  small value that still passes the `size < sizeof(*header)` check in
  `iwl_dump_ini_mem_prep()`. The fix computes the size with
  `check_add_overflow()`/`check_mul_overflow()` and returns 0 on
  overflow.
- **1.4 Hidden fix?** No. It is an explicit memory-safety fix, and the
  consequence (an undersized buffer followed by a large write) is only
  implied in the message. I verified that consequence in Phase 2.

**Phase 2: Diff analysis**

- **2.1 Scope.** One file, `fw/dbg.c`, +31/−6. Three functions change:
  `iwl_dump_ini_mem_get_size()`, `iwl_dump_ini_mem_block_get_size()` and
  `iwl_dump_ini_mon_dbgi_get_size()`. This is a surgical, single-file
  change.
- **2.2 Before and after.** Each handler used to return a possibly
  wrapped u32. Now each one returns 0 if any add or multiply overflows.
  If nothing overflows, the result is exactly the same as before,
  because the operations happen in the same order.
- **2.3 Mechanism.** This is an integer overflow that leads to a heap
  buffer overflow. I confirmed the path in this tree:
  1. `iwl_dump_ini_mem_prep()` calls
     `vzalloc(sizeof(*entry)+sizeof(*tlv)+size)` with the wrapped size.
  2. `iwl_dump_ini_mem()` then calls `ops->fill_range()`.
  3. For the device-memory regions, `iwl_dump_ini_dev_mem_iter()` calls
     `iwl_trans_read_mem_bytes_no_grab(..., range->data,
     le32_to_cpu(reg->dev_addr.size))`. That writes the full, unwrapped
     size into the small buffer.
  4. The `WARN(range_size > free_size)` check runs only after
     `fill_range()` has written, so it does not prevent the overflow.

  Example: `dev_addr.size = 0xFFFFFFF4`. Then `size + 12` wraps, the
computed region size becomes just the header size, and the check passes.
- **2.4 Quality.** The fix is obviously correct. Returning 0 is the
  existing "skip this region" path that `mem_prep` already handles.
  Regression risk is minimal, because the results for non-overflowing
  values are unchanged.

**Phase 3: Git history**

- **3.1 Blame.** The code comes from 8d534e96b5000a and c9fe75e9f34704
  (Shahar S Matityahu, 2018–2019), 66125c42fd59b4 (2023), and
  34bc27783a31a0 for the dbgi handler (2022). So the bug is old and is
  present in this tree.
- **3.2 Fixes: tag.** None to follow.
- **3.3 Related commits.** Upstream this is 56fe437aef2dc (first in
  next-20261014, v7.4 merge window). It is patch 6/15 of the "iwlwifi
  updates 2026-09-21" series. That series has related hardening patches:
  - ef292778d590e "validate TLV length before reading fields"
  - 90f99edd71697 "validate txq_id in txq_disable"
  - 5450e8b28cb4b "validate dram_alloc_id from debug TLV"
  - 1f602dd4678ab "Don't allocate a DRAM buffer with an invalid ID"

  None of these is in this tree and none has a stable tag. This patch
does not depend on any of them.
- **3.4 Author.** Intel iwlwifi developer; applied by the iwlwifi
  maintainer.
- **3.5 Prerequisites.** None. `git apply --check` on v7.3.6 succeeds
  cleanly. `check_add_overflow` and `check_mul_overflow` exist in
  `include/linux/overflow.h` in this tree.

**Phase 4: Mailing list**

- **4.1 Original thread.** `b4 dig` found the submission as [PATCH
  iwlwifi-next 06/15]. There was only one revision (v1). The thread mbox
  has 16 messages: the cover letter plus the 15 patches, with no review
  replies, NAKs or stable nominations.
- **4.2 Reviewers.** The patch was posted to linux-wireless by the
  maintainer. There is no separate review.
- **4.3 Bug report.** There is no Reported-by. The bug was found by code
  audit, AI-assisted.
- **4.4 Series.** Covered in 3.3. This patch is standalone.
- **4.5 Stable list.** A lei search found only the original posting and
  no stable discussion.

**Phase 5: Semantic analysis**

- **5.1 Functions.** The three `get_size` ops changed.
  `iwl_dump_ini_mem_get_size` is used by 6 region types and
  `mem_block_get_size` by 2 (dbg.c ~1565–1640).
- **5.2–5.4 Callers and reachability.** The call chain is
  `iwl_dump_ini_mem_prep()`, reached from the INI dump on a firmware
  error or a debug time point, or from the root-only debugfs dump. The
  region TLVs come from the `.ucode` firmware file, parsed when
  `enable_ini` is on, which is the default (`ENABLE_INI`). They can also
  come from `iwl-debug-yoyo.bin`. `iwl_dbg_tlv_alloc_region()` validates
  the id and type but does not bound `dev_addr.size`. An attacker would
  have to control the firmware files, which needs root, so unprivileged
  users cannot trigger this.
- **5.5 Similar patterns.** The paging, txf and mon_dram `get_size`
  handlers also do unchecked adds, but this patch leaves them alone.

**Phase 6: Local tree**

- **6.1** The tree is v7.3.6. All three buggy expressions are present
  exactly as in the patch's preimage.
- **6.2** The patch applies cleanly.
- **6.3** No other fix for this bug is present.

**Phase 7: Subsystem**

- **7.1** iwlwifi, the Intel Wi-Fi driver. It is IMPORTANT and widely
  deployed on laptops.
- **7.2** The driver is very active. This dump code has been stable
  since 2018–2022.

**Phase 8: Impact and risk**

- **8.1 Who is affected.** All iwlwifi users.
- **8.2 Trigger.** It needs a malformed or corrupted firmware or debug
  TLV with huge size fields, plus a dump being taken. That is rare in
  practice and requires root to set up.
- **8.3 Severity.** If triggered, it is a heap buffer overflow in a
  vmalloc'd buffer: HIGH.
- **8.4 Benefit vs risk.** The benefit is moderate: hardening against
  out-of-bounds writes driven by the firmware file. The risk is very
  low: 31 lines, results unchanged for valid input, and the existing
  skip path is reused.

**Phase 9: Synthesis**

- **For backporting:**
  - It closes a real kernel heap overflow, verified through
    `dev_mem_iter`.
  - The code has existed since 2018 and is in this tree.
  - The fix is small, self-contained, obviously correct and applies
    cleanly.
  - It changes nothing for valid input.
- **Against backporting:**
  - Only a malformed or malicious firmware file (root-controlled) can
    trigger it.
  - There are no user reports and no stable nomination.
- **Unresolved:** I did not compile-test it here; it only uses helpers
  that exist in this tree.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (overflow leading to an out-of-bounds write).
  3. Important: PASS (memory corruption), with the trigger limited by
     privilege.
  4. Small: PASS (+31/−6).
  5. No new features: PASS.
  6. Applies to this tree: PASS.
- **Exception categories:** None apply.
- **Decision:** This is a low-risk memory-safety hardening patch for a
  widely used driver. Stable routinely takes this kind of fix for
  firmware-TLV-driven out-of-bounds writes. The benefit outweighs the
  near-zero regression risk.

**Verification**
- [Phase 1] `git show 56fe437aef2dc`: tags are as listed above, with no
  Fixes/Reported-by/stable.
- [Phase 2] I read `iwl_dump_ini_mem_prep()`, `iwl_dump_ini_mem()` and
  `iwl_dump_ini_dev_mem_iter()` in this tree. The `vzalloc` uses the
  computed size, the `read_mem_bytes` uses the raw TLV size, and the
  WARN check comes after the write.
- [Phase 3] `git blame`: the lines come from
  8d534e96b5000a/c9fe75e9f34704 (2018–19), 66125c42fd59b4 (2023) and
  34bc27783a31a0 (2022).
- [Phase 3] `git describe --contains`: next-20261014. The sibling series
  patches are not in HEAD and have no stable tags.
- [Phase 3] `git apply --check` on v7.3.6: clean.
- [Phase 4] `b4 dig -c`, `-a` and `-m`: series 06/15, v1 only, 16
  messages, no replies.
- [Phase 4] lei lore search: only the original posting, nothing on
  stable.
- [Phase 5] `iwl-dbg-tlv.c`: `iwl_dbg_tlv_alloc_region()` does not bound
  the size. The `enable_ini` default is ENABLE_INI, and region TLVs are
  parsed from the firmware file and `iwl-debug-yoyo.bin`.
- [Phase 6] `git describe HEAD` = v7.3.6, and the preimage code is
  identical.
- UNVERIFIED: no local compile test was done; the risk is low because
  only existing overflow helpers are used.

**YES**

 drivers/net/wireless/intel/iwlwifi/fw/dbg.c | 37 +++++++++++++++++----
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
index 6621ef9358bce..a314fabbf06dc 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
@@ -1016,8 +1016,16 @@ static u32 iwl_dump_ini_mem_get_size(struct iwl_fw_runtime *fwrt,
 	if (!size || !ranges)
 		return 0;
 
-	return sizeof(struct iwl_fw_ini_error_dump) + ranges *
-		(size + sizeof(struct iwl_fw_ini_error_dump_range));
+	if (check_add_overflow(size,
+			       (u32)sizeof(struct iwl_fw_ini_error_dump_range),
+			       &size) ||
+	    check_mul_overflow(ranges, size, &size) ||
+	    check_add_overflow(size,
+			       (u32)sizeof(struct iwl_fw_ini_error_dump),
+			       &size))
+		return 0;
+
+	return size;
 }
 
 static u32
@@ -1028,15 +1036,24 @@ iwl_dump_ini_mem_block_get_size(struct iwl_fw_runtime *fwrt,
 	struct iwl_fw_ini_addr_size *pairs = (void *)reg->addrs;
 	u32 ranges = iwl_dump_ini_mem_block_ranges(fwrt, reg_data);
 	u32 size = sizeof(struct iwl_fw_ini_error_dump);
+	u32 range_hdrs;
 	int range;
 
 	if (!ranges)
 		return 0;
 
 	for (range = 0; range < ranges; range++)
-		size += le32_to_cpu(pairs[range].size);
+		if (check_add_overflow(size, le32_to_cpu(pairs[range].size),
+				       &size))
+			return 0;
+
+	if (check_mul_overflow(ranges,
+			       (u32)sizeof(struct iwl_fw_ini_error_dump_range),
+			       &range_hdrs) ||
+	    check_add_overflow(size, range_hdrs, &size))
+		return 0;
 
-	return size + ranges * sizeof(struct iwl_fw_ini_error_dump_range);
+	return size;
 }
 
 static u32
@@ -1112,8 +1129,16 @@ static u32 iwl_dump_ini_mon_dbgi_get_size(struct iwl_fw_runtime *fwrt,
 	if (!size || !ranges)
 		return 0;
 
-	return sizeof(struct iwl_fw_ini_monitor_dump) + ranges *
-		(size + sizeof(struct iwl_fw_ini_error_dump_range));
+	if (check_add_overflow(size,
+			       (u32)sizeof(struct iwl_fw_ini_error_dump_range),
+			       &size) ||
+	    check_mul_overflow(ranges, size, &size) ||
+	    check_add_overflow(size,
+			       (u32)sizeof(struct iwl_fw_ini_monitor_dump),
+			       &size))
+		return 0;
+
+	return size;
 }
 
 static u32 iwl_dump_ini_txf_get_size(struct iwl_fw_runtime *fwrt,
-- 
2.53.0

