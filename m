Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874445;
	b=ElvUDbns/4XlntQDiT9NiuwyXz7vpGV+MsCwaTBcOxeTXRFk9F82dJt4Ir+TlsrzvqG5
	 6V7ag4KffT3XJoff0N4/Mcv0dLn99d52UkaRcZ6NxJ231+5uPz4OEJSSaEhgWEWEpHzCa
	 jSIc0u1vNvPk/uk/GNO8t5mMEMnYQeF9IEaXOPr5QC3GRb6cWGfVEVHtsx1fWD6fDFd11
	 oY+32ZHlXQNoA4iU9vxU5G0DsjEnAT+lVADDawwAjgencwhVJTrJ0bxSK2NdgAmwloRbK
	 wm+ukabCZeonqgWslKQWkZf3E5tTXQQihqs4hGn0IlXrUcf/aujt86a4tQLQvC9GHjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XIBpp8A4eot8IYT114mX5tDxuHZ6xQeMPID6RL6U7Lk=;
	b=iRYxIqeAyGzZDIWyzphGoscMrNMryAy0l/7yCftmJ/CkhsHH69zK0GnNooBLjzdo4jhu
	 QGXZu8TWRpKae044yUx5fNqGj/ooW6PJxpe4T2UnYwz8iXz14Pu30dDRbEwmUq/38ZsoI
	 uOSmi5RAP80ePiMVcwx7/C7O6eJDf+PxLbMYl6p1ooWYVKfLBT1T9xp3S661nK3FC/SKS
	 RL00TfJoXzx1c6YK9ISHUE2O3/+q7JzOvuj6SqPUhp/+p8pqN6TRiquB1ZHCAl1C0kdZk
	 avnZ5lsXepfLtueT7M9gqtCMgkwux+XcINj+fvOgi+N0yshuKLPYHaN8Fzad0+czdag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ciW0V/dW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A04D61168BB;
	Mon, 21 Dec 2026 17:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciW0V/dW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7627F1F000E8;
	Mon, 21 Dec 2026 17:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874445;
	bh=XIBpp8A4eot8IYT114mX5tDxuHZ6xQeMPID6RL6U7Lk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ciW0V/dWqqK+ui5cbA2xJK+zsdj0OdSY/1OvffWMBWJwMFZ9QwJiDoVTzUQ284JH3
	 ns5wJJmbOL26MGiAEhiErZL+ScZKO5tVionXa1pML6STF54zloh/s2FnmbA0CTtpSU
	 t/97pR/YZJgYezJs/5xvJOCfhB/AjZXjODZDslXVJcphyDMX2/mh4QvhN+NoYm8cF0
	 gNWkqIA10eal3yl37XA7v2YxOLuJnicqZkuzeIObF6VCZ8u7ryLfbBJCtb+Adn5ohN
	 XvlNYJ7qRFkK4WOqmAWx07cpX98WaclSGVaeFAetor1W855+AKBTnMX3ngobswbzCL
	 Aqt48GIK8dXAg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bruno Banelli <bbanelli@gmail.com>,
	Yixun Lan <dlan@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	kishon@kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] phy: spacemit: enable K1 USB 2.0 PHY by default on ARCH_SPACEMIT
Date: Mon, 21 Dec 2026 11:59:42 -0500
Message-ID: <20261221171316.1184659-667-sashal@kernel.org>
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

From: Bruno Banelli <bbanelli@gmail.com>

[ Upstream commit 392101240b22256105da3b5af6348d1889c63112 ]

PHY_SPACEMIT_K1_PCIE has "default ARCH_SPACEMIT", but
PHY_SPACEMIT_K1_USB2, directly below it in the same file, does not.
Since the symbol is also absent from arch/riscv/configs/defconfig, a
plain "make defconfig" build for a SpacemiT K1 board ends up with the
USB 2.0 PHY driver disabled.

dwc3-generic-plat needs that PHY, so the result is a kernel with no
working USB at all on boards such as the Milk-V Jupiter, where all four
USB 3.0 type-A ports hang off the single dwc3 controller.

Give it the same default as its sibling.

Signed-off-by: Bruno Banelli <bbanelli@gmail.com>
Reviewed-by: Yixun Lan <dlan@kernel.org>
Link: https://patch.msgid.link/20260825065007.69353-3-bbanelli@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `392101240b222` to the checked-out Linux v7.3.6 tree.** With
the Jupiter’s DWC3 controller and onboard hub drivers enabled, I
verified that the local configuration still omits the USB2 PHY required
by the controller. The patch changes exactly one generated configuration
symbol, `PHY_SPACEMIT_K1_USB2`, from `n` to `y`. The prerequisite
dependency fix is present, the patch applies cleanly, and the PHY driver
compiles for RISC-V.

There is an important limit to the commit message’s claim. The stock
v7.3.6 RISC-V defconfig also disables `USB_DWC3` and `USB_ONBOARD_DEV`.
This patch fixes the missing PHY default. Restoring USB with an
otherwise unmodified defconfig requires those drivers as well.

## Phase 1 — Commit message forensics

- **1.1 Record:** Subsystem `phy: spacemit`. Action `enable`. The stated
  intent is to include the existing K1 USB2 PHY driver by default when
  `ARCH_SPACEMIT` is enabled.
- **1.2 Record:** `Signed-off-by: Bruno Banelli <bbanelli@gmail.com>`,
  `Reviewed-by: Yixun Lan <dlan@kernel.org>`, `Link:
  https://patch.msgid.link/20260825065007.69353-3-bbanelli@gmail.com`,
  and `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. The candidate has
  no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer. [Original submission](https://patch.msgid.link/20260825065007
  .69353-3-bbanelli@gmail.com)
- **1.3 Record:** The author reports loss of USB on the Milk-V Jupiter
  because DWC3 needs a PHY omitted from the default build. The commit
  body gives no kernel version or trace. The cover letter reports a
  hardware test on a Jupiter running mainline 7.2. [Series cover letter]
  (https://lore.kernel.org/all/20260825065007.69353-1-
  bbanelli@gmail.com/)
- **1.4 Record:** This is a hardware functionality fix expressed as a
  configuration default. The driver, its device-tree match, and its
  consumer already exist locally.

## Phase 2 — Diff analysis

- **2.1 Record:** One file, one hunk, one insertion, zero deletions. The
  only file is [drivers/phy/spacemit/Kconfig](/home/sasha/linux-
  cve/drivers/phy/spacemit/Kconfig:17). No function changes.
- **2.2 Record:** Previously, leaving the USB2 PHY unspecified produced
  `n`. Adding `default ARCH_SPACEMIT` produces `y` in the local SpacemiT
  defconfig. An explicit `n` still wins. The change takes effect during
  kernel configuration.
- **2.3 Record:** The bug is a missing build-time default. The existing
  Makefile includes `phy-k1-usb2.o` only when the symbol is enabled.
  Without that object, the driver cannot register the PHY provider
  described by the board. [PHY Makefile](/home/sasha/linux-
  cve/drivers/phy/spacemit/Makefile:3)
- **2.4 Record:** The patch preserves the existing Kconfig dependencies
  and matches the adjacent PCIe/combo PHY default. Its regression
  exposure is limited to configurations that newly include the existing
  driver. The default applies to SpacemiT-enabled builds, including
  multiplatform builds.

## Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diff identify
  `fe4bc1a086383` as the commit that added the USB2 PHY symbol without a
  default. Release ancestry places its first mainline release at v7.0
  and confirms it is in local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes` target. Inspecting the
  introduction directly confirmed the omission. The intervening local
  dependency fix, `6436877fbdfc8`, added `depends on HAS_IOMEM` and
  `select REGMAP_MMIO`.
- **3.3 Record:** The file history also shows the PCIe driver move and
  K3 combo PHY addition. The candidate was patch 2/2. Patch 1/2
  addressed the build dependencies before enabling the driver more
  widely.
- **3.4 Record:** Bruno Banelli authored both patches. The local
  `MAINTAINERS` file identifies reviewer Yixun Lan as the SpacemiT SoC
  maintainer and committer Vinod Koul as the generic PHY maintainer.
  [SpacemiT entry](/home/sasha/linux-cve/MAINTAINERS:23601) · [PHY
  entry](/home/sasha/linux-cve/MAINTAINERS:10996)
- **3.5 Record:** Upstream patch 1/2, `882af55e42a4`, is the candidate’s
  parent. Local commit `6436877fbdfc8` supplies its changes. The local
  Kconfig blob exactly matches the candidate’s preimage. No prerequisite
  remains to backport.

## Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched v2 patch 2/2 by patch ID. `b4 dig -a`
  listed v2. The cover letter and a separate archive search confirmed v1
  was a single patch. V2 added the dependency fix first and retained the
  original default change. The v2 thread contains Yixun Lan’s review and
  Vinod Koul’s acceptance. Automated feedback raised issues in the
  sibling PCIe and K3 entries. I found no NAK or stable nomination for
  this hunk in the retrieved discussion.
  [V1](https://lore.kernel.org/linux-
  riscv/20260825052158.66367-1-bbanelli@gmail.com/) · [V2 review](https:
  //lore.kernel.org/all/20260825230724-GKF631715@kernel.org/)
- **4.2 Record:** `b4 dig -w` listed Vinod Koul, Neil Armstrong, Yixun
  Lan, Ze Huang, Alex Elder, and the PHY, RISC-V, SpacemiT, and kernel
  mailing lists. Yixun provided the recorded review.
- **4.3 Record:** The cover letter supplies one first-hand report from
  the author. I found no separate bug report or independent hardware
  test of this candidate in the retrieved thread. The author’s hardware
  result and the local configuration test are distinct evidence.
  [Hardware report](https://lore.kernel.org/all/20260825065007.69353-1-
  bbanelli@gmail.com/)
- **4.4 Record:** The two-patch order matters because newly default-
  enabled builds need the MMIO and regmap dependencies. Both are present
  locally. [Companion patch](https://lore.kernel.org/all/20260825065007.
  69353-2-bbanelli@gmail.com/)
- **4.5 Record:** Stable-archive searches found the dependency patch and
  its release diff. I found no discussion giving a technical reason to
  accept or reject the default change. [Stable dependency patch](https:/
  /lore.kernel.org/stable/20261118150332.399414932@linuxfoundation.org/)

## Phase 5 — Code semantics

- **5.1 Record:** No functions are modified or added. The relevant
  existing functions are the PHY provider probe and the DWC3 consumer
  probe.
- **5.2 Record:** Platform-device matching calls
  `spacemit_usb2phy_probe()` for `spacemit,k1-usb2-phy` and
  `dwc3_generic_probe()` for `spacemit,k1-dwc3`. Jupiter enables both
  nodes and specifies host mode. [PHY match and
  probe](/home/sasha/linux-cve/drivers/phy/spacemit/phy-k1-usb2.c:184) ·
  [Jupiter device tree](/home/sasha/linux-
  cve/arch/riscv/boot/dts/spacemit/k1-milkv-jupiter.dts:446)
- **5.3 Record:** The provider probe gets the clock, maps the registers,
  initializes regmap, creates the PHY, and registers it. The consumer
  follows `dwc3_generic_probe()` → `dwc3_core_probe()` →
  `dwc3_core_init()` → `dwc3_core_get_phy()` → `devm_phy_get()`. [DWC3
  glue](/home/sasha/linux-cve/drivers/usb/dwc3/dwc3-generic-plat.c:153)
  · [DWC3 PHY lookup](/home/sasha/linux-
  cve/drivers/usb/dwc3/core.c:1588)
- **5.4 Record:** The controller’s `usb2-phy` phandle points to
  `usbphy2`. For a declared PHY with no registered provider, lookup
  returns `-EPROBE_DEFER`. DWC3 propagates that error, so host
  initialization cannot complete while the provider is missing. This is
  a device-probe path during boot or driver binding. [SoC
  wiring](/home/sasha/linux-
  cve/arch/riscv/boot/dts/spacemit/k1.dtsi:1304) · [Provider
  lookup](/home/sasha/linux-cve/drivers/phy/phy-core.c:640)
- **5.5 Record:** The sibling K1 PCIe/combo PHY already uses `default
  ARCH_SPACEMIT`. Its relevance is concrete: the same DWC3 node
  references that provider for `usb3-phy` and the affected provider for
  `usb2-phy`. [Sibling default](/home/sasha/linux-
  cve/drivers/phy/spacemit/Kconfig:12)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The local driver and board wiring exist. The stock
  RISC-V defconfig enables `ARCH_SPACEMIT` and omits the USB2 PHY
  selection. Config generation confirmed the omission.
- **6.2 Record:** `git apply --check` succeeded. I applied the exact
  diff in a temporary source copy and built the RISC-V PHY object and
  Jupiter DTB successfully. No backport adjustment was needed.
- **6.3 Record:** Neither the local Kconfig nor the RISC-V defconfig
  supplies an equivalent fix. The generated configurations show
  precisely what this candidate changes.

| v7.3.6 RISC-V configuration | DWC3 | Onboard hub driver | USB2 PHY
before | USB2 PHY after |
|---|---:|---:|---:|---:|
| Stock defconfig | `n` | `n` | `n` | `y` |
| Defconfig with DWC3 enabled | `y` | `n` | `n` | `y` |
| Defconfig with DWC3 and onboard hub enabled | `y` | `y` | `n` | `y` |

In each row, `scripts/diffconfig` found only the PHY change. The third
row establishes the standalone benefit even after accounting for the
other omissions in stock defconfig.

## Phase 7 — Subsystem context

- **7.1 Record:** **Peripheral, platform-specific.** The change is in
  the SpacemiT PHY configuration. Its user-visible consequence is loss
  of a board’s USB host ports.
- **7.2 Record:** The local subsystem history shows active maintenance,
  including K3 PHY support, a clock-handling fix, and the K1 Kconfig
  dependency repair. The proposed hunk is confined to the existing K1
  USB2 entry.

## Phase 8 — Impact and risk

- **8.1 Record:** Affected users run a SpacemiT configuration that
  relies on this PHY and leaves its value to Kconfig. The Jupiter board-
  enablement commit identifies four downstream VL817 ports: two rear USB
  3 Type-A sockets and two ports on the front-panel header. This
  corrects the candidate’s description of four Type-A sockets. [Board-
  enablement commit](https://git.kernel.org/pub/scm/linux/kernel/git/tor
  valds/linux.git/commit/?id=dce01d8585a22f708b5f1eb621cacd9878258ac8) ·
  [Milk-V hardware documentation](https://milkv.io/docs/jupiter/getting-
  started/hardware)
- **8.2 Record:** The failure requires a controller using the declared
  PHY and a kernel configuration that omitted its provider. It is
  deterministic at probe time and needs no unprivileged userspace
  action.
- **8.3 Record:** **High functional severity on the affected board.**
  Losing the DWC3 host prevents use of its downstream ports. The
  evidence establishes a peripheral outage. It does not establish a
  kernel crash, corruption, or security issue.
- **8.4 Record:** **High benefit for affected configurations, low
  regression risk.** One default supplies a required driver. I verified
  that an explicit opt-out still works and that `COMPILE_TEST=y` with
  `ARCH_SPACEMIT=n` leaves the driver disabled. The paired builds
  isolate the benefit to the intended symbol.

## Phase 9 — Synthesis

- **9.1 Record:** The case for backporting rests on the verified missing
  provider, the local board wiring, the author’s hardware report,
  maintainer review, satisfied dependencies, clean application, and
  successful object build. The limitations are the separate stock-
  defconfig omissions and the absence of a v7.3.6 hardware boot test.
  The latter leaves end-to-end USB enumeration unverified.
- **9.2 Record:** The six requested criteria, assessed against the
  [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6), are:

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Paired configuration tests,
successful PHY build, author’s board test report |
| Real user-affecting bug | PASS | Omitted provider for an enabled,
board-described host controller |
| Important issue | PASS | Loss of the controller’s downstream USB ports
|
| Small and contained | PASS | One insertion in one Kconfig entry |
| No new feature or API | PASS | The change selects an existing driver
by default |
| Applies to the local tree | PASS | Exact preimage, clean apply,
prerequisite present |

- **9.3 Record:** No special exception is needed. This is an ordinary
  hardware-functionality fix delivered through Kconfig.
- **9.4 Record:** The standalone benefit is sufficient for v7.3.6: a
  kernel configured with the controller and hub can still omit the
  required PHY, and this patch corrects that omission at low risk.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream commit by path-limited subject search. `git
show` verified its author, body, trailers, and link. |
| 2 | `git show --numstat --patch` verified the single insertion. Read
the local Kconfig, Makefile, and Kconfig default-value rules. |
| 3 | Used line-limited blame, introducing and companion diffs, release
ancestry, path-limited file and author history, parent and blob IDs, and
`MAINTAINERS` to verify origin, series order, roles, and prerequisites.
|
| 4 | Used `b4 dig -c`, `-a`, `-w`, and `-m`. Read the v2 mbox, cover
letter, and review. Direct web access to lore failed, and one v1 archive
request returned HTTP 503. A subsequent archive request retrieved v1.
Stable subject and symbol searches found the companion patch and release
diff. |
| 5 | Semcode was unavailable. Source searches and direct reads traced
the DT matches, provider registration, DWC3 probe, named PHY lookup, and
deferred-probe return. |
| 6 | Checked `git describe HEAD`, the top-level Makefile, local file
history, patch preimage, and `git apply --check`. Generated and compared
all three before/after configurations. Initial object-build attempts
lacked inputs in the temporary source export. After supplying those
files from `HEAD`, the PHY object and Jupiter DTB both built
successfully. The reviewed checkout files were unchanged. |
| 7 | Read the path-limited PHY and SpacemiT histories to verify
subsystem scope and recent activity. |
| 8 | Cross-checked Jupiter’s wiring against board commit
`dce01d8585a22`, the DTS, the VL817 match in the onboard hub driver, and
the hardware manual. Generated the explicit-disable and non-SpacemiT
compile-test configurations. |
| 9 | Checked each criterion against the local stable rules.
**Unverified:** USB enumeration on physical Jupiter hardware running the
patched v7.3.6 kernel and the total number of affected users. |

**YES**

 drivers/phy/spacemit/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/spacemit/Kconfig b/drivers/phy/spacemit/Kconfig
index cd7ae48d8ea2f..b5f36621b2075 100644
--- a/drivers/phy/spacemit/Kconfig
+++ b/drivers/phy/spacemit/Kconfig
@@ -22,6 +22,7 @@ config PHY_SPACEMIT_K1_USB2
 	depends on USB_COMMON
 	select GENERIC_PHY
 	select REGMAP_MMIO
+	default ARCH_SPACEMIT
 	help
 	  Enable this to support K1 USB 2.0 PHY driver. This driver takes care of
 	  enabling and clock setup and will be used by K1 udc/ehci/otg/xhci driver.
-- 
2.53.0

