Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873751;
	b=NM4Jwc5Ymov6oBXYCve3VIdqE0U3cpSNahZis92sDBULDECdbPsZS7qeiO9+gXnPS8hp
	 GrK4WU2V6x+oXgVBOC6nFan3zwweJjSOfUZKPzGE+2D0lfdphirye4NNbcyWhCp2B91hi
	 oORh9MxEHoIxCFUHQKsXWSiAbyMK0P7i7ZRFZQtQiQBVxHjAj+H0ga5vPDqfoC901Ot62
	 9goAy6O5nG5QPtugpBNzFMZJqU6JBOYXDy+GQlgk+vvjpoxNpKmJiaRRHOTiI07OYbO+J
	 cVpAtt5f6wvkCNwdwaJ2FMTn7O/YLJViORoKPTvC/DLRXK0qloPOHavVYNCyRNWPOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KnEpW9gxCWwDkMdQMln59q/eX5SE07SECbUKvzLVBng=;
	b=Hls40U1igb5BsVBRTplHVxPjVKlekRY91dEljQbnt/dZdMSkKf+nfS2uQlUS3kwfDjyg
	 Ce4qbJDympvGf0M3jhCS1IpmjObQ5n3y/aZQri7wiEfn0zQ3DfUF7ctduoO6N+TBeRKuq
	 RqQ8XdpdpMgVEPWksXOvrWbPuYwCZgMWl+uUdulvpA4zugWZTWrEeJmnkoYZbmcTjC2N4
	 YfkL1D2X9gNDIV7oQNYn9F68Zlc+LTbsmGveOecwuI99/3umT1DL0LJC55M0IyevXcIOT
	 6k+u8qYQKLHd6iv5SLEDPpc/4nje428mh/yoUNOVrzk9uXCnGR+jmoHdC7UfEzgC+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7q4oH73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE05606B85D;
	Mon, 21 Dec 2026 17:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7q4oH73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0966C1F000D9;
	Mon, 21 Dec 2026 17:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873751;
	bh=KnEpW9gxCWwDkMdQMln59q/eX5SE07SECbUKvzLVBng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R7q4oH73Mu5Csk8NyDvQX7bhvo1Nd+jLDUWwramWYPWPheA9fz4xkP+sQsZ+gdjkY
	 31aMtsAdqMIbr3kko9aPuqaGbD+U9hZrMajauAHFgouwvZMeXxqWH6q5fllhsFb+zc
	 HrKRXhScrCWGxjnqXzn11CWQ5wkde+IhvSlxHqLapFCDSlRnjTft0DeioOj4U9XEO3
	 LuRm5RNxU9tOfs+zb/P/+6hwnQejDBVNKYFl9/IiC//uNwpJNVECMHb9LvBDtqRCHy
	 0cdG4WLmBR5UNxJ/HuCeD0gSqtuU2EuFn3UmApznqAQGXffDuVXowsG36MQpwXInqY
	 G0Xco8aoWZpaQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] net: airoha: grow the small RX rings
Date: Mon, 21 Dec 2026 11:53:37 -0500
Message-ID: <20261221171316.1184659-302-sashal@kernel.org>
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

From: Vitaliy Sochnev <sochnev.v.74@gmail.com>

[ Upstream commit e84b89f17a12a7cfc526eb1c18ac02e8777e18c9 ]

Raise the RX_DSCP_NUM() fallback from 16 to 32, the vendor SDK default,
and give ring 4 the 128 descriptors already used for rings 2/11/15.

Ring 4 is the shared "force to CPU" ring that airoha_fe_vip_setup()
routes BOOTP, PPPoE Discovery, PPP LCP/IPCP/CHAP/PAP/IPv6CP, ISAKMP,
DHCPv6, SIP and LLDP onto, so it sees the same bursty non-hashed traffic
as the rings already on 128 while sitting on the smallest allowance.
Both CDMs forward to it: REG_CDM_FWD_CFG(1) and (2) each set
CDM_VIP_QSEL_MASK to 4.

The NO_CPU_DSCP fix does not cover this. With it in place, at 16
descriptors the ring still dies during PPPoE negotiation on a Nokia
XG-040G-MF: over 6455 devmem samples in 60 s, REG_RX_DMA_IDX advanced
0x2c -> 0x52 while REG_RX_CPU_IDX stayed at 15, descriptor 15 had DONE
set on a 60-byte frame, descriptors 0-14 were empty, and q->tail was 0.
Hw had completed a descriptor the strictly sequential consumer in
airoha_qdma_rx_process() cannot reach, and negotiation never completes.
At 16 DHCP still works while PPPoE does not: a dial-up bursts Discovery,
LCP, IPCP and CHAP where DHCP sends one packet every ~150 s. With this
series, 508 forced reconnects over 20 h saw no recurrence.

RX_DONE_INT_MASK covers all 32 rings on both QDMA instances, so this
costs 544 more descriptors per instance, 1088 in total: 2.1 MiB of RX
buffers at PAGE_SIZE/2 each, plus 34 KiB of coherent descriptor memory.

Ring 4 and the VIP classification feeding it are shared driver-wide, with
no DT or hardware property distinguishing one variant's ring 4 from
another's, so this is not scoped to a particular SoC.

Acked-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Vitaliy Sochnev <sochnev.v.74@gmail.com>
Link: https://patch.msgid.link/978fe95e4c5ddb05ceb7d8c4d00ea2d2203b79d0.1788286284.git.sochnev.v.74@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The 16-descriptor RX rings in this 7.3.6 airoha driver are the bug. QDMA
writes past a 16-deep ring, PPPoE on the shared CPU ring never
completes, and the same sizing change already used for the other burst
rings fixes both.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1**
Record: [net: airoha] [grow] [raise the small QDMA RX rings to the
vendor sizes: fallback 16→32, ring 4→128].

**Step 1.2**
Record: The applied message has Acked-by: Lorenzo Bianconi
\<lorenzo@kernel.org\> (driver author), Signed-off-by: Vitaliy Sochnev,
Link: msgid `978fe95e4c5ddb05ceb7d8c4d00ea2d2203b79d0.1788286284.git.soc
hnev.v.74@gmail.com`, Signed-off-by: Jakub Kicinski. No Reported-by,
Tested-by, Cc: stable, or Fixes: line in the stored commit. The v3 email
did carry `Fixes: 23020f049327 ("net: airoha: Introduce ethernet support
for EN7581 SoC")`. That tag was dropped before the object that is in
this repo. Subject on the list was `[PATCH net v3 2/2]`.

**Step 1.3**
Record: Ring 4 is the shared force-to-CPU ring. `airoha_fe_vip_setup()`
steers PPPoE Discovery, LCP/IPCP/CHAP/PAP/IPv6CP, BOOTP, ISAKMP, DHCPv6
and LLDP onto it, and both CDMs set `CDM_VIP_QSEL` to 4. At 16
descriptors the sequential consumer in `airoha_qdma_rx_process()`
stalls: on a Nokia XG-040G-MF, `REG_RX_DMA_IDX` moved `0x2c→0x52` while
`REG_RX_CPU_IDX` stayed at 15, descriptor 15 was DONE on a 60-byte
frame, descriptors 0–14 were empty, and `q->tail` was 0. PPPoE
negotiation never finishes. DHCP still works because it is one packet
about every 150 s. Author reports 508 forced reconnects over 20 h with
no recurrence after the size change. Cost stated as 544 extra
descriptors per QDMA, 1088 total, about 2.1 MiB of RX buffers plus 34
KiB of descriptors. Not scoped to one SoC.

**Step 1.4**
Record: This is a bug fix worded as a size change. “Grow” is the fix for
a ring the hardware overruns. The later list mail makes the failure mode
memory corruption, not only a stalled dial-up.

## PHASE 2: DIFF ANALYSIS

**Step 2.1**
Record: One file, `drivers/net/ethernet/airoha/airoha_eth.h`.
`RX_DSCP_NUM()` gains a ring-4 arm of 128 and the fallback changes from
16 to 32. Net +2/−1. Single-macro surgical change. Only caller of the
macro is `airoha_qdma_init_rx()`.

**Step 2.2**
Record: Before, rings 2/11/15 have 128 descriptors, ring 0 has 1024, and
every other ring including ring 4 has 16. After, ring 4 matches 2/11/15
at 128, and the remaining rings have 32. The new depth is what
`airoha_qdma_init_rx_queue()` programs into `REG_RX_RING_SIZE` and
allocates. Normal RX init path, both QDMA instances, both SoCs.

**Step 2.3**
Record: [hardware overrun / logic correctness]. A 16-deep ring is below
what this QDMA actually honors. Hardware completes descriptors the
driver did not post, including past the end of the 16×32-byte descriptor
block. The consumer walks `q->tail` and stops at the first descriptor
without `QDMA_DESC_DONE_MASK`, so a hole leaves the ring dead. Raising
the floor to 32 (vendor SDK default, which Lorenzo requested) and giving
ring 4 the 128 already used for the other burst rings keeps DMA inside
the allocation and gives the VIP ring the same depth as its siblings.

**Step 2.4**
Record: The change is obviously bounded. Sizes 32, 128 and 1024 are
already programmed on other rings. `RX_RING_SIZE_MASK` is `GENMASK(15,
0)`. The interrupt threshold `clamp(ndesc >> 3, 1, 32)` stays in range
(4 for 32, 16 for 128). `page_pool` `pool_size` is 256, which covers
128. Extra memory is real (~2.1 MiB) and can fail probe with `-ENOMEM`
only if that allocation fails. Ring 0 already allocates 1024 buffers per
instance, so this is incremental. No API, no locking, no new behavior
beyond ring depth.

## PHASE 3: GIT HISTORY

**Step 3.1**
Record: `git blame` on the macro is `b38f4ff0ceacd` (Lorenzo Bianconi,
2025-02-28), a move into the header. The 16-descriptor fallback was
introduced with the driver in `23020f049327` (2024-07-14), then at
`drivers/net/ethernet/mediatek/airoha_eth.c`. That commit is an ancestor
of HEAD.

**Step 3.2**
Record: The mailing-list Fixes target `23020f049327` is in this tree
(`merge-base --is-ancestor` exit 0). Its `RX_DSCP_NUM()` is the same
expression this tree still has. No intermediate commit changes those
depths. `e84b89f17a12` (“grow the small RX rings”) is not an ancestor of
HEAD.

**Step 3.3**
Record: Recent airoha history in this tree is unrelated QoS, MIB, NPU
and DMA fixes. Nothing else resizes these rings. On the list this was v3
2/2. v1 was four patches, v2 was three. v3 dropped the stall-recovery
patch because Lorenzo asked for it to be dropped once a larger ring
stopped the stall. The sibling interrupt patch was later withdrawn by
the author (see Phase 4). This macro change stands alone.

**Step 3.4**
Record: Vitaliy Sochnev is an external reporter, not the maintainer.
Lorenzo Bianconi wrote the driver and acked the v2 of this exact diff,
including the 16→32 change he had requested. Jakub Kicinski applied it.

**Step 3.5**
Record: No new helper, type, or field. `RX_DSCP_NUM()` is consumed only
as the `ndesc` argument of `airoha_qdma_init_rx_queue()`. The two RX-
path commits the author later named as the tested base are already in
this tree: `269389ba5398` (set `REG_RX_CPU_IDX` once in
`airoha_qdma_fill_rx_queue()`) and `bbfb1983944f` (RX headroom). Both
are ancestors of HEAD. Applies standalone.

## PHASE 4: MAILING LIST

**Step 4.1**
Record: Thread starts at https://lore.kernel.org/netdev/20260830095717.3
7218-1-sochnev.v.74@gmail.com/ . v3 cover: https://lore.kernel.org/netde
v/cover.1788286284.git.sochnev.v.74@gmail.com/ . This patch: https://lor
e.kernel.org/netdev/978fe95e4c5ddb05ceb7d8c4d00ea2d2203b79d0.1788286284.
git.sochnev.v.74@gmail.com/ .

Revisions: v1 (30 Aug 2026, 4 patches, ring-4-only growth on net-next) →
v2 (1 Sep, 3 patches, fallback raised to 32) → v3 (1 Sep, 2 patches,
recovery removed). Applied version is v3 2/2, commit `e84b89f17a12` on
net-next. Lorenzo’s v1 review asked whether 128 on ring 4 still
reproduced the bug, and asked for the default to change from 16 to 32
because that is the vendor SDK value. He acked v2 3/3. He asked to drop
the recovery patch if the larger ring made the stall stop. Jakub
questioned the companion interrupt patch, not this one.

**Step 4.2**
Record: To: Lorenzo Bianconi, netdev. Cc: upstream@airoha.com, Andrew
Lunn, David Miller, Eric Dumazet, Jakub Kicinski, Paolo Abeni, linux-
mediatek, linux-arm-kernel, linux-kernel. The driver author reviewed and
acked it.

**Step 4.3**
Record: No bugzilla or syzbot entry. The report is the author’s own
hardware capture, then a follow-up on 6 Sep 2026, https://lore.kernel.or
g/netdev/20260906063750.719445-1-sochnev.v.74@gmail.com/ , corrected in
https://lore.kernel.org/netdev/20260906080249.944732-1-
sochnev.v.74@gmail.com/ .

That follow-up is the severity evidence. On a Nokia XG-040G-MF (AN7583,
512 MiB), ring 4 at 16 descriptors, UDP to VIP source port 67: the
descriptor block is 512 bytes and the rest of the coherent page filled
with a 32-byte pattern (`sizeof(struct airoha_qdma_desc)` is 32: eight
`__le32`s). `REG_RX_RING_SIZE(4)` read `0x00020010` (threshold 2, size
16), so the driver programmed the size it intended and hardware still
wrote past it. Descriptor 16, which does not exist, had `DONE|DROP`,
`addr == 0`, and the same msg words as the last real descriptor. Three
panics at size 16 with an out-of-tree LRO patch, and two more with LRO
forced off so `buf_size` was `PAGE_SIZE/2` and scatter-gather matched
mainline: `__queue_work` from cpufreq, `sched_balance_rq`, corrupted
stack end in the scheduler, and `nf_conntrack_hash_check_insert`. One
panic was ordinary DHCP after a network restart, with no synthetic load.
At 32 and at 128 the bytes past the ring stayed zero across ~270k
frames, and there was no panic. The shipped 128/32 configuration then
completed 1623 PPPoE dial-ups. The author wrote that this “may be worth
stable” and that 32 behaves as a hardware minimum.

He also withdrew patch 1/2: instrumented runs saw zero `NO_CPU_DSCP`
events, `q->queued` never hit zero, and images with and without that
patch failed the same way. Patchwork shows 1/2 with no matching commit
and 2/2 as `e84b89f17a12`.

**Step 4.4**
Record: The only patch from the series that landed is this one. The
recovery patch was dropped at the maintainer’s request. The interrupt
patch was withdrawn because it does not address the failure. No
prerequisite commit has to be backported with this macro change.

**Step 4.5**
Record: The stable discussion is the author’s 6 Sep note on the same
thread, asking that the DMA-past-the-ring behavior be treated as stable
material. No stable-list rejection showed up in that thread.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1**
Record: No function body changes. The macro feeds
`airoha_qdma_init_rx()` → `airoha_qdma_init_rx_queue()`. The stuck
consumer is `airoha_qdma_rx_process()`, called from
`airoha_qdma_rx_napi_poll()`.

**Step 5.2**
Record: `airoha_qdma_init_rx()` runs from `airoha_qdma_init()` during
`airoha_hw_init()`, for every RX ring whose bit is set in
`RX_DONE_INT_MASK`. That mask is both low and high done masks, so all 32
rings are allocated. `airoha_hw_init()` is the probe path for
`airoha,en7581-eth` and `airoha,an7583-eth`.
`airoha_qdma_rx_napi_poll()` is NAPI, scheduled from
`airoha_irq_handler()` on `RX_DONE`. Reachable for every packet on those
rings, including VIP control traffic from the moment the port is up.

**Step 5.3**
Record: Init programs `REG_RX_RING_BASE`, `REG_RX_RING_SIZE` (`ndesc` in
`GENMASK(15, 0)`), threshold, and `RX_DMA_IDX`, then fills the ring.
Fill posts `ndesc - 1` buffers and writes `REG_RX_CPU_IDX` once. Process
stops at the first descriptor without `QDMA_DESC_DONE_MASK`, advances
`q->tail` modulo `ndesc`, and refills. The IRQ handler keeps only
`RX_DONE_LOW_INT_MASK` / `RX_DONE_HIGH_INT_MASK` and schedules NAPI from
those bits. `NO_CPU_DSCP` is enabled in `INT_RX1_MASK`/`INT_RX2_MASK`
and then cleared in the status write without scheduling NAPI. The author
later measured that this bit is not what kills the ring.

**Step 5.4**
Record: Call chain is probe → `airoha_hw_init` → `airoha_fe_init` (VIP
patterns and `CDM_VIP_QSEL = 4` for CDM1 and CDM2) →
`airoha_qdma_init_rx(RX_DSCP_NUM(i))`, then traffic → IRQ → NAPI →
`airoha_qdma_rx_process`. Userspace does not call this directly.
Bringing up the WAN and receiving PPPoE, DHCP, or any other VIP frame
does. That is the normal path on these SoCs.

**Step 5.5**
Record: Rings 2, 11 and 15 are already 128. Ring 0 is already 1024. The
bug is the rings left at 16, especially ring 4, which is where the VIP
classifier concentrates the burst. `REG_RX_DSCP_NUM` in `airoha_npu.c`
is an NPU WLAN register name, not this macro.

## PHASE 6: THIS TREE

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`. `RX_DSCP_NUM()` at
`drivers/net/ethernet/airoha/airoha_eth.h:42-46` is still the pre-patch
expression: 128 for 2/11/15, 1024 for 0, 16 otherwise. Ring 4 is 16. VIP
setup and both `CDM_VIP_QSEL` writes to 4 are in `airoha_fe_init()`. The
bug has been in the driver since it was added in 2024, and this tree
still has it.

**Step 6.2**
Record: The macro text matches the patch context line for line. Expected
to apply cleanly. `buf_size` is `PAGE_SIZE / 2`, which is the buffer
size the memory math and the LRO-off retest used.

**Step 6.3**
Record: `git log --grep` on this directory found no other “grow the
small RX rings” commit, and no `NO_CPU_DSCP` handling in the `.c` files.
Nothing in this tree already fixes the depth.

## PHASE 7: SUBSYSTEM

**Step 7.1**
Record: [drivers/net/ethernet/airoha] [IMPORTANT]. It is the built-in
Ethernet on EN7581 and AN7583, used as the WAN/LAN device on CPE such as
the Nokia XG-040G-MF. Not core networking, and not a leaf staging
driver.

**Step 7.2**
Record: The file is actively fixed (QoS, DMA, stats, NPU) through this
tree. The ring-depth macro itself has not changed since the header move.
The bad default is original driver behavior, not a recent regression.

## PHASE 8: IMPACT AND RISK

**Step 8.1**
Record: Driver-specific, both supported SoCs. `airoha_fe_init()` and
`RX_DSCP_NUM()` are shared. There is no DT property that picks a
different ring 4. Anyone using this driver for PPPoE or DHCP on the VIP
ring is in the affected set. CONFIG is the airoha Ethernet driver.

**Step 8.2**
Record: The trigger is ordinary receive traffic on a ring whose
programmed depth is 16. The author’s load was ~900 pps of VIP-classified
UDP, and also a plain DHCP exchange after a network restart. PPPoE dial-
up is enough to wedge ring 4 because several control protocols land on
it in one burst. A local user is not required. The WAN peer, or the
device’s own DHCP client, is enough. Timing matters only in the sense
that a burst has to arrive. The DMA-past-end behavior was repeatable.

**Step 8.3**
Record: Two failures. The consumer stalls and PPPoE never completes, so
the WAN stays down. Separately, hardware stores descriptor records past
the 16-entry block. When those stores leave the coherent page they
corrupt unrelated kernel memory. Observed panics were in the scheduler,
cpufreq work, and conntrack, which fits a wild DMA write. Severity:
CRITICAL. The panic runs were on 6.18.44 plus this driver’s RX path (the
two commits named above are in 7.3.6), with LRO forced off so the ring
programming matched mainline. They were not run on this exact 7.3.6
checkout. The ring allocation and `REG_RX_RING_SIZE` programming those
runs depended on are the code in this tree.

**Step 8.4**
Record: Benefit is high: it stops a hardware DMA overrun and a permanent
loss of the protocols these gateways use for WAN. Risk is low: two
lines, sizes the vendor SDK and the maintainer already use, no new API,
memory cost is the 2.1 MiB the commit states and the arithmetic matches
this tree (`27` rings × 16, plus ring 4’s extra 112, times 2 QDMAs).
Ratio favors backporting.

## PHASE 9: SYNTHESIS

**Step 9.1**

For:
- Real, reproduced failure on hardware this tree supports. PPPoE does
  not complete. At depth 16 the same ring lets QDMA write past the
  descriptor allocation, and that has panicked the kernel.
- The 16-deep default was introduced with the driver and is still what
  7.3.6 programs.
- Lorenzo asked for 32, then acked the patch. Jakub applied it. The
  author later asked that it be considered for stable because of the DMA
  overrun.
- The companion patches are not required. Recovery was dropped on
  purpose. The interrupt patch was withdrawn after measurement showed it
  was not the failure.
- The diff matches this file and uses only depths and register fields
  this driver already uses.

Against:
- About 2.1 MiB more RX buffer memory at probe, on boards that are often
  512 MiB. That is the vendor configuration, and probe already allocates
  the 1024-deep ring 0.
- The panic log itself is from a 6.18.44 OpenWrt tree with this RX path
  backported, not from a boot of 7.3.6. The programming it depends on is
  present here.
- The commit message still mentions the withdrawn NO_CPU_DSCP patch and
  lists SIP, which `airoha_fe_vip_setup()` in this tree does not
  install. The PPPoE, BOOTP/DHCP, ISAKMP, DHCPv6 and LLDP patterns it
  does install are enough for the reported failure.

Unresolved:
- Airoha never answered, on this thread, whether 32 is a documented
  hardware minimum. The before/after dumps are the evidence that 16
  overruns and 32 does not.

**Step 9.2**
1. Obviously correct and tested? PASS. Maintainer-requested constant
   change, acked, and compared at 16 vs 32 vs 128 on the hardware.
2. Fixes a real bug that affects users? PASS. WAN PPPoE stuck, and DMA
   writes past the ring.
3. Important issue? PASS. Kernel memory corruption and a dead control
   ring. Severity CRITICAL.
4. Small and contained? PASS. One macro, two lines.
5. No new features or APIs? PASS. Existing rings, existing init path,
   larger depths.
6. Can apply to this tree? PASS. The macro in 7.3.6 is the pre-image of
   the diff.

**Step 9.3**
Record: Not a device-ID, quirk-table, DT, build, or documentation
exception. It qualifies as a normal bug fix: a too-small DMA ring that
the hardware overruns.

**Step 9.4**
This tree still sizes most airoha RX rings, including the shared VIP
ring, to 16 descriptors. That depth is what the QDMA walks past, which
stalls PPPoE and can corrupt memory outside the ring. The fix is the
vendor depth the maintainer asked for, it is already how the other burst
rings are sized, and it does not depend on the patches that were
dropped. It should be backported to 7.3.6.

Verification:
- [Phase 1] Parsed the stored commit `e84b89f17a12`: Acked-by Lorenzo
  Bianconi, SOB Vitaliy Sochnev and Jakub Kicinski, Link msgid above. No
  Fixes: line in the object. The v3 mbox does contain `Fixes:
  23020f049327`.
- [Phase 1] Commit body describes the ring-4 stall on Nokia XG-040G-MF
  with `REG_RX_DMA_IDX` `0x2c→0x52`, `REG_RX_CPU_IDX` stuck at 15,
  `q->tail` 0.
- [Phase 2] Diff is `RX_DSCP_NUM()` only: add `(_n) == 4 ? 128` and
  change the fallback from 16 to 32.
- [Phase 2] `airoha_qdma_init_rx()` passes `RX_DSCP_NUM(i)` into
  `airoha_qdma_init_rx_queue()`, which writes `REG_RX_RING_SIZE`.
  `RX_RING_SIZE_MASK` is `GENMASK(15, 0)`. Threshold uses `clamp(ndesc
  >> 3, 1, 32)`. `page_pool` `pool_size` is 256. `buf_size` is
  `PAGE_SIZE / 2`.
- [Phase 2] `struct airoha_qdma_desc` is eight `__le32` fields, 32
  bytes. 16 descriptors are 512 bytes, matching the follow-up dump.
- [Phase 3] `git blame -L 40,55
  drivers/net/ethernet/airoha/airoha_eth.h`: macro last touched by
  `b38f4ff0ceacd` when it was moved. Original definition in
  `23020f049327` is the same 16-deep fallback.
- [Phase 3] `git merge-base --is-ancestor 23020f0493270 HEAD` exit 0.
  `git merge-base --is-ancestor e84b89f17a12 HEAD` exit 1.
- [Phase 3] `269389ba5398` and `bbfb1983944f` are ancestors of HEAD.
- [Phase 4] Fetched the v3 mbox and the v1 thread (`t.mbox.gz`, 23
  messages). Lorenzo requested 16→32 and acked v2. v3 dropped recovery.
  Patchwork applied only 2/2 as `e84b89f17a12`.
- [Phase 4] Follow-up mails `20260906063750` and `20260906080249`: size
  16 fills memory past the ring and panics; size 32 and 128 do not; LRO-
  off retest still overruns; author withdrew 1/2 and pointed at this
  commit for stable.
- [Phase 5] `airoha_irq_handler()` schedules NAPI only from `RX_DONE_*`
  masks. `airoha_fe_vip_setup()` programs PPP
  discovery/LCP/IPCP/CHAP/PAP/IPv6CP, BOOTP, ISAKMP, DHCPv6, LLDP.
  `airoha_fe_init()` sets `CDM_VIP_QSEL` to 4 on CDM1 and CDM2. Both
  `en7581` and `an7583` use `airoha_hw_init()`.
- [Phase 5] `RX_DSCP_NUM(` appears as a call only at `airoha_eth.c:908`.
  The NPU `REG_RX_DSCP_NUM` is a different register macro.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile `7.3.6`. Local
  macro is still the 16-deep fallback. No prior fix in `git log --grep`
  for this directory.
- [Phase 8] Failure mode from the list: DMA past a 16-entry ring, plus a
  wedged VIP ring so PPPoE never completes. Panic reproduction was on
  6.18.44 with this RX path, not on a 7.3.6 boot.
- UNVERIFIED: Airoha did not confirm on the thread that 32 is a
  documented QDMA minimum. The 16-vs-32 memory dumps are the evidence
  used here.

**YES**

 drivers/net/ethernet/airoha/airoha_eth.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_eth.h b/drivers/net/ethernet/airoha/airoha_eth.h
index 338fde03a149f..35f1ca66d2e4b 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.h
+++ b/drivers/net/ethernet/airoha/airoha_eth.h
@@ -41,9 +41,10 @@
 #define TX_DSCP_NUM			1024
 #define RX_DSCP_NUM(_n)			\
 	((_n) ==  2 ? 128 :		\
+	 (_n) ==  4 ? 128 :		\
 	 (_n) == 11 ? 128 :		\
 	 (_n) == 15 ? 128 :		\
-	 (_n) ==  0 ? 1024 : 16)
+	 (_n) ==  0 ? 1024 : 32)
 
 #define PSE_RSV_PAGES			128
 #define PSE_QUEUE_RSV_PAGES		64
-- 
2.53.0

