Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873204;
	b=OwhbQJR2q/NM4v20f6kItfwa7k6b02Z7hUAFBh/5kLi648Iy96KLOR+M6t/ADhlcS1Zy
	 dNSdMoVPv2Mn6EP6OVvdzj7PHnhdqLtRErDYu2cXr40wCn5KTWMQk+GVGFF3yWj/gwEE/
	 C9oYdYUVWltAclNSICdVHuUbmyFVj7bl738pHjA32ML9fZyau4uAv/YGPmtst4+6zChMg
	 q5n087Y8ANUiU1NY9FE2w8BD/earVWPmEFI0+RMzDFWwp2NUug+Q7PEI4XA+wf7XG2uJ9
	 GJY5RK4elsvyzJuLrrhBrKL/MDHpmXfrWyPOW2ZJWnBUbrTt84jITY0TnJUairNayzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=j+Wefr5Knyebi6Wm+jsLbLzCZ4JhiXYCa71D4N67X9Q=;
	b=MxxRmSttHI2apzMgazyv1bGuIhGDw6XZ0zX0z7GA0J5NGasTGmfd367tv3P5z1s/yM+L
	 BbpR8KLPEAsiT92qjMFyWr7K1YvRc5obSk2kYpMzJR2z7ci+vQX+YxREgj8ePvOBg1aYU
	 bMnSK2kjizovzBAALf0WxImI7nIqxqc1H8J1VZVf1RAXcB16LPmHMGxThHbJ5rI5RL+wi
	 HaX+kT2chjApYMWI8YX6dU/MFrvaAML/ti4NDFqYc2JAwkVkjv5/PLC42PK9YGdbWf3jr
	 5H24YNM13qL3PxmHQ3k3t/JkcIGSLSiq67XTFx5TIPcMIisXZTnpoLjFuL3ktJC+4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY0J99TR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12835606A337;
	Mon, 21 Dec 2026 17:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY0J99TR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B07B1F000D9;
	Mon, 21 Dec 2026 17:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873203;
	bh=j+Wefr5Knyebi6Wm+jsLbLzCZ4JhiXYCa71D4N67X9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OY0J99TR/jaIJPIkNK407e0T8MDgMxXQhrCT/t3gSVyJJdUt5j6TR6mrr7Ocxwb2+
	 cgEFdmEpdcMuzn1dolXhw79IUBYrVOJNh5QCksNR3OLZuKJltY1W2kGUXPTYz9fNCw
	 PIo7LU7P0Dpd7gxwJinRzVgyx8EwcCnyH9gMMVHrR/fTXGk1987r0sUT9ZiXzMiLzh
	 q5HJP4lutF5epyQAPyr/8QfR+FK5kJ2BrhJDouvStH89HLxoEm24/pXz8kVpw66AwR
	 aQOovhWVsrNx+cwbYBoleEKGpTrMcE1gQC/gcYyc1xQgTRRrKe7RENXIr0+mTF5Ei/
	 mf2+gLaP6T+SQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: iwlwifi: mvm: validate NVM read response length
Date: Mon, 21 Dec 2026 11:48:39 -0500
Message-ID: <20261221171316.1184659-4-sashal@kernel.org>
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

[ Upstream commit ded9ad2d04d2d23aaf88e99313fa2a5b961a57ef ]

Treat firmware-provided NVM response length as untrusted before copying
data into the host buffer.

Reject responses that are shorter than the fixed response header, where
reported bytes exceed the requested chunk length, or where payload size
does not contain the reported number of bytes.

This prevents heap overwrite and RX payload over-read in malformed or
malicious NVM_ACCESS responses.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260922144819.a9d384de40a0.Id6028e4753a2af5638bed0279bbf55842845df3b@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ded9ad2d04d2 "wifi: iwlwifi: mvm: validate NVM read
response length", for the local v7.3.6 tree

**Short answer:** backport it. The patch is 15 added lines and applies
cleanly to 7.3.6. It closes an unchecked `memcpy()` that has been in the
mvm driver since v3.9. Firmware controls the copy length, and the copy
writes into a heap buffer. A sibling patch by the same author that
validates a firmware response length ("validate SAR GEO response payload
size") already went to stable for 6.6, 6.12, 6.18 and 7.1.

### Phase 1: Commit message
- **1.1 Subject.** Record: subsystem `wifi: iwlwifi: mvm:`; verb
  "validate"; intent is to bounds-check the length the firmware reports
  in an NVM read response.
- **1.2 Tags.** Record: Signed-off-by the author (Intel); Reviewed-by
  Emmanuel Grumbach (iwlwifi developer and author of the original code);
  Link to the patch.msgid; Signed-off-by Miri Korenblit (iwlwifi
  maintainer). There is no Reported-by, Tested-by or Fixes: tag.
- **1.3 Body.** Record: the firmware-reported length is used without
  checks. The patch rejects responses shorter than the header,
  `bytes_read` larger than the requested chunk, and payloads too short
  to hold `bytes_read`. The stated failure modes are a heap overwrite
  and an RX payload over-read. No versions are named.
- **1.4 Hidden fix?** Record: no, this is an openly described memory-
  safety fix (hardening against a misbehaving device or firmware).

### Phase 2: Diff
- **2.1 Inventory.** Record: one file, `mvm/nvm.c`, +15/-0, only
  `iwl_nvm_read_chunk()` changes. A surgical fix.
- **2.2 Flow.**
  - Hunk 1: the code used to read `nvm_resp->status`, `length` and
    `offset` straight from `pkt->data` without checking the payload
    length. It now fails with -EINVAL if `pkt_len < sizeof(*nvm_resp)`
    (8 bytes).
  - Hunk 2: the code used to run `memcpy(data + offset, resp_data,
    bytes_read)` with the firmware's u16 `bytes_read` (up to 65535). It
    now fails if `bytes_read > length` (2048) or if `pkt_len <
    struct_size(nvm_resp, data, bytes_read)`.
- **2.3 Mechanism.** Record: a missing bounds check, which is a buffer
  overflow. `nvm_buffer` is `kmalloc(eeprom_size)` (16K or 32K).
  `iwl_nvm_read_section()` only ensures `size_read + offset + length <=
  eeprom_size` with `length` = 2048, so a `bytes_read` above 2048 writes
  past the buffer. A short packet also makes `memcpy` read past the RX
  payload.
- **2.4 Quality.** Record: obviously correct. All exits reuse the
  existing `goto exit` (which frees the response). Well-formed firmware
  responses pass both checks. The only regression risk is firmware that
  lies about its length, and that case would overflow today anyway.

### Phase 3: Git history
- **3.1 Blame.** Record: the `memcpy` and offset check come from
  8ca151b568b67 "iwlwifi: add the MVM driver" (v3.9). The `bytes_read =`
  line comes from b9545b48ff4c (2013). The bug is present in every tree.
- **3.2 Fixes: tag.** Record: none present. The effective origin is
  8ca151b568b67, which is in this tree.
- **3.3 File history.** Record: the previous upstream change to the
  file, 77f33bed0cb4 ("validate MCC header before n_channels",
  v7.2-rc5), is already in v7.3. Nothing in between is a prerequisite.
- **3.4 Author.** Record: Pagadala Yesu Anjaneyulu is a regular Intel
  iwlwifi contributor. They also wrote the similar validation patches
  408d7da38272c (SAR GEO response size) and 77f33bed0cb4 (MCC header).
- **3.5 Dependencies.** Record: none. `iwl_rx_packet_payload_len()` and
  `struct_size()` already exist in 7.3.6 (`mac-ctxt.c:1708` uses the
  same pattern). The patch stands alone.

### Phase 4: Mailing list
- **4.1** Record: `b4 dig` places it as patch 04/15 of "[PATCH iwlwifi-
  next 00/15] wifi: iwlwifi: updates - 2026-09-22". Only v1 exists and
  the thread has no replies, so no review comments, NAKs or stable
  nominations.
- **4.2** Record: posted by the iwlwifi maintainer, with Reviewed-by
  from Emmanuel Grumbach.
- **4.3** Record: there is no bug report. It is a hardening fix found by
  code review.
- **4.4** Record: the other patches in the series are unrelated (mld
  features, a pcie TSO leak, and others). Patch 04 is self-contained.
- **4.5** Record: the lei search timed out at 120 s. The partial results
  showed only the "[GIT PULL] Networking for 7.4" listing, with no
  stable discussion. `~/stable-queue` shows that sibling 408d7da38272c
  shipped in 6.6.148, 6.12.101, 6.18.42 and 7.1.6. No CVE in
  `~/vulns/cve` references ded9ad2d04d2.

### Phase 5: Code semantics
- **5.1** Record: one function modified, `iwl_nvm_read_chunk()`.
- **5.2** Record: the call chain is `iwl_nvm_read_section()` ←
  `iwl_nvm_init()` ← `iwl_run_init_mvm_ucode()` (`fw.c:760`, "Read the
  NVM only at driver load time").
- **5.3** Record: the function calls `iwl_mvm_send_cmd()`
  (NVM_ACCESS_CMD, CMD_WANT_SKB), then `memcpy`, then `iwl_free_resp()`.
- **5.4** Record: the path runs only when
  `!iwl_mvm_has_unified_ucode()`, meaning device family before 22000:
  7000, 8000 and 9000 series (7260/7265/8260/8265/9260/9560). It runs at
  probe or first firmware load. Userspace cannot shape the response; the
  trigger is buggy or malicious firmware or device.
- **5.5** Record: the same class of fix landed for SAR GEO and MCC
  responses in v7.2, which shows a systematic effort.

### Phase 6: Local tree
- **6.1** Record: the buggy code exists at
  `drivers/net/wireless/intel/iwlwifi/mvm/nvm.c:72-143`, unchanged since
  v3.9.
- **6.2** Record: `git show ded9ad2d04d2 | git apply --check` returns 0,
  so it applies cleanly.
- **6.3** Record: there is no other fix for this length check in
  v7.3..HEAD. The only iwlwifi changes there are 13107a8c842e and
  a94f50d95ba3, both unrelated.

### Phase 7: Subsystem
- **7.1** Record: Intel Wi-Fi driver. Criticality is IMPORTANT, given
  very widely deployed laptop hardware.
- **7.2** Record: the subsystem is very active, but this function is
  mature and has not changed in years.

### Phase 8: Impact and risk
- **8.1** Record: users of 7000/8000/9000-family Intel Wi-Fi under the
  mvm driver.
- **8.2** Record: the trigger is a malformed NVM_ACCESS response during
  driver load. It is not reachable from unprivileged userspace. Firmware
  is Intel-signed, so this is defence against device or firmware faults
  or compromise.
- **8.3** Record: an out-of-bounds kernel heap write of up to about 63K
  bytes, or an out-of-bounds read. Severity is HIGH when triggered, but
  the trigger likelihood is low.
- **8.4** Record: the benefit is moderate: it closes a heap-overflow
  primitive in a common driver. The risk is very low: two early-return
  checks on an init path that only reject responses which would already
  corrupt memory. The ratio is favourable.

### Phase 9: Synthesis
- **For:** real heap overflow and over-read on unchecked device input;
  15 lines in one function; reviewed by the original code author;
  applies cleanly; no dependencies; sibling SAR GEO validation by the
  same author already went to 6.6, 6.12, 6.18 and 7.1, and MCC header
  validation is already in v7.3.
- **Against:** no observed crash report; triggering needs misbehaving
  firmware or a misbehaving device, not a userspace action.
- **Unresolved:** whether any shipped firmware ever reports a length
  above the requested chunk. This is unverified, but the Intel firmware
  team's own patch rejects that case.
- **Stable rules checklist:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (an unbounded memcpy driven by device input).
  3. Important: PASS (heap memory corruption).
  4. Small: PASS (+15 lines).
  5. No new feature or API: PASS.
  6. Applies to the local tree: PASS (clean).
- **Exception category:** none applies; this is an ordinary memory-
  safety fix.
- **Decision:** backport, consistent with how the sibling firmware-
  response validation patches were handled.

### Verification
- [Phase 1] `git show --format=fuller ded9ad2d04d2`: tags confirmed
  (Reviewed-by Grumbach, SoB Korenblit, no Fixes:/Reported-by).
- [Phase 2] Read `iwl_nvm_read_chunk()`, `iwl_nvm_read_section()` and
  `iwl_nvm_init()` in 7.3.6. The buffer is `kmalloc(eeprom_size)`, the
  section check uses `length=2048`, and `bytes_read` is an unchecked u16
  that goes straight into `memcpy`.
- [Phase 2] `struct iwl_nvm_access_resp` is an 8-byte header plus a
  flexible `data[]` (`fw/api/nvm-reg.h:130`).
- [Phase 3] `git blame`: `memcpy` and the offset check come from
  8ca151b568b67 (v3.9), and `bytes_read` from b9545b48ff4c.
- [Phase 3] `git describe --contains`: ded9ad2d04d2 is in v7.4-rc1 and
  not in HEAD. 77f33bed0cb4 and 408d7da38272c are in v7.2-rc5 and
  present in HEAD.
- [Phase 4] `b4 dig -a`: 04/15 of the iwlwifi-next 2026-09-22 series, v1
  only. The mbox has 16 messages, all patches, no replies, no stable
  mentions.
- [Phase 4] `~/stable-queue`: 408d7da38272c shipped in 6.6.148,
  6.12.101, 6.18.42 and 7.1.6.
- [Phase 4] lei lore search timed out at 120 s. The only hit was the 7.4
  net pull listing, so a full stable-list search is UNVERIFIED.
- [Phase 4] `grep` of `~/vulns/cve` for ded9ad2d04d2: no CVE.
- [Phase 5] `fw.c:729-760`: `iwl_nvm_init()` runs only in the non-
  unified INIT-ucode path, and `iwl_mvm_has_unified_ucode()` is family
  >= 22000 (`mvm.h:1509`).
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` rc=0. `git
  log v7.3..HEAD -- iwlwifi/` shows no related fix.
- UNVERIFIED: that any production firmware ever sends an oversized or
  short NVM response (no report found).

**YES**

 drivers/net/wireless/intel/iwlwifi/mvm/nvm.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/nvm.c b/drivers/net/wireless/intel/iwlwifi/mvm/nvm.c
index f76e57399c1f3..54006d5e15a5f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/nvm.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/nvm.c
@@ -86,6 +86,7 @@ static int iwl_nvm_read_chunk(struct iwl_mvm *mvm, u16 section,
 		.data = { &nvm_access_cmd, },
 	};
 	int ret, bytes_read, offset_read;
+	unsigned int pkt_len;
 	u8 *resp_data;
 
 	cmd.len[0] = sizeof(struct iwl_nvm_access_cmd);
@@ -95,6 +96,12 @@ static int iwl_nvm_read_chunk(struct iwl_mvm *mvm, u16 section,
 		return ret;
 
 	pkt = cmd.resp_pkt;
+	pkt_len = iwl_rx_packet_payload_len(pkt);
+	if (pkt_len < sizeof(*nvm_resp)) {
+		IWL_ERR(mvm, "NVM ACCESS response too short: %u\n", pkt_len);
+		ret = -EINVAL;
+		goto exit;
+	}
 
 	/* Extract NVM response */
 	nvm_resp = (void *)pkt->data;
@@ -133,6 +140,14 @@ static int iwl_nvm_read_chunk(struct iwl_mvm *mvm, u16 section,
 		goto exit;
 	}
 
+	if (bytes_read > length ||
+	    pkt_len < struct_size(nvm_resp, data, bytes_read)) {
+		IWL_ERR(mvm, "NVM ACCESS response with invalid length %d\n",
+			bytes_read);
+		ret = -EINVAL;
+		goto exit;
+	}
+
 	/* Write data to NVM */
 	memcpy(data + offset, resp_data, bytes_read);
 	ret = bytes_read;
-- 
2.53.0

