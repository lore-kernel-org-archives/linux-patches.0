Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875177;
	b=g2woxA9mCOVAEXGSHEcCjQ92HAmi5tWBOyXH6FiAjtMC15m2IzhniT5B9mXu5lspNwK4
	 qZzY/qltlpjF7OAdckruI+Qd7lDd2RlmcaD3NmZ1uqwlWodjS0MWCkZ6NxNAKY7IIxYiy
	 9EVONESM56VBE01X7dDDd8i5W86KWPboXfPvZ2aDBmcpPRH5TX7m9V7wb3fPW+b3HwoG4
	 inf6F3T2SgdqTkonaXQFQwmDBR//VHKAAs3rToNglUCDhaxIYmfeT53fcHIfBRjvIPjqc
	 VFWZPl0867CunhMU0axxvOA/x1a6ZMT2Qm497llsf2cxIenwvnMfKRydK89oHmZY8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OdC1nGXVh9Bfd7hRL6+BQxLJ/26FlSMfEkd9z5h6JRw=;
	b=mG2y60srCBB9VoJYpF43scf/dHTVLRtdS3Mjc1R/hQ1Cy3dELivWF0RHr0wz3rYmyPVp
	 GGnw/Mw7ajtUUexqJlJBnbR+9F2zp3UsVSEcLSTWN9zkXh36AhgVmz+hdoG4SQRQP+7ew
	 dAyJCnTYCrY6BJcM87tpMQEWfYMaukhPcK/iXTnvrDSBsMxKZf3FPIwxCcb0IRZlo41qp
	 vnBhPLN+exXUJoPW5MzHYowCnhrvnXgE6+OmIXQ7BFT0/zC0Bow2xc4PwlbXcP7/MEv/q
	 rJ/jZd70xa5nZrvZYKojgYkxuoRUVqBOueolk4CjLCH+cCj8t5+uND8gR1IunfAzsRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6U+QTG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D005860CF2EF;
	Mon, 21 Dec 2026 17:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6U+QTG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DE01F000D9;
	Mon, 21 Dec 2026 17:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875177;
	bh=OdC1nGXVh9Bfd7hRL6+BQxLJ/26FlSMfEkd9z5h6JRw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J6U+QTG24pIg3fCs0Lha0NXcLQRmZcF04fQR7CJWF5+j00FGPKnqQ/0Zka4lKxy/l
	 a3yy7rb0/SZwHRT6yDqA44X0RMDbeTYVVylNMPUsun0cmLhMJWJvwVRgZ3M/qunXNQ
	 Ix58+ZeOl0XMAoj+TNbSVIMqC4jkAfMSNVLZilqqDWqyLePO1GRUaEUk1BKbib7JG2
	 j4I8iC7mZRNOhdvAAzYOLxBAyfinrwLef5i9HwmpGbh4zkuZ0xzOKigwNcSFqDJNyY
	 VP3Ih28BHpWEPdXI8ezgIHR4cPvz51FYoGvLQ/9USqVHQkdmieieRiVKPzF4cWjTUw
	 G68ls04tP05NQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>,
	kernel test robot <lkp@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	clabbe@baylibre.com,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] crypto: amlogic - Use devm APIs for clock management
Date: Mon, 21 Dec 2026 12:06:39 -0500
Message-ID: <20261221171316.1184659-1084-sashal@kernel.org>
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

From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

[ Upstream commit e273759a0e29395a6e35e5f17ce03b2690476b2c ]

The driver currently gets the core clock and manually enables it using
clk_prepare_enable(). This requires matching calls to
clk_disable_unprepare() in the error paths and remove function.

Switch to devm_clk_get_enabled() instead. This lets the kernel handle
enabling and disabling the clock automatically, which allow us to drop
the manual cleanup code and keeps the probe function simple.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202608310329.QgxCCMs1-lkp@intel.com/
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e273759a0e29` to the checked-out **v7.3.6** tree. Its main
benefit is the IRQ ordering change. The local driver registers an
interrupt handler before initializing the channel completions that the
handler uses. During teardown, it can free those completions while the
handler is still registered. The patch closes both windows, applies
cleanly, and cross-builds for arm64. I found no report of a crash on
hardware, and the recommendation rests on the verified resource
lifetimes.

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `crypto: amlogic`. The verb is “Use.” The
stated intent is to move clock management to `devm_clk_get_enabled()`. |
| 1.2 Tags | `Reported-by: kernel test robot <lkp@intel.com>`, `Signed-
off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>`, and `Signed-
off-by: Herbert Xu <herbert@gondor.apana.org.au>`. The fourth trailer is
the [Closes report](https://lore.kernel.org/oe-kbuild-
all/202608310329.QgxCCMs1-lkp@intel.com/). There are no `Fixes`,
`Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or stable `Cc` trailers.
|
| 1.3 Body | The author describes the need to pair clock enable and
disable calls. The body gives no missing disable, runtime symptom, crash
trace, or affected version. |
| 1.4 Hidden fix | The diff also moves channel initialization ahead of
IRQ registration. The author explicitly identifies the NULL-dereference
and use-after-free risks in the [v3
submission](https://lore.kernel.org/linux-
crypto/20260916154941.7254-1-raizudeen.kerneldev@gmail.com/). |

### Phase 2 · Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/crypto/amlogic/amlogic-gxl-core.c`,
with 12 insertions and 19 deletions across `meson_crypto_probe()` and
`meson_crypto_remove()`. |
| 2.2 Hunk behavior | **Probe:** Previously the driver obtained the
clock, requested both IRQs, enabled the clock, then allocated channels.
The patch enables the clock and initializes both channels before
requesting either IRQ. **Probe unwind:** IRQ lookup and request failures
now preserve the error and release the channel engines and DMA buffers.
Algorithm registration failure still unregisters algorithms first.
**Remove:** The explicit clock disable moves to managed teardown. |
| 2.3 Mechanism | On a matching IRQ with nonzero device status, the
handler writes `chanlist[flow].status` and calls `complete()` on that
entry. In v7.3.6 the handler can run before allocation. On detach or
failed probe after allocation, reverse-order managed cleanup can free
the array before releasing the IRQs. The patch makes the initialized
array and enabled clock outlive both handlers. [IRQ
handler](/home/sasha/linux-cve/drivers/crypto/amlogic/amlogic-gxl-
core.c:25) · [Managed release order](/home/sasha/linux-
cve/drivers/base/devres.c:540) |
| 2.4 Quality | The original clock enable and disable calls were
balanced. The ordering change has independent value.
`meson_free_chanlist()` releases engines and DMA buffers, while the
array containing the completions is device-managed. The handler uses
neither the engines nor the buffers. Under the new order, `free_irq()`
waits for executing handlers before managed cleanup frees the array.
[Channel cleanup](/home/sasha/linux-cve/drivers/crypto/amlogic/amlogic-
gxl-core.c:140) · [IRQ synchronization](/home/sasha/linux-
cve/kernel/irq/manage.c:1949) |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `48fe583fe541` introduced the driver, the handler’s
channel access, and the IRQ-before-allocation order. Ancestry checks
place its first mainline release in v5.5. It is an ancestor of this
checkout. |
| 3.2 Fixes target | The candidate has no `Fixes` trailer. I verified
the introducing commit directly from blame and its original source. |
| 3.3 File history | `24775ac2fe68` corrected the channel cleanup index.
`6d827ade51a2` fixed double cleanup on allocation failure.
`66a509b34f4f` corrected IRQ return values and logging. All three are in
the local history and leave the lifetime ordering intact. |
| 3.4 Author | Mohamad Raizudeen also authored the local IRQ-return and
cipher DMA-leak fixes. `MAINTAINERS` lists Corentin Labbe for the driver
and Herbert Xu as a Crypto API maintainer. [Driver
entry](/home/sasha/linux-cve/MAINTAINERS:2562) · [Crypto API
entry](/home/sasha/linux-cve/MAINTAINERS:6961) |
| 3.5 Prerequisites | `7ef9651e9792` supplied the managed clock helper
and is an ancestor of HEAD. The final patch works standalone with this
tree’s channel helpers and IRQ handler. [Clock
helper](/home/sasha/linux-cve/drivers/clk/clk-devres.c:75) |

### Phase 4 · Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched v4 by patch ID. Its
revision search found v2–v4, and v2 linked to v1. In v2 review, Sashiko
flagged the IRQ lifetime and Herbert Xu asked the author to examine it.
V3 moved IRQ registration. V4 corrected a misspelled helper and added
cleanup on IRQ failure. Xu confirmed upstream application. I found no
later candidate revision, formal NAK, or stable nomination in those
threads. [V2 discussion](https://lore.kernel.org/linux-
crypto/20260901024302.5407-1-raizudeen.kerneldev@gmail.com/) · [V3
discussion](https://lore.kernel.org/linux-
crypto/20260916154941.7254-1-raizudeen.kerneldev@gmail.com/) · [V4
discussion](https://lore.kernel.org/linux-
crypto/20260916174227.5581-1-raizudeen.kerneldev@gmail.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Corentin Labbe, Herbert
Xu, David Miller, linux-crypto, linux-amlogic, and LKML received the
patch. Xu signed off. |
| 4.3 Robot report | The robot found an undeclared
`devm_crypto_engine_alloc_init()` in an m68k build of v1. V2 dropped
that change. The report documents a draft build failure and supplies no
runtime evidence or affected-user count. [Original
report](https://lore.kernel.org/oe-kbuild-
all/202608310329.QgxCCMs1-lkp@intel.com/) |
| 4.4 Series | V1 was patch 2/2. Its companion addressed IRQ return
values. V4 was submitted individually, and the local return-value fix is
compatible with it. [Original submission](https://lore.kernel.org/linux-
crypto/20260821151303.8150-1-raizudeen.kerneldev@gmail.com/) · [Separate
IRQ patch](https://lore.kernel.org/linux-
crypto/20260908160120.4805-1-raizudeen.kerneldev@gmail.com/) |
| 4.5 Stable discussion | The exact-subject archive search found nine
messages, none addressed to stable. The separate IRQ-return patch
carried its own stable nomination. Direct archive access failed and
broader searches timed out, so wider stable-list discussion remains
unverified. |

### Phase 5 · Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The patch modifies only `meson_crypto_probe()` and
`meson_crypto_remove()`. The unchanged `meson_irq_handler()` establishes
the lifetime requirement. |
| 5.2 Callers | The platform driver registers probe and remove as
callbacks. The platform bus invokes them on bind and detach. The IRQ
core dispatches the handler registered by probe. [Driver
callbacks](/home/sasha/linux-cve/drivers/crypto/amlogic/amlogic-gxl-
core.c:320) · [Platform dispatch](/home/sasha/linux-
cve/drivers/base/platform.c:1481) |
| 5.3 Callees | Channel allocation initializes each completion, starts
its crypto engine, and allocates DMA descriptors. IRQ registration
enables handler dispatch. On failure or detach, the driver core releases
managed resources, and managed IRQ release calls `free_irq()`. [Channel
allocation](/home/sasha/linux-cve/drivers/crypto/amlogic/amlogic-gxl-
core.c:155) · [IRQ registration contract](/home/sasha/linux-
cve/kernel/irq/manage.c:2111) · [Managed IRQ release](/home/sasha/linux-
cve/kernel/irq/devres.c:19) |
| 5.4 Reachability | A matching platform device reaches probe during
binding. A device interrupt can invoke the handler from IRQ registration
onward. Driver unbind also reaches removal through an owner-write-only
sysfs attribute. I did not verify a direct unprivileged trigger. [Bind
and unbind attributes](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 5.5 Similar pattern | The Allwinner sun8i-ce crypto driver initializes
channel completions and allocates its channels before registering its
IRQ. [Sibling driver](/home/sasha/linux-
cve/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c:969) |

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 Code present | `git describe HEAD` returned `v7.3.6`, matching the
Makefile. Its probe requests IRQs at line 259 and allocates channels at
line 271. [Local probe](/home/sasha/linux-
cve/drivers/crypto/amlogic/amlogic-gxl-core.c:254) |
| 6.2 Application | `git apply --check --verbose` accepted all three
hunks with a one-line offset. I applied the patch to an isolated copy
and cross-built the driver object for arm64 with `W=1`, both before and
after the change. |
| 6.3 Equivalent fix | Comparing the candidate’s parent file with HEAD
showed only the IRQ return-value and logging changes. The patched copy
preserved the local handler verbatim. |

### Phase 7 · Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral.** The change is confined to the
Amlogic GXL hardware AES offloader, which implements CBC and ECB.
[Driver Kconfig](/home/sasha/linux-cve/drivers/crypto/amlogic/Kconfig:1)
|
| 7.2 Activity | The last 20 local commits under
`drivers/crypto/amlogic/` span 2020–2026 and include recent IRQ, DMA,
and probe fixes. The ordering under review dates to the original driver.
|

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems binding `CONFIG_CRYPTO_DEV_AMLOGIC_GXL` to
compatible hardware. The local GXL device tree enables the device and
describes two IRQs and the `blkmv` clock. [GXL device
tree](/home/sasha/linux-cve/arch/arm64/boot/dts/amlogic/meson-
gxl.dtsi:68) |
| 8.2 Trigger | A matching interrupt with nonzero device status must
coincide with probe or teardown while the channel state is unavailable.
The code establishes the timing window. Field frequency is unknown. |
| 8.3 Severity | **High.** The conditional failures are a kernel NULL
dereference before initialization and a write or completion through
freed channel storage during teardown. I found no hardware crash trace
or demonstrated security impact. |
| 8.4 Trade-off | **High benefit for affected systems, low backport
risk.** The patch fixes the handler lifetime without changing the cipher
request path or any public interface. It does start engines and allocate
buffers earlier, so an IRQ setup failure now requires explicit cleanup.
Both IRQ failure branches reach that cleanup. |

### Phase 9 · Stable decision

**9.1 Record:** The local code, IRQ API contract, managed release order,
and revision history agree on the defect. The patch applies and builds.
The limitations are timing-dependent exposure, unknown field incidence,
and no hardware runtime test.

**9.2 Record:** Assessment against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Verified acquisition and
release order, checked both IRQ error branches, and cross-built with
`W=1`. Testing was limited to build and structural checks. |
| Fixes a real bug | **PASS** | The registered handler can outlive or
precede the channel storage it accesses. |
| Important issue | **PASS** | Conditional kernel NULL dereference and
use-after-free. |
| Small and contained | **PASS** | One driver file, two callbacks, 12
additions and 19 deletions. |
| No new features or APIs | **PASS** | Uses an existing clock helper and
preserves the registered algorithms. |
| Applies to this tree | **PASS** | Clean application and successful
arm64 driver-object build on v7.3.6. |

**9.3 Record:** No exception category is needed. The stable
justification is the IRQ lifetime fix. The robot’s earlier-draft build
failure does not qualify this as a build fix for v7.3.6.

**9.4 Record:** Backport the complete candidate. Taking only the
managed-clock substitution would omit the channel ordering that protects
the handler.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe`, Makefile version fields, and the full
commit message. A path-limited `origin/master` search identified
`e273759a0e29` and confirmed the supplied trailers. |
| 2 | Compared the candidate diff, parent source, and local file. `git
show --numstat` confirmed the line counts. Read the clock helper,
channel allocator, cleanup helper, and IRQ handler. |
| 3 | Ran range-limited blame, inspected the introducing and intervening
commits, checked ancestry against v5.4, v5.5-rc1 and HEAD, and searched
path-limited file and author histories. Checked maintainer roles against
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read the
archived v1–v4 messages, robot report, and companion IRQ thread. Direct
web fetches failed, including an HTTP 403 on retry. `b4` recovered the
primary messages. Its configured archive search recovered the exact-
subject results after an initial configuration error. Broader stable
searches remained inconclusive. |
| 5 | Semcode was unavailable. Local source searches and function reads
traced platform dispatch, IRQ registration and synchronization, reverse
devres release, sysfs permissions, and the sibling driver’s ordering. |
| 6 | Compared HEAD with the candidate parent, ran `git apply --check`,
and built both arm64 driver objects. Initial isolated-build attempts
lacked build-support files. After restoring them from the checkout, both
builds passed. `nm` confirmed the patched object references
`devm_clk_get_enabled`. The working tree’s driver file remained
unchanged. |
| 7 | Read driver Kconfig, Makefile, maintainer entries, and the last 20
path-limited subsystem commits. |
| 8 | Checked the device-tree IRQs, handler’s nonzero-status branch,
completion storage, and `free_irq()` synchronization. **Unverified:**
hardware reproduction, field frequency, affected-user count, and direct
unprivileged reachability. |
| 9 | Checked the local stable rules and asserted the patched
acquisition order, both IRQ-failure branches, shared cleanup, and
preservation of the local IRQ handler. All structural checks passed. |

**YES**

 drivers/crypto/amlogic/amlogic-gxl-core.c | 31 +++++++++--------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 09d3ccd92b80d..d5d84524c1104 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -244,34 +244,30 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
-	mc->busclk = devm_clk_get(&pdev->dev, "blkmv");
+	mc->busclk = devm_clk_get_enabled(&pdev->dev, "blkmv");
 	if (IS_ERR(mc->busclk)) {
 		err = PTR_ERR(mc->busclk);
-		dev_err(&pdev->dev, "Cannot get core clock err=%d\n", err);
+		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
 		return err;
 	}
 
+	err = meson_allocate_chanlist(mc);
+	if (err)
+		return err;
+
 	for (i = 0; i < MAXFLOW; i++) {
 		mc->irqs[i] = platform_get_irq(pdev, i);
-		if (mc->irqs[i] < 0)
-			return mc->irqs[i];
+		if (mc->irqs[i] < 0) {
+			err = mc->irqs[i];
+			goto error_chanlist;
+		}
 
 		err = devm_request_irq(&pdev->dev, mc->irqs[i], meson_irq_handler, 0,
 				       "gxl-crypto", mc);
 		if (err < 0)
-			return err;
-	}
-
-	err = clk_prepare_enable(mc->busclk);
-	if (err != 0) {
-		dev_err(&pdev->dev, "Cannot prepare_enable busclk\n");
-		return err;
+			goto error_chanlist;
 	}
 
-	err = meson_allocate_chanlist(mc);
-	if (err)
-		goto error_flow;
-
 	err = meson_register_algs(mc);
 	if (err)
 		goto error_alg;
@@ -290,9 +286,8 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	return 0;
 error_alg:
 	meson_unregister_algs(mc);
+error_chanlist:
 	meson_free_chanlist(mc, MAXFLOW - 1);
-error_flow:
-	clk_disable_unprepare(mc->busclk);
 	return err;
 }
 
@@ -307,8 +302,6 @@ static void meson_crypto_remove(struct platform_device *pdev)
 	meson_unregister_algs(mc);
 
 	meson_free_chanlist(mc, MAXFLOW - 1);
-
-	clk_disable_unprepare(mc->busclk);
 }
 
 static const struct of_device_id meson_crypto_of_match_table[] = {
-- 
2.53.0

