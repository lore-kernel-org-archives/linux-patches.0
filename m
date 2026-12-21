Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875156;
	b=ui1Fq8OimwPfYSIaEJasYxFYggAbL8AzDA7MaugHW2hsehIXzn3sSXo1en+JkdK92Jbn
	 /m9XvErhsMtvwdno47fKwN1qOLiSdb8D6btH8+Eb65ROsHe9aHNqDQyy7CLupdLFUjT5k
	 +k1VVvH2sPROm1JONQLYMEAK3SdwkbbpVvARbKKg5TlOtclRr/VCAKE+i8Ul9BrMNpSUD
	 EcSejNDwcmWceXAOmWdWw40viR5S905/mmRGliEYPDn5/3ucAs3Pi80Z49H2WGYg+FNOf
	 9gsQ0jWujz7NTGqkdS0n0gZCTB5JDmLfeHKPVQniyo1oG673+9yeRTvy2PC78kXnl2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=v9xu9f48lTR0IyHMjKDrD9jXWz53m/BtIGqdnRhMy8k=;
	b=DTAXZ7Dn7T6LWGvGX4GiXqqw3y7KFbWx5hockfn6cD4YzWxvhYtBbGzlt25yXMtgh2wb
	 WkJg2O1KP4/okaM9ulUbsr06MNNlB/2DVonvlNDIg7vzQrrpnjdFjfsgtkrCwyX5Rl/w1
	 T9G44KaMpyIC1IlNnjyMgmO281EzWSTSRHdXvTbiiNm5M7UysJkIFbNRTX8/meunohYEU
	 pAGL+QUhvLq1ElornC2g1Fi6KRqC1GRf9b+vuvGeCSboS2SQ9xQLxAlUaQ8g0Sq5byXGP
	 NT3QaVdRo7XUVv/io3nP6uY8Q9zVdV+Eag9RRj7l6q0IkO5GEhmF+ez55ZGKrC+0v4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bynphaFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAEA608A231;
	Mon, 21 Dec 2026 17:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bynphaFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CA71F008B4;
	Mon, 21 Dec 2026 17:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875156;
	bh=v9xu9f48lTR0IyHMjKDrD9jXWz53m/BtIGqdnRhMy8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bynphaFpYkOLeS/FNELmzYK5BIWU+CUeudk6vDr3pb/BukKffDwTAM8HCUNwtDWPl
	 tsqOAWrLmdYrZYIrYdCujox7lrmR2d41FEuF2HgYQRa5k9kujjvgGT0kw0QqaYFlv6
	 0YlYXWCHXxYft7woR6FC7pgerJe9lH5OlThjLhRChbd7CuyeXPnXJ7PkhHAr3RVmf5
	 rrxTDdyqGO6ODiBJDqjIYml2E6jjYrFTIUKc/8cHj8hOf8ivSCQ4LDi181pYgw5+G+
	 TZTf4mk0QkKqRBd/KUNA4zUMb+PgZIBZIei0OSk4acHvWmoSDtu0mJ4nQ1d16dFdvU
	 UNIFzZjaf/Ueg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Jeff Roach <jeff.roach0@gmail.com>,
	Christian Cortner <ccortner@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] clk: qcom: gcc-glymur: Use PWRSTS_RET_ON flag for USB GDSCs
Date: Mon, 21 Dec 2026 12:06:27 -0500
Message-ID: <20261221171316.1184659-1072-sashal@kernel.org>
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

From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

[ Upstream commit 39477c344da4ecc63229d9d7518857ff37f7fa96 ]

The USB GDSCs on Glymur are currently configured with PWRSTS_OFF_ON,
which allows the GDSC framework to fully collapse these power domains
during gdsc_disable(). When these GDSCs collapse, the corresponding USB
configurations are not retained in USB host mode use-cases and this breaks
the resume of USB controller from suspend.

To avoid this, configure the USB GDSC power states to PWRSTS_RET_ON. This
prevents the GDSC from powering off during gdsc_disable(), and allows
hardware to retain the USB configurations across USB host mode use-cases.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Link: https://patch.msgid.link/20261016-glymur-usb-ret-on-v1-1-1790a523fd9c@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The USB GDSC flags in this 7.3.6 tree still fully power-collapse Glymur
USB host domains, which drops controller state across s2idle. The change
only switches those existing domains to retention and should be
backported.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [clk: qcom / gcc-glymur] [Use] [switch USB GDSC
power states from `PWRSTS_OFF_ON` to `PWRSTS_RET_ON` so host-mode USB
survives suspend].

**Step 1.2.** Record:
- No `Fixes:` tag (expected for this review).
- `Tested-by: Jeff Roach` — HP OmniBook X 16 (Mahua).
- `Tested-by: Christian Cortner` — Asus Zenbook A16 (UX3607OA).
- `Reviewed-by: Dmitry Baryshkov`, `Reviewed-by: Abel Vesa`.
- `Link: https://patch.msgid.link/20261016-glymur-usb-ret-
  on-v1-1-1790a523fd9c@oss.qualcomm.com`
- `Signed-off-by: Jagadeesh Kona`, `Signed-off-by: Bjorn Andersson`.
- No `Cc: stable` (not a negative signal). No syzbot tag.
- Two independent testers on shipping laptops is a strong real-world
  signal.

**Step 1.3.** Record: With `PWRSTS_OFF_ON`, `gdsc_disable()` fully
collapses the USB GDSCs. Host-mode USB register state is not kept, so
the USB controller fails to resume from suspend. The fix keeps those
domains in `PWRSTS_RET_ON` so software does not power them off. No stack
trace in the message itself; the failure mode is USB resume breakage. No
version range is named.

**Step 1.4.** Record: This is an explicit bug fix, not a hidden one.
“Use” here changes a power-state flag to stop a suspend/resume failure.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/clk/qcom/gcc-glymur.c` only. Ten
`.pwrsts` assignments change from `PWRSTS_OFF_ON` to `PWRSTS_RET_ON` (10
insertions, 10 deletions). Structures touched: `gcc_usb20_prim_gdsc`,
`gcc_usb30_mp_gdsc`, `gcc_usb30_prim_gdsc`, `gcc_usb30_sec_gdsc`,
`gcc_usb30_tert_gdsc`, `gcc_usb3_mp_ss0_phy_gdsc`,
`gcc_usb3_mp_ss1_phy_gdsc`, `gcc_usb_0_phy_gdsc`, `gcc_usb_1_phy_gdsc`,
`gcc_usb_2_phy_gdsc`. `gcc_usb4_{0,1,2}_gdsc` stay `PWRSTS_OFF_ON`.
Scope: single-file data change.

**Step 2.2.** Record: Before, those GDSCs advertise OFF and ON.
`gdsc_disable()` therefore calls `gdsc_toggle_logic(..., GDSC_OFF)` and
collapses the domain. After, `pwrsts == PWRSTS_RET_ON` makes
`gdsc_disable()` return 0 and leave the domain on, so hardware can
retain state and enter retention only when the parent domain drops.
Affected path: genpd power-off during USB runtime suspend and system
suspend, not probe.

**Step 2.3.** Record: Hardware workaround / power-domain correctness.
`PWRSTS_OFF` is what allows collapse (`drivers/clk/qcom/gdsc.c` checks
`sc->pwrsts & PWRSTS_OFF`, then powers off unless `sc->pwrsts ==
PWRSTS_RET_ON`). `RETAIN_FF_ENABLE` was already set and is not enough:
the init comment says turning the GDSC off destroys the register
contents the retain bit was meant to save. USB4 domains are deliberately
unchanged.

**Step 2.4.** Record: The fix is obviously correct against the existing
GDSC state machine. It adds no lock, no API, and no new control flow.
Regression risk is limited to Glymur USB power domains staying in
retention instead of OFF, which is the same pattern already used for USB
on SM8650, SC8180X, and QCS8300 in this tree. Slightly higher idle power
on those domains is the intended tradeoff so resume works.

## Phase 3: Git history

**Step 3.1.** Record: `git blame -L 7747,7756 v7.3.6 --
drivers/clk/qcom/gcc-glymur.c` attributes `.pwrsts = PWRSTS_OFF_ON` to
`efe504300a170` (“clk: qcom: gcc: Add support for Global Clock
Controller”, Taniya Das, author date 2025-08-25, commit date
2025-09-03). That commit is an ancestor of `v7.3.6`. The bug has been in
this tree for the whole life of the Glymur GCC driver.

**Step 3.2.** Record: No `Fixes:` tag. The introducing commit is
`efe504300a170`, and it is in this tree. No intermediate change of these
USB `.pwrsts` lines before this fix.

**Step 3.3.** Record: Recent history on this file is clock-flag and mux
work (`halt check`, SDCC `shared_floor_ops`, runtime PM, UFS mux ops).
None of those is a prerequisite for this flag change. Lore subject is
`v1-1`: a single standalone patch, not `X/Y`.

**Step 3.4.** Record: Jagadeesh Kona is a regular Qualcomm clock
contributor (GCC, CAMCC, videocc, GDSC), not the subsystem maintainer.
The patch was reviewed by Dmitry Baryshkov and Abel Vesa and applied by
Bjorn Andersson.

**Step 3.5.** Record: `PWRSTS_RET_ON` and the early return in
`gdsc_disable()` already exist at `v7.3.6`
(`drivers/clk/qcom/gdsc.c:379`). `CONFIG_CLK_GLYMUR_GCC` selects
`QCOM_GDSC`. The only `gcc-glymur.c` delta between `v7.3.6` and the
parent of this change is the unrelated `subsys_platform_driver()`
conversion at the driver registration site. The GDSC initializers match,
so the patch stands alone.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` found one revision only: v1, 2026-10-16,
https://lore.kernel.org/linux-clk/20261016-glymur-usb-ret-
on-v1-1-1790a523fd9c@oss.qualcomm.com/. No v2. No NAKs. Bjorn Andersson
replied “Applied, thanks!” on 2026-11-08 (upstream commit
`39477c344da4`). Testers:
- Jeff Roach: usb_hs (webcam) died with an SMMU context fault after
  s2idle resume on the HP OmniBook X 16; this patch fixes it.
- Christian Cortner: without the patch, s2idle aborted with `-22` from
  `xhci-hcd`; with it, 19 suspend/resume cycles and no USB errors.
No reviewer asked for `Cc: stable`.

**Step 4.2.** Record: Original recipients include Bjorn Andersson, Abel
Vesa, Stephen Boyd, `linux-arm-msm`, and `linux-clk`. The qcom
maintainer applied it; two qcom clock reviewers gave `Reviewed-by`.

**Step 4.3.** Record: The bug report is the patch thread itself,
confirmed by two laptop owners. Symptoms are s2idle abort and a post-
resume SMMU fault that kills the USB host, not a theoretical warning.

**Step 4.4.** Record: Not part of a multi-patch series. Same class of
fix already exists in this tree for other SoCs (`8b75c2973997e` SM8650
USB, `25bc96f26cd6c` SC8180X USB, `d8638610e0c9e` QCS8300 USB), each
describing xHCI resume failure when USB GDSCs use `PWRSTS_OFF_ON`.

**Step 4.5.** Record: A stable-list search for `gcc-glymur
PWRSTS_RET_ON` did not find this USB patch. It only surfaced an older,
separate PCIe GDSC series. Nothing there argues against this USB change.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: No functions are edited. The change is the ten
`struct gdsc` initializers listed in Phase 2. The behavior change is
inside existing `gdsc_disable()`.

**Step 5.2.** Record: Those structs are installed in
`gcc_glymur_gdscs[]` and registered through the GCC driver.
`gdsc_init()` sets `sc->pd.power_off = gdsc_disable` unless already set.
The PM core calls that on domain power-off. In DT, `usb_0`
(`qcom,glymur-dwc3`) uses `power-domains = <&gcc GCC_USB30_PRIM_GDSC>`
and `iommus = <&apps_smmu ...>`, which matches the reported xHCI and
SMMU faults.

**Step 5.3.** Record: On `PWRSTS_OFF_ON`, `gdsc_disable()` clears
memory-on bits and calls `gdsc_toggle_logic(sc, GDSC_OFF)`. On
`PWRSTS_RET_ON` it returns 0. Retention itself is a hardware transition
when the parent domain drops (`gdsc.h` and the comment at `gdsc.c:372`).

**Step 5.4.** Record: Reachable from normal laptop s2idle and from USB
runtime PM. A user who can suspend the machine hits it. Not a privilege-
escalation bug.

**Step 5.5.** Record: The same OFF-versus-retention mistake was already
fixed for USB on SM8650, SC8180X, and QCS8300. USB4 GDSCs on Glymur are
left at `PWRSTS_OFF_ON`; testers’ failures are on the USB host
controller, whose GDSC this patch does change.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is `v7.3.6-9106-gd1461b6bd0c5b`,
Makefile `7.3.6`. `drivers/clk/qcom/gcc-glymur.c` exists at `v7.3.6`
with these USB GDSCs still set to `PWRSTS_OFF_ON`. The bug is in this
tree. `gdsc_disable()`’s `PWRSTS_RET_ON` early-return is also in
`v7.3.6`.

**Step 6.2.** Record: Clean apply. Between `v7.3.6` and the patch
parent, `gcc-glymur.c` differs only in the platform-driver registration
block (`git diff --stat`: 12 lines at the bottom of the file). The GDSC
initializers are unchanged, so the hunks match this tree.

**Step 6.3.** Record: `git log v7.3.6..HEAD -- drivers/clk/qcom/gcc-
glymur.c` shows no other fix for these USB power states. No alternate
fix is in the 7.3.6 baseline.

## Phase 7: Subsystem context

**Step 7.1.** Record: Qualcomm clock / GDSC power domains
(`drivers/clk/qcom`). Criticality: IMPORTANT for Glymur users (USB, and
the GCC driver also feeds UART, UFS, SD), PERIPHERAL relative to all
kernel users. The changed data is Glymur-only.

**Step 7.2.** Record: The file is actively maintained (pipe-clock flags,
SDCC ops, runtime PM, UFS muxes), but this particular bug dates from the
original driver add in 2025, not from a follow-up refactor.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific. Glymur devices with
`CONFIG_CLK_GLYMUR_GCC` (default `ARCH_QCOM`), including the in-tree
Asus Zenbook A16 DTB and the tested HP OmniBook X 16.

**Step 8.2.** Record: Trigger is s2idle (and any genpd power-off of
these USB domains). Both testers hit it on ordinary suspend. Not an
unprivileged memory-safety exploit; it is a normal laptop suspend path.

**Step 8.3.** Record: s2idle aborts with `-22` from `xhci-hcd`, or
resume continues and the USB host (webcam on the HP) dies with an SMMU
context fault. Severity HIGH for those machines: suspend is broken and
USB does not come back. Not a universal panic.

**Step 8.4.** Record: Benefit is high for every Glymur laptop that
suspends. Risk is very low: ten flag stores, existing GDSC behavior,
reviewed and tested on two boards, no API or locking change. Benefit
outweighs risk.

## Phase 9: Synthesis

**For:** Real s2idle failure on two shipping laptops; mechanism matches
`gdsc_disable()`; identical USB retention fixes already used on other
Qualcomm GCCs; small; no new API; driver and bug both present in 7.3.6;
`PWRSTS_RET_ON` support already in this tree’s GDSC core; maintainer-
applied and reviewed.

**Against:** Effect is limited to Glymur. Domains no longer fully
collapse in software (accepted on the other SoCs so USB state survives).
USB4 GDSCs are not changed; that does not block the reported host-mode
bug. No stable-list nomination of this particular patch.

**Unresolved:** None that affect the decision. Stable-list search did
not discuss this USB patch.

Stable rules:
1. Obviously correct and tested? **PASS** — matches `gdsc_disable()`,
   two `Tested-by`, two `Reviewed-by`, applied by the qcom maintainer.
2. Fixes a real bug that affects users? **PASS** — s2idle abort and
   post-resume USB/SMMU failure on two laptops.
3. Important issue? **PASS** — suspend/resume failure and loss of the
   USB host. Severity HIGH for Glymur users. This is a suspend quirk for
   hardware that is already supported.
4. Small and contained? **PASS** — one file, ten assignments.
5. No new features or APIs? **PASS** — existing `PWRSTS_RET_ON` flag
   only.
6. Applies to this tree? **PASS** — buggy initializers are in `v7.3.6`;
   GDSC core already implements the flag; surrounding context matches.

Exception category: hardware suspend/resume workaround for an existing
driver, same class as the other Qualcomm USB GDSC retention fixes.

## Verification

- [Phase 1] Parsed subject and body. Tags: two `Tested-by`, two
  `Reviewed-by`, lore `Link`, author and maintainer `Signed-off-by`. No
  `Fixes:`, no `Cc: stable`, no syzbot.
- [Phase 2] Diff is ten `.pwrsts` flips in `drivers/clk/qcom/gcc-
  glymur.c`. USB4 GDSCs stay `PWRSTS_OFF_ON`.
- [Phase 2] `gdsc.c:369-380` at this tree: `PWRSTS_OFF` collapses the
  domain; `PWRSTS_RET_ON` returns 0 from `gdsc_disable()`.
  `gdsc.h:59-60` defines both flags.
- [Phase 3] `git blame` at `v7.3.6`: USB20 `.pwrsts = PWRSTS_OFF_ON`
  comes from `efe504300a170`. `git merge-base --is-ancestor
  efe504300a170 v7.3.6` exit 0.
- [Phase 3] `git log v7.3.6..HEAD -- drivers/clk/qcom/gcc-glymur.c`: no
  other USB pwrsts fix. `git diff --stat v7.3.6 <fix-parent>` is only
  the platform-driver block (12 lines).
- [Phase 3] `v7.3.6:drivers/clk/qcom/gdsc.c:379` already has the
  `PWRSTS_RET_ON` check. `8d4f342369d0d` (Glymur runtime PM) is an
  ancestor of `v7.3.6`.
- [Phase 3] Precedent messages read: `8b75c2973997e`, `25bc96f26cd6c`,
  `d8638610e0c9e` (USB GDSC retention, xHCI resume errors).
- [Phase 4] `b4 dig -c db9b0f6af26d2`: v1 only,
  https://lore.kernel.org/linux-clk/20261016-glymur-usb-ret-
  on-v1-1-1790a523fd9c@oss.qualcomm.com/
- [Phase 4] `b4 dig -w`: Bjorn Andersson, Abel Vesa, Stephen Boyd,
  `linux-arm-msm`, `linux-clk`.
- [Phase 4] mbox: Jeff Roach SMMU fault on HP OmniBook X 16; Christian
  Cortner xhci `-22` / 19 clean cycles on Zenbook A16; Dmitry and Abel
  `Reviewed-by`; Bjorn “Applied”.
- [Phase 4] lore.kernel.org/stable search for this USB change: no
  discussion of this patch (only an older PCIe GDSC series).
- [Phase 5] `gcc_glymur_gdscs[]` registers the structs. `glymur.dtsi`
  `usb_0` uses `GCC_USB30_PRIM_GDSC` and `apps_smmu`.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. `v7.3.6` file has
  `PWRSTS_OFF_ON` on these USB GDSCs.
- [Phase 6] `CONFIG_CLK_GLYMUR_GCC` exists, selects `QCOM_GDSC`, default
  `ARCH_QCOM`.
- [Phase 8] Failure mode taken from the testers’ mail, not inferred:
  s2idle abort and SMMU context fault. Severity HIGH on Glymur, not
  universal.

This is a tested, one-file suspend fix for USB host domains that already
exist in 7.3.6. The GDSC core in this tree already implements the
retention behavior the patch selects.

**YES**

 drivers/clk/qcom/gcc-glymur.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/qcom/gcc-glymur.c b/drivers/clk/qcom/gcc-glymur.c
index 7195d37bd7703..086c9d2081d0b 100644
--- a/drivers/clk/qcom/gcc-glymur.c
+++ b/drivers/clk/qcom/gcc-glymur.c
@@ -7778,7 +7778,7 @@ static struct gdsc gcc_usb20_prim_gdsc = {
 	.pd = {
 		.name = "gcc_usb20_prim_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7790,7 +7790,7 @@ static struct gdsc gcc_usb30_mp_gdsc = {
 	.pd = {
 		.name = "gcc_usb30_mp_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7802,7 +7802,7 @@ static struct gdsc gcc_usb30_prim_gdsc = {
 	.pd = {
 		.name = "gcc_usb30_prim_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7814,7 +7814,7 @@ static struct gdsc gcc_usb30_sec_gdsc = {
 	.pd = {
 		.name = "gcc_usb30_sec_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7826,7 +7826,7 @@ static struct gdsc gcc_usb30_tert_gdsc = {
 	.pd = {
 		.name = "gcc_usb30_tert_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7838,7 +7838,7 @@ static struct gdsc gcc_usb3_mp_ss0_phy_gdsc = {
 	.pd = {
 		.name = "gcc_usb3_mp_ss0_phy_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7850,7 +7850,7 @@ static struct gdsc gcc_usb3_mp_ss1_phy_gdsc = {
 	.pd = {
 		.name = "gcc_usb3_mp_ss1_phy_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7898,7 +7898,7 @@ static struct gdsc gcc_usb_0_phy_gdsc = {
 	.pd = {
 		.name = "gcc_usb_0_phy_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7910,7 +7910,7 @@ static struct gdsc gcc_usb_1_phy_gdsc = {
 	.pd = {
 		.name = "gcc_usb_1_phy_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -7922,7 +7922,7 @@ static struct gdsc gcc_usb_2_phy_gdsc = {
 	.pd = {
 		.name = "gcc_usb_2_phy_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
-- 
2.53.0

