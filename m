Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873674;
	b=OUYBjhGHV53bjQzdzZLa+QL/vqmS9yacBmyHyzMwtY0byQTdhZoNG9H+R0O+/lRHtJTV
	 +yzglZ3Bmn6KIwuzMJT8lLQ7XTbVNo3F9+tFzvUg0x6QHFBpkRUynyl3dvH2ljQzWxWYQ
	 vIcTzB7vBmKDe1wE8v9VSU4XgUVcIdPbBnoLIwTLYL93NrKgIoZw471m6E/CjhIgd8IMm
	 aYyhXKB1mfLgnOB/KUKjR7QiMtB02jj3gs/xanq6oQFm9p6kyPBztQNQrkvz3uQCZs8cP
	 jCApCe2D4IW1wjPsOk1B0GH78UrnmiTLdGrjcM9+wcZatUoUkqkX1/ETAtRwMK33Wsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Vc5GczuijIBlBQlESD6OEPFBZ1V+RnPBEWIHvCANoDA=;
	b=YBD1mcuNa/EHlG7e6DkERai7l+Gl+JUwFdzjsovjaOGLuTvUAZMfM7Ob2fC6vk2V3Dr0
	 Y/WHcmD5jDLna59IajK1rTqbukKekuMeRaKTBmLL8p2nxmFXFrk+gQeY+4tgmFnyeH6c0
	 OnMOiuDbzA0wGIbtaFc7/s5u+C2w2XL+wUBSQDAr5gsMXCGRebehouxbnt70wRlQwiIMf
	 bx+BStIILj+DTf1FG1P2S/hQsEYxKkMz8oIaQcUiPnAI+8h4Z82QmtImMTNIA/iEOStt3
	 qqsJ4XhT3UturyTZk9qPKFATkUAYglIDoT2QMf+y21/1v3rGo6StK4Q/owHetIVJDaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTxQLV3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8C3607D6F7;
	Mon, 21 Dec 2026 17:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTxQLV3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9835A1F000E7;
	Mon, 21 Dec 2026 17:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873674;
	bh=Vc5GczuijIBlBQlESD6OEPFBZ1V+RnPBEWIHvCANoDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QTxQLV3QR9NCBjYdR2FP54bZD+b5iNu/Y/Z/SyDB+uZRIMMJNcgO8oxAh+z7PkYoe
	 X/9FEFVSNE7pnpzODZNwr9v/TBn152HclgpniKE+J7bCDfFP7ltwJxX56iHpJiCGH2
	 xIHG2lKyvukL/hN93StFj8dWc9haYI/YNvQ31iH4yLzbVIvqasp1KxQmLNM2aXhJXe
	 jiV23IJJB1NYhegPwbfJ8z5XGAsPi4s1h2N7cWFcPpTE7SSIDOFajG1qRaXZ4T6dQh
	 RYLCyfRGI+hXGpgG6vdJQTrjqhaF0er6Ubc5xh2e0vcZujX9OIKEDLhfNGqtYeDmdH
	 e9Q/No1mnnwIQ==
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: detect BT HID activity from scoreboard
Date: Mon, 21 Dec 2026 11:52:54 -0500
Message-ID: <20261221171316.1184659-259-sashal@kernel.org>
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

[ Upstream commit 98ded88f18c0012d213351e01c4fc83aebb59be6 ]

The BT scoreboard reports HID activity on a dedicated bit, but the
driver only mirrored the A2DP, PAN and HFP activity bits into the BT
link info. HID was therefore never marked present, so coexistence
decisions that depend on an active HID device treated it as absent.

Read the HID activity bit alongside the other profile bits so that an
active HID link is reflected in the BT link state.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260916072238.62574-13-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `98ded88f18c0` to the checked-out **Linux
v7.3.6** tree (`1a0388846138e`). When a Bluetooth scoreboard update is
the only indication that HID became active, this driver can select the
idle coexistence policy for an active HID link. The two-line patch
applies cleanly and corrects that decision. A local test also confirmed
the reverse transition: clearing the HID bit restores the idle policy.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: rtw89: coex`. The verb is “detect.” The
intent is to recognize Bluetooth HID activity reported by the
scoreboard. |
| 1.2 Tags | `Signed-off-by: Ching-Te Ku <ku920601@realtek.com>` and
`Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>`. The only other
trailer is the `Link:` to the [original submission](https://patch.msgid.
link/20260916072238.62574-13-pkshih@realtek.com). |
| 1.3 Body | The author identifies a missing profile bit in scoreboard
decoding. The claim that HID was “never marked present” applies
specifically to that path. The local Bluetooth-info message handler
independently sets `hid->exist` from `btinfo.lb2.hid`. The message gives
no affected release, trace, or observed peripheral symptom. [Bluetooth-
info parser](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:9068) |
| 1.4 Hidden fix | This corrects an existing policy input. The tree
already implements HID-specific coexistence actions and already consumes
the field this patch updates. [Policy selection](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:6744) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/wireless/realtek/rtw89/coex.c`,
with **2 additions and 0 deletions**. The two hunks touch `enum
btc_b2w_scoreboard` and `_update_bt_scbd()`. |
| 2.2 Before and after | The first hunk names bit 23 `BTC_BSCB_HID_ACT`.
The second assigns its Boolean value to `bt_2g->hid_desc.exist`
alongside A2DP, PAN, and HFP. Previously, a scoreboard refresh preserved
whatever HID value was there before. [Local decode
site](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:7884) |
| 2.3 Mechanism | This is a stale-state bug in the normal update path.
It works in both directions: the driver can miss HID activation or
retain HID after the scoreboard reports inactivity. |
| 2.4 Quality | The assignment follows the three neighboring decoders.
It adds no allocation, lock, I/O, or interface change. The material risk
is that a stale scoreboard with bit 23 clear can overwrite HID state
previously learned from Bluetooth-info. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `04e91bb237a43` added PAN and HFP alongside A2DP.
`36f90091ee57d` established the current per-radio assignments. Both
first appeared in the v7.3 development cycle and are ancestors of this
checkout. That dates the current code layout. The first firmware release
to report HID in bit 23 is unverified. |
| 3.2 Fixes target | There is no `Fixes:` trailer. Blame and the
introducing diffs establish the history of the neighboring assignments.
|
| 3.3 Related changes | Local history includes `cf7f33eb04618` for
Bluetooth-info parsing and `dd7e70e76bf63` for profile-based low-power
control. Neither decodes scoreboard HID. The candidate was submitted as
patch 12/15. |
| 3.4 Author | Ching-Te Ku regularly contributed to this code, including
both changes above. `MAINTAINERS` names the second signatory, Ping-Ke
Shih, as the rtw89 maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:23045) |
| 3.5 Dependencies | The local tree supplies every field and function
the patch needs. A later upstream change, `d6c34b67ad5c1`, repairs
scoreboard acquisition on non-firmware-event paths. That change is
absent locally. It matters for the stale-cache risk, but the HID decode
works independently on an incoming scoreboard event. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found one revision, v1. The retrieved thread contains the maintainer’s
series-application reply. It contains no patch-specific objection, test
report, or stable nomination. [Original
patch](https://lore.kernel.org/linux-
wireless/20260916072238.62574-13-pkshih@realtek.com/) |
| 4.2 Participants | Ping-Ke Shih submitted the patch to `linux-
wireless@vger.kernel.org`, copying Ching-Te Ku. The maintainer’s sign-
off and reply establish involvement. The patch carries no separate
`Reviewed-by:` or `Tested-by:` trailer. |
| 4.3 Bug report | The linked message is the patch itself. Archive
searches located the patch and series discussion. A separate user
report, affected-user count, or measurement of HID disruption remains
unverified. |
| 4.4 Series | The cover letter identifies RTL8922DE coexistence as the
series focus. Patch 11 changes per-band Hi-LNA handling and patch 13
checks firmware statistics. The HID patch applies and builds
independently of both. [Series cover
letter](https://lore.kernel.org/linux-
wireless/20260916072238.62574-1-pkshih@realtek.com/) |
| 4.5 Stable discussion | Stable-archive searches for the exact subject,
`BTC_BSCB_HID_ACT`, and the HID-scoreboard description returned no
matches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `_update_bt_scbd()` is the sole modified
function. It updates the selected Bluetooth radio’s 2.4 GHz link
information. [Function body](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:7808) |
| 5.2 Callers | There are three direct callers. `rtw89_btc_c2h_handle()`
handles a Bluetooth scoreboard event, `btc_fw_event()` reconciles
firmware report readback, and `_run_coex()` refreshes cached state
during initialization or radio-state changes. [Event
handler](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:9809) · [Report
readback](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:3599) · [Initialization
and radio state](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8476) |
| 5.3 Callees | The function can call `_reset_btc_var()` when Bluetooth
re-enables and calls `_update_bt_ctrl_lps()` after decoding. The latter
checks A2DP, HFP, and PAN. The verified HID effect is in coexistence
policy selection. [Low-power control](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:7779) |
| 5.4 Reachability | Firmware work dispatches the scoreboard event to
`rtw89_btc_c2h_handle()`, which decodes it and calls `_run_coex()`. In
the 2.4 GHz station path, `_action_by_bt()` can dispatch an HID-only
profile to `_action_bt_hid()` and an empty profile to
`_action_bt_idle()`. Those actions program coexistence policy. This is
an ordinary device-event path. [Firmware dispatch](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:9144) · [Station
dispatch](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8604) · [HID
action](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:5846) |
| 5.5 Sibling patterns | The scoreboard uses the same Boolean assignment
for the three neighboring profiles. The separate Bluetooth-info parser
updates all four, including HID. This explains why the fault depends on
which report supplies the latest state. |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, and the
Makefile reports `7.3.6`. The local scoreboard block updates A2DP, PAN,
and HFP and omits HID. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted both hunks. The second moved by 71 lines with intact
context. Both the original and patched `coex.c` compiled as kernel
objects against the local v7.3.6 build headers. |
| 6.3 Equivalent fix | Inspection of the decoder and path-limited
history found no equivalent scoreboard assignment. Bluetooth-info can
supply HID state separately, but it cannot correct the decision made on
a scoreboard-only transition. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** This is Realtek Wi-
Fi/Bluetooth radio coexistence. The local tree includes RTL8922DE
support, the hardware named in the series. [Driver
Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/Kconfig:175) |
| 7.2 Activity | The latest 20 local rtw89 commits show active
maintenance, including coexistence, firmware parsing, USB, and Kconfig
fixes. The recent local `coex.c` GPIO-MUX fix touches a different part
of the file. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of scoreboard-capable rtw89 hardware whose
Bluetooth firmware reports HID activity in bit 23. The RTL8922D chip
data enables scoreboard support. [Chip data](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3777) |
| 8.2 Trigger | A scoreboard reports a different HID state from the
cached one, and coexistence policy consults the profile before a
separate Bluetooth-info update corrects it. The event comes from
firmware. Field frequency and direct unprivileged control were not
established. |
| 8.3 Severity | **MEDIUM, functional.** A focused test reproduced idle
policy for an HID-only report, plain A2DP policy for an A2DP-plus-HID
report, and retained HID policy after HID cleared. The patch corrected
all three. Physical input loss or latency was not measured. |
| 8.4 Balance | **Moderate benefit, low risk.** The change corrects a
reproducible policy error in two lines. The main caveat is the local use
of cached scoreboard data on radio-state changes. Firmware coverage and
hardware behavior on that path remain unverified. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** the local omission, reachable policy consumer,
reproduced wrong actions, clean application, and successful compilation.
**Against:** a clear bit can replace an earlier Bluetooth-info value
even when the cached scoreboard is stale. **Unresolved:** firmware
coverage, event frequency, and end-user symptom severity. |
| 9.2 Stable rules | **1. Correct and tested — PASS** for the decode and
policy dispatch in a focused software test. **2. Real bug — PASS**
because valid scoreboard data produces the wrong driver action. **3.
Important issue — PASS** as a functional hardware-policy error of medium
severity. **4. Small and contained — PASS**, two additions in one file.
**5. No new feature or API — PASS**, existing HID state and policy. **6.
Applies locally — PASS**, clean application and object build. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| 9.3 Exception | No exception is needed. This is a correction to an
existing driver’s interpretation of hardware state. |
| 9.4 Decision basis | The demonstrated benefit is correct coexistence
policy selection on a valid scoreboard event. That is sufficient to
backport the patch to this tree without assuming a crash, a security
impact, or a particular peripheral symptom. |

### Verification

- **Phase 1.** Located the commit by its message ID in path-limited
  upstream history. `git show` confirmed the author, subject, body, and
  three trailers.
- **Phase 2.** `git diff-tree`, blob comparison, and `--numstat`
  confirmed the supplied preimage and postimage, both hunks, and the
  `+2/−0` scope.
- **Phase 3.** Blamed the enum, profile assignments, Bluetooth-info
  writer, and HID policy reader. Inspected the introducing commits, file
  history, author history, and `MAINTAINERS`. Release-tag ancestry
  checks dated the current layout to v7.3. `git show` and ancestry
  checks confirmed the later non-event scoreboard fix is absent from
  `HEAD`.
- **Phase 4.** Ran `b4 dig` in its default, revision, recipient, and
  mbox modes. Read the cover letter, patch, and series reply. Direct web
  and HTML archive fetches failed, including with HTTP 403. The mbox was
  retrieved successfully, and public-inbox searches returned the
  wireless series and no matching stable discussion.
- **Phase 5.** Used `git grep` and source inspection to trace all three
  direct callers, firmware dispatch, the separate HID writer, and the
  policy branches. Semcode was unavailable.
- **Phase 6.** Verified the tag, Makefile version, and local decoder.
  Ran `git apply --check --verbose`, applied the patch to a temporary
  copy, and built the original and patched `coex.o`. The checkout’s
  `.config` disables rtw89, so these were explicit object builds.
- **Phase 7.** Checked the driver Kconfig, RTL8922D scoreboard
  capability, and the latest 20 path-limited subsystem commits.
- **Phase 8.** Compiled and ran the actual profile assignments and
  `_action_by_bt()` dispatch in a host test with stubbed hardware
  actions. It exercised all 16 combinations of HID, A2DP, PAN, and HFP
  with both prior HID values. **Stale HID results fell from 16/32 to
  0/32.** The three sibling profiles decoded correctly in both versions.
  These counts describe test cases, not field incidence.
- **Phase 9.** Compared the results with the checked-out stable rules.
  On-device behavior, firmware-by-firmware bit support, and peripheral
  latency remain unverified.

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index 5ef548339d2ad..8962b46dfe91b 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -517,6 +517,7 @@ enum btc_b2w_scoreboard {
 	BTC_BSCB_BT_CONNECT_56G = BIT(17),
 	BTC_BSCB_BT_LNAB0_56G = BIT(18),
 	BTC_BSCB_BT_LNAB1_56G = BIT(19),
+	BTC_BSCB_HID_ACT = BIT(23),
 	BTC_BSCB_BT_15DOT4 = BIT(24),
 	BTC_BSCB_BT_PROTECT = BIT(27),
 	BTC_BSCB_PAN_ACT = BIT(28),
@@ -7897,6 +7898,7 @@ static void _update_bt_scbd(struct rtw89_dev *rtwdev, u8 bid)
 		bt_2g->a2dp_desc.exist = !!(val & BTC_BSCB_A2DP_ACT);
 		bt_2g->pan_desc.exist = !!(val & BTC_BSCB_PAN_ACT);
 		bt_2g->hfp_desc.exist = !!(val & BTC_BSCB_HFP_ACT);
+		bt_2g->hid_desc.exist = !!(val & BTC_BSCB_HID_ACT);
 
 		bt->lna_constrain = 4 + !!(val & BTC_BSCB_BT_LNAB0) +
 				    !!(val & BTC_BSCB_BT_LNAB1) * 2;
-- 
2.53.0

