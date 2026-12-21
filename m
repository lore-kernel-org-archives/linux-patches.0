Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875296;
	b=rrH4mwd4bh++x3rn6CQtyWrCBG4JzzL+EZTv+WsmVxHEwF/kztErvHBnVavvIFD5m9DZ
	 6YUfLYvbqC/5rkLf1AGP1/z5oW92tBTY2jOR06bxpEi8QfYrNgMks+KH7ac6Wf1KbU4oo
	 ze+Yz6r3CHl9yPZLZyiMiM8YL5xV+CYq7AqpiAaTtJt7HcURCPCeLBkaAiGVzOvkQ1dBo
	 L8JrNU53kZiL0upfi2XO99IqRVPEsVHv8sw+kt7QEOVCsomPLrYvcQ75qPgyxa8gM3vBe
	 Pz6eyz22AinWgedAReO1uaey3A/N8WYZVqnYag1jDCPN3kqRSUg0mjUDNygd4ZmxVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ot7iwSghqjory/opTKSK2/1adbXpWs6Uda39T0UJsh8=;
	b=mZWl5KKV7QfnCnyAwAl7cGNI11iYOAvjfRxqr2glaR0/L9JSkrhgpjOeVXZNjMET4Na5
	 2cCath03baz1bp7dRiUgQCSAOVtaY5lAC8yP9J/5nE3sLMuBeL/gCcRxRGHCR8rZjGlTq
	 XCcF6v6pYPodcH31Bxp7or0BP9RVe8WBLaKweff/rOIdjYh17WKcZtFgUFIyn1soWowdd
	 c5gIScE4Hl2/VivXImvRmOgFiLtE6HI2UY1GbJrvHXVAPWaOIYuuqQWMQNHk8I7RRrtr4
	 /kgKTuOK81mtRSXUPPvPb7ANRIMf7wOg7v2gSlEW5ncucd+bJ5ag8RzAWotG2O/1IFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDIhUuCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7F860D51C3;
	Mon, 21 Dec 2026 17:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDIhUuCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99381F000DC;
	Mon, 21 Dec 2026 17:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875296;
	bh=ot7iwSghqjory/opTKSK2/1adbXpWs6Uda39T0UJsh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PDIhUuCHjX5QSr41CJqrRTZPiKikQPyoCVDVKa3JWyFwIULZ8yN6kcZHSu3FN4ZYy
	 OFS4+EvunPdVKzs77e4aE2FvarrFfC2Vvie1j9pjrhFlTzNITHJI9a3OfPD7kzvVf/
	 z6EsnQ2gq/enALEN9OV5x7fqg3HpgP0N2rpsaA+82IWaJqLGCgdf7WLw7W/xGiPjic
	 96Qat+x2/wmIc3v87UsUdZ6/bOYisHv5b5I2o/mSicsQQblA/UQei1RMncoV+7hMJ4
	 tvncS8UbWsjXQ+yATMP3SCu1W7hwHpQBC9OcGSfVGcyalJM4hlXMJ14C2B4dEgA+Qy
	 4vOmmqOUtxynw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mm81x: copy new sband for each module
Date: Mon, 21 Dec 2026 12:07:36 -0500
Message-ID: <20261221171316.1184659-1141-sashal@kernel.org>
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

From: Lachlan Hodges <lachlan.hodges@morsemicro.com>

[ Upstream commit 4ec869de9c62ff34db1a31fca84c096961175035 ]

the sband information existed as a single static struct and was
directly modified in place by both the stack and the driver. If the
regdom was ever changed to 00 where all the S1G channels are NO_IR
and a bus module then removed, these flags would remain even after
changing the regdom and prevent channels from being used.

Instead, make sure we copy the sband each time we init our mac80211
hw such that when a bus module is removed the state is reset and
flags don't persist.

Link: https://patch.msgid.link/20261007050000.127009-4-lachlan.hodges@morsemicro.com
Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4ec869de9c62` to the checked-out Linux v7.3.6 tree
(`1a0388846138e`).** On this tree, MM81x gives each wireless device the
same writable channel table. When a device registers again, cfg80211 can
save restrictions left by the previous registration as permanent
hardware restrictions. The patch gives each device a fresh band and
channel table. It applies cleanly, builds against v7.3.6, and passes a
focused test that demonstrates the stale state with the original code.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: mm81x`. Action `copy`. The intent is
  to initialize private S1G band state for each mac80211 hardware
  registration.
- **1.2 Record:** The commit has two trailers. `Signed-off-by: Lachlan
  Hodges <lachlan.hodges@morsemicro.com>` and `Link: https://patch.msgid
  .link/20261007050000.127009-4-lachlan.hodges@morsemicro.com`. It has
  no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailer. [Original submission](https://patch.msgid.link/20
  261007050000.127009-4-lachlan.hodges@morsemicro.com)
- **1.3 Record:** The author describes channels retaining `NO_IR` after
  regulatory domain `00`, bus-module removal, and a subsequent domain
  change. The stated cause is that the stack and driver both modify
  static storage. The message gives the sequence and symptom, with no
  kernel version, crash trace, or separate bug report.
- **1.4 Record:** This is a functional fix despite the subject’s neutral
  wording. The copy changes the lifetime of regulatory flags and
  firmware capability bits. The series cover letter also identifies
  shared band state as a bug. [Series cover letter](https://patch.msgid.
  link/20261007050000.127009-1-lachlan.hodges@morsemicro.com)

## Phase 2 — Diff

- **2.1 Record:** One file,
  `drivers/net/wireless/morsemicro/mm81x/mac.c`, with **37 additions and
  10 deletions**. The patch changes two static objects and four existing
  functions, and adds one private helper.
- **2.2 Record:** Hunks 1–2 make the 26-channel array and band
  descriptor read-only templates and remove the shared channel pointer
  and count from the descriptor. Hunks 3–4 use the current device’s band
  for firmware-response sizing, bounds checking, and channel updates.
  Hunk 5 directs capability writes to that device’s band. Hunk 6 removes
  the global band assignment from `mm81x_mac_config_hw()`. Hunk 7 adds
  `mm81x_mac_set_sband()`, which copies both objects and publishes the
  pointer after both allocations succeed. Hunk 8 calls it before scan
  and timer initialization and before `ieee80211_register_hw()`.
- **2.3 Record:** The bug is a lifetime and ownership error.
  `wiphy_register()` copies each channel’s current `flags` into
  `orig_flags`. Regulatory processing subsequently starts from
  `orig_flags`. Reusing the array can therefore turn a temporary
  restriction into the baseline for the next device. Copying only the
  outer band would leave this bug intact. [Registration
  snapshot](/home/sasha/linux-cve/net/wireless/core.c:1101) ·
  [Regulatory baseline](/home/sasha/linux-cve/net/wireless/reg.c:1954)
- **2.4 Record:** The change preserves the firmware-response bound and
  the original channel defaults. Its new failure mode is `-ENOMEM`
  during registration. Neither allocation failure publishes a partial
  band. Both allocations are device-managed, and the driver core
  releases managed resources on probe failure and unbind. [Managed copy
  helper](/home/sasha/linux-cve/include/linux/device/devres.h:82) ·
  [Device cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the writable array, band descriptor,
  and wiphy assignment to `b1906cea00b02`, “wifi: mm81x: add mm81x Wi-Fi
  HaLow driver.” It is an ancestor of local `HEAD` and `v7.3-rc1`, and
  was absent from the preceding release. The bug dates to the driver’s
  introduction in the v7.3 development cycle.
- **3.2 Record:** There is no `Fixes` trailer to follow. Blame, the
  introducing commit, and ancestry independently establish local
  applicability.
- **3.3 Record:** Local commit `9565748578648` added the response-count
  validation that the candidate preserves. Other local `mac.c` changes
  concern beaconing, timer teardown, and allocation cleanup. None gives
  the band per-device storage.
- **3.4 Record:** Lachlan Hodges is a listed MM81x maintainer and
  authored the original driver. Path-limited author history also shows
  his work on beacon handling, receive processing, and monitor mode.
  [MM81x maintainer entry](/home/sasha/linux-cve/MAINTAINERS:18398)
- **3.5 Record:** The two earlier series commits, `48d051024430f` and
  `71a6d9ba64ddb`, are outside local `HEAD`. The firmware bounds check
  and both managed allocation helpers are present. Applying and building
  the candidate alone verified that neither earlier series patch is
  required.

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` found v1, patch 3/3, posted October 7, 2026.
  The exact patch-ID lookup returned a server error. The author-and-
  subject fallback found the submission matching the commit’s `Link`.
  `b4 dig -a` and the cover-thread revision check found only v1. The
  retrieved thread contains the cover and three patches, with no review
  replies, objections, or stable nomination. [Patch
  thread](https://lore.kernel.org/linux-
  wireless/20261007050000.127009-4-lachlan.hodges@morsemicro.com/)
- **4.2 Record:** `b4 dig -w` identified Lachlan Hodges, co-maintainer
  Dan Callaghan, listed reviewer Arien Judge, and `linux-
  wireless@vger.kernel.org` as recipients. The thread provides no
  independent review or test endorsement.
- **4.3 Record:** The link leads to the patch itself. A lore search for
  `mm81x`, `NO_IR`, and `regdom` returned this series. The maintainer’s
  account is the available report. The number of affected users is
  unverified.
- **4.4 Record:** Patch 1 passes the station to mac80211 on receive.
  Patch 2 adds monitor mode. Comparing the posted and committed diffs
  found one substantive difference in patch 3: the commit also converts
  the intervening firmware-response bounds check to `sband->n_channels`.
  That check exists on local `HEAD`. Use the committed diff. [Series](ht
  tps://patch.msgid.link/20261007050000.127009-1-
  lachlan.hodges@morsemicro.com)
- **4.5 Record:** The exact-subject stable archive query returned no
  match. A broader query returned two v7.3.6 release messages about
  other changes. I found no stable-specific nomination, objection, or
  technical reason to exclude this fix.

## Phase 5 — Code semantics

- **5.1 Record:** The affected functions are
  `mm81x_mac_check_fw_disabled_chans()`, `mm81x_mac_caps_init()`,
  `mm81x_mac_config_hw()`, `mm81x_mac_register()`, and the new
  `mm81x_mac_set_sband()`.
- **5.2 Record:** USB and SDIO probes call `mm81x_core_register()`,
  which calls `mm81x_mac_register()`. Registration calls
  `mm81x_mac_config_hw()` and, with the patch, `mm81x_mac_set_sband()`.
  `mm81x_mac_restart()` calls both the capability initializer and the
  firmware channel checker. Restart is reached from the regulatory
  notifier and the interface-add path. [USB probe](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/usb.c:784) · [SDIO
  probe](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/sdio.c:559) · [Core
  registration](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/core.c:108) ·
  [Restart](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/mac.c:2112)
- **5.3 Record:** `mm81x_mac_set_sband()` uses `devm_kmemdup()` and
  `devm_kmemdup_array()`. The firmware checker calls
  `mm81x_cmd_get_disabled_channels()` and `ieee80211_get_channel_khz()`
  and modifies channel flags. The capability initializer writes
  firmware-derived bits into `s1g_cap`. `ieee80211_register_hw()`
  ultimately calls `wiphy_register()`. [Firmware channel
  updates](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/mac.c:262) · [Capability
  writes](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/mac.c:338) · [mac80211
  registration](/home/sasha/linux-cve/net/mac80211/main.c:1630)
- **5.4 Record:** The failure is visible to userspace. nl80211 exports
  `NO_IR` and `DISABLED` channel flags. Its scan handler skips disabled
  channels and returns `-EINVAL` when none remain. One qualification
  matters: the author reports `NO_IR` under `00`; the kernel’s built-in
  `00` fallback has no S1G rule and can set `DISABLED` instead. Either
  flag can be carried into the next registration. The scan failure is
  specifically verified for `DISABLED`. [Built-in world
  domain](/home/sasha/linux-cve/net/wireless/reg.c:233) · [Unmatched-
  channel handling](/home/sasha/linux-cve/net/wireless/reg.c:2018) ·
  [nl80211 flags](/home/sasha/linux-cve/net/wireless/nl80211.c:1404) ·
  [Scan failure](/home/sasha/linux-cve/net/wireless/nl80211.c:11408)
- **5.5 Record:** There is a local precedent. `mt76_init_sband()` makes
  a device-managed copy of its channel array before assigning it to the
  band. In the patched MM81x source, references to the global templates
  are confined to initialization. [mt76 band
  initialization](/home/sasha/linux-
  cve/drivers/net/wireless/mediatek/mt76/mac80211.c:318)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`. This checkout
  still assigns `&mors_band_s1ghz` directly to each wiphy, and the
  descriptor still points at the writable global channel array. [Channel
  array](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/mac.c:83) · [Global
  assignment](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/mac.c:2292)
- **6.2 Record:** All eight committed hunks passed `git apply --check
  --verbose` with line offsets only. In a temporary copy of the local
  driver, the patch applied with zero fuzz and Kbuild produced
  `mm81x_core.o`, `mm81x_usb.o`, and `mm81x_sdio.o`. No source
  adjustment was needed.
- **6.3 Record:** Path-limited history searches and inspection of the
  live assignment found no equivalent fix. The local firmware validation
  commit protects the response length and leaves band ownership shared.

## Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in reach. This is the Morse Micro Wi-Fi
  HaLow driver. The failure can affect the entire radio for its users,
  but the patch changes only the driver’s `mac.c`. [Driver
  configuration](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/Kconfig)
- **7.2 Record:** The subsystem is active. Local history since
  introduction includes firmware, SDIO, receive-framing, timer, beacon,
  and bounds-check fixes. The shared band assignment survived those
  changes.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of MM81x hardware
  through USB or SDIO. Both transports select the same driver core,
  which owns `mac.o`. [Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/Kconfig) · [Driver
  Makefile](/home/sasha/linux-
  cve/drivers/net/wireless/morsemicro/mm81x/Makefile)
- **8.2 Record:** The trigger requires a restrictive channel state
  followed by another registration while the core’s static storage
  survives. The sequence requires no timing race. For the explicit
  administrative path, a regulatory request requires `CAP_NET_ADMIN` and
  module removal requires `CAP_SYS_MODULE`. Field frequency is
  unverified. [Regulatory command](/home/sasha/linux-
  cve/net/wireless/nl80211.c:20002) · [Netlink permission
  check](/home/sasha/linux-cve/net/netlink/genetlink.c:1182) · [Module-
  removal permission check](/home/sasha/linux-
  cve/kernel/module/main.c:812)
- **8.3 Record:** **HIGH functional impact for the affected radio.**
  Stale restrictions can survive a move to a domain that permits the
  channels. If every S1G channel retains `DISABLED`, a scan has no
  eligible frequency. The evidence establishes loss of wireless
  functionality. It does not establish a kernel crash or security
  impact.
- **8.4 Record:** **High benefit for affected devices, low regression
  risk.** The patch adds two allocations per hardware registration and
  retains the channel count, firmware bound, and regulatory processing.
  A focused test with the actual setup code and kernel types observed
  stale flags and capabilities with the old assignment, clean defaults
  with the new helper, and correct handling of either allocation
  failure. The test used an allocator substitute and did not exercise
  physical hardware.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a verified local
  ownership bug, a user-visible failure path, maintainer authorship,
  independent application of the series member, successful driver-object
  builds, and a before/after test. The costs are two registration-time
  allocations. The remaining uncertainties are physical-device behavior
  with the reporter’s regulatory database, field prevalence, and
  independent hardware testing.
- **9.2 Record:** The checklist below uses the checked-out [stable
  kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:5).

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | The patch copies both levels
of mutable storage. Local builds and the focused ownership and
allocation-failure test passed. |
| 2. Fixes a real user bug | PASS | Re-registration can preserve old
restrictions in `orig_flags`; nl80211 exposes and acts on those flags. |
| 3. Important issue | PASS | Loss of usable channels can prevent
scanning on the affected radio. |
| 4. Small and contained | PASS | One driver file, +37/−10. Counting
both additions and removals, the standard three-line-context rendering
has 102 hunk lines. The identical change has 86 with two context lines
and also passes `git apply --check`. |
| 5. No new feature or API | PASS | The helper is private. The patch
changes storage ownership without adding a userspace or driver API. |
| 6. Applies to the local tree | PASS | All eight hunks apply to v7.3.6.
The patched core and transport objects build. |

- **9.3 Record:** No exception is needed. This qualifies as an ordinary
  driver correctness fix.
- **9.4 Record:** Backport the committed change on its own to the
  checked-out tree. The receive and monitor-mode patches are
  unnecessary.

## Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Read the full Git commit and trailers, then compared them with the
supplied message and archived submission. The subject, mechanism,
author, sign-off, and link match. |
| 2 | Inspected the preimage and postimage blobs, `git diff-tree`,
`--numstat`, and all eight hunks. Traced both managed allocations,
publication order, and driver-core cleanup. |
| 3 | Ran line-limited blame, inspected the introducing and bounds-check
commits, checked ancestry, and searched path-limited file and author
history. Confirmed the introduction, local validation dependency, and
maintainer role. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, then fetched the
cover thread with `b4 mbox -c`. Both mailboxes contained the same four
messages. Compared the posted and committed diff lines. Direct web
access to lore failed, but b4 recovered the thread and archive queries
returned the two unrelated stable release messages. |
| 5 | Semcode was unavailable. Source searches and function reads traced
both bus probes, registration, restart, regulatory updates, flag export,
and scan rejection. Checked the analogous mt76 implementation. |
| 6 | Verified the release using `git describe`, the Makefile, and
`HEAD`. Checked patch application, applied it to a temporary driver
copy, built the three objects against the prepared v7.3.6 tree, and
verified that the checked-out driver file remained unchanged. |
| 7 | Read `MAINTAINERS`, Kconfig, the driver Makefile, and path-limited
subsystem history. Confirmed ownership, transport scope, and recent
activity. |
| 8 | Inspected the privilege checks and ran the before/after ownership
test. The old code retained the injected restrictions and capability
bit. The patched helper returned clean defaults and left the band
unpublished when either allocation failed. **Unverified:** physical
MM81x reproduction, field frequency, and the reporter’s exact regulatory
database. |
| 9 | Checked the local stable rules, upstream commit ancestry, diff
size with two and three context lines, and clean applicability of both
renderings. |

**YES**

 drivers/net/wireless/morsemicro/mm81x/mac.c | 47 ++++++++++++++++-----
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/morsemicro/mm81x/mac.c b/drivers/net/wireless/morsemicro/mm81x/mac.c
index 9818cb2c59e6b..c98abd5a936df 100644
--- a/drivers/net/wireless/morsemicro/mm81x/mac.c
+++ b/drivers/net/wireless/morsemicro/mm81x/mac.c
@@ -83,7 +83,7 @@
 	.max_power = 30,					\
 }
 
-static struct ieee80211_channel mors_s1ghz_channels[] = {
+static const struct ieee80211_channel mors_s1ghz_channels[] = {
 	CHANS1G(1, 902, 500, IEEE80211_CHAN_S1G_NO_PRIMARY),
 	CHANS1G(3, 903, 500, 0),
 	CHANS1G(5, 904, 500, 0),
@@ -114,11 +114,9 @@ static struct ieee80211_channel mors_s1ghz_channels[] = {
 
 /* clang-format on */
 
-static struct ieee80211_supported_band mors_band_s1ghz = {
+static const struct ieee80211_supported_band mors_band_s1ghz = {
 	.band = NL80211_BAND_S1GHZ,
 	.s1g_cap.s1g = true,
-	.channels = mors_s1ghz_channels,
-	.n_channels = ARRAY_SIZE(mors_s1ghz_channels),
 	.bitrates = NULL,
 	.n_bitrates = 0,
 	.s1g_cap.cap[4] = 0x80 /* STA type sensor only for AP & STA */
@@ -268,8 +266,10 @@ static void mm81x_mac_check_fw_disabled_chans(struct ieee80211_hw *hw)
 	u32 i;
 	struct mm81x *mors = hw->priv;
 	struct host_cmd_resp_get_disabled_channels *resp;
+	struct ieee80211_supported_band *sband =
+		hw->wiphy->bands[NL80211_BAND_S1GHZ];
 	u32 resp_len = sizeof(struct host_cmd_disabled_channel_entry) *
-			       ARRAY_SIZE(mors_s1ghz_channels) +
+			       sband->n_channels +
 		       sizeof(*resp);
 
 	resp = kzalloc(resp_len, GFP_KERNEL);
@@ -282,13 +282,13 @@ static void mm81x_mac_check_fw_disabled_chans(struct ieee80211_hw *hw)
 	if (ret)
 		goto out;
 
-	if (le32_to_cpu(resp->n_channels) > ARRAY_SIZE(mors_s1ghz_channels)) {
+	if (le32_to_cpu(resp->n_channels) > sband->n_channels) {
 		ret = -EINVAL;
 		goto out;
 	}
 
-	for (i = 0; i < ARRAY_SIZE(mors_s1ghz_channels); i++) {
-		struct ieee80211_channel *ch = &mors_s1ghz_channels[i];
+	for (i = 0; i < sband->n_channels; i++) {
+		struct ieee80211_channel *ch = &sband->channels[i];
 
 		if (ch->flags & IEEE80211_CHAN_DISABLED)
 			continue;
@@ -341,7 +341,8 @@ static int mm81x_tx_h_get_max_bw(struct mm81x *mors)
 static void mm81x_mac_caps_init(struct mm81x *mors)
 {
 	struct mm81x_fw_caps *fw_caps = &mors->fw_caps;
-	struct ieee80211_sta_s1g_cap *s1g = &mors_band_s1ghz.s1g_cap;
+	struct ieee80211_sta_s1g_cap *s1g =
+		&mors->hw->wiphy->bands[NL80211_BAND_S1GHZ]->s1g_cap;
 
 #define __FW_CAP_N(_n, _cap, _bit)                \
 	do {                                      \
@@ -2309,7 +2310,6 @@ static void mm81x_mac_config_hw(struct mm81x *mors)
 	for (i = 0; i < NUM_NL80211_BANDS; i++)
 		hw->wiphy->bands[i] = NULL;
 
-	hw->wiphy->bands[NL80211_BAND_S1GHZ] = &mors_band_s1ghz;
 	hw->wiphy->interface_modes = BIT(NL80211_IFTYPE_AP) |
 				     BIT(NL80211_IFTYPE_STATION);
 	hw->wiphy->reg_notifier = mm81x_reg_notifier;
@@ -2383,6 +2383,28 @@ static void mm81x_mac_stale_tx_status_timer_init(struct mm81x *mors)
 	timer_setup(&mors->stale_status.timer, mm81x_stale_tx_status_timer, 0);
 }
 
+static int mm81x_mac_set_sband(struct mm81x *mors)
+{
+	struct ieee80211_supported_band *sband;
+
+	sband = devm_kmemdup(mors->dev, &mors_band_s1ghz, sizeof(*sband),
+			     GFP_KERNEL);
+	if (!sband)
+		return -ENOMEM;
+
+	sband->channels = devm_kmemdup_array(mors->dev, mors_s1ghz_channels,
+					     ARRAY_SIZE(mors_s1ghz_channels),
+					     sizeof(*mors_s1ghz_channels),
+					     GFP_KERNEL);
+	if (!sband->channels)
+		return -ENOMEM;
+
+	sband->n_channels = ARRAY_SIZE(mors_s1ghz_channels);
+	mors->hw->wiphy->bands[NL80211_BAND_S1GHZ] = sband;
+
+	return 0;
+}
+
 int mm81x_mac_register(struct mm81x *mors)
 {
 	int ret;
@@ -2397,6 +2419,11 @@ int mm81x_mac_register(struct mm81x *mors)
 		return ret;
 
 	mm81x_mac_config_hw(mors);
+
+	ret = mm81x_mac_set_sband(mors);
+	if (ret)
+		return ret;
+
 	mm81x_mac_hw_scan_init(mors);
 	mm81x_mac_stale_tx_status_timer_init(mors);
 
-- 
2.53.0

