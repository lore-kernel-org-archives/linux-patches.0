Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874521;
	b=Oz89F4WXRkbGJbrl5P7csl9q7kWN2V4ClD8rHr4e0p3LrRlJho0m3vatwsVfcq66CEhm
	 y/s1z+dicrhL3zCUSS4j/9T9YZi38mfayWMhJOsk5be3WF/EgBi9LUNjDGuOsst1eGn1a
	 zk1VTVJJhuqJzQLfT0KuulRv+dYoAb6XPuAniCD4dcpVw1rfSpRFZ8M6ISQ9VBMf4Qrtk
	 E592OtV4AdHXWgZYN1WbEsC/6nbNR2nnSGZDT9Xzbl62UMo8pFnB4RyIa8ebWkj67xBUs
	 4NcXq7uZYjrfRfVeLO6Gr5kMhX2scUcBo0EWwD4Oez4L9AVGpejHN3aWV4xzJCk+bEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=anMbMtxs8NbwCJgSfiqGzT/FPHy6+rGdVmK+HMa9q6c=;
	b=vYK3XFCabczZDxv6DGzLS/IrDfZhs9LKxVEqvldJ9PdkLvHkd/lWTHFyLSaW2nlvbOpq
	 7csVdGqhf0/WGXXGHeSKPTxTeTWKQVgOCqdMrbeR2VBcfQy85UFg7vbaqFAN9K6oaUuNu
	 +7K7UJBGHFf/OpEq4YWbJn7Qc6drcbmkCACtzQRn9Mt8jKs3vZ+KPmMct+seRUhhwZGEF
	 P277lj11akKYLPUcRsDLeX8woX9aQQq5uonBLjLEBmJtbGo7qL/rvfU1QfTbZHA4hGZFz
	 tmQTvr5JrO6OoQsfHsJM+QasV7vzRVKDuOrRCEABAd9Tniy+Hn96ihvf/opuLH7T+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu23gJc4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88D8606F3AB;
	Mon, 21 Dec 2026 17:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu23gJc4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5C11F000DA;
	Mon, 21 Dec 2026 17:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874521;
	bh=anMbMtxs8NbwCJgSfiqGzT/FPHy6+rGdVmK+HMa9q6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lu23gJc4XbglNR34zOOqtMn4VE3g72qn4Qp9AmSG3BPDVrNB68N/UQrkZYazW2n1C
	 CMQC62NCZOetlIGB0DQqlz98n1AVcyRMw/MWG/Wq8fiyGOgUqCPKWQYRVhHFmRStal
	 0Cl0hUt+eCGZdyQsS9/Py2fgwMwfZ8vtWcRq2uAsA0BeD61RmZLDoiOelEuGnfO2k5
	 iJNQ4PzpP2Eo/yCaldgdpo0BiGhQ8RGQJxhWamD739qNqvUm6+hq8kv4aQy9ns+TN9
	 JF4p0RYSsMaQffIcuR1jX1g83qa82DI8T5PGuNmTv2sQBfPXm83p8bTmGkyrh/tKY6
	 8RO6StDNfeaJw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cristian Deluxe <me@cristiandeluxe.dev>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: rtw88: 8703b: complete the card-disable to card-emulation transition
Date: Mon, 21 Dec 2026 12:00:30 -0500
Message-ID: <20261221171316.1184659-715-sashal@kernel.org>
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

From: Cristian Deluxe <me@cristiandeluxe.dev>

[ Upstream commit 43f6347e8bbe947d664f2ec3667c6cb6fb5e447e ]

On an RTL8723CS the driver cannot power the MAC on after a warm reboot:
the power-on sequence waits forever for power ready and probe fails.

  rtw88_8723cs mmc2:0001:1: failed to poll offset=0x6 mask=0x2 value=0x2
  rtw88_8723cs mmc2:0001:1: mac power on failed

trans_carddis_to_cardemu_8703b has a single entry, clearing the hardware
power-down bit. Its sibling trans_carddis_to_cardemu_8723d has six more,
and 8822b and 8822c carry the same SDIO pair: withdraw the SDIO suspend
request on local register 0x86 and wait for the interface to leave the
suspended state, clear the WL suspend bit alongside the power-down bit,
and take the 12H LDO out of sleep mode. The transition is the reverse of
trans_cardemu_to_carddis_8703b, which sets 0x23[4] and asks the
interface to suspend, so with those operations missing neither is ever
undone.

The chip then comes back with the WLAN MAC unpowered while the SDIO
function still enumerates and CMD52 still works, and nothing in the
sequence wakes it. rtw_mac_pre_system_cfg() does not cover it either: it
returns early for 8051 wcpu chips, of which this is one.

It survives a reboot on any board where WL_REG_ON is the only reset the
host has and the chip's rail is not switchable. On the Denver TAQ-102
the pwrseq reset line, the BT enable line, the 32.768 kHz clock and
every switchable PMIC rail were each toggled against a wedged chip and
none of them cleared it, while the vendor driver recovered it every
time.

Take the operations 8723d has and this table lacks. That table's USB-only
and PCI-only entries are left out: this chip has no such variant.

Tested on an RTL8723CS over SDIO: recovers a chip left wedged by a
previous boot, and survives repeated warm reboots and loader-mode flash
cycles.

Signed-off-by: Cristian Deluxe <me@cristiandeluxe.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/178914109042.64584.1377616159988360897@cristiandeluxe.dev
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `43f6347e8bbe` to the checked-out Linux `v7.3.6` tree.** Its
RTL8723CS driver has the exact one-command power transition that left
Wi-Fi unavailable after a warm reboot on the Denver TAQ-102. The fix
restores the SDIO wake sequence, was tested on that hardware, and
applies cleanly without the companion patch.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `wifi: rtw88: 8703b`. The verb is
  “complete.” The stated intent is to bring the chip out of card-disable
  before the driver tries to activate the MAC.
- **1.2 Record:** The complete trailers are `Signed-off-by: Cristian
  Deluxe <me@cristiandeluxe.dev>`, `Acked-by: Ping-Ke Shih
  <pkshih@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and the `Link` below. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, or `Cc` trailers. The
  author describes the hardware test in the body. [Original submission](
  https://patch.msgid.link/178914109042.64584.1377616159988360897@cristi
  andeluxe.dev)
- **1.3 Record:** The author reports that SDIO still enumerated and
  CMD52 worked after warm reboot, but MAC register `0x06` never asserted
  power-ready bit 1. Probe failed. The vendor driver could recover the
  same device. The commit body gives no kernel version. The cover letter
  identifies the test kernel as `7.3.0-rc2` and the board as a Denver
  TAQ-102. [Hardware report and test
  conditions](https://lore.kernel.org/linux-
  wireless/178914109042.64584.1681714272474754544@cristiandeluxe.dev/)
- **1.4 Record:** This is a functional fix. The failed poll, failed
  probe, and recovery of a previously wedged device give a concrete
  before-and-after result.

### Phase 2 — Diff and fix quality

- **2.1 Record:** One hunk changes one static command table,
  `trans_carddis_to_cardemu_8703b[]`, in
  `drivers/net/wireless/realtek/rtw88/rtw8703b.c`. The diff is **29
  insertions and one deletion**. No function changes.
- **2.2 Record:** Previously the transition only cleared MAC `0x05[7]`.
  The replacement executes five operations in order: clear MAC
  `0x05[3,7]`, clear the suspend request at SDIO-local `0x86[0]`, poll
  until `0x86[1]` signals resume-ready, clear MAC `0x05[3,4]`, and clear
  MAC `0x23[4]` to wake the 12H LDO. These run on the normal power-on
  path before the power-ready poll. [Local transition and activation
  sequence](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8703b.c:189)
- **2.3 Record:** The bug is an incomplete hardware power-state
  transition. Two details qualify the commit message. The local disable
  table explicitly sets the LDO sleep bit, but contains no explicit
  write to SDIO `0x86`. Also, “waits forever” describes the hardware’s
  failure to become ready. The driver’s poll is bounded and returns
  `-EBUSY`, which explains the failed probe. [Disable
  table](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8703b.c:198) · [Poll
  implementation](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/mac.c:140)
- **2.4 Record:** All five operations match the local 8723D table’s
  SDIO-applicable entries, field for field and in the same order. The
  interpreter preserves register bits outside each write mask. The
  concrete regression risk is the added resume-ready check on every
  8703B power-on. A device that never asserts that bit will fail at the
  new bounded poll. The sibling sequences and the hardware results
  support taking that risk. [8723D table](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8723d.c:1583) · [Command
  interpreter](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/mac.c:185)

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the entire one-command
  transition to Fiona Klute’s `61a486bcd782`, “wifi: rtw88: Add
  rtw8703b.c.” Release-tag ancestry places its first mainline release at
  `v6.10`. The introducing commit is an ancestor of this checkout.
- **3.2 Record:** There is no `Fixes` tag to follow. Blame independently
  identifies the introducing commit. The RTL8723CS SDIO binding was
  added by `64be03575f9e`.
- **3.3 Record:** Local file history includes the power-control refactor
  `fbb5e1b3637a` and RX/TX fix `a806a8160a0f`. The affected table still
  has its original contents. Upstream, the candidate was patch 1 of 2.
- **3.4 Record:** Path-limited author history identifies Cristian Deluxe
  as the author of both 8703B changes in this series. `MAINTAINERS`
  lists Ping-Ke Shih as the rtw88 maintainer. He acknowledged this
  patch. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:23037)
- **3.5 Record:** The second commit, `73e3b1c94c7d`, restricts a PCIe
  DMA register write in `trans_act_to_lps_8703b[]`. It changes a
  different table and follows the candidate. This fix uses commands and
  register addressing already implemented in `v7.3.6` and applies
  independently.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` found the September 11 submission by author
  and subject after its patch-ID lookup returned a server error. `b4 dig
  -a` returned v1 only. Comparing the mailed and committed hunks
  confirmed identical register operations. Ping-Ke Shih suggested
  describing the vendor-driver origin more directly, confirmed the
  settings matched, and acknowledged the patch. The retrieved thread
  contains no NAK or stable nomination.
  [Submission](https://lore.kernel.org/linux-
  wireless/178914109042.64584.1377616159988360897@cristiandeluxe.dev/) ·
  [Maintainer review](https://lore.kernel.org/linux-
  wireless/e78eb1e6ce404a04a3001b13a1f87002@realtek.com/)
- **4.2 Record:** `b4 dig -w` listed Cristian Deluxe, Ping-Ke Shih,
  `linux-wireless@vger.kernel.org`, and `linux-kernel@vger.kernel.org`.
  The maintainer replied on the thread.
- **4.3 Record:** The author reports recovery of a previously wedged
  RTL8723CS and successful repeated warm reboots and loader-mode flash
  cycles. One board is documented. The cover letter’s 35 hours of
  continuous association was a test of **both patches together**. The
  archive search found no separate reporter. [Test
  report](https://lore.kernel.org/linux-
  wireless/178914109042.64584.1681714272474754544@cristiandeluxe.dev/)
- **4.4 Record:** The cover letter and patch 2 confirm that the
  companion change addresses a PCIe-only write during entry to low
  power. It supplies no part of the wake sequence evaluated here.
  [Companion patch](https://lore.kernel.org/linux-
  wireless/178914109042.64584.11316164845616306056@cristiandeluxe.dev/)
- **4.5 Record:** Direct lore web queries were inaccessible. The b4
  archive backend returned the six-message wireless thread for the
  symptom and series searches. Stable-list searches by subject and by
  `RTL8723CS` plus “warm reboot” returned no match. I found no stable-
  specific nomination or objection in the material retrieved.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The changed object is
  `trans_carddis_to_cardemu_8703b[]`. Its only direct consumer is
  `card_enable_flow_8703b[]`, which runs it immediately before
  `trans_cardemu_to_act_8703b[]`. [Power-on flow](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8703b.c:481)
- **5.2 Record:** The RTL8723CS SDIO ID selects `rtw8703b_hw_spec`,
  whose `pwr_on_seq` selects that flow. Both device probe and the
  mac80211 start callback reach MAC power-on. [SDIO
  binding](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8723cs.c:11) · [Chip
  specification](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8703b.c:1886) · [Start
  callback](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/mac80211.c:53)
- **5.3 Record:** `rtw_mac_power_switch()` selects `chip->pwr_on_seq`.
  `rtw_pwr_seq_parser()` and `rtw_sub_pwr_seq_parser()` filter commands
  by interface and chip cut, issue masked writes, and call
  `rtw_pwr_cmd_polling()`. Both writes and polls honor
  `SDIO_LOCAL_OFFSET`. The 8703B uses an 8051 WLAN CPU, so
  `rtw_mac_pre_system_cfg()` returns before the generic SDIO resume
  handshake. [Power sequencing](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/mac.c:150) · [8051 early
  return](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/mac.c:62)
- **5.4 Record:** The failing probe chain is `rtw_sdio_probe()` →
  `rtw_chip_info_setup()` → `rtw_chip_efuse_info_setup()` →
  `rtw_chip_efuse_enable()` → `rtw_mac_power_on()` →
  `rtw_mac_power_switch()` → sequence parser. The error propagates back
  to probe before `rtw_register_hw()`. Ordinary device enumeration
  reaches the failure without a userspace request. [Probe and
  registration order](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/sdio.c:1381) · [Efuse power-
  on](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/main.c:1919)
- **5.5 Record:** In addition to the full 8723D match, the local 8822B
  and 8822C tables use the same two-command SDIO suspend-request/resume-
  ready handshake. [8822B](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8822b.c:1603) ·
  [8822C](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/rtw8822c.c:4575)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `HEAD` is `1a0388846138`, tagged exactly `v7.3.6`; the
  Makefile also reports `7.3.6`. Both the committed driver file and its
  working copy match `b5e7ae7ebd95a`, the candidate’s preimage.
- **6.2 Record:** `git apply --check --verbose` succeeded on the
  upstream diff with exit status 0. No context adjustment or
  prerequisite backport is needed.
- **6.3 Record:** The local table still contains only the `0x05[7]`
  write. The 8051 preconfiguration path skips the generic handshake, and
  the path-limited history search found no equivalent fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL, hardware-specific.** This is the Realtek
  rtw88 RTL8723CS SDIO driver. Its Kconfig option depends on MMC and
  selects the 8703B chip support. [Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw88/Kconfig:148)
- **7.2 Record:** The subsystem is active. The latest 20 local rtw88
  commits include SDIO, USB, PCI, and shared-core fixes. Blame shows
  that the specific transition under review has retained its original
  contents.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of the RTL8723CS SDIO
  driver on hardware that retains the disabled state across reboot. The
  Denver TAQ-102 is the verified example.
- **8.2 Record:** The observed trigger is a warm reboot with the chip’s
  power state retained. The author also tested loader-mode flash cycles.
  Probe reaches the bug automatically. The available evidence
  establishes neither prevalence across boards nor a direct unprivileged
  trigger.
- **8.3 Record:** **HIGH for affected users.** Probe aborts before
  wireless hardware registration, leaving Wi-Fi unavailable. The cover
  letter reports that disconnecting the battery cleared the wedged
  hardware on the test board. [Hardware
  report](https://lore.kernel.org/linux-
  wireless/178914109042.64584.1681714272474754544@cristiandeluxe.dev/)
- **8.4 Record:** **High benefit on affected hardware, low backport
  risk.** Recovering a device that otherwise stays unusable across
  reboot outweighs the risk of an additional bounded ready check. The
  change is confined to one chip’s table, uses an established sequence,
  and has direct hardware test evidence.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reproduced loss of
  Wi-Fi, a matching local failure path, successful recovery on hardware,
  the maintainer acknowledgment, matching sibling commands, and a clean
  dry-run. The limitations are single-board test coverage and the new
  ready check on every power-on. The exact origin of the retained SDIO
  suspend state is unverified.
- **9.2 Record:** The six requested stable criteria evaluate as follows.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | All five commands match the
8723D SDIO sequence. The author demonstrated recovery and repeated warm
reboots. |
| Fixes a real user-visible bug | PASS | The affected device fails probe
before Wi-Fi registration. |
| Fixes an important issue | PASS | The adapter can remain unusable
across warm reboots. |
| Small and contained | PASS | One file, one static table, 29 insertions
and one deletion. |
| No new feature or API | PASS | The patch uses existing commands to
correct an existing power transition. |
| Applies to this tree | PASS | Exact preimage match and successful `git
apply --check` on `v7.3.6`. |

- **9.3 Record:** The applicable exception category is a hardware-
  specific workaround. The reproduced probe failure also meets the local
  stable rules’ ordinary real-bug criterion. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)
- **9.4 Record:** Backport the candidate unchanged to this checkout. Its
  technical merit stands independently of patch 2.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the Makefile and exact HEAD tag. A path-limited mainline
subject search located `43f6347e8bbe`. `git show` verified the subject,
body, author, and four trailers. Initial sandbox startup failed because
`/tmp` had exhausted its inodes. The repository reads succeeded on
retry. The matching project had no memory directory. |
| 2 | Compared the preimage and postimage blobs and checked `git show
--stat`. Read the enable, disable, and activation tables and the masked-
write and poll implementations. These verified the line count, five
operations, LDO reversal, absence of an explicit disable-table `0x86`
write, and bounded failure behavior. |
| 3 | Ran line-limited `git blame`, inspected the introducing and SDIO-
binding commits, and tested ancestry against `HEAD` and release tags.
`61a486bcd782` is absent from `v6.9` and present in `v6.10` and `HEAD`.
Path-limited file and author logs, the companion diff, and `MAINTAINERS`
verified history, authorship, review role, and dependency independence.
|
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Read the six-message mbox and
compared the mailed and committed hunks. Direct web access failed and
web search returned no results. After initializing b4’s archive client,
the report and series searches retrieved the thread. Both stable-
specific searches returned 404/no match. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source reads traced
the ID binding, probe, interface start, efuse setup, 8051 branch, table
interpreter, and error propagation. A field-by-field comparison verified
the five-command 8723D match and the 8822B/8822C handshake matches. |
| 6 | `git describe --exact-match HEAD`, `git rev-parse`, `git hash-
object`, `git diff HEAD`, path-limited history, and `git apply --check
--verbose` verified the target, identical preimage, and clean
applicability. |
| 7 | Read the rtw88 `MAINTAINERS` and Kconfig entries and the latest 20
local subsystem commits to verify scope and activity. |
| 8 | Cross-checked the author’s hardware results against the local
power-ready poll and probe’s registration order. Severity and risk are
assessments based on those findings. |
| 9 | Read the checked-out stable rules, verified the candidate is
reachable from the mainline ref, and checked the final diff for
whitespace errors. The target source file remained unchanged. |

**Unverified:** I did not build the kernel or independently repeat the
hardware test. Other boards’ behavior, an unprivileged trigger, and the
precise cause of the retained suspend state remain unverified. The
decision rests on the documented hardware failure and recovery, the
matching local code, and the verified patch applicability.

**YES**

 drivers/net/wireless/realtek/rtw88/rtw8703b.c | 30 ++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8703b.c b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
index b5e7ae7ebd95a..956b5093b9af7 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8703b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
@@ -187,11 +187,39 @@ static const struct rtw_pwr_seq_cmd trans_pre_enable_8703b[] = {
 };
 
 static const struct rtw_pwr_seq_cmd trans_carddis_to_cardemu_8703b[] = {
+	/* clear WL suspend enable and HW power down enable */
 	{0x0005,
 	 RTW_PWR_CUT_ALL_MSK,
 	 RTW_PWR_INTF_ALL_MSK,
 	 RTW_PWR_ADDR_MAC,
-	 RTW_PWR_CMD_WRITE, BIT(7), 0},
+	 RTW_PWR_CMD_WRITE, BIT(3) | BIT(7), 0},
+	/* withdraw the SDIO suspend request */
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_WRITE, BIT(0), 0},
+	/* and wait for the interface to leave the suspended state */
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_POLLING, BIT(1), BIT(1)},
+	/* disable WL suspend */
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(3) | BIT(4), 0},
+	/*
+	 * take the 12H LDO back out of sleep mode, which the card-disable
+	 * transition put it into
+	 */
+	{0x0023,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4), 0},
 	{TRANS_SEQ_END},
 };
 
-- 
2.53.0

