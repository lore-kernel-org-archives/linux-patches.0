Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873784;
	b=ezbQSdmnWBSrKsmrX29V44k7xViKcO32E7/6iaq7X3sazDLxqf22GSM7hcfBo2YhAnhF
	 rQuZhgliK0I/XkfsrLZCE2UqR1G8gL4WmgenzREk2rRKMC5t3dLujHVJknrR4d+kcucOZ
	 NSSkzA0SzV3P3aZyVDQDs3yiNnm3Cswy1vZ/noOeJA7xTxyumVfbiBuLEZ6X5AVTmH+rJ
	 99x6YizHEfN9x9Ww/NxKu0/6f9ggdNN9/Wm1z3d/S5Vy3B+rj2GKN+1ukQV3vnOnPDtus
	 lYsYmiv2phy/BbHK4RP6xXiK37osUWXz6cPpBa9U2mZigw29iAyf7DgJaYoo56r+28g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873784;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ss4hji17TLlUWSN6JDNmhETaoWo15+ooG5PuuN28Jq0=;
	b=A0CI0tfJkGr+Sm6S95whXiM1Z/EF4yP+goRg4oVdqfsXMUfK/nVAWEP+FAPStFQbXvOV
	 DHIrpyagWabsX4/T0sHt9P+/g9QUzje/FvULqNtjjmxXgvBKfUqSjA8HyCWSQRDqUMx/3
	 2rtJaJ6DLVq2zGNVyT4tbMcwg9jTojzfyIyX1Fi7ZFWxqgQAfyzQ6CgiMXFrDng8qct24
	 1z8PShzU3Ckpl0h4aLuKOkePFYrU+NjToBAY/tDF94PojXM3k6rCARcoQ8c2b8bPPzVCG
	 sdo0+ekN3Xn0Vah+rIppzmZvpjr+0unzwMJjJj4OR/HuVURyD321g2QLJP3xBvPgjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYwIvX45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006226081B9B;
	Mon, 21 Dec 2026 17:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYwIvX45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0EB1F000DA;
	Mon, 21 Dec 2026 17:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873783;
	bh=ss4hji17TLlUWSN6JDNmhETaoWo15+ooG5PuuN28Jq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fYwIvX45NrgoMbjmYBBORbZaCuZvm1V9rXdtcpzd1q1KTkPtmu4LQiAoUkuVjodsq
	 I9JUv/CE8aMsbHut5wURvT0voiDT6FzPHZKAIViymdxcY6JxAahhuguC1pB5zZIQKt
	 w+uGblXVstOgeAO3SEa0CEeN8Wfld2yrVw/fttIlYBJaBidvmQiGDD5dWnY8gJ2+PZ
	 o6B7mA1pBoh+wF34AbogBA9LmnxoyU0IVCaeke2k8YIaMyXTJERf8X1dllPmipZ6SF
	 81K4b7HDsQQlNJNZUq+dtMVVFD53Qlhygf5L9yfKuaigUu94n8nfomp5+Xa0EQl4gi
	 jEE52KQyuNM8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	kishon@kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] phy: starfive: jh7110-dphy: fail init when the PLL does not lock
Date: Mon, 21 Dec 2026 11:53:55 -0500
Message-ID: <20261221171316.1184659-320-sashal@kernel.org>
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

[ Upstream commit 516764ad1b553bb54555a3c38a3a90ae12085991 ]

stf_dphy_hw_reset() polls the DPHY PLL unlock bit when bringing the PHY
out of reset, but only logs a timeout. stf_dphy_init() then continues
and returns success even though the PHY lock condition was not observed.

Return the poll error from the reset helper and propagate it from the PHY
init path. Also make the timeout message describe the failed lock
condition.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Link: https://patch.msgid.link/20260624143911.58472-1-pengpeng@iscas.ac.cn
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `516764ad1b55` to the checked-out **v7.3.6** tree
(`1a0388846138`). With the PLL unlock bit held high in a mocked-register
test, the local driver returned success, enabled the escape clock, and
deasserted the system reset. The patched driver returned `-ETIMEDOUT`
before either operation. The patch applies cleanly and the driver
compiles for RISC-V. The remaining uncertainty is how physical hardware
behaves on a retry after timeout.

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `phy: starfive: jh7110-dphy`. The
  action is “fail init” when the driver cannot confirm PLL lock.
- **1.2 Record:** The complete trailers are `Signed-off-by: Pengpeng Hou
  <pengpeng@iscas.ac.cn>`, `Link:` to the original submission, and
  `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. There are no reporter,
  tester, reviewer, acknowledgement, `Fixes`, or stable trailers.
  [Original submission](https://patch.msgid.link/20260624143911.58472-1-
  pengpeng@iscas.ac.cn)
- **1.3 Record:** The author identifies a discarded poll result. After a
  timeout, initialization can still return zero if the later clock and
  reset operations succeed. The message gives no affected version, board
  report, crash trace, or reproducer.
- **1.4 Record:** This is an explicit error-propagation fix. The
  corrected diagnostic is secondary to changing the initialization
  result.

## Phase 2 — Diff analysis

- **2.1 Record:** One file changes, with 12 insertions and 4 deletions
  across three private functions. [StarFive D-PHY TX
  driver](/home/sasha/linux-cve/drivers/phy/starfive/phy-jh7110-dphy-
  tx.c:212)
- **2.2 Record:** `stf_dphy_hw_reset()` gains an integer return value.
  When releasing reset, it returns the existing poll result and logs a
  lock failure on timeout. When asserting reset, it returns zero without
  polling. `stf_dphy_init()` now stops on error before two further
  register writes, escape-clock enable, and system-reset deassertion.
  `stf_dphy_exit()` checks the helper result, although its argument of
  zero always takes the successful branch.
- **2.3 Record:** The bug is false success after a hardware-readiness
  check fails. The poll waits for `STF_DPHY_RGS_CDTX_PLL_UNLOCK` to
  clear, with a 200 µs delay and a 5,000 µs timeout budget. The polling
  API returns `-ETIMEDOUT` on expiry. [Driver
  constants](/home/sasha/linux-cve/drivers/phy/starfive/phy-jh7110-dphy-
  tx.c:81) · [Atomic polling implementation](/home/sasha/linux-
  cve/include/linux/iopoll.h:85)
- **2.4 Record:** The fix preserves successful initialization and avoids
  acquiring the escape clock on the new error path. One hardware write
  precedes the timeout: the driver sets `RESETB` to one and leaves it
  there. The exit-side check is redundant but harmless with the present
  helper.

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the helper, ignored timeout, and both
  callers to `d3ab795533084` (“phy: starfive: Add mipi dphy tx
  support”). The first release containing it was v6.11. Ancestry checks
  place it in v6.11-rc1 and local `HEAD`, and outside v6.10.
- **3.2 Record:** There is no `Fixes:` target. Inspection of the
  introducing commit and the local file history independently
  establishes the origin.
- **3.3 Record:** The two subsequent local changes were `8d2a3539517db`,
  in bitrate configuration, and `f40b0241f3a38`, in probe-time runtime-
  PM cleanup. Neither changed the PLL timeout path.
- **3.4 Record:** Pengpeng Hou has contributed other PHY fixes,
  including GS101 lock-error propagation. The local maintainer entries
  name Keith Zhao for this driver and Vinod Koul for the generic PHY
  framework. [Driver maintainer](/home/sasha/linux-
  cve/MAINTAINERS:26103) · [PHY framework maintainer](/home/sasha/linux-
  cve/MAINTAINERS:10996)
- **3.5 Record:** No prerequisite was identified. The helper, poll, and
  error-returning PHY callbacks already exist locally. The local driver
  file matches the candidate’s parent blob byte for byte.

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by patch ID and found
  only v1. Sashiko’s automated review asked whether a retry needs a
  fresh reset edge. The code confirms that the timeout path leaves reset
  released. The thread contains no hardware evidence that a retry fails.
  Vinod Koul acknowledged application upstream. There was no NAK or
  stable nomination in the retrieved thread. [Review concern](https://lo
  re.kernel.org/all/20260624144835.23B2F1F000E9@smtp.kernel.org/) ·
  [Maintainer reply](https://lore.kernel.org/all/178929701777.215437.153
  62163764964323086.b4-ty@kernel.org/)
- **4.2 Record:** `b4 dig -w` listed Pengpeng Hou, Keith Zhao, Vinod
  Koul, Neil Armstrong, `linux-phy`, and `linux-kernel`. The driver and
  framework maintainers were included. The thread contains no
  independent test result.
- **4.3 Record:** The commit link identifies the patch submission. A
  search for the helper and timeout found the candidate discussion and
  original driver development, with no separate field report or
  affected-user count.
- **4.4 Record:** The submission was a single patch, identified as
  `[1/1]` in the maintainer reply. The revision and author searches
  found no companion patch.
- **4.5 Record:** No stable-specific rationale was verified. The stable
  archive searches returned HTTP 404 or 503, so the broader stable-list
  history is inconclusive.

## Phase 5 — Code semantics and reachability

- **5.1 Record:** The affected functions are `stf_dphy_hw_reset()`,
  `stf_dphy_init()`, and `stf_dphy_exit()`.
- **5.2 Record:** Init and exit are the helper’s only callers. They are
  registered as `phy_ops` callbacks. The PHY core calls init with
  `init_count == 0` and exit with `init_count == 1`, under the PHY
  mutex. [Driver callbacks](/home/sasha/linux-
  cve/drivers/phy/starfive/phy-jh7110-dphy-tx.c:381) · [PHY
  core](/home/sasha/linux-cve/drivers/phy/phy-core.c:225)
- **5.3 Record:** The helper writes the reset register and conditionally
  polls status. Init then programs registers, enables `txesc_clk`, and
  deasserts `sys_rst`. Exit asserts `sys_rst`, disables the clock, and
  asserts hardware reset. [Init and exit](/home/sasha/linux-
  cve/drivers/phy/starfive/phy-jh7110-dphy-tx.c:311)
- **5.4 Record:** The verified chain is consumer `phy_init()` → provider
  `.init` → reset helper → PLL poll. The practical effect is in the
  core: a provider timeout now skips `++phy->init_count` and returns the
  error to the consumer. I found no TX-compatible node in the checked-in
  RISC-V board descriptions, so a board-specific userspace trigger
  remains unverified. The generic Cadence DSI driver also ignores its
  own `phy_init()` result. Its use with this particular provider was not
  established. [PHY core error path](/home/sasha/linux-
  cve/drivers/phy/phy-core.c:241) · [Cadence DSI call
  site](/home/sasha/linux-cve/drivers/gpu/drm/bridge/cadence/cdns-dsi-
  core.c:649)
- **5.5 Record:** A search of `drivers/phy/starfive/` found no sibling
  polling the same unlock bit. Local commit `176faa35b76a9` separately
  propagates a lock failure in the Samsung GS101 PHY driver.

## Phase 6 — Local applicability

- **6.1 Record:** Both `git describe HEAD` and the Makefile identify
  v7.3.6. The faulty void helper and unchecked init call are present.
  [Local helper](/home/sasha/linux-cve/drivers/phy/starfive/phy-
  jh7110-dphy-tx.c:212)
- **6.2 Record:** `HEAD`, the working file, and the candidate parent all
  have blob `181491a938079`. `git apply --check` passed. The patched
  file in the isolated build matched the upstream result,
  `e9ffd0f811d2b`. No adjustment is needed.
- **6.3 Record:** The local history and current function bodies show no
  equivalent fix. The earlier runtime-PM fix affects probe cleanup.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL.** This is the StarFive JH7110 MIPI D-PHY
  transmitter used for DSI data. The change is confined to its provider
  driver. [Device binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/phy/starfive,jh7110-dphy-
  tx.yaml:13)
- **7.2 Record:** The StarFive PHY directory has 13 commits in local
  path history and the TX file has three. The broader PHY subsystem has
  recent activity, while these particular functions still trace to the
  driver’s introduction.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using the
  `starfive,jh7110-dphy-tx` provider with
  `CONFIG_PHY_STARFIVE_JH7110_DPHY_TX` enabled.
  [Kconfig](/home/sasha/linux-cve/drivers/phy/starfive/Kconfig:18) ·
  [Driver match table](/home/sasha/linux-cve/drivers/phy/starfive/phy-
  jh7110-dphy-tx.c:443)
- **8.2 Record:** The trigger is an initialization attempt during which
  the unlock bit stays set through the poll deadline. Its frequency on
  physical hardware and reachability by an unprivileged user remain
  unverified.
- **8.3 Record:** **MEDIUM.** The verified failure is that the driver
  and PHY core can record successful hardware initialization after the
  readiness check failed. No crash, data loss, or observed display
  outage was established.
- **8.4 Record:** **Moderate benefit, low regression risk.** Consumers
  can receive the real error, and the core keeps the PHY eligible for
  another init attempt. Immediate and delayed lock both passed the
  mocked test. Physical recovery after a timeout remains the material
  uncertainty.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the demonstrated
  false success, incorrect core initialization count, exact local
  applicability, bounded scope, and passing build and control-flow
  tests. Evidence limiting confidence is the missing board-level test,
  the unresolved reset-edge question, and the absence of a verified end-
  to-end display symptom.
- **9.2 Record:** The six requested checks are below.

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | RISC-V object build and
before/after mocked tests of immediate lock, delayed lock, timeout, and
normal exit. Hardware retry remains untested. |
| Fixes a real bug | PASS | Holding the unlock bit high produced `0`
locally and `-ETIMEDOUT` with the patch. |
| Important issue | PASS | A failed hardware-readiness check was
recorded as successful PHY initialization. Severity is medium. |
| Small and contained | PASS | One driver, three private functions, 12
insertions and 4 deletions. |
| No new features or APIs | PASS | The existing PHY callback returns the
existing poll error. |
| Applies to this tree | PASS | Exact parent blob, clean apply check,
and successful target-architecture compilation. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness fix.
- **9.4 Record:** The verified error at the PHY API boundary justifies
  backporting to v7.3.6. That judgment requires neither an assumed
  display outage nor an assumption about hardware retry behavior.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `516764ad1b55` by path-limited subject search and read the
complete commit object. Its subject, body, and trailers match the
supplied candidate. |
| 2 | Inspected `git show`, `--numstat`, driver constants, and
`iopoll.h`. Confirmed the three functions, line counts, poll polarity,
timeout errno, and order of register, clock, and reset operations. `git
diff --check` passed. |
| 3 | Ran range-limited blame, inspected the introducing and intervening
commits, checked ancestry at the release boundary and `HEAD`, and
searched path-limited file, function, and author history. Checked
maintainer roles against `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the three-message
thread and searched the archive for related submissions and bug reports.
Direct web and Atom fetches failed, but `b4` recovered the original
discussion. Stable-specific searches remained inconclusive. |
| 5 | Semcode was unavailable. Source searches and function-body
inspection verified helper callers, callback registration, core
accounting, provider matching, and the sibling comparison. Searches of
RISC-V DT sources found no matching TX node. |
| 6 | Checked `HEAD`, Makefile version, file history, blob identities,
and clean patch application. Built the patched driver as a 64-bit RISC-V
object with `CONFIG_ARCH_STARFIVE=y` and
`CONFIG_PHY_STARFIVE_JH7110_DPHY_TX=y`. Initial build staging hit
temporary-filesystem and missing-input errors. The completed isolated
build passed, and the reviewed working file was unchanged. |
| 7 | Read the driver binding, Kconfig, match table, and path-limited
histories for the file, StarFive directory, and wider PHY subsystem. |
| 8 | Compiled the original and patched function bodies with the local
atomic polling macros and mocked MMIO, clocks, and reset controls. On
timeout, the original made three register writes and enabled the clock.
The patch made one write, skipped clock enable and system-reset
deassertion, and returned `-110`. Both left `RESETB` high at init
return. Successful init and normal exit checks passed. |
| 9 | Compared those results with the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). Physical retry behavior, field incidence, and an end-to-
end userspace symptom remain unverified and were excluded from the
decision. |

**YES**

 drivers/phy/starfive/phy-jh7110-dphy-tx.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/starfive/phy-jh7110-dphy-tx.c b/drivers/phy/starfive/phy-jh7110-dphy-tx.c
index 181491a938079..e9ffd0f811d2b 100644
--- a/drivers/phy/starfive/phy-jh7110-dphy-tx.c
+++ b/drivers/phy/starfive/phy-jh7110-dphy-tx.c
@@ -209,7 +209,7 @@ static u32 stf_dphy_get_config_index(u32 bitrate)
 	return 0;
 }
 
-static void stf_dphy_hw_reset(struct stf_dphy *dphy, int assert)
+static int stf_dphy_hw_reset(struct stf_dphy *dphy, int assert)
 {
 	int rc;
 	u32 status = 0;
@@ -224,8 +224,12 @@ static void stf_dphy_hw_reset(struct stf_dphy *dphy, int assert)
 					       !(FIELD_GET(STF_DPHY_RGS_CDTX_PLL_UNLOCK, status)),
 					       STF_DPHY_HW_DELAY_US, STF_DPHY_HW_TIMEOUT_US);
 		if (rc)
-			dev_err(dphy->dev, "MIPI dphy-tx # PLL Locked\n");
+			dev_err(dphy->dev, "MIPI dphy-tx PLL failed to lock\n");
+
+		return rc;
 	}
+
+	return 0;
 }
 
 static int stf_dphy_configure(struct phy *phy, union phy_configure_opts *opts)
@@ -313,7 +317,9 @@ static int stf_dphy_init(struct phy *phy)
 	struct stf_dphy *dphy = phy_get_drvdata(phy);
 	int ret;
 
-	stf_dphy_hw_reset(dphy, 1);
+	ret = stf_dphy_hw_reset(dphy, 1);
+	if (ret)
+		return ret;
 
 	writel(FIELD_PREP(STF_DPHY_SCFG_PPI_C_READY_SEL, 0) |
 	       FIELD_PREP(STF_DPHY_SCFG_DSI_TXREADY_ESC_SEL, 0),
@@ -350,7 +356,9 @@ static int stf_dphy_exit(struct phy *phy)
 
 	clk_disable_unprepare(dphy->txesc_clk);
 
-	stf_dphy_hw_reset(dphy, 0);
+	ret = stf_dphy_hw_reset(dphy, 0);
+	if (ret)
+		return ret;
 
 	return 0;
 }
-- 
2.53.0

