Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874915;
	b=KkOjtE0t/2I6VJsIuK/Lcaso9EpJn2ncUz5ZX0c4DiCnRkXv2/BvGmbTYYbdHLtj9juE
	 W1poKgHMVh63gGbBH1G9CQ95GnOJyI4GG5Xk3ujVWWmq2qVVhwxWJACZNROS0ahOEpz+7
	 8gsQWvWUHOmTGhFlu+ixGTzruB8zLer3gh4KiWB7jgjR4xEttT1ACHbo4nh9VwCPVYGlA
	 R+pe+Rs1dcqbSxEIbckaCoxQZ2lWd9rmtS00soHbcYRvwLfg2XYljL2r3uWTW7EXMJhvj
	 fWSnZroaU8/BNnx0WwItECVGLx4oFPLg/OEOw14VcOL5s4FwbjjJK5e6hxr/Bn/6V9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=y88YEXZyaQMHwlja2zJuJWraq+dymKJFMoXtnRo9L8k=;
	b=biclHmKMZm+JN4Fw0DxQTtfMq6DhVHYQKvbMXjxe6VcVqJKDyPMNh2EV/T8aJe+BjCff
	 4bq9QxafYlB2GOYtxrUXAs6E5HIBmOrJLzlgPUAusfS3CXo4k8MwAxIFFma3TnPyqOPHR
	 MfMCn05aPRgB+PMKPsBTziYFdY9EIOEonJuD8uvyKt564r4yQFNh9mrUqmyeJ0gb9nNg+
	 6/O7A7DeqQSpNXdfZWnSFSF+MRNf7/HVd00QHMuTSBzWUhO1BBAvR5wMhAc9dhKe7K/QK
	 NmyoZxx0MQkL41JSa3gdLEUVcqWAGdfU5zW93EgoWDbNCcwI/3wKOv35kMAlW/SYjTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOj4pW89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F320608557D;
	Mon, 21 Dec 2026 17:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOj4pW89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C351F000E7;
	Mon, 21 Dec 2026 17:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874915;
	bh=y88YEXZyaQMHwlja2zJuJWraq+dymKJFMoXtnRo9L8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BOj4pW89+h6CcvZv6tmn6lYdslgnoXjQJqzRfDKLPFg/TFLdOZx8xCYsnMh8a2aTI
	 oxA2ct1cdii0nYH3ywfSCOB1AmTVt9ZT9nyHGO39vx1lpb9fvDEDQ5L5gf6eovCHhJ
	 TZCMHR4zl+WZacFtg+LOQuibJH0mBuK5Xg45MxKu0DJVCcnGfO81u/tVRGm+JLSIUc
	 Ky5AwdkqGY9UDL3PS0nvo8Iu5d/YlaPHGrB2ekgM8CZPm0ns3Wq1eFCWTUlDhRES2o
	 6HUtB2xrgYQP7GRonJE4ACx95cJjAEnERhAV+KAUnfCTkQoxgQoIrNIBpBSllefIiW
	 DFep8UKGcdCxg==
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: fix off-by-one in H2C macro buffer full check
Date: Mon, 21 Dec 2026 12:04:10 -0500
Message-ID: <20261221171316.1184659-935-sashal@kernel.org>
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

[ Upstream commit c43d4f8796dc073a6980a1640168d22950c740f7 ]

The buffer full check used >=, which rejects a command that would
exactly fill the buffer even though it still fits. Change to > so a
command is only rejected when it would actually overflow hbuf.

Also drop the duplicate BTC_H2C_MAXLENC definition in core.h and keep
BTC_H2C_MAXLEN from coex.h as the single source of truth for the H2C
macro buffer size.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20261005053855.17740-1-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `c43d4f8796dc` to the checked-out **Linux
v7.3.6** tree. On RTL8922D, a valid coexistence command that would fill
byte 2020 is dropped while `_send_fw_cmd()` returns success. I
reproduced a consequence with the local report-control code and a mocked
firmware transport. The driver recorded a new report setting even though
it had never sent that setting. With the patch, the driver sent the
command and its recorded setting matched the transmission.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: rtw89: coex`. Action `fix`. The stated
intent is to allow a host-to-firmware command that exactly fills the
macro buffer. |
| 1.2 Tags | `Signed-off-by: Ching-Te Ku <ku920601@realtek.com>` and
`Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>`. The sole `Link:`
points to the original submission. There are no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by`, or stable Cc trailers. [Original
submission](https://patch.msgid.link/20261005053855.17740-1-
pkshih@realtek.com) |
| 1.3 Body | The author identifies the incorrect `>=` comparison and two
independent definitions of the 2020-byte limit. The body gives no
affected release, field symptom, crash trace, or reproducer. |
| 1.4 Hidden fix | The functional fix is explicit. Consolidating the
constants also ties the capacity check to the array declaration. Both
old constants already equal 2020. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `coex.c` +1/−1, `coex.h` +0/−1, `core.h` +2/−2. Total
**+3/−4** within one driver. `_send_fw_cmd()` is the only function
changed. |
| 2.2 Hunks | In `coex.c`, `>=` becomes `>` on the normal command-
buffering path. `coex.h` drops its definition. In `core.h`, one hunk
renames `BTC_H2C_MAXLENC` to `BTC_H2C_MAXLEN`, and the next uses that
name for `hbuf[]`. The diff places the surviving definition in
**`core.h`**. |
| 2.3 Mechanism | Each entry occupies one byte for type, two for length,
and `len` for payload. At a resulting length of 2020, the final write is
at zero-based index 2019. The old guard increments `cnt_h2c_fail` and
returns zero before either appending or sending the command. [Local
guard and write]( /home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:1085) |
| 2.4 Quality | Only equality changes behavior. The array size and entry
format stay the same. In the boundary test, both versions accepted 2019
and rejected 2021. The patched version also accepted 2020, wrote the
expected payload, and preserved the guard bytes after the array. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `a67bb858ba4d` introduced the `>=` check, the macro
buffer, and its second size constant. It first reached mainline in the
v7.3 cycle and is an ancestor of this checkout. The older `coex.h`
constant traces to `eae888cfb734`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. I inspected the
blame-identified commit, “wifi: rtw89: coex: Refine send firmware
command function.” It introduced buffering for coexistence commands. |
| 3.3 Related history | `4406b550ae2d` later corrected a redundant send
on the direct-send path. It left the buffering comparison intact. The
candidate was submitted as a standalone patch. |
| 3.4 Author | Ching-Te Ku wrote the introducing change and multiple
subsequent coexistence fixes, including `4406b550ae2d`. Ping-Ke Shih,
the second signatory, is the listed rtw89 maintainer. [MAINTAINERS
entry](/home/sasha/linux-cve/MAINTAINERS:23044) |
| 3.5 Prerequisites | The buffer, feature gate, send helper, and
relevant hardware support are present locally. The patch uses existing
types and functions and needs no companion change. |

## Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch by patch ID and found one
revision, v1. The thread contains the submission and Ping-Ke Shih’s
upstream application notice. Neither message raises an objection,
requests a revision, reports a hardware test, or nominates the fix for
stable. [Original thread](https://lore.kernel.org/linux-
wireless/20261005053855.17740-1-pkshih@realtek.com/) |
| 4.2 Recipients | Ping-Ke Shih sent the patch to `linux-
wireless@vger.kernel.org` and copied `ku920601@realtek.com`. The
maintainer handled the patch. The thread contains no independent review
or test endorsement. |
| 4.3 Bug report | The commit link leads to the patch. The archive
search found the fix and the earlier RTL8922D development series. I
found no field report establishing symptoms, frequency, or affected-user
count. |
| 4.4 Series | The October fix is standalone. The July series introduced
RTL8922D coexistence support and contains the blame-identified change.
[Introducing patch](https://lore.kernel.org/linux-
wireless/20260712030506.43438-7-pkshih@realtek.com/) |
| 4.5 Stable discussion | The cross-list exact-subject search returned
two `linux-wireless` messages. Direct stable-archive queries returned
HTTP 403/404, so a separate stable discussion remains unverified. |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `_send_fw_cmd()` selects direct firmware
transmission or macro buffering. The changed guard is in the buffering
branch. |
| 5.2 Callers | The ten direct callers are `rtw89_btc_fw_set_slots`,
`rtw89_btc_fw_en_rpt`, `btc_fw_set_monreg`, `_fw_set_policy`,
`_fw_set_gpio`, `_set_bt_ignore_wlan_act`, `_set_bt_tx_power`,
`_set_bt_rx_gain`, `_set_bt_afh_info`, and `_sned_h2c_w2bscbd`. Command
type and driver state determine which reach the guard. |
| 5.3 Callees and consequences | The buffering path can reset `hbuf`,
writes the entry with `memcpy`, updates length and count, and then calls
`rtw89_fw_h2c_raw_with_hdr()`. Early success matters because
`rtw89_btc_fw_en_rpt()` updates its cached report map on a zero return.
`_fw_set_policy()` likewise updates its cached TDMA and slot settings on
success. [Report-map caller](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:3086) · [Policy
caller](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:3244) |
| 5.4 Reachability | Opening the first mac80211 interface reaches
`drv_start()` → `rtw89_ops_start()` → `rtw89_core_start()` →
`rtw89_btc_ntfy_init()` → `rtw89_btc_fw_set_slots()` → `_send_fw_cmd()`.
Initialization selects macro offload when the chip advertises
`BTC_FEAT_H2C_MACRO`. This establishes a normal device path to the
check. The exact occupancy at any particular interface start is
unverified. [Driver startup](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:6695) · [Feature
gate](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:8756) |
| 5.5 Similar code | The adjacent policy-buffer builder
`_append_slot_v7()` also checks whether the resulting length is
**greater than** its capacity before writing. [Policy-buffer
checks](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/coex.c:2799) |

## Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The Makefile agrees. The checkout has the faulty
comparison at `coex.c:1085` and a 2020-byte array at `core.h:4413`.
[Local array declaration](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.h:4413) |
| 6.2 Backport difficulty | `git apply --check --index --verbose`
accepted all four hunks with line offsets only. I applied the patch to a
temporary copy and compiled the patched `coex.o` against this checkout’s
configured kernel headers. |
| 6.3 Equivalent fixes | The local source still rejects equality. Path-
limited history identified the related direct-send fix, but no local
change correcting this guard. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Scope | **PERIPHERAL** under the requested classification. This is
Realtek Wi-Fi/Bluetooth coexistence logic. The local chip definitions
enable the macro feature on RTL8922D, used by the RTL8922DE and
RTL8922DE-VS PCI entries. [Chip feature mask](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3775) · [PCI driver
entries](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8922de.c:94) |
| 7.2 Activity | The latest 20 local rtw89 history entries include
coexistence updates, firmware fixes, and `86c3125c75d7`, which enabled
RTL8922DE in Kconfig and the Makefile. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the affected RTL8922D-based PCI adapters
with `CONFIG_RTW89_8922DE` enabled and coexistence macro offload active.
[Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/Kconfig:175) |
| 8.2 Trigger | A bufferable command reaches `used + 3 + payload ==
2020`. The result is deterministic. I exercised it from an empty buffer
using the driver’s report-control helper. Field frequency and an
unprivileged trigger remain unverified. |
| 8.3 Severity | **MEDIUM.** The driver silently loses a valid firmware
command and can record it as successful. In a test of 202 alternating
report-map updates, the original code made 201 transport calls, cached
map `0`, and last transmitted map `1`. The patched code made 202 calls
and last transmitted map `0`. The transport was mocked. No hardware
outage, crash, or security impact was established. |
| 8.4 Trade-off | **Targeted benefit, very low regression risk.** The
patch corrects a demonstrated command/state mismatch on a supported
device path. Its behavioral scope is one valid boundary value, and the
oversized case still takes the failure path. |

## Phase 9 — Synthesis

**9.1 Record:** The local defect, supported hardware path, incorrect
success return, reproduced state mismatch, clean application, and
successful object build favor backporting. The limits are the narrow
trigger, unknown field frequency, and lack of a physical-device test.

**9.2 Record:** I applied the six requested criteria against the
checkout’s stable rules. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | The last legal index is 2019.
The patched object builds, and the before/after tests exercise equality
and both neighboring lengths. |
| 2. Fixes a real bug | PASS | The local driver drops a valid command
and updates its report-map cache as though transmission succeeded. |
| 3. Important issue | PASS | Silent loss of device-control state is a
functional correctness issue of medium severity under the local rules. |
| 4. Small and contained | PASS | Three insertions and four deletions in
one driver, with one executable comparison changed. |
| 5. No new feature or API | PASS | The existing command format,
capacity, and interfaces are preserved. |
| 6. Applies to the local tree | PASS | All hunks passed the indexed
applicability check, and the patched translation unit compiled. |

**9.3 Record:** No exception category is needed. This is an ordinary
driver correctness fix.

**9.4 Record:** Backport the commit as written to v7.3.6.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by exact subject on `origin/master` using the
affected file path. Read the full commit message, author, committer, and
trailers. |
| 2 | Inspected `git show --numstat`, all four diff hunks, the local
array and length types, the early return, and the append and send
operations. Confirmed +3/−4 and the last legal index. |
| 3 | Ran line-limited `git blame` in all three files, inspected
`a67bb858ba4d` and `4406b550ae2d`, checked ancestry against release tags
and `HEAD`, and searched path-limited local and upstream file and author
histories. Checked the rtw89 `MAINTAINERS` entry. |
| 4 | Ran `b4 dig -c c43d4f8796dc` and its `-a`, `-w`, and `-m` modes.
Read both saved messages. Direct web fetches failed, and an initial b4
library query lacked configuration. Retried through liblore and verified
the subject and related-series results. Stable-specific searches
remained inconclusive. |
| 5 | Used `git grep` and source inspection to enumerate direct callers,
follow the mac80211 start callback through driver initialization,
inspect the firmware transport and success-dependent cache updates, and
compare nearby capacity checks. |
| 6 | Checked the repository root, `HEAD`, `git describe`, Makefile
version, and tracked-worktree status. Ran the indexed patch check,
applied the diff in a temporary directory, and built `coex.o`. |
| 7 | Read the latest 20 path-limited subsystem commits, the chip
feature masks, PCI entries, Kconfig, and Makefile. Verified RTL8922D
advertises bit 5 and initialization uses that bit to enable the affected
path. |
| 8 | Compiled and ran the original and patched function bodies with a
mocked transport and bounds instrumentation. At totals **2019 / 2020 /
2021**, transport-call counts were **1 / 0 / 0** before and **1 / 1 /
0** after. Checked counters, bytes, length, and guard bytes. Separately
ran the report-map caller from an empty buffer and verified the cached
and last-transmitted maps. |
| 9 | Read the local stable rules and checked the six criteria against
the results above. Physical-device behavior, field frequency, and an
unprivileged exact-fit trigger remain unverified. |

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 2 +-
 drivers/net/wireless/realtek/rtw89/coex.h | 1 -
 drivers/net/wireless/realtek/rtw89/core.h | 4 ++--
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index dea43769e0e44..771432b923342 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -1083,7 +1083,7 @@ static int _send_fw_cmd(struct rtw89_dev *rtwdev, u8 h2c_class, u8 h2c_func,
 			_reset_h2c_macro(btc);
 
 		/* Type:1 byte, Length:2 Bytes, Data:len bytes */
-		if (btc->hbuf_len + len + 3 >= BTC_H2C_MAXLEN) {
+		if (btc->hbuf_len + len + 3 > BTC_H2C_MAXLEN) {
 			rtw89_debug(rtwdev, RTW89_DBG_BTC,
 				    "[BTC], %s():return by MACRO buf full(%d)\n",
 				    __func__, btc->hbuf_len + len + 3);
diff --git a/drivers/net/wireless/realtek/rtw89/coex.h b/drivers/net/wireless/realtek/rtw89/coex.h
index 3e9e1510c44f2..38ffd0eff2c37 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.h
+++ b/drivers/net/wireless/realtek/rtw89/coex.h
@@ -7,7 +7,6 @@
 
 #include "core.h"
 
-#define BTC_H2C_MAXLEN 2020
 #define BTC_TLV_SLOT_ID_LEN_V7 1
 #define BTC_SLOT_REQ_TH 2
 
diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index b6e699f735eb5..c2ee073ea30a2 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -4390,7 +4390,7 @@ struct rtw89_btc_btf_fwinfo {
 };
 
 #define RTW89_BTC_POLICY_MAXLEN 512
-#define BTC_H2C_MAXLENC 2020
+#define BTC_H2C_MAXLEN 2020
 
 struct rtw89_btc {
 	const struct rtw89_btc_ver *ver;
@@ -4411,7 +4411,7 @@ struct rtw89_btc {
 	u32 bt_req_len[RTW89_PHY_NUM];
 
 	u8 policy[RTW89_BTC_POLICY_MAXLEN];
-	u8 hbuf[BTC_H2C_MAXLENC]; /* H2C Macro buffer */
+	u8 hbuf[BTC_H2C_MAXLEN]; /* H2C Macro buffer */
 	u8 hbuf_cnt; /* H2C cmd count in buffer */
 	u8 ant_type;
 	u8 btg_pos;
-- 
2.53.0

