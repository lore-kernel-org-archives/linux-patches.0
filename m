Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873861;
	b=q1mWq/j4k+yJhmBdTzEjuMo2495a+UQ5r7LYIWBclUc+VEbr4PN2teC9F/cDBIWsFI9P
	 Ytmln8RyygoDenjbMxmwelspQQhh1XL/P9zrEkrE1Llg2ebKiTNeCz4FZ4DS9vLZ96cZe
	 mwbOd7js4zBfzLUbRvCwV9zKFacgHWoYbVzlBo8+gr/6sITufTXC0HASQ8MxWbgHFH1RA
	 GTLPNJvDQJ99IGcejBB0rAHCzCEEsJIZvSU4nust/diLQOSVbmQUw1gDcX13Td5r55bkX
	 vhaNo5skhYzVD9tJxdJEYIRpSDy20863EoCRFUX5Mvwe0OGVu0TNRg9LKR2SKukxz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=v7zj/jQCs0iPoixFY7YCq+gcTR4bGPeQJeby0t9QQF4=;
	b=p1cmaOHKm+3UF3GbRpwJ9J5pX4k2L14stXPvtduUoqnA3BasdPBkJLwlakVLZJs72DfQ
	 peluVvhzQeZqVBxFDQV7LcZMtm4JlOUmYI+L2K+8mX6aHqFv0HOX4ukmSVun3kAaEPNTr
	 2GzSAAxUIHd0+Uzd8e5cJMfOjmrmmwvWRqvlXoSIXOTkRd1muN6b2tkuXCbagGGB82Tgg
	 JY3nMHvYdfmKuZWGXi1ULQDWsQe8W4LdmGUo4tF9T8tBGnpj9fGcFWXvamgImqh9D9MS1
	 BsIeJC0lSp/5mAutY6l4EPhHW/4z4S9HCM9eEaw0l2xTrI1LHdwVuoNwqywhTBJ97jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF0TRaV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAB460730DE;
	Mon, 21 Dec 2026 17:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF0TRaV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08BA21F000DD;
	Mon, 21 Dec 2026 17:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873861;
	bh=v7zj/jQCs0iPoixFY7YCq+gcTR4bGPeQJeby0t9QQF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oF0TRaV3K3bI3lAtSqK9R+YnzxglSco7rAMDYE6Yi8a0EfooxXhCcPktRNZGCWT+R
	 DhosUQFRziGs93nHMlrObrblBBdHaWTqn8eSb8OajCuYgpqMffOMEEjd8dPaS0s7bd
	 Yqpcg/opey+v9AIJdHviC32jaqVzNEYDIRPHhKUWq+aavQr3BrSegkSZTopej18X4R
	 gs0W9MwWV8/AtGmkJ5PRgQtN6OFqmhKnpsqaHf14/9fYCeO4CnRXvxQERVLqfY0ptQ
	 Zs9UXlq5biwd2q9WHWXt9nLefR3bSFXPwsxJq41x6b8ZQ9P/IPiTZlFunGLIjIFhId
	 /qELFUiPZJ4bA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.18] phy: rockchip: usbdp: Re-init the PHY on orientation change
Date: Mon, 21 Dec 2026 11:54:37 -0500
Message-ID: <20261221171316.1184659-362-sashal@kernel.org>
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

[ Upstream commit 4d8349799c4be92750c0d73c9dfac09003233146 ]

Changing the cable orientation reconfigures the lane muxing, which
requires re-initializing the PHY. Without this DP functionality
breaks, if the cable is re-plugged with swapped orientation.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5 Plus
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260915-rockchip-usbdp-cleanup-part2-v15-3-8d507cb1174f@collabora.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4d8349799c4b` to the checked-out v7.3.6 tree.** When a USB-C
cable is reinserted flipped, this driver can select a different pair of
DisplayPort lanes while leaving the PHY programmed for the old pair. The
patch makes the next PHY power-on program the new mapping. It applies
cleanly, and the patched driver cross-compiles for ARM64.

## Verification

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 | `git show` confirmed the subsystem is `phy: rockchip: usbdp` and
the action is “Re-init.” The stated intent is to restore DisplayPort
after an orientation change. |
| 1.2 | The complete trailers are `Tested-by: Igor Paunovic
<royalnet026@gmail.com> # Orange Pi 5 Plus`, `Signed-off-by: Sebastian
Reichel <sebastian.reichel@collabora.com>`, `Reviewed-by: Manivannan
Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>`, the `Link` below,
and `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. There is no `Fixes`,
`Reported-by`, `Acked-by`, or stable `Cc` trailer. [Commit’s Link
trailer](https://patch.msgid.link/20260915-rockchip-usbdp-cleanup-
part2-v15-3-8d507cb1174f@collabora.com) |
| 1.3 | The author identifies a physical trigger and an observable
failure. Replugging the cable in the opposite orientation changes the
lane mux and DisplayPort stops working. The message gives no affected
version, error message, or crash trace. |
| 1.4 | The fix is explicit despite the series’ “cleanup” title. The
author describes loss of an existing display function. |

### Phase 2 · Diff and behavior

| Step | Record: |
|---|---|
| 2.1 | `git show --numstat --patch` found five insertions and one
deletion in `drivers/phy/rockchip/phy-rockchip-usbdp.c`. Both hunks
modify `rk_udphy_orien_sw_set()`. |
| 2.2 | The first hunk derives `flipped` from the incoming orientation.
The second compares it with the saved `udphy->flip` while holding the
existing mutex, sets `phy_needs_reinit` on a difference, then saves the
orientation and updates the mapping. Detach exits before the comparison,
preserving the last attached orientation for the next plug. |
| 2.3 | This is a hardware-state tracking bug. In the local two-lane
DP+USB mapping, normal orientation assigns DP to lanes 2–3 and reverse
assigns it to lanes 0–1. Both use `UDPHY_MODE_DP_USB`, so
`rk_udphy_mode_set()` can return early. If USB keeps the shared PHY
active, DP power-on can then skip the initialization that writes the
physical lane mux. [Mapping and mode check](/home/sasha/linux-
cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:587) · [Hardware mux
write](/home/sasha/linux-cve/drivers/phy/rockchip/phy-rockchip-
usbdp.c:794) |
| 2.4 | The comparison covers both flip directions. Repeated
notifications for the same orientation preserve any pending reinit
request. The patch adds no lock, register sequence, or API. Its material
risk is that a genuine flip now exercises the existing reset path on a
shared USB/DP PHY. |

### Phase 3 · Git history and prerequisites

| Step | Record: |
|---|---|
| 3.1 | `git blame` and inspection of the original driver traced the
omission to `2f70bbddeb457`. Its callback saved the orientation and
changed the mapping without requesting reinit. Ancestry checks place the
driver in v6.10-rc1 and v6.10, after v6.9. Blame attributes today’s
assignment spelling to `0c5375b06060f`, whose diff only simplifies a
boolean expression. |
| 3.2 | There is no `Fixes` target to follow. I verified the original
driver commit is an ancestor of local `HEAD` and inspected the
intervening mode-change fixes directly. |
| 3.3 | The path-limited file history shows `2e8aa152b3c04` added the
mode-change helper, `043648faf553a` renamed its flag to
`phy_needs_reinit`, and `93a4209b472a3` guarded USB3 during reinit. All
three are ancestors of local `HEAD`. The candidate was patch 03/11 in
its submission. |
| 3.4 | The author-filtered Rockchip PHY history shows Sebastian Reichel
authored the original driver commit and recent fixes to its mode
handling, locking, and USB3 sequencing. `MAINTAINERS` lists Vinod Koul
as generic PHY maintainer and Manivannan Sadhasivam as a PHY reviewer.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:10996) |
| 3.5 | The immediate source prerequisite is the flag rename from patch
02/11. It exists locally. Upstream also has a clock optimization,
`31fadcc97c033`, absent here. Inspection shows that local
`rk_udphy_setup()` still calls the required `rk_udphy_init()`. The
candidate can use that path independently. |

### Phase 4 · Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched patch ID
`4f721e51f1f4d57284354cc0b99b6a092b4603da`. Its default, `-a`, and `-w`
searches timed out while expanding 539 messages. I recovered the
original lore mbox and checked the revisions directly. The v4 cover
introduces this fix, v4 through v15 have the same patch ID, and v15 is
the latest matching submission I found. The v15 patch reply gives
Manivannan’s review without an objection or stable nomination. [v4
cover](https://lore.kernel.org/all/20260428-rockchip-usbdp-
cleanup-v4-0-7775671ece22@collabora.com/) · [v15 review](https://lore.ke
rnel.org/all/5rmluc5rcni32h2f4yv63xvcfnavzfckibj3vls2spt5nnxynh@3bjtgsqh
vm4j/) |
| 4.2 | The original mail headers include Vinod Koul, PHY reviewers Neil
Armstrong and Manivannan Sadhasivam, Rockchip maintainer Heiko Stuebner,
and the PHY, ARM, Rockchip, and kernel lists. The commit and reply
identify Manivannan as the reviewer of this patch. [Original
submission](https://lore.kernel.org/all/20260915-rockchip-usbdp-cleanup-
part2-v15-3-8d507cb1174f@collabora.com/) |
| 4.3 | Igor Paunovic reported that the display returned after a
physical hot-unplug/replug on an Orange Pi 5 Plus. He tested the full
series with a local DT enabling DP Alt Mode. His report does not specify
whether he reversed the cable. I found one named hardware tester and no
independent affected-user count. [Hardware test report](https://lore.ker
nel.org/all/20260815121608.64818-1-royalnet026@gmail.com/) |
| 4.4 | The v15 cover says the full series addresses several distinct
hotplug problems and flags a PHY-startup concern for the broader series.
Earlier automated review also questioned USB-only connections that never
request PHY power-on again. That limitation matters here: setting the
flag defers the hardware operation. The local DP display path does
request power-on. Local DP configuration also holds the mutex raised in
the earlier review. [Series
cover](https://lore.kernel.org/all/20260915-rockchip-usbdp-cleanup-
part2-v15-0-8d507cb1174f@collabora.com/) · [Earlier review](https://lore
.kernel.org/all/20260814035752.9B9F91F000E9@smtp.kernel.org/) |
| 4.5 | Direct web and raw-message requests initially failed. The lore
thread mbox and archive search endpoint succeeded. Stable-list searches
for the exact subject, the swapped-orientation symptom, and `usbdp` plus
`orientation` returned no matches. A control search found the related
xHCI fix. I found no stable-specific technical objection. |

### Phase 5 · Call paths

| Step | Record: |
|---|---|
| 5.1 | Semcode was unavailable. Diff headers and scoped source searches
identified one modified function, `rk_udphy_orien_sw_set()`. |
| 5.2 | `rk_udphy_probe()` registers that callback when firmware
supplies `orientation-switch`. The Type-C core invokes it through
`typec_switch_set()` and the registered switch’s `set` method. The
traced TCPM attach path runs in state-machine worker context. [Driver
registration](/home/sasha/linux-cve/drivers/phy/rockchip/phy-rockchip-
usbdp.c:1450) · [Switch dispatch](/home/sasha/linux-
cve/drivers/usb/typec/mux.c:215) |
| 5.3 | The callback uses the driver mutex, SBU GPIOs, the default-
mapping helper, and the USB BVALID helper. The deferred operation runs
in `rk_udphy_power_on()`. On an active PHY with the flag set, the local
code disables the USB3 port, disables and sets up the PHY, and clears
the flag after successful setup. [Local power-on
sequence](/home/sasha/linux-cve/drivers/phy/rockchip/phy-rockchip-
usbdp.c:962) |
| 5.4 | TCPM attach derives orientation from CC polarity, then calls
`tcpm_set_roles()` → `tcpm_mux_set()` → `typec_set_orientation()` →
switch callback. On the display side, `dw_dp_link_enable()` calls
`phy_power_on()`, which dispatches to `rk_udphy_dp_phy_power_on()` on
the first power reference. The local Indiedroid Nova DT enables DP0, DP
Alt Mode, and the orientation switch on its PHY. [TCPM role
handling](/home/sasha/linux-cve/drivers/usb/typec/tcpm/tcpm.c:1315) ·
[DP link enable](/home/sasha/linux-
cve/drivers/gpu/drm/bridge/synopsys/dw-dp.c:1629) · [Board PHY
wiring](/home/sasha/linux-
cve/arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dts:1043) |
| 5.5 | Searching the Rockchip PHY drivers for the flag found the
existing analogous case: `rk_udphy_mode_set()` requests reinit when the
mode changes. No other writer in local `HEAD` covers an orientation-only
change. |

### Phase 6 · Local applicability and testing

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6** at `1a0388846138`; the
Makefile confirms 7.3.6. The reviewed driver matches `HEAD` and still
assigns `udphy->flip` directly. [Local callback](/home/sasha/linux-
cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:630) |
| 6.2 | `git apply --check --verbose --whitespace=error` passed. Both
hunks applied with a 12-line offset and required no edits. I applied the
patch to a temporary export of this `HEAD` and cross-compiled the driver
with ARM64 `defconfig` and `CONFIG_PHY_ROCKCHIP_USBDP=m`. Two initial
build attempts exposed omitted build-support files in the temporary
export. After adding those files from the same `HEAD`, the build
produced an AArch64 object containing `rk_udphy_orien_sw_set`. |
| 6.3 | Path-limited history and inspection of every flag writer found
no equivalent fix. I also exercised the actual before-and-after
callback, mapping, mode-setting, and power-on functions with hardware
operations stubbed. Starting with USB active, the original code called
setup **zero times** for either flip direction. The patched code called
setup **once** for each flip direction and **zero times** for same-
orientation replugs. Assertions also confirmed that detach and duplicate
notifications preserve a pending request. |

### Phase 7 · Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** by the requested classification. This is the
Rockchip USB3/DisplayPort combo PHY driver. Its local match table covers
RK3576 and RK3588. The orientation-switch property narrows the affected
configurations further. [Device matches](/home/sasha/linux-
cve/drivers/phy/rockchip/phy-rockchip-usbdp.c:1570) |
| 7.2 | The last 20 path-limited Rockchip PHY commits show active
maintenance, including USBDP reset error handling, DP configuration
locking, and USB3 reinit protection. The orientation omission predates
that recent work. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users have a supported Rockchip combo PHY carrying
DisplayPort over a reversible USB-C port. Kconfig requires Rockchip, OF,
and Type-C support. [Driver configuration](/home/sasha/linux-
cve/drivers/phy/rockchip/Kconfig:135) |
| 8.2 | A person with physical access can trigger the reported failure
through an ordinary reversed replug. The exposed case is an orientation
change while the shared PHY remains active and the logical mode stays
the same. A fully powered-down PHY already runs setup. The standard
orientation sysfs attribute is read-only. No direct unprivileged
software trigger was verified. [Type-C orientation
attribute](/home/sasha/linux-cve/drivers/usb/typec/class.c:2094) |
| 8.3 | **HIGH functional impact for affected users.** They lose the
DisplayPort output after a normal cable operation. The evidence
establishes display failure. It supplies no crash, corruption, or
security impact for this candidate. |
| 8.4 | **High benefit on affected ports, low regression risk.** The
patch restores the hardware update through a tested driver path and adds
no reset on a same-orientation notification. A flip can interrupt the
shared PHY during reinit. The local xHCI protection is already in that
sequence. |

### Phase 9 · Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** a concrete display failure, a locally verified missed
setup call, both flip directions corrected, existing prerequisites,
subsystem review, board testing, clean application, and a successful
ARM64 object build. **Against:** reinit touches shared USB/DP hardware,
and the published board test used the wider series. **Unverified:** an
isolated physical reversed-replug test on patched v7.3.6, USB-only
recovery, and the number of affected installations. |
| 9.2 | Compared with the local stable rules, the six requested checks
are **(1) PASS** for correctness and testing, with the hardware-test
scope above; **(2) PASS** for a real user-visible bug; **(3) PASS** for
loss of display functionality; **(4) PASS** for a single function at
+5/−1; **(5) PASS** for preserving existing features and APIs; **(6)
PASS** for clean local application and compilation. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 | No exception is needed. This corrects lane programming for
hardware the driver already supports. |
| 9.4 | The decisive local result is that an orientation-only change now
causes exactly one setup on the next DP power-on. The existing mode-
change check misses that case in v7.3.6. |

**YES**

 drivers/phy/rockchip/phy-rockchip-usbdp.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-usbdp.c b/drivers/phy/rockchip/phy-rockchip-usbdp.c
index c6fc578f13ff0..69e434e32a9eb 100644
--- a/drivers/phy/rockchip/phy-rockchip-usbdp.c
+++ b/drivers/phy/rockchip/phy-rockchip-usbdp.c
@@ -631,6 +631,7 @@ static int rk_udphy_orien_sw_set(struct typec_switch_dev *sw,
 				 enum typec_orientation orien)
 {
 	struct rk_udphy *udphy = typec_switch_get_drvdata(sw);
+	bool flipped = orien == TYPEC_ORIENTATION_REVERSE;
 
 	mutex_lock(&udphy->mutex);
 
@@ -642,7 +643,10 @@ static int rk_udphy_orien_sw_set(struct typec_switch_dev *sw,
 		goto unlock_ret;
 	}
 
-	udphy->flip = orien == TYPEC_ORIENTATION_REVERSE;
+	if (udphy->flip != flipped)
+		udphy->phy_needs_reinit = true;
+
+	udphy->flip = flipped;
 	rk_udphy_set_typec_default_mapping(udphy);
 	rk_udphy_usb_bvalid_enable(udphy, true);
 
-- 
2.53.0

