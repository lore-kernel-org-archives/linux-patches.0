Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875028;
	b=SVxjvg9KG/caW5zceobcsCJ3fZSVDQsrFcNhTK9HYXFr9oEqTkeY4k/NId4attaeGycO
	 Lo1/gweO+y/Ky+n4FADkwwlCn9Hf7p2dcL+y8M6G/yKDYfaRC/LJH/SThd/xXb7gtdOwp
	 /264IruGu5325rPvsVGmjqAWGjkfIABX+T8KkRXaH8Y5E8aEKy/UJDb7kg39Cq3tUIhkG
	 4sImMFpcp7aw6m93/AC/qAt17rClIGKOwA9I2D/5JlwRK9oS2i9ro62Tx2YdsBoF+9AD+
	 uyKey8L0oSTj/IER2uNUN+WpN8pQi2odYk1bHtWrSac/lKN3kcaXwGJ8WbiD3AGIGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=eS20fybK0PDbnn7HOuSmiDfzTiGOBLjoi5vxIBiJUzU=;
	b=3O3lJKTSr1r8duPhXXJCNNeMiKz0aZCbZCNnx223hVcSQV7VkXaiEkuq0Ph3nEWOni94
	 W01OW95mdsBnInfGma4WvMhTH3sLlxairnYrtBESlJqLodFnyHvExB+cX9L2aKxqryN+F
	 sxBbKb/3I5Sf1ERntRsTcwVc1244BCFGc6Xb6GiR0jNdbwYqT/Wux8hPUlxuFRG+X4Asl
	 1CPCV1Z9jehqUgjOwJdALzQ0WLjBwfFihorFJR/T0lI5hE8j3LVG0uRyXi51iniOgud7r
	 xfuwiA1tUrJkVAmai0Qfa8B/2/JUr5FCpTbM0jtsz5/EUpP/h9zz4yqxduyjNW2Xn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVs0N+gd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92EE607350C;
	Mon, 21 Dec 2026 17:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVs0N+gd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1431F000DA;
	Mon, 21 Dec 2026 17:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875028;
	bh=eS20fybK0PDbnn7HOuSmiDfzTiGOBLjoi5vxIBiJUzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gVs0N+gdKJkYniJgDgdVlH+/xSwCDcTocP8z7t1/5rSkUuyZRuBNR5z9v1EGRXXta
	 xBeaY3rQl/GqfCqIPmt1Y/OAhLiXNdCoZa300XQzM5lkTLXmLL1yofz/ubpn/4DktC
	 9xvc/VnspcUvKA5/54lEV2l8/clV11dUWJ5K1V1bUjFm7drEbm6X/cGBAHUf9jhxTj
	 ZBW/mxxeVmEqNJbb7lGJn8QjWxq2rxx2R/FW2RA9HQeXvhLLen3P822e68r8y0EzMY
	 ejor8guNdchk58PHsyJLFzBT1IOWSNEBCiAQ+59gxkgDNJi3JWJ6+0uGHlYfUs2ztB
	 Adfk2nWLUeyEw==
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: route BT sub-reports by bt_id for dual-BT support
Date: Mon, 21 Dec 2026 12:05:15 -0500
Message-ID: <20261221171316.1184659-1000-sashal@kernel.org>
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

[ Upstream commit d5a10f34689c3d1439d02b70f7254249b126850c ]

RTL8922D supports dual BT (BT0 + BT1). The C2H report structs for
fcxbtscan_v8 and fcxbtdevinfo carry a bt_id field that indicates which
BT device sent the report; without routing the data always landed in
bt0, silently dropping BT1 information.

fcxbtscan_v8: the existing code used a local 'tbt' for the scan array
copy but then wrote scan_info_update to the outer 'bt' (always bt0).
Reassign 'bt' from bt_id so the update flag reaches the correct device.

fcxbtdevinfo_v8: no bt_id routing existed at all. In v8 the rsvd byte
carries bt_id; add a version check and redirect 'a2dp' to the selected
device's a2dp descriptor.

btver_v8 and btafh_v8 already route correctly and are untouched.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260916072238.62574-8-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d5a10f34689c` to the checked-out v7.3.6 tree.** A valid
report from BT1 can overwrite BT0’s A2DP device information and give the
wrong Bluetooth controller a higher coexistence link weight. I
reproduced both routing errors with the local driver functions. The
patch applied cleanly, the patched driver object compiled, and all seven
focused test cases passed.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: rtw89: coex`. The verb is `route`.
  The stated intent is to use the firmware report’s Bluetooth device ID
  when updating per-controller state.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ching-Te Ku
  <ku920601@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and `Link:
  https://patch.msgid.link/20260916072238.62574-8-pkshih@realtek.com`.
  There are no reporter, tester, reviewer, acknowledgment, `Fixes`, or
  stable trailers. [Original submission](https://patch.msgid.link/202609
  16072238.62574-8-pkshih@realtek.com)
- **1.3 Record:** The body identifies two distinct errors. The scan
  handler already copies BT1’s scan parameters into BT1, then sets BT0’s
  update flag. The device-info handler writes BT1’s device name, vendor
  ID, and flush time into BT0. The author identifies RTL8922D and report
  format v8, gives no affected kernel release, and reports no crash or
  measured audio failure.
- **1.4 Record:** Despite “for dual-BT support” in the subject, this is
  a correctness fix. The driver already has two controller records,
  requests these reports, and receives a controller ID. The defect is
  the destination of the writes.

## Phase 2 — Diff

- **2.1 Record:** One file, `drivers/net/wireless/realtek/rtw89/coex.c`,
  changes by **6 additions and 3 deletions**. Both hunks are in
  `_update_bt_report()`.
- **2.2 Record:** In the v8 scan case, the patch selects `bt` before
  copying the array. The existing `if (scan_update)` then sets the flag
  on the same controller. In the device-info case, the patch selects
  `a2dp_desc` from `pdev->rsvd` only when `fcxbtdevinfo == 8`. Both
  changes affect normal firmware report processing. [Scan
  handler](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:1584) · [Device-info
  handler](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:1647)
- **2.3 Record:** This is a wrong-destination logic bug. Both
  destinations are valid, embedded structures, so the symptom is
  silently incorrect controller state. The scan validity check and the
  device-field byte-order conversions are preserved.
- **2.4 Record:** The fix is surgical. The v8 device branch confines the
  new interpretation of the reserved byte to the format identified by
  the author. I specifically tested a v7 device report with a nonzero
  reserved byte. It continued to update BT0.

## Phase 3 — Git history

- **3.1 Record:** Blame on both the candidate’s parent and local `HEAD`
  attributes the v8 scan branch to `068daf7086fcc`. The shared flag
  assignment predates it in `262cc19ea902`. The device-info writes date
  to `e3ec7017f6a2`, but `5c071a06bbba` introduced the RTL8922D profile
  selecting device-info v8. Both v8 commits entered mainline in the v7.3
  cycle and are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes:` target. I followed the
  introducing commits identified by blame and firmware-table history.
  The original single-controller writes alone do not date the dual-
  controller bug.
- **3.3 Record:** Local history includes `ffb7d6a1c62fa`, which
  unblocked v8 report parsing, and `cf7f33eb04618`, which fixed other
  dual-Bluetooth parsing. Inspection of the current handler confirms
  both candidate defects survive those changes. The candidate was
  submitted as patch 7 of 15.
- **3.4 Record:** Ching-Te Ku is a regular contributor to this code and
  authored the original v8 sub-report handler. Ping-Ke Shih is the
  listed rtw89 maintainer and signed the candidate. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:23044)
- **3.5 Record:** The required v8 scan structure, device-info byte,
  `bt0`, `bt1`, firmware profiles, and RTL8922DE driver support all
  exist locally. The preceding six series patches do not modify
  `_update_bt_report()`. This patch applies, compiles, and corrects the
  tested behavior independently.

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to the September
  16, 2026 submission. `b4 dig -a` found v1 only. The archived thread
  has no direct reply to patch 7, no objection, and no request to change
  its routing logic. [Patch and thread](https://lore.kernel.org/linux-
  wireless/20260916072238.62574-8-pkshih@realtek.com/)
- **4.2 Record:** `b4 dig -w` identified Ping-Ke Shih, `linux-
  wireless@vger.kernel.org`, and Ching-Te Ku. The mail headers show Shih
  sent the patch to linux-wireless with Ku copied. The maintainer’s
  series reply records upstream acceptance. It supplies no independent
  hardware-test result. [Maintainer
  reply](https://lore.kernel.org/linux-wireless/4170fedf-
  ee05-496e-8b9a-f67fb367d33e@RTKEXHMBS05.realtek.com.tw/)
- **4.3 Record:** The commit link leads to the patch submission. A
  wireless-archive search for `scan_info_update` and `BT1` found the
  candidate and related development patches. I found no separate user
  report, affected-user count, or measured audio symptom. [Wireless
  archive search](https://lore-kernel.gnuweeb.org/linux-
  wireless/?q=%22scan_info_update%22+%22BT1%22)
- **4.4 Record:** The series covers several RTL8922DE coexistence
  changes. Patch 6 adds cycle-statistics report support. Patch 8
  separates Bluetooth profile fields in a host-to-firmware command.
  Neither supplies a field or function this fix needs. [Series cover
  letter](https://lore.kernel.org/linux-
  wireless/20260916072238.62574-1-pkshih@realtek.com/)
- **4.5 Record:** Stable-archive searches for the subject phrase and for
  `scan_info_update` with `BT1` returned no matches on the archive
  mirror. I found no stable-specific nomination or objection in the
  material reviewed. [Subject search](https://lore-
  kernel.gnuweeb.org/stable/?q=%22route+BT+sub-reports%22) · [Bug-term
  search](https://lore-
  kernel.gnuweeb.org/stable/?q=%22scan_info_update%22+%22BT1%22)

## Phase 5 — Code semantics

- **5.1 Record:** `_update_bt_report()` is the only modified function.
- **5.2 Record:** Its sole direct caller is `_chk_btc_report()`. After
  checking the expected payload length and copying the payload, it
  dispatches the Bluetooth report types to this handler. [Dispatch
  site](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:2643)
- **5.3 Record:** The affected branches copy scan entries, test their
  window and interval, or convert the three little-endian A2DP fields to
  CPU order. The fix adds only controller and descriptor selection. It
  introduces no allocation, lock, or hardware I/O.
- **5.4 Record:** The receive path is firmware C2H receive →
  `rtw89_fw_c2h_irqsafe()` → wiphy work → `rtw89_fw_c2h_cmd_handle()` →
  `rtw89_btc_c2h_handle()` → `btc_fw_event()` → `_parse_btc_report()` →
  `_chk_btc_report()` → `_update_bt_report()`. This is a normal device
  event. I found no direct unprivileged userspace entry point for
  submitting this report. [Firmware dispatch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:9119) · [Coexistence event
  handler](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:9798)
- **5.5 Record:** The local v8 version and adaptive-frequency-hopping
  handlers already select BT0 or BT1 from `bt_id`. I found no reader of
  `scan_info_update` in rtw89. The A2DP vendor ID has a functional
  consumer, however. `_update_bt_link_cnt()` adds 10 to the link weight
  for vendor `0x4c` in its A2DP branch. The bound link weight is an
  input to Bluetooth slot requests. The per-controller diagnostic output
  also displays the affected A2DP fields. [Weight
  calculation](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:7946) · [Slot
  request](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:6505) · [Diagnostic
  output](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:10053)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. Both erroneous assignments are present. The RTL8922D
  firmware profiles starting at `0.35.94.0` and `0.35.111.0` select v8
  for both report types. The driver also explicitly requests scan and
  A2DP device reports based on the state of either controller. [Firmware
  profiles](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:134) · [Report
  enablement](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:6619)
- **6.2 Record:** `git apply --check --verbose` succeeded on both hunks
  with a seven-line offset. I applied the exact diff to a temporary copy
  of the local file and built the full patched `coex.o` against this
  checkout. No backport edits were necessary.
- **6.3 Record:** Path-limited history found the original v8 support.
  Direct inspection and the two failing pre-patch cases confirm there is
  no equivalent correction in the local handler.

## Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** by scope. The change is confined to the
  Realtek rtw89 Wi-Fi/Bluetooth coexistence driver. The tree exposes
  RTL8922DE support through `CONFIG_RTW89_8922DE`. [Driver
  configuration](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/Kconfig:175)
- **7.2 Record:** The last 20 path-limited rtw89 commits show active
  work on RTL8922DE enablement, coexistence policy, firmware parsing,
  and driver fixes. The relevant hardware enablement commit,
  `86c3125c75d79`, is an ancestor of `HEAD`.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of supported dual-
  Bluetooth hardware running rtw89 with v8 reports. RTL8922D is the
  verified target. Its local chip definition enables `BTC_FEAT_DUAL_BT`.
  [RTL8922D capabilities](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3775) · [Feature
  definition](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.h:269)
- **8.2 Record:** A valid BT1 scan report exposes the misplaced flag. A
  BT1 device-info report exposes the A2DP overwrite. The result follows
  deterministically from the report ID. Hardware report frequency and
  the number of users encountering it are unverified.
- **8.3 Record:** **MEDIUM** severity. In a two-controller A2DP test, a
  BT1 report carrying vendor `0x4c` produced weights **BT0 50, BT1 40**
  before the patch and **BT0 40, BT1 50** afterward. This demonstrates
  incorrect coexistence policy input as well as incorrect device
  attribution. Audio degradation or a throughput change on hardware was
  not verified.
- **8.4 Record:** The benefit is concrete for affected devices, and
  regression risk is low. Tests covered both v8 controller IDs, a scan
  that should leave the update flag clear, and legacy scan and device
  reports. The remaining uncertainty is hardware behavior under radio
  traffic.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting is the locally enabled
  hardware support, two reproduced routing failures, a demonstrated
  link-weight consequence, a clean apply, and a successful build. The
  limitations are the narrow hardware population, lack of a demonstrated
  consumer for the scan flag, and lack of an on-device test. The A2DP
  result independently establishes functional impact.
- **9.2 Record:** Applying the requested checklist and the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8) gives the following results.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The selected controller owns
both writes. All seven focused cases passed after the fix. |
| Fixes a real bug affecting users | PASS | A BT1 device report
overwrites BT0 metadata used by driver policy and diagnostics. |
| Important issue | PASS | Medium-severity hardware correctness defect
with a demonstrated wrong-controller link weight. |
| Small and contained | PASS | Six additions and three deletions in one
function. |
| No new feature or API | PASS | Corrects the destination for existing
reports on supported hardware. |
| Applies to the local tree | PASS | Both hunks applied without edits
and the patched driver object compiled. |

- **9.3 Record:** No exception category is needed. This is an ordinary
  correctness fix in an existing driver.
- **9.4 Record:** Backport the candidate on its own to this checkout.
  The local A2DP behavior justifies the change independently of any
  assumed effect on audio quality.

## Verification

| Phase | Verification performed and result |
|---|---|
| 1 | Checked the Makefile, `git describe HEAD`, and `git rev-parse
HEAD`. Located the candidate by path-limited subject search on
`origin/master` and read its full message and trailers with Git. |
| 2 | Used `git show --numstat --patch` and read the complete parent
function. Verified the two hunks, exact line count, initial BT0 pointer,
scan validity guard, and device-field conversions. |
| 3 | Blamed both changed regions at local `HEAD` and the candidate
parent. Inspected the introducing commits, file history, author history,
maintainer entry, and six preceding series diffs. `git merge-base --is-
ancestor` placed the v8 prerequisites after v7.2 and in v7.3-rc1, v7.3,
and local `HEAD`. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately after the
installed b4 rejected combining those modes. Read the 17-message mbox,
including the cover letter and maintainer reply. Direct lore HTTP access
and some search interfaces failed. The retrieved mbox and working
archive-mirror searches supplied the thread and search results reported
above. |
| 5 | Semcode was unavailable. Searched local driver sources for
callers, C2H dispatch, atomic versus deferred handling, report
validation, sibling handlers, and every use of the affected fields.
Traced vendor ID through link weighting and bound weight into slot-
request calculation. |
| 6 | Compared the working driver source to `HEAD`, checked both
firmware profiles and report layouts, searched local history for
alternate fixes, and ran `git apply --check --verbose`. Built the
patched `coex.o` in a temporary directory. The working driver source was
not modified. |
| 7 | Read `MAINTAINERS`, Kconfig, the driver Makefile, chip
capabilities, and the last 20 rtw89 commits. Confirmed the RTL8922DE
enablement commit is local. |
| 8 | Compiled the actual local `_update_bt_report()` and
`_update_bt_link_cnt()` functions with the local driver headers before
and after applying the patch. Of seven synthetic-report cases, only
valid v8 BT1 scan and v8 BT1 device-info failed before patching. All
seven passed afterward, including v8 BT0 and v7 controls. |
| 9 | Read `Documentation/process/stable-kernel-rules.rst` and checked
the six criteria against the diff, history, build, and behavioral
results. **Unverified:** on-device firmware behavior, audible symptoms,
throughput impact, and field incidence. The host had no matching
RTL8922DE PCI device. |

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index d17c10d759ec5..b1834e7109e8b 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -1591,11 +1591,10 @@ static void _update_bt_report(struct rtw89_dev *rtwdev, u8 rpt_type, u8 *pfinfo)
 		} else if (ver->fcxbtscan == 8) {
 			struct rtw89_btc_fbtc_btscan_v8 *pscan_v8 =
 				(struct rtw89_btc_fbtc_btscan_v8 *)pfinfo;
-			struct rtw89_btc_bt_info *tbt =
-				pscan_v8->bt_id ? &btc->cx.bt1 : &btc->cx.bt0;
 
+			bt = pscan_v8->bt_id ? &btc->cx.bt1 : &btc->cx.bt0;
 			for (i = 0; i < CXSCAN_MAX; i++) {
-				tbt->scan_info_v2[i] = pscan_v8->para[i];
+				bt->scan_info_v2[i] = pscan_v8->para[i];
 				if ((pscan_v8->type & BIT(i)) &&
 				    pscan_v8->para[i].win == 0 &&
 				    pscan_v8->para[i].intvl == 0)
@@ -1653,6 +1652,10 @@ static void _update_bt_report(struct rtw89_dev *rtwdev, u8 rpt_type, u8 *pfinfo)
 		break;
 	case BTC_RPT_TYPE_BT_DEVICE:
 		pdev = (struct rtw89_btc_fbtc_btdevinfo *)pfinfo;
+		if (ver->fcxbtdevinfo == 8) {
+			bt = pdev->rsvd ? &btc->cx.bt1 : &btc->cx.bt0;
+			a2dp = &bt->link_info.a2dp_desc;
+		}
 		a2dp->device_name = le32_to_cpu(pdev->dev_name);
 		a2dp->vendor_id = le16_to_cpu(pdev->vendor_id);
 		a2dp->flush_time = le32_to_cpu(pdev->flush_time);
-- 
2.53.0

