Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875333;
	b=Ks3ly49lNPGE2f1l1MIYBKLSXjU0/X9TFYbq4y4gXhfhl4ZvhUtRivptn6+qBPBsmFFo
	 kTiaq88mgV6dXq/TyUHpMjh3Igks6v/wrkh4aZDYotjDDmI46VJB9JrQBeriF8fseDk/1
	 sBEompFlOWNInsOkkcjhPP9hla5LXmdW5JdbJdlnttePYgHlmqDml5tZOCReEf0k5bVEg
	 5mTZyccvqAofhClcE6WQ5q8CaLYuaTmHxy3wEkNh+jRlRPglPHP2iyNYRdGqRxBGguayB
	 9lYexEC3OT0QKDaK3ALzigkvDrF5gki3vcJ3uuyux3NHmAt285vTmtpPe6bsN9zpHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=rNpoGXrlVtRwDQv67NY6lQGWdtzs86Mh55NLu/F1zQ8=;
	b=bQUICSoXFYUxKm6C/zyT8Dojx/0vioioNCT9zfdwS9u1faWucKO4fIV083b+dHGl4ESX
	 X5oDGIvrBkXOLgtecugr2GNZ7L+z9Erf5wlnyuBJoBsXj4S3tykG4UxnmOSJCAiZjWYyb
	 WFsqOrRj7veVdywKSNJ1PpmiPt9r00Hi8snlPpg7M417RNFXcMBzgi6CKIRSD4kPfDbpX
	 dvIuXQcf0T/ZLXcL3XmiRu6Zh331tTs7gmv9SBkiEGaxN0YdxXE8QMF+6M8SzHAD6wqLL
	 IDa2e8cOddYJIA68TmjU7mgkCxzWbGE+LeazfY5soRz8HI/5TsRw09vTyufUq5ePZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZTV2joI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D2E606BA63;
	Mon, 21 Dec 2026 17:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZTV2joI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8DD1F000D9;
	Mon, 21 Dec 2026 17:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875333;
	bh=rNpoGXrlVtRwDQv67NY6lQGWdtzs86Mh55NLu/F1zQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KZTV2joIeesIE12f4QR55CnYRs/4kQq09IG92WZHb/l3d/Cu5+VFJv0lAKjUgdZx7
	 ohcgiaJ+WhdM0DQTRkLqoBs1vjes6urAbeFRzwxLXDMecZZaAsOja7rX+q01tuUHuD
	 BUS/i6WFPVYrM6VQg55s/dqnMQwu0t3/dlCYe0LxdnfisDhSpzCOBaoNOiB1ByPFjN
	 cmFSuXkAyWCTrrE5Z7b0OmdzroMjoB2uizaOPcPZGSwmmk/dzpF/pzUZyjDDaaKgoD
	 pMA3tlzMTBVWSWKQwr4kMOLEtGs0wUhi1fGY/CWp5bU6d+5UhptQC3XnSrD6WvoIqa
	 0kNFnREaTEeYw==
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: use the right switch-type enum on RTL8922D
Date: Mon, 21 Dec 2026 12:07:57 -0500
Message-ID: <20261221171316.1184659-1162-sashal@kernel.org>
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

[ Upstream commit 236478d51ffceba4ad0f580fc97ffc3308cbe02d ]

Two unrelated enumerations describe a BT antenna switch type. The one
the RTL8922D antenna configuration uses numbers the absent switch as
zero and the internal switch as one, while the older one numbers the
internal switch as zero. The shared 2-antenna case picked the internal
value from the older enumeration, so it stored zero and claimed no
switch at all.

A BT whose switch type says there is no switch is treated as not sharing
an antenna with the WL RF-path that the other RF-path shares with it,
which drops the cross-talk entry for that path. Store the value from the
enumeration this field is read with. The 1-antenna and 3-antenna cases
in the same function already do.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20261004034520.33695-13-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `236478d51ffce` to the checked-out v7.3.6 tree.** On shared
two-antenna RTL8922D hardware, this tree tells firmware that BT0 has no
antenna switch. I verified that the one-line fix changes exactly one
byte, from `0` to `1`, in both firmware initialization formats used by
this driver. The host-side cross-talk calculation cited in the commit is
absent from v7.3.6. The incorrect firmware command is an independent,
reproducible reason to take the fix.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: rtw89: coex`. The action is “use the right
switch-type enum” for RTL8922D. |
| 1.2 Tags | `Signed-off-by: Ching-Te Ku <ku920601@realtek.com>`;
`Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>`; `Link:
https://patch.msgid.link/20261004034520.33695-13-pkshih@realtek.com`.
These are all the trailers. |
| 1.3 Body | The author describes two enums that give “internal switch”
different values. The claimed consequence is a missing cross-talk entry
for the other Wi-Fi RF path. The message gives no affected kernel
version, field report, crash trace, or measured radio symptom. |
| 1.4 Hidden fix | This is a correctness fix. The replacement changes
the numeric value stored and transmitted by the driver. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/wireless/realtek/rtw89/rtw8922d.c`, one function,
`rtw8922d_btc_set_rfe()`, one insertion and one deletion. |
| 2.2 Before and after | In the shared arm of `case 2`/`default`,
`bt0_sw_type` changes from `BTC_SWITCH_INTERNAL` (`0`) to
`BTC_SWITCH_V1_INTERNAL` (`1`). The neighboring assignment still marks
Wi-Fi S1 as sharing with BT0. This is normal initialization. |
| 2.3 Mechanism | `bt0_sw_type` is a `u8`. The legacy enum gives
internal the value `0`. The enum used for this topology gives `0` to no
switch and `1` to internal. The original value therefore contradicts the
sharing information in the same configuration. |
| 2.4 Quality | The replacement agrees with the shared one- and three-
antenna branches. It changes no control flow, locking, structure layout,
or API. The `default` label also reaches the changed assignment when
sharing is set. |

Sources: [local assignment](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3258), [enum
definitions](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.h:146), [field
definition](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.h:2485).

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame identifies `49989a3fef378`, which renamed
the destination from `module` to `md` and preserved the value. The
earlier `f59f0767348ac` introduced both the shared-two-antenna
assignment and the new enum. It first appeared in the v7.3 development
cycle and is an ancestor of this checkout. |
| 3.2 `Fixes` target | The commit has no `Fixes` trailer. The
introducing change was identified from the diffs. |
| 3.3 Related history | `6f24d22a31af9` corrected the one- and three-
antenna BT0 assignments and the internal BT1 assignment. Its diff leaves
the shared-two-antenna BT0 assignment at zero. |
| 3.4 Author | The path-limited author history shows repeated rtw89
coexistence work by Ching-Te Ku, including the original antenna setup.
`MAINTAINERS` lists the second signer, Ping-Ke Shih, as the rtw89
maintainer. |
| 3.5 Dependencies | Series commit `235a6ff568c36` introduced
`_update_sdm_map()`, the host-side consumer behind the cross-talk
explanation. That commit is absent here. The enum, assignment, and
firmware consumers needed for the one-byte correction are all present. |

## Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by patch ID as
**12/15**. `b4 dig -a` returned v1. The retrieved thread includes the
maintainer’s reply accepting the series into `rtw-next`. I found no
patch-specific objection, test report, or stable nomination in that
thread. |
| 4.2 Recipients | `b4 dig -w` identified Ping-Ke Shih, `linux-
wireless@vger.kernel.org`, and Ching-Te Ku. The maintainer sent the
series. There is no separate `Reviewed-by` trailer. |
| 4.3 Bug report | The commit link leads to the patch submission. The
archive search found the series and its reply. I found no independent
hardware report or affected-user count. |
| 4.4 Series | Patch 5 adds the cross-talk calculation. Patch 12 fixes
the switch encoding. The local firmware command test exercised patch 12
on its own. |
| 4.5 Stable discussion | I found no stable-specific discussion. The
direct archive returned HTTP 403 and the two stable-list-filtered
searches returned HTTP 404. A definitive archive-wide negative remains
unverified. |

Sources: [original patch](https://patch.msgid.link/20261004034520.33695-
13-pkshih@realtek.com), [series cover
letter](https://lore.kernel.org/linux-
wireless/20261004034520.33695-1-pkshih@realtek.com/), [cross-talk patch]
(https://patch.msgid.link/20261004034520.33695-6-pkshih@realtek.com).

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `rtw8922d_btc_set_rfe()` is the only modified function.
|
| 5.2 Caller | RTL8922D registers it as `.btc_set_rfe`. The local call
site is `rtw89_btc_ntfy_init()`, which invokes the chip operation after
checking Wi-Fi initialization status. |
| 5.3 Callees and data flow | The function reads the eFuse antenna
configuration, sets BT0’s position and switch type, and populates the
sharing map. `_set_init_info()` then copies `btc->mdinfo` into the
initialization command state. The v10 and v11 encoders each copy
`bt0_sw_type` directly into the outgoing command. |
| 5.4 Reachability | The mac80211 `.start` callback calls
`rtw89_core_start()`, which calls `rtw89_btc_ntfy_init()`. Leaving
inactive power save can also call `rtw89_core_start()`. Ordinary device
startup reaches the assignment on matching hardware. |
| 5.5 Similar patterns | Shared one- and three-antenna RTL8922D
configurations and shared RTL8922A configurations use
`BTC_SWITCH_V1_INTERNAL`. I also checked the two legacy-enum comparisons
in `_get_reg_status()`. Its local callers request other status
selectors. |

Sources: [mac80211 start](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/mac80211.c:57), [coexistence
initialization](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8761), [module-state
copy](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8713), [v10
encoder](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:5976), [v11
encoder](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:6048).

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and bug | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The Makefile independently reports `7.3.6`. The
checked-out source matches `HEAD` and contains the incorrect assignment
at line 3261. |
| 6.2 Application | `git apply --check --verbose` succeeded with a
47-line offset. The exact patch applied to a temporary copy and the
patched `rtw8922d.o` compiled. No backport adjustment was needed. |
| 6.3 Other fixes | The sibling correction `6f24d22a31af9` is present.
The local source and before-patch test both confirm that the two-antenna
case still emits zero. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** This is Wi-
Fi/Bluetooth coexistence on Realtek RTL8922D. The checkout has PCI
device bindings and a `CONFIG_RTW89_8922DE` option for 8922DE/8922DE-VS
adapters. |
| 7.2 Activity | The last 20 rtw89 commits in this checkout include
coexistence, PCI, USB, and firmware fixes. The last change to the
affected source file was the sibling antenna correction. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the supported RTL8922D driver with a shared
BT0 switch on the two-antenna topology are affected. |
| 8.2 Trigger | Successful coexistence initialization reads the antenna
count and sharing flag from eFuse. On matching input, the wrong value is
deterministic. No timing window is involved. A direct unprivileged
trigger was not established. |
| 8.3 Failure and severity | **MEDIUM.** Both supported command formats
describe a physically shared BT0 switch as absent. I verified the
malformed payload. Packet loss, throughput degradation, and firmware
radio behavior on this kernel remain unmeasured. |
| 8.4 Trade-off | **Moderate benefit, very low regression risk.** Both
command formats gained exactly the intended byte change. Dedicated two-
antenna payloads were byte-identical before and after. All 32 tested
combinations of antenna-count encoding, sharing flag, and command format
matched expectations. |

## Phase 9 — Synthesis

**9.1 Record:** The case for backporting is the reproducible firmware
configuration error, the existing sibling fixes, the clean application,
and the passing byte-level tests. The limitations are the missing host-
side cross-talk consumer and the absence of a physical adapter test or
measured radio symptom. The firmware payload correction stands on its
own.

**9.2 Record:** Applying the stable criteria to this checkout gives the
following results. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Enum definitions, sibling
branches, successful compilation, and before/after payload tests agree.
|
| Fixes a real bug | PASS | Both local firmware encoders transmit `0`
for hardware described as internally switched. |
| Important issue | PASS | Incorrect antenna topology reaches firmware
during normal initialization of a supported adapter. Severity is
moderate. |
| Small and contained | PASS | One assignment in one driver function. |
| No new feature or API | PASS | Uses an existing enum value in an
existing command field. |
| Applies to this tree | PASS | Upstream diff applies without edits and
the patched object builds. |

**9.3 Record:** This is an ordinary hardware-configuration bug fix. It
requires no device-ID, quirk, build, or documentation exception.

**9.4 Record:** The firmware command is sufficient technical grounds to
backport this commit independently to v7.3.6.

## Verification

- **Phase 1.** Read the upstream commit with `git show` and compared its
  author, subject, body, full trailers, and link with the supplied
  candidate.
- **Phase 2.** Compared the supplied before/after blob IDs, inspected
  the one-line diff and its statistics, and read the local enums, field
  type, and complete antenna-count switch.
- **Phase 3.** Located the commit by blob identity in path-limited
  upstream history after the local subject searches returned no match.
  Ran line-limited blame, inspected the introducing and sibling diffs,
  checked release and `HEAD` ancestry, and read the file history, author
  history, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved
  cover letter, 15 patches, and maintainer reply. Some archive requests
  returned 503, but the matched thread was recovered. Direct web fetches
  and stable-list queries had the limitations recorded in 4.5.
- **Phase 5.** Used `git grep`, `rg`, and source inspection to trace the
  PCI binding, mac80211 start, power-save restart, chip callback, eFuse
  read, state copy, version dispatch, and both command encoders.
  Compared the upstream cross-talk condition with local code and checked
  the callers of the legacy comparisons.
- **Phase 6.** Checked `HEAD`, the Makefile, generated release string,
  target-file status, and path-limited history. Ran the clean-
  application check and built the patched translation unit with Kbuild
  in a temporary directory. The checkout source still matches `HEAD`.
- **Phase 7.** Read Kconfig, Makefile, PCI IDs, maintainer entry, and
  the last 20 subsystem commits.
- **Phase 8.** Ran the actual antenna-setup function before and after
  the patch, first on the ten defined antenna-count/sharing
  combinations. Then exercised both actual firmware payload encoders
  with mocked transport across all 32 encoded combinations and compared
  the full payloads. An initial harness-only macro redefinition was
  corrected before the passing run. None of the driver's three PCI IDs
  was present on the host, so hardware behavior remains unverified.
- **Phase 9.** Checked the local stable rules against the verified
  firmware defect, patch scope, application result, test coverage, and
  hardware-test limitation.

**YES**

 drivers/net/wireless/realtek/rtw89/rtw8922d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922d.c b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
index 8fbea0d2ceb6a..bf481f1d81ef7 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922d.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
@@ -3319,7 +3319,7 @@ static void rtw8922d_btc_set_rfe(struct rtw89_dev *rtwdev)
 		if (is_bt_share) { /* WL-S0 + (WL-S1 & BT0-S1) */
 			md->ant.type = BTC_ANT_SHARED;
 			md->bt0_pos = BTC_BT_BTG;
-			md->bt0_sw_type = BTC_SWITCH_INTERNAL;
+			md->bt0_sw_type = BTC_SWITCH_V1_INTERNAL;
 			dm->ant_xmap[BTC_RF_S1][BTC_BT_1ST] = 1;
 		} else { /* WL-S0 + BT0-S1 */
 			md->ant.type = BTC_ANT_DEDICATED;
-- 
2.53.0

