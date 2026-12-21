Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873757;
	b=Wm6qCSeSlImWqnqh873aAB7ivKEEGTykR+OYrgz5nMATK0wR4BrF4HhNhYTTMjYAyVxO
	 XgLJNMuNYDnXE2Sv0rMqcnCyJMaCYV/q2F6JC1/J/QkdIG9HOGbzOkU0MC0kJNQLtU1bx
	 h+iVFsv/kGdlgSGhcYi1DbD5l02TN7MPkVP9thiYWoxPClu9FVEFK3sGZB8klgfW5z6zF
	 AhzKQLbh92pEZrxBVi5pIC2LVvIwFvoBbPZHmxuYvyYoRcNImf1dg4OJ9l1Mea3bDFtWt
	 x7LwUwLgR2ZtBK3IlldC7xOxm/Wr2G5gGP8ouk94NLQK5MM+HGzi9iAZbCwwnpL1idg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/0gbuyYZ/bKbtAvm2FFcn4NK40lDqcY6ulnh/GDg8+k=;
	b=ruQHNuoPJKdYPWb4cuTgghxQfiw48E6cFbj0hWTLQVko8NCsAK2znh5yecdRChnn3Ii0
	 RqkcjXKvcs7EAJno9PYGe1zzgWRhqYpVueN1lMT//2DHIBWEWJWrT08XoaPPsnWEqdGw2
	 VfFXDlt2ekwf6oNEShEyeWh26BXUdriotvjHjScrb2mIftHuUf8I7eDzGN2pIY41CZ8VF
	 RzTE9thBuY/SKu1gO8CeZk890VdMenvlKhsQtK7u3Ftb4nQzzxaxtX0ZxDgMHRHSAw1Ec
	 6QPWI47XJMgUHEZs4OdsuDOOQS5/YCVpRjIedPJGJZ72aqDiwqFm7PcE9n4t+Brz5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfZ58pBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C940606B87C;
	Mon, 21 Dec 2026 17:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfZ58pBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3DD71F000DA;
	Mon, 21 Dec 2026 17:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873757;
	bh=/0gbuyYZ/bKbtAvm2FFcn4NK40lDqcY6ulnh/GDg8+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfZ58pBa5R5C/tZVEGbI3kzWuRF2YNxdt/kZxg6qXNiU3H11kjyBwH9MmOTAaQIFx
	 QRDUxXPd7zENpDJY3x9takucKEZjKSTsqBo6ZRWTbkRjAyp7YbOrbJW+Q+AUDpj1Tp
	 s7OXWlQIpEwbfX7DVWrsLLaHehauLRwzy6YlT5e7cnA6PF7rULDDo7tuZyY2CWusmX
	 xq2IpAPOkRxeD1RY959/fETcNswAsacCHFgEVSzfHPLTj2ZjtSLJ38f8FZnDMl+oCj
	 IsxJmhYP0WmUctVwueOapGrHmED1nsV0dbtx65KqNtFO8kb1khM4mbsCpfHsIvsYTp
	 A4f33AUDG0TRg==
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: set rf_combination in _update_wl_mlo_info()
Date: Mon, 21 Dec 2026 11:53:40 -0500
Message-ID: <20261221171316.1184659-305-sashal@kernel.org>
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

[ Upstream commit 57dc6b251419a9bb57e4ef2a622bf8818fe22c4e ]

_update_wl_mlo_info() derives path_rf_band, link_mode, dbcc_en and
other per-RF-path fields from the current MLO link_status, but never
wrote mlo_info->rf_combination in any of the three link_status cases.
The field stayed at its zero-initialized value, which aliases
BTC_MLO_RF_2_PLUS_0.

_set_bind_info() and _set_coex_binding() both branch on
rf_combination to decide how to bind WL RF-paths to BT devices for
1+1, 2+2, 2+0 and 0+2 MLO combinations. With the field always zero,
those branches silently treated every MLO combination as 2+0,
producing an incorrect WL/BT binding whenever the real combination
was 1+1, 2+2 or 0+2.

Set rf_combination to the matching BTC_MLO_RF_* value in each of the
2+0, 0+2 and 1+1/2+2 branches so the binding logic sees the actual
RF combination.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20261004034520.33695-16-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `57dc6b251419` to the checked-out v7.3.6 tree with one
context adjustment.** On RTL8922D, the local driver can select 0+2 or
1+1 while its Bluetooth coexistence code still interprets the RF paths
as 2+0. In a focused test where Bluetooth overlapped Wi-Fi on hardware
band 1, the original code selected hardware band 0. The adapted fix
selected band 1. It builds against this checkout and applies without the
rest of the upstream series. [Verified v7.3.6 backport
patch](/tmp/rtw89-rf-review.l1TFm6K7/backport.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `wifi: rtw89: coex`. The verb is **set**. The intent
is to record the active RF combination when updating Wi-Fi multi-link
operation (MLO) state. |
| 1.2 | The complete trailers are `Signed-off-by: Ching-Te Ku
<ku920601@realtek.com>`, `Signed-off-by: Ping-Ke Shih
<pkshih@realtek.com>`, and the [Link trailer](https://patch.msgid.link/2
0261004034520.33695-16-pkshih@realtek.com). There are no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
trailers. |
| 1.3 | The author describes a silent binding error. The driver updates
the link status and per-path bands but leaves `rf_combination` at zero,
the valid encoding for 2+0. The message gives no affected release, crash
trace, or measured radio symptom. |
| 1.4 | This is a correctness fix despite the neutral subject. Two
existing binding routines make decisions from the omitted field. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/net/wireless/realtek/rtw89/coex.c`. Seven
insertions, zero deletions, three hunks, all in `_update_wl_mlo_info()`.
|
| 2.2 | The first hunk records 2+0 for the MAC 0 cases and the default.
The second records 0+2 for the MAC 1 cases. The third records 2+2 for
`MLO_2_PLUS_2_2RF` and 1+1 for both 1+1 cases and `DBCC_LEGACY`. All
three run during ordinary link-state updates. |
| 2.3 | The bug is an omitted state update. `_reset_btc_var()` clears
the coexistence state. Without a subsequent write, the binding routines
map both RF paths to hardware band 0. On a 0+2 configuration both belong
to band 1. On a split configuration the paths belong to different bands.
[Reset](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:1134) · [Binding
logic](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8341) |
| 2.4 | The assignments match the existing switch and enum. Explicitly
writing 2+0 also restores the correct value after a mode transition. The
change adds no allocation, locking, interface, or structure-layout
change. Regression risk is low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the switch and field to `ccd57356f311`, first
present in v6.17. The binding decisions that make the omission
consequential came from `564dd7a95047`, first present in v7.3. Both are
ancestors of this checkout. |
| 3.2 | There is no `Fixes` target. The introduction points above were
established independently from blame, commit contents, and release
ancestry. |
| 3.3 | Local file history includes `af7f59e8e876`, which updated per-
path role information, and subsequent Bluetooth binding-weight fixes.
Upstream posted this candidate as patch 15/15. Its assignments use
fields and constants already in v7.3.6. |
| 3.4 | Ching-Te Ku authored both the original MLO switch and the
binding consumers, as well as recent coexistence fixes. Ping-Ke Shih,
the second signatory and committer, is the listed rtw89 maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:23044) |
| 3.5 | Upstream commit `6e8e123df1d8` added the `dbcc_en = 1` line used
as context by hunk 3. The RF assignments do not read `dbcc_en`. Placing
them before the local dual-band branch’s `break` is sufficient. The
earlier series conversion to per-band arrays is also unnecessary. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. `-a` found one revision,
v1. The 17-message thread contains the cover letter, 15 patches, and a
maintainer reply confirming application to `rtw-next`. It contains no
patch-specific objection, test report, or stable nomination.
[Patch](https://lore.kernel.org/linux-
wireless/20261004034520.33695-16-pkshih@realtek.com/) · [Maintainer
reply](https://lore.kernel.org/linux-wireless/fa5509bf-e2f6-4480-a42b-
72245c30c324@RTKEXHMBS06.realtek.com.tw/) |
| 4.2 | `b4 dig -w` and the message headers identify Ping-Ke Shih as
sender, `linux-wireless@vger.kernel.org` as recipient, and Ching-Te Ku
on copy. The thread records maintainer acceptance. |
| 4.3 | The `Link` points to the patch itself. Searching the binding-
error description returned the submission thread. No independent bug
report, affected-user count, or hardware measurement was verified. |
| 4.4 | The broader series updates coexistence for newer firmware and
dual Bluetooth. Patch 15 corrects state already consumed locally. The
standalone build and binding tests below used none of the other 14
patches. [Series cover letter](https://lore.kernel.org/linux-
wireless/20261004034520.33695-1-pkshih@realtek.com/) |
| 4.5 | Targeted stable-list searches returned no matches in the
accessible index. Direct archive access was restricted and broader
queries timed out, so stable-list coverage is incomplete. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `_update_wl_mlo_info()` is the sole modified function. |
| 5.2 | Its sole direct caller is `_update_wl_info()`, gated by
`BTC_FEAT_MLO_SUPPORT`. `_ntfy_role_info()` invokes it on a role
refresh, including station connection completion. [Feature
gate](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:7693) · [Role
refresh](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:9221) |
| 5.3 | The function queries both channel contexts with
`rtw89_query_mr_chanctx_info()`, reads `rtwdev->mlo_dbcc_mode`, and
calls `_update_wl_link_mode()`. All four RF-combination assignments
derive from that same mode. [Local producer](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:7251) |
| 5.4 | The verified path starts at mac80211’s `BSS_CHANGED_ASSOC`
callback, goes through station association and
`rtw89_core_sta_link_assoc()`, then reaches the coexistence role
notification. After refreshing state, the notification calls
`_run_coex()`, which calls `_set_coex_binding()`. That function computes
the overlap maps and calls `_set_bind_info()` for both time- and
frequency-division binding. [Association callback](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/mac80211.c:709) · [Connection
notification](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:5957) · [Binding
calls](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8354) |
| 5.5 | Both consumers have a separate `RTW89_MR_WTYPE_MLD2L1R_NONMLD`
branch for firmware-driven switching. That branch uses the active
hardware-band map. The demonstrated failure is in the ordinary
`rf_combination` branch. [First consumer](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8163) · [Second
consumer](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8333) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `HEAD` is exactly `v7.3.6`, commit `1a0388846138`. The local
switch has all affected cases, the coexistence state is zeroed, and a
driver-wide search found no writer to the live
`wl.mlo_info.rf_combination` field. [Local switch](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:7336) · [Enum
values](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.h:311) |
| 6.2 | `git apply --check --verbose` accepted upstream hunks 1 and 2
and rejected hunk 3 at the absent `dbcc_en` context. The adapted seven-
line patch passed `git apply --check`, and the complete adapted `coex.c`
compiled to `coex.o` against this checkout. |
| 6.3 | Path-limited history and inspection of the live producer found
no equivalent local fix. The working-tree driver source matches `HEAD`.
|

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | Realtek rtw89 Wi-Fi/Bluetooth coexistence. **PERIPHERAL** in
scope, with a direct effect on binding policy for affected adapters. |
| 7.2 | The last 20 local rtw89 commits show active development,
including RTL8922DE enablement, coexistence updates, Bluetooth link-
weight corrections, and driver fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The verified population is RTL8922D hardware served by
`CONFIG_RTW89_8922DE`, including RTL8922DE/DE-VS. Its `para_ver` is
`0x3ff`, which enables the required bit 4. [Chip
configuration](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3775) ·
[Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/Kconfig:175) |
| 8.2 | The local channel selector explicitly produces 0+2 for hardware
band 1 alone and 1+1 for both bands. A normal association can therefore
reach the faulty logic. A binding difference requires a relevant radio
overlap. Trigger frequency and an independent unprivileged trigger were
not established. The direct `NL80211_CMD_CONNECT` operation is
permission-gated. [Mode selector](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/chan.c:478) · [Connect
permissions](/home/sasha/linux-cve/net/wireless/nl80211.c:20115) |
| 8.3 | **MEDIUM severity.** With mocked 2.4 GHz Bluetooth overlap on
hardware band 1, the original code produced Wi-Fi hardware-band mask `1`
(band 0). The adapted code produced mask `2` (band 1) and the expected
Bluetooth binding. This establishes a functional coexistence error.
Over-the-air throughput, audio quality, and disconnect rates were not
measured. |
| 8.4 | **Moderate, hardware-specific benefit and low regression risk.**
The change corrects reachable binding decisions using an existing field.
A focused test of the actual producer and both binding consumers passed
**12/36** checks before the fix and **36/36** after it. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reachable 0+2 and
1+1 modes, the demonstrated wrong-band decision, the passing adapted
build, and the corrected binding results. The costs are a small context
adjustment and the limited hardware scope. Remaining uncertainties are
field incidence, over-the-air effects, and hardware reachability of 2+2
in this checkout. The recommendation rests on the verified 0+2 and 1+1
paths.

**9.2 Record:** Applying the [local stable-kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) gives the following results.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Mapping matches the existing
cases. The adapted driver object compiled and all 36 focused checks
passed with mocked channel state. |
| Fixes a real bug affecting users | PASS | The station-association path
can compute the wrong hardware-band binding on a supported adapter. |
| Important issue | PASS | A reachable configuration misses the actual
Wi-Fi/Bluetooth overlap and selects the wrong coexistence binding. |
| Small and contained | PASS | Seven insertions in one function. |
| No new feature or API | PASS | Populates an existing field for
existing consumers. |
| Can apply to this tree | PASS | The context-adjusted backport passed
the apply check and build. |

**9.3 Record:** Ordinary driver logic fix. No device-ID, quirk, DT,
build, or documentation exception is needed.

**9.4 Record:** Backport the seven assignments and control-flow lines
with the verified hunk-3 adjustment.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show` confirmed the author, body, trailers, and commit identity. |
| 2 | `git show --numstat --patch` confirmed `+7/−0` and three hunks.
Read the producer, reset, enum, and both consumers to check the mapping.
|
| 3 | Ran targeted `git blame`, inspected the introducing and context
commits, checked release boundaries with `git merge-base --is-ancestor`,
and read file- and author-limited history plus `MAINTAINERS`. These
established provenance, contributor roles, and the missing context line.
|
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read the
17-message mailbox and searched lore by subject, failure description,
and stable list ID. Browser access failed and direct requests returned
HTTP 403. The `b4` mailbox supplied the original discussion. Targeted
stable-index queries returned no matches and broader checks timed out. |
| 5 | Used source searches and function-body reads to trace association,
role refresh, capability gating, mode selection, coexistence execution,
and both binding consumers. Checked the firmware-driven special case
separately. |
| 6 | `git describe --exact-match HEAD`, the Makefile, and `git rev-
parse HEAD` agreed on the target. Checked original and adapted patches,
compiled the complete adapted driver object in a temporary directory,
and verified the checkout’s driver source remained unchanged. |
| 7 | Read the rtw89 maintainer entry, Kconfig, Makefile, chip
configuration, and last 20 path-limited subsystem commits. |
| 8 | Executed the local update and binding functions before and after
adaptation with mocked channel data. The matrix covered eight named
switch cases plus the default, both hardware-band arguments, and both
binding mechanisms. An initial harness build omitted a file-local link-
mode enum. Including the checkout’s enum resolved it. The original
passed 12/36 checks and the adaptation passed 36/36. |
| 9 | Compared the verified behavior, patch size, upstream provenance,
applicability, and test results with the checked-out stable rules.
Hardware testing, field impact, and exhaustive stable-list coverage
remain unverified. |

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index 28c02be94df90..dea43769e0e44 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -7358,6 +7358,7 @@ static void _update_wl_mlo_info(struct rtw89_dev *rtwdev, u8 hw_band)
 		rf_band = wl->rf_band_map[RTW89_PHY_0];
 		mlo_info->path_rf_band[BTC_RF_S0] = rf_band;
 		mlo_info->path_rf_band[BTC_RF_S1] = rf_band;
+		mlo_info->rf_combination = BTC_MLO_RF_2_PLUS_0;
 		break;
 	case MLO_0_PLUS_2_1RF: /* 0+2 */
 	case MLO_0_PLUS_2_2RF:
@@ -7370,6 +7371,7 @@ static void _update_wl_mlo_info(struct rtw89_dev *rtwdev, u8 hw_band)
 		rf_band = wl->rf_band_map[RTW89_PHY_1];
 		mlo_info->path_rf_band[BTC_RF_S0] = rf_band;
 		mlo_info->path_rf_band[BTC_RF_S1] = rf_band;
+		mlo_info->rf_combination = BTC_MLO_RF_0_PLUS_2;
 		break;
 	case MLO_1_PLUS_1_1RF: /* 1+1 */
 	case MLO_1_PLUS_1_2RF: /* 1+1 */
@@ -7406,6 +7408,11 @@ static void _update_wl_mlo_info(struct rtw89_dev *rtwdev, u8 hw_band)
 		}
 
 		wl_rinfo->dbcc_en = 1; /* two HW-band both active */
+
+		if (mlo_info->link_status == MLO_2_PLUS_2_2RF)
+			mlo_info->rf_combination = BTC_MLO_RF_2_PLUS_2;
+		else
+			mlo_info->rf_combination = BTC_MLO_RF_1_PLUS_1;
 		break;
 	}
 
-- 
2.53.0

