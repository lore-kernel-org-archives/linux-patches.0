Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874923;
	b=D/swzXTV5oV0kZqUcKWiVXq0LHbMFTwXWaizBQLzPWkJqZNihFL6mcjQYisX+zczNMsx
	 gp33Yaody18q/mQYBUwrF1baBSMvRqsWR2H62Yew1JTnQ3wzJKrat6e9DVcUw18L+Qin9
	 pmXLVr85uxTK6FaZPbYhrSJT+5Ovldqgnhn2lhuwcVGmgICT+XAzWNjnXCTP+zPbi603g
	 58xtn2IAIpSfT/xBaINa+o29Edz3BJHZX4zoJ45ij0hnhqbXP0vbThrC52dX8PvGTB5LR
	 0CcukOwxZASF0ZeAwppl3rqYRX/8mC7Dv6USrYCUgMPCH+YG50oOw0pXiWiLlsDXU/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NX6/3RTtF+3d8zXrE4ruyutUpnH1eBs+OgTcg737Lx0=;
	b=RwKZc1nZzsLyY6p25zzQRk8ZwXBl6s3msk+M7z3JMRndjiI+3N97w11VDgHfcxeIc7WA
	 UTs/kQX+3TfOWciOLN5efCSS+I+UpjE7S9dNJBEhbngERMv91A7TraNgxfk0fc3bFL07W
	 wjhbOtPasj2bj0ScY1GqsctJ+ByKOHrGA73O1+WA4+QuXI1X3rV8h3Wc387wc9CRy2dFN
	 3Gf3heG0FbvJSpvRqre00kuswLu+/Ny39mWxOW9JswpHDvUIkzVzjY2K/BZ0UV7F0Ds4O
	 35lVneuy/dQSTtEyYQgNpsLCYCGPYnG07SfaTT5joCA9vt4q5v5qf2/x9k6LupRDZBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWwEXzG5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BE160C2182;
	Mon, 21 Dec 2026 17:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWwEXzG5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939A61F000DC;
	Mon, 21 Dec 2026 17:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874923;
	bh=NX6/3RTtF+3d8zXrE4ruyutUpnH1eBs+OgTcg737Lx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mWwEXzG5IycKtpGB04HVouk1mb6ks/BL2uD0xItX92HCJF9Loj9MQFPqyoi3VWENa
	 caJmKOS3hiacQcB9gtfABltNqU/mvRQ+yMLgrOLnSo07uaqYkR6BjBkH58M2v5WDX9
	 MblVmhPEchzVfw4wbQn+UrNyFiRlW+qvZ3mF1Om39Tik8mwfLXU+wU5X60hJKEqe2m
	 wpgRAn3/7iRN10mucyWk6cYU+d1POdoDKFd1GK3MJ6xoYjtxdI7JkZRBnRcMqQNsvp
	 leebWx1toVmc5Uz/l4Dlci3ARudl2uw6W7eiHI7hK2vFPp2ScatP7g7mRthIEU+uxM
	 0jAbXF+nkikhw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Po-Hao Huang <phhuang@realtek.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: rtw89: mlo: update link id to FW upon connection
Date: Mon, 21 Dec 2026 12:04:15 -0500
Message-ID: <20261221171316.1184659-940-sashal@kernel.org>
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

From: Po-Hao Huang <phhuang@realtek.com>

[ Upstream commit 134e606449955f175de8209c6a2373be9e1fca6c ]

Update link id to firmware so correct information can be referenced.
This is required for the new power save firmware feature.
Without this FW could try to maintain power state of a not existing
link and leads to unexpected errors.

Signed-off-by: Po-Hao Huang <phhuang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-3-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `134e606449955` to the checked-out v7.3.6 tree.** On a multi-
link Wi-Fi connection, this driver sends link ID zero in every JOIN
command, even when mac80211 assigns a nonzero ID. A separate power-save
command in this same tree can send the actual ID. The candidate makes
the two commands agree. It applies cleanly, the patched `fw.o` compiles,
and an encoding check passed for every link ID the local driver accepts.
The firmware revision that first consumes the JOIN field and the exact
user-visible symptom remain unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: rtw89: mlo`. Action `update`. Send the
connection’s link ID to firmware when reporting a join. |
| 1.2 Tags | `Signed-off-by: Po-Hao Huang <phhuang@realtek.com>` and
`Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>`. The remaining
trailer is the submission link. There are no reporter, tester, reviewer,
acknowledgment, `Fixes`, or stable trailers. [Original submission](https
://patch.msgid.link/20260909070004.35353-3-pkshih@realtek.com) |
| 1.3 Body | The author says a new firmware power-save feature uses this
information and can otherwise maintain power state for a nonexistent
link. The message gives no firmware version, diagnostic, reproduction,
or specific connectivity symptom. |
| 1.4 Hidden fix | The neutral verb “update” covers a correctness fix.
For a nonzero link ID, the current driver sends a value different from
the one it holds for that connection. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `fw.c` changes by +3/−3 in `rtw89_fw_h2c_join_info()`.
`fw.h` adds five field masks. Total +8/−3 in one driver. |
| 2.2 Before and after | The C hunk encodes `rtwvif_link->link_id` into
word 1 bits 28–25. It also moves two zero-valued MAC-ID extension
expressions to word 2, whose resulting value is still zero. The header
hunk names five fields, of which the candidate writes only `LINK_ID`. |
| 2.3 Mechanism | Firmware-command encoding error. Previously the word 1
expression left bits 28–25 clear for every link. The driver uses this
extended JOIN format for `RTW89_CHIP_BE`. [Local JOIN encoder](
/home/sasha/linux-cve/drivers/net/wireless/realtek/rtw89/fw.c:5077) |
| 2.4 Quality | The field fits the driver’s link-ID range. Packet
length, allocation, locking, and error handling are unchanged. The
compatibility uncertainty is how older firmware interprets a nonzero
value in those four bits. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `3832a9c40b356` introduced the Wi-Fi 7 JOIN format in
v6.9. `8bb7dfa6b5b93` populated its MLO fields in v6.16 and left the
link ID zero. Both are ancestors of local `HEAD`. Those dates establish
the encoder’s history. The first affected firmware release is unknown. |
| 3.2 Introducing tag | The candidate has no `Fixes` target. Blame and
the originating diffs independently establish why this checkout emits
zero. |
| 3.3 File history | Recent local changes touch scan offload,
coexistence, and firmware parsing. The relevant neighboring fix is
`c1eabaaa088dd`, which corrected the link ID in the **power-save**
command. It left JOIN untouched. |
| 3.4 Author | Po-Hao Huang also authored the original MLO JOIN-field
change and other local MLO fixes. `MAINTAINERS` lists the second
signatory, Ping-Ke Shih, as the rtw89 maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:23044) |
| 3.5 Dependencies | The link object, assigned ID, v1 command, and
bitfield helper all exist locally. Patch 01/15 changes TX aggregation
timing in `phy.c`. Patch 09/15 adds regulatory mode and BSS color to a
different power-save command. Neither is needed to apply or compile this
fix. |

### Phase 4 — Mailing list and firmware evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID to `[PATCH rtw-
next 02/15]` on September 9, 2026. Its revision search found v1. The
recovered thread contains the maintainer’s series-level reply and no
patch-specific objection, test report, or stable nomination. [Patch and
thread](https://lore-kernel.gnuweeb.org/linux-
wireless/20260909070004.35353-3-pkshih%40realtek.com/) |
| 4.2 Recipients | `b4 dig -w` listed Ping-Ke Shih, `linux-
wireless@vger.kernel.org`, and the Realtek addresses `dian_syuan0116`,
`echuang`, `phhuang`, and `kevin_yang`. The evidence establishes
maintainer involvement. It gives no independent review or test
endorsement. |
| 4.3 Bug report | The `Link` points to the submission. A wireless-
archive search for the described power-state error found the patch
itself. Affected-user count and field severity are unknown. |
| 4.4 Series | The cover letter groups patches 02–04 as MLO behavior
corrections. The next two concern probe responses and active scanning.
The firmware release notes checked also give no revision threshold for
the JOIN field. [Series discussion](https://lore-
kernel.gnuweeb.org/linux-
wireless/20260909070004.35353-2-pkshih%40realtek.com/T/) · [RTL8922D
firmware release](https://kernel.googlesource.com/pub/scm/linux/kernel/g
it/firmware/linux-firmware/%2B/3dcdaa69640c20a0f37d436ada292bb644d063a5)
|
| 4.5 Stable discussion | Exact-subject and shorter subject searches
returned no matches in the stable archive mirror. Broader searches did
not identify a patch-specific nomination or objection. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `rtw89_fw_h2c_join_info()` is the only modified
function. |
| 5.2 Callers | Six direct call sites cover station-link association and
disconnect, AP start and stop, virtual-interface initialization, and
firmware swapping for wake-on-WLAN. |
| 5.3 Callees | The function allocates an H2C packet, obtains the
station type, designated link and main MAC ID, fills the command, sets
its header, and calls `rtw89_h2c_tx()`. The patch changes only the
payload calculation. |
| 5.4 Reachability | On ordinary station association, mac80211 reports
`BSS_CHANGED_ASSOC`. `rtw89_ops_vif_cfg_changed()` calls
`rtw89_station_mode_sta_assoc()`, then `__rtw89_ops_sta_assoc()`
iterates the station links. Each reaches `rtw89_core_sta_link_assoc()`
and JOIN. [Association callback](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/mac80211.c:699) · [JOIN call
site](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:5921) |
| 5.5 Similar pattern | The local v1 MLO power-save encoder explicitly
writes `h2c->link_id[phy_idx] = link_id`. This establishes a concrete
discrepancy between two commands the local driver can send for the same
nonzero link. [Power-save encoder](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:3528) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138e`. The top-level Makefile agrees. `rtw89_vif_set_link()`
stores the actual ID, and the checked-out JOIN encoder omits it. [Link
assignment](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:6881) |
| 6.2 Application | `git apply --check --verbose` accepted both hunks.
The C hunk moved by 43 lines and needed no edits. A temporary copy of
the patched local source compiled to `fw.o`. |
| 6.3 Equivalent fixes | The local power-save fix `c1eabaaa088dd` is
present. Source inspection and scoped history show that the JOIN field
still needs this change. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Important, driver-specific.** The affected code
constructs firmware commands for Realtek Wi-Fi hardware. The local
RTL8922A and RTL8922D chip definitions both select the BE generation and
advertise two-link support. |
| 7.2 Activity | The most recent 20 local rtw89 commits include November
fixes for USB reception, wake-on-WLAN, firmware parsing, and
coexistence. The driver is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of MLO-capable rtw89 hardware with a nonzero
connection link ID. The firmware-side consequence also depends on the
firmware consuming the JOIN field. |
| 8.2 Trigger | The encoding discrepancy occurs on every affected JOIN
with a nonzero ID, without a race. Its frequency in deployed networks is
unknown. Normal association reaches it. Direct nl80211 connect and
associate requests require `CAP_NET_ADMIN` in the relevant namespace. |
| 8.3 Severity | **Medium.** The driver sends incorrect connection
metadata, and the vendor identifies wrong-link power management as the
consequence. The evidence does not establish a disconnect, system hang,
data loss, or security impact. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The fix
supplies correct per-link state on an existing association path. Only
four payload bits can change, and link zero produces the same bytes.
Compatibility across firmware revisions was not hardware-tested. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For** — reproducible host-side encoding error, normal
association reachability, an existing power-save command using the
actual ID, the vendor’s explanation, clean application, and successful
compilation. **Against** — firmware-dependent impact and limited runtime
evidence. **Unresolved** — first affected firmware, exact user-visible
symptom, and older-firmware behavior. |
| 9.2 Stable rules | The six criteria are assessed below against the
[local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9). |
| 9.3 Exception | No exception needed. This is a correction to an
existing driver command. |
| 9.4 Decision | Backport the candidate on its own. The verified reason
is the wrong link identity on a reachable path in v7.3.6. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Patched object compiled. A
source-derived encoding check covered IDs 0–14 and four patterns for
surrounding fields. Hardware behavior remains unverified. |
| 2. Real bug affecting users | PASS | An ordinary nonzero-link
association sends the wrong ID to firmware. |
| 3. Important issue | PASS | Targeting a nonexistent link for power
management is a functional driver error of medium severity. |
| 4. Small and contained | PASS | +8/−3, one encoder and its private
header. |
| 5. No new feature or API | PASS | Populates an existing command from
existing connection state. |
| 6. Applies to this checkout | PASS | Both hunks apply without
adjustment and the patched source compiles. |

### Verification

- **Phase 1** — Matched the supplied subject, body, author, and every
  trailer against `git show 134e606449955`.
- **Phase 2** — Checked the upstream diff and `--numstat`, local command
  structure, bit masks, format gate, and complete encoder. The only
  changed wire value is word 1 bits 28–25.
- **Phase 3** — Used line-limited blame on both files, inspected the
  originating diffs, and checked release boundaries and local ancestry
  with `git merge-base --is-ancestor`. Path-limited file, author, and
  subject histories plus `MAINTAINERS` established provenance and
  related changes.
- **Phase 4** — Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the recovered series and reply, searched the wireless and stable
  archive mirrors, and checked firmware release notes. Direct lore
  fetches returned HTTP 403 or fetch errors. The b4 thread and archive
  mirror supplied the discussion.
- **Phase 5** — Semcode was unavailable. Source searches identified the
  six callers. Reading mac80211 callback dispatch, station association,
  link assignment, JOIN transmission, and the sibling power-save encoder
  verified the call chain and field mismatch.
- **Phase 6** — Verified the checkout by tag, SHA, and Makefile. Dry-ran
  the exact upstream diff, compiled the patched `fw.o`, and checked
  working-tree status afterward. `/tmp` inode exhaustion blocked the
  initial sandbox and scratch-file attempts. The successful build used a
  temporary workspace directory and left the reviewed files unchanged.
- **Phase 7** — Checked rtw89 Kconfig, both BE chip definitions, the
  maintainer entry, and 20 path-limited driver commits.
- **Phase 8** — Checked the link iteration bound, nl80211 permission
  flags and capability enforcement, power-save feature dispatch,
  firmware loading, and the old and new word expressions. The encoding
  check passed all 60 combinations.
- **Phase 9** — Compared those results with the checkout’s stable rules.
  **Unverified:** no Realtek hardware run, firmware-version threshold,
  independent field report, or specific user-visible failure was
  established. The verdict rests on the verified local command error and
  the vendor’s stated use of the field.

**YES**

 drivers/net/wireless/realtek/rtw89/fw.c | 6 +++---
 drivers/net/wireless/realtek/rtw89/fw.h | 5 +++++
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 7d134f4e7f980..2525ddba86af8 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -5150,10 +5150,10 @@ int rtw89_fw_h2c_join_info(struct rtw89_dev *rtwdev, struct rtw89_vif_link *rtwv
 				      RTW89_H2C_JOININFO_W1_EMLSR_PADDING) |
 		     le32_encode_bits(IEEE80211_EML_CAP_EMLSR_TRANSITION_DELAY_256US,
 				      RTW89_H2C_JOININFO_W1_EMLSR_TRANS_DELAY) |
-		     le32_encode_bits(0, RTW89_H2C_JOININFO_W2_MACID_EXT) |
-		     le32_encode_bits(0, RTW89_H2C_JOININFO_W2_MAIN_MACID_EXT);
+		     le32_encode_bits(rtwvif_link->link_id, RTW89_H2C_JOININFO_W1_LINK_ID);
 
-	h2c_v1->w2 = 0;
+	h2c_v1->w2 = le32_encode_bits(0, RTW89_H2C_JOININFO_W2_MACID_EXT) |
+		     le32_encode_bits(0, RTW89_H2C_JOININFO_W2_MAIN_MACID_EXT);
 
 done:
 	rtw89_h2c_pkt_set_hdr(rtwdev, skb, FWCMD_TYPE_H2C,
diff --git a/drivers/net/wireless/realtek/rtw89/fw.h b/drivers/net/wireless/realtek/rtw89/fw.h
index 375ca0a243a65..4426716428762 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.h
+++ b/drivers/net/wireless/realtek/rtw89/fw.h
@@ -1858,6 +1858,11 @@ struct rtw89_h2c_join_v1 {
 #define RTW89_H2C_JOININFO_W1_INIT_PWR_STATE BIT(15)
 #define RTW89_H2C_JOININFO_W1_EMLSR_PADDING GENMASK(18, 16)
 #define RTW89_H2C_JOININFO_W1_EMLSR_TRANS_DELAY GENMASK(21, 19)
+#define RTW89_H2C_JOININFO_W1_IS_MLD_EXT BIT(22)
+#define RTW89_H2C_JOININFO_W1_SUPPORT_3LINKS BIT(23)
+#define RTW89_H2C_JOININFO_W1_IS_3RD_LINK BIT(24)
+#define RTW89_H2C_JOININFO_W1_LINK_ID GENMASK(28, 25)
+#define RTW89_H2C_JOININFO_W1_UPDATE_MODE GENMASK(31, 29)
 #define RTW89_H2C_JOININFO_W2_MACID_EXT GENMASK(7, 0)
 #define RTW89_H2C_JOININFO_W2_MAIN_MACID_EXT GENMASK(15, 8)
 
-- 
2.53.0

