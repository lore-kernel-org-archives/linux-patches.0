Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874202;
	b=VinSTQZ3FivP8S8qUgDOR86vGoS3YHxhnHQOC41dlgivCuB6lD88r6MlbC4+LD3mx4Aa
	 tmmgiXzRrPZWAsEGe8GW1KG1pjQTZfmNj6bqtEYQLTliOY0LktvvlciD5tOU8lO29Dyjq
	 s+7sEsRTYYem4Cx9r2+i0c7vEzy5Um6SdNhkCCE75ssHppqc3xo4fGYXOPtnEJWH8qxRN
	 qfKgmH0Zvt6SKUo4/Ixvj+RKO006DPbNQqFqi9mUTaph30g0TeSkERc77yqF131ACEzFC
	 rpZCsBit3yGOWMnL0k59bFE4pn/fqmJG06yVd9gXSz/tcUS29k1ArONKQhp/bb+MolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jQ9rb2p4GToSGsvUDhHG1OVoqtvNOtDcFh7KpJ3GU4I=;
	b=nOxfjiNliwdSDbBnfhc75zrsWxoYbQZGeJinzfjqY1q15WIXZ9bhjgZTNvHMyDy3euWY
	 T7bou2eWB97KxsWStWtg7Uxd/dN/OwxdE0a4/2Fa0YGPP3Ab/dkHamBPrqOzHlA6XadBL
	 H7D0zneh3HM/809kk7+0rwK6GKx7Jdu6s43P7rzzSTRFkdQdGK6AjKg6fOO+FsqK5fDFA
	 sdSTUSicOdSlWQIY6vFvbr1tS4DetxKAYE+WhdxPRNjQCNsX4TG4pdAu3sPM1tCGyDIxU
	 LitRG4/TsAOVUKojRVPFxt//o8BfpJyk2/s/hTrAbarADMlRMmZf66P70u9UTHAw33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4WaSExc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1350A60A381F;
	Mon, 21 Dec 2026 17:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4WaSExc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C97A1F000D9;
	Mon, 21 Dec 2026 17:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874201;
	bh=jQ9rb2p4GToSGsvUDhHG1OVoqtvNOtDcFh7KpJ3GU4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e4WaSExcuJWMS2hScEKe+9RGX5XEm5u/7c5bF94F6q6TTXMpB8FIqUUe5EcpKAF3k
	 yVz3ozVIpm8IiEzVrdI6z3cLZVPmRpPRbxFgfc6Zy6Xqu/O3K+YUwECEhACSrKJPNF
	 a9w7zPoc4A7rzpG/oVBmgNAnzC4xzViFICKxbnOWDv6CQDvy+snrg3WlxrRoAkOBq3
	 c2tlEdWhRsJRW9eOipuGi/3UPRiVcop+GBEN/k6XtiOcjxIwMKbSkGLLa3KbuxUPRL
	 KhPOJplxxB7GCCSWLv9HdrTlA7XuMXOak/Ryv6u2us0zFizrnHT06POHXaI6QcgiCg
	 1rzOvtG6i6sZA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rahul Kumar Rai <learn.rahul.rai@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	tony0620emma@gmail.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: rtw88: disable ASPM and deep PS on ASUS TUF Gaming A15 FA506IH
Date: Mon, 21 Dec 2026 11:57:29 -0500
Message-ID: <20261221171316.1184659-534-sashal@kernel.org>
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

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

[ Upstream commit c5a8c4936dc5d80d1e7caa3867ed03de1ed3d766 ]

The RTL8822CE on the ASUS TUF Gaming A15 FA506IH fails to return from
PCIe low-power states across system suspend. The device is inaccessible
on the way back to D0, so the MAC power-on sequence and the firmware
handshake that follow it fail, and the driver gives up. Wi-Fi stays
unavailable until the machine is powered off completely:

  rtw88_8822ce 0000:03:00.0: Unable to change power state from D3cold to D0, device inaccessible
  rtw88_8822ce 0000:03:00.0: failed to poll offset=0x5 mask=0x2 value=0x0
  rtw88_8822ce 0000:03:00.0: mac power on failed
  rtw88_8822ce 0000:03:00.0: probe with driver rtw88_8822ce failed with error -114

Reads of the ASPM link-configuration register over DBI also time out
around the same transitions.

This is not a one-off. It has been recurring on this machine for a long
time. The kernel logs still on disk begin at 2026-07-20 and already
contain six failed D-state transitions and three probe failures of this
kind, and the problem was present well before that window.

This is the same platform ASPM inter-operability problem already handled
for other machines through rtw_pci_quirks[], including the closely
related ASUS TUF Gaming A15 FA506II. The FA506IH reports a different DMI
board name, so that entry does not match. Disabling PCI ASPM and deep
power save stops the failure on this model as well.

  DMI_SYS_VENDOR = ASUSTeK COMPUTER INC.
  DMI_BOARD_NAME = FA506IH

Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260823-fa506ih-rtw88-quirk-v1-1-ef0984d59e72@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The RTL8822CE quirk table in this tree already disables PCI ASPM and
deep power save for the sibling ASUS TUF Gaming A15 FA506II. The FA506IH
uses a different board name, so that entry never matches, and Wi-Fi on
this model stays dead across suspend until a full power-off. The patch
adds only that missing DMI match.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [wifi: rtw88] [disable] [PCI ASPM and deep PS on
ASUS TUF Gaming A15 FA506IH via an existing DMI quirk]. The verb is
“disable”; the intent is a board-specific workaround, not a new feature.

**Step 1.2:** Record: Tags present in the commit message:
- Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com> (author)
- Acked-by: Ping-Ke Shih <pkshih@realtek.com>
- Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
- Link: https://patch.msgid.link/20260823-fa506ih-
  rtw88-quirk-v1-1-ef0984d59e72@gmail.com

No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, or Cc: stable. The
msgid suffix `v1-1` is a single-patch v1. Ping-Ke Shih is the rtw88
maintainer in `MAINTAINERS`. Absence of a stable tag is expected for
this review.

**Step 1.3:** Record: On the FA506IH, the RTL8822CE does not come back
from PCIe low-power states across system suspend. The PCI core reports
the device inaccessible on the D3cold to D0 transition; the MAC power-on
poll and firmware handshake then fail; probe returns -114. Wi-Fi stays
down until a cold power-off. The author says on-disk logs from
2026-07-20 already contain six failed D-state transitions and three
probe failures, and that the same failure existed before that window.
DMI is `ASUSTeK COMPUTER INC.` / `FA506IH`, which does not match the
existing FA506II entry. Those log counts were not independently
reproduced here.

**Step 1.4:** Record: This is not a hidden bug fix. It is an explicit
hardware quirk, the same class as the FA506II and HP entries already in
this file.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/net/wireless/realtek/rtw88/pci.c`,
+10/−0. One new `dmi_system_id` in `rtw_pci_quirks[]`. No other
functions change. Single-file, surgical.

**Step 2.2:** Record: Before, `dmi_check_system()` in `rtw_pci_probe()`
can set `rtw_pci_disable_aspm` and `rtw_disable_lps_deep_mode` only for
the HP P3S95EA#ACB and the FA506II. After, a FA506IH match runs the same
callback with the same two bits. Every other board is unchanged. The
affected path is probe-time quirk selection; the flags then stay set for
later ASPM and LPS decisions.

**Step 2.3:** Record: Hardware workaround. `rtw_pci_disable_caps()`
already turns those bits into the existing module flags.
`rtw_pci_aspm_set()` and `rtw_pci_clkreq_set()` return immediately when
ASPM is disabled. `rtw_update_lps_deep_mode()` returns
`LPS_DEEP_MODE_NONE` when deep LPS is disabled, so 8822C (which supports
both PG and LCLK deep modes) never enters them.

**Step 2.4:** Record: The new entry is a copy of the in-tree FA506II
entry with the board string changed to `FA506IH`. `DMI_MATCH` is a
substring test (`strstr` in `dmi_matches()`). `FA506II` is not a
substring of `FA506IH`, and the reverse is also false, so the existing
entry cannot cover this machine and the new entry does not steal the
FA506II. The callback returns 1, which stops further scanning; these two
ASUS entries do not overlap. Regression scope is that one board, and the
effect is the already-shipped workaround: ASPM and deep PS stay off, at
the cost of a bit more power on that laptop. No new API, lock, or data
structure.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` on `rtw_pci_quirks[]` shows the table
and the HP entry from `b2bf9d61e14af` (Ping-Ke Shih, 2026-03-16) and the
FA506II entry from `b0034a2e41560` (Mihail Dimoski, 2026-07-18). Both
are ancestors of HEAD. The FA506IH lines are not in the file. The
underlying ASPM and deep-LPS machinery is much older (`rtw_pci_probe()`
dates to 2019–2021).

**Step 3.2:** Record: No Fixes: tag. Not applicable. The bug is platform
interop with code that is already here, not a regression introduced by
one later commit.

**Step 3.3:** Record: Newest commit on this file is the FA506II quirk.
The patch’s pre-image index `5b00c1e1eec6c` matches
`HEAD:drivers/net/wireless/realtek/rtw88/pci.c`
(`5b00c1e1eec6c1c451b1ac658d2493d68068b259`). `git log --grep=FA506IH --
drivers/net/wireless/realtek/rtw88/` is empty. Standalone, not part of a
multi-patch series.

**Step 3.4:** Record: Rahul Kumar Rai has no other rtw88 commits in this
tree. Ping-Ke Shih is the listed rtw88 maintainer and committed both
existing quirk patches.

**Step 3.5:** Record: The patch uses `rtw_pci_disable_caps`,
`QUIRK_DIS_CAP_PCI_ASPM`, `QUIRK_DIS_CAP_LPS_DEEP`, and
`dmi_check_system()`, all present. No prerequisite commit is missing. It
applies on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: The patch link and the lore message-id
`20260823-fa506ih-rtw88-quirk-v1-1-ef0984d59e72@gmail.com` could not be
read. lore and patch.msgid.link returned a bot wall (HTTP 403), yhbt.net
returned 503, and git.kernel.org timed out. `b4 dig` needs a commit
object, and this commit is not in this checkout. Review thread, revision
history, and any stable nomination beyond the supplied Acked-by are
unverified.

**Step 4.2:** Record: Recipients from `b4 dig -w` are unverified. The
commit message’s Acked-by and Signed-off-by are from Ping-Ke Shih,
confirmed in `MAINTAINERS` as the rtw88 maintainer (`linux-
wireless@vger.kernel.org`).

**Step 4.3:** Record: No separate bugzilla or syzbot link. The failure
strings in the message match this tree: PCI core `"Unable to change
power state from %s to D0, device inaccessible"` (`drivers/pci/pci.c`),
`"failed to poll offset=..."` and `"mac power on failed"`
(`drivers/net/wireless/realtek/rtw88/mac.c`). Probe error -114 is
`-EALREADY` (`include/uapi/asm-generic/errno.h`).
`rtw_mac_power_switch()` returns `-EALREADY` when the requested power
state already matches the one it reads, and `rtw_mac_power_on()`
propagates that if the off/on retry still returns it.

**Step 4.4:** Record: Message-id `v1-1` indicates a one-patch series. No
related patches could be fetched.

**Step 4.5:** Record: Stable-list search was not possible for the same
network block. No evidence in this tree of a reason to keep the quirk
out.

## Phase 5: Code paths

**Step 5.1:** Record: No function is modified. The only addition is a
`rtw_pci_quirks[]` element whose callback is the existing
`rtw_pci_disable_caps()`.

**Step 5.2:** Record: `dmi_check_system(rtw_pci_quirks)` runs at the
start of `rtw_pci_probe()`, before `pci_enable_device()` and before MAC
power-on. `rtw_pci_link_ps()` (the ASPM toggle) is the PCI `link_ps` op,
used from `rtw_enter_ips()` / LPS entry and exit in `ps.c`, and from
NAPI poll when `rx_no_aspm` is set. `rtw_update_lps_deep_mode()` runs
from `rtw_core_start()`, which is `ieee80211` start and the idle-power-
save wakeup path. `rtw_ops_suspend()` / `rtw_ops_resume()` go through
WoWLAN. 8822C advertises both deep-LPS modes.

**Step 5.3:** Record: On match, the callback only sets two existing
booleans. Those booleans gate DBI ASPM/CLKREQ programming and the deep-
LPS mode chosen after firmware load.

**Step 5.4:** Record: Reachable on this laptop whenever the rtw88 PCI
driver probes, and on every later suspend, idle, or LPS transition. An
unprivileged user does not need to do anything special; ordinary suspend
is enough. Other machines never enter the new match.

**Step 5.5:** Record: The same two-bit quirk already exists for the HP
P3S95EA#ACB (hard lockup and LPS/H2C failures) and the FA506II (ASPM DBI
read `-EIO`, link drop, Wi-Fi dead until a cold power cycle). This
commit extends that table by one board name.

## Phase 6: This tree

**Step 6.1:** Record: Local tree is `v7.3.6` (`Makefile` `VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`, tag commit `1a0388846138e`, 2026-11-23).
`drivers/net/wireless/realtek/rtw88/pci.c` has the quirk table, both
flags, and the FA506II entry. `FA506IH` is absent. `CONFIG_RTW88_8822CE`
exists. The bug’s code is in this tree; only the board match is missing.

**Step 6.2:** Record: Clean apply. The file blob is the patch’s base,
and the insertion point is the FA506II entry immediately above the table
terminator.

**Step 6.3:** Record: No earlier FA506IH fix. The FA506II entry does not
match this board name.

## Phase 7: Subsystem

**Step 7.1:** Record: Wi-Fi driver
(`drivers/net/wireless/realtek/rtw88/`). Criticality is peripheral in
the sense that only FA506IH owners with an RTL8822CE hit it, and
important for those machines because the adapter is the built-in Wi-Fi
and the failure takes it out until a cold boot.

**Step 7.2:** Record: The PCI file is still receiving functional fixes
in 2026 (quirks, NAPI leak fix, RX descriptor checks, AER). The quirk
mechanism is the current, maintained way to handle this platform bug.

## Phase 8: Impact and risk

**Step 8.1:** Record: One laptop model, and only when `RTW88_8822CE` is
bound. Everyone else is unaffected.

**Step 8.2:** Record: Trigger is system suspend (and the following probe
or MAC power-on). The author describes it as recurring on this machine,
not a one-off. No special privilege is required beyond using suspend.

**Step 8.3:** Record: The device is left inaccessible. MAC power-on
fails, probe fails with `-EALREADY`, and Wi-Fi stays unavailable until
the machine is powered off completely. That is a serious device failure,
not a warning-only or cosmetic issue. Severity is high for users of this
laptop (loss of the only wireless NIC across suspend, requiring a cold
boot). It is not a whole-system panic.

**Step 8.4:** Record: Benefit is high for that hardware: the same
workaround already shipped here for the FA506II. Risk is very low: ten
lines, one DMI row, no behavior change on any other machine, and the
flags it sets are the existing module-parameter path.

## Phase 9: Synthesis

**Step 9.1:** For: real, repeated suspend failure; Wi-Fi dead until cold
power-off; error strings and `-EALREADY` match this tree; identical
quirk pattern already present and maintainer-acked; ten lines; clean
apply onto the current blob; maintainer Acked-by in the commit. Against:
affects a single board; slightly higher power use on that board by
leaving ASPM and deep PS off; the mailing-list thread itself could not
be fetched. Unresolved: the lore discussion and the author’s raw log
counts.

**Step 9.2:**
1. Obviously correct and tested? PASS. It copies the in-tree FA506II
   entry; the maintainer acked it. Independent re-test on the laptop was
   not possible here.
2. Fixes a real bug that affects users? PASS. Suspend leaves the 8822CE
   inaccessible and the driver probe fails.
3. Important issue? PASS. The NIC stays down until a full power-off.
   This is the hardware-quirk class stable already carries.
4. Small and contained? PASS. +10 lines, one table entry, one file.
5. No new features or APIs? PASS. It only selects existing disable flags
   for one DMI id.
6. Can apply to this tree? PASS. Base blob matches HEAD and the symbols
   it uses are present.

**Step 9.3:** Record: Hardware quirk / workaround for a broken platform.
That category is appropriate for stable. The driver and the quirk
mechanism are already in this tree; only the board id is new.

**Step 9.4:** This should be backported to v7.3.6. The failure is a
concrete loss of Wi-Fi across suspend on hardware whose sibling SKU is
already quirked here, and the fix does not change any other machine.

Verification:
- [Phase 1] Parsed subject and tags from the supplied commit message:
  Acked-by and Signed-off-by Ping-Ke Shih; Link msgid `20260823-fa506ih-
  rtw88-quirk-v1-1-...`; no Fixes/Cc stable/syzbot
- [Phase 1] Failure text lists D3cold→D0 inaccessible, poll offset `0x5`
  mask `0x2` value `0x0`, `mac power on failed`, probe error `-114`
- [Phase 2] Diff is +10 lines, one `rtw_pci_quirks[]` entry, same
  callback and bits as FA506II
- [Phase 2] `rtw_pci_disable_caps()` sets `rtw_pci_disable_aspm` and
  `rtw_disable_lps_deep_mode` (`pci.c` 1757–1767)
- [Phase 2] `rtw_pci_aspm_set()` / `rtw_pci_clkreq_set()` return
  immediately when `rtw_pci_disable_aspm` is set (`pci.c` 1325, 1366)
- [Phase 2] `rtw_update_lps_deep_mode()` returns `LPS_DEEP_MODE_NONE`
  when `rtw_disable_lps_deep_mode` is set (`main.c` 1358–1361)
- [Phase 2] `DMI_MATCH` is substring match (`include/linux/device-
  id/dmi.h`; `dmi_matches()` uses `strstr`). `FA506II` does not match
  `FA506IH`
- [Phase 3] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`; HEAD
  `1a0388846138e`
- [Phase 3] `git blame` FA506II entry = `b0034a2e41560`; HP entry =
  `b2bf9d61e14af`; both `git merge-base --is-ancestor` of HEAD
- [Phase 3] `git log --grep=FA506IH --
  drivers/net/wireless/realtek/rtw88/` empty; author Rahul Kumar Rai has
  no rtw88 commits here
- [Phase 3] Current blob `5b00c1e1eec6c1c451b1ac658d2493d68068b259`
  matches the patch index `5b00c1e1eec6c`
- [Phase 4] Fetch of lore, patch.msgid.link, and yhbt failed (403 bot
  wall / 503); git.kernel.org timed out. Thread contents UNVERIFIED
- [Phase 4] `MAINTAINERS` lists Ping-Ke Shih for
  `drivers/net/wireless/realtek/rtw88/`
- [Phase 5] `dmi_check_system(rtw_pci_quirks)` called from
  `rtw_pci_probe()` before `rtw_pci_claim()` / `pci_enable_device()`
- [Phase 5] `link_ps` used from `ps.c` IPS/LPS paths; deep mode chosen
  in `rtw_core_start()`; 8822C sets both deep-LPS bits (`rtw8822c.c`)
- [Phase 6] `CONFIG_RTW88_8822CE` present; FA506IH string absent from
  `pci.c`
- [Phase 8] PCI message is `drivers/pci/pci.c:1365`; poll and `mac power
  on failed` are `mac.c:180` and `mac.c:408`; `EALREADY` is 114;
  `rtw_mac_power_switch()` returns `-EALREADY` when power state already
  matches
- UNVERIFIED: mailing-list replies, any later patch revision, and the
  author’s count of six D-state failures and three probe failures

**YES**

 drivers/net/wireless/realtek/rtw88/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 5b00c1e1eec6c..fcb6f4c4cc2d0 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1789,6 +1789,16 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
 					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
 	},
+	{
+		.callback = rtw_pci_disable_caps,
+		.ident = "ASUS TUF Gaming A15 FA506IH",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_BOARD_NAME, "FA506IH"),
+		},
+		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
+					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
+	},
 	{}
 };
 
-- 
2.53.0

