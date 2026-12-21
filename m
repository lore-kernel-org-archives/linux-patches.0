Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874745;
	b=2eObrkYcPZVu1bKUs5bensoN8TZNHeCefDC0HgLAZzDJK6mlF63LRKiJF9lGcvzUDo+a
	 4slcZ/o5zOwHfJor9sIJ587ONTGeiHPCNnkHieRbM3JrIWGDrymtzluwUtxXUciLGwln7
	 GGAa/9KZNsQ1EMm0W5L4sES9oYHmf47zG4edgk0DnBWIiAKoMNsMtkxzwmFXgUKQIQsiN
	 K5amrlQ3Fu5aKSxeZr/YvMoi40TWxAFvwzhCtpBT1kpLxOaSzZQDkDqaWW3ElMWXHxXl1
	 BwMBh1zqwdbTuli7SnAuTgCXNODUVncf+kcnMhMStd4Qib3Siw02iNlQQP6MulWDVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=n+OBlb5+VTNsLN2ap48Ug/T0VLxehtfRhmmud3d7A0U=;
	b=VIBiZtF4+MnElW4WvI7G0LDFVSQZ2Q/8HGIC+8Apacr5lAb8et5P1nIzkJ4Ro1av5E/E
	 qa03nEmjXvrfrrEejleMwaovBfTm4cDlAUDnpUoHrvV3yfPPtgiUjEdy1gH8spove+r5e
	 0+GSaNzoE1BxrLkuUer2NEcSuK+VN3P4SMB8dCRtGOSzBQ+DgUw0mht5EH4cFkZJl48cY
	 mCE03JiXGRx8kCztz+un4DxAXX0IF+Mu9we1bravxphnGYC7ktDKpZ5Ro131j0jPPN0fB
	 h+zjCe10lXken/pQR5nx4cQkxR6Fwr/hy0bx0wFy5b6LrpFtVag0cYvEH1otA/mt7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GQ/1bwBj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746A86072052;
	Mon, 21 Dec 2026 17:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQ/1bwBj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB5D1F000DA;
	Mon, 21 Dec 2026 17:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874745;
	bh=n+OBlb5+VTNsLN2ap48Ug/T0VLxehtfRhmmud3d7A0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GQ/1bwBjgRC0hHufaCkcLiBx5A7y8Uyi+9Tsl8890f64SgONJGNLYlDXDKUIsrxrU
	 9tt2nenK0eVt6meSzkONX/AXWKOk9aZu2gGM5/w6fLCpsIl9paRt5ICiFnHHvVrYmC
	 189fXszAxkfPD5pQXfqHhyrMGaPr8Itm/oecYC5MZM0PlGEgIXmO2c+WQVZ1q2KkSl
	 0FcltJ0d1zowY8LhcZnJ54+tTejtmVWSPNnWCNwTSxTTulSWnSYvPLl0nrpAMgEEQX
	 3Ivq6qIyJD3QuvWtvZoy1TakxM8vZuzoAMABo7Ca1avcNT5sBumxskS3HhrJhDtIZs
	 UdGAmQxnN7USw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chih-Kang Chang <gary.chang@realtek.com>,
	Maxim Skokov <skokovmaksimevg@gmail.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: 8851b: avoid using CPUIO feature with old firmware
Date: Mon, 21 Dec 2026 12:02:32 -0500
Message-ID: <20261221171316.1184659-837-sashal@kernel.org>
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

[ Upstream commit cb43c5421fb37c520b6a8bdb9dbf51a74e92ef46 ]

The old firmware for RTL8851B doesn't support CPUIO feature. Add firmware
feature check to avoid C2H register polling timeout.

Reported-by: Maxim Skokov <skokovmaksimevg@gmail.com>
Closes: https://lore.kernel.org/linux-wireless/20260912193939.5565-1-skokovmaksimevg@gmail.com/
Signed-off-by: Chih-Kang Chang <gary.chang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Tested-by: Maxim Skokov <skokovmaksimevg@gmail.com>
Link: https://patch.msgid.link/20260916074000.65960-1-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `cb43c5421fb37` to the checked-out Linux `v7.3.6` tree.** Its
RTL8851B driver sends a Wake-on-WLAN (WoWLAN) command that older
firmware never acknowledges. On an RTL8851BE, the reporter measured
**22.2 seconds from suspend entry to task restart before the patch and
3.2 seconds afterward**. All six register timeouts disappeared. The one-
line change applies cleanly and the patched `fw.o` builds against this
checkout. [Reporter’s before-and-after test](https://marc.info/?l=linux-
wireless&m=178954695715450&w=4)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: rtw89: 8851b` · **avoid** · Skip unsupported
CPUIO on older RTL8851B firmware. |
| 1.2 Tags | `Reported-by` and `Tested-by` both name Maxim Skokov
`<skokovmaksimevg@gmail.com>`. The two `Signed-off-by` entries are Chih-
Kang Chang `<gary.chang@realtek.com>` and Ping-Ke Shih
`<pkshih@realtek.com>`. `Closes` points to the [original
report](https://lore.kernel.org/linux-
wireless/20260912193939.5565-1-skokovmaksimevg@gmail.com/). `Link`
points to the [patch submission](https://patch.msgid.link/20260916074000
.65960-1-pkshih@realtek.com). The commit has no `Fixes`, `Reviewed-by`,
`Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies a firmware capability mismatch. The
driver waits for a controller-to-host (C2H) reply to an unsupported
command until register polling times out. The body gives no kernel
version, timings, or stack trace. The diff supplies the firmware cutoff
and the reporter supplies the measurements. |
| 1.4 Hidden fix | The subject and body describe the failure directly.
The significant detail in the report is that the timeout recurs on both
suspend and resume. [Original report](https://lists.openwall.net/linux-
kernel/2026/09/12/786) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/wireless/realtek/rtw89/fw.c`,
**+1/−0**. The sole hunk adds an initializer to `fw_feat_tbl[]`. No
function changes. |
| 2.2 Before and after | Before, the table lacked an RTL8851B rule for
`NO_WOW_CPU_IO_RX`. After, firmware recognition sets that flag for
RTL8851B versions **strictly below `0.29.57.0`**. At exactly
`0.29.57.0`, the predicate is false. [Local feature table and
comparator](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:841) |
| 2.3 Mechanism | Without the flag, the driver sends `WOW_CPUIO_RX_CTRL`
and waits for its acknowledgement. With the flag, the existing helper
returns success before sending it. An existing second check also skips
the WoWLAN readiness-register write on entry. The AX caller ignores the
command’s return value, which explains why the reported cycle completes
after the delays. [Local MAC implementation](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/mac.c:7328) |
| 2.4 Quality and risk | The rule reuses the driver’s existing
compatibility path and matches both chip and firmware version. The
substantive risk is choosing the wrong firmware boundary. The Realtek
maintainer supplied that boundary, and the reporter verified the fix on
`0.29.41.5`. [Maintainer’s cutoff](https://lists.openwall.net/linux-
kernel/2026/09/15/51) · [Hardware test](https://marc.info/?l=linux-
wireless&m=178954695715450&w=4) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame traces the AX command and its
suspend/resume calls to `6a03a349be1b2`, authored by Chih-Kang Chang.
RTL8851B WoWLAN support already existed in `2273dd724a6c6`. Ancestry
checks place the command’s first mainline release at **v6.11**. Both
commits are ancestors of local `HEAD`. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. Inspection of
`6a03a349be1b2` independently confirms that it added the command,
acknowledgement check, and both AX call sites. |
| 3.3 Related changes | `fc442560016d9` introduced the compatibility
flag and guards for older RTL8852A/B firmware. `72dbc78594a19` added
retries. Both are in this checkout. The candidate is a standalone table
correction. |
| 3.4 Author | Chang authored the original AX command change, RTL8851B
WoWLAN support, and other rtw89 power-management changes. `MAINTAINERS`
names co-signer Ping-Ke Shih as the rtw89 maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:23044) |
| 3.5 Prerequisites | The posted patch carries `prerequisite-patch-id:
a874231735fadfceb48a05d7f3b8e9c698976037`. I matched it to
`3b68565ba7674`, a separate block-acknowledgement CAM change. Its `fw.c`
hunks affect BA CAM helpers. The firmware table, flag, and consumers
needed here already exist locally, and the candidate compiled without
that commit. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch ID. `b4 dig -a`
found one revision, v1, dated September 16, 2026. The three-message
thread contains the submission, Skokov’s hardware test, and Shih’s
acknowledgement of application to `rtw-next`. It contains no objection,
revision request, or stable nomination. [Original
submission](https://marc.info/?l=linux-wireless&m=178954478313404&w=4) |
| 4.2 Participants | `b4 dig -w` identified Shih, Chang, Skokov, and
`linux-wireless@vger.kernel.org`. The maintainer submitted the patch and
the reporter tested it independently of the author. |
| 4.3 Bug report | One reporter reproduced the issue on RTL8851BE with
firmware `0.29.41.3` and `0.29.41.5`. With WoWLAN armed, three of three
cycles showed the problem. With it disabled, all three controls were
quiet. The trace attributed all six waits to the same command. The
patched comparison on `7.3.0-rc1` used `0.29.41.5`. [Original
measurements](https://lists.openwall.net/linux-kernel/2026/09/12/786) ·
[Patched comparison](https://marc.info/?l=linux-
wireless&m=178954695715450&w=4) |
| 4.4 Series | `b4` found a single, unnumbered patch. The submission’s
prerequisite marker was resolved in step 3.5. |
| 4.5 Stable discussion | The direct stable archive returned HTTP 403.
Searches of its public-inbox mirror for `8851b` with `CPUIO`, and for
`WOW_CPUIO_RX_CTRL`, returned no matches. I found no stable-specific
nomination or objection in the records searched. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The changed object is the static
`fw_feat_tbl[]` array. |
| 5.2 Callers | `rtw89_fw_iterate_feature_cfg()` reads the table. Both
early firmware recognition and `rtw89_fw_recognize_features()` call it.
The latter uses the normal firmware image’s version. [Local table
consumers](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:988) |
| 5.3 Callees and effects | The iterator checks the chip ID, calls the
version predicate, and sets the feature bit. On the unguarded path,
`rtw89_fw_msg_reg()` writes the host command and calls
`rtw89_fw_read_c2h_reg()`, which polls the reply register and warns on
timeout. [Register polling](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:9243) |
| 5.4 Reachability | The mac80211 suspend/resume callbacks reach
`rtw89_wow_suspend()` and `rtw89_wow_resume()`. WoWLAN entry calls
`rtw89_wow_enable_trx_post()` and exit calls
`rtw89_wow_disable_trx_pre()`. Both dispatch to the AX MAC configuration
on RTL8851B and invoke `rtw89_mac_cpu_io_rx()`. Its retry limit is three
per transition. [WoWLAN call sites](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/wow.c:1382) · [Retry
limit](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/mac.h:20) |
| 5.5 Similar patterns | This checkout already sets the same flag for
RTL8852A below `0.13.37.0` and RTL8852B below `0.29.30.0`. Both use the
same early return. [Sibling rules](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:901) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The top-level Makefile agrees. The checkout contains
RTL8851B WoWLAN support, the AX command, and the retry loop. Its feature
table omits the RTL8851B exemption. |
| 6.2 Backport difficulty | **Clean apply.** The local `fw.c` matches
`HEAD` and `git apply --check --verbose` passed. I then applied the
unmodified patch to a temporary copy of the driver from `HEAD` and
compiled `fw.o` against the prepared `7.3.6` tree. |
| 6.3 Equivalent fix | The path-limited history and a driver-wide search
for the flag found the sibling-chip fix. Inspection of both AX call
sites and the complete local table found no equivalent RTL8851B guard. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this decision. The affected code
is in the Realtek rtw89 wireless driver, with the new rule restricted to
one chip’s firmware compatibility. |
| 7.2 Activity | The last 20 local rtw89 commits show active
maintenance, including November fixes to WoWLAN handling, firmware
parsing, and RTL8851B calibration. The CPUIO command predates that
recent work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of RTL8851B with firmware below `0.29.57.0`
who use WoWLAN. The local callbacks are built under `CONFIG_PM`.
RTL8851BE PCIe is the hardware independently tested. [Chip
capabilities](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8851b.c:2566) |
| 8.2 Trigger | System suspend and resume with WoWLAN armed. The test
used magic-packet and disconnect wake settings. Configuring WoWLAN
through `NL80211_CMD_SET_WOWLAN` requires `CAP_NET_ADMIN` in the
relevant user namespace. Once configured, an ordinary system sleep cycle
reaches the path. [Netlink operation](/home/sasha/linux-
cve/net/wireless/nl80211.c:20284) · [Permission
check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186) |
| 8.3 Severity | **MEDIUM.** The verified failure is a recurring,
roughly 19-second excess delay across a sleep/wake cycle. The reporter’s
system resumed. The separate `Unknown wakeup reason 0` message appeared
in both comparison runs. [Test results](https://marc.info/?l=linux-
wireless&m=178954695715450&w=4) |
| 8.4 Trade-off | **High benefit for affected users, very low backport
risk.** One chip/version rule removes six failed transactions on the
tested device. The patch changes no shared timeout, retry count,
locking, or interface. |

### Phase 9 — Stable rules and synthesis

**9.1 Record:** The evidence for backporting is the controlled hardware
comparison, a matching local call path, an established workaround, a
maintainer-supplied cutoff, and a successful standalone build. The
evidence is limited to one reporter’s hardware. Runtime behavior at the
exact firmware boundary and on this exact `v7.3.6` checkout was not
independently tested.

| 9.2 Record: stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — chip and version matching
lead to an existing guard. The reporter verified all six timeouts
disappeared. |
| Fixes a real user-visible bug | **PASS** — the reporter reproduced the
delay with WoWLAN armed and measured the improvement after patching. |
| Important issue | **PASS** — a repeatable, roughly 19-second
suspend/resume penalty from a firmware incompatibility qualifies as a
consequential hardware quirk under the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:12). |
| Small and contained | **PASS** — one initializer added to one driver
file. |
| No new feature or API | **PASS** — uses an existing internal
compatibility flag. |
| Applies to this tree | **PASS** — unmodified patch passed the apply
check and the patched object compiled. |

**9.3 Record:** Hardware/firmware compatibility workaround for an
existing device.

**9.4 Record:** Backport the single upstream commit to this checkout. No
companion patch or adaptation is needed.

### Verification

- **Phase 1.** Checked the repository root, `HEAD`, release description,
  and Makefile. The matching project directory had no memory index. A
  date- and path-limited subject lookup found the upstream object on
  `origin/master`. `git show` confirmed the message and all trailers.
- **Phase 2.** `git show --numstat` and the unified diff confirmed one
  insertion. Read the table macro, packed-version comparison, feature
  iterator, and both MAC guards to verify the exact boundary and
  effects.
- **Phase 3.** Ran line-limited blame, inspected the introducing and
  follow-up commits, and checked ancestry with `git merge-base --is-
  ancestor`. Reviewed path-limited file and author histories and
  `MAINTAINERS`. The posted preimage blob was unavailable by its
  abbreviated ID. Computing the prerequisite patch ID from path-limited
  history identified `3b68565ba7674`; inspecting its hunks established
  what it changed.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved
  three-message thread, original bug report, maintainer’s reply, and
  hardware test. Some direct archive requests returned 403/503 or a
  cache miss. The saved thread and mailing-list mirrors supplied the
  messages. The stable mirror searches returned no matches, while a
  control query against its wireless archive returned all three patch-
  thread messages.
- **Phase 5.** Semcode was unavailable. Used source searches and
  function-body inspection to trace firmware recognition, mac80211
  callbacks, WoWLAN entry/exit, AX dispatch, retries, and register
  polling. Searched the full driver for other consumers of the flag.
- **Phase 6.** Checked `fw.c` against `HEAD`, reviewed its recent
  history, searched for equivalent fixes, ran the non-modifying apply
  check, and built the patched `fw.o` from temporary sources. The build
  produced an x86-64 relocatable object.
- **Phase 7.** Checked the driver’s maintainer entry, Kconfig, chip
  definition, and 20 most recent path-limited subsystem commits.
- **Phase 8.** Checked `CONFIG_PM` guards, WoWLAN capabilities, the
  nl80211 permission flag, and its generic-netlink capability check.
  Severity and timing come from the reporter’s trace and before/after
  logs.
- **Phase 9.** Compared the verified findings with this checkout’s
  `Documentation/process/stable-kernel-rules.rst`. **Unverified:** an
  independent hardware run on `v7.3.6`, runtime behavior at exactly
  `0.29.57.0`, and prevalence beyond the reported adapter.

**YES**

 drivers/net/wireless/realtek/rtw89/fw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 41d43746c61d5..79bc788e08e44 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -892,6 +892,7 @@ static const struct __fw_feat_cfg fw_feat_tbl[] = {
 	__CFG_FW_FEAT(RTL8851B, ge, 0, 29, 37, 1, TX_WAKE),
 	__CFG_FW_FEAT(RTL8851B, ge, 0, 29, 37, 1, SCAN_OFFLOAD),
 	__CFG_FW_FEAT(RTL8851B, ge, 0, 29, 41, 0, CRASH_TRIGGER_TYPE_0),
+	__CFG_FW_FEAT(RTL8851B, lt, 0, 29, 57, 0, NO_WOW_CPU_IO_RX),
 	__CFG_FW_FEAT(RTL8851B, ge, 0, 29, 127, 0, SER_L1_BY_EVENT),
 	__CFG_FW_FEAT(RTL8851B, ge, 0, 29, 130, 0, SIM_SER_L0L1_BY_HALT_H2C),
 	__CFG_FW_FEAT(RTL8852A, le, 0, 13, 29, 0, OLD_HT_RA_FORMAT),
-- 
2.53.0

