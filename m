Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875139;
	b=BO+dic3VFwXbNzzsgZm6RVEwPo+k16VjyV6o2oIqrSydNkAHkM8M9I+4Bn4yiFBtfzbp
	 C/opW6rImcPbsWBglB/Dkbacz7eB309hcwoFKZjxlrU8VA46MhvitAb8qy5xo+wt9PKjT
	 G83FDZIY0D7Lm9RcYhuR+a6wqxp9cuA++r0d/8TLHmj3NMdrEHPVih7sTnCGvLxW9Uk2k
	 XIuLvMXXTV+q72Iwk0Fz4KBXblGmNspEUNOlERMlqxYjbiFG2BkQ4c3Ii+GhMCLwMd/EF
	 B3Q1LJhlJE0Nw8gj1JuFQSoBz3YIGr0ZtTxSo5NBRSSepTtU5GpnkBesR1EBRD42WFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2pwxSK8Xyi41REE3TwopEZrnzARUkn3Z0QmdIU4K91U=;
	b=TAs2tKWF39oEWKXzTcrgAuo7rTR4ZEpkqmIYmH1RkimCz8xnbmWsEJtJveukdsnz93Ny
	 6TMHMOSmgPy1NAcQxZAf7ZPnJq4bZlQlrikA8BYNmstF/otYRTkPJH9fuZO0RvflilFoE
	 DkEGi6KCzsRDI0ocfzhm65UakIavbc/xBWA+a0olaJgRF57aDXcAmzpIiiGepmUAK9viN
	 G1HKxgVgzHIWoTBamQK3+gOHgoSFUrgjQHVv4LoSTjPAjIFf/4Nq7bCSW2dAzpEsivpDp
	 qSDOwYXiAkYJckd/QjlqfTTwhaKNnDCas6MofHsjJpsuPUur/+UlpiZ70Op61PhtFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ0Nxdib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92423608A0E4;
	Mon, 21 Dec 2026 17:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ0Nxdib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331FE1F000DB;
	Mon, 21 Dec 2026 17:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875139;
	bh=2pwxSK8Xyi41REE3TwopEZrnzARUkn3Z0QmdIU4K91U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJ0Nxdib2T04xcSIYa1RxmuPbOpq7V/4avC7E+sTXXAr4+1jyAF8edG59ViRZE8ox
	 R/b55HFGL92XK7EJIlY6uRK1CMG1R2D6YUBHdIuytd/Qd0hu7TtXEBAReYQ0GYspNp
	 O5+lKVsl9nW0Q82crrMjBaXPwb/7c2IkTavQ7s1p7gPn+kbIJ1ayUD/G60NLKU7rTB
	 tGUo0mcwZM+2fWIUBf/+gl4ghP1oqIA1zOxs817uVzSg9K6jVB1yNDP2hor6T133wF
	 7KEr5q84C1ZEwVeTIUwMtq+TQZrz0XV8za1mjpj4NduESEnkHrRzDBtmuZxLLa7uPF
	 kVRACZUqk2SzA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: rtw89: 8852b: update default value for ANA SWR
Date: Mon, 21 Dec 2026 12:06:18 -0500
Message-ID: <20261221171316.1184659-1063-sashal@kernel.org>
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

From: Ping-Ke Shih <pkshih@realtek.com>

[ Upstream commit 0bd0557aefe635e5ffaeca86631362818aa86098 ]

The RTL8852BE randomly card drops on certain platforms. Adjust ANA_SWR
behavior by compensation parameters to stabilize the switching regulator
output to prevent unwanted drop.

Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-15-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `0bd0557aefe6` to the checked-out **Linux
v7.3.6** tree. The rtw89 maintainer reports intermittent loss of the
RTL8852BE card on certain platforms. This tree contains the exact
regulator-setting code the patch changes. The patch applies cleanly, and
the patched driver object compiles. The main regression risk is that
RTL8852BU shares the same power callbacks, while the report names only
RTL8852BE. [Original submission](https://lore-kernel.gnuweeb.org/linux-
wireless/20260909070004.35353-15-pkshih%40realtek.com/)

### Phase 1 — Commit message

- **1.1 Record:** `wifi: rtw89: 8852b` identifies the chip driver. The
  action is “update,” and the stated purpose is to prevent card drops by
  changing the analog switching regulator’s default compensation.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>` and `Link:
  https://patch.msgid.link/20260909070004.35353-15-pkshih@realtek.com`.
  There is no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`,
  `Acked-by`, or stable `Cc` trailer.
- **1.3 Record:** The author attributes random RTL8852BE card drops on
  certain platforms to regulator behavior. The message identifies
  neither a platform model nor a kernel version and gives no reproducer,
  trace, or measurements. [Patch message](https://patch.msgid.link/20260
  909070004.35353-15-pkshih@realtek.com)
- **1.4 Record:** This is a hardware reliability fix beneath a neutral
  subject. The author explicitly identifies an existing user-visible
  failure and the hardware setting intended to correct it.

### Phase 2 — Diff

- **2.1 Record:** `reg.h` changes by `+1/−1` and `rtw8852b.c` by
  `+1/−4`, totaling **2 insertions and 5 deletions**.
  `rtw8852b_pwr_sps_ana()` is the only function modified.
- **2.2 Record:** The header hunk replaces `RTL8852B_RFE_05_SPS_ANA`
  (`0x4A82`) with `RTL8852B_DEFAULT_SPS_ANA` (`0x4F42`). The function
  hunk removes the efuse RFE-type check. Previously, type 5 received
  `0x4A82` and other types skipped this write. Afterward, every
  invocation writes `0x4F42` to `R_AX_SPS_ANA_ON_CTRL2` at `0x0228`.
  [Local register definition](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/reg.h:267) · [Local
  helper](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8852b.c:356)
- **2.3 Record:** The mechanism is hardware regulator compensation. The
  driver uses its existing 16-bit register accessor at the existing
  point in the power sequence.
- **2.4 Record:** The implementation matches the stated intent and
  introduces no allocation, locking, ABI, or error-path changes. Source
  inspection establishes the address, width, value, and scope of the
  write. Electrical behavior across board variants requires hardware
  evidence.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the helper, type-5 guard, register
  definition, and old value to `3ef60f44830a`, first present in mainline
  v6.10. Commit `2c1fc7c24cd4`, first present in v6.11, put the calls at
  their current power-on and power-off sites to restore the setting
  across suspend/resume. Both are ancestors of local `HEAD`. This dates
  the code. The first release to exhibit card drops is unknown.
- **3.2 Record:** The candidate has no `Fixes` target. The original
  type-5 change documents different external components on that module.
  This is a concrete reason to account for board variation when
  assessing the new default.
- **3.3 Record:** The two-file history includes `baef3d5d96d2`, another
  type-5 adjustment. Its diff changes the **digital** regulator at
  `0x0400`. The candidate changes the **analog** regulator at `0x0228`.
  The candidate was submitted in a series and can be applied
  independently.
- **3.4 Record:** The local `MAINTAINERS` file names Ping-Ke Shih as the
  rtw89 maintainer. He also authored the original analog setting and its
  resume correction. His neighboring September 9 commits concern other
  changes, including RTL8851B calibration and firmware scan information.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:23044)
- **3.5 Record:** No missing prerequisite was identified. The register,
  write accessor, helper, and both power callbacks exist locally.
  Applying and compiling this patch alone confirmed source-level
  independence.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v1, patch
  14/15**. `b4 dig -a` found only v1. The archived thread has zero
  direct replies to patch 14. The series-level maintainer reply records
  application to `rtw-next` and gives no hardware test result,
  objection, or stable nomination. [Original posting](https://patch.msgi
  d.link/20260909070004.35353-15-pkshih@realtek.com) ·
  [Thread](https://lore-kernel.gnuweeb.org/linux-
  wireless/20260909070004.35353-11-pkshih%40realtek.com/T/)
- **4.2 Record:** The maintainer sent the patch to `linux-
  wireless@vger.kernel.org`, copying `dian_syuan0116@realtek.com`,
  `echuang@realtek.com`, `phhuang@realtek.com`, and
  `kevin_yang@realtek.com`. The thread provides no independent review or
  test endorsement for patch 14.
- **4.3 Record:** The `Link` points to the submission itself. The author
  reports the card loss directly. I found no separate report
  establishing affected models, user count, recovery procedure, or
  frequency.
- **4.4 Record:** The cover letter groups firmware and hardware updates
  with unrelated MLO and Coverity changes. Patch 13 concerns RTL8851B
  calibration and patch 15 concerns a PHY report register. Neither
  supplies anything needed to apply or compile patch 14. [Series
  thread](https://lore-kernel.gnuweeb.org/linux-
  wireless/20260909070004.35353-11-pkshih%40realtek.com/T/)
- **4.5 Record:** Stable-list mirror searches for the exact subject and
  for `8852be` with `switching regulator` returned no matches. The same
  exact-subject search on the wireless list found the posting. I found
  no stable-specific nomination, objection, or technical reason to omit
  the fix.

### Phase 5 — Code semantics

- **5.1 Record:** The affected function is `rtw8852b_pwr_sps_ana()`. The
  other hunk changes its constant.
- **5.2 Record:** It has two direct callers, `rtw8852b_pwr_on_func()`
  and `rtw8852b_pwr_off_func()`. Both call it at the start of the chip
  power sequence. The 8852B operations table registers both callbacks.
  [Power-on call](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8852b.c:390) · [Power-off
  call](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8852b.c:519) · [Operations
  table](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8852b.c:885)
- **5.3 Record:** The helper’s sole callee is `rtw89_write16()`, which
  dispatches through `rtwdev->io->write16`.
  [Accessor](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.h:8120)
- **5.4 Record:** RTL8852BE PCI probe calls `rtw89_chip_info_setup()` →
  `rtw89_mac_pwr_on()` → `rtw89_mac_power_switch()` → chip power-on
  callback. Normal mac80211 start also reaches it through
  `rtw89_core_start()` → `rtw89_mac_preinit()`. Core stop reaches the
  power-off path. The driver programs the regulator during ordinary
  device operation. [PCI probe](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/pci.c:4817) · [Core
  start](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:6658) · [MAC
  dispatch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/mac.c:1521)
- **5.5 Record:** A driver-wide search found this helper as the sole
  writer using the `R_AX_SPS_ANA_ON_CTRL2` symbol. The adjacent digital-
  regulator helper has its own RFE-specific settings. The RTL8852BE and
  RTL8852BU bindings both select `rtw8852b_chip_info`, so the patch
  changes behavior on both buses. [PCI binding](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8852be.c:73) · [USB
  binding](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8852bu.c:31)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile independently gives `7.3.6`. The checked-
  out helper still contains the type-5 guard and `0x4A82` write.
- **6.2 Record:** `git apply --check --verbose` accepted both hunks. The
  local `rtw8852b.c` blob exactly matches the upstream preimage. The
  header differs elsewhere, but its hunk applies without adjustment. I
  applied the patch to temporary copies and compiled `rtw8852b.o`
  against the checkout’s configured kernel headers.
- **6.3 Record:** The local code and path-limited history show the
  earlier resume and digital-regulator fixes. Neither implements the new
  analog default. The two target files match `HEAD` after verification.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** by scope. This is chip-specific code in
  the Realtek rtw89 wireless driver. The relevant local configurations
  are `CONFIG_RTW89_8852BE` and `CONFIG_RTW89_8852BU`.
  [Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/Kconfig:91)
- **7.2 Record:** The 20 most recent local rtw89 history entries include
  active USB, firmware, coexistence, and power-management work. Line
  blame separately establishes that the analog setting predates those
  changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The reported beneficiaries are RTL8852BE users on
  affected platforms. The implementation also reaches RTL8852BU and all
  RFE types using those callbacks. A corresponding USB failure or
  benefit is unverified.
- **8.2 Record:** The register programming runs on the verified probe
  and power paths. The author describes the **drop** as intermittent.
  Its precise trigger and rate are unknown. I found no evidence of an
  unprivileged action that reliably induces it.
- **8.3 Record:** **HIGH for affected users.** Losing the wireless card
  interrupts use of that adapter. The report establishes a device-
  availability failure and gives no evidence of a kernel crash,
  corruption, or security impact.
- **8.4 Record:** **High benefit on affected machines, low integration
  risk, and residual hardware risk.** Two small hunks implement the
  maintainer’s correction through an existing register write. The
  material uncertainty is how the new default behaves on previously
  unprogrammed RFE types and on USB hardware.

### Phase 9 — Stable decision

- **9.1 Record:** The case for inclusion is the maintainer-reported loss
  of a working adapter, the matching local power sequence, the narrow
  change, and successful standalone application and compilation. The
  case for caution is the broader hardware scope and lack of published
  before-and-after hardware results.
- **9.2 Record:** The six requested checks are below. The local stable
  rules explicitly include hardware quirks among qualifying user-visible
  fixes. [Stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **FAIL** on hardware-test evidence |
The register operation matches the maintainer’s description and
compiles. No available result verifies card-drop prevention on hardware.
|
| Fixes a real user-visible bug | **PASS** | The rtw89 maintainer
reports intermittent RTL8852BE card loss. |
| Important issue | **PASS** | The affected user loses use of the Wi-Fi
adapter. |
| Small and contained | **PASS** | Two insertions and five deletions
across one constant and one chip-specific helper. |
| No new feature or API | **PASS** | Only the regulator value and the
condition for writing it change. |
| Applies to this checkout | **PASS** | Both hunks apply cleanly and the
patched driver object builds. |

- **9.3 Record:** The qualifying category is a **hardware workaround**
  for an existing supported device.
- **9.4 Record:** The reported device loss warrants the localized power-
  setting correction in v7.3.6. The recommendation rests on the
  maintainer’s report, the verified local call paths, and the clean
  backport. Hardware efficacy remains the qualification on that
  recommendation.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on named upstream refs with file-limited
Git searches. `git show` verified the author, commit body, and complete
trailers. The matching project directory had no memory index. |
| 2 | `git show --numstat --patch` verified both hunks and line counts.
Local source searches confirmed the register address, old constant,
guard, and write width. |
| 3 | Range-limited `git blame`, historical `git show`, and `git merge-
base --is-ancestor` dated the old setting and both call sites. Path-
limited file, function-name, and author histories plus `MAINTAINERS`
established the related changes and authorship. A subsequent upstream
search of the two files found no correction to the new constant. |
| 4 | `b4 dig -c`, `-a`, `-w`, and `-m` identified the exact posting,
v1, recipients, cover letter, and replies. Direct lore web requests
returned HTTP 403. The downloaded b4 thread and public mirror supplied
the messages. A local `lei` attempt failed on temporary storage, and a
direct stable archive query returned 404. The mirror explicitly reported
no search results and returned the known wireless posting as a positive
control. |
| 5 | Semcode was unavailable. `rg` and direct source reads traced the
helper, callers, MAC dispatch, probe/start/stop paths, I/O accessor, and
PCI/USB bindings. An initial lookup included a nonexistent `hci.h` path.
The accessor was verified in `core.h`. |
| 6 | `git describe`, `git rev-parse`, Makefile inspection, blob
comparison, `git diff`, and `git apply --check` verified the target and
applicability. Sandbox startup and the first isolated build attempt
encountered exhausted `/tmp` inodes. The retry used workspace temporary
storage and produced an x86-64 relocatable `rtw8852b.o`. The checkout’s
`.config` disables rtw89, so this was an explicit object build. |
| 7–8 | Read the rtw89 Kconfig, Makefile, bindings, and 20-entry
subsystem history. Compared the actual shared-code scope with the
narrower device named in the submission to assess benefit and regression
risk. |
| 9 | Checked the local stable rules against the verified diff, history,
archive, and build result. **Unverified:** affected platform models and
user count, first occurrence of the drops, exact trigger, electrical
measurements, and runtime results across PCI/USB and RFE variants. |

**YES**

 drivers/net/wireless/realtek/rtw89/reg.h      | 2 +-
 drivers/net/wireless/realtek/rtw89/rtw8852b.c | 5 +----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/reg.h b/drivers/net/wireless/realtek/rtw89/reg.h
index 53d0c8e92831d..43987b79cd5d3 100644
--- a/drivers/net/wireless/realtek/rtw89/reg.h
+++ b/drivers/net/wireless/realtek/rtw89/reg.h
@@ -265,7 +265,7 @@
 #define R_AX_SPSANA_ON_CTRL1 0x0224
 
 #define R_AX_SPS_ANA_ON_CTRL2 0x0228
-#define RTL8852B_RFE_05_SPS_ANA 0x4A82
+#define RTL8852B_DEFAULT_SPS_ANA 0x4F42
 
 #define R_AX_WLAN_XTAL_SI_CTRL 0x0270
 #define B_AX_WL_XTAL_SI_CMD_POLL BIT(31)
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852b.c b/drivers/net/wireless/realtek/rtw89/rtw8852b.c
index 356623341f65f..c3c53a6b81191 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852b.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852b.c
@@ -355,10 +355,7 @@ static const u8 rtw89_btc_8852b_bt_rssi_thres[BTC_BT_RSSI_THMAX] = {50, 40, 30,
 
 static void rtw8852b_pwr_sps_ana(struct rtw89_dev *rtwdev)
 {
-	struct rtw89_efuse *efuse = &rtwdev->efuse;
-
-	if (efuse->rfe_type == 0x5)
-		rtw89_write16(rtwdev, R_AX_SPS_ANA_ON_CTRL2, RTL8852B_RFE_05_SPS_ANA);
+	rtw89_write16(rtwdev, R_AX_SPS_ANA_ON_CTRL2, RTL8852B_DEFAULT_SPS_ANA);
 }
 
 static void rtw8852b_pwr_sps_dig_off(struct rtw89_dev *rtwdev)
-- 
2.53.0

