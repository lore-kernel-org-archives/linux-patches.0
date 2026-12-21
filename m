Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874095;
	b=PH+RJb62BXptOAFNMEuSQE15FOy3728YiNu08hjGyzwci05pl9x/riG3Y8HdsTD4LBu1
	 4znzYACU4wXwqfj6AFjFcrsNrwIgz2mEhIDcG0x/N3N9LCU34o0BkGKEBbREJeqWcHcqy
	 suo9xxillyBKNh5CXZMdvHR9n2/xN58lf3k8sLZgjGbz8urlU/T3E6ZbOT8dZfFzGu+Dh
	 +smpgHwhfnJInNBbaRt2OKJAx7fg4uWjn9F5tzNoXWnud2Lo89A09+LhI+154CAhJ2fyO
	 B0iVVMWCmjqWOCE4zVC1ObcGwCngoKeQTMsdC0qIG2C8FOq7xtaFoGwv4jofhDC7mzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=t0DCChrCMEXfAQDeYS3+2MP9P/vkp2RQGKUkm1MEPp0=;
	b=BepiOWrhB3MKzg6hLlk7lIL326vY30o50qzb82ecAU0nNQcSAo+Y1vMr0sLaDBs4m7Dm
	 ThpPGyqNX59xu/LaKC8W4RMvL6s5RPBULUkroU2CQmGhdIdbzU9CRB77Xk4hWdRRzW61g
	 aemv9QjQSK8J9nanjXSpBvRPixi7/lMXqT18huOVG3rZ0wVGlzxmJa4zUuCMZeVedFpB7
	 IghwwUFTGS/wt2CMQDdg/lqsUWbw19dWZPk0mlig7rzFUBu+2RuolazVOVKuNecK/umVk
	 ApcV3O3K3FEOiQg48siDg2uV5aOpR5hiR2dnivgZ71ZqT4Yceb/1aNU2Njr+figy8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbhI2lAb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C5160A2614;
	Mon, 21 Dec 2026 17:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbhI2lAb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB78C1F000DB;
	Mon, 21 Dec 2026 17:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874095;
	bh=t0DCChrCMEXfAQDeYS3+2MP9P/vkp2RQGKUkm1MEPp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XbhI2lAbM9uVvxbQGHDdrHQj6HrSXHe7NuYv+9T6ft8QSpEJi4FQ4WZYgsL4nx0ib
	 KWONBAMxWkLnHR1A2Cu+/00D2wyA8Cx17MN2H5GUIhlJBAFyD5IEle0f6auVjLhLFI
	 EmwL27BJKQmlvnEpkEYrwfO3+1wgNymrxK46uCfb6IcVT6iXqT+ZksSdpInrJJXlUj
	 VCr49v9IePW+59Xw5gme9h8I0qU7Ug1OP001UKeBywcjM61izDxOjKTGVLSaKf5y9F
	 XL1aAy2PbIQONt5no2rxegHAlwgUVa0sMZSrjpe4PntlC4xs659frJbZzCqoEOo+PO
	 OpCgjs76Oc7tQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chih-Kang Chang <gary.chang@realtek.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: ps: send H2C command related to MLO info when FWIPS
Date: Mon, 21 Dec 2026 11:56:32 -0500
Message-ID: <20261221171316.1184659-477-sashal@kernel.org>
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

From: Chih-Kang Chang <gary.chang@realtek.com>

[ Upstream commit 64331a0ce58e3e4c9e604fe11c890275f6c3424a ]

When entering FWIPS, also send the H2C command related to MLO info, the
same as in LPS. Otherwise, the firmware cannot get enough information.

Signed-off-by: Chih-Kang Chang <gary.chang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260930064524.39403-2-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `64331a0ce58e` to the checked-out **v7.3.6**
tree. Its disconnected Wake-on-WLAN path enables firmware idle power
save (FWIPS) but omits the channel or multi-link information that
Realtek says the firmware needs to configure the hardware. The patch
supplies that information using the command format this tree already
selects for leisure power save (LPS). It applies cleanly, the relevant
objects compile, and all 12 host-side routing checks passed. A missed
wakeup or other end-to-end failure was not verified on hardware. [Local
FWIPS path](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/wow.c:753) · [Patch
discussion](https://lore-kernel.gnuweeb.org/linux-
wireless/20260930064524.39403-1-pkshih@realtek.com/T/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: rtw89: ps`. Action verb `send`. The
  stated intent is to provide firmware with multi-link operation (MLO)
  information on entry to FWIPS.
- **1.2 Record:** The complete trailers are `Signed-off-by: Chih-Kang
  Chang <gary.chang@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and `Link:
  https://patch.msgid.link/20260930064524.39403-2-pkshih@realtek.com`.
  There are no reporter, tester, reviewer, acknowledgment, `Fixes`, or
  stable trailers. [Original submission](https://patch.msgid.link/202609
  30064524.39403-2-pkshih@realtek.com)
- **1.3 Record:** The author identifies a missing firmware input. The
  cover letter explains that firmware uses it to configure the hardware
  during WoWLAN entry. Neither gives an affected firmware version,
  observed wake failure, crash trace, or reproducer. [Cover letter and
  patch](https://lore-kernel.gnuweeb.org/linux-
  wireless/20260930064524.39403-1-pkshih@realtek.com/T/)
- **1.4 Record:** This is a correctness fix despite the neutral subject.
  Moving the LPS selector into a helper preserves its existing behavior.
  Calling that helper on FWIPS entry corrects the omission.

### Phase 2 — Diff

- **2.1 Record:** `fw.h` adds 11 lines, `ps.c` adds 1 and removes 6, and
  `wow.c` adds 4 and removes 2. Total **16 additions and 8 deletions**,
  confined to one driver. The patch adds
  `rtw89_fw_h2c_lps_ch_ml_info_routing()` and changes
  `rtw89_enter_lps()` and `rtw89_wow_enter_ps()`.
- **2.2 Record:** The `fw.h` hunk moves the existing selection order
  into the helper. `LPS_CH_INFO` takes precedence, followed by
  `LPS_ML_INFO_V1`, then the original multi-link common-info format. The
  `ps.c` hunk calls the helper at the same point as before. The `wow.c`
  hunk adds one operation on the normal no-link suspend path,
  immediately after `rtw89_fw_h2c_fwips(..., true)`. [Three-hunk
  diff](https://lore-kernel.gnuweeb.org/linux-
  wireless/20260930064524.39403-1-pkshih@realtek.com/T/)
- **2.3 Record:** The bug is incomplete firmware configuration. The
  FWIPS command encodes the MAC ID and enable bit. The separate commands
  carry channel, bandwidth, and MLO mode information, with additional
  fields depending on format. Sending FWIPS alone does not transmit that
  payload. [FWIPS encoder](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:11206) · [Channel and
  multi-link encoders](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:3244)
- **2.4 Record:** The change is surgical and reuses the existing chip
  guards and encoders. Its concrete regression exposure is one extra
  allocation, firmware transaction, and completion poll on affected
  chips during suspend. The poll has a nominal 5 ms timeout. The helper
  does not propagate send errors to the suspend caller, consistent with
  the existing LPS path. [Firmware transaction and
  poll](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:3295)

### Phase 3 — Git history

- **3.1 Record:** `0f683c2cf673` introduced the no-link FWIPS branch
  with only the enable command. `1de40069417e` enabled net-detect on
  RTL8922AE. Both first reached the v6.12 release cycle. LPS already had
  a channel-info command from `e58e3117019c`. Later, `5b4ca804792a`
  added format selection and `20380a039ddd` added the v1 choice. The
  precise firmware revision that first needed the missing FWIPS
  information is unverified.
- **3.2 Record:** The candidate has no `Fixes:` target. Inspection of
  the introducing diff confirms that the omission existed in the
  original FWIPS branch. The subsequent `2f7dae17c48c` changed the
  interface argument during an MLO rename.
- **3.3 Record:** Relevant local history includes `f6409a8a0aab`, which
  added the wait for FWIPS acknowledgment, and `c1eabaaa088d`, which
  corrected the link ID in the LPS payload. Neither sends that payload
  on FWIPS entry. The candidate is patch 1 of 6 and stands alone.
- **3.4 Record:** Chih-Kang Chang is a recurring `rtw89` contributor.
  Related work includes `dbff9040587e`, a WoWLAN RF initialization fix.
  Ping-Ke Shih, the second signatory and submitter, is the listed
  maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:23044)
- **3.5 Record:** All three encoders and both feature checks exist
  locally. A nearby upstream change, `95f4fee98572a`, extends the v1
  payload for newer firmware behind a separate feature bit. The
  candidate uses none of its added interfaces and builds against the
  local encoders without it.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search found v1 only. The sole reply to patch 1 was Ping-Ke Shih’s
  upstream application notice. The thread contains no objections,
  requested changes, test results, or stable nomination. [Full
  thread](https://lore-kernel.gnuweeb.org/linux-
  wireless/20260930064524.39403-1-pkshih@realtek.com/T/)
- **4.2 Record:** `b4 dig -w` identified Ping-Ke Shih, `linux-
  wireless@vger.kernel.org`, and the Realtek addresses for `gary.chang`,
  `echuang`, `wenjie.tsai`, and `kevin_yang`. Maintainer participation
  is verified. Independent review is undocumented. [Submission headers](
  https://patch.msgid.link/20260930064524.39403-2-pkshih@realtek.com)
- **4.3 Record:** The commit link leads to the patch posting. The thread
  and targeted wireless-list search yielded no separate incident report,
  affected-user count, or measured impact.
- **4.4 Record:** The five siblings concern a PCI typo, RX naming, 6 GHz
  probe cancellation, gain-table metadata, and RF initialization I/O.
  None supplies a prerequisite for patch 1. [Series cover
  letter](https://lore-kernel.gnuweeb.org/linux-
  wireless/20260930064524.39403-1-pkshih@realtek.com/T/)
- **4.5 Record:** Targeted stable-list searches for the subject and
  `rtw89` with `FWIPS` returned no matches. I found no stable-specific
  rationale in either direction.

### Phase 5 — Code semantics

- **5.1 Record:** The two affected entry points are `rtw89_enter_lps()`
  and `rtw89_wow_enter_ps()`. Both call the new routing helper in the
  patched source.
- **5.2 Record:** `rtw89_enter_lps()` has two driver callers, periodic
  power-save tracking and the linked WoWLAN branch.
  `rtw89_wow_enter_ps()` has one caller, `rtw89_wow_enable()`, during
  suspend after WoW firmware startup. [Tracking
  caller](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:5310) · [Suspend
  caller](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/wow.c:1736)
- **5.3 Record:** The helper selects `rtw89_fw_h2c_lps_ch_info()`,
  `rtw89_fw_h2c_lps_ml_cmn_info_v1()`, or
  `rtw89_fw_h2c_lps_ml_cmn_info()`. Each returns immediately for chips
  outside `RTW89_CHIP_BE`. On BE hardware, the selected function builds
  and transmits the corresponding command. [Channel
  format](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:3244) · [Common
  format](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:3314) · [Common v1
  format](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:3486)
- **5.4 Record:** The reachable path is configured WoWLAN → system
  suspend → mac80211 `drv_suspend()` → `rtw89_ops_suspend()` →
  `rtw89_wow_suspend()` → `rtw89_wow_enable()` → `rtw89_wow_enter_ps()`.
  The driver selects a disconnected station only when preferred-network
  offload is initialized with match sets and channels. [mac80211
  dispatch](/home/sasha/linux-cve/net/mac80211/pm.c:117) · [Station
  selection](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/wow.c:857) · [Net-detect
  initialization](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/wow.c:1115)
- **5.5 Record:** A driver-wide call-site search found one FWIPS enable
  site and the corresponding disable site. Ordinary LPS provides the
  existing example of the required sequence. I found no second FWIPS
  entry site needing the same change.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, and `make -s
  kernelversion` returned `7.3.6`. At `HEAD` (`1a0388846138`), the no-
  link branch ends immediately after the FWIPS enable call. [Local
  branch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/wow.c:759)
- **6.2 Record:** `git apply --check --verbose` succeeded on all three
  files with only line offsets. In a temporary copy of the driver from
  `HEAD`, the patched `ps.o`, `wow.o`, and `fw.o` compiled against this
  checkout. No backport edits were needed.
- **6.3 Record:** Inspection of the current callers and file history
  found no equivalent fix. The local link-ID correction changes what an
  encoder writes when called. The FWIPS branch still omits the call.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  affected code is Realtek `rtw89` wireless power management. RTL8922A
  and RTL8922D both advertise WoWLAN net-detect in this tree. [RTL8922A
  capabilities](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922a.c:3118) · [RTL8922D
  capabilities](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3599)
- **7.2 Record:** The driver is actively maintained. The last 20 local
  subsystem changes include WoWLAN, scan offload, firmware parsing,
  coexistence, and USB fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is hardware- and configuration-specific. It
  requires the `rtw89` driver, power-management support, a BE chip using
  WoWLAN net-detect, and a selected no-link station. An active multi-
  link association is not required. [WoWLAN
  configuration](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:7551) · [No-link
  predicate](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/wow.h:105)
- **8.2 Record:** The omission occurs on every successful entry into
  this branch. It is independent of timing. Configuring the WoWLAN
  trigger through `NL80211_CMD_SET_WOWLAN` requires `CAP_NET_ADMIN` in
  the applicable namespace. How frequently users suspend with net-detect
  enabled is unknown. [nl80211 permission](/home/sasha/linux-
  cve/net/wireless/nl80211.c:20284) · [Capability
  check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186)
- **8.3 Record:** **MEDIUM** for the verified failure mode. Firmware
  enters this power-save path without driver-supplied hardware
  configuration data that the vendor identifies as needed. The evidence
  does not establish a missed network, failed resume, crash, or security
  impact.
- **8.4 Record:** **Moderate benefit, low regression risk.** The patch
  corrects a repeatable omission in an advertised suspend feature using
  the driver’s existing firmware-version selection. The extra
  transaction and bounded poll are the material costs. The residual
  uncertainty is firmware behavior on physical devices.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the confirmed omission, the
  vendor’s explanation of the data’s purpose, a reachable path on
  supported hardware, and a clean, build-tested backport. Evidence
  limiting the benefit is the narrow trigger and lack of a documented
  end-user symptom. On-device behavior, failure frequency, and exact
  affected firmware revisions remain unverified.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Existing selection order
  preserved, three objects compiled, and 12 host-side cases passed.
  Testing covered routing and call order only. |
  | Fixes a real bug affecting users | PASS | The advertised net-detect
  path omits firmware configuration identified as necessary by the
  driver vendor. |
  | Important issue | PASS | Functional correctness of an existing
  hardware suspend feature, assessed as medium severity. |
  | Small and contained | PASS | 16 additions and 8 deletions within
  `rtw89`. |
  | No new feature or public API | PASS | Reuses existing firmware
  commands, feature checks, and WoWLAN support. |
  | Applies to this tree | PASS | Clean application and successful
  object builds on v7.3.6. |

- **9.3 Record:** No special exception is needed. This is a
  driver–firmware protocol correction for an existing feature.
- **9.4 Record:** The verified defect is sufficient for inclusion. The
  decision does not depend on inferring a crash or a missed wakeup.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact commit with a subject- and path-limited Git
search. Read its full message and trailers. Checked the project-memory
location. This checkout has no matching `memory/` directory. |
| 2 | Read `git show --numstat --patch` and all three hunks. Compared
the selector order and inspected the local FWIPS and LPS payloads, chip
guards, error handling, and polling. |
| 3 | Ran line-limited blame on `wow.c`, `ps.c`, and the `fw.h`
insertion context. Read the introducing and related commits, checked
release ancestry, and searched path-limited file, function, and author
history. Verified the maintainer in `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Read
the eight-message thread and checked its archive mirror. Direct web and
Atom fetches failed, and initial archive-library calls needed
configuration initialization. The working list-qualified searches
returned the wireless series and pull requests, and no stable match. A
control query for a known `rtw89` stable subject succeeded. |
| 5 | Semcode was unavailable. Used `git grep` and direct source reads
to trace callers, suspend dispatch, station selection, feature routing,
firmware encoders, and FWIPS enable/disable sites. |
| 6 | Verified the tag, Makefile version, ancestry, and local driver
contents. Dry-applied the exact diff, then applied it to a temporary
copy. Built the three relevant objects with power management enabled and
`CONFIG_RTW89_CORE=m` for the external build. Confirmed the expected H2C
symbol references in `wow.o`. The checkout’s driver files remained
clean. |
| 7 | Inspected the last 20 local driver commits and both RTL8922 chip
capability tables. |
| 8 | Checked nl80211 permissions, net-detect prerequisites, and
completion timeouts. Exercised the patched routing code with stubbed
command senders across three link states and four firmware feature-bit
combinations. All 12 cases passed, including FWIPS-first ordering and
format precedence. The host’s wireless device uses `mt7925e`, so Realtek
suspend/wake behavior remains unverified. |
| 9 | Compared the findings against the checked-out stable rules. The
recommendation rests on the missing firmware input and verified local
applicability. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6) |

**YES**

 drivers/net/wireless/realtek/rtw89/fw.h  | 11 +++++++++++
 drivers/net/wireless/realtek/rtw89/ps.c  |  7 +------
 drivers/net/wireless/realtek/rtw89/wow.c |  6 ++++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.h b/drivers/net/wireless/realtek/rtw89/fw.h
index d99cd5563b6f5..6c65527bb7bd2 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.h
+++ b/drivers/net/wireless/realtek/rtw89/fw.h
@@ -5824,6 +5824,17 @@ int rtw89_chip_h2c_wow_cam_update(struct rtw89_dev *rtwdev,
 	return chip->ops->h2c_wow_cam_update(rtwdev, cam_info);
 }
 
+static inline void rtw89_fw_h2c_lps_ch_ml_info_routing(struct rtw89_dev *rtwdev,
+						       struct rtw89_vif *rtwvif)
+{
+	if (RTW89_CHK_FW_FEATURE(LPS_CH_INFO, &rtwdev->fw))
+		rtw89_fw_h2c_lps_ch_info(rtwdev, rtwvif);
+	else if (RTW89_CHK_FW_FEATURE(LPS_ML_INFO_V1, &rtwdev->fw))
+		rtw89_fw_h2c_lps_ml_cmn_info_v1(rtwdev, rtwvif);
+	else
+		rtw89_fw_h2c_lps_ml_cmn_info(rtwdev, rtwvif);
+}
+
 /* Must consider compatibility; don't insert new in the mid.
  * Fill each field's default value in rtw89_regd_entcpy().
  */
diff --git a/drivers/net/wireless/realtek/rtw89/ps.c b/drivers/net/wireless/realtek/rtw89/ps.c
index 31bb5dcd284ae..2a35bf2e54dba 100644
--- a/drivers/net/wireless/realtek/rtw89/ps.c
+++ b/drivers/net/wireless/realtek/rtw89/ps.c
@@ -187,12 +187,7 @@ void rtw89_enter_lps(struct rtw89_dev *rtwdev, struct rtw89_vif *rtwvif,
 
 	rtw89_fw_h2c_rf_ps_info(rtwdev, rtwvif);
 
-	if (RTW89_CHK_FW_FEATURE(LPS_CH_INFO, &rtwdev->fw))
-		rtw89_fw_h2c_lps_ch_info(rtwdev, rtwvif);
-	else if (RTW89_CHK_FW_FEATURE(LPS_ML_INFO_V1, &rtwdev->fw))
-		rtw89_fw_h2c_lps_ml_cmn_info_v1(rtwdev, rtwvif);
-	else
-		rtw89_fw_h2c_lps_ml_cmn_info(rtwdev, rtwvif);
+	rtw89_fw_h2c_lps_ch_ml_info_routing(rtwdev, rtwvif);
 
 	if (ps_mode && can_ps_mode)
 		__rtw89_enter_ps_mode(rtwdev);
diff --git a/drivers/net/wireless/realtek/rtw89/wow.c b/drivers/net/wireless/realtek/rtw89/wow.c
index c3ac4c313fd05..b74fdbb035771 100644
--- a/drivers/net/wireless/realtek/rtw89/wow.c
+++ b/drivers/net/wireless/realtek/rtw89/wow.c
@@ -757,10 +757,12 @@ static void rtw89_wow_enter_ps(struct rtw89_dev *rtwdev)
 {
 	struct rtw89_vif_link *rtwvif_link = rtwdev->wow.rtwvif_link;
 
-	if (rtw89_wow_mgd_linked(rtwdev))
+	if (rtw89_wow_mgd_linked(rtwdev)) {
 		rtw89_enter_lps(rtwdev, rtwvif_link->rtwvif, false);
-	else if (rtw89_wow_no_link(rtwdev))
+	} else if (rtw89_wow_no_link(rtwdev)) {
 		rtw89_fw_h2c_fwips(rtwdev, rtwvif_link, true);
+		rtw89_fw_h2c_lps_ch_ml_info_routing(rtwdev, rtwvif_link->rtwvif);
+	}
 }
 
 static void rtw89_wow_leave_ps(struct rtw89_dev *rtwdev, bool enable_wow)
-- 
2.53.0

