Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874546;
	b=WK+mKBDcCaxPF82nW7yyRHi3hf8QCr0KnnLtuAqIWzlnIci5AsRjJK1dqUKScyY42Xqe
	 SzgmN1D3SJBmphZA5wr4Ne3QrEONlID6cjJFIVPEpknbUlcwqY8BxLvKZK+/I57LsRkMz
	 VVkR8lQ0mQ72xYIzCYkA8JTPPdxU1HxpV+uzskKDnVxgzli9dunuZ4OO+z96mGK0J31W9
	 N78Q4RblYDI6ovzR5mNdNoIRUwIY7zEAzryAF3CqCpCNeHX7vr0vtNex+k/E9xjWqm4bz
	 s/FMZWmdI3B5MKRakrKwY7NcTLuyyuIisPBP/Q+m0WuvZd1H87+2XM74xb53UAlGiPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=M3xiAFco69qQyUPg1Ozrpu72L14X4/VSVpY5LISzYWY=;
	b=ffILyi2L8eYHVKtDWrvNwLFLHTNtqEsgHNRnbOnk6H3WRhSL992iLXvIf89qNQgSwcbC
	 DcR25eLRd7nrnDpvHQ/vbIsocXxJHGgBQcWOnYB6nCZ3fpMNzIKcKBtWJW7y49VjTdfUv
	 fGWVR2KyypWqibZ1b6yAceONdXidm9Mr08N20pvAlbPKs4DjYUAyDvIy32sXM9aUZvuDZ
	 wECRd6XwXtyttR3060Dt03gSXImq6YiezB4jq52PDlG8F2UVyssBne5pAOoDllU/D4rDU
	 ANdG3ha2ZI+meU/enL5isJp8FKHX6Svn2yZqeF6c5lHFtUzHLSKCnlRNZN9YZkg/9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUaulLYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A1560AD6C3;
	Mon, 21 Dec 2026 17:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUaulLYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A3B1F000E8;
	Mon, 21 Dec 2026 17:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874546;
	bh=M3xiAFco69qQyUPg1Ozrpu72L14X4/VSVpY5LISzYWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RUaulLYkrfx2+sO5f4Y5lC3MDk1Y4RtFMILYnr+2gjMsnR0ca5a2+Vt/ufU0I3/ZF
	 TEA7Rejt7detHzUvabYeiNCXq5MzbajfX4G9YTyTMVsVvE1YuLPBBy/PCpN2taaj4q
	 zGSSngZ/uOdtjLAoItd/30+aRuOPumaEnbAkrDxv+C7vS+rimyLnjgpF4eR37GhGhZ
	 YXEzrGkxoAXEcQg3i9YMiLACIAAlpULTtml974AHvNHB84ZnonChPYcFGl7BJxm3QQ
	 V0CEDHBIeP8StREzO/GmIzh/Z4y7ZwVAm23m0VkcwHZGsqpndkcuyqIrAmvKtvTrwq
	 YfpAvKqKkgLnQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: fix ctrl_sco_cck for Wi-Fi 7
Date: Mon, 21 Dec 2026 12:00:43 -0500
Message-ID: <20261221171316.1184659-728-sashal@kernel.org>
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

From: Zong-Zhe Yang <kevin_yang@realtek.com>

[ Upstream commit 6c6130c4d53f260c7ccf324eb5c90454c319d5a3 ]

Wi-Fi 7 chips have function to control SCO (Symbol Carrier Offset) for
CCK. The corresponding valid primary channels are from 1 to 14, i.e.
array index is from 0 to 13. So, fix the condition.

Resolve INTEGER_OVERFLOW (Overflowed array index read) reported by
Coverity.

Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-6-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6c6130c4d53f` to the checked-out Linux v7.3.6 tree.** Both
affected drivers silently skip two PHY register writes on channel 14,
which the local driver lists as a valid 2.4 GHz channel. The same guard
admits channel zero, which would index past both threshold tables. The
patch applies cleanly, and both corrected helpers passed an exhaustive
test of their 8-bit inputs. The channel-14 defect justifies the backport
independently of whether channel zero can reach the hardware path.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `wifi: rtw89`. Action `fix`. The stated intent is to
correct the primary-channel range used for Wi-Fi 7 CCK symbol carrier
offset programming. |
| 1.2 | The complete trailers are `Signed-off-by: Zong-Zhe Yang
<kevin_yang@realtek.com>`, `Signed-off-by: Ping-Ke Shih
<pkshih@realtek.com>`, and `Link:
https://patch.msgid.link/20260909070004.35353-6-pkshih@realtek.com`.
Coverity is credited in the body. There are no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers. |
| 1.3 | The author identifies valid channels 1–14, valid indices 0–13,
and Coverity’s “Overflowed array index read” finding. The message gives
no affected release, crash trace, reproduction procedure, or observed
radio symptom. |
| 1.4 | This is an explicit bounds fix. Reading the caller reveals an
additional consequence worth weighing for stable: the old rejection of
channel 14 silently skips its calibration writes. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `rtw8922a.c` and `rtw8922d.c` each have one insertion and one
deletion. Only `rtw8922a_ctrl_sco_cck()` and `rtw8922d_ctrl_sco_cck()`
change. |
| 2.2 | Both hunks change the same normal channel-setup path.
Previously, 14 returned `-EINVAL` before either write, while zero passed
the guard. The new condition accepts exactly 1–14. Channel 14 now uses
entry 13 of each table, and zero returns before either lookup. |
| 2.3 | This fixes an off-by-one upper bound and a missing lower bound.
With zero input, `primary_ch - 1` evaluates to `-1`, which converts to
255 when assigned to `u8 ch_element`. Each table has 14 entries. The
invalid operation is a **read** from each table. |
| 2.4 | Regression risk is low. Only inputs 0 and 14 change behavior. I
compiled the corrected helper bodies with their actual tables and a
recording substitute for PHY writes. All 256 inputs per helper produced
the expected return value, write count, and threshold values. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the RTL8922A guard and index to `f59cb1a03098`
(“add set_channel BB part”), first present in v6.9. The RTL8922D
equivalent came from `521f3a653dbe` (“add set channel of BB part”),
first present in v7.1. Both introducing commits are ancestors of the
local `HEAD`. |
| 3.2 | There is no `Fixes` trailer to follow. The line blame and
release-tag ancestry checks establish provenance directly. |
| 3.3 | Recent local changes include `b9f582e939f6` for the RTL8922D 2.4
GHz TX time limit and `89833570775a` for scan calibration. Both old
guards remain intact. The candidate was submitted in a series and
applies independently. |
| 3.4 | Zong-Zhe Yang is a recurring rtw89 contributor. File-limited
history includes TX-shape work in `ed74acea8320` and RTL8922D
configuration in `756abe2ebe3e`. The local `MAINTAINERS` entry names co-
signer Ping-Ke Shih as rtw89 maintainer. |
| 3.5 | No prerequisite was identified. Both functions, tables, and
write helpers already exist. The candidate changes only the comparisons,
and its unmodified diff passes `git apply --check`. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. Its revision search
returned v1, posted September 9, 2026, as patch 05/15. The recovered
thread contains the maintainer’s series-application reply. I found no
patch-specific objection, requested revision, testing claim, or stable
nomination in that thread. [Original
submission](https://lore.kernel.org/linux-
wireless/20260909070004.35353-6-pkshih@realtek.com/) |
| 4.2 | `b4 dig -w` identified Ping-Ke Shih, `linux-
wireless@vger.kernel.org`, and Realtek recipients `dian_syuan0116`,
`echuang`, `phhuang`, and `kevin_yang` at `realtek.com`. The maintainer
signed off. No independent reviewer or tester is identified. |
| 4.3 | The linked message reports Coverity’s static-analysis finding.
The archive search returned the submission series. A separate user
report, affected-user count, or hardware failure was unverified. |
| 4.4 | The cover letter groups patches 05–08 as Coverity fixes. Patch
06, `cfa33d16a418`, handles a related index calculation in RTL8852A, a
different file. It is independent of these two Wi-Fi 7 guards. [Series
cover letter](https://lore.kernel.org/linux-
wireless/20260909070004.35353-1-pkshih@realtek.com/) |
| 4.5 | Stable-list searches for `ctrl_sco_cck` and the rtw89 overflow
wording returned no matching discussion. A control search on the same
archive found the v7.3.6 release messages. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The only modified functions are the two chip-specific
`ctrl_sco_cck()` helpers. [RTL8922A](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922a.c:1149) ·
[RTL8922D](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:1278) |
| 5.2 | Each helper has one direct caller, its chip’s
`set_channel_bb()`. Both callers check for the 2.4 GHz band, pass
`chan->primary_channel`, and ignore the return value. Thus channel setup
continues after the old guard rejects 14. [RTL8922A
caller](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922a.c:2179) · [RTL8922D
caller](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:2502) |
| 5.3 | Each helper calls `rtw89_phy_write32_idx()` twice, once with the
Barker threshold and once with the CCK threshold. That function selects
the PHY register address and performs a masked write. [PHY write
helper](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/phy.c:2111) |
| 5.4 | mac80211 channel configuration or channel-context assignment
reaches `rtw89_set_channel()`, then the chip’s `set_channel()`,
`set_channel_bb()`, and the affected helper. The driver takes the
primary channel from `channel->hw_value`. Its 2.4 GHz table explicitly
contains 2484 MHz with hardware value 14 and contains no zero entry.
This establishes the channel-14 path where that channel is permitted.
Userspace reachability of zero remains unverified. [Channel
table](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:40) · [Channel
conversion](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:402) · [Chip
dispatch](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:568) |
| 5.5 | RTL8851B and RTL8852B also derive a table index from `primary_ch
- 1`. RTL8852A has a bandwidth-dependent calculation addressed by series
patch 06. These comparisons establish a shared programming pattern.
Their reachability and backport merits are outside this verdict. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138`. Both
target files match `HEAD` and contain `if (primary_ch >= 14)`. [RTL8922A
guard](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922a.c:1155) · [RTL8922D
guard](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:1284) |
| 6.2 | The exact upstream diff passes `git apply --check --verbose` for
both files. Git located the RTL8922D hunk 39 lines earlier. No edit or
prerequisite patch is needed. |
| 6.3 | The local file history search found no equivalent correction.
Direct inspection confirms both faulty comparisons are still in use. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL.** The change is confined to Realtek RTL8922A/D
wireless baseband programming. The local Kconfig selects these
implementations for RTL8922AE, RTL8922AU, and RTL8922DE adapters.
[Driver configuration](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/Kconfig:149) |
| 7.2 | The subsystem is active. Its latest 20 local commits include USB
RX aggregation, scan-offload fixes, firmware validation, and RTL8922DE
enablement. Line blame shows the affected guards date to the original
baseband implementations. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of the two chip families with
2.4 GHz enabled. The demonstrated programming error concerns operation
on channel 14. |
| 8.2 | Every call to either old helper with channel 14 skips both
writes. There is no timing requirement. Use of channel 14 in the field
was not quantified. The explicit nl80211 channel-setting operation
requires administrative permission in the relevant namespace. No
unprivileged trigger for zero was verified. |
| 8.3 | **MEDIUM** for the demonstrated failure: the driver omits both
channel-specific thresholds. The out-of-bounds read is also established
at the helper boundary if zero arrives. A field connectivity failure,
kernel crash, disclosure, or privilege escalation was not established. |
| 8.4 | **Targeted benefit, low regression risk.** The patch restores
the intended programming for a listed channel and enforces the bounds of
both tables. The exhaustive test found that the other 254 input values
retain their previous acceptance or rejection behavior. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the reachable channel-14
programming error, the invalid zero index, the exact fit to both local
helpers, and 512 passing helper-level cases. The limiting evidence is
the narrow hardware and channel scope, the absence of a hardware test or
field report, and the unverified runtime origin of zero. The decision
rests on the verified channel-14 defect.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The accepted interval maps
exactly to indices 0–13. Both compiled helpers passed all 256 inputs
with recorded PHY writes. |
| Fixes a real bug affecting users | PASS | Both local drivers skip
required threshold programming for a listed operating channel. |
| Important issue | PASS | Silent hardware misprogramming is a concrete
driver correctness issue. The fix also removes a conditional out-of-
bounds read. |
| Small and contained | PASS | Two one-line replacements in one driver
family, +2/−2 total. |
| No new feature or API | PASS | Only the bounds of an existing table
lookup change. |
| Applies to this tree | PASS | Both upstream hunks pass the local apply
check. |

**9.3 Record:** No exception is needed. This is an ordinary driver
correctness fix.

**9.4 Record:** The verified benefit on v7.3.6 outweighs the regression
risk.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile, `git describe HEAD`, and
exact candidate subject on named refs. Read the full commit object with
`git show`. The matching project directory had no memory index. Initial
sandbox startup failed because `/tmp` had exhausted its inodes. The
checkout checks succeeded on retry. |
| 2 | Compared `git show --numstat` and both full hunks against the
submitted diff. Verified the table lengths, types, subtraction, return
paths, and writes directly. |
| 3 | Ran line-limited `git blame` on both files, inspected the
introducing commits, and used `git merge-base --is-ancestor` against the
preceding release, first release candidate, final release, and local
`HEAD`. Checked path-limited file, author, and function history and the
rtw89 `MAINTAINERS` entry. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read the
recovered series and reply. Direct web and HTTPS archive fetches failed.
The b4/liblore archive path recovered the messages and completed the
subject, report, and stable-list searches after an initial client-
configuration error. |
| 5 | Semcode was unavailable. Used source searches and function-body
reads to trace mac80211 callbacks, channel construction, chip dispatch,
both direct callers, the PHY write helper, and sibling implementations.
|
| 6 | Checked both worktree files against `HEAD`, inspected their recent
history, searched for equivalent fixes, and ran `git apply --check
--verbose`. Both hunks applied without modifying the checkout. |
| 7 | Read the chip-selection Kconfig entries, 2.4 GHz band
registration, maintainer entry, and the 20 most recent rtw89 commits on
the checked-out history. |
| 8 | Inspected the nl80211 permission flag. Compiled the exact
corrected functions and tables after confirming they matched the local
bodies plus the proposed guard edits. Tested return codes, write counts,
and threshold values for all 512 chip/input combinations. Physical radio
behavior, field incidence, and a userspace path supplying zero remain
unverified. |
| 9 | Compared the findings with the checkout’s stable rules. Testing
covered the corrected helpers with simulated register writes. No full-
kernel build or physical-device test was performed. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |

**YES**

 drivers/net/wireless/realtek/rtw89/rtw8922a.c | 2 +-
 drivers/net/wireless/realtek/rtw89/rtw8922d.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922a.c b/drivers/net/wireless/realtek/rtw89/rtw8922a.c
index 2d225e009b280..6402bd4f06aae 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922a.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922a.c
@@ -1152,7 +1152,7 @@ static int rtw8922a_ctrl_sco_cck(struct rtw89_dev *rtwdev,
 {
 	u8 ch_element;
 
-	if (primary_ch >= 14)
+	if (primary_ch > 14 || unlikely(primary_ch == 0))
 		return -EINVAL;
 
 	ch_element = primary_ch - 1;
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922d.c b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
index 5480e342e8acc..3df323c6ba68b 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922d.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
@@ -1281,7 +1281,7 @@ static int rtw8922d_ctrl_sco_cck(struct rtw89_dev *rtwdev,
 {
 	u8 ch_element;
 
-	if (primary_ch >= 14)
+	if (primary_ch > 14 || unlikely(primary_ch == 0))
 		return -EINVAL;
 
 	ch_element = primary_ch - 1;
-- 
2.53.0

