Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874147;
	b=JwGbuQBPQgplRcnBrfQxAgelOBrCd1IUFgfyHgnzAlaa+rwoRUq1Hx0r/lZ4hCBqIqtj
	 JTIsCNvfzb47pZ7C6WxKpBRkh3MlZVFlCw/8FOGeTW7F4ksXHFmT+vShLGyazuRKsQN0n
	 MPzKDu8Y1iEuwY5VQ/ZwebZrq+QJp+RBmO/XaGqj5IS4o5UqWyrDV6RbYuuRNt5qNQaK8
	 hU/DfOLUXqU45uMiy+KvqEEa7Tn05p2qTAbpisoXwa/8jkhreBmp5ACZJ2N8SKPY1chZs
	 1yvmc0t/TB3oOsf6bTGdyuNlm7LnvkeWNiKRsg3rUm+QpRhMPWEpgRYIWbV6Mn1luEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wfKpu7yPkKEjxlBOePtapw1jK9Zjb4tc8x4zfC59Mt0=;
	b=RxFEEjF7mHNtuAdMJgRdhgXxTv9MJZHX+V3SnAU7F7FTt4qcQ3vEhLo0rDau5lcIfNEg
	 HZpY3vdEVUsusJbc3CxUSlAzNIopGUgEjMJXpikz1iCj5n4DSma9YHYUf8rbEGCoVS/OI
	 Yxe0EVshccrieGzpwydrDdZBeo+uuIozmu6YiiJ5ZjD7S1pTAPWVgBL4ATNaG2g9fpllf
	 taCGTZKMYcZY+5fOJ5qNzJIAla6p3I/SFIIiUjv8mMiA2nOhXZ4nvNPBqOR/7wVA7tUo7
	 OngKFLP2jbQvjwu67GDnXUfJ5fsxr7EfgBBVJQuTojy8t1gOPWp4QrQr1lAmT+Ghqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Idx4FIq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D84A60777AF;
	Mon, 21 Dec 2026 17:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Idx4FIq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633DE1F000DE;
	Mon, 21 Dec 2026 17:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874146;
	bh=wfKpu7yPkKEjxlBOePtapw1jK9Zjb4tc8x4zfC59Mt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Idx4FIq5RLLwTHn06OZs4/Tv41/uhrSbbToQ2c0OFXMQ/tu4ZMb/z3pzKsjn7Hx7q
	 7hQP7R43R4Wwc1sT/CadY7BsHh2BTGQmOpdwMmT6fI8WGcXGD+ZJdYioFdoNHGvDeK
	 OaaBmarc9Ylecw1Kt8JkR7L10MxC9Hkporimyy/I8xJ4YL48e0jppkPWHZWHDmnmf9
	 7ACbggDaYFVAHKNdj9T6qjZNVc11u98FcJfGjeHcngGSx1eTXUdt5npoMtMpud3O3Y
	 NKvUBbD+hgsKAQ0onlgnXyshEIvXx4mZCv35F59JDD57rs8sSDlrQ2faAZKft8/ybu
	 GaG/+UuII8Ppw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	radhey.shyam.pandey@xilinx.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	michal.simek@xilinx.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] net: xilinx: axienet: Propagate errors from optional IRQ lookup
Date: Mon, 21 Dec 2026 11:56:58 -0500
Message-ID: <20261221171316.1184659-503-sashal@kernel.org>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit 90ab44517ee1f9e5018b6c274b95219cf229e617 ]

platform_get_irq_optional() returns a positive IRQ number on success or
a negative error code on failure. For an optional IRQ, -ENXIO indicates
that no optional IRQ is available, while other errors should be propagated.

Propagate all error codes returned by platform_get_irq_optional() other
than -ENXIO.

Another call to platform_get_irq_optional() in the same function already
handles the return value this way. Apply the same error handling to this
call site for consistency.

Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Link: https://patch.msgid.link/20260909045450.16176-2-phucduc.bui@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `90ab44517ee1` to the checked-out **Linux v7.3.6** tree. When
the DMA IRQs are ready but the Ethernet core’s IRQ domain is still
initializing, the driver can bind successfully and leave receive-error
interrupts disabled. The two-line fix returns `-EPROBE_DEFER` so the
driver core can retry. It applies cleanly and preserves support for
hardware that genuinely omits the optional IRQ.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `net: xilinx: axienet`. Action **propagate**. The
patch preserves errors from the optional Ethernet core IRQ lookup. |
| 1.2 | `Reviewed-by: Simon Horman <horms@kernel.org>` and `Reviewed-by:
Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>`. `Signed-off-by: bui
duc phuc <phucduc.bui@gmail.com>` and `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`. The `Link:` trailer points to the [v6 submission](ht
tps://patch.msgid.link/20260909045450.16176-2-phucduc.bui@gmail.com).
These are all five trailers. |
| 1.3 | The author explains that `-ENXIO` means the optional IRQ is
absent and that other negative results must reach the caller. The
message identifies a correctly handled lookup in the same function. It
gives no affected version, field report, crash, or reproducer. |
| 1.4 | The consistency argument describes a functional fix. In the
local code, discarding `-EPROBE_DEFER` allows probe to succeed, which
loses the retry for this IRQ. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/net/ethernet/xilinx/xilinx_axienet_main.c`,
**+2/−0**. One hunk in `axienet_probe()`. |
| 2.2 | In legacy DMA mode, the driver obtains the optional IRQ at index
0 when `axistream-connected` supplies the DMA node, or index 2 when the
resources are on the Ethernet node. Previously both paths could proceed
to reset after an IRQ lookup error. The new shared check returns the
error after DMA register and mandatory IRQ validation, before reset.
[Local probe code](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3003) |
| 2.3 | Probe error-handling bug. `of_irq_get()` returns `-EPROBE_DEFER`
when the interrupt domain does not yet exist. The platform helper
preserves that result and returns `-ENXIO` for a missing IRQ. The new
condition distinguishes those outcomes. [OF lookup](/home/sasha/linux-
cve/drivers/of/irq.c:528) · [Platform lookup](/home/sasha/linux-
cve/drivers/base/platform.c:182) |
| 2.4 | The check uses the signed `eth_irq` field and matches the
existing DMAengine branch. Positive IRQs and `-ENXIO` continue through
probe. A persistent lookup error can now leave the device unbound, which
is the concrete compatibility risk for systems that previously ran with
degraded interrupt handling. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the present layout to `6b1b40f704fc`, a
DMAengine preparation change. The behavior is older. `28ef9ebdb64c`
introduced the unchecked platform IRQ lookup in **v5.3**, when the
platform helper already propagated deferral. `d6349e3e14c7` switched
both sites to `platform_get_irq_optional()` in **v5.7**. Both commits
are ancestors of local `HEAD`. |
| 3.2 | The committed message has no `Fixes:` trailer. The v5 submission
named `d6349e3e14c7`. Its diff confirms the helper substitution. The
intervening `6a91b846af85` added correct handling in the DMAengine
branch only. |
| 3.3 | Recent local file history includes probe resource management and
RX/TX buffer fixes. Upstream, the candidate is patch 1 of 3. Patch 2
(`2d2f18d49221`) changes a later informational check. Patch 3
(`bb2b71024976`) handles mandatory DMA IRQ errors. |
| 3.4 | The path-limited author history found all three IRQ commits by
bui duc phuc. Local `MAINTAINERS` names reviewer Radhey Shyam Pandey as
the AXI Ethernet maintainer and Simon Horman as a networking reviewer.
[Driver maintainership](/home/sasha/linux-cve/MAINTAINERS:29879) ·
[Networking reviewers](/home/sasha/linux-cve/MAINTAINERS:19014) |
| 3.5 | This fix stands alone. Both siblings follow it in parent order,
and the candidate compiles against the local driver without either one.
|

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the v5 patch by patch ID. Revision lookup, the
commit link, and the retrieved mailboxes established **v1 through v6**,
with v6 the committed revision. Andrew Lunn requested that the
informational change be split out. Simon Horman requested one shared
check after the existing DMA checks. Both requests were incorporated.
Pandey explicitly called patch 1 a bug fix. I found no outstanding
objection to its final code. [Horman’s review](https://lore.kernel.org/n
etdev/20260814170001.GQ265046@horms.kernel.org/) · [Pandey’s assessment]
(https://lore.kernel.org/netdev/a371aac8-2723-45d1-a226-
1f523cd3d881@amd.com/) |
| 4.2 | `b4 dig -w` confirmed that Pandey, Horman, Jakub Kicinski, and
the netdev, linux-arm-kernel, and linux-kernel lists received the
submission. Pandey and Horman supplied the recorded reviews. |
| 4.3 | The commit link leads to the patch. The author reported finding
the issue by manual inspection and compile-testing the series. I found
no hardware reproduction, sanitizer report, or affected-user count.
[Author’s cover letter](https://lists.openwall.net/netdev/2026/09/09/72)
|
| 4.4 | The cover letter and all three diffs confirm the split between
optional IRQ propagation, the informational check, and mandatory IRQ
handling. The author moved the series to `net-next` because there had
been no reported incidents. [Author’s explanation](https://lore.kernel.o
rg/netdev/CAABR9nFqr38hmWtKnFyNNAPUoKoWQA=33tS9crNLyO+tUMVFtQ@mail.gmail
.com/) |
| 4.5 | I found no explicit stable nomination or stable-specific
technical objection for this patch. Direct stable-archive searches
returned HTTP 403 or a server error. A broader `b4` search returned 491
messages with no candidate-title, SHA, or AXI Ethernet IRQ subject
match. Archive coverage is incomplete. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `axienet_probe()` is the only modified function. |
| 5.2 | Its only driver reference is `axienet_driver.probe`. The driver
core invokes it through `platform_probe()` when binding a matching
platform device. [Driver registration](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3274) |
| 5.3 | The relevant callees are `platform_get_irq_optional()`, the
platform/OF IRQ helpers, and, after validation,
`__axienet_device_reset()`. A successful probe can reach
`register_netdev()`. Returning deferral instead lets
`driver_probe_device()` queue a retry. [Deferred-probe
handling](/home/sasha/linux-cve/drivers/base/dd.c:893) |
| 5.4 | The user-visible consequence appears on interface open.
`axienet_open()` calls `axienet_init_legacy_dma()`, which requests the
core IRQ only for `eth_irq > 0`. Reset also masks receive-error
interrupts when that test fails. The handler increments
`rx_missed_errors` on FIFO overrun and `rx_dropped` on frame rejection.
Those events can therefore go uncounted for that binding. [Interrupt
mask](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:798) · [IRQ
registration](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:1687) ·
[Handler](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:1494) |
| 5.5 | The search found three optional lookups in this driver. The two
legacy sites share the new check. The DMAengine site already uses the
same predicate. [Existing check](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3083) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. Both
unchecked assignments are present at local lines 3022 and 3028. |
| 6.2 | `git apply --check --verbose` succeeded with a 60-line offset.
No backport edits are needed. I also applied the patch to a temporary
copy and compiled the driver object. |
| 6.3 | Inspection of `HEAD`, the path-limited IRQ history, and the
ancestry checks found no equivalent fix in the legacy branch. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **Peripheral, hardware-specific.** The affected component is the
Xilinx AXI Ethernet MAC driver, selected by `CONFIG_XILINX_AXI_EMAC`.
[Driver configuration](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/Kconfig:26) |
| 7.2 | The last 20 commits under `drivers/net/ethernet/xilinx` show
active maintenance, including DMA buffer lifetime and queue-accounting
fixes. The IRQ error handling predates that recent work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users have a matching Xilinx AXI Ethernet device using
the legacy path, selected when its device-tree node lacks `dmas`. |
| 8.2 | The DMA registers and mandatory IRQs must pass validation while
the optional core IRQ lookup returns an error other than `-ENXIO`. The
verified deferral case is a declared IRQ whose domain is not ready. This
occurs during binding. Manual sysfs bind is owner-write-only. I found no
ordinary unprivileged traffic trigger or evidence establishing
frequency. [Bind permissions](/home/sasha/linux-
cve/drivers/base/bus.c:277) |
| 8.3 | **Medium severity.** A successful bind can leave receive-error
interrupts disabled and undercount dropped or missed frames. The
evidence establishes an interrupt-handling and observability failure. I
found no demonstrated crash, corruption, or loss of connectivity from
this bug. |
| 8.4 | **Moderate benefit, low risk.** The fix restores retry behavior
for the affected device and preserves prior behavior for a valid or
genuinely absent IRQ. It adds no hot-path work. The trade-off is that a
persistent lookup failure now stops probe. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The local code demonstrates the lost deferral and its
effect on receive-error accounting. The driver maintainer reviewed the
fix, it applies cleanly, and it works independently of its series. The
limits are hardware-specific reach, unknown field frequency, and no
hardware test.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matches the helper contract and
sibling branch. The patched object compiled, and seven focused
before/after cases passed. Testing did not include hardware. |
| Fixes a real user-visible bug | PASS | A declared IRQ can be discarded
for the lifetime of a successful binding, affecting exposed error
counters. |
| Important issue | PASS | Medium-severity driver malfunction. An
initialization-order problem can disable receive-error reporting for the
binding. |
| Small and contained | PASS | Two added lines in one probe function. |
| No new feature or API | PASS | Only existing lookup errors are
propagated. |
| Applies to this tree | PASS | Clean apply and successful local object
build. |

**9.3 Record:** No exception category is needed. This is an ordinary
driver correctness fix.

**9.4 Record:** The verified loss of IRQ handling and the low-risk,
standalone correction justify backporting to v7.3.6.

### Verification

- **Phase 1:** Read the upstream commit body and all trailers with `git
  log` and `git show`. Cross-checked the subject, author, reviews, and
  message link against the [upstream commit](https://kernel.googlesource
  .com/pub/scm/linux/kernel/git/netdev/net-
  next/+/90ab44517ee1f9e5018b6c274b95219cf229e617).
- **Phase 2:** Compared the supplied before/after Git blobs and commit
  numstat. Inspected the signed IRQ field, both resource layouts, the
  existing DMAengine check, and the OF/platform return paths.
- **Phase 3:** Used range-limited blame, historical diffs, path-limited
  file and author logs, parent inspection, and `git merge-base --is-
  ancestor`. Release-tag ancestry established the v5.3 and v5.7 history.
- **Phase 4:** Ran `b4 dig`, `-a`, and `-w`, retrieved all six revision
  threads with `b4 mbox`, and read the review replies. Direct web
  fetches failed and some `b4` requests returned 503. The mailboxes
  recovered the review history. The stable-list search remains
  incomplete.
- **Phase 5:** Semcode was unavailable. `git grep`, `rg`, and source
  inspection traced platform binding, deferred retry, interface open,
  IRQ masking, IRQ registration, and statistics export.
- **Phase 6:** Checked the release tag, Makefile, local source, patch
  applicability, and related history. Built the patched object with
  Kbuild on x86-64 and enabled the OF code for the compile check. `nm`
  confirmed the resulting object references
  `platform_get_irq_optional()`.
- **Phase 7:** Checked driver Kconfig, Makefile, `MAINTAINERS`, and the
  latest 20 path-limited subsystem commits.
- **Phase 8:** Checked the device-tree branch condition, sysfs bind
  permissions, handler counter updates, and statistics reads. A focused
  harness using the original and patched validation blocks passed all
  seven cases after correcting its include path. Cases covered valid
  IRQ, `-ENXIO`, `-EPROBE_DEFER`, `-EINVAL`, and precedence of earlier
  DMA errors.
- **Phase 9:** Compared those results with the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:6). Hardware behavior, field frequency, and affected-user
  count remain unverified.

**YES**

 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 567ac8aed4745..f9b12a7ecb511 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -3035,6 +3035,8 @@ static int axienet_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev, "could not determine irqs\n");
 			return -ENOMEM;
 		}
+		if (lp->eth_irq < 0 && lp->eth_irq != -ENXIO)
+			return lp->eth_irq;
 
 		/* Reset core now that clocks are enabled, prior to accessing MDIO */
 		ret = __axienet_device_reset(lp);
-- 
2.53.0

