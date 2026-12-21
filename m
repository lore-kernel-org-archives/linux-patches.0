Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875065;
	b=qy6nL0ZWTCoJML9a59eHtNOO2LPXSw0AtVetkPJ9nJdaeaol+S7C98ATRUFZLrN4PPVt
	 vtdBW560WCtFFRVcHgxB/oMv3Q4swQKuCQJ98LwVZtMCUmsQtlwJg3fNSEkdIs1e+muZ0
	 U8/OkG2k5yg2xJIagJUzEMDmzTFg2lf1Vb4qJg+iL02L/JjJCMJvrLKHUKbKcaEv8AvBJ
	 bfVYOhHshPeEVy3sBu5+/DmCFMckRPVt8OYGQtO6LFsFuQThsRzz54Es/KaFGYLkqtSTu
	 W+nRvHi7JdiN7taiTvAmj70bobfhQyZe7nKOxtjKRz15Po0lKvvHfjMzFe9hrr9ve2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=AHK+Dtl7f41euqtcwMWbmLb/VSWrQFN8w8vL6BlmK0c=;
	b=xOZqDqXZrF7CIDz28+RwAx/3Xw714XvwTENV/yE/drTT2Z/N/gPrOCtJwatu0RtOUwCE
	 h1fDmP0jHqMeOjk9oU1fsYLY+8iZg3TvAJ6+4u/pW6zTXgs/pRoFMAywz+BLS6pcKHBcB
	 1OJXMU8BirZCTpXpld1L5WqkyDatqdJD3YhMLSSa2PqhIQxpQ4cNKecV5aZRuqFR0m5Iq
	 E/YF3oHNHyUDOeZkp4kktf5LQjE0YDr5C+H1qje1qEPTPANbt8JSDciKLF1jcgQ6eQ7u9
	 Q4ZMUhK54kJaASNPvdgVZNA1rJb+jLqUGfAZ/wx1Rrw0R5AUiKUL5MthIRQJZ7YD9zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qgq6EFQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854AD60887FA;
	Mon, 21 Dec 2026 17:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qgq6EFQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECBD11F000DA;
	Mon, 21 Dec 2026 17:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875065;
	bh=AHK+Dtl7f41euqtcwMWbmLb/VSWrQFN8w8vL6BlmK0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qgq6EFQ+W98XVSxaT4XIDYl0wu5HBSmeTCswAJRimAXhJmnt0C07KmKk7fxgWoEXj
	 tLURGjBw5hzZsaMAAtNywvp6C9AFKDJiGxaXy9ETNvvpFmtkXU4LL3YRBXowfX7w9c
	 rGVSJ5Tju4TAm1S6nFBflXU/lzlUpj4Qi9RmnvXoR9Bu30wm1eZpREqCN35tU85yIk
	 woU9IR6lpEFHpcGFvURHh1MhZHNOnMryUWU16IxxNbTtO0HJxWiaNYfJpqIcDMl/KM
	 XHRQyiN4Kgcs8zqlSxIZfNm4bnWU9P/LHPm6CgJD6kfChk7iWlx89q8yopBMKmOTIG
	 tbdUe3Rs0LXFg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: rtw88: use firmware MAC address as fallback
Date: Mon, 21 Dec 2026 12:05:36 -0500
Message-ID: <20261221171316.1184659-1021-sashal@kernel.org>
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

From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>

[ Upstream commit 0fe85a5f9ef3e07a1c656890e7033efe98daffa0 ]

Some devices provide the Wi-Fi MAC address through firmware instead of
storing a valid address in the Wi-Fi chip efuse.

This is the case on the Xiaomi Mi Box 4, which uses an Amlogic S905L
SoC and an RTL8723DS Wi-Fi chip. The Wi-Fi MAC address is stored in the
S905L efuse rather than the RTL8723DS efuse and is provided to the
device through firmware.

Try to read the MAC address from firmware before falling back to a
randomly generated address.

Signed-off-by: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260902031408.4155609-1-raspberrykan@stu.hqu.edu.cn
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree, Linux 7.3.6.
It is a small hardware workaround so rtw88 uses the platform-supplied
MAC when the chip eFuse address is invalid, instead of inventing a new
random address on every probe.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1**
Record: [wifi: rtw88] [use] [firmware MAC address as fallback when the
chip eFuse MAC is invalid]. The verb is not “fix”, but the body
describes incorrect handling of boards whose MAC does not live in the
Wi-Fi eFuse.

**Step 1.2**
Record:
- Signed-off-by: YuChia-Kan <raspberrykan@stu.hqu.edu.cn> (author)
- Acked-by: Ping-Ke Shih <pkshih@realtek.com> (rtw88 maintainer)
- Link: https://patch.msgid.link/20260902031408.4155609-1-
  raspberrykan@stu.hqu.edu.cn
- Signed-off-by: Ping-Ke Shih <pkshih@realtek.com> (committer)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, or Cc: stable tag.
  Absence of Fixes: and Cc: stable is expected for this review and is
  not a negative signal.
- Upstream commit in this repository’s history (not an ancestor of
  HEAD): `0fe85a5f9ef3e` (“wifi: rtw88: use firmware MAC address as
  fallback”), committed 2026-09-08, present in v7.4-rc4.

**Step 1.3**
Record: On the Xiaomi Mi Box 4 (Amlogic S905L + RTL8723DS), the Wi-Fi
MAC is stored in the SoC eFuse and handed to the SDIO device by platform
firmware. The RTL8723DS eFuse has no valid address. Today
`rtw_chip_efuse_info_setup()` treats that as fatal to the address and
calls `eth_random_addr()`, so the permanent MAC changes every probe.
Symptom: the interface comes up with a locally administered random MAC
instead of the factory address. No crash, oops, or version range is
stated. Root cause, as the author later clarified on the list: the
driver never consults the address the platform firmware already attached
to the device.

**Step 1.4**
Record: This is a real bug fix worded as a fallback improvement. Devices
that already have a valid eFuse MAC are unchanged. Devices with an
invalid eFuse MAC and a firmware-provided address stop losing that
address.

## PHASE 2: DIFF ANALYSIS

**Step 2.1**
Record: One file, `drivers/net/wireless/realtek/rtw88/main.c`, +5/−2.
Function modified: `rtw_chip_efuse_info_setup()`. Single-file surgical
change.

**Step 2.2**
Record: Before, an invalid `efuse->addr` was always replaced with
`eth_random_addr()` and a warning. After, the same invalid address is
passed to `device_get_mac_address(rtwdev->dev, efuse->addr)`. That
helper returns 0 and stores the address when firmware node or nvmem
supplies a valid MAC, and a negative errno otherwise. A non-zero return
still randomizes and warns. This runs on the existing probe-time eFuse
setup path, only when the eFuse MAC is already invalid.

**Step 2.3**
Record: Hardware workaround / logic fix. `device_get_mac_address()` in
this tree returns 0 only after `is_valid_ether_addr()` succeeds
(`fwnode_get_mac_addr()` and `nvmem_get_mac_address()` both reject
invalid addresses). A NULL firmware node makes
`fwnode_property_read_int_array()` return `-EINVAL`, so devices with no
firmware MAC still fall through to random. The helper is declared in
`include/linux/etherdevice.h`, which this file already uses via
`mac80211.h` → `ieee80211.h` (`eth_random_addr`, `is_valid_ether_addr`).

**Step 2.4**
Record: The change is obviously correct and minimal. Regression risk is
low. Cards with a valid eFuse MAC never enter the branch. Cards with an
invalid eFuse MAC and no firmware/nvmem address keep today’s random MAC.
The only behavior change is: invalid eFuse plus a valid `mac-address` /
`local-mac-address` / `address` property or `mac-address` nvmem cell on
that device now uses that address. `rtwdev->dev` for SDIO is
`&sdio_func->dev`, so the lookup is on the Wi-Fi function, not a parent
Ethernet node. If nvmem returns `-EPROBE_DEFER`, the driver still
randomizes and continues, which matches current behavior rather than
making probe fail.

## PHASE 3: GIT HISTORY

**Step 3.1**
Record: The random-MAC block was introduced by `0a999d82b782b` (“wifi:
rtw88: Use random MAC when efuse MAC invalid”, Chris Morgan, committed
2023-12-12). `git blame` attributes lines 2062–2065 of `main.c` to that
commit. It is an ancestor of HEAD. That commit exists because an
all-`0xff` eFuse MAC (`ff:ff:ff:ff:ff:ff` is not a valid unicast
address) made NetworkManager fail to connect on an rtw8821cs board.
Randomization fixed association and left the stable factory address
unused when firmware has one.

**Step 3.2**
Record: No Fixes: tag. The behavior this patch corrects is the fallback
added by `0a999d82b782b`, which is in this tree. Not applicable beyond
that.

**Step 3.3**
Record: Recent `main.c` history in this tree is unrelated (beacon
alignment, DTIM, macid, TX reports, AP/adhoc). `rtw8703b.c` already has
its own `try_mac_from_devicetree()` using `of_get_mac_address()`, called
from `rtw8703b_read_efuse()` before the common random fallback. That
path is unchanged: if 8703b already stored a valid DT MAC,
`is_valid_ether_addr()` skips the new call. Standalone commit, not part
of a numbered series.

**Step 3.4**
Record: Author YuChia-Kan has no other rtw88 commits in this repository.
Ping-Ke Shih, the rtw88 maintainer, acked the patch and committed it.
His other `main.c` commits are ordinary driver maintenance.

**Step 3.5**
Record: No prerequisite commit. `device_get_mac_address()` and the
random-MAC fallback both exist here. The patch applies on its own. `git
merge-base --is-ancestor 0fe85a5f9ef3e HEAD` is false. The same commit
is an ancestor of `v7.4-rc4`. The only later `main.c` change on that
line is `0bc4a591d152e` (“move the bmc high queue decision to tx.c”),
which does not touch this fallback.

## PHASE 4: MAILING LIST

**Step 4.1**
Record: `b4 dig` cannot be used: `0fe85a5f9ef3e` is not in HEAD, and `b4
dig` takes a local commit-ish. The thread was retrieved with `b4 mbox`
for `20260902031408.4155609-1-raspberrykan@stu.hqu.edu.cn` (8 messages).
Revisions: v1 (2026-09-01) used an undeclared `mac_ret` and did not name
the board. Ping-Ke Shih rejected that and asked for the board and chip.
v2 (2026-09-02) dropped `mac_ret` and is the code that was committed. v3
only added the Mi Box 4 / S905L / RTL8723DS paragraph. Applied version
is v3. No NAK of v3. No reviewer asked for Cc: stable. The author said
an earlier form was tested on a Mi Box 4 tree, and that v2 was compile-
checked after the `mac_ret` bug. v2 and v3 have the same diff.

**Step 4.2**
Record: Recipients were linux-wireless and Ping-Ke Shih. He is the
subsystem maintainer; he acked v3 and applied it to rtw-next as
`e1c844ef72c0`, which later landed in mainline as `0fe85a5f9ef3e`.

**Step 4.3**
Record: No separate bugzilla or syzbot report. The report is the
author’s: Xiaomi Mi Box 4, RTL8723DS, MAC in the S905L eFuse, delivered
by platform firmware. Severity is wrong permanent MAC on every boot, not
a crash. User count beyond that board was not stated.

**Step 4.4**
Record: Single patch, not a multi-patch series. v1’s compile bug was
fixed before it was applied. No follow-up fix is in v7.4-rc4.

**Step 4.5**
Record: A web search of stable-list archives did not find this commit or
a reason it was rejected. No stable nomination appears in the wireless
thread. That search is not an exhaustive archive scan.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1**
Record: Modified function: `rtw_chip_efuse_info_setup()`. No new
function.

**Step 5.2**
Record: Only caller is `rtw_chip_info_setup()` in the same file. That is
called from probe:
- `rtw_sdio_probe()` in `sdio.c` (RTL8723DS)
- `rtw_usb` probe in `usb.c`
- PCI probe in `pci.c`

Process context is driver probe, not interrupt context.
`SET_IEEE80211_PERM_ADDR(hw, rtwdev->efuse.addr)` later publishes this
address to mac80211.

**Step 5.3**
Record: The new callee is `device_get_mac_address()` →
`fwnode_get_mac_address()` then `nvmem_get_mac_address()`. On failure
the existing callees `eth_random_addr()` and `dev_warn()` still run.
RTL8723D/8723DS copies the eFuse MAC in `rtw8723xs_efuse_parsing()` via
`rtw8723x_read_efuse()` before this fallback.

**Step 5.4**
Record: Reachable on every rtw88 PCI/USB/SDIO probe. Userspace sees the
result as the interface permanent MAC after `ieee80211_register_hw()`.
The new call runs only when the eFuse address fails
`is_valid_ether_addr()` (all-zero, multicast, or `ff:ff:ff:ff:ff:ff`).

**Step 5.5**
Record: `rtw8703b.c` already does the DT half of this for one chip with
`of_get_mac_address()`. No second copy of the random fallback exists in
`main.c`.

## PHASE 6: THIS TREE

**Step 6.1**
Record: HEAD is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL =
6`, 2026-11-23). The pre-fix code is at `main.c:2062-2065`.
`drivers/net/wireless/realtek/rtw88/rtw8723ds.c` is present. The bug has
been in-tree since the 2023 random-MAC fallback, which v7.3 inherited.
v7.3-rc1 is 2026-08-30, before this patch was written; v7.3 (2026-10-18)
and v7.3.6 do not contain `0fe85a5f9ef3e`. v7.4-rc4 does.

**Step 6.2**
Record: Clean apply. The blob of `main.c` at HEAD is
`cd9254370fcc72c9f7bcca3361a848e22c1f733c`, the same blob the patch was
written against (`index cd9254370fcc`). The hunk line (`@@ -2043`)
matches this file. No rework needed.

**Step 6.3**
Record: `git log --grep` on the rtw88 path found no other “firmware MAC”
fix. The 8703b DT read is a chip-specific subset, not a replacement for
this common-path fix. RTL8723DS does not call
`try_mac_from_devicetree()`.

## PHASE 7: SUBSYSTEM

**Step 7.1**
Record: Wi-Fi driver, `drivers/net/wireless/realtek/rtw88/`.
Criticality: IMPORTANT for users of these Realtek chips, peripheral
relative to the whole kernel. RTL8723DS is a supported SDIO chip in this
tree.

**Step 7.2**
Record: Actively maintained. The last 20 `main.c` commits are ongoing
driver fixes, and Ping-Ke Shih is still committing to the driver.

## PHASE 8: IMPACT AND RISK

**Step 8.1**
Record: Driver-specific. Every rtw88 device with an invalid eFuse MAC is
affected; devices whose platform firmware or nvmem supplies a MAC are
the ones whose behavior changes. Named case: Xiaomi Mi Box 4 /
RTL8723DS. Other boards with a blank Realtek eFuse and a `local-mac-
address` on the Wi-Fi node get the same fix. Valid-eFuse cards are
unaffected.

**Step 8.2**
Record: Trigger is device probe, every boot, when the eFuse MAC is
invalid. Not timing-dependent. An unprivileged user cannot trigger it;
it happens before the interface is registered. For the Mi Box 4 it
happens on every boot.

**Step 8.3**
Record: Failure mode is a wrong, unstable permanent MAC
(`eth_random_addr()` sets a new locally administered address every
probe). That breaks DHCP reservations, MAC filtering, and any setup
bound to the factory address. It is not an oops, deadlock, or memory-
safety bug. Severity: MEDIUM as a hardware-identity bug, which this
tree’s stable rules list as a hardware quirk.

**Step 8.4**
Record: Benefit is high for the affected boards and zero for everyone
else. Risk is very low: five lines, existing helper, failure path
unchanged, maintainer-acked, already in v7.4 with no fixup. Benefit
outweighs risk.

## PHASE 9: SYNTHESIS

**Step 9.1**

For:
- Real boards lose the factory MAC and get a new random one every probe.
- Stable rules in this tree explicitly accept hardware quirks.
- Fix is 5 lines, correct against the `int` return of
  `device_get_mac_address()`, and limited to the already-invalid eFuse
  path.
- rtw88 maintainer acked and applied it; v1’s compile break was fixed
  before commit.
- RTL8723DS, the fallback, and `device_get_mac_address()` all exist in
  7.3.6. The patch matches this file’s blob exactly.
- In mainline since v7.4-rc, with no follow-up fix to the fallback.

Against:
- Not a crash, hang, corruption, or security bug. Association already
  works because of the 2023 random-MAC fallback.
- No Cc: stable and no separate bug tracker. That is not grounds for
  rejection by itself.
- If the MAC lives only in nvmem and the cell is not ready,
  `-EPROBE_DEFER` is swallowed and a random MAC is kept. Same outcome as
  7.3.6 today. The Mi Box 4 path is a firmware-node property, which does
  not defer.

Unresolved: No stable-list discussion was found. The author’s hardware
test was of the pre-v2 logic on a personal tree; v2/v3 are that logic
with the undeclared variable removed, and they confirmed it compiles.

**Step 9.2**
1. Obviously correct and tested? PASS. Return-value polarity matches
   this tree; maintainer acked; author tested the equivalent logic on
   the Mi Box 4 and compile-checked the committed form.
2. Fixes a real bug that affects users? PASS. Factory MAC from platform
   firmware is discarded.
3. Important issue? PASS as a hardware quirk (stable-kernel-rules.rst
   lists hardware quirks with oops and data corruption). Not a crash.
4. Small and contained? PASS. +5/−2, one function.
5. No new features or APIs? PASS. Uses the existing
   `device_get_mac_address()` helper. No sysfs, module parameter, or
   userspace API.
6. Applies to this tree? PASS. Same `main.c` blob as the upstream patch
   base; prerequisite code is in v7.3.6.

**Step 9.3**
Record: Hardware quirk / workaround for boards whose Wi-Fi MAC is
provided by platform firmware rather than the chip eFuse. Not a new
device ID, DT blob, build fix, or documentation change.

**Step 9.4**
Linux 7.3.6 has the bug, the chip driver, and the helper. The upstream
fix is already in v7.4 and drops in cleanly. It restores the stable
factory MAC on probe and leaves every other rtw88 device on its current
path.

## Verification

- [Phase 1] Parsed the provided message and `git show -s --format=fuller
  0fe85a5f9ef3e`. Tags match. No Fixes:, Reported-by:, or Cc: stable.
- [Phase 2] Diff is `rtw_chip_efuse_info_setup()` only.
  `device_get_mac_address()` at `net/ethernet/eth.c:611` returns 0 on
  success and errno on failure. Both fwnode and nvmem paths require
  `is_valid_ether_addr()`. NULL fwnode returns `-EINVAL` from
  `fwnode_property_read_int_array()`.
- [Phase 2] Include chain: `main.h` includes `net/mac80211.h`, which
  includes `linux/ieee80211.h`, which includes `linux/etherdevice.h`.
- [Phase 3] `git blame -L 2055,2066
  drivers/net/wireless/realtek/rtw88/main.c`: random fallback is
  `0a999d82b782b` (2023-12-12). `git merge-base --is-ancestor
  0a999d82b782b HEAD` succeeded.
- [Phase 3] `git log --oneline -20 --
  drivers/net/wireless/realtek/rtw88/main.c`: no related MAC follow-ups
  in this tree. 8703b DT fallback is in `rtw8703b_read_efuse()`, added
  with `61a486bcd782`.
- [Phase 3] `git merge-base --is-ancestor 0fe85a5f9ef3e HEAD` failed.
  `git merge-base --is-ancestor 0fe85a5f9ef3e v7.4-rc4` succeeded.
  Follow-up on `main.c` after that commit is only `0bc4a591d152e`,
  unrelated.
- [Phase 4] `b4 mbox` saved 8 messages. v1 had undeclared `mac_ret`.
  Maintainer asked for board/chip. v2 fixed the compile error. v3 added
  the hardware paragraph. Acked-by and “applied to rtw-next” from Ping-
  Ke Shih. No stable nomination and no NAK of v3.
- [Phase 4] Web search for a stable-list thread on this subject did not
  find one. UNVERIFIED as a complete absence.
- [Phase 5] Callers: `rtw_chip_info_setup()` from `sdio.c:1381`,
  `usb.c:1372`, `pci.c:1850`. Permanent address assigned at
  `main.c:2313`. 8723DS MAC copy is `rtw8723xs_efuse_parsing()` in
  `rtw8723x.c`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile is `VERSION=7
  PATCHLEVEL=3 SUBLEVEL=6`. HEAD `main.c` blob is `cd9254370fcc72c9…`,
  identical to the patch index. `rtw8723ds.c` exists. Grep of this tree
  still shows `efuse MAC invalid, using random`.
- [Phase 6] v7.3 tagged 2026-10-18; v7.3-rc1 tagged 2026-08-30; v7.4-rc4
  contains the fix at `main.c:2063`.
- [Phase 8] Failure mode verified from code: invalid eFuse address
  becomes `eth_random_addr()` output and is published as the permanent
  MAC. Not a NULL dereference or leak.

**YES**

 drivers/net/wireless/realtek/rtw88/main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index cd9254370fcc7..0f23498b5c96e 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2060,8 +2060,11 @@ static int rtw_chip_efuse_info_setup(struct rtw_dev *rtwdev)
 	efuse->ext_lna_5g = efuse->lna_type_5g & BIT(3) ? 1 : 0;
 
 	if (!is_valid_ether_addr(efuse->addr)) {
-		eth_random_addr(efuse->addr);
-		dev_warn(rtwdev->dev, "efuse MAC invalid, using random\n");
+		if (device_get_mac_address(rtwdev->dev, efuse->addr)) {
+			eth_random_addr(efuse->addr);
+			dev_warn(rtwdev->dev,
+				 "failed to get valid MAC address, using random\n");
+		}
 	}
 
 out_disable:
-- 
2.53.0

