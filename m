Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873680;
	b=MJZvA6MmJqwAAtSlnHvFO61BjznINwexM0bCYoqTZ3OCLF1ppCv6NjqiAvTuDWp/XOIO
	 zOZ/K10+DuheRy+aDF4ijPJEo9syQ14nVfGiQyOjvLb+JnmhKvIKqMYlTEuFe9KBLgpBx
	 nkv7KijMNg11JeAxExqgGeBdyYofM02XPh33to4Ij3U9T0Mhhwi0/SxlOArk/qAYI1qq9
	 mT0hZKZvN1NZd9XgXJA1iuvd+vA5YI33zPc9+7C7u8cuxscA3wSC4QUi+KwQDTmF93WTA
	 BJ3IXcLtToqBpr76djZ4ilkpUrd9fAyjw7FLYf7Ie4gUMiD7EdbG/sWE4msxUnENFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6JRDwuH9oiqQbToSFpAUvcojwfPutVpeCPMry0aiQzY=;
	b=5rSaBed20Apg09Evj5dNwJkgoITWyxMElS6XW4yEvnj9anbsJ9i7YCbBihW0+8rb3AJG
	 +FRZfRs7xN4SRGo/6oo8Gmkf3Z0Huc4uR16d5smA4+v2t6P/+earDorvK1sf07EaAljCi
	 SF9kjST6qF7K6iW+9fvuWjIXyqpr+k9lZR9YOVQIZjIcWcqluaji0TnM7ajM1iAkBERL9
	 5BhF1VgdLqVCfaXMqpOrmjxMVFemTR6dJk8L05wj8FgJJYqez3nmQSX0Q71+OBwuBKII3
	 6NHrSHrOWmRHtld0W7JRrhS5BVB+BtWH/fOekcAHtIOk99JaWIAaBC7LwR8u0Au1UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIbSzz6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F6D60A2BCC;
	Mon, 21 Dec 2026 17:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIbSzz6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3531F1F000D9;
	Mon, 21 Dec 2026 17:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873680;
	bh=6JRDwuH9oiqQbToSFpAUvcojwfPutVpeCPMry0aiQzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mIbSzz6Tq+o7oLGaVSNvk9GvaF+MHL7ySnf+oLNgg3vmF+aLWYTRBcYDZ1EArn6sU
	 Suy047ZYWG6fXNg8lsI9UHL5VjQ3vomZwOISWUFF4mUTF9Dwls67W0jP8m2SJqYllj
	 eMV/SlM4bXPjib1FfgEYGzJ1yMgwu3onUB2pnRmqWp3GSaTedlwroQB+JOWDyfN2/m
	 GjtNpjs03bq7hVZ6DX3mj7Q314+dnT23YKIT+MYNKrzvnjbPmSELpKq3JlafN2d8FA
	 1cqWcRsClinD3JxNvCwF5Y8lnZENzRy76L/r9nAzdrweUmj14cKg7UZjEoLoOgp3UP
	 2hUYEP5UDEvjQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Sasha Levin <sashal@kernel.org>,
	magnus.damm@gmail.com,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] soc: renesas: Kconfig: Enable ICU support for RZ/G3E and RZ/V2N
Date: Mon, 21 Dec 2026 11:52:57 -0500
Message-ID: <20261221171316.1184659-262-sashal@kernel.org>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

[ Upstream commit a251a759b52082627f2e78068560e29765de1ae7 ]

Explicitly select the RZ/V2H ICU driver for RZ/G3E and RZ/V2N, as GPIO
and IRQ interrupts are routed through the ICU block on these SoCs.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Link: https://patch.msgid.link/20260925224927.14951-1-prabhakar.mahadev-lad.rj@bp.renesas.com
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should a251a759b5208 ("soc: renesas: Kconfig: Enable ICU support for
RZ/G3E and RZ/V2N") go to v7.3.6?

Yes. It is a two-line Kconfig fix that adds a missing `select`. Without
it, an arm64 config that enables RZ/G3E or RZ/V2N but not RZ/V2H(P)
builds a kernel whose pinctrl/GPIO driver never probes on those boards.
The ICU driver, the ICU DT nodes and the pinctrl dependency on the ICU
are all already in this tree.

## Phase 1: commit message

- **1.1 Subject.** `soc: renesas: Kconfig:`; verb "Enable"; adds a
  missing Kconfig select of the ICU irqchip driver for two SoCs.
- **1.2 Tags.**
  - Author SoB: Lad Prabhakar (Renesas).
  - Reviewed-by and committer SoB: Geert Uytterhoeven, the Renesas SoC
    maintainer.
  - Link: patch.msgid.link/20260925224927.14951-1-...
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body.** On these SoCs, GPIO and IRQ interrupts are routed
  through the ICU, so the ICU driver must be selected. The message gives
  no symptom.
- **1.4 Hidden fix.** Yes. It is phrased as "enable", but it fixes a
  missing dependency: the hardware cannot route GPIO/IRQ interrupts
  without the ICU driver.

## Phase 2: diff

- **2.1 Inventory.** One file, `drivers/soc/renesas/Kconfig`, +2/−0.
  `select RENESAS_RZV2H_ICU` is added to `ARCH_R9A09G047` and
  `ARCH_R9A09G056`.
- **2.2 Before and after.**
  - Before: `RENESAS_RZV2H_ICU` is only selected by `ARCH_R9A09G057`.
  - After: G3E and V2N select it too, matching what G057 already does.
- **2.3 Mechanism.** Kconfig dependency fix. `RENESAS_RZV2H_ICU` is
  `bool "..." if COMPILE_TEST` with no default, so a normal user cannot
  enable it by hand.
  - In this tree, the pinctrl node in `r9a09g047.dtsi` and
    `r9a09g056.dtsi` has `interrupt-parent = <&icu>`.
  - `rzg2l_gpio_register()` returns `-EPROBE_DEFER` when
    `irq_find_host()` finds no ICU domain, and `rzg2l_pinctrl_probe()`
    passes that up. With no ICU driver, pinctrl defers forever and every
    device that needs pinmux or GPIO waits on it.
  - DMAC request routing (`rzv2h_icu_register_dma_req`) also silently
    falls back to an empty inline stub.
- **2.4 Quality.** Obviously correct: it copies the existing G057 line.
  The selected symbol has no `depends on`, and it only selects
  `GENERIC_IRQ_CHIP` and `IRQ_DOMAIN_HIERARCHY`, so no unmet-dependency
  warnings are possible. Regression risk is close to zero.

## Phase 3: git history

- **3.1 Blame.** The G057 select came from 0d7605e75ac2d (ICU driver,
  v6.13 merge window, irq-core-2024-11-18). The G047/G056 entries never
  had the select.
  - RZ/G3E driver support is 399b279998523 (irq-drivers-2025-03-23,
    v6.15); its DT node is b7509775670d6 (v6.16 cycle).
  - RZ/V2N driver support is 8d4c354bef3cc (irq-drivers-2026-02-09,
    v7.0); its DT node is b449dbc0bb030 (v7.0 cycle).
- **3.2 Fixes: tag.** None. The bug is effectively present since the ICU
  DT node landed for each SoC, and both are in v7.3.
- **3.3 Related changes.** The sibling commit 1bea7e94bf09e ("Enable ICU
  support on RZ/N2H") made the same kind of change for RZ/N2H. This
  patch is standalone, not part of a series.
- **3.4 Author.** Lad Prabhakar is a Renesas engineer and a regular
  contributor to the rzv2h ICU driver and the RZ SoC code.
- **3.5 Dependencies.** None. Both selected and selecting symbols exist
  in this tree.

## Phase 4: mailing list

- **4.1 Thread.** `b4 dig` found a single v1 with one reply. Geert gave
  his Reviewed-by and said he would queue it in renesas-devel for v7.4,
  not as an urgent fix. No NAKs and no stable nomination.
- **4.2 Recipients.** Geert, Magnus Damm, linux-renesas-soc, LKML, Biju
  Das and Fabrizio Castro (author of the ICU driver).
- **4.3 Bug report.** None exists; the issue was found by the vendor.
- **4.4 Series.** Standalone.
- **4.5 Stable discussion.** No stable-list search was run (UNVERIFIED).

## Phase 5: code semantics

- **5.1–5.3 Affected code.** `irq-renesas-rzv2h.c` matches both
  `renesas,r9a09g047-icu` and `renesas,r9a09g056-icu` in this tree.
  Users of the ICU:
  - the pinctrl-rzg2l GPIO irqchip, whose parent domain is the ICU;
  - rz-dmac, via `.icu_register_dma_req`.
- **5.4 Reachability.** The failure happens at boot, on every boot of an
  affected board with an affected config.
- **5.5 Similar cases.** `ARCH_RZG2L` selects `RENESAS_RZG2L_IRQC` the
  same way, and RZ/N2H got the same fix in 1bea7e94bf09e.

## Phase 6: this tree

- **6.1 Present?** Tree is v7.3.6. `ARCH_R9A09G047` and `ARCH_R9A09G056`
  lack the select; the ICU driver, the DT nodes and the pinctrl
  dependency on the ICU are all present.
- **6.2 Applies?** `git apply --check` succeeds, both hunks at an 8-line
  offset.
- **6.3 Already fixed?** No other fix for this is in the tree.

## Phase 7: subsystem

- **7.1** Renesas arm64 SoC Kconfig, which is PERIPHERAL (platform-
  specific).
- **7.2** An actively developed SoC family.

## Phase 8: impact and risk

- **8.1 Who is affected.** Users of RZ/G3E or RZ/V2N boards whose config
  leaves out `ARCH_R9A09G057`. Defconfig users are not affected, because
  every `ARCH_R9A09G0*` defaults to y under `ARCH_RENESAS`. Trimmed
  product or BSP configs are the case that breaks.
- **8.2 Trigger.** Every boot with such a config. The user cannot work
  around it without enabling `COMPILE_TEST` or an unrelated SoC.
- **8.3 Severity.** HIGH for affected boards: pinctrl never probes, so
  there are no GPIOs or GPIO interrupts and every pinctrl consumer
  defers forever. DMA request routing also silently does nothing.
- **8.4 Benefit vs. risk.** The benefit is moderate (a narrow
  population, but a total functional failure for it). The risk is very
  low: a two-line `select` with no dependencies, and no change for
  configs that already build the ICU.

## Phase 9: synthesis

**For:**
- It fixes a real missing dependency that leaves pinctrl/GPIO unable to
  probe on G3E/V2N-only configs.
- The ICU symbol cannot be enabled manually without `COMPILE_TEST`.
- Two lines, the same pattern as the G057 entry, reviewed by the
  maintainer, and applies cleanly.
- Kconfig dependency fixes are an accepted stable category.

**Against:**
- No Fixes:, no bug report, and the maintainer queued it for the next
  merge window rather than as a fix.
- Defconfig users are unaffected.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct | PASS |
| 2 | Fixes a real bug | PASS (missing select leads to pinctrl probe
deferral) |
| 3 | Important issue | PASS (affected boards lose pinctrl/GPIO
entirely), though for a narrow set of configs |
| 4 | Small and contained | PASS (+2 lines) |
| 5 | No new features | PASS |
| 6 | Applies to this tree | PASS (verified) |

**Exception category:** build/Kconfig dependency fix.

## Verification

- [Phase 1] Read the commit message and tags of a251a759b5208 in
  origin/master (next-20261030).
- [Phase 2] Read the diff (+2 select lines). Confirmed in
  `drivers/irqchip/Kconfig:323` that `RENESAS_RZV2H_ICU` is promptable
  only under `COMPILE_TEST`, has no default, and selects only
  `GENERIC_IRQ_CHIP` and `IRQ_DOMAIN_HIERARCHY`.
- [Phase 2] `git grep RENESAS_RZV2H_ICU`: the only selector in this tree
  is `ARCH_R9A09G057`.
- [Phase 2] `include/linux/irqchip/irq-renesas-rzv2h.h`: the DMA req/ack
  helpers become empty inline stubs when the symbol is off.
- [Phase 2] `pinctrl-rzg2l.c:3191-3194`: `irq_find_host()` returning
  NULL gives `-EPROBE_DEFER`. Lines 3332-3334: the probe passes that
  error up.
- [Phase 3] `git blame`: the G057 select came from 0d7605e75ac2d. `git
  describe --contains` dated the G3E/V2N driver support and DT nodes as
  listed in Phase 3, all before v7.3.
- [Phase 3] Looked at the sibling commit 1bea7e94bf09e (RZ/N2H ICU
  select).
- [Phase 4] `b4 dig -c` and `-a`: one revision, v1. `b4 dig -m`: Geert's
  Reviewed-by, queued for v7.4 via renesas-devel, no objections, no
  stable request.
- [Phase 5] DT check: the pinctrl nodes in `r9a09g047.dtsi` and
  `r9a09g056.dtsi` use `interrupt-parent = <&icu>`, and the ICU driver
  matches both compatibles. Boards that use these SoCs:
  r9a09g047e57-smarc and r9a09g056n48-rzv2n-evk.
- [Phase 6] `git describe HEAD` = v7.3.6; current Kconfig lacks both
  selects; `git apply --check` succeeds.
- UNVERIFIED: I could not run a Kconfig-only reproduction, because an O=
  build from this worktree is refused while the source tree is not
  clean. The claim that the ICU symbol drops out when G057 is off rests
  on reading the Kconfig: it has no default and G057 is its only
  selector.
- UNVERIFIED: no stable-list search was run.
- UNVERIFIED: no runtime boot test showing the pinctrl deferral; it is
  inferred from reading the code.

The fix is two lines, obviously correct, and applies cleanly. It
restores working pinctrl/GPIO on RZ/G3E and RZ/V2N configs that leave
out RZ/V2H(P), with essentially no regression risk.

**YES**

 drivers/soc/renesas/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index eb8ac0d47d9d4..7036e506ddaa3 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -410,6 +410,7 @@ config ARCH_R9A09G011
 config ARCH_R9A09G047
 	bool "ARM64 Platform support for R9A09G047 (RZ/G3E)"
 	default y if ARCH_RENESAS
+	select RENESAS_RZV2H_ICU
 	select SYS_R9A09G047
 	help
 	  This enables support for the Renesas RZ/G3E SoC variants.
@@ -417,6 +418,7 @@ config ARCH_R9A09G047
 config ARCH_R9A09G056
 	bool "ARM64 Platform support for R9A09G056 (RZ/V2N)"
 	default y if ARCH_RENESAS
+	select RENESAS_RZV2H_ICU
 	select SYS_R9A09G056
 	help
 	  This enables support for the Renesas RZ/V2N SoC variants.
-- 
2.53.0

