Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874540;
	b=0XRsk4sVYdT9KoL6wjq+0rnddT19RfpopAgtSkbkl7dSWy9kYetSyCCDwU8fXlcT3zGM
	 6iTkdnjXKf5oGH7lJ/LD0OBnhPzbkoEOU7mU+NVLlZ31DSklexljR0jnQVLQyXpVl1BI/
	 g7IRFqH4xXFG+lLiUaw/dXqhATMSw+3sghfAbdZZ8OawFRjLFewbSuCCmcQZekqz+Y2Ad
	 h/lWRcTlaUvjxfEXGd8MbbyyNCXH2WF0wflrCnAJHkahFJImpwBgKie28bxKHIfevkc5y
	 knWtZSM1NVjLVNN1yzOZGoMVVAJUDEuIaXLiETFDau0fpafLICinWYyESnIKFD7u6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=YmpXk8KueG+UMz2pqkZHQwE4B8oHpYDQdYMfU9dgL0U=;
	b=Pc+S6Po/+CDp17STlbrEDGgvAIM0UPhhIyiYkpYENZ7EnQ7v3HvliNcpflVyJmzucQEE
	 9Jp7t3xcodvK7wXiCYBsN6D3Rb2tuVFN6WYVGN9APYH/jJBYrSqu8RWaCP5ULVQeQuEFr
	 5zrzJbHLHRUoh80DhTltiBaeUkfY5eXsXFCIz6/uLo/ATfcpM3MIHaZGRmeEiZJAKPFIR
	 clKvS3ci9VhR3+PUEv+ryS7SUC90IcGFPxh3RSc1OthRflVf+jdWnot52NWsyOQR6w+pB
	 Jh1SFpAlJuWi6UgV8RO5Jqsf5eZrQinkAKkG7BgleMMUI09R+WbjMRbmNr3ueT9McLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5tVxAcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B66461273E3;
	Mon, 21 Dec 2026 17:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5tVxAcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB081F008B3;
	Mon, 21 Dec 2026 17:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874539;
	bh=YmpXk8KueG+UMz2pqkZHQwE4B8oHpYDQdYMfU9dgL0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A5tVxAcMUv5Xm5pV98BeCxnyjOXu2vQ+yonTHe9I0Zzg77gGt1VP7XIFvCkyyISpZ
	 7qPoq9nKDGnZFO6NjgwHnn/JMNTLtEZDzBnOHMPHtoPd1wdbDGRjI9d65DmR7zHMQM
	 1Qw5g2FwFb+IQSTF6Vu1qJWuu0ByyDN9cb2AUfI1RwA72aBqtrMCjCqt2lIAq+ai1w
	 T0QzDG2cw4Ztzps9JKAG8v0OcE2vvBd2TMm3O3YrT6erxHiPdZzCtxNX+xdkaIkE3r
	 Y9vMwVCs/tYt7Fay8zEQP6oSeDQ5wDX4WJ4Bu2cjpmXzvFsIye4WyO7P1mbhOdKyvQ
	 /bu9pRAyRUCxA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Branislav Klocok <branislav.klocok@orava.sk>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw88: add quirks to disable PCI ASPM and deep LPS for Dell Vostro 15 3530
Date: Mon, 21 Dec 2026 12:00:40 -0500
Message-ID: <20261221171316.1184659-725-sashal@kernel.org>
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

From: Branislav Klocok <branislav.klocok@orava.sk>

[ Upstream commit ab468ac0156f0b6acab8fc60d4e975199a5e071e ]

On a Dell Vostro 15 3530 with RTL8821CE [10ec:c821] the driver floods the
kernel log with

  rtw88_8821ce 0000:03:00.0: failed to send h2c command

at roughly 220 messages per minute while the interface is associated. On
this machine that amounted to 143704 of 167707 journal lines in a single
day, or 86 percent of everything logged. The association also dropped
its DHCP lease from time to time.

Disabling PCI ASPM and deep LPS makes the messages disappear entirely.
Measured over one continuous hour with the card as the only route out
and 979 MB received / 341 MB transmitted: zero occurrences, against
roughly 13000 per hour before the change. The only rtw88 lines left in
the log for the whole boot are the interface rename, the firmware
version and "enabling device".

The measurement was taken with the rtw88_pci.disable_aspm=1 and
rtw88_core.disable_lps_deep=1 module parameters, which set the same two
variables that rtw_pci_disable_caps() sets for a quirk entry, so the
result carries over unchanged.

DMI on this machine:

  sys_vendor:   Dell Inc.
  product_name: Vostro 15 3530
  product_sku:  0C32
  board_name:   0RRJRM
  BIOS:         1.3.0

Signed-off-by: Branislav Klocok <branislav.klocok@orava.sk>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260823154228.129848-1-branislav.klocok@orava.sk
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the 7.3.6 tree. It adds one DMI
quirk for the Dell Vostro 15 3530 so the existing rtw88 PCI driver turns
off ASPM and deep LPS on that laptop, which stops a continuous host-to-
firmware command failure and the DHCP drops that come with it.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [wifi: rtw88] [add] [DMI quirk disabling PCI ASPM
and deep LPS on the Dell Vostro 15 3530]. The verb is “add”, and the
payload is a hardware workaround, the same kind of entry already used
for other laptops in this driver.

**Step 1.2.** Tags present:
- Signed-off-by: Branislav Klocok <branislav.klocok@orava.sk> (author)
- Acked-by: Ping-Ke Shih <pkshih@realtek.com> (rtw88 maintainer)
- Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
- Link: https://patch.msgid.link/20260823154228.129848-1-
  branislav.klocok@orava.sk

No Fixes:, Reported-by:, Tested-by:, Cc: stable, or syzbot tag. That
absence is expected for a candidate under manual review. One user
report, then a maintainer ack and apply.

**Step 1.3.** Record: On a Dell Vostro 15 3530 with RTL8821CE
`[10ec:c821]`, `rtw88_8821ce` logs `failed to send h2c command` about
220 times a minute while associated (143704 of 167707 journal lines in
one day, about 86%). The DHCP lease also drops. Setting
`rtw88_pci.disable_aspm=1` and `rtw88_core.disable_lps_deep=1` removed
the messages for a measured hour of real traffic (979 MB received, 341
MB sent), versus about 13000 per hour before. DMI: Dell Inc., Vostro 15
3530, SKU 0C32, board 0RRJRM, BIOS 1.3.0. No kernel version range is
stated. Root cause, as the author frames it, is this platform’s ASPM
plus deep LPS interaction with the 8821CE, not a logic bug in the quirk
table.

**Step 1.4.** Record: This is a hardware quirk, not a hidden bug fix. It
does not pretend to be cleanup. It wires a known-bad machine into an
existing quirk callback.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file,
`drivers/net/wireless/realtek/rtw88/pci.c`. The change adds one
`dmi_system_id` entry (10 lines) to `rtw_pci_quirks[]`. No function body
changes. Scope: single-file table addition.

**Step 2.2.** Record: Before, `dmi_check_system(rtw_pci_quirks)` in
`rtw_pci_probe()` matches only the HP P3S95EA#ACB and ASUS TUF FA506II
entries already in this tree. After, a Vostro 15 3530 (`DMI_SYS_VENDOR`
“Dell Inc.” and `DMI_PRODUCT_NAME` “Vostro 15 3530”) also matches and
calls the same `rtw_pci_disable_caps()` with
`BIT(QUIRK_DIS_CAP_PCI_ASPM) | BIT(QUIRK_DIS_CAP_LPS_DEEP)`. That runs
at PCI probe, before the card is used. Every other machine is unchanged.

**Step 2.3.** Record: Hardware workaround. `rtw_pci_disable_caps()` sets
`rtw_pci_disable_aspm` and `rtw_disable_lps_deep_mode`. Those are the
same globals as the module parameters the reporter measured.
`rtw_pci_aspm_set()` and `rtw_pci_clkreq_set()` return immediately when
ASPM disable is set. `rtw_update_lps_deep_mode()` returns
`LPS_DEEP_MODE_NONE` when deep LPS disable is set, so
`__rtw_enter_lps_deep()` does not enter deep power save. The logged
failure is the H2C mailbox timeout in `rtw_fw_send_h2c_command()` /
`rtw_fw_send_h2c_command_register()`
(`drivers/net/wireless/realtek/rtw88/fw.c`).

**Step 2.4.** Record: Obviously correct and minimal. It copies the two
quirk entries already in this file. Regression risk is limited to Vostro
15 3530 machines that bind `rtw88_pci`: ASPM and deep LPS stay off, so
that laptop uses more power and does not hit the broken link/firmware
state. The match is product name, not SKU, so every Vostro 15 3530 with
an rtw88 PCI device is covered. That matches how the ASUS entry matches
only the board name. No API, locking, or structure changes.

## Phase 3: Git history

**Step 3.1.** Record: `git blame -L 1757,1793
drivers/net/wireless/realtek/rtw88/pci.c` shows the quirk callback and
table from `b2bf9d61e14af` (Ping-Ke Shih, 2026-03-16, HP P3S95EA#ACB)
and the FA506II entry from `b0034a2e41560` (Mihail Dimoski, 2026-07-18).
Both are ancestors of HEAD. The Dell row is not present. The underlying
failure mode is older than the quirk table: the HP commit in this tree
already documents the same `failed to send h2c command` line on
RTL8821CE `10ec:c821`, plus ASPM link trouble, and fixes it the same
way.

**Step 3.2.** Record: No Fixes: tag. Not applicable. This does not
repair one earlier commit; it opts one DMI product out of ASPM and deep
LPS.

**Step 3.3.** Record: Recent `pci.c` history in this tree includes the
HP quirk, the FA506II quirk, an NAPI resource-leak fix, RX descriptor
validation, and an AER `pci_get_drvdata` fix. There is no FA506IH entry
and no Vostro entry (`git log --grep` on
`drivers/net/wireless/realtek/rtw88` for both strings is empty). The
candidate diff’s context shows an FA506IH row that this tree does not
have. That row is a neighboring quirk, not a prerequisite: the Dell
entry only needs `rtw_pci_disable_caps()` and the two quirk bits, which
are already here. Standalone.

**Step 3.4.** Record: `git log --author=Klocok --
drivers/net/wireless/realtek/rtw88` is empty in this tree. The author is
a reporter, not the maintainer. Ping-Ke Shih, who wrote the HP quirk and
applied the ASUS one, acked this patch and applied it to his rtw-next
branch.

**Step 3.5.** Record: No referenced prerequisite commit.
`rtw_pci_probe()` already calls `dmi_check_system(rtw_pci_quirks)`
before `rtw_pci_phy_cfg()` (which calls `rtw_pci_link_cfg()`) and long
before `rtw_core_start()` sets `lps_conf.deep_mode`. The flags are set
in time. The original lore patch applies to this file with `git apply
--check`. `ab468ac0156f` (the sha Ping-Ke cited when he applied it) is
not an ancestor of HEAD.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 mbox` on
`20260823154228.129848-1-branislav.klocok@orava.sk` retrieved 3
messages. No newer revision (`-c` did not find a v2).
- 2026-08-23: author’s `[PATCH]`, To: pkshih@realtek.com, Cc: linux-
  wireless. The body matches the candidate. Below the diff he notes it
  was compile-tested on openSUSE Tumbleweed 7.1.8 with an equivalent
  entry, because the ASUS quirk was not in that tree yet. The runtime
  measurement was the two module parameters.
- 2026-08-24: Ping-Ke Shih, Acked-by, no change requests.
- 2026-09-02: Ping-Ke Shih applied it to rtw-next as `ab468ac0156f`.

No NAK, no stable objection, no request to narrow the DMI match.
WebFetch of the lore URL returned 403; the mbox from b4 is the thread.

**Step 4.2.** Record: Sent to the rtw88 maintainer and linux-wireless.
The maintainer both acked and applied it.

**Step 4.3.** Record: The bug report is the patch itself: one machine,
quantified log flood and intermittent DHCP loss, with a before/after
traffic test. Not syzbot, not a multi-user bugzilla.

**Step 4.4.** Record: Single patch, not a series. The FA506IH entry
visible in the candidate’s diff context is a separate quirk that landed
beside it upstream; it is not part of this change and is not in 7.3.6.

**Step 4.5.** Record: `https://lore.kernel.org/stable/?q=Vostro+3530`
returned HTTP 404, so a stable-list thread was not retrieved that way.
The linux-wireless thread contains no stable nomination and no reason to
keep it out.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: No function added or edited. The only new object
is a `rtw_pci_quirks[]` element whose callback is the existing
`rtw_pci_disable_caps()`.

**Step 5.2.** Record: `rtw_pci_quirks` is used only from
`rtw_pci_probe()` via `dmi_check_system()`. Probe is the PCI driver’s
`.probe` for `rtw_8821ce_driver` in `rtw8821ce.c`. That ID table
includes `PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0xC821)`, which is the
`10ec:c821` device in the report (`0xB821` is also listed). Probe runs
at device enumeration, not in interrupt context.

**Step 5.3.** Record: The callback writes two bools. ASPM disable is
honored in `rtw_pci_clkreq_set()` and `rtw_pci_aspm_set()`, reached from
`rtw_pci_link_ps()` / `rtw_pci_link_cfg()` / `rtw_pci_phy_cfg()`. Deep-
LPS disable is honored in `rtw_update_lps_deep_mode()` from
`rtw_core_start()`, and deep entry is skipped in
`__rtw_enter_lps_deep()` when the mode is `LPS_DEEP_MODE_NONE`. The
symptom string is `rtw_err(..., "failed to send h2c command\n")` at
`fw.c` lines 435 and 491. `rtw_fw_send_h2c_command(` appears 31 times in
`fw.c`, so this is the normal host-to-firmware command path, not a
debug-only path.

**Step 5.4.** Record: Reachable on every boot of this laptop once the
8821CE is probed and the interface associates. The reporter’s log rate
is while associated, which is ordinary use. An unprivileged user does
not need a special syscall; normal Wi-Fi use hits it. Config-gated by
`CONFIG_RTW88_PCI` and `CONFIG_RTW88_8821CE`, both present
(`rtw88_pci.o` from `pci.c`, `rtw88_8821ce.o` from `rtw8821ce.c`,
`disable_lps_deep` on `rtw88_core` from `main.c`).

**Step 5.5.** Record: The same two bits are already applied for “HP
Notebook - P3S95EA#ACB” and “ASUS TUF Gaming A15 FA506II”. The HP commit
text names the same 8821CE ID and the same h2c error. No second unfixed
copy of this DMI match exists in the file.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is Linux 7.3.6 (`git describe HEAD`
→ `v7.3.6`, Makefile `VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`, HEAD
`1a0388846138e`, 2026-11-23). `v7.3` is 2026-10-18. The quirk mechanism
and the 8821CE PCI ID are in this tree. “Vostro 15 3530” is not. The bug
is therefore still present for that laptop on 7.3.y.

**Step 6.2.** Record: The candidate hunk’s preimage includes an FA506IH
entry that `grep` does not find in `pci.c`. A literal apply of that
wider context does not match. The change itself is the 10 added lines.
The lore submission, which inserts those lines in front of the `{}`
sentinel after the same `driver_data` closing that this file has at
lines 1789–1792, passes `git apply --check`. Backport difficulty: clean
with the real insertion, or a trivial context edit if the FA506IH lines
are kept in the hunk. No rework of logic.

**Step 6.3.** Record: No earlier Vostro fix in this tree. Nothing else
in `rtw88` mentions this product. Users can already pass the two module
parameters by hand; this commit makes that automatic for the DMI match.

## Phase 7: Subsystem

**Step 7.1.** Record: Wi-Fi driver,
`drivers/net/wireless/realtek/rtw88`. Criticality: IMPORTANT for owners
of this laptop, PERIPHERAL for everyone else. The quirk cannot change
behavior off this DMI match.

**Step 7.2.** Record: `pci.c` is still receiving fixes in 2026 (quirks,
NAPI leak, RX bounds, AER). The quirk table is the maintained way to
handle broken ASPM/LPS platforms.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific and driver-specific. Affected
users are Dell Vostro 15 3530 machines whose Wi-Fi is the RTL8821CE
driven by rtw88. Other rtw88 users are unaffected.

**Step 8.2.** Record: Trigger is normal associated operation,
continuously, not a rare error path. About 220 log lines per minute and
intermittent DHCP loss on the reporter’s machine. Not an unprivileged
security trigger.

**Step 8.3.** Record: Failure mode is a stuck H2C mailbox
(`read_poll_timeout_atomic` on `REG_HMETFR` fails), so firmware commands
are dropped, the journal is flooded, and the association loses its DHCP
lease. That is a real connectivity failure plus a log storm large enough
to dominate the journal (86% of one day’s lines). Severity: HIGH for
that laptop (link unusable at times, operational log damage). It is not,
on the evidence in this report, a panic. The same driver maintainer
already treated the same h2c failure on this chip as worth a stable-
bound quirk: the HP entry in this tree says missing H2C “might cause
unpredictable results.”

**Step 8.4.** Record: Benefit is high for those laptops and zero
elsewhere. Risk is very low: 10 lines, existing callback, maintainer-
acked, measured with the same two variables. Power-saving is disabled
only on the matched product, which is the point of the workaround.

## Phase 9: Synthesis

**Step 9.1.** For: measured user-visible failure on shipping hardware;
same workaround already used for two other products in this file; 8821CE
`0xC821` and the quirk infrastructure are in 7.3.6; maintainer acked and
applied it; tiny and DMI-scoped; the lore form applies cleanly.

Against: not a panic or CVE; one reporter; the candidate diff’s context
mentions FA506IH, which this tree lacks; runtime proof was the module
parameters rather than the DMI row itself. The callback that sets those
parameters is already what the HP and ASUS rows use, so that gap does
not leave an untested mechanism.

Unresolved: stable-list search URL returned 404, so no separate stable
discussion was read. Nothing in the wireless thread suggests the patch
was rejected or superseded.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Identical to existing rows;
   maintainer ack; hour-long before/after measurement of the two flags
   this entry sets.
2. Fixes a real bug that affects users? PASS. Continuous h2c failures
   and DHCP drops on a specific laptop.
3. Important issue? PASS. Connectivity loss and a severe log flood on
   every association. Same class as quirks already kept in this tree.
   Not a security bug.
4. Small and contained? PASS. 10 lines, one table, one file.
5. No new features or APIs? PASS. No new parameter, sysfs file, or
   userspace ABI. It sets existing globals for one DMI match.
6. Can apply to the local tree? PASS. Lore patch applies at the current
   end of `rtw_pci_quirks[]`. The wider context that names FA506IH needs
   that context dropped; the added code does not.

**Step 9.3.** Record: Hardware quirk / workaround for a broken platform.
That category is appropriate for stable when the driver is already
present, which it is.

**Step 9.4.** On 7.3.6 the 8821CE still probes through
`rtw_pci_probe()`, still runs ASPM and deep LPS, and still has no Vostro
match, so this laptop still hits the failure the reporter measured. The
fix is the same 10-line DMI row the maintainer already took, and it
drops onto the quirk table this tree already has.

Verification:
- [Phase 1] Parsed subject and tags from the candidate message: Acked-by
  and Signed-off-by Ping-Ke Shih, Link msgid
  `20260823154228.129848-1-branislav.klocok@orava.sk`. No Fixes:,
  Reported-by:, or Cc: stable.
- [Phase 1] Body describes `failed to send h2c command` at ~220/min,
  143704/167707 journal lines, DHCP drops, and a one-hour zero-count
  test with `rtw88_pci.disable_aspm=1` and
  `rtw88_core.disable_lps_deep=1`.
- [Phase 2] `pci.c` `rtw_pci_quirks[]` in this tree has HP P3S95EA#ACB
  and ASUS FA506II only. `rtw_pci_disable_caps()` sets
  `rtw_pci_disable_aspm` and `rtw_disable_lps_deep_mode`.
- [Phase 2] `rtw_pci_aspm_set()` and `rtw_pci_clkreq_set()` return when
  `rtw_pci_disable_aspm` is set (`pci.c`). `rtw_update_lps_deep_mode()`
  returns `LPS_DEEP_MODE_NONE` when `rtw_disable_lps_deep_mode` is set
  (`main.c`). `__rtw_enter_lps_deep()` returns immediately in that case
  (`ps.c`).
- [Phase 2] Error string is `rtw_err(..., "failed to send h2c
  command\n")` at `fw.c:435` and `fw.c:491` after
  `read_poll_timeout_atomic` on `REG_HMETFR`.
- [Phase 3] `git blame -L 1757,1793
  drivers/net/wireless/realtek/rtw88/pci.c`: callback from
  `b2bf9d61e14af` (2026-03-16), FA506II from `b0034a2e41560`
  (2026-07-18). `git merge-base --is-ancestor` of both against HEAD
  succeeded.
- [Phase 3] `git show b2bf9d61e14af`: HP quirk for RTL8821CE `10ec:c821`
  cites the same h2c line and disables the same two caps. `git show
  b0034a2e41560`: FA506II uses the same callback and bits.
- [Phase 3] `git log --grep=Vostro` and `--grep=FA506IH` under
  `drivers/net/wireless/realtek/rtw88`: no matches. `git log
  --author=Klocok` under that path: empty.
- [Phase 3] `git merge-base --is-ancestor ab468ac0156f HEAD` failed
  (exit 1): the applied upstream sha is not in this tree.
- [Phase 4] `b4 mbox -C -c` saved 3 messages. Ack on 2026-08-24, applied
  to rtw-next on 2026-09-02 as `ab468ac0156f`. No v2, no NAK.
- [Phase 4] WebFetch of the lore URL returned 403. Stable-list query URL
  returned HTTP 404.
- [Phase 5] `rtw8821ce.c` ID table contains `PCI_DEVICE(..., 0xC821)`
  and `.probe = rtw_pci_probe`. `dmi_check_system(rtw_pci_quirks)` is in
  `rtw_pci_probe()` before `rtw_pci_phy_cfg()`. `rtw_core_start()`
  assigns `lps_conf.deep_mode` from `rtw_update_lps_deep_mode()`.
- [Phase 5] `rtw_fw_send_h2c_command(` count in `fw.c`: 31. Makefile:
  `rtw88_pci-objs := pci.o`, `rtw88_core` includes `main.o`,
  `rtw88_8821ce-objs := rtw8821ce.o`, matching the module parameter
  names in the report.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile is 7.3.6. `grep
  Vostro` and `grep FA506IH` in `pci.c`: absent.
- [Phase 6] `git apply --check` of the lore patch (the 10-line insertion
  at `@@ -1789,6`) succeeded against this tree. The candidate hunk’s
  FA506IH context is not in this file.
- [Phase 8] Failure is dropped H2C commands, journal flood, and DHCP
  loss during normal association, confined to the DMI match.

**YES**

 drivers/net/wireless/realtek/rtw88/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index fcb6f4c4cc2d0..04d751cef46a3 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1799,6 +1799,16 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
 					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
 	},
+	{
+		.callback = rtw_pci_disable_caps,
+		.ident = "Dell Vostro 15 3530",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Vostro 15 3530"),
+		},
+		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
+					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
+	},
 	{}
 };
 
-- 
2.53.0

