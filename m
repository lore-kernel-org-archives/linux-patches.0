Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875332;
	b=Q/wMc5ONaOTzqkapZaCB+i7/HTIhNj0AjfGUX0Nfwaaom631wqkwdrD8lfE6mcNWh42d
	 mvBNEFdO4RykVENS101XFdWKwAztffoWNkAYoPmaf8zJzMc2djTdC06rPa3GJrM516EHP
	 Fup6fgZnXdMzVANJJ1h3P7byTmIvJEPJ6O3+jLkT6hQRNTaXCyQFDsPFSveHii/1hEmXj
	 QG7s/L7+6642jHYn5teyEqCVo4chD96mSnc5HPL7lXvvKiY5a3+ckZk4Baaf+PWGgccPQ
	 X8uSzSxSwcemfGk8yWsPOuiRYWw5AcIEejQSR6EJeN9eBLt8izIlmsI2CVzA+os5gkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dVZSFI+wrOlDEEZTIU1EZZZgrwREN+GyOm46/5zWQTw=;
	b=JJBLjBISXzL534R/TRvs/eZFdlo6f3ExYMtBucR9KDRk/rEgj92i7vnoaYK1KfF75CS2
	 aQvAJPEMcYB+gEYAWzUbVWUzyvTxVTJYCJL6BE1JcWQ5cZQymnUu01gdpofcv/tEY0PML
	 rsFXli/HGAkirpgTubKYsU8RUeRfNpZdshBXBqhqtrHsvYCszcTMHOdu8divp1Td+HqoK
	 DOpiUeZAn0uhf4Uwx7c7bP8ljFYeQYO5+wJ/YPCZdywZK8yedR0dJ7/JsRSKBmNr+cM5n
	 M1ig8ZRvGy9agBrnAGHDZFlETUo3CPZw9EDjHsT6cKXgo9Sfkx+/+qDSUvXIAe0+Blg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dU7IOX26;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677126074FA3;
	Mon, 21 Dec 2026 17:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dU7IOX26
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4091F000DB;
	Mon, 21 Dec 2026 17:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875331;
	bh=dVZSFI+wrOlDEEZTIU1EZZZgrwREN+GyOm46/5zWQTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dU7IOX26FIZtzq9eYckBmr3Q0B16e+KnTvluKN9wAkxiJnOYLSRRQMafnFEC7f8vp
	 ZZs+lDqUmDEtaXKAUJgzQ93D9CpGn2t23DdmKGLhSn34INnQXQgEhh2tuptDCYu1Ny
	 +x5TTRinfxkRIFH/vhLMHlMMFguvkCoYT4AiErzDhm23T55l0R8A9xBfNnON5icMFv
	 4Yj/vAKiXJfClMcgPFSIvli7BTHdBXzqfyTnDn6wYYthITLLQV9aECmBzaxI/DK0vn
	 4vpaM3ZWECGCyLto3an+mAA8lxkFgsKeMqRz/h/tY6eccDpWQ3PLi4pNXBN2wAJlMA
	 sYObyzpNQUiGQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sagi Maimon <maimon.sagi@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] net: axienet: do not report TX completions as NAPI work
Date: Mon, 21 Dec 2026 12:07:56 -0500
Message-ID: <20261221171316.1184659-1161-sashal@kernel.org>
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

From: Sagi Maimon <maimon.sagi@gmail.com>

[ Upstream commit f9d58127380a5370b207279a215ff1d8ce37a018 ]

axienet_tx_poll() reclaims every completed TX descriptor in one pass:
it passes lp->tx_bd_num to axienet_free_tx_chain() as the descriptor
limit, and @budget is only used as the napi_consume_skb() bulk-free
hint.  It then returns the number of packets reclaimed, which is bounded
by the ring size rather than by the budget, so the poll can report more
work than it was given.  This was seen after TX completion interrupts
had not been taken for a while and a full ring was reclaimed at once:

  eth0: NAPI poll function axienet_tx_poll+0x0/0x180 [xilinx_emac]
        returned 96, exceeding its budget of 64.

netpoll is affected as well.  poll_one_napi() polls with a budget of 0
to reclaim the TX path only, and warns once if any work is reported.

TX completions are not budgeted work: Documentation/networking/napi.rst
lets a poll process any number of them.  Do as bcmgenet does since
commit a58cdf56b6eb ("net: bcmgenet: complete Tx NAPI after one reclaim
pass"): reclaim the ring, complete NAPI with no work done, re-enable the
TX completion interrupt and return 0.  Re-enabling the interrupt raises
it straight away if more completions are already pending, so none is
left behind.  This also drops the extra poll that used to follow a full
budget's worth of completions, which only found an empty ring.

netpoll polls with a budget of 0 and must not complete NAPI, so skip
the completion then; napi_complete_done() refuses it in that case
anyway.

Signed-off-by: Sagi Maimon <maimon.sagi@gmail.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261004065930.1004953-1-maimon.sagi@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f9d58127380a` to the checked-out Linux v7.3.6 tree.** Its
AXI Ethernet driver can reclaim 96 transmitted packets and report all 96
against a NAPI budget of 64. A user observed that exact error on
hardware. The same callback can also trigger netpoll’s warning by
reporting positive work against a zero budget. The patch applies
cleanly, preserves TX packet and byte accounting, and corrects both
return paths. The final revision was build-tested and passed isolated
control-flow tests here. Hardware validation of that revision remains
open.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `net: axienet`. Action `do not report`. The
change stops the TX-only callback from charging reclaimed packets
against the NAPI work budget. |
| 1.2 Tags | The committed message contains `Signed-off-by: Sagi Maimon
<maimon.sagi@gmail.com>`, `Reviewed-by: Daniel Machon
<daniel.machon@microchip.com>`, the submission `Link`, and `Signed-off-
by: Jakub Kicinski <kuba@kernel.org>`. It has no `Fixes`, `Reported-by`,
`Tested-by`, `Acked-by`, or stable `Cc` trailer. The mailed v5
separately identifies the introducing commit. [Original submission](http
s://patch.msgid.link/20261004065930.1004953-1-maimon.sagi@gmail.com) |
| 1.3 Body | The author reports 96 completions against a budget of 64
after TX interrupts went unserviced for a while. The reclaim limit is
the ring size, while the callback returns the number of completed
packets. The body also identifies the zero-budget netpoll warning and
cites the bcmgenet precedent. It specifies no affected release. |
| 1.4 Hidden fix | This is an explicit correctness fix. The networking
core checks the returned value and uses it in scheduling decisions. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/ethernet/xilinx/xilinx_axienet_main.c`, with 9 insertions
and 4 deletions. Only `axienet_tx_poll()` and its kernel-doc change.
[Local callback](</home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:1035>) |
| 2.2 Hunk behavior | The first hunk corrects the budget and return
documentation. The second changes the completion condition from `packets
< budget` to a nonzero budget and passes zero work to
`napi_complete_done()`. A successful completion rearms TX interrupts
through the existing locked register write. The third hunk returns zero
on every path. |
| 2.3 Mechanism | This is a work-accounting bug. The helper walks
completed descriptors up to `lp->tx_bd_num`, stopping at the first
incomplete descriptor. It counts completed SKBs and passes `budget` to
`napi_consume_skb()`. The resulting packet count is valid for queue and
interface statistics. Returning it as NAPI work is what causes the
error. [Reclaim loop](</home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:832>) |
| 2.4 Quality | The fix is surgical. Descriptor reclamation, queue
wakeup, statistics, and locking retain their existing behavior. The
material timing change is that a large reclaim can rearm interrupts on
the first pass. AMD documents latched, write-one-to-clear interrupt
status and the corresponding enable and coalescing conditions, which
supports the driver’s rearm logic. [AMD AXI DMA status
register](https://docs.amd.com/r/en-US/pg021_axi_dma/MM2S_DMASR-
MM2S-DMA-Status-Register-Offset-04h) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `9e2bc267e780` introduced TX NAPI in v5.19. At that point
the helper was limited to `budget`. `5a6caa2cfabb` changed the limit to
the ring size and counted actual packets, creating the over-budget
return. It first appears in mainline v6.12. Both commits are ancestors
of local `HEAD`. |
| 3.2 Introducing commit | The committed candidate has no `Fixes`
trailer to follow. Mailed v5 names `5a6caa2cfabb` (“net: xilinx:
axienet: Fix packet counting”). Its diff independently confirms the
change that introduced this defect. Subsequent BQL and teardown fixes
leave the poll return intact. |
| 3.3 File history | Recent local changes include `d1978d03e8678` for
multi-descriptor BQL accounting and `c0266be66c208` for outstanding TX
buffers at teardown. Neither corrects the NAPI return. The candidate is
a standalone patch. |
| 3.4 Author | Sagi Maimon also authored the local AXI Ethernet TX and
RX teardown fixes `c0266be66c208` and `ea3570709ff0f`. The driver
maintainer listed in this checkout is Radhey Shyam Pandey.
[MAINTAINERS](</home/sasha/linux-cve/MAINTAINERS:29879>) |
| 3.5 Prerequisites | The cited bcmgenet commit `a58cdf56b6eb`
demonstrates the same completion pattern in another driver. AXI Ethernet
uses no symbol or code from it. All interfaces required by the candidate
exist locally. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched v5 by patch ID. Its
revision search listed v5, and the links in that submission led to all
four earlier threads. V1 limited reclaim, v2 restored zero-budget
reclaim, v3 corrected the zero-budget return, and v4 capped the return
while draining the ring. Paolo Abeni supported full reclaim. Jakub
Kicinski then requested completing with zero work, which v5 implements.
I found no later revision or outstanding objection in the retrieved
threads. [V3 discussion](https://lore.kernel.org/netdev/a3275288-1eae-
463e-ba9f-dbb2d715d1b4@redhat.com/) · [Jakub’s v4 review](https://lore.k
ernel.org/netdev/20261001183814.4e9e88e6@kernel.org/) |
| 4.2 Review | Original recipients included the driver maintainer,
networking maintainers, Robert Hancock, Sean Anderson, `netdev`, `linux-
arm-kernel`, and LKML. Daniel Machon reviewed v5. Suraj Gupta’s review
applied to v4 and was dropped when the implementation changed. [V5 revie
w](https://lore.kernel.org/netdev/20261007190120.ne5xjp5rhvsbezjv@DEN-
DL-M70577/) |
| 4.3 Report and testing | The author identified the ADVA TimeCard X2
with built-in AXI DMA as the device that produced the 96/64 error.
Earlier code passed traffic on hardware, but that test did not exercise
the over-budget or netpoll cases. The author explicitly confirmed v5 was
build-tested only. One hardware report was identifiable. [Author’s
testing clarification](https://lore.kernel.org/netdev/CAMuE1bFcB73iDAogQ
QKrSmj9vUvfcV9x-HahvQDXiMxq_d_4rw@mail.gmail.com/) |
| 4.4 Series | V1–v5 are revisions of one patch. No companion patch is
required. |
| 4.5 Stable discussion | Searches by subject, warning text, and stable-
list recipient found no separate nomination, objection, or reason to
withhold the change. Direct archive pages were inaccessible through the
web fetcher. The review evidence above comes from the retrieved mailing-
list messages. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `axienet_tx_poll()` is the sole modified function. |
| 5.2 Callers | Probe registers it as `napi_tx` on the direct AXI DMA
path. The TX IRQ handler masks completion interrupts and schedules this
NAPI instance. The normal NAPI core invokes its poll callback, and
netpoll can invoke it separately with zero budget. The DMAengine
transmit path uses `axienet_dma_tx_cb()`. [IRQ
handler](</home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:1397>) · [NAPI
registration](</home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3077>) |
| 5.3 Callees | `axienet_free_tx_chain()` unmaps completed descriptors
and consumes SKBs. `netdev_completed_queue()` and the TX statistics
receive the actual packet and byte counts. `napi_complete_done()`
controls permission to rearm interrupts. Under netpoll, the core sets
`NAPI_STATE_NPSVC`, which makes completion refuse ownership release. The
explicit budget guard also follows the documented zero-budget rule.
[NAPI completion](</home/sasha/linux-cve/net/core/dev.c:6896>) · [NAPI
contract](</home/sasha/linux-cve/Documentation/networking/napi.rst:67>)
|
| 5.4 Reachability | Ordinary socket traffic routed through this
interface reaches the driver’s transmit operation. DMA completion
schedules TX NAPI. Separately, `netpoll_poll_dev()` → `poll_napi()` →
`poll_one_napi()` invokes the callback with zero and executes
`WARN_ONCE` on any positive return. [Driver
transmit](</home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:1098>) ·
[Netpoll](</home/sasha/linux-cve/net/core/netpoll.c:136>) |
| 5.5 Similar code | The sibling `axienet_rx_poll()` bounds its receive
loop by `budget` and legitimately reports received packets. The separate
bcmgenet TX fix uses the candidate’s zero-work completion pattern. [AXI
Ethernet RX poll](</home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:1268>) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The local callback passes the ring size to reclaim,
completes only when `packets < budget`, and returns `packets`. The
defect is present. |
| 6.2 Application | `git apply --check --verbose` accepted all three
hunks with a 49-line offset. No edits were needed. I also applied the
patch to a temporary copy of the tracked driver and compiled the changed
object. |
| 6.3 Equivalent fix | The local source and path-limited history confirm
that no equivalent fix supersedes the candidate. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by affected population. The change is
confined to one hardware driver’s direct-DMA TX path. |
| 7.2 Activity | The last 20 commits under
`drivers/net/ethernet/xilinx/` show active maintenance, including
descriptor accounting, DMA shutdown, and buffer release. The incorrect
return survives those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_XILINX_AXI_EMAC` with direct
AXI DMA are affected. The zero-budget warning additionally requires
netpoll to service that interface. |
| 8.2 Trigger | The local default ring has 128 descriptors and the
registered NAPI weight is 64. More than 64 completed packets can
therefore produce the reported error. Exactly 64 can request an
unnecessary repoll. Under netpoll, a single reclaimed packet suffices
for the warning. Unprivileged traffic can exercise the normal transmit
path. The frequency of the required completion backlog is unmeasured. |
| 8.3 Severity | **MEDIUM.** The normal path emits a one-time error,
deducts the inflated count from the shared softirq budget, and
ordinarily repolls after a full-budget return. Netpoll has a separate
`WARN_ONCE`. The hardware report establishes the accounting failure. It
records no crash, hang, or data loss. [Core poll
check](</home/sasha/linux-cve/net/core/dev.c:7857>) · [Softirq budget
deduction](</home/sasha/linux-cve/net/core/dev.c:8091>) |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The patch
corrects a field-observed failure and the netpoll warning with two
executable-line replacements. The remaining uncertainty is interrupt
timing on hardware with the final revision. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For backporting:** field report, both core checks
present locally, verified introducing commit, maintainer guidance,
independent review, clean application, object compilation, and passing
control-flow tests. **Against:** limited hardware population and no
final-revision board test. **Unresolved:** field frequency and on-device
interrupt timing after rearm. |
| 9.2 Stable rules | **1. PASS** — the NAPI contract, code inspection,
build, and isolated tests support correctness. **2. PASS** — a user
observed the precise error. **3. PASS** — incorrect shared-budget
accounting and a reachable kernel warning are meaningful stability
issues of medium severity. **4. PASS** — one function, +9/−4 including
comments. **5. PASS** — no feature or API addition. **6. PASS** — the
exact patch applies and the changed object compiles against v7.3.6.
[Local stable rules](</home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6>) |
| 9.3 Exceptions | None needed. This qualifies as a driver correctness
fix. |
| 9.4 Decision | The observed failure, local applicability, and narrow
change justify the backport despite the hardware-testing gap. |

### Verification

- **Phase 1.** Checked the repository root, `git describe HEAD`, `HEAD`
  SHA, and Makefile version. Located the candidate by path-limited
  subject search and read its full Git message. The matching project
  directory had no memory index.
- **Phase 2.** Compared `git show --numstat`, normal-context and zero-
  context diffs, and the before/after callback. Confirmed the single
  file, +9/−4 count, and two executable replacements.
- **Phase 3.** Blamed the poll and reclaim functions, read both
  introducing diffs, checked release boundaries and local ancestry with
  `git merge-base --is-ancestor`, and inspected path-limited file,
  author, and related-fix history. Read the bcmgenet diff and local
  maintainer entries.
- **Phase 4.** Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately
  after the installed version rejected combined modes. Read the five
  revision threads and searched the archive for the warning and stable
  discussion. Direct web requests failed, including HTTP 403 responses.
  The b4 archive search retrieved the review threads and returned no
  stable-list matches.
- **Phase 5.** Used source searches and function bodies because semcode
  was unavailable. Traced socket transmit, IRQ scheduling, ordinary and
  threaded NAPI dispatch, netpoll dispatch, SKB consumption, queue
  accounting, and interrupt rearm. Compared the RX and DMAengine paths.
- **Phase 6.** Ran the clean-apply check, applied the exact diff to a
  temporary copy, and compiled `xilinx_axienet_main.o`. The first x86
  build optimized away the callback. Rebuilding with static functions
  retained and checking with `nm` verified that the object included both
  `axienet_tx_poll` and `axienet_free_tx_chain`. The tracked driver
  stayed unchanged.
- **Phase 7.** Checked the driver Kconfig, Makefile, `MAINTAINERS`, and
  the last 20 path-limited subsystem commits.
- **Phase 8.** Verified the default ring size, NAPI weight, core error
  and repoll branches, shared-budget deduction, netpoll warning, and DMA
  interrupt register semantics. An isolated C harness ran the actual
  reclaim and poll function bodies with mocked kernel and hardware
  operations. All **28 cases per version** matched their expected
  behavior across budgets 0 and 64, seven completion counts including 64
  and 96, and both completion-permission outcomes. The patched callback
  returned zero throughout, retained packet and byte accounting, and
  rearmed only when permitted.
- **Phase 9.** Compared the findings with the checkout’s stable rules.
  **Unverified:** runtime behavior of v5 on an AXI Ethernet board,
  including physical interrupt reassertion, and the frequency of the
  failure in deployed systems.

**YES**

 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 612d34350f442..0d290fcbe0f43 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -1035,9 +1035,9 @@ axienet_start_xmit_dmaengine(struct sk_buff *skb, struct net_device *ndev)
  * axienet_tx_poll - Invoked once a transmit is completed by the
  * Axi DMA Tx channel.
  * @napi:	Pointer to NAPI structure.
- * @budget:	Max number of TX packets to process.
+ * @budget:	NAPI budget, or 0 when polled by netpoll.
  *
- * Return: Number of TX packets processed.
+ * Return: Always 0.  TX completions are not counted against the budget.
  *
  * This function is invoked from the NAPI processing to notify the completion
  * of transmit operation. It clears fields in the corresponding Tx BDs and
@@ -1069,7 +1069,12 @@ static int axienet_tx_poll(struct napi_struct *napi, int budget)
 			netif_wake_queue(ndev);
 	}
 
-	if (packets < budget && napi_complete_done(napi, packets)) {
+	/* The whole ring was reclaimed above, so there is nothing left to
+	 * poll for: complete with no work done, as TX completions do not
+	 * count against the budget.  netpoll polls with a budget of 0 and
+	 * must not complete NAPI.
+	 */
+	if (budget && napi_complete_done(napi, 0)) {
 		/* Re-enable TX completion interrupts. This should
 		 * cause an immediate interrupt if any TX packets are
 		 * already pending.
@@ -1078,7 +1083,7 @@ static int axienet_tx_poll(struct napi_struct *napi, int budget)
 		axienet_dma_out32(lp, XAXIDMA_TX_CR_OFFSET, lp->tx_dma_cr);
 		spin_unlock_irq(&lp->tx_cr_lock);
 	}
-	return packets;
+	return 0;
 }
 
 /**
-- 
2.53.0

