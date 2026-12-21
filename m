Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875039;
	b=fZ8/WH2CCKWb+K+9QhroUWEiKmfGkxKbQ9YWBjA2PkPejXGHfBAXyoJCy6Gf+JTewk0p
	 YNELZqyIHEJDxcdQambGRQKu1zLyPHwuvqxnwui+mkzQjZB1HrmsgxwkvJwqIHQFrq9Ff
	 Zhq6d86QdWfsHg/2i2XZ8diorpvXaDf+CBWJfliR6fZ98e0ctadzmKRTh3HaeLxC2l0mi
	 cOr+1sYDoWPNeUOuxFwLDn6tha5S3gywALEBzpreLnsk2N2RiHNTpsqOzKtLaOtfyZQK5
	 te3jvP4XEU1DGkeH3Wya8PhbxYu9ly1zeIFxXG3S4vzHpsTeo2lTnonKxbCBuk8U6wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=i//h8LkvAgpsZAvgLp2hsaZUeZ31NatEO+2drmCxmv8=;
	b=D1aV9uDUiyV9HPiqOyG1msAPAkqrTj+s8HQA3J/yOvDPROsMq2ZPLASLnvIbOD0CLSs8
	 B7DEHL4WSNpI7wmvg2swBWQgh24yCi87+8dEt/EEBi+wGV8o5D9ELtQVNXAXnEnSCSXpd
	 nGtRfoGl1lPefQn8TE25hhjRLrASVX9NhejyKhAdKPCnd/ne3kIywivzY2T3gHNmCEmad
	 8QdgJJbfup66OeLXJDOJB74xO4yhk/v5Xb9JJ9RCnbW3EEMTti6Fy0YFeOEaQsudfz7Hu
	 L5/syAGQRJMcSv2fibRGtlJaJ+6k2G8K2HxZ+qkC86S0JQaLRn5vNjsUD9lkgeSRLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T1ury//Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6803B6087939;
	Mon, 21 Dec 2026 17:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1ury//Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940891F00AEA;
	Mon, 21 Dec 2026 17:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875039;
	bh=i//h8LkvAgpsZAvgLp2hsaZUeZ31NatEO+2drmCxmv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T1ury//Q0Xpc6Kxoa0DHDRiYkP1OFHd0Z6XRMYGzcfnC2F21u3tqvTrdF/kP4FmC/
	 GuHxheq9muwwwxQYRRlxQNmQ9K4ReLzVIJZbZhMj9FN0QlLEsOLtmcltI6UCCBhhgE
	 S8PPmqapUhgmSNwY6/V6q78MM834Xu1x7N2b1yVWqgMWWBodxvIdt0I2DGaOZHqXMu
	 ilHF8PUNeKw1s/ynnMRLjLLn0Drb9MwgMbYMcvVRkm3thT5dksgLZClzYTYxbGUS6t
	 BrujEmpCVeTmHN4pEZ01eilCE8Gd+MCHq54yAgzMzSLSYM6wef9k7Y8e49MPehRuK9
	 MEcug0hjebXbQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ulli.kroll@googlemail.com,
	linus.walleij@linaro.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: ethernet: cortina: Bound RX descriptor processing
Date: Mon, 21 Dec 2026 12:05:21 -0500
Message-ID: <20261221171316.1184659-1006-sashal@kernel.org>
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

From: Linus Walleij <linusw@kernel.org>

[ Upstream commit c5faf1d4df8f5be608267dfa87cc819dde0bef97 ]

NAPI budgets received packets, so gmac_rx() only consumes budget when an
EOF descriptor completes a frame. A malformed descriptor stream without
EOF can consequently make one poll consume the entire snapshotted RX ring,
which may contain up to 32768 descriptors. The error paths can also flood
the kernel log while doing so.

Keep the packet budget EOF-based, but impose a separate descriptor limit
which allows MAX_SKB_FRAGS descriptors for every packet in the budget. If
the limit is reached with descriptors still pending, return the full NAPI
budget to retain ownership and continue in another poll. Ratelimit errors
reported from malformed descriptor paths.

Signed-off-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20260914-b4-gemini-ethernet-fixes-2-v2-2-5ab39a047b90@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c5faf1d4df8f` to the checked-out v7.3.6 tree.** Its Gemini
RX loop can process every pending descriptor in a large ring without
charging any NAPI packet budget when end-of-frame markers are missing.
The patch gives the networking core a chance to service other work
between polls and limits four repetitive diagnostics. It applies without
modification, and the patched driver builds for ARM with
`gemini_defconfig`. The evidence establishes excessive poll work and
logging. A hardware lockup or an unprivileged trigger remains
unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `net: ethernet: cortina:` is the subsystem prefix.
“Bound” is the action. The stated intent is to limit RX descriptor work
per NAPI poll. |
| 1.2 Tags | The commit has three trailers, in order. `Signed-off-by:
Linus Walleij <linusw@kernel.org>`, `Link:` to the v2 submission, and
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. It has no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
trailer. The posted v2 additionally carried `Fixes: 4d5ae32f5e1e` and
`Assisted-by: LLM`. [Commit’s Link
trailer](https://patch.msgid.link/20260914-b4-gemini-ethernet-
fixes-2-v2-2-5ab39a047b90@kernel.org) · [Posted
v2](https://lists.openwall.net/netdev/2026/09/14/430) |
| 1.3 Body | The author describes a mismatch between the unit of work
performed, one descriptor, and the unit charged, one frame ending at
EOF. A missing EOF lets the poll drain its snapshot, with repeated
logging on malformed descriptors. The message gives a maximum ring size
of 32,768 slots. It supplies no affected release, crash trace,
reproducer, or timing measurement. |
| 1.4 Hidden fix | This is an explicit correctness fix. The packet
budget remains meaningful for valid traffic, while a second limit covers
work that can otherwise go uncharged. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/ethernet/cortina/gemini.c`,
with **21 additions and 11 deletions**. The changes touch an include and
three private functions: `gmac_get_queue_page()`, `gmac_rx()`, and
`gmac_napi_poll()`. |
| 2.2 Hunk behavior | The include supplies `net_ratelimit()`. The page
lookup helper rate-limits its missing-page-list error. `gmac_rx()` gains
a reschedule output, computes the descriptor allowance once from the
incoming packet budget, and checks `consumed` on each iteration. It
rate-limits the zero-DMA-address, missing-mapping, and zero-length
messages. At exit it records whether both packet budget and pending
descriptors remain. `gmac_napi_poll()` uses that result to skip the exit
statistic and NAPI completion, keep the RX interrupt masked, and return
the original budget when another poll is needed. |
| 2.3 Mechanism | Every descriptor increments `consumed`. Only EOF
decrements `budget`, including on the drop path. The old `MAX_SKB_FRAGS`
check limits fragments attached to one skb, but dropping that skb still
advances to the next descriptor. The new loop condition bounds the
entire poll. [Local RX loop]( /home/sasha/linux-
cve/drivers/net/ethernet/cortina/gemini.c:1478) |
| 2.4 Quality | The driver saves the partial skb, fragment index, drop
state, and read pointer before returning. Free-queue refill uses the
actual descriptor count. A drained snapshot completes normally when
packet budget remains. A zero budget consumes no RX descriptor and skips
completion. The principal regression-sensitive point is the transition
between NAPI ownership and IRQ re-enable. [Local NAPI
contract](/home/sasha/linux-cve/Documentation/networking/napi.rst:83) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `4d5ae32f5e1e` introduced the snapshot walk and EOF-
dependent budget consumption in the original Gemini driver. The file is
absent at v4.15 and present with that loop at v4.16-rc1, making
**v4.16** the first mainline release affected. |
| 3.2 Introducing commit | The `Fixes` target from the posted patch is
an ancestor of local `HEAD`. Its original loop charged successfully
delivered EOFs. Later, `b856c552f556` made dropped frames count at EOF
too. That fixed accounting for bad *completed* frames while leaving the
missing-EOF case reachable. |
| 3.3 Related history | `a0de06d0da78` corrected the work count,
`baa26841cb9a` moved RX updates before NAPI completion, `6520198c430c`
counted drops once per frame, and `e89e88ad41d9` counted descriptors for
refill. All are local ancestors. |
| 3.4 Author | Linus Walleij is a listed Gemini co-maintainer and
authored the related RX fixes. Jakub Kicinski is a listed networking-
driver maintainer and signed the commit. [Gemini
maintainers](/home/sasha/linux-cve/MAINTAINERS:2876) · [Networking
maintainers](/home/sasha/linux-cve/MAINTAINERS:18896) |
| 3.5 Dependencies | The candidate uses the existing descriptor counter
and the per-port state needed to resume a partial frame. Both exist
locally. Its series companion, `1dd85662fee6`, changes an interrupt-
status acknowledgement in `gmac_irq()`. It is independent of the
descriptor limit and is also present locally. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Revisions and review | The archive contains v1 on September 9 and
v2 on September 14, 2026. Simon Horman reported that v1 failed to apply
in CI and asked for a repost. Walleij’s v2 cover letter identifies the
missing merge-base prerequisites. Patchwork records the same patch hash
for both revisions and maps v2 to `c5faf1d4df8f`. The retrieved
discussion contains no technical NAK of the descriptor limit. [v1 review
exchange](https://patchwork.kernel.org/api/1.3/covers/14148772/comments/
) · [v2 cover letter](https://lists.openwall.net/netdev/2026/09/14/428)
· [v2 commit
match](https://patchwork.kernel.org/api/1.3/patches/14815481/) |
| 4.2 Recipients and tests | The submission went to Hans Ulli Kroll,
Andrew Lunn, David Miller, Eric Dumazet, Jakub Kicinski, Paolo Abeni,
and Michał Mirosław, with `netdev` copied. There was no formal review or
hardware-test trailer. Patchwork recorded successful 32-bit, Clang, and
allmodconfig build checks. It also recorded a missing ARM-list Cc
warning and warnings on aggregate CI runs. [Submission
headers](https://lists.openwall.net/netdev/2026/09/14/430) · [CI
checks](https://patchwork.kernel.org/api/1.3/patches/14815481/checks/) |
| 4.3 Bug report | The commit links to the patch submission. I found no
separate user report, syzbot report, measured poll delay, or affected-
user count for this condition. |
| 4.4 Series | This was patch 2/2. Patch 1 acknowledges an RX FIFO
overrun using the correct status bit. The local source and apply check
establish that the descriptor fix can be taken independently. [Series
cover](https://lists.openwall.net/netdev/2026/09/14/428) |
| 4.5 Stable discussion | The stable-list subject search returned no
matches for this candidate. A broader Cortina/EOF/descriptor query found
the earlier drop-accounting patch. I found no stable-specific
nomination, objection, or reason to exclude this fix. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `gmac_get_queue_page()` looks up a DMA buffer page.
`gmac_rx()` consumes descriptors and assembles frames.
`gmac_napi_poll()` controls completion, refill, and the work count
reported to NAPI. |
| 5.2 Callers | `gmac_napi_poll()` is the sole caller of `gmac_rx()` and
is registered by `gemini_ethernet_port_probe()`. Both `gmac_rx()` and
`gmac_cleanup_rxq()` call the page lookup helper. The latter runs during
interface shutdown and open-error cleanup. [Callback
registration](/home/sasha/linux-
cve/drivers/net/ethernet/cortina/gemini.c:2562) · [Cleanup
caller](/home/sasha/linux-cve/drivers/net/ethernet/cortina/gemini.c:790)
|
| 5.3 Callees | The lookup scans `freeq_pages`. RX reads the hardware
queue pointers, handles skb fragments, calls `napi_gro_frags()` on
delivery, releases pages on drops, and writes back the read pointer. The
poll callback calls `geth_fill_freeq()`, `napi_complete_done()`, and
`gmac_enable_rx_irq()` as appropriate. |
| 5.4 Reachability | Opening the port registers `gmac_irq()` and enables
NAPI and DMA. An RX queue interrupt masks RX interrupts and schedules
NAPI directly or through the coalescing timer. The networking core then
calls the registered poll function. Ordinary reception reaches this
code. I found no evidence that ordinary packets or an unprivileged
application can force the hardware to omit EOF. [RX interrupt
path](/home/sasha/linux-cve/drivers/net/ethernet/cortina/gemini.c:1779)
· [Port open](/home/sasha/linux-
cve/drivers/net/ethernet/cortina/gemini.c:1844) |
| 5.5 Similar patterns | The Cortina directory contains one RX NAPI poll
loop. The nearby cleanup loop also walks a ring snapshot, but its
purpose is to release the queue during teardown. Its separate missing-
page diagnostic is outside the poll path. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The local loop still tests `budget && w != r` and
decrements budget only under `EOF_BIT`. [Loop
condition](/home/sasha/linux-
cve/drivers/net/ethernet/cortina/gemini.c:1478) · [Budget
charge](/home/sasha/linux-
cve/drivers/net/ethernet/cortina/gemini.c:1571) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check --index`
passed. The only `gemini.c` difference between the candidate’s parent
and local `HEAD` is the unrelated overrun-acknowledgement line. I
applied the patch to a temporary copy of local `HEAD` and compiled
`gemini.o` with `ARCH=arm LLVM=1` and `gemini_defconfig`. |
| 6.3 Equivalent fixes | The related local fixes count completed frames
and consumed buffers. Neither places `consumed` in the loop condition or
requests another poll on descriptor exhaustion. The candidate itself is
not an ancestor of `HEAD`. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in system-wide scope. This is the
Ethernet datapath for Cortina/StorLink Gemini hardware, gated by
`CONFIG_GEMINI_ETHERNET`. [Driver Kconfig](/home/sasha/linux-
cve/drivers/net/ethernet/cortina/Kconfig:14) |
| 7.2 Activity | The path-limited 20-commit history shows active RX
maintenance in May and September 2026, including fragment carry-over,
budget accounting, refill, and interrupt handling. The underlying loop
predates that work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users running the Gemini Ethernet driver on an active
port. |
| 8.2 Trigger | The descriptor cap matters when a ring snapshot contains
more descriptor work than the allowance and too few EOFs to exhaust the
packet budget first. The default ring has **512 slots**. With the
registered NAPI weight of 64 and `gemini_defconfig` fragment limit of
17, the cap is **1,088 descriptors**. At those defaults, rate-limiting
is the immediate benefit. The cap matters for larger configured rings,
advertised up to **32,768 slots**, or smaller poll budgets. Trigger
frequency on hardware is unknown. [Ring defaults](/home/sasha/linux-
cve/drivers/net/ethernet/cortina/gemini.c:69) · [Ring
maximum](/home/sasha/linux-
cve/drivers/net/ethernet/cortina/gemini.c:2205) · [NAPI
weight](/home/sasha/linux-cve/include/linux/netdevice.h:2899) |
| 8.3 Severity | **MEDIUM.** A poll can perform a long sequence of
descriptor operations and repeated error prints before the networking
core gets to check its softirq time limit. This can delay other receive
work on that CPU. The snapshot bounds the old walk for valid ring
indices. I found no measured stall, panic, corruption, or security
impact. [Core time-budget check](/home/sasha/linux-
cve/net/core/dev.c:8091) |
| 8.4 Balance | **Moderate benefit, low regression risk.** The patch
bounds a specific source of receive latency and log flooding. It
preserves actual frame and descriptor accounting. The trade-offs are an
additional poll when the cap is reached and suppression of repeated
diagnostics. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the local EOF-only loop,
the size of the configurable ring, the core’s between-poll time check,
the clean application, and successful ARM compilation and callback
tests. The limits on the benefit are the smaller default ring, hardware-
specific scope, and lack of a measured field incident. Hardware
frequency and worst-case latency remain unresolved.

**9.2 Record:** I applied the requested criteria against the checkout’s
[stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The loop and completion
conditions agree with the NAPI contract. The ARM driver built, and seven
isolated callback cases passed. Hardware behavior was not tested. |
| Fixes a real bug | **PASS** | A pending descriptor advances the ring
even when it consumes no packet budget. Several error paths can print
once per descriptor. |
| Important issue | **PASS** | Bounding receive work and repeated
logging addresses a concrete availability and latency issue of medium
severity. |
| Small and contained | **PASS** | One driver, three private functions,
32 changed lines. The standard three-line-context rendering has 104
hunk-body lines. The identical change with two context lines is 97 lines
including headers and also passes the apply check. |
| No new features or APIs | **PASS** | The interface change is private
to `gmac_rx()` and its sole caller. |
| Applies to the local tree | **PASS** | Verified against the index and
by compiling the patched local source without adjustment. |

**9.3 Record:** No exception category is needed. This is a receive-path
correctness fix.

**9.4 Record:** Recommend inclusion in v7.3.6 on the demonstrated work
bound and clean local fit. The decision does not depend on an assumed
crash, exploit, or stable nomination.

### Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, `git describe`, and Makefile
version. Path-limited subject searches located the upstream commit. Read
its full message and compared its trailers with the posted v2. |
| 2 | Compared the supplied preimage and postimage with `git diff-tree`,
`git diff`, and `--numstat`. Read the local RX loop, error branches,
state writeback, and callback. Verified the rate-limiter declarations
and implementations. |
| 3 | Ran line-limited `git blame`, inspected the introducing driver and
later EOF-accounting diff, and checked release-tag file contents. Ran
path-limited file, function, and author histories. Used `git merge-base
--is-ancestor` to verify the named prerequisites and checked maintainer
roles. |
| 4 | `b4 dig -c` and `-w` encountered HTTP 503, including on retry.
`-a` recovered partial revision information. Direct archive fetches also
failed. `lei` retrieved both complete threads, and Patchwork supplied
the revision hashes, comments, commit match, and CI results. Initial
quoted stable searches timed out. The successful subject and mechanism
searches gave the results in 4.5. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source inspection
traced registration, IRQ and timer scheduling, the poll callback, page
lookup, cleanup, and the NAPI core’s repoll path. Searched the Cortina
directory for sibling poll loops. |
| 6 | Compared the candidate parent’s file with `HEAD`, searched related
local fixes, and ran both apply checks. Two preliminary scratch builds
lacked unrelated kernel build inputs. After including them, the target
produced a 32-bit ARM EABI5 `gemini.o` with `CONFIG_GEMINI_ETHERNET=y`.
The checkout’s driver file remained unchanged. |
| 7 | Read the driver Kconfig, Makefile, `MAINTAINERS`, and last 20
directory commits to verify hardware scope and maintenance activity. |
| 8 | Checked the ring allocation, default order, ethtool maximum, NAPI
registration weight, fragment configuration, and core time-limit check.
These establish the work bounds. Field frequency, elapsed latency, and
unprivileged control of EOF are **unverified**. |
| 9 | Read the local stable rules and counted both diff renderings.
Tested the actual patched `gmac_napi_poll()` body with mocked RX results
and core helpers. All seven cases passed, covering zero budget, empty
ring, under-budget completion, declined completion, full packet budget,
and descriptor exhaustion with zero or some completed frames. These are
callback tests. On-device DMA and IRQ behavior remain **unverified**. |

**YES**

 drivers/net/ethernet/cortina/gemini.c | 32 ++++++++++++++++++---------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 2dd2fa801829c..2fe7fd0202d26 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -16,6 +16,7 @@
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/module.h>
+#include <linux/net.h>
 #include <linux/platform_device.h>
 #include <linux/spinlock.h>
 #include <linux/slab.h>
@@ -736,7 +737,8 @@ gmac_get_queue_page(struct gemini_ethernet *geth,
 	mapping = addr & PAGE_MASK;
 
 	if (!geth->freeq_pages) {
-		dev_err(geth->dev, "try to get page with no page list\n");
+		dev_err_ratelimited(geth->dev,
+				    "try to get page with no page list\n");
 		return NULL;
 	}
 
@@ -1441,7 +1443,7 @@ static struct sk_buff *gmac_skb_if_good_frame(struct gemini_ethernet_port *port,
 }
 
 static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
-			    unsigned int *freeq_consumed)
+			    unsigned int *freeq_consumed, bool *reschedule)
 {
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
 	unsigned short m = (1 << port->rxq_order) - 1;
@@ -1449,6 +1451,8 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 	void __iomem *ptr_reg = port->rxq_rwptr;
 	unsigned int frag_nr = port->rx_frag_nr;
 	struct sk_buff *skb = port->rx_skb;
+	/* Bound malformed chains while allowing maximum fragments per frame. */
+	unsigned int desc_limit = budget * MAX_SKB_FRAGS;
 	unsigned int consumed = 0;
 	unsigned int frame_len, frag_len;
 	struct gmac_rxdesc *rx = NULL;
@@ -1475,7 +1479,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 	r = rw.bits.rptr;
 	w = rw.bits.wptr;
 
-	while (budget && w != r) {
+	while (budget && consumed < desc_limit && w != r) {
 		page = NULL;
 		rx = port->rxq_ring + r;
 		word0 = rx->word0;
@@ -1502,15 +1506,18 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 		}
 
 		if (!mapping) {
-			netdev_err(netdev,
-				   "rxq[%u]: HW BUG: zero DMA desc\n", r);
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "rxq[%u]: HW BUG: zero DMA desc\n",
+					   r);
 			goto err_drop;
 		}
 
 		/* Freeq pointers are one page off */
 		gpage = gmac_get_queue_page(geth, port, mapping + PAGE_SIZE);
 		if (!gpage) {
-			dev_err(geth->dev, "could not find mapping\n");
+			dev_err_ratelimited(geth->dev,
+					    "could not find mapping\n");
 			goto err_drop;
 		}
 		page = gpage->page;
@@ -1535,7 +1542,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 		if (frag_nr == MAX_SKB_FRAGS)
 			goto err_drop;
 
-		if (frag_len == 0)
+		if (frag_len == 0 && net_ratelimit())
 			netdev_err(netdev, "Received fragment with len = 0\n");
 
 		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
@@ -1579,6 +1586,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 	port->rx_frag_nr = frag_nr;
 	port->rx_dropping = dropping;
 	*freeq_consumed = consumed;
+	*reschedule = budget && w != r;
 	writew(r, ptr_reg);
 	return received;
 }
@@ -1590,12 +1598,13 @@ static int gmac_napi_poll(struct napi_struct *napi, int budget)
 	unsigned int freeq_threshold;
 	unsigned int freeq_consumed;
 	unsigned int received;
+	bool reschedule;
 
 	freeq_threshold = 1 << (geth->freeq_order - 1);
 	u64_stats_update_begin(&port->rx_stats_syncp);
 
-	received = gmac_rx(napi->dev, budget, &freeq_consumed);
-	if (received < budget)
+	received = gmac_rx(napi->dev, budget, &freeq_consumed, &reschedule);
+	if (!reschedule && received < budget)
 		++port->rx_napi_exits;
 
 	u64_stats_update_end(&port->rx_stats_syncp);
@@ -1606,10 +1615,11 @@ static int gmac_napi_poll(struct napi_struct *napi, int budget)
 		geth_fill_freeq(geth, true);
 	}
 
-	if (received < budget && napi_complete_done(napi, received))
+	if (!reschedule && received < budget &&
+	    napi_complete_done(napi, received))
 		gmac_enable_rx_irq(napi->dev, 1);
 
-	return received;
+	return reschedule ? budget : received;
 }
 
 static void gmac_dump_dma_state(struct net_device *netdev)
-- 
2.53.0

