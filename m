Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874408;
	b=Atnyg34ASwtnyWGuoItqZkb3e0h16q0432uzmb9MeihoadtdXF6+HYyLuTO/mDqdlzg8
	 qZwAFaw8xd5uncFT2dtaLKTAaw5buDnicNDIx4YSPwttWxh9A3hxJ+HMhO0WXDnZtTue/
	 fgDVMN2o8TubddTyyqugqO782nJOIlaLhTUPQVG43qvug527VrLH9PAyzc3zpH75W4xpL
	 XqE0CFIiSHqtSdj+IjTIPOQEaJJdcaGipWM1jDM2JsoEzNKWw4GfRTCf5/UzTqtDY+baA
	 x3+WdR3edxcZioNZAUEx1b8a1C85IarPjp1nL3dqRoXgr/SPN0suG0WvNNoTWJZ6Y8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6E+hkbV0HhVr1KjtoIoSOT/3sgbzGULAhxsNXLET0/c=;
	b=sZtgkd2i9hh1mbeO9y2Y9zCPrbqOXQfZ/begILAhjpB0tAL35o96POnevjj39nem1jpM
	 V0ayH4yPkpm/iFFt7NHydRLswDXrEWKx/ZpmaD2b322YfPeY9Uf7nCewk8LDzJGKWEOKy
	 A/WCGVA2n3M+r+3kul5UxVxOYejJjlEqcPMXhf/AbzXADsWdLlDF8UeGBSUpIUWhn4GBy
	 XOF+puvVKbkqvKsF68fMe4G9voP6wfzRfcObHD0g5a/50FIUILAiNwTBR147Phj34lO26
	 AM2s9iZoxVG1HuD15FUtGhGnoP7gkyVKvP3fS8xzHF3qZbgtSCExXr7Y+4RWWtwDfkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/3RHuQU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEA260A5BE0;
	Mon, 21 Dec 2026 17:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/3RHuQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE0D1F000D9;
	Mon, 21 Dec 2026 17:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874407;
	bh=6E+hkbV0HhVr1KjtoIoSOT/3sgbzGULAhxsNXLET0/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L/3RHuQUj/MalAOUL3LdwqSlIAU+hoFgpadHeU6ygGuzw1g9yKjc2PLfyEg9ogE9f
	 g3CB3OF6SbMB+Q79Ywqfnjaxsn7kYEMzfZun8yX7C6OLMcv13x61dhnClwSxwzkznk
	 75Mc62PGZdS7SFPbzcFWtrz4pKut5Y+B+im9yoUh9AocWsi6QN2LTCu8bLrO9HSTuP
	 ePX3WVf6K/oXLPm9MNY8QR1TWRDXYGndF2MI9EnbXZP/nHBzJb9p5sRuUhTih8m0xZ
	 ZTbsyFJaW+Bz7JgyDTJsSR1WOeeET8kWvcHNAWJM0XbO+ntAGvXPd3y+8Z3wgyEs5x
	 B1VP1R1cLOn8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Li Youhong <liyouhong@kylinos.cn>,
	Frank Li <Frank.Li@nxp.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	olivia@selenic.com,
	shawnguo@kernel.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] hwrng: imx-rngc - check clk_prepare_enable() return value
Date: Mon, 21 Dec 2026 11:59:19 -0500
Message-ID: <20261221171316.1184659-644-sashal@kernel.org>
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

From: Li Youhong <liyouhong@kylinos.cn>

[ Upstream commit 8ba2b068e1b3607289ba5778e4c27c167fdbfee6 ]

The driver ignored clk_prepare_enable() failures during probe and
resume.  If enabling the RNG clock fails, subsequent register accesses
or resume after system sleep may not work while the driver still reports
success.

Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Martin Kaiser <martin@kaiser.cx>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8ba2b068e1b36` to the checked-out v7.3.6 tree.** Its probe
and resume paths both discard clock errors. With an injected clock
failure, I verified that the local probe reached its first register read
and resume returned success. With the patch, probe stopped before that
read and both callbacks returned the original error. The patch applies
cleanly and the patched driver builds for ARM i.MX.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `hwrng: imx-rngc`. **Action** `check`. The stated
intent is to handle the result of `clk_prepare_enable()` during probe
and resume. |
| 1.2 | `Signed-off-by: Li Youhong <liyouhong@kylinos.cn>` · `Reviewed-
by: Frank Li <Frank.Li@nxp.com>` · `Reviewed-by: Martin Kaiser
<martin@kaiser.cx>` · `Signed-off-by: Herbert Xu
<herbert@gondor.apana.org.au>`. These are all four trailers. |
| 1.3 | The author describes register access after a failed clock enable
and a resume callback that can report success despite that failure. The
message gives no affected version, hardware incident, reproducer, or
crash trace. |
| 1.4 | This is an explicit error-handling fix. The unchecked return
determines whether the driver may proceed to hardware access. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/char/hw_random/imx-rngc.c`, with **4
insertions and 4 deletions** across `imx_rngc_probe()` and
`imx_rngc_resume()`. |
| 2.2 | **Probe:** the local driver calls `readl(RNGC_VER_ID)`
immediately after attempting clock enable. The patch first checks `ret`
and returns it through `dev_err_probe()` on failure. **Resume:** the
local callback discards the result and returns zero. The patch returns
the clock helper’s result directly. |
| 2.3 | The bug is lost error propagation. At probe it permits MMIO
after a prerequisite failed. At runtime resume, returning zero tells the
PM core to mark the device active. A callback error instead takes the
`RPM_SUSPENDED` branch. |
| 2.4 | The early return has the correct cleanup semantics.
`clk_prepare_enable()` returns immediately on prepare failure and calls
`clk_unprepare()` if enable fails after preparation. An additional
driver-side disable on this branch would be incorrect. The successful
path retains its original operations. [Clock helper](/home/sasha/linux-
cve/include/linux/clk.h:1188) · [Runtime PM status
handling](/home/sasha/linux-cve/drivers/base/power/runtime.c:940) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and release-tag ancestry give two origins. The original
driver, `1d5449445bd0af`, first released in **v4.14**, checked probe but
ignored resume errors. `7a96a64e8689f`, first released in **v6.15**,
introduced the current unchecked probe call when it replaced managed
clock enablement to support runtime PM. Both commits are ancestors of
local `HEAD`. |
| 3.2 | There is no `Fixes:` trailer to follow. The origins above were
established from the actual driver revisions. |
| 3.3 | `6a2bc448423ce` previously used `devm_clk_get_enabled()` with an
error check. The later `188bb9ad86c3b` fixes clock cleanup when hwrng
registration fails, downstream of the first register read. It leaves
both candidate sites exposed. |
| 3.4 | The path-limited author search found this candidate as Li
Youhong’s only matching hwrng commit on `origin/master`, and none on
local `HEAD`. Herbert Xu is a listed hwrng maintainer. Reviewer Martin
Kaiser authored both the original driver and its runtime-PM conversion.
|
| 3.5 | The candidate references no prerequisite. The existing driver
already has the `ret` variable, clock helper, `dev_err_probe()`, and
both PM callbacks. It applies standalone. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by exact patch ID. `-a` found
one revision, **v1**, dated August 28, 2026. The four-message thread
contains the submission, reviews from Frank Li and Martin Kaiser, and
Herbert Xu’s application reply. It contains no objection, requested
revision, hardware test result, or stable nomination. [Original review t
hread](https://lore.kernel.org/all/20260828025423.2149304-1-
dayou5941@163.com/) |
| 4.2 | `b4 dig -w` and the original headers confirm that both listed
hwrng maintainers, Olivia Mackall and Herbert Xu, were addressed. The
`linux-crypto` and `imx` lists were copied. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:11496) |
| 4.3 | There is no `Reported-by:` or `Link:` trailer. A lore search for
the clock-failure wording returned the patch thread. An independent
hardware report and affected-user count remain unverified. |
| 4.4 | The author/subject search also returned only that thread. The
submission is a single patch, with no companion patch identified. |
| 4.5 | The exact stable-list subject search returned no match. A
broader driver-and-clock search found postings of the separate
registration-failure fix. I found no stable-specific objection or
nomination for this change. [Related registration-failure posting](https
://lore.kernel.org/stable/20260912065647.631256770@linuxfoundation.org/)
|

### Phase 5 — Call paths and reachability

| Step | Record: |
|---|---|
| 5.1 | The two modified functions are `imx_rngc_probe()` and
`imx_rngc_resume()`. |
| 5.2 | `module_platform_driver_probe()` supplies the probe callback to
the platform bus for synchronous binding. Resume is registered as the
runtime-PM callback. System sleep uses `pm_runtime_force_resume()`,
which invokes the runtime callback when the device requires resumption.
Neither modified function is the IRQ handler. [Driver
registration](/home/sasha/linux-cve/drivers/char/hw_random/imx-
rngc.c:346) · [System resume](/home/sasha/linux-
cve/drivers/base/power/runtime.c:2076) |
| 5.3 | Probe obtains the mapping, clock handle and IRQ before enabling
the clock. The next hardware operation is the version-register read.
Resume retrieves driver data and enables the clock. `dev_err_probe()`
returns the errno supplied by the caller. [Probe](/home/sasha/linux-
cve/drivers/char/hw_random/imx-rngc.c:245) · [Error
helper](/home/sasha/linux-cve/drivers/base/core.c:5151) |
| 5.4 | A permitted `/dev/hwrng` read can reach `rng_dev_read()` →
`rng_get_data()` → `imx_rngc_read()` when this RNG is selected and more
data is needed. The driver calls `pm_runtime_resume_and_get()` before
reading status or FIFO registers and exits on error. The hwrng fill
thread also uses `rng_get_data()`. Propagating the resume error makes
the driver’s existing guard effective. [Character-device
read](/home/sasha/linux-cve/drivers/char/hw_random/core.c:238) · [Driver
read](/home/sasha/linux-cve/drivers/char/hw_random/imx-rngc.c:124) |
| 5.5 | The local StarFive hwrng driver checks clock errors in both
probe and resume. Commit `c88fe2dd8c288` provides a direct sibling
example of the same correction. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. Both
unchecked calls are present. [Probe call](/home/sasha/linux-
cve/drivers/char/hw_random/imx-rngc.c:269) · [Resume
call](/home/sasha/linux-cve/drivers/char/hw_random/imx-rngc.c:341) |
| 6.2 | The entire local driver blob, `7693328f10564`, matches the
candidate’s preimage. `git apply --check --index` passed. **No backport
adjustment is needed.** |
| 6.3 | File history and a clock-specific history search found the
registration-failure cleanup. Direct inspection confirms that it handles
a different failure and leaves both unchecked returns in place. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **Peripheral, platform-specific.** The change is confined to the
Freescale i.MX RNGB/RNGC driver under `CONFIG_HW_RANDOM_IMX_RNGC`.
[Kconfig](/home/sasha/linux-cve/drivers/char/hw_random/Kconfig:270) |
| 7.2 | The latest 20 local hwrng commits show ongoing maintenance,
including clock-error, resume, and runtime-PM fixes. The i.MX file
history identifies the specific changes responsible here. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is limited to systems using this driver. The i.MX25
device tree supplies the `rngb_ipg` gate. The matching i.MX6SL, i.MX6SLL
and i.MX6ULL nodes specify dummy clocks, which limits the practical
exposure suggested by counting compatible devices alone. [i.MX25 clock
provider](/home/sasha/linux-cve/drivers/clk/imx/clk-imx25.c:190) ·
[Example i.MX6ULL node](/home/sasha/linux-
cve/arch/arm/boot/dts/nxp/imx/imx6ull.dtsi:73) |
| 8.2 | The trigger is a clock-prepare or clock-enable error during
binding or a required resume. A user with read access can exercise the
runtime path. I found no evidence that an unprivileged reader can cause
the underlying clock failure. Its field frequency is unknown. |
| 8.3 | **Medium severity, device-level correctness.** The verified
failures are an attempted register read after a clock error and a false
successful resume that permits further RNG accesses. A board-level hang,
data corruption, or security impact was not demonstrated. |
| 8.4 | **Moderate benefit, low regression risk.** Affected systems gain
accurate PM status and avoid MMIO on a known clock failure. The change
is confined to two error paths, preserves success behavior in the
control-flow test, and requires no new interface or locking. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes both defects in the
exact local source, the PM core’s reliance on the callback result,
direct failure-path tests, a successful ARM object build, two reviews,
and a clean apply. The limiting evidence is the narrow hardware scope
and lack of a verified field incident. Actual board behavior and failure
frequency remain unresolved.

**9.2 Record:** I applied the requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Clock unwind verified in source.
Injected prepare and enable errors behaved correctly. Patched ARM object
compiled. |
| Fixes a real user-relevant bug | PASS | The local callbacks
demonstrably lose errors on paths used to initialize and read the RNG. |
| Important issue | PASS | Accessing peripheral registers after a
required clock operation failed, and marking the device active after
failed resume, are functional hardware errors. Severity is medium. |
| Small and contained | PASS | One driver, two functions, +4/−4. |
| No new features or APIs | PASS | Uses existing error and clock
interfaces. |
| Applies to the local tree | PASS | Exact preimage match and successful
indexed apply check. |

**9.3 Record:** No exception category is needed. This is an ordinary
driver error-handling fix.

**9.4 Record:** The verified control-flow defect and low-risk correction
justify backporting to v7.3.6.

### Verification

- **Phase 1:** Located `8ba2b068e1b36` by a path-limited subject search
  on `origin/master`. `git show` confirmed the author, message and four
  trailers. The local `master` search had no match.
- **Phase 2:** Checked candidate numstat and both hunks against the
  driver, clock helper and `dev_err_probe()` implementation. The diff
  has 26 lines including headers and context.
- **Phase 3:** Ran line-limited blame, inspected the original driver and
  the managed-clock, runtime-PM and registration-cleanup changes, and
  ran path-limited file, function and author histories. `git merge-base
  --is-ancestor` verified local ancestry and the release boundaries for
  both origins.
- **Phase 4:** Ran `b4 dig` in match, revision, recipient and mbox
  modes. Read all four messages and searched lore by author, failure
  wording and stable-list subject. The web viewer could not open lore,
  and direct HTTP GET returned 403 even on retry. The b4/liblore archive
  interface supplied the thread and search results.
- **Phase 5:** No semcode tool was available. Traced the platform bus,
  PM core, driver callbacks, hwrng character device and fill thread in
  local source. Checked neighboring hwrng drivers and the StarFive fix.
- **Phase 6:** Compared the Makefile version, `git describe`, the `HEAD`
  blob and the candidate preimage. Checked application against the index
  and confirmed the tracked driver remained unchanged.
- **Phase 7:** Read `MAINTAINERS`, Kconfig, the driver Makefile, and the
  20-entry subsystem history.
- **Phase 8:** Checked the DT nodes and clock providers under
  `arch/arm/boot/dts/nxp/imx`. A host harness exercised the source
  through probe’s first MMIO and the complete resume callback, using the
  actual `clk_prepare_enable()` helper with mocked clock operations.
  With `-EIO` at prepare or `-ETIMEDOUT` at enable, local probe reached
  MMIO and resume returned zero. Patched probe skipped MMIO and both
  callbacks returned the injected errno. The success case reached the
  register read and resumed successfully in both versions.
- **Phase 9:** Built the patched driver object with the local x86
  compile-test configuration and with ARM `imx_v6_v7_defconfig` in a
  temporary build directory. The ARM configuration enabled this driver,
  common clocks and system PM. `file` and `llvm-nm` confirmed an ARM
  object containing both callbacks and references to the clock
  operations. **Physical i.MX execution remains unverified.**

**YES**

 drivers/char/hw_random/imx-rngc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/char/hw_random/imx-rngc.c b/drivers/char/hw_random/imx-rngc.c
index 7693328f10564..0545a18701467 100644
--- a/drivers/char/hw_random/imx-rngc.c
+++ b/drivers/char/hw_random/imx-rngc.c
@@ -266,7 +266,9 @@ static int __init imx_rngc_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
-	clk_prepare_enable(rngc->clk);
+	ret = clk_prepare_enable(rngc->clk);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Cannot enable rng_clk\n");
 
 	ver_id = readl(rngc->base + RNGC_VER_ID);
 	rng_type = FIELD_GET(RNG_TYPE, ver_id);
@@ -338,9 +340,7 @@ static int imx_rngc_resume(struct device *dev)
 {
 	struct imx_rngc *rngc = dev_get_drvdata(dev);
 
-	clk_prepare_enable(rngc->clk);
-
-	return 0;
+	return clk_prepare_enable(rngc->clk);
 }
 
 static const struct dev_pm_ops imx_rngc_pm_ops = {
-- 
2.53.0

