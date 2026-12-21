Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874419;
	b=yI2Q66v2nr0jTyfbaqRevxY71BTh4YATwE7CFqysU/1EwMZi/4/u3Dfz6YanDdO89ZLE
	 Z6IBCqxO5Uz8d6LCKaMR9c1mQ+Kd/VBatPApsQpF8CR5Crpcekp3WFOw16xdyYmlqJ833
	 OMcB6hRvQQPm4HTIkfx4kgMycLfpeJsd+Bo0wQ2/3V0Uq+Ad4+zfILO6ya54gBxaI0ycD
	 +lypNejkW7NHbThyJbqf3fSdjSNhxUhrEFSrAKDEneGsN74j71rFHnJqPvcKUrw9T/cDn
	 0jvb7yjcl6PrVTXKIWhndoIifPNq4QISbaAX22yNP2drul5CVYq/bSZMwO0V1f1nidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=92QKdlUMPpKhjQ5wMbWRU1semKNvEnRW/UXlYpJvW3w=;
	b=2kDTebGdDIbexS8A8Ye7QyCe5vgCpzdPJiLPvmrznbENS0vrjGbe0qPIJRvxlAifAEVe
	 7z+QQR4kr2fBZ4FUEgK2e3NhyQwptBq7aD6ZNY7qYPmDL4jmFNjrV0lHws4ZNqd03LSwO
	 dKmUebQwRZUqC4a2X30lOJFYgKRsNOs4XXPG1R96UblnZTtyfJgTGSvcwLCf8R1VHkcHn
	 h+TQmuqSCq0uFOf8Mt95B8MJSilh7ot+uph8Zoza5LBBNupKs8xs1D5IiL6pGlut3jN/G
	 6WPMsf4zmpEpyIK2c7ehrOorPU99mqmCJSyiGe6MiVAoPfzBlIodKRIMPAT33CtXwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTZP5ooE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1738607C8AE;
	Mon, 21 Dec 2026 17:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTZP5ooE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7F51F000DA;
	Mon, 21 Dec 2026 17:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874419;
	bh=92QKdlUMPpKhjQ5wMbWRU1semKNvEnRW/UXlYpJvW3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LTZP5ooEU7WTqNaDk8Dmxj3oNkMV7gqrIq8VFM7RRVaGcYQ3QxYhSi3ddjKrW5+PU
	 CuIoMtTIlXiPuHNWseHlFoxzPXEKjA/iFxnZkpIZpXSD/LLVnbldzIrl3cOKJYgIlT
	 QugkGzIrxHMB2l6qTLQ1jHKM+JcaVn9h1ZASAX2GtdrRDRi/ZK1udcNanEzmWo8JfV
	 MhH6kfj4SlPSdoc+ixsHjpCnpnhsdzCAROm4scc5YZMROWM5iwC9rTHTw/MBI+aQAD
	 oVBSWOlFu0YXNl+unGgCvOp5T9fr3jfWJp5BMRFruPjjVvV/esTIg2uYcA3awJoU44
	 XN2Z0zv01Tzyg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Raviteja Laggyshetty <raviteja.laggyshetty@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	andersson@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] interconnect: qcom: Enable Shikra interconnect driver by default for ARCH_QCOM
Date: Mon, 21 Dec 2026 11:59:26 -0500
Message-ID: <20261221171316.1184659-651-sashal@kernel.org>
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

From: Raviteja Laggyshetty <raviteja.laggyshetty@oss.qualcomm.com>

[ Upstream commit b62f6c2765dce3bc8701d2222e7361edc59aa932 ]

Interconnect drivers provide fundamental NoC bandwidth management
required for correct system behavior. Although systems can boot without
them, power and performance are impacted.
These drivers need to enabled irresepective of the board variant, design
or configuration.

Enable the Shikra interconnect driver by default on ARCH_QCOM by setting
 "default ARCH_QCOM".

Signed-off-by: Raviteja Laggyshetty <raviteja.laggyshetty@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20260526-shikra_icc_kconfig-v1-1-c589db2d023c@oss.qualcomm.com
Signed-off-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Shikra interconnect driver is already in this 7.3.6 tree, but it
stays off in the arm64 defconfig. On the in-tree Shikra boards that
leaves console UART, eMMC, and CPUFreq deferred forever. The one-line
Kconfig default fixes that and should be backported.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [interconnect: qcom] [Enable] [build the Shikra NoC driver by
default whenever `ARCH_QCOM` is set].

**Step 1.2**
Record: No `Fixes:` tag (expected for this review). No `Reported-by:`,
`Tested-by:`, or `Cc: stable`. `Reviewed-by: Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com>`. `Link: https://patch.msgid.link/20260
526-shikra_icc_kconfig-v1-1-c589db2d023c@oss.qualcomm.com`. Author sign-
off: Raviteja Laggyshetty. Maintainer sign-off: Georgi Djakov. Sasha
Levin’s sign-off ignored.

**Step 1.3**
Record: The message says interconnect drivers are required for correct
NoC bandwidth behavior, that boards still boot without them, and that
power and performance suffer. It asks for `default ARCH_QCOM` so the
driver is selected for every Qualcomm config, not only a particular
board. No stack trace, no version range, no crash.

**Step 1.4**
Record: This is a hidden functional fix, not a feature. The wording is
about a Kconfig default, but the driver is what registers the providers
the Shikra DTS already points at. Leaving the symbol at its implicit `n`
is what breaks those devices.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/interconnect/qcom/Kconfig`, +1 line. Function: none.
Scope: single-symbol Kconfig default.

**Step 2.2**
Record: Before, `INTERCONNECT_QCOM_SHIKRA` is a tristate with
dependencies on `INTERCONNECT_QCOM` and `QCOM_SMD_RPM` and no `default`,
so it defaults to `n`. After, `default ARCH_QCOM` selects it when
`ARCH_QCOM` is enabled and those dependencies are met. This changes
config generation (`defconfig` / `olddefconfig` when the symbol is
unset), not a runtime error path.

**Step 2.3**
Record: [logic / hardware enablement]. The driver and its `of_device_id`
table already exist. The missing default means `qnoc-shikra.o` is not
built, so nothing registers the `qcom,shikra-*` interconnect providers.
Consumers then stay at `-EPROBE_DEFER`.

**Step 2.4**
Record: Obviously correct and the same pattern as
`INTERCONNECT_QCOM_MAILI` already in this file (`default ARCH_QCOM`). No
API change, no locking, no behavior change on non-Shikra hardware beyond
a built-in driver that does not match their compatibles. An existing
`.config` that already has the symbol set to `n` is left alone; fresh
defconfigs and configs that never mentioned the symbol pick up `y`.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` shows the symbol was added by `24761ddafd5c0`
(“interconnect: qcom: add Shikra interconnect provider driver”, Raviteja
Laggyshetty, committed 2026-05-10) with no default. That commit is an
ancestor of HEAD. The omission has been in this tree since the driver
landed in 7.3.

**Step 3.2**
Record: No `Fixes:` tag. The introducing commit is the one above, and it
is in this tree. Its Kconfig hunk matches the current symbol and also
has no `default`.

**Step 3.3**
Record: Recent Kconfig history is new SoC drivers (Shikra, Maili, Hawi,
Eliza, Glymur, Kaanapali). Maili (`fb8190f09bff`) was added later with
`default ARCH_QCOM` from the start and is the only other symbol in this
file with that default. No follow-up in this tree adds the Shikra
default. Standalone one-liner, not part of a numbered series.

**Step 3.4**
Record: Raviteja Laggyshetty is the author of the Shikra driver, the
Maili driver, and other qcom interconnect work. Konrad Dybcio reviewed
it. Georgi Djakov, the interconnect maintainer, signed off the committed
patch.

**Step 3.5**
Record: No prerequisite commit. The symbol, `select
INTERCONNECT_QCOM_SMD_RPM`, the Makefile line
`obj-$(CONFIG_INTERCONNECT_QCOM_SHIKRA)`, and `shikra.c` are already in
this tree. The patch applies in place.

## Phase 4: Mailing list

**Step 4.1**
Record: The commit is not in this checkout, so `b4 dig -c <sha>` was not
possible. The Message-Id from the `Link:` tag was fetched from lore.
Original submission: https://lore.kernel.org/all/20260526-
shikra_icc_kconfig-v1-1-c589db2d023c@oss.qualcomm.com/ (v1, 2026-05-26,
linux-pm). Only revision found. Reply: https://lore.kernel.org/all/468b8
2e4-dbe5-4fb8-984a-7f91089d3ee6@oss.qualcomm.com/ — Konrad Dybcio,
`Reviewed-by`, no comments, no NAK, no `Cc: stable`.

**Step 4.2**
Record: To: Georgi Djakov, Odelu Kukatla, Komal Bajaj. Cc: linux-arm-
msm, linux-pm, linux-kernel. The interconnect maintainer was on the
submission and later signed the commit. The Qualcomm reviewer who acked
the original driver reviewed this follow-up.

**Step 4.3**
Record: No bugzilla, syzbot, or `Reported-by`. Severity in the message
is “boots, but power and performance suffer.” No user count.

**Step 4.4**
Record: Single patch, `change-id: 20260526-shikra_icc_kconfig`. Not a
multi-patch series. The diff in the submitted mail matches the candidate
(one added `default` line).

**Step 4.5**
Record: A lore stable search for this subject did not find a stable-list
thread about it. No recorded reason it was rejected.

## Phase 5: Code paths in this tree

**Step 5.1**
Record: No function is modified. The affected code is the
`INTERCONNECT_QCOM_SHIKRA` symbol, which builds `qnoc-shikra.o`. The
driver registers `shikra_qnoc_driver` from
`core_initcall(qnoc_driver_init)` and matches `qcom,shikra-clk-virt`,
`qcom,shikra-config-noc`, `qcom,shikra-mc-virt`, `qcom,shikra-mem-noc-
core`, `qcom,shikra-mmnrt-virt`, `qcom,shikra-mmrt-virt`, and
`qcom,shikra-sys-noc`.

**Step 5.2**
Record: Those providers are what `of_icc_get_from_provider()` looks up.
If none is registered, the lookup is left as `-EPROBE_DEFER`. Callers in
this tree that then fail probe:

- `qcom-cpufreq-hw` → `dev_pm_opp_of_find_icc_paths()` on CPU0
- `sdhci-msm` → the same helper, and `bus_clk_disable` returns that
  `ret`
- `geni_se_resources_init()` → `geni_icc_get()` for `qup-core` and `qup-
  config`, used by `qcom_geni_serial` and `i2c-qcom-geni`

**Step 5.3**
Record: Provider registration is `platform_driver_register()` of the
qnoc driver. Consumers call `of_icc_get_by_index()` /
`devm_of_icc_get()`.

**Step 5.4**
Record: Reachable on every Shikra board in this tree, not from a special
debug config. `shikra-evk.dtsi` sets `&uart0` and `&qupv3_0` to `okay`.
`shikra-cqm-evk.dts` (and the CQS and IQS EVKs) set `serial0 = &uart0`,
`stdout-path = "serial0:115200n8"`, `mmc0 = &sdhc_1`, and `&sdhc_1 {
status = "okay"; }`. `uart0` has `qup-core` and `qup-config`
interconnects. `sdhc_1` has interconnects plus an OPP table with `opp-
peak-kBps`. CPU nodes have both interconnects and `opp-peak-kBps`. With
`CONFIG_INTERCONNECT_QCOM=y` (set in `arch/arm64/configs/defconfig`) and
the SoC driver off, those probes do not complete.

**Step 5.5**
Record: Maili already uses `default ARCH_QCOM`. The other qcom
interconnect drivers in this file are turned on from
`arch/arm64/configs/defconfig` instead. `INTERCONNECT_QCOM_SHIKRA` is in
neither place. `CONFIG_ARCH_QCOM`, `CONFIG_INTERCONNECT_QCOM`, and
`CONFIG_QCOM_SMD_RPM` are all `=y` in that defconfig, so the new default
selects the symbol as built-in.

## Phase 6: This tree

**Step 6.1**
Record: HEAD is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`).
The Shikra Kconfig symbol, `shikra.c` (1836 lines), the Makefile hook,
and the Shikra DTS are present. The `default` line is not. The bug was
introduced with the driver on 2026-05-10, before Linux 7.3.6
(2026-11-23).

**Step 6.2**
Record: Clean apply. Local context is identical to the patch: `depends
on INTERCONNECT_QCOM`, `depends on QCOM_SMD_RPM`, then `select
INTERCONNECT_QCOM_SMD_RPM`.

**Step 6.3**
Record: `git log --grep="Enable Shikra interconnect" --
drivers/interconnect/qcom/Kconfig` is empty. No other fix for this
default is in the tree.

## Phase 7: Subsystem

**Step 7.1**
Record: [drivers/interconnect, Qualcomm NoC] [IMPORTANT for Shikra,
peripheral for everyone else]. The provider is mandatory for devices
that reference it; it is not a core-kernel path.

**Step 7.2**
Record: Active. Many SoC providers were merged in the 7.3 cycle. Shikra
support in this tree is new, not a long-standing stable bug.

## Phase 8: Impact and risk

**Step 8.1**
Record: Platform-specific. Shikra boards described in this tree, when
built from arm64 defconfig or any config that leaves the symbol unset.
Other Qualcomm boards only gain an unmatched built-in driver.

**Step 8.2**
Record: Trigger is “driver not built,” which is the default today. Not a
race and not limited to an error path. Unprivileged users cannot toggle
it; it is a build-time switch. On hardware that matches the in-tree DTS,
the failure happens on every boot.

**Step 8.3**
Record: The commit message only claims a power and performance loss, and
that boot still succeeds. The code in this tree is stricter. Console
UART, non-removable eMMC (`mmc0`), and CPUFreq all return
`-EPROBE_DEFER` and never bind, because the interconnect core keeps the
lookup deferred until a provider appears. Severity: HIGH for Shikra
defconfig boots (serial, storage, and CPU frequency scaling do not come
up). Not a panic by itself.

**Step 8.4**
Record: Benefit is high for the boards this release already ships DTS
for, and negligible for other machines. Risk is low: one Kconfig line,
no new API, driver already reviewed and present. Image size grows for
every `ARCH_QCOM` defconfig build. Saved configs that already recorded
the symbol as disabled do not flip until the user reconfigures.

## Phase 9: Synthesis

**Step 9.1**
For: in-tree DTS requires the provider; defconfig does not build it;
UART, eMMC, and CPUFreq stay deferred; one-line change; same default
Maili already uses; maintainer sign-off and Qualcomm review; applies
cleanly; driver commit is already in 7.3.6.

Against: the message describes power and performance rather than probe
failure; no bug report or `Tested-by`; a Kconfig default does not
rewrite existing `.config` files that set the option off; every
`ARCH_QCOM` defconfig build grows by `shikra.o`.

Unresolved: no upstream SHA in this checkout (the commit is not in
7.3.6). Mainline inclusion is taken from Georgi Djakov’s sign-off on the
candidate and from the lore v1 plus Reviewed-by, not from a local commit
object.

**Step 9.2**
1. Obviously correct and tested? PASS. One default line, identical to
   Maili, reviewed by Konrad Dybcio. No `Tested-by`, but there is no
   runtime logic to mis-apply.
2. Fixes a real bug that affects users? PASS. Shikra EVK DTS in this
   tree enables UART and eMMC that cannot probe without this driver, and
   arm64 defconfig leaves it off.
3. Important? PASS. Devices that are the console and the eMMC root disk
   never bind. That is more than a tuning issue, even though the message
   understates it.
4. Small and contained? PASS. One line, one symbol.
5. No new features or APIs? PASS. The driver is already in 7.3.6. This
   only changes its default.
6. Applies to this tree? PASS. Context matches.

**Step 9.3**
Record: Not a device-ID, quirk-table, DT, build-break, or documentation
exception. It qualifies as a normal bugfix: the provider required by DTS
already in this tree is omitted from the default build.

**Step 9.4**
Backport it to this 7.3.6 tree. The driver, Makefile entry, and boards
are already here. Without the default, a standard arm64 defconfig never
registers the Shikra NoC providers, and the console UART, eMMC, and
CPUFreq in the in-tree DTS stay deferred. The change is one line,
matches an existing symbol in the same Kconfig, and does not add an API.

Verification:
- [Phase 1] Parsed the candidate message: no Fixes/Reported-by/Tested-
  by/Cc:stable; Reviewed-by Konrad Dybcio; Link Message-Id
  `20260526-shikra_icc_kconfig-v1-1-c589db2d023c@oss.qualcomm.com`;
  author and Georgi Djakov sign-offs.
- [Phase 2] Diff is a single added `default ARCH_QCOM` under
  `INTERCONNECT_QCOM_SHIKRA`.
- [Phase 3] `git blame -L 342,350 drivers/interconnect/qcom/Kconfig` →
  `24761ddafd5c0`, no default. `git merge-base --is-ancestor
  24761ddafd5c0 HEAD` succeeded. `git show 24761ddafd5c0 --
  drivers/interconnect/qcom/Kconfig` confirms the symbol was added
  without a default. `git log -S "default ARCH_QCOM" --
  drivers/interconnect/qcom/Kconfig` shows only Maili (`fb8190f09bff`).
- [Phase 4] Fetched lore raw mails for the v1 patch and Konrad’s
  Reviewed-by reply. No other revision, no NAK, no stable nomination.
  Stable-list search returned no thread for this patch.
- [Phase 5] `of_icc_get_from_provider()` initializes the node to
  `-EPROBE_DEFER` and only replaces it when a provider matches
  (`drivers/interconnect/core.c`). `sdhci_msm_probe()` returns that
  error from `bus_clk_disable`. `qcom_cpufreq_hw_driver_probe()` returns
  it. `geni_icc_get()` returns it for `qup-core`/`qup-config`.
  `qcom_geni_serial` sets `.resources_init = geni_se_resources_init`.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Local symbol has no `default`.
  `rg INTERCONNECT_QCOM_SHIKRA arch/` found no defconfig entry.
  `CONFIG_ARCH_QCOM=y`, `CONFIG_INTERCONNECT_QCOM=y`,
  `CONFIG_QCOM_SMD_RPM=y` are in `arch/arm64/configs/defconfig`.
- [Phase 6] `shikra-evk.dtsi` enables `uart0`. `shikra-cqm-evk.dts` sets
  `mmc0 = &sdhc_1`, `stdout-path` to `serial0`, and `&sdhc_1 { status =
  "okay" }`. `uart0` and `sdhc_1` in `shikra.dtsi` both have
  interconnects; `sdhc_1` and the CPU OPP tables have `opp-peak-kBps`.
- [Phase 8] Failure mode verified as permanent `-EPROBE_DEFER` of UART,
  eMMC, and CPUFreq when the provider driver is not built. Not a panic.
  Author’s “power and performance only” claim is weaker than the code.
- UNVERIFIED: No local upstream SHA for the applied commit (it is not in
  v7.3.6). Did not run `make defconfig` to print the resulting `.config`
  line; the Kconfig default behavior is the standard one and the
  dependencies are set in defconfig.

**YES**

 drivers/interconnect/qcom/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/interconnect/qcom/Kconfig b/drivers/interconnect/qcom/Kconfig
index b3187acf90b8d..3f933812eb70f 100644
--- a/drivers/interconnect/qcom/Kconfig
+++ b/drivers/interconnect/qcom/Kconfig
@@ -343,6 +343,7 @@ config INTERCONNECT_QCOM_SHIKRA
 	tristate "Qualcomm SHIKRA interconnect driver"
 	depends on INTERCONNECT_QCOM
 	depends on QCOM_SMD_RPM
+	default ARCH_QCOM
 	select INTERCONNECT_QCOM_SMD_RPM
 	help
 	  This is a driver for the Qualcomm Network-on-Chip on shikra-based
-- 
2.53.0

