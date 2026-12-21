Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874328;
	b=qxEb5pOR/3IcD13eqUb8STVS7/vSHCkThpWgP0ZxlmmKcMexUoMYTUB6hMMec0tX8IDp
	 mtaBaEcuYJQjbrZ0+JqdWuuPMupBBU2RotjnsBv8W+DZwuKdh10iEvEqIAYoHpuBDQeom
	 61iBg+DOMC9JSPwFKecrBm5G1oPQEqGREQ+c0is+swk/u9Yokr+IhVvRH+R040qvcnzI5
	 x2PPWuyMZT1+bdaNAl0IbRKz/lBLaFKcDqfWGimiunCfRZuLfEKZff+jq6K0EV8NXk/Um
	 xl50BRpbicMJeKE8dZqJdPLudYzt1RUkeJocdWMxvzUkuAgqqQ8ea5W6DflciremPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vE+5K8XcPrX/+bPMwb3QJ17mBnmJheaFKlOaZxsxAOA=;
	b=eyUSdygLNWOKB/Uvm2x0IUAbDlsuWB1IDVsAAc8KB8VySSf7+Rh80tdN4e2lrWr48eLy
	 MSyrPvneQ4q9IGRGOqaJZyVv3n22tl5MEbIruLLycBMzU02Ao6kFlZIWLdZghtTA0/B8f
	 RCv0nkFnZVmkg+dRd/W8rBeycl1a21n/T6sAQMe/gdzdmx8tsQXRHkFkKCAyo9shParpV
	 3mrY64rUBSbwpKONIRmqE2OzMMorpGhUpECsermRDjMZJr4tkeq2C7S3DhXxX12Kl4bax
	 Np+T4UY/HhD7OTiQR7tzH1yvhy03Y2m4kcMLdbEsJ+M4dyHmZzWn4+M5WUBiSzpOxPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYuWDyJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9096107F36;
	Mon, 21 Dec 2026 17:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYuWDyJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B32D81F000DC;
	Mon, 21 Dec 2026 17:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874328;
	bh=vE+5K8XcPrX/+bPMwb3QJ17mBnmJheaFKlOaZxsxAOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JYuWDyJyWHL26HbM3BIMW+NfhpscY9FTD4nSh7zkyKpxMqqzgTwF/lKYW4cob7Khq
	 1UUnyvZrlCvXqjPW/iM4UhSyaRFUZKFUen38zoG6NtjW6GMVanhdLDj+KrhYuV4qqb
	 P4Y0+4YwvCtaLvwlVtg69EBPHgSIk6eP3FamWsby/jIfdUCyhB1qJ4OaVEgRcsPgn6
	 /fNRXZgGBQkYrm1PsWTm5q/ThufhTny7p3xmlM1HQNgk1eZkOqoJik9ZRzHI1KqcT4
	 7LShOt2NvJJg1YVNJ30sSGSpX5KMX9DdJuqB8O2St/QVq4MPnw0bn2W76LJ0elq/0X
	 ecgmP5IkUezig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ching-Te Ku <ku920601@realtek.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: set dbcc_en for dual-band-active MLO modes
Date: Mon, 21 Dec 2026 11:58:37 -0500
Message-ID: <20261221171316.1184659-602-sashal@kernel.org>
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

From: Ching-Te Ku <ku920601@realtek.com>

[ Upstream commit 6e8e123df1d83c2129adc40412925eba5b78fef7 ]

The 1+1, 2+2 and legacy DBCC link modes are inherently active on both
hardware bands, but the multi-link update path left dbcc_en untouched
for these modes, so it retained a stale value from a previous update
and the coexistence logic could act on the wrong DBCC state.

Set dbcc_en directly in that branch, matching the single-band-active
modes that already clear it explicitly.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260916072238.62574-11-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `6e8e123df1d8` to the checked-out **Linux v7.3.6** tree. On
RTL8922D, switching from single-band to dual-band operation can leave
the coexistence driver reporting DBCC disabled to firmware. In a host
test of the local driver code, a `2+0 → 1+1 → 0+2` transition produced
`0 → 0 → 0` before the patch and the expected `0 → 1 → 0` afterward. The
patch applies cleanly and the patched driver object compiles.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `wifi: rtw89: coex`, the verb is
  `set`, and the intent is to mark dual-band concurrent operation
  enabled whenever the driver selects a dual-band-active mode.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ching-Te Ku
  <ku920601@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and the `Link:` to the [original submission](ht
  tps://patch.msgid.link/20260916072238.62574-11-pkshih@realtek.com).
- **1.3 Record:** The author describes an omitted write that preserves a
  previous DBCC value. The message gives no affected version, crash,
  measured radio symptom, or reproduction procedure.
- **1.4 Record:** This is an explicit correctness fix. The word `set`
  describes the missing operation on an existing field.

### Phase 2 — Diff

- **2.1 Record:** One hunk in `_update_wl_mlo_info()` changes
  `drivers/net/wireless/realtek/rtw89/coex.c` by **+2/−0**. One line is
  blank. The other assigns `wl_rinfo->dbcc_en = 1`.
- **2.2 Record:** During a normal role update, the shared 1+1, 2+2, and
  legacy DBCC branch selects the arbitration band and 2.4 GHz PHY.
  Previously it then exited with the old `dbcc_en`. The patch sets it
  before `break`, covering all three arbitration-band outcomes. The
  single-band branches already write zero. [Local mode
  switch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:7336)
- **2.3 Record:** This is a stale-state logic bug. When the old value is
  zero, the caller also misses the transition because it compares the
  value before and after the update. [Change
  detection](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:7691)
- **2.4 Record:** The assignment agrees with
  `rtw89_get_active_phy_bitmap()`, which identifies both PHYs as active
  for exactly these four case labels when device DBCC is enabled. One
  qualification is that the role-field comment mentions 2.4 GHz, while
  the patch follows the hardware mode even when neither band is at 2.4
  GHz. Firmware behavior in that case was not hardware-tested. [Active-
  PHY helper](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.h:9172) · [Role-field
  comment](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.h:2094)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the switch to `ccd57356f311`, but its
  original dual-band branch **did write** `dbcc_en`. Commit
  `af7f59e8e876` (“Add Wi-Fi role info version 10”) removed both sides
  of that assignment. Ancestry checks place the regression in
  **v7.3-rc1**, first released in **v7.3**, and present at local `HEAD`.
- **3.2 Record:** There is no `Fixes:` trailer. Comparing the original
  implementation with the role-info v10 diff independently identifies
  the regression.
- **3.3 Record:** Local file history includes role-notification
  restructuring and firmware-format updates. The candidate was submitted
  as patch 10/15. Its one assignment stands alone.
- **3.4 Record:** Ching-Te Ku authored both the original MLO logic and
  the role-info v10 change, along with other coexistence fixes in the
  same submission. `MAINTAINERS` lists the second signatory, Ping-Ke
  Shih, as the rtw89 maintainer. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:23044)
- **3.5 Record:** The field, switch cases, change detector, and firmware
  encoder all exist locally. A later upstream change, `57dc6b251419`,
  sets a separate `rf_combination` field. It supplies no prerequisite
  for this assignment.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search found v1, dated September 16, 2026. The retrieved 17-message
  thread contains the cover letter, 15 patches, and one maintainer reply
  confirming series application. It contains no patch-specific
  objection, test result, or stable nomination. [Submission](https://pat
  ch.msgid.link/20260916072238.62574-11-pkshih@realtek.com) · [Series
  thread](https://lore.kernel.org/linux-
  wireless/20260916072238.62574-1-pkshih@realtek.com/)
- **4.2 Record:** Ping-Ke Shih sent the patch to `linux-
  wireless@vger.kernel.org` and copied `ku920601@realtek.com`. The
  thread establishes maintainer involvement. It carries no independent
  `Reviewed-by` or `Tested-by`.
- **4.3 Record:** Searches for the subject and stale-value description
  found the submission. I found no separate bug report, affected-user
  count, or measured Wi-Fi or Bluetooth symptom.
- **4.4 Record:** The cover letter identifies RTL8922DE coexistence as
  the series target. Neighboring patches concern firmware commands,
  reports, and radio policy. The isolated build and test below used just
  patch 10.
- **4.5 Record:** Two targeted stable-list searches returned no matching
  discussion. That result carries no weight in the technical verdict.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `_update_wl_mlo_info()` is the only modified function.
- **5.2 Record:** Its only direct caller is `_update_wl_info()`, gated
  by `BTC_FEAT_MLO_SUPPORT`. RTL8922D sets that bit.
  [Caller](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:7693) · [RTL8922D
  feature mask](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3775)
- **5.3 Record:** The function queries each hardware band's channel
  context and calls `_update_wl_link_mode()`. That helper updates the
  link classification. On returning to the notification path, the driver
  sends `CXDRVINFO_ROLE`. The RTL8922D v10 encoder copies `r->dbcc_en`
  directly into the firmware command. [Role
  notification](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:9221) · [Firmware
  payload](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:6626)
- **5.4 Record:** A normal station association reaches the change
  through mac80211’s `vif_cfg_changed`, the station-association helpers,
  `rtw89_core_sta_link_assoc()`, and `BTC_ROLE_MSTS_STA_CONN_END`. That
  notification refreshes role information. The local channel selector
  returns 1+1 when both hardware-band bits are active and neither PHY is
  forced. [Association callback](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/mac80211.c:709) · [Connection
  notification](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:5957) · [Mode
  selection](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/chan.c:478)
- **5.5 Record:** Both single-band branches explicitly clear the field,
  and the non-MLO sibling explicitly copies the device DBCC state. The
  local pre-AGC policy also reads the role field. [Non-MLO
  assignment](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:7451) · [Pre-AGC
  decision](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:6284)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The affected branch is present and exits without
  writing the field. [Local branch exit](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:7395)
- **6.2 Record:** Worktree and index apply checks passed. Git located
  the hunk with a 62-line offset. No edit or prerequisite patch was
  needed.
- **6.3 Record:** File-scoped history searches and direct inspection
  found no equivalent correction. The pre-patch test independently
  confirmed the stale zero.

### Phase 7 — Subsystem

- **7.1 Record:** **Peripheral, hardware-specific.** The affected code
  controls Wi-Fi/Bluetooth coexistence in the Realtek rtw89 driver. The
  local tree exposes RTL8922DE support through `CONFIG_RTW89_8922DE`.
  [Driver configuration](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/Kconfig:175)
- **7.2 Record:** The most recent 20 driver commits show active
  development, including RTL8922DE enablement, coexistence fixes, and
  firmware handling.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified population is RTL8922D-based hardware
  using the MLO-aware coexistence path, including RTL8922DE. The
  checkout’s build configuration has rtw89 disabled, so I compiled the
  patched object separately.
- **8.2 Record:** The concrete trigger is a role refresh in dual-band
  mode after the role flag was clear. Association supplies a normal
  path. Direct `NL80211_CMD_CONNECT` requires `CAP_NET_ADMIN` in the
  relevant namespace. Trigger frequency in the field is unknown.
  [Connect operation](/home/sasha/linux-
  cve/net/wireless/nl80211.c:20115) · [Permission
  check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186)
- **8.3 Record:** **Medium functional severity.** Affected updates can
  send a false DBCC value to firmware and skip setting the DBCC-change
  flags. The evidence establishes these driver failures. Packet loss,
  audio dropouts, crashes, and security impact remain unverified.
- **8.4 Record:** **Moderate benefit, low regression risk.** One
  assignment corrects a reproducible hardware-control error. The
  remaining uncertainty is firmware interpretation with no 2.4 GHz link
  or no assigned channel context. The local selector can default to 1+1
  with no active contexts, so the test establishes mode consistency
  there, not a measured radio outcome.

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for backporting includes a reachable local
  regression, incorrect firmware-command contents, a clean application,
  a successful object build, and a passing before/after logic test. The
  limiting evidence is the absence of an on-device test or quantified
  radio symptom, particularly for the no-2.4 GHz case.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The assignment matches the
active-PHY helper. The patched code passed all 144 host cases. |
| Fixes a real bug affecting users | PASS | An ordinary association can
propagate the stale value into an RTL8922D firmware command. |
| Important issue | PASS | Incorrect coexistence control state reaches
firmware and suppresses transition handling. Severity is medium. |
| Small and contained | PASS | One executable line in one existing
switch branch. |
| No new feature or API | PASS | The patch writes an existing field in
an existing firmware interface. |
| Applies to this tree | PASS | Both apply checks and the isolated
`coex.o` build succeeded. |

- **9.3 Record:** No exception category is needed. This corrects driver
  logic for supported hardware.
- **9.4 Record:** The verified firmware-state error and the narrow,
  tested correction justify backporting the candidate by itself to
  v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, `git describe`,
commit object, body, and trailers. The exact upstream subject and diff
matched `6e8e123df1d8` on `origin/master`. |
| 2 | Compared the supplied before/after blobs, inspected `git show
--numstat` and the full local switch, and checked the active-PHY helper
and field comments. Confirmed +2/−0 and the four affected case labels. |
| 3 | Ran line-limited blame, inspected `ccd57356f311` and
`af7f59e8e876`, and checked release ancestry with `git merge-base --is-
ancestor`. Reviewed file-scoped, author-scoped, and follow-up history.
These checks distinguish the original working implementation from the
v7.3 regression. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Direct
web/raw fetches failed and initial `b4` lookups returned some HTTP 503s.
Both the saved `b4` mailbox and an independent `lei` fetch recovered 17
messages. Read the submission, cover letter, and reply. Targeted `lei`
searches found only the submission in the general archive and no stable-
list match. |
| 5 | Semcode was unavailable. Traced callers, callees, feature masks,
channel selection, role change flags, pre-AGC, and the firmware encoder
with source searches and direct reads. |
| 6 | Checked local ancestry, worktree and index applicability, file
history, and assignment history. Built the patched `coex.o` against the
checkout’s prepared headers in a temporary directory. The driver sources
still matched `HEAD`. |
| 7 | Checked `MAINTAINERS`, Kconfig, the driver Makefile, chip data,
and the 20 most recent driver commits. |
| 8 | Checked the connect permission in nl80211 and generic netlink. Ran
the original and patched MLO functions with mocked channel queries
against the local active-PHY helper: nine mode values, two prior flag
values, two hardware-band arguments, and four channel arrangements. **32
of 144 mismatched before the patch; zero mismatched afterward.** The
explicit single→dual→single sequence also passed. An initial harness
build needed the local link-mode enum and kernel-compatible compiler
flags. The corrected harness ran successfully. |
| 9 | Compared the results with the checked-out stable rules.
**Unverified:** on-device firmware behavior, field incidence, and radio-
level symptoms. None is assumed in the verdict. |

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index b1834e7109e8b..5ef548339d2ad 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -7403,6 +7403,8 @@ static void _update_wl_mlo_info(struct rtw89_dev *rtwdev, u8 hw_band)
 			wl_rinfo->pta_req_band = RTW89_MAC_0;
 			wl_rinfo->dbcc_2g_phy = RTW89_PHY_0;
 		}
+
+		wl_rinfo->dbcc_en = 1; /* two HW-band both active */
 		break;
 	}
 
-- 
2.53.0

