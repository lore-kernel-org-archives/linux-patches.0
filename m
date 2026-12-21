Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874376;
	b=MWvajQz/Nz7rOV0/pBcR4HVmW6Vl1bNi+byqphucCgC5lVp0BQ7WtIyGNTCKu4T00/oq
	 sEWhUG/DGuYKNIdcRvPrCaj8fY5LZOm3iRTCjvAAoh0PrTY7R9ZQP0hB6Z/iyjS8mdRhl
	 Cee784KXiwF8frrX1xQmhzmMxPMBjMXQ/Wz7Rar5Hxx0nr4Fn8XslN97DS+5LB36aZa+k
	 c1xzXR5QKBkYKuYiDuUpeDn/UKYVO860AoLyQPOtu+vFl/mix06hFkdOAmAtzjhEA8ZuX
	 ZPMAojH3EudLU6LklGwz3OjVzqVTVLq+pw7EdrL9Kme+F79PcJ07U8/+lJpst1iGBNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=sjmAnSRHgZljL4LUTRObCQ3Mg33+SMym/rx4HhvFQuM=;
	b=yd5s7PmCvewokOLml2KdCyJjQdWrC8Ekya2458dRmQNtTyzsC18IQgYTO4CqF5/Uijtk
	 aaNintGQMLrrTPHdNaCxU81MfcQoecExPrYvzmQijb34YBg1jG0EMoHB1QTGx4lqMhShl
	 PSvgrXVYGOVi8hTS0NySo2uio2J/6NQDTO5rrYkMitt0B+UOE4gq340WPKFL8xvzDuOKK
	 BVTCihnaHBu2HKOrwM09kFgl+6fm3lTPKwfWCu6yyMltIwdANyL7AD4GecPlzra0a1lcR
	 czPBYPBxx7ZirupwE11NdXvSLKuT3Wz/FGR9tcBB+QPlqoljWOEfhVe2kK3qbAdfehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKS3hOvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2051E607C08E;
	Mon, 21 Dec 2026 17:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKS3hOvS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5CD1F000DA;
	Mon, 21 Dec 2026 17:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874375;
	bh=sjmAnSRHgZljL4LUTRObCQ3Mg33+SMym/rx4HhvFQuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NKS3hOvSZLTqcR2AW4tdOQBs5xhxw4PJ9/k/udgnLS5AYDCkaqcYxyP1qkTnObCN7
	 Siaw1tpqhZgFe1Mk+V+/TDt/HNlXVhUyDBHtJsW6YsIRbUNBOXyCXuhr0VXoHjh2vh
	 LxhE7oyK4V33dA9j3kOYzBhTh4XkMVuU3xZCr0ocYiwvjDnnjv8Cy9GvAbdjG66w4H
	 4eGWYX6C5pVKGDzArvcwX3UWJDJl7Dq0w1nTPLZdeaU5r86d5OWSi/YfSDEfG20cdO
	 TnipLwEp2gCilQcxvRWTTbw3rcIaIXJcaNLUcI/+adK39sfbRKqERvKszp53P3VbXY
	 0Z4g/NCJ44QxQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Svyatoslav Ryhel <clamor95@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Thierry Reding <treding@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	thierry.reding@gmail.com,
	jonathanh@nvidia.com,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ARM: tegra: tf701t: Add core-supply to PMC node
Date: Mon, 21 Dec 2026 11:59:03 -0500
Message-ID: <20261221171316.1184659-628-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Svyatoslav Ryhel <clamor95@gmail.com>

[ Upstream commit abe9ba7d3808d6d82bb1a823902d43f43d54de3a ]

Add required core supply to Tegra PMC node.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ARM: tegra: tf701t: Add core-supply to PMC node"
(abe9ba7d3808d) go into 7.3.y?

Yes. Without this one line, PMC probe fails on the ASUS TF701T, and that
breaks most devices on the board in 7.3.y.

**The problem.** This tree (v7.3.6) has commit 4cc90d4c043e ("ARM:
tegra: Configure Tegra114 power domains", in mainline since v7.2). It
added a `core-domain` node to the Tegra114 PMC. The PMC driver then
looks up a `core` regulator for that domain, and probe fails when the
supply is missing. Mikko's follow-up fa9ac42208aa added `core-supply` to
Dalmore, SHIELD and TN7, and is already in this tree as 5df65669c2b21.
On the list, Mikko wrote: *"This skips TF701T since there is already a
patch on the mailing list for it."* This candidate is that patch. In
this tree, tf701t is the only Tegra114 board without `core-supply`.

## Phase 1: Commit message
- **1.1 Subject.** Record: [ARM: tegra: tf701t] [Add] the required core-
  supply to the PMC node. It reads like a feature, but it completes a
  regression fix.
- **1.2 Tags.** Record: SoB from Svyatoslav Ryhel (the board
  maintainer), Reviewed-by from Mikko Perttunen (NVIDIA), SoB from
  Thierry Reding (Tegra maintainer). No Fixes:, Reported-by:, Link: or
  Cc: stable.
- **1.3 Body.** Record: one line, "Add required core supply to Tegra PMC
  node". It doesn't describe a symptom.
- **1.4 Hidden fix?** Record: yes. It is the tf701t half of
  fa9ac42208aa, which carries `Fixes: 4cc90d4c043e`.

## Phase 2: Diff
- **2.1 Scope.** Record: one line added to one file, in the
  `pmc@7000e400` node.
- **2.2 Behavior change.** Record: before,
  `devm_pm_opp_set_regulators(pmc->dev, {"core"})` fails because the OPP
  core uses `regulator_get_optional()` (`drivers/opp/core.c:2262`) and
  there is no supply. That fails `tegra_pmc_core_pd_add()`
  (`drivers/soc/tegra/pmc.c:1476`), then `tegra_powergate_init()`, then
  PMC probe (`pmc.c:3144-3146`). After, the supply resolves to
  `vdd_core` (palmas smps45, defined at line 1457 of the same file).
- **2.3 Bug type.** Record: a DT hardware-description fix for a missing
  required property, which causes probe failure.
- **2.4 Quality.** Record: obviously correct. It is identical in form to
  fa9ac42208aa, and the label already exists. Regression risk is close
  to zero and limited to one board.

## Phase 3: Git history
- **3.1 Blame.** Record: the pmc node is old. The breakage comes from
  4cc90d4c043e, which is in v7.2 and v7.3, so in this tree.
- **3.2 Fixes target.** Record: the implied target 4cc90d4c043e is in
  this tree. The sibling fix fa9ac42208aa is also here as 5df65669c2b21.
- **3.3 Related changes.** Record: this is patch 2/10 of "ARM: tegra:
  tf701t: Add new features" v3. Patch 1/10 (dbfca36538f00, DFLL) is not
  in this tree, but the two patches are independent.
- **3.4 Author.** Record: Svyatoslav Ryhel wrote both 4cc90d4c043e and
  the tf701t DT.
- **3.5 Dependencies.** Record: none. `git apply --check` of
  abe9ba7d3808d on v7.3.6 passes cleanly.

## Phase 4: Mailing list
- **4.1 Thread.** Record: `b4 dig` found v1 (2026-06-04), v2
  (2026-07-21) and v3 (2026-07-31). The applied patch is v3 02/10. No
  NAKs; the author asked Thierry to pick the series.
- **4.2 Reviewers.** Record: Mikko Perttunen reviewed it, and the DT
  maintainers, the Tegra maintainers and the linux-tegra list were Cc'd.
- **4.3 Bug report.** Record: the fa9ac42208aa thread confirms the
  problem. Mikko says core-supply "is required" after 4cc90d4c043e and
  that tf701t was skipped only because this patch was pending.
  Svyatoslav tested it on TN7.
- **4.4 Series.** Record: the other nine patches are new features (DFLL,
  EMC, thermal and so on) and are not needed here.
- **4.5 Stable list.** Record: my `lei` search for stable discussion
  returned nothing relevant. The query was malformed, so this is
  unverified.

## Phase 5: Code semantics
- **5.1 Code involved.** Record: DT only. The consumer is
  `tegra_pmc_core_pd_add()`.
- **5.2 Callers.** Record: `tegra_powergate_init()` calls it from
  `tegra_pmc_probe()`, so it runs on every boot.
- **5.3 Callees.** Record: `devm_pm_opp_set_regulators()` calls
  `regulator_get_optional()`.
- **5.4 Reach.** Record: `tegra114.dtsi` has about 15 nodes with `power-
  domains = <&pd_core>` (PWM, I2C, SPI and others), and the powergates
  are registered after the core domain. If PMC probe fails, none of
  those genpd providers exist.
- **5.5 Similar cases.** Record: Dalmore, roth and tn7 were fixed the
  same way. tf701t is the last one.

## Phase 6: This tree
- **6.1 Bug present?** Record: yes. Tree is v7.3.6, 4cc90d4c043e is
  present, `tegra114_pmc_soc.supports_core_domain = true`, and tf701t
  has no `core-supply`.
- **6.2 Backport difficulty.** Record: applies cleanly with an offset.
- **6.3 Already fixed?** Record: only the sibling boards
  (5df65669c2b21). tf701t is still broken.

## Phase 7: Subsystem
- **7.1** Record: ARM Tegra board DT. Peripheral, affects one device.
- **7.2** Record: actively developed by the board maintainer.

## Phase 8: Impact and risk
- **8.1 Who.** Record: ASUS TF701T owners.
- **8.2 Trigger.** Record: every boot.
- **8.3 Severity.** Record: PMC probe failure, which loses the core and
  powergate power domains, so dependent devices never probe. HIGH for
  that board; it's a boot-level regression that started in v7.2. The
  exact list of devices lost on real hardware is unverified.
- **8.4 Risk vs benefit.** Record: one DT line that only affects tf701t,
  so risk is minimal. Benefit is high for that board.

## Phase 9: Synthesis
- **For:** it completes a fix whose sibling is already in this tree, it
  fixes a regression present in this tree, it is one line, the
  maintainer reviewed it, it applies cleanly, and the DT-fix exception
  covers it.
- **Against:** the commit message doesn't describe the failure, and it
  came in through a feature series.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Fixes a real bug: PASS.
  3. Important: PASS (probe or boot failure on the board).
  4. Small: PASS (1 line).
  5. No new feature: PASS.
  6. Applies: PASS.
- **Exception category:** DT fix for existing hardware.

## Verification
- [Phase 1] Read the upstream commit abe9ba7d3808d (on origin/master):
  tags as listed above.
- [Phase 2] `pmc.c:1461-1497`: a missing supply makes
  `tegra_pmc_core_pd_add` fail through `dev_err_probe`. `pmc.c:3144`
  propagates that to probe failure. `opp/core.c:2262` uses
  `regulator_get_optional`.
- [Phase 3] `git describe` shows v7.3.6. `merge-base` shows 4cc90d4c043e
  is in v7.2 and v7.3. 5df65669c2b21 is the backport of fa9ac42208aa and
  covers only dalmore, roth and tn7. dbfca36538f00 is not in this tree.
- [Phase 4] `b4 dig -a`: v1, v2 and v3, applied version is v3 02/10. In
  the fa9ac42208aa thread, Mikko says he skipped TF701T because of this
  patch.
- [Phase 5] `grep` in `tegra114.dtsi`: the `pd_core` consumers and the
  `core-domain` node are present.
- [Phase 6] `grep core-supply` on the tegra114 boards: only tf701t has
  0. `vdd_core` is defined at line 1457. `git apply --check` passes.
- UNVERIFIED: I didn't do a dtb build, the stable-list `lei` search was
  malformed, and I couldn't confirm on hardware which devices fail.

**YES**

 arch/arm/boot/dts/nvidia/tegra114-asus-tf701t.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-asus-tf701t.dts b/arch/arm/boot/dts/nvidia/tegra114-asus-tf701t.dts
index e563beaa2bb1d..89f81642a0a79 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-asus-tf701t.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-asus-tf701t.dts
@@ -1599,6 +1599,7 @@ pmc@7000e400 {
 		nvidia,core-pwr-off-time = <2000>;
 		nvidia,core-power-req-active-high;
 		nvidia,sys-clock-req-active-high;
+		core-supply = <&vdd_core>;
 
 		/* Clear DEV_ON bit in DEV_CTRL register of TPS65913 PMIC  */
 		i2c-thermtrip {
-- 
2.53.0

