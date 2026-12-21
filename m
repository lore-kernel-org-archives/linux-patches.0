Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875204;
	b=aSep9Floz59DVgXfC0DYmNzN8R3tEceaGkD7xaGwQv+zPBV6jRXH/OGkX1Ge0eG4SJQu
	 kbNtR+sRZ/gFq6lb4fGd43l6tYtNovNYxSeX1hA1MDOV0N7QkLekmEPUp5QConHINd4uU
	 KPuqEMXdcm5Iq/mtS5P7nEBgcfkg/tfZrCUwxltXauUglwV1mFE0r/fBESCelmnjF5PQa
	 3H4avXWgEZSA2P8c9goAKSIan8MD+ZStohVtWggcOY1WWP/wVdYqD7++C0yOtBsCWduDv
	 vhrnoNp800So8J9y2bwAsqrMqOx2sOgWk4CMQnWOnaDYOGtiLoZ+CIArXo81J58PQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Le76EwBj6sPOF0Ov3o1hulY+nlCeIcJ0/YT4rkwCleI=;
	b=QlyTDXnyiRhXDZxU/cLGRbKVkBbb32aCSU0qVu2cxdrYJtXbmwkEvPYS/pJHaP6g9LE0
	 lUS7Xs2SwRaxR+a+wfF0+DxWRd+8CPM+JyceNrsVRxCH3Y92EitueSuKIoc8Q3SxyOoff
	 kIDn6qL/BybBovNR46lrmrlfnYdogkXBwboAbCR1HNaHF8qX4XXQGqWS4wwwmtbnhRrrf
	 sQfWA0RxtWR3blwtvwy49Xvq66B/7InvYHKnyK6bPa9qfs0IV5VV0sEGfmuZOTZ+iayE4
	 OiyG9IigfrM6ZSY6/VkeeKKc7JgOYtEEc9TXclDcpsC1N3GRfug/P5iuTrTNwRK3Byw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3sz3kYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF70B606AB26;
	Mon, 21 Dec 2026 17:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3sz3kYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EFF41F000DA;
	Mon, 21 Dec 2026 17:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875204;
	bh=Le76EwBj6sPOF0Ov3o1hulY+nlCeIcJ0/YT4rkwCleI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c3sz3kYjZC9jtD/Ug9DN8rZXBav0nZQcWRPXziq8F2gmi0W5gLBnpS26Q4Ai7wDFz
	 WdaE8PwPwEssv4ExxG/KS8Jzbw7w6d5OqtiQJS7XyuW29Dcy3ZAuamJkECNgl83l1X
	 zQyjMGldGt68UUtuPiINOBxIX0PrqxEQ0k1Bj5LKZMyadvqyvRg8vUoC6JquCvbq0J
	 aoWcyiBEHwy32bNUOEURsPArlZO+KG9w4UaXT7oxgHW/mthkCDg0rJjyztxsC/2pD4
	 gufqhBpWFSZbAjw2FqPSnaPmTM3eb13ps3JY5YQpJwxaQPf0whwQSuy1G2cdI7axcd
	 /1ZlfpKS+nRKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dian-Syuan Yang <dian_syuan0116@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: 8922d: update BA cam format to G7
Date: Mon, 21 Dec 2026 12:06:52 -0500
Message-ID: <20261221171316.1184659-1097-sashal@kernel.org>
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

From: Dian-Syuan Yang <dian_syuan0116@realtek.com>

[ Upstream commit 31f222ebee23f0aa8f9a89edb07f1f6201de4b45 ]

Initially, Wi-Fi 7 chips utilized the V1 format, but the 8922DE
is expected to use the G7 format. This format differs from V1 into
that STD_ENTRY_EN, BAND_SEL, and MLD_EN are moved into W0, and MACID
is widened to 10-bit and relocated to W1.

Signed-off-by: Dian-Syuan Yang <dian_syuan0116@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-13-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `31f222ebee23` to the checked-out v7.3.6 tree.** This release
supports RTL8922DE and RTL8922DE‑VS, and both select the V1 encoder when
programming receive Block Ack sessions. V1 puts the station ID and
control flags in the wrong words for G7 hardware. The upstream patch
applies with ordinary Git context, the three affected C files compile,
and a host test verified the corrected encoding. On-device behavior
remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** `wifi: rtw89: 8922d` is the subsystem and chip prefix.
  The verb is “update.” The stated intent is to use the G7 Block Ack CAM
  command format on RTL8922DE.
- **1.2 Record:** The complete trailer set is `Signed-off-by: Dian-Syuan
  Yang <dian_syuan0116@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and the submission `Link:`. There are no
  reporter, tester, reviewer, acknowledgement, `Fixes:`, or stable
  trailers. [Original submission](https://patch.msgid.link/2026090907000
  4.35353-13-pkshih@realtek.com)
- **1.3 Record:** Realtek identifies a firmware layout mismatch. G7
  moves `STD_ENTRY_EN`, `BAND_SEL`, and `MLD_EN` to word 0 and places a
  10-bit `MACID` in word 1. The submission gives no affected kernel
  version, observed network symptom, crash trace, or reproducer.
- **1.4 Record:** “Update” describes a correctness fix here. The local
  PCI driver already supports the hardware and issues this command
  during normal operation.

### Phase 2 — Diff analysis

- **2.1 Record:** Five files under `drivers/net/wireless/realtek/rtw89/`
  change. `core.h` is +1/−0, `fw.c` +80/−0, `fw.h` +21/−0, `mac.c`
  +2/−1, and `rtw8922d.c` +2/−2. Total scope is **106 insertions and 3
  deletions** across seven hunks in one driver.
- **2.2 Record:** The `core.h` hunk adds the G7 enum value. The `fw.c`
  hunk adds and exports `rtw89_fw_h2c_ba_cam_g7()`. The two `fw.h` hunks
  define the eight-byte payload and its masks, then declare the
  function. The `mac.c` hunk admits G7 to the existing BA-user
  initialization for both bands. The two `rtw8922d.c` hunks select the
  G7 encoder and the matching version.
- **2.3 Record:** This fixes firmware-command encoding. For example,
  with station ID 0 and band 0, the old encoder puts the standard-entry
  flag at word 1 bit 8. Under G7 that encodes station ID 1 and leaves
  the actual standard-entry flag clear. The new encoder produces station
  ID 0 and sets word 0 bit 8. The local station ID is `u8`, so the field
  **location alone** matters for IDs the driver can already supply. The
  patch defines the G7 `MLD_EN` position and leaves it clear.
- **2.4 Record:** The new encoder preserves the command ID, payload
  length, bitmap-size thresholds, entry-index offset, entry acquisition
  and release, and transmission error handling. Only the 8922D chip
  operations select it. The principal residual risk is hardware or
  firmware behavior that a host test cannot exercise.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both 8922D V1 assignments to
  `0737a803bae4` (“add chip_info and chip_ops struct”). The assignments
  first appeared in the v7.1 development cycle. `86c3125c75d7` made the
  PCI driver selectable in the v7.3 development cycle. Both commits are
  ancestors of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` target. I inspected the
  blame-identified introduction and the subsequent PCI ID and build-
  enablement commits instead.
- **3.3 Record:** Driver history shows this submission alongside scan,
  power-save, and beamforming changes. A later commit, `3b68565ba767`,
  addresses a separate, reported multi-link BA entry leak and list
  corruption by changing entry ownership and setting `MLD_EN`. Its crash
  report does not establish the severity of this format mismatch.
- **3.4 Record:** Dian-Syuan Yang is a recurring rtw89 contributor. The
  scoped author history includes `304720870f4c` on Wi-Fi 7 RX filtering
  and `c99498b4cbd7` on firmware command failure handling. Local
  `MAINTAINERS` names Ping-Ke Shih, the candidate’s committer and second
  signatory, as the rtw89 maintainer.
- **3.5 Record:** The V1 encoder, chip-operation dispatch, entry-
  management helpers, and BA-user initialization all exist locally. The
  candidate builds against their local signatures. No sibling or later
  commit is required for this encoding change.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v1, patch
  12/15**, posted September 9, 2026. `b4 dig -a` returned only v1. The
  17-message thread contains the cover letter, 15 patches, and the
  maintainer’s series application reply. Patch 12 received no direct
  reply, objection, or stable nomination in that thread. [Patch and
  thread](https://lore.kernel.org/linux-
  wireless/20260909070004.35353-13-pkshih@realtek.com/)
- **4.2 Record:** `b4 dig -w` lists Ping-Ke Shih, `linux-
  wireless@vger.kernel.org`, and the Realtek recipients
  `dian_syuan0116`, `echuang`, `phhuang`, and `kevin_yang` at
  `realtek.com`. The thread establishes maintainer involvement. It
  contains no independent review or hardware-test result for patch 12.
- **4.3 Record:** The commit link leads to the patch submission. The
  searches found no separate user report attributable to this format
  mismatch. The number of affected users and their observed symptoms are
  unknown.
- **4.4 Record:** The cover letter groups this patch with firmware-
  format and hardware-setting updates. Adjacent patches change scan-
  channel encoding and RTL8851B calibration timing. The candidate passed
  the local apply and compile checks independently. [Series cover
  letter](https://lore.kernel.org/linux-
  wireless/20260909070004.35353-1-pkshih@realtek.com/)
- **4.5 Record:** The scoped stable-archive search returned no match. I
  found no stable-specific technical objection or nomination. That
  search result carries no weight in the verdict.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The candidate adds `rtw89_fw_h2c_ba_cam_g7()` and
  modifies `rtw89_mac_feat_init()`. Its remaining changes are
  declarations, masks, and chip-table initializers.
- **5.2 Record:** On RX aggregation start and stop,
  `rtw89_ops_ampdu_action()` calls `rtw89_chip_h2c_ba_cam()`, which
  dispatches through `chip->ops->h2c_ba_cam` for each station link.
  Separately, `rtw89_core_start()` calls `rtw89_mac_init()`, which calls
  `rtw89_mac_feat_init()`. [RX callback](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/mac80211.c:1062) · [Per-link
  dispatch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.h:5790)
- **5.3 Record:** The encoder acquires or releases a BA entry, allocates
  an skb, writes two little-endian words, sets the firmware header, and
  calls `rtw89_h2c_tx()`. When a static entry is unavailable, the
  existing logic allows hardware-managed dynamic entries. Initialization
  calls `rtw89_fw_h2c_init_ba_cam_users()` for each band.
- **5.4 Record:** A peer’s ADDBA request reaches
  `ieee80211_process_addba_request()`, RX BA session setup,
  `drv_ampdu_action()`, and the driver callback. DELBA can reach the
  corresponding stop path. `drv_ampdu_action()` runs in sleepable
  context under the wiphy lock. This establishes ordinary wireless-
  protocol reachability. A direct unprivileged local syscall trigger was
  not verified. [ADDBA handling](/home/sasha/linux-cve/net/mac80211/agg-
  rx.c:472) · [Driver dispatch](/home/sasha/linux-
  cve/net/mac80211/driver-ops.c:437)
- **5.5 Record:** RTL8922A also selects V1 locally. The candidate
  preserves that selection and the existing encoders used by the 885x
  chips.

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6** at
  `1a0388846138`. The local 8922D operations select
  `rtw89_fw_h2c_ba_cam_v1`, and its chip information selects
  `RTW89_BACAM_V1`. PCI IDs `10ec:895d`, `10ec:892d`, and `10ec:882d`
  reach that chip information. [Chip operations](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3668) · [PCI
  table](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922de.c:94)
- **6.2 Record:** `git apply --check --verbose` accepted all seven
  upstream hunks with ordinary three-line context. The supplied 20-line-
  context form fails at one `fw.h` declaration hunk because an unrelated
  surrounding prototype differs. The ordinary upstream diff applies
  without a source edit. An isolated Kbuild of patched `fw.o`, `mac.o`,
  and `rtw8922d.o` succeeded.
- **6.3 Record:** Local BA CAM history and the live callback assignments
  show no equivalent encoding fix. The candidate is in the inspected
  upstream mainline ref. Local `HEAD` retains the per-link callback
  expected by this candidate.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by affected population. The change
  concerns firmware programming for specific Realtek PCI Wi-Fi adapters.
  [Local Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/Kconfig:175)
- **7.2 Record:** The local 20-commit driver history shows active
  maintenance, including firmware parsing, RX aggregation, Bluetooth
  coexistence, and RTL8922DE enablement. The release ancestry
  establishes when this particular path became usable.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of RTL8922DE or
  RTL8922DE‑VS with `CONFIG_RTW89_8922DE` enabled. Both variants share
  the affected chip operations.
- **8.2 Record:** The trigger is RX Block Ack session setup or teardown
  when the driver programs a static entry. The encoding error is
  deterministic for field combinations that differ between the layouts.
  Its frequency in deployed networks is unknown.
- **8.3 Record:** **MEDIUM**, as a hardware correctness issue. The
  verified failure is a command that can identify the wrong station or
  encode the wrong controls. Packet loss, throughput degradation,
  disconnects, crashes, and security impact were not established for
  this candidate.
- **8.4 Record:** The benefit outweighs the regression risk. The fix
  corrects a command on an ordinary receive path of supported hardware.
  Chip-specific dispatch, successful compilation, and byte-level tests
  limit the risk. No matching adapter was available for an end-to-end
  test.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the live V1 selection,
  Realtek’s description of G7, a demonstrated wrong-station encoding,
  clean application, and successful object and encoding tests. The
  evidence against is the patch’s size and the lack of hardware
  validation. The deployed symptom and its frequency remain unresolved.
- **9.2 Record:** The six requested criteria are assessed below. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | All three affected objects
compiled. All 8,192 host-side G7 encoding cases matched the expected
words. Hardware testing remains open. |
| 2. Fixes a real bug affecting users | PASS | A supported adapter’s
normal RX BA path emits V1 fields where the vendor specifies G7. |
| 3. Important issue | PASS | An incorrect station ID or standard-entry
flag is a functional hardware-programming error. Assessed severity is
medium. |
| 4. Small and contained | FAIL | Behavior is chip-specific, but 106
insertions alone exceed the local document’s 100-line limit including
context. |
| 5. No new user feature or API | PASS | The exported encoder serves the
existing driver-module callback. No userspace interface changes. |
| 6. Applies to this tree | PASS | The ordinary upstream diff applies
and the affected translation units compile without backport edits. |

- **9.3 Record:** This is a hardware-specific firmware-layout correction
  for devices already supported by the tree. It fits the hardware-
  workaround rationale. The size exception is explicit in this
  recommendation.
- **9.4 Record:** Recommend taking the upstream commit for v7.3.6.
  Correcting the demonstrated station and control-field mismatch
  justifies the size exception. The later multi-link bug is independent
  of this verdict.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the full commit with `git show` and checked the original
submission. Subject, authorship, three trailers, and the vendor’s layout
description agree. |
| 2 | Inspected every hunk, `--numstat`, and both encoder bodies.
Counted seven hunks and 42 ordinary context lines. `git show --check`
reported no whitespace errors. |
| 3 | Blamed the changed areas in all five files. Read the introduction,
PCI support, enablement, and later multi-link commits. Used `merge-base
--is-ancestor` for release boundaries, path-limited file and author logs
for history, and `MAINTAINERS` for ownership. |
| 4 | Ran `b4 dig`, `-a`, and `-w`, read the raw 17-message mbox, and
searched wireless and stable archives. Direct web opens failed, direct
archive queries returned HTTP 403, and `lei` could not allocate a
temporary file. The raw thread and b4’s underlying archive client
supplied the results reported above. No separate user report was
verified. |
| 5 | Semcode was unavailable. Searched the checked-out source and read
the management-frame handlers, RX start/stop callbacks, per-link
dispatch, chip tables, BA-entry helpers, encoder bodies, and
initialization callers. |
| 6 | Checked `HEAD`, Makefile version, Kconfig, Kbuild rules, PCI
mapping, local history, and both patch-context widths. The sandbox
initially failed because `/tmp` had exhausted its inodes. Retried with
workspace temporary files, built all three patched objects, and
confirmed the checkout’s tracked driver files remained unchanged. |
| 7 | Read the driver’s `MAINTAINERS` entry, Kconfig options, and latest
20 path-limited commits. |
| 8 | Ran the actual V1 and G7 encoder bodies with stubbed transport
across 256 station IDs, two bands, start and stop, and eight buffer
sizes. All **8,192** G7 outputs matched the expected layout. **8,160**
V1 outputs differed. PCI enumeration found no matching local adapter.
Hardware behavior, field incidence, and direct local-user triggering
remain **unverified**. |
| 9 | Compared the evidence with the checked-out stable rules, including
the numerical size limit. The decision rests on verified command
encoding and local applicability. |

**YES**

 drivers/net/wireless/realtek/rtw89/core.h     |  1 +
 drivers/net/wireless/realtek/rtw89/fw.c       | 80 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw89/fw.h       | 21 +++++
 drivers/net/wireless/realtek/rtw89/mac.c      |  3 +-
 drivers/net/wireless/realtek/rtw89/rtw8922d.c |  4 +-
 5 files changed, 106 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index 2b21d969ece7b..0670639caaa24 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -212,6 +212,7 @@ enum rtw89_cv {
 enum rtw89_bacam_ver {
 	RTW89_BACAM_V0,
 	RTW89_BACAM_V1,
+	RTW89_BACAM_G7,
 
 	RTW89_BACAM_V0_EXT = 99,
 };
diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 57b5e741e4797..2a312bd35ffcb 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -2817,6 +2817,86 @@ int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev,
 }
 EXPORT_SYMBOL(rtw89_fw_h2c_ba_cam_v1);
 
+int rtw89_fw_h2c_ba_cam_g7(struct rtw89_dev *rtwdev,
+			   struct rtw89_vif_link *rtwvif_link,
+			   struct rtw89_sta_link *rtwsta_link,
+			   bool valid, struct ieee80211_ampdu_params *params)
+{
+	const struct rtw89_chip_info *chip = rtwdev->chip;
+	struct rtw89_h2c_ba_cam_g7 *h2c;
+	u16 macid = rtwsta_link->mac_id;
+	u32 len = sizeof(*h2c);
+	struct sk_buff *skb;
+	u8 entry_idx;
+	u8 bmap_size;
+	int ret;
+
+	ret = valid ?
+	      rtw89_core_acquire_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+					      &entry_idx) :
+	      rtw89_core_release_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+					      &entry_idx);
+	if (ret) {
+		/*
+		 * it still works even if we don't have static BA CAM, because
+		 * hardware can create dynamic BA CAM automatically.
+		 */
+		rtw89_debug(rtwdev, RTW89_DBG_TXRX,
+			    "failed to %s entry tid=%d for h2c ba cam\n",
+			    valid ? "alloc" : "free", params->tid);
+		return 0;
+	}
+
+	skb = rtw89_fw_h2c_alloc_skb_with_hdr(rtwdev, len);
+	if (!skb) {
+		rtw89_err(rtwdev, "failed to alloc skb for h2c ba cam\n");
+		return -ENOMEM;
+	}
+	skb_put(skb, len);
+	h2c = (struct rtw89_h2c_ba_cam_g7 *)skb->data;
+
+	if (params->buf_size > 512)
+		bmap_size = 10;
+	else if (params->buf_size > 256)
+		bmap_size = 8;
+	else if (params->buf_size > 64)
+		bmap_size = 4;
+	else
+		bmap_size = 0;
+
+	h2c->w0 = le32_encode_bits(valid, RTW89_H2C_BA_CAM_G7_W0_VALID) |
+		  le32_encode_bits(1, RTW89_H2C_BA_CAM_G7_W0_INIT_REQ) |
+		  le32_encode_bits(params->tid, RTW89_H2C_BA_CAM_G7_W0_TID_MASK) |
+		  le32_encode_bits(1, RTW89_H2C_BA_CAM_G7_W0_STD_ENTRY_EN) |
+		  le32_encode_bits(!!rtwvif_link->mac_idx,
+				   RTW89_H2C_BA_CAM_G7_W0_BAND_SEL) |
+		  le32_encode_bits(bmap_size, RTW89_H2C_BA_CAM_G7_W0_BMAP_SIZE_MASK) |
+		  le32_encode_bits(params->ssn, RTW89_H2C_BA_CAM_G7_W0_SSN_MASK);
+
+	entry_idx += chip->bacam_dynamic_num; /* std entry right after dynamic ones */
+	h2c->w1 = le32_encode_bits(macid, RTW89_H2C_BA_CAM_G7_W1_MACID_MASK) |
+		  le32_encode_bits(entry_idx, RTW89_H2C_BA_CAM_G7_W1_ENTRY_IDX_MASK);
+
+	rtw89_h2c_pkt_set_hdr(rtwdev, skb, FWCMD_TYPE_H2C,
+			      H2C_CAT_MAC,
+			      H2C_CL_BA_CAM,
+			      H2C_FUNC_MAC_BA_CAM_V1, 0, 1,
+			      len);
+
+	ret = rtw89_h2c_tx(rtwdev, skb, false);
+	if (ret) {
+		rtw89_err(rtwdev, "failed to send h2c\n");
+		goto fail;
+	}
+
+	return 0;
+fail:
+	dev_kfree_skb_any(skb);
+
+	return ret;
+}
+EXPORT_SYMBOL(rtw89_fw_h2c_ba_cam_g7);
+
 int rtw89_fw_h2c_init_ba_cam_users(struct rtw89_dev *rtwdev, u8 users,
 				   u8 offset, u8 mac_idx)
 {
diff --git a/drivers/net/wireless/realtek/rtw89/fw.h b/drivers/net/wireless/realtek/rtw89/fw.h
index 4426716428762..db201b4273e63 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.h
+++ b/drivers/net/wireless/realtek/rtw89/fw.h
@@ -1956,6 +1956,23 @@ struct rtw89_h2c_ba_cam_v1 {
 #define RTW89_H2C_BA_CAM_V1_W1_MLD_EN BIT(10)
 #define RTW89_H2C_BA_CAM_V1_W1_ENTRY_IDX_MASK GENMASK(31, 24)
 
+struct rtw89_h2c_ba_cam_g7 {
+	__le32 w0;
+	__le32 w1;
+} __packed;
+
+#define RTW89_H2C_BA_CAM_G7_W0_VALID BIT(0)
+#define RTW89_H2C_BA_CAM_G7_W0_INIT_REQ	BIT(1)
+#define RTW89_H2C_BA_CAM_G7_W0_TID_MASK	GENMASK(7, 4)
+#define RTW89_H2C_BA_CAM_G7_W0_STD_ENTRY_EN BIT(8)
+#define RTW89_H2C_BA_CAM_G7_W0_BAND_SEL	BIT(9)
+#define RTW89_H2C_BA_CAM_G7_W0_MLD_EN BIT(10)
+#define RTW89_H2C_BA_CAM_G7_W0_BMAP_SIZE_MASK GENMASK(19, 16)
+#define RTW89_H2C_BA_CAM_G7_W0_SSN_MASK	GENMASK(31, 20)
+#define RTW89_H2C_BA_CAM_G7_W1_UID_VALUE_MASK GENMASK(7, 0)
+#define RTW89_H2C_BA_CAM_G7_W1_MACID_MASK GENMASK(17, 8)
+#define RTW89_H2C_BA_CAM_G7_W1_ENTRY_IDX_MASK GENMASK(31, 24)
+
 struct rtw89_h2c_ba_cam_init {
 	__le32 w0;
 } __packed;
@@ -5557,6 +5574,10 @@ int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev,
 			   struct rtw89_vif_link *rtwvif_link,
 			   struct rtw89_sta_link *rtwsta_link,
 			   bool valid, struct ieee80211_ampdu_params *params);
+int rtw89_fw_h2c_ba_cam_g7(struct rtw89_dev *rtwdev,
+			   struct rtw89_vif_link *rtwvif_link,
+			   struct rtw89_sta_link *rtwsta_link,
+			   bool valid, struct ieee80211_ampdu_params *params);
 void rtw89_fw_h2c_init_dynamic_ba_cam_v0_ext(struct rtw89_dev *rtwdev);
 int rtw89_fw_h2c_init_ba_cam_users(struct rtw89_dev *rtwdev, u8 users,
 				   u8 offset, u8 mac_idx);
diff --git a/drivers/net/wireless/realtek/rtw89/mac.c b/drivers/net/wireless/realtek/rtw89/mac.c
index df396fbfca268..093291e8854dd 100644
--- a/drivers/net/wireless/realtek/rtw89/mac.c
+++ b/drivers/net/wireless/realtek/rtw89/mac.c
@@ -4087,7 +4087,8 @@ static int rtw89_mac_feat_init(struct rtw89_dev *rtwdev)
 	const struct rtw89_chip_info *chip = rtwdev->chip;
 	u8 users, offset;
 
-	if (chip->bacam_ver != RTW89_BACAM_V1)
+	if (!(chip->bacam_ver == RTW89_BACAM_V1 ||
+	      chip->bacam_ver == RTW89_BACAM_G7))
 		return 0;
 
 	offset = 0;
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922d.c b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
index 3df323c6ba68b..8fbea0d2ceb6a 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922d.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
@@ -3726,7 +3726,7 @@ static const struct rtw89_chip_ops rtw8922d_chip_ops = {
 	.h2c_punctured_cmac_tbl	= rtw89_fw_h2c_punctured_cmac_tbl_be,
 	.h2c_default_dmac_tbl	= rtw89_fw_h2c_default_dmac_tbl_v3,
 	.h2c_update_beacon	= rtw89_fw_h2c_update_beacon_be,
-	.h2c_ba_cam		= rtw89_fw_h2c_ba_cam_v1,
+	.h2c_ba_cam		= rtw89_fw_h2c_ba_cam_g7,
 	.h2c_wow_cam_update	= rtw89_fw_h2c_wow_cam_update_v1,
 
 	.btc_set_rfe		= rtw8922d_btc_set_rfe,
@@ -3821,7 +3821,7 @@ const struct rtw89_chip_info rtw8922d_chip_info = {
 	.scam_num		= 32,
 	.bacam_num		= 24,
 	.bacam_dynamic_num	= 8,
-	.bacam_ver		= RTW89_BACAM_V1,
+	.bacam_ver		= RTW89_BACAM_G7,
 	.addrcam_ver		= 1,
 	.ppdu_max_usr		= 16,
 	.sec_ctrl_efuse_size	= 4,
-- 
2.53.0

