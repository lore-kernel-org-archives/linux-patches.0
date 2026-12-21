Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873533;
	b=HkOg7AWY9bbcm/JqMt2L/0/B7DjlSOI22rSCwd5FZrz4phJt3dEeTJLi5svM5suocfQS
	 z4sTcKmxTfcBZDBFiedkpvFJRV1IKap7kKgf7M4zaouIpoSpQYH2kMaJlni4ZihIH8pJs
	 I1vdBM/Cqdv4vlZNBwN+VZ56FXLzh2tHt2QDKOnWywUk4XddWatlS4mPgTd/A3t8nVmE/
	 Q+VGcc1aHIo6tsyOmLJTnE7VdgxE1Fuf6rTtpLmOeTP8QD66MhwxpSi3vIomX5Wg/Casa
	 5YdIsmEys8eGj5LA+N9250AciHV/VhC0Y7hKBFfpcqWkyyAREgoSqBd/tu6CW+qFmkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3k3ebXdKDYPBcATzt8q9vJcLeUHNk/SfCQlWd7cdzZ4=;
	b=2UAWtI0Td+R6Ksu71HjpxpmLGhSsqY4xb5CaPytpPAR/Ta6Gd4M7duWUng9VWAMmNbak
	 96HnJ0lMTr5hdccBX6QUfHPRn83xYG03Y68KT/xRuWgLlX58mhN4iYIs+iZfN3WeqyMXU
	 Z0uYeYabU8Ockm3f23UocOJ7aYRh3SmJewlnQdoCpdExRfA4rcOltpNm3hTqMbB8ydjtt
	 6FBve8dhyH2+A8JJ7JWVKhYMrnrOFf6uCa6yZdq/Cu7DnSo3+B3789p6HkLS4TvfAn6pf
	 y6u1wHEe7J6h42ZBz0hS49eU1iD32xS9Lw65CDQ6YtdrPIBd0NyqQjobVgWjhwS667w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVufkQuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1946075424;
	Mon, 21 Dec 2026 17:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVufkQuQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18CD1F000E7;
	Mon, 21 Dec 2026 17:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873533;
	bh=3k3ebXdKDYPBcATzt8q9vJcLeUHNk/SfCQlWd7cdzZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RVufkQuQQwRPPGO0qoexHH/QzFdAuKk4bqd951T42bBV75+XkafmVjgxSp5WByisn
	 5RsKQ7PfHvfQ1yvStsEnP/B8YQHxA64nY8VGzoKVsV4DHOYOz9PQXnEqYIT45cZ93w
	 1lm0VYeUJqdn/mizjPKXByZZPgWatg3m/t4uVBicn7qLjkRJsvz/6Tl8VAAq6bamAp
	 nYZqVpD/oAGZ36IngewHTpxwkzOnx6W6PQfWncRQkApKlIEfEy7IpUI535QaVT18Gz
	 kQ/1LjRbGKVU0m9mDyI6QhHhFXc0hk52TO24363oPmVc7bx+2drW0+4I7AoFjH5WAQ
	 8nP/0S+8dOQqQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	andersson@kernel.org,
	agross@kernel.org,
	linus.walleij@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] pinctrl: qcom: spmi-gpio: Add PMAU0102 GPIO support
Date: Mon, 21 Dec 2026 11:51:36 -0500
Message-ID: <20261221171316.1184659-181-sashal@kernel.org>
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

From: Dhruvin Rajpura <drajpura@qti.qualcomm.com>

[ Upstream commit 1cc8b87bd9719f5c496d27a1b4d2892947ba70d5 ]

Add support for the PMAU0102 PMIC GPIO block, which has 12 GPIOs,
used on Nord platform.

Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Link: https://patch.msgid.link/20260830042939.144376-3-shengchao.guo@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The PMAU0102 change is a one-line OF compatible added to the existing
SPMI PMIC GPIO driver. It should be backported to this 7.3.6 tree.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [pinctrl: qcom: spmi-gpio] [Add] [PMAU0102 GPIO
support — 12 GPIOs on the Nord platform].

**Step 1.2:** Tags on `1cc8b87bd9719f5c496d27a1b4d2892947ba70d5`:

- Signed-off-by: Dhruvin Rajpura `<drajpura@qti.qualcomm.com>` (author)
- Signed-off-by: Shawn Guo `<shengchao.guo@oss.qualcomm.com>`
- Link: `https://patch.msgid.link/20260830042939.144376-3-
  shengchao.guo@oss.qualcomm.com`
- Signed-off-by: Bartosz Golaszewski
  `<bartosz.golaszewski@oss.qualcomm.com>` (pinctrl maintainer,
  committer)

No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
stable on this commit. The `-3` message id is the third mail in the
thread (cover, binding, driver), and the series itself is two patches.

**Step 1.3:** Record: The PMAU0102 PMIC GPIO block has 12 GPIOs and is
used on Nord. Without this compatible, a node with `qcom,pmau0102-gpio`
does not bind, so those pins never register. No crash, version range, or
stack trace is described. The cover letter states the block uses the
existing SPMI PMIC GPIO programming model, so the change is a new
compatible plus pin count.

**Step 1.4:** Record: This is hardware enablement, not a hidden bugfix.
It matches the device-ID exception in `Documentation/process/stable-
kernel-rules.rst` ("fix a real bug … or just add a device ID").

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/pinctrl/qcom/pinctrl-spmi-gpio.c`, +1/−0.
Function touched: `pmic_gpio_of_match[]` only. Scope: single-file, one
table entry.

**Step 2.2:** Record: Before, the OF table has no `qcom,pmau0102-gpio`,
so probe never runs for that node. After, the entry supplies match data
`12`, which `pmic_gpio_probe()` uses as `npins` via
`device_get_match_data()`. Only the probe path for that compatible
changes. Existing PMICs are unchanged.

**Step 2.3:** Record: [Hardware ID / OF compatible] [`.data` is only the
GPIO count, the same pattern as `qcom,pm8550-gpio` and `qcom,pmm8654au-
gpio`. No new registers, quirks, or subtypes.]

**Step 2.4:** Record: Obviously correct and minimal. Regression risk is
limited to a wrong pin count on this new compatible. Other match entries
are untouched. No new API, module parameter, or locking change. `git
apply --check` against this tree succeeded.

## Phase 3: Git history

**Step 3.1:** Record: The insertion sits between `qcom,pma8084-gpio`
(`4afc2a0c62a372`, 2021) and `qcom,pmc8380-gpio` (`db43edf669eafc`,
2024). The driver file starts at `eadff3024472f`. The same one-line
pattern is already in this tree for PMG1110 (`8a762912365d4e`), PM8010
(`bdb939247b269`), and PMCX0102/PMH01xx/PMK8850 (`120b6d1a22ee46`).

**Step 3.2:** Record: No Fixes: tag. Nothing to follow.

**Step 3.3:** Record: Recent history of this file is direction-handling
and more PMIC IDs (`19fc4240358be` and the ID commits above). Those
edits are around `pmic_gpio_get_direction()` / direction in/out, not the
match table. The driver patch does not depend on them. The series mate
is only the DT binding (`25f42a33ecf9`), which is documentation.

**Step 3.4:** Record: No earlier pinctrl commits by Dhruvin Rajpura in
this tree. Shawn Guo has prior Qualcomm pinctrl work here, including
`pinctrl: qcom: nord`. Bartosz Golaszewski committed it as the pinctrl
maintainer.

**Step 3.5:** Record: No prerequisite code. `pmic_gpio_probe()` already
consumes match data as a pin count (`drivers/pinctrl/qcom/pinctrl-spmi-
gpio.c` line 1114). The patch applies standalone. The binding patch is
not required for the driver to bind.

PMAU0102 regulators are already in this tree: `bb6ea5ae0b278`
(`regulator: rpmh-regulator: Add RPMH regulator support for Nord`,
2026-04-28), `qcom,pmau0102-rpmh-regulators` in `drivers/regulator/qcom-
rpmh-regulator.c` and the regulator binding.

## Phase 4: Mailing list

**Step 4.1:** Record: Thread `https://lore.kernel.org/all/20260830042939
.144376-1-shengchao.guo@oss.qualcomm.com/` (saved via `b4 mbox`). Cover:
"support amounts to documenting and registering a new compatible
string." Series is v1 only, two patches. Krzysztof Kozlowski Acked-by
the binding. Bartosz applied both on 2026-09-02 (`1cc8b87bd971` driver,
`25f42a33ecf9` binding). No NAK and no request for a new revision. No
Cc: stable suggestion.

An automated review on the binding asked whether `qcom,pmau0102` should
also be added to `Documentation/devicetree/bindings/mfd/qcom,spmi-
pmic.yaml`. That is schema coverage for the parent node.
`drivers/mfd/qcom-spmi-pmic.c` already matches the `qcom,spmi-pmic`
fallback (`N_USIDS(1)`), which is how this PMIC’s regulators are already
described.

**Step 4.2:** Record: To Bartosz Golaszewski. Cc: Bjorn Andersson, Linus
Walleij, Rob Herring, Krzysztof Kozlowski, Conor Dooley, Manivannan
Sadhasivam, linux-arm-msm, linux-gpio, devicetree. Binding maintainer
acked patch 1/2; pinctrl maintainer applied both.

**Step 4.3:** Record: No bug report, syzbot, or user crash. The "report"
is new-PMIC enablement for Nord.

**Step 4.4:** Record: Patch 1/2 adds `qcom,pmau0102-gpio` to `qcom,pmic-
gpio.yaml` (compatible enum, 12-GPIO `gpio-line-names` group, and the
gpio1–gpio12 note). Patch 2/2 is this driver line. Runtime needs only
patch 2/2. The binding is schema/documentation and is also absent from
this tree.

**Step 4.5:** Record: `https://lore.kernel.org/stable/?q=pmau0102`
returned no hits.

## Phase 5: Code semantics

**Step 5.1:** Record: `pmic_gpio_of_match` modified. `pmic_gpio_probe`
is the consumer and is not edited.

**Step 5.2:** Record: `pmic_gpio_of_match` is referenced only as
`.of_match_table` and `MODULE_DEVICE_TABLE(of, ...)`. The platform core
calls `pmic_gpio_probe()` when the compatible matches. Not an interrupt
or syscall path.

**Step 5.3:** Record: Probe reads `reg`, takes `npins` from match data,
allocates pin descriptors and pads, and registers a gpiochip of that
size. Parent SPMI USID comes from `dev->parent`. No per-PMIC register
quirk is selected from the table.

**Step 5.4:** Record: Reachable only when firmware/DT contains
`qcom,pmau0102-gpio`. No in-tree DTS under `arch/arm64/boot/dts/qcom`
names Nord or `pmau0102`. Users of an out-of-tree or later Nord DT hit
this path. Unprivileged users cannot trigger it.

**Step 5.5:** Record: The file is a long list of the same `{
.compatible, .data = ngpios }` entries, including several with 12 GPIOs.
This commit follows that pattern. The driver does not match a generic
`qcom,spmi-gpio` fallback, so the specific compatible is what binds the
device.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `drivers/pinctrl/qcom/pinctrl-spmi-
gpio.c` and `pmic_gpio_of_match` are present. `qcom,pmau0102-gpio` is
absent. `git merge-base --is-ancestor 1cc8b87bd971 HEAD` is false (exit
1). The commit is in `next-20260903` and not in 7.3.6. v7.3 was tagged
2026-10-18; v7.3.6 on 2026-11-23. The missing ID is the gap this
backport fills.

**Step 6.2:** Record: Clean apply. The only difference between the patch
parent’s copy of the file and HEAD is the direction get/set locking
added in 7.3 (`19fc4240358be`, about 29 lines around line 737). The
match-table context is identical, and `git apply --check` succeeded.

**Step 6.3:** Record: No earlier `pmau0102` GPIO entry and no alternate
fix in this file. Regulator support for the same PMIC is already
present.

## Phase 7: Subsystem

**Step 7.1:** Record: [pinctrl / Qualcomm SPMI PMIC GPIO] [IMPORTANT for
Nord and other Qualcomm boards that use this driver; PERIPHERAL relative
to the whole kernel. The driver itself is shared by every PMIC in the
table.]

**Step 7.2:** Record: Active. Multiple PMIC IDs and a direction-locking
fix landed in 2025–2026 and are in this tree.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and platform-specific. Affects
Nord boards whose DT uses `qcom,pmau0102-gpio`. Every other PMIC GPIO
user is unaffected. Nord clocks, mailbox, and PMAU0102 regulators are
already in 7.3; the GPIO block is the missing piece.

**Step 8.2:** Record: Trigger is probe of that compatible. It does not
happen on other hardware. An unprivileged user cannot trigger it.

**Step 8.3:** Record: Without the entry the GPIO provider does not bind,
so Nord PMIC GPIOs stay unavailable (no oops). With a wrong count, only
this new device would expose the wrong number of pins. Severity for
stable is the device-ID class: hardware does not work until the ID is
present. Not a crash, leak, or corruption fix.

**Step 8.4:** Record: Benefit is real for Nord on 7.3, where the rest of
this PMIC’s regulator support already exists. Risk is one line in a
match table, no shared behavior change. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: one-line ID in a driver that already exists; pin
count only; same pattern as IDs already shipped in 7.3; maintainer
applied it; binding maintainer acked the sibling doc patch; cover letter
states register compatibility; regulators for this PMIC are already in
this tree; patch applies cleanly; stable rules explicitly allow device
IDs.

Against: not a crash or corruption fix; no in-tree board DTS uses the
compatible yet; the YAML binding and the parent `qcom,pmau0102` MFD
schema entry are separate and still absent (schema only; probe uses the
`qcom,spmi-pmic` fallback).

Unresolved: the electrical pin count 12 is taken from the Qualcomm
author and the binding text; it is not independently verified from a
datasheet.

**Step 9.2:**

1. Obviously correct and tested? PASS — one table entry, maintainer
   applied, context matches this file.
2. Fixes a real bug that affects users? PASS — stable rules treat a new
   device ID as sufficient; Nord GPIO does not probe without it.
3. Important issue? PASS — device-ID enablement for a PMIC whose
   regulators are already in this tree. Not a CRITICAL oops.
4. Small and contained? PASS — +1 line, one file.
5. No new features or APIs? PASS — no new ABI; new compatible on an
   existing driver.
6. Applies to this tree? PASS — `git apply --check` succeeded.

**Step 9.3:** Record: Device ID addition (OF compatible) to an existing
driver. The sibling YAML update is a DT binding documentation addition
and is not part of this commit.

**Step 9.4:** Backport the driver line to 7.3.6. It enables PMAU0102
GPIOs on Nord without changing any other PMIC.

Verification:
- [Phase 1] `git show -s --format=fuller 1cc8b87bd971`: subject, SOBs,
  Link, no Fixes/Reported-by/Cc: stable
- [Phase 2] Diff is one line in `pmic_gpio_of_match`; probe uses
  `(uintptr_t) device_get_match_data()` as `npins` (line 1114)
- [Phase 2] `git apply --check` of the lore driver diff: APPLY_OK
- [Phase 3] `git blame -L 1278,1290`: neighbors from 2021 and 2024;
  PMG1110/PMCX0102 ID commits already in HEAD
- [Phase 3] `git merge-base --is-ancestor bb6ea5ae0b278 HEAD`: PMAU0102
  regulator support is in this tree
- [Phase 3] `git log --author='Dhruvin Rajpura' -- drivers/pinctrl`: no
  prior commits; Shawn Guo has prior qcom pinctrl commits including Nord
- [Phase 4] `b4 mbox` of `20260830042939.144376-3-...`: 6-message
  thread, series 2/2, Krzysztof Acked-by on the binding, Bartosz
  "Applied" both
- [Phase 4] lore.kernel.org/stable/?q=pmau0102: no matches
- [Phase 5] Grep: `pmic_gpio_of_match` used only by the platform driver
  and `MODULE_DEVICE_TABLE`; no `qcom,spmi-gpio` fallback in the driver
- [Phase 5] Grep of `arch/arm64/boot/dts/qcom`: no `pmau0102` and no
  nord DTS
- [Phase 6] `git describe HEAD`: v7.3.6; Makefile
  VERSION/PATCHLEVEL/SUBLEVEL 7.3.6
- [Phase 6] `git merge-base --is-ancestor 1cc8b87bd971 HEAD`: exit 1,
  not in this tree; `git name-rev`: `next-20260903`
- [Phase 6] Diff of the driver vs the patch parent is only direction-
  locking hunks near line 737; match table context matches
- [Phase 7] `drivers/mfd/qcom-spmi-pmic.c` matches `qcom,spmi-pmic` with
  `N_USIDS(1)`; `qcom,pmau0102` is absent from that table and from
  `qcom,spmi-pmic.yaml`
- [Phase 8] Failure mode is "GPIO node does not bind", confirmed by OF
  match being the only way into `pmic_gpio_probe()`
- UNVERIFIED: PMAU0102’s pin count of 12 was not checked against a
  datasheet; it comes from the commit message and the binding patch

**YES**

 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
index 37c25bb0094a7..26dd9e22ff302 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
@@ -1285,6 +1285,7 @@ static const struct of_device_id pmic_gpio_of_match[] = {
 	{ .compatible = "qcom,pm8994-gpio", .data = (void *) 22 },
 	{ .compatible = "qcom,pm8998-gpio", .data = (void *) 26 },
 	{ .compatible = "qcom,pma8084-gpio", .data = (void *) 22 },
+	{ .compatible = "qcom,pmau0102-gpio", .data = (void *) 12 },
 	{ .compatible = "qcom,pmc8380-gpio", .data = (void *) 10 },
 	{ .compatible = "qcom,pmcx0102-gpio", .data = (void *)14 },
 	{ .compatible = "qcom,pmd8028-gpio", .data = (void *) 4 },
-- 
2.53.0

