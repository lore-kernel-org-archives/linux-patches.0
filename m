Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874845;
	b=r5odcwxjbE79vJRCWOXclWBrWMG3OlH3uvZguNZgKrVSb4Wm45zz3KW2xQeirjpkrTz+
	 NBXH1Z8D/OJjPARvGD5q4UsaLVrCmMyPcnAssIijRWG9mEbt8S9gSFxqAHVtDEisMlUM2
	 xFGKZQyHOIJWMtv2Rj8WqvAzkmqjPM9Qu9ryDuPU5mD91QJiOCziSs0YQGp/BOuT7ivGL
	 Al2tLWu/j1P9UtismKf4WZ+7bCPFUWROP/7w7uLPGWXnH80V90YZd65gzmXY2o3zUYnPx
	 0ukmdAycw9OBia6gDwvXQ4NLx3KjqHjCfzv5wVjH/2LOIB36UnI50tTb7WhYiKwdVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XBnr0cA85j2t97ZvXi7ErxZ1etlRyOdPF+wuk6+u6EA=;
	b=Ha2L0lckPAJ0/UZQJeaYPYcp4Ugn+9ZDEfZNAvYxmEQ2o+WFoKqQ+fQ9lXN3T0hNv7RJ
	 5GepjXPtjvKI6HQCVvT55u1voh8VNcoDyK6c35Xt5YbQZf226mZnuOvL+pkerKG9pGJvS
	 ts7dUYsJ0rmvo2vzyzBJnCbLyn8IseUL8crH8Yb8ymfrFifJytO4vpWFa/gp1S7I8+/jn
	 WBnp1Mau/r+mM01XDgFzQLt6BwA+94rkCAYliD3qGDhPUmb7XlSzJetqYDbxAGazUlFnh
	 YLeO1zV33MUgcrC+ul9HEc1Eh8bhBfy1ObESDT7dy4ytydxRyO1sSJF5AjqSTFWIMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs+KJCnm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B666154650;
	Mon, 21 Dec 2026 17:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs+KJCnm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566F71F000D9;
	Mon, 21 Dec 2026 17:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874844;
	bh=XBnr0cA85j2t97ZvXi7ErxZ1etlRyOdPF+wuk6+u6EA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fs+KJCnmrf9hYRZ09yTAY3iYm7NbGB+vQoupjnz8s+8K4RHBxmRR8EmFjPf9TZZc8
	 BAt7kNiZ3AJYQcmlcX1VCRhJhye2+88nExeVkdeqHVmkGiGcu/O0prw7JBNwlGob3H
	 I9/tnCT8ZSEhAUmw7lqLzPYvNMsnKbisEh5vwBFKeW+ZFD8CJ6yQPFs1W1EGWxV+I2
	 Z0iVmUBivv84HNEHI0qcBPP/X6JHHXcdF34wAvH2m+2T9wAg8yGGvvYl8sWIpvRICJ
	 MgKayC78FvNN0E82ut2liqv6CXBeAw2aNrFRQ4xfltqSpZCCQEGA/gb6u9ZVjCJwFT
	 avEsxgxchyJZg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Igor Paunovic <royalnet026@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	kishon@kernel.org,
	heiko@sntech.de,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] phy: rockchip: usbdp: Keep clocks running on PHY re-init
Date: Mon, 21 Dec 2026 12:03:28 -0500
Message-ID: <20261221171316.1184659-893-sashal@kernel.org>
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

From: Sebastian Reichel <sebastian.reichel@collabora.com>

[ Upstream commit 31fadcc97c033daa0b663dbd6e6acdf3121f1975 ]

When a mode change is required rk_udphy_power_on() disables
the clocks and then calls rk_udphy_setup(), which then enables
all the clocks again before continuing with rk_udphy_init().

Considering that rk_udphy_init() does assert the reset lines,
re-enabling the clocks is just delaying things. Avoid it by
directly calling rk_udphy_init().

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5 Plus
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260915-rockchip-usbdp-cleanup-v15-7-80e2c11d1ce8@collabora.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `31fadcc97c033` to the checked-out v7.3.6 tree.** The
deciding issue is clock reference accounting after a failed PHY re-
initialization. This tree preserves the active USB user across a mode
change, but its failure path releases that user’s clocks. A retry or the
final USB shutdown then releases them again. I reproduced both sequences
with the local driver functions and a simulated initialization failure.
The candidate eliminated the unmatched release in both cases. [Local re-
initialization path](/home/sasha/linux-cve/drivers/phy/rockchip/phy-
rockchip-usbdp.c:979) · [Local clock cleanup](/home/sasha/linux-
cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:852)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `phy: rockchip: usbdp`. Action `Keep`. The
  author intends to keep the combo PHY clocks running while re-
  initializing an active PHY.
- **1.2 Record:** The complete trailers are below. The commit carries no
  `Fixes`, `Reported-by`, `Acked-by`, or stable `Cc` trailer. [Original
  submission](https://lore.kernel.org/r/20260915-rockchip-usbdp-
  cleanup-v15-7-80e2c11d1ce8@collabora.com)

  | Trailer | Value |
  |---|---|
  | Reviewed-by | Neil Armstrong `<neil.armstrong@linaro.org>` |
  | Tested-by | Igor Paunovic `<royalnet026@gmail.com>` — Orange Pi 5
  Plus |
  | Signed-off-by | Sebastian Reichel
  `<sebastian.reichel@collabora.com>` |
  | Reviewed-by | Manivannan Sadhasivam
  `<manivannan.sadhasivam@oss.qualcomm.com>` |
  | Link | [20260915-rockchip-usbdp-cleanup-v15-7-
  80e2c11d1ce8@collabora.com](https://patch.msgid.link/20260915-
  rockchip-usbdp-cleanup-v15-7-80e2c11d1ce8@collabora.com) |
  | Signed-off-by | Vinod Koul `<vkoul@kernel.org>` |

- **1.3 Record:** The final message describes an unnecessary clock
  restart and the delay it adds. `rk_udphy_init()` already asserts the
  reset lines. The message gives no latency measurement, affected
  release, crash trace, or failure report.
- **1.4 Record:** There is a separate correctness benefit in this
  checkout. Calling `rk_udphy_init()` directly preserves the clock
  enable held for the original PHY user if initialization fails. An
  earlier review of the companion USB-status patch independently
  identified the double-disable path. [Companion patch
  review](https://lore.kernel.org/linux-
  phy/20260714194910.13B941F000E9@smtp.kernel.org/)

### Phase 2 — Diff and behavior

- **2.1 Record:** One file, `drivers/phy/rockchip/phy-rockchip-usbdp.c`,
  one hunk in `rk_udphy_power_on()`, one insertion and two deletions.
- **2.2 Record:** Previously, active-mode re-init called
  `rk_udphy_disable()`, which dropped the clocks and asserted reset,
  then `rk_udphy_setup()`, which enabled the clocks and called
  `rk_udphy_init()`. On initialization failure, setup dropped the clocks
  again, undoing its own enable. The candidate calls init directly. Init
  still asserts reset, waits 10–11 ms, programs the hardware, and
  reasserts reset on error. Cold power-on still uses setup.
  [Initialization](/home/sasha/linux-cve/drivers/phy/rockchip/phy-
  rockchip-usbdp.c:758) · [Setup and disable](/home/sasha/linux-
  cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:842)
- **2.3 Record:** The bug category is an unbalanced clock disable on
  error recovery. With USB active, a failed DP re-init leaves `status`
  recording USB and `phy_needs_reinit` set. On v7.3.6 the driver has
  already dropped its clock enable at that point. Retrying DP executes
  another disable. Shutting down the last USB user instead also executes
  another disable. The candidate keeps one enable for that outstanding
  user. [Power-on and power-off](/home/sasha/linux-
  cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:962)
- **2.4 Record:** The change is surgical. It acquires no extra clock
  reference on retry and preserves the existing error return. The
  material behavior change is that clocks stay enabled after failed re-
  init while the previous user remains recorded. The candidate does not
  restore PHY operation after a failed reset or PLL lock.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both the disable/setup pair and the
  reset at init entry to `2f70bbddeb457`, the original driver, first
  present in v6.10-rc1. The specific imbalance is newer. Local commit
  `f687c230cdbbb` removed the active-status clear. It is in v7.3.6, and
  the preceding v7.3.5 source still cleared status.
- **3.2 Record:** The final commit has no `Fixes` target. I followed
  blame and inspected `f687c230cdbbb` directly. Its reason for
  preserving status was valid: USB can still require the PHY after DP
  powers off.
- **3.3 Record:** Local `12a7edf062840` keeps re-init pending after
  failure. `f687c230cdbbb` preserves the USB user. `93a4209b472a3`
  protects xHCI during a PHY reset. These changes explain the local
  retry behavior and the surrounding diff conflict.
- **3.4 Record:** Sebastian Reichel authored the original driver commit
  and the ten most recent author-filtered Rockchip PHY changes returned
  by the local history search, including the USB-status and xHCI fixes.
  The PHY maintainer listed in this tree is Vinod Koul. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:10996)
- **3.5 Record:** The candidate was patch 7 of a series. Its functional
  edit uses a helper already present in v7.3.6. No additional commit is
  needed to make that edit work here.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** The archive shows this patch in v2 through v15. V15 is
  the latest matching submission I found. V2 described shortening
  exposure to an xHCI SError during reset. The final submission
  describes the redundant clock cycle. Neil Armstrong reviewed v4, and
  Manivannan Sadhasivam reviewed v15. An automated v13 review raised a
  possible clock leak on the premise that the branch cleared `status`. I
  checked that premise against v7.3.6: the branch preserves `status`. I
  found no NAK or stable nomination in the final patch thread. [V2
  explanation](https://lkml.iu.edu/2602.1/07125.html) · [V13
  concern](https://lore.kernel.org/linux-
  phy/20260714194735.E50AE1F00ACF@smtp.kernel.org/) · [V15
  review](https://lists.openwall.net/linux-kernel/2026/09/26/184)
- **4.2 Record:** The original recipients included Koul, Armstrong,
  Sadhasivam, Heiko Stuebner, Frank Wang, and the PHY and Rockchip
  lists. `MAINTAINERS` lists both named reviewers for the generic PHY
  framework. [Original message](https://lists.openwall.net/linux-
  kernel/2026/09/15/1903) · [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:10996)
- **4.3 Record:** The final `Link` points to the submission. The author
  separately reported real LCPLL timeouts after repeated cable replugs,
  including failed initialization retries. That establishes that PHY
  initialization can fail on hardware. The clock-accounting warning
  itself was identified in review and reproduced here with simulated
  failure. I found no hardware report establishing how many users
  experienced it. [Hardware
  report](https://lore.kernel.org/r/20260626-rockchip-usbdp-
  cleanup-v8-0-47f682987895@collabora.com) · [Clock-accounting
  review](https://lore.kernel.org/linux-
  phy/20260709191920.B57BB1F00A3A@smtp.kernel.org/)
- **4.4 Record:** V15 was patch 7 of 16 in part one of a larger
  overhaul. The cover letter describes several distinct hotplug
  problems. The local tree already has the separate xHCI workaround that
  switches the PIPE clock source to UTMI before reset. The clock-
  accounting benefit stands independently. [Series
  cover](https://lore.kernel.org/r/20260915-rockchip-usbdp-
  cleanup-v15-0-80e2c11d1ce8@collabora.com) · [xHCI
  workaround](https://lore.kernel.org/r/20260915-rockchip-usbdp-cleanup-
  part2-v15-9-8d507cb1174f@collabora.com)
- **4.5 Record:** An exact-subject search of the stable archive returned
  no results. A separate search found the v7.3 posting explaining the
  xHCI workaround. I found no stable-specific technical objection to
  this candidate. [Related stable discussion](https://lore.kernel.org/st
  able/20261118150331.741405193@linuxfoundation.org/)

### Phase 5 — Call paths

- **5.1 Record:** `rk_udphy_power_on()` is the only modified function.
- **5.2 Record:** Its two local callers are `rk_udphy_dp_phy_power_on()`
  and `rk_udphy_usb3_phy_init()`. Both hold `udphy->mutex`. They are
  registered as the DP `.power_on` and USB3 `.init` PHY operations. [DP
  caller](/home/sasha/linux-cve/drivers/phy/rockchip/phy-rockchip-
  usbdp.c:1014) · [USB caller and ops](/home/sasha/linux-
  cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:1246)
- **5.3 Record:** The relevant callees control the USB3 port, the bulk
  clocks, reset lines, register programming, and PLL status checks. A
  failed USB-mode LCPLL poll returns an error that propagates through
  init and setup. [PLL check](/home/sasha/linux-
  cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:713)
- **5.4 Record:** A Type-C mode change sets `phy_needs_reinit`. DWC3 can
  already hold the USB PHY when the DP bridge requests `phy_power_on()`
  during detection or display enable. The RK3588 device tree connects
  those consumers to the same combo PHY. Physical hotplug and display
  operations establish reachability. A direct unprivileged software-only
  trigger was not verified. [Mode setter](/home/sasha/linux-
  cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:587) · [DP
  detection](/home/sasha/linux-cve/drivers/gpu/drm/bridge/synopsys/dw-
  dp.c:1714) · [DWC3 initialization](/home/sasha/linux-
  cve/drivers/usb/dwc3/core.c:843)
- **5.5 Record:** Within this driver, cold setup takes one bulk enable
  and undoes it on failure. Normal last-user power-off releases one
  enable. The active re-init branch is the sole path combining a
  disable/setup cycle with a previously recorded user. [Driver clock
  handling](/home/sasha/linux-cve/drivers/phy/rockchip/phy-rockchip-
  usbdp.c:842)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The exact two calls to replace are present at lines
  983–984. [Local hunk](/home/sasha/linux-cve/drivers/phy/rockchip/phy-
  rockchip-usbdp.c:983)
- **6.2 Record:** Default `git apply --check` failed on surrounding
  context. `git apply --check -C1` succeeded. Applying it to an isolated
  copy confirmed that only the intended two calls change. The local port
  disable, 10 µs delay, conditional port re-enable, and
  `phy_needs_reinit` handling are preserved.
- **6.3 Record:** The status, retry, and xHCI fixes are present. None
  balances the outstanding clock enable after a failed active re-init.
  The local failure-path test confirmed the remaining imbalance.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, a platform-specific USB3/DisplayPort
  PHY driver. Its match table covers RK3576 and RK3588.
  `CONFIG_PHY_ROCKCHIP_USBDP` depends on Rockchip, OF, and Type-C
  support. [Match table](/home/sasha/linux-cve/drivers/phy/rockchip/phy-
  rockchip-usbdp.c:1570) · [Kconfig](/home/sasha/linux-
  cve/drivers/phy/rockchip/Kconfig:135)
- **7.2 Record:** The subsystem is active. The 20-entry Rockchip PHY
  history includes changes to this driver’s status tracking, mode
  changes, reset error handling, and high-speed-only behavior.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of this driver on
  boards that reconfigure an active combo PHY. On RK3588, the combo
  driver’s clock list includes the USB2 PHY’s 480 MHz output. The USB2
  PHY also takes an enable on that clock when powering its own port.
  [Clock wiring](/home/sasha/linux-
  cve/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi:3402) · [USB2 clock
  consumer](/home/sasha/linux-cve/drivers/phy/rockchip/phy-rockchip-
  inno-usb2.c:600)
- **8.2 Record:** The trigger requires an active user, a mode change, an
  initialization failure, and then a retry or last-user shutdown. It is
  an error-path sequence with no timing race required. Its frequency on
  v7.3.6 hardware is unknown.
- **8.3 Record:** **MEDIUM** for an unmatched disable on a clock whose
  count is already zero, where the clock framework warns. **HIGH
  potential impact** if the extra release consumes the last reference
  held by another active user. In the shared-clock test, the local code
  reduced that user’s remaining count from one to zero. The candidate
  preserved it. On the RK3588 USB2 clock, the provider’s unprepare
  callback switches off the output. Physical device disruption was not
  measured. [Clock count checks](/home/sasha/linux-
  cve/drivers/clk/clk.c:1117) · [Clock output
  control](/home/sasha/linux-cve/drivers/phy/rockchip/phy-rockchip-inno-
  usb2.c:356)
- **8.4 Record:** **Meaningful benefit, low backport risk.** The patch
  restores balanced clock ownership on two verified recovery paths. The
  local edit is small, preserves the xHCI workaround, and has an
  upstream board test. Residual uncertainty concerns hardware behavior
  following initialization failure.

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for backporting includes the local status-
  preservation change, two reproduced unmatched-release paths, a shared
  clock consumer, independent review identifying the issue, and the
  Orange Pi 5 Plus test. The counterarguments are the error-path trigger
  and the change to how long clocks remain enabled after failure. The
  field incidence, physical effect, and latency savings are unverified.
- **9.2 Record:** Assessment against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | One existing enable belongs to
  the active user. Focused tests confirmed the balance, and the commit
  carries a board test. |
  | Fixes a real bug affecting users | PASS | The local driver releases
  an enable it no longer owns during ordinary recovery from failed re-
  init. |
  | Important issue | PASS | An extra release can consume another active
  consumer’s clock reference. |
  | Small and contained | PASS | One function, one insertion, two
  deletions. |
  | No new feature or API | PASS | Uses the existing internal init
  helper. |
  | Can apply to this tree | PASS | Verified with a context adjustment
  and inspected the resulting local diff. |

- **9.3 Record:** No exception is needed. This qualifies as a resource-
  accounting fix.
- **9.4 Record:** Backport the two-call replacement while retaining
  v7.3.6’s surrounding port-switch sequence.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `HEAD` and the Makefile. A path-limited subject search
found the upstream object via `v7.4-rc4` after the local `master` search
returned no match. `git show` confirmed the message and trailers. |
| 2 | Inspected the candidate diff, both blob IDs, `--numstat`, and the
parent and local helper bodies. Confirmed one hunk, the reset sequence,
and the difference in error cleanup. |
| 3 | Ran narrow blame on both call sites and the init reset. Inspected
the introduction and companion diffs, path-limited file and author logs,
and ancestry against release tags and `HEAD`. Confirmed the original
sequence and the v7.3.6 status change separately. |
| 4 | `b4 dig` matched the patch ID. The plain, `-a`, and `-w` lookups
reached their time limits while expanding 488 messages. Direct web
requests also encountered access errors. `b4 mbox` retrieved the
34-message v15 thread, and targeted lore searches and raw messages
supplied the revisions, recipients, reviews, hardware report, and
stable-list results. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source inspection
established both callers, PHY-core dispatch, DWC3 and DP consumer paths,
Type-C mode updates, device-tree wiring, and clock-helper usage. |
| 6 | Checked the exact diff with default and reduced context, then
inspected the applied result in an isolated copy. The repository driver
stayed unmodified. |
| 7 | Read Kconfig, the OF match table, `MAINTAINERS`, and the most
recent 20 commits scoped to `drivers/phy/rockchip`. |
| 8 | Compiled and ran the local and adapted driver control functions
with simulated init and clock operations. Successful re-init and failed
cold setup balanced in both. Failed active re-init followed by shutdown
or retry produced one unmatched bulk disable each on `HEAD` and zero
with the candidate. A separate shared-consumer test ended at zero
references on `HEAD` and one with the candidate. Checked the real clock
framework and RK3588 provider for the consequences of a last release. |
| 9 | Checked the local stable rules against the diff, tests, and
review. No local kernel build or physical-board failure test was
performed. The verdict relies on the verified accounting defect. |

**YES**

 drivers/phy/rockchip/phy-rockchip-usbdp.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-usbdp.c b/drivers/phy/rockchip/phy-rockchip-usbdp.c
index 1d6ea291dbfed..c6fc578f13ff0 100644
--- a/drivers/phy/rockchip/phy-rockchip-usbdp.c
+++ b/drivers/phy/rockchip/phy-rockchip-usbdp.c
@@ -980,8 +980,7 @@ static int rk_udphy_power_on(struct rk_udphy *udphy, u8 mode)
 		rk_udphy_u3_port_disable(udphy, true);
 		udelay(10);
 
-		rk_udphy_disable(udphy);
-		ret = rk_udphy_setup(udphy);
+		ret = rk_udphy_init(udphy);
 		if (ret)
 			return ret;
 
-- 
2.53.0

