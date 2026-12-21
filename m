Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874582;
	b=fKeE3ANTpLEs5yXxOKR+3mx1O5zCUgLr6VJyqE0nXuv5m9CNVcuksuh0Xt4Cc8Ra+OvF
	 BLBYeDSNl2ruA5vTr3+TFqGqjkQ/6+yb3vC5M99TRZ9mS2SLxo/Zppky7+5zpWhbVdZmf
	 FvoQO+j2Ih3AihkW+vsf6H37Q0dLLn7/8DXTB2YiF7zqjUuSFx6ejFrPoIcctIyuGqnHb
	 HqgeSEh6/GU1UwRFyDeIOTjV1i2gI/AldgjKKiN3pvHeHayCtQmWXzdpdOogMnIWQ6AWI
	 BoDHfCYCiz9F7mwLSNxPEsi5Kigto3JtLCpm+qRFx3Jpc/Y5DrTpDZ/I1XAR+vJVc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Eb1O/gmaqx9XgrUoV/Jh2/BxkS9cghz1HF0S/sjw+I8=;
	b=CwuUHFDSJ6y8WzyNzu9DPyXoOTOaLIdwF6PDp4N8JoiMmYOOb63XG/JQL3pIn0zBOOJH
	 tPD7W09XLQobN8YM+ldswVXZC1SidZhknQluyNaGYF+YIFAHwKOc0OpogYcjyPQykyCfr
	 p5YnDpIj1jvZTScfF1BUuZGcvWnIGjcxdiD9jTQrh/4CZyNYXuYkO0YNtUEwDmvqroRNO
	 mTBibcJRS7DuE/VlmdxkZxFCC5oHzoo4OUo9lf/Wo/uJS8TAZUkX0gzPaYgFPJ2ci7qbm
	 uWCy8jFgRkhA32wrBMiYZEGjtW1LCevlhesstGbRfGnJxbEKPeYFqYOFAcasS+E41DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYE+ib9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B65606F658;
	Mon, 21 Dec 2026 17:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYE+ib9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC32C1F008B5;
	Mon, 21 Dec 2026 17:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874582;
	bh=Eb1O/gmaqx9XgrUoV/Jh2/BxkS9cghz1HF0S/sjw+I8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lYE+ib9s+6yN8KHmCZPrifrn322PLc/CLtl7Ph3H7rIUnkKxfuxAFBtvX5EjUbcjL
	 5tfDSsdisOLGsyjzQMbOtOZGofmWtOUlc+5IGkFo4GZfqRmeee57HX76I7JOwLe89z
	 LqGpReF4XSStyrb3mgM85tCnVoU7GtEPftwJ5xsjPTloVRCB1nWNl2SWeBuKw3Tu2d
	 PAxLEabeWYiDsb/ctgDI9d9n7f4qR4i44HS4/rywI6y9N8HxteorjL4OppLcFcDJth
	 dur//DoI7evvEFFgTOaz4YyakhmwR1efkV3yebTWqTZxEY5t67uR69xBuJ7rFg4iTW
	 J8VpUm58YguiA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"Sashiko (gemini)" <sashiko-bot@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	cake@lists.bufferbloat.net,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net/sched/sch_cake: widen buffer_used to u64
Date: Mon, 21 Dec 2026 12:01:03 -0500
Message-ID: <20261221171316.1184659-748-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Jamal Hadi Salim <jhs@mojatatu.com>

[ Upstream commit dc48c97e7c69215483beeb7d1d80e8e3adbd92c9 ]

This is a follow-up to commit 4c660ee8c809 ("net: sched: fix 32-bit
backlog wrap in gred, bfifo and plug enqueue"), which promoted the
backlog + length admission sums in gred, bfifo and plug to u64.  CAKE's
own memory accounting has the same 32-bit wrap.

The issue:
cake_sched_data.buffer_used accumulates skb->truesize and is compared
against memory_limit:

	q->buffer_used += skb->truesize;
	if (q->buffer_used <= q->buffer_limit)
		return NET_XMIT_SUCCESS;
	while (q->buffer_used > q->buffer_limit)
		drop...

buffer_used is u32, so once the resident truesize passes 2^32 it wraps to
a small value, the <= test passes and the drop loop is skipped even
though far more than the configured limit is queued.  memory_limit is a
u32 attribute (TCA_CAKE_MEMORY), so buffer_limit can be as large as
U32_MAX and never caps buffer_used below the wrap point; with a large
memory_limit the queue then grows until the machine is out of memory.

The fix:
Widen buffer_used and buffer_max_used to u64, the same shape as the
gred/bfifo/plug fix.  buffer_limit stays u32; the comparison promotes it
to u64, so the bounded queue stops at the configured limit below 2^32 and
the counter can no longer wrap.  buffer_used is subtracted on dequeue and
drop, so the widened type flows through unchanged.  The ACK-filter
replacement applied the net delta as one expression,
q->buffer_used += skb->truesize - ack->truesize.  Both operands are
unsigned int, so the subtraction is evaluated at u32 and a larger removed
ACK wraps the delta; the old u32 accumulator folded that back to the
correct net value, but the widened u64 accumulator would persist it as a
roughly 4 GiB over-count.  Apply the replacement as two exact operations
on the widened counter instead; the queue already accounts ack->truesize,
so the subtraction cannot underflow.

Widening the counters alone is incomplete because cake_dump_stats() still
exports buffer_max_used through PUT_STAT_U32(MEMORY_USED, ...), and
tc.yaml declares memory-used as u32.  buffer_max_used only ever rises, so
once the widened counter passes 2^32 the export reports peak - 2^32 for
the rest of the qdisc's life.  Clamp the exported value to U32_MAX; the
counter itself is unaffected.

The dump path runs without the qdisc lock: tc_fill_qdisc() passes NULL to
gnet_stats_start_copy_compat(), so the reader races with the enqueue-side
update.  READ_ONCE() is not an atomic 64-bit load on 32-bit CPUs, so a
reader can observe a torn high-water mark and report a bogus MEMORY_USED.
Publish the counter as u64_stats_t under the qdisc lock, which the enqueue
path already holds, and take a seqcount-protected snapshot in the dump.
The counter stays u64; only the exported value is bounded.

Conditions to recreate the bug:
CAP_NET_ADMIN (root or a user namespace, the qdisc attach is gated by
netlink_net_capable(CAP_NET_ADMIN)).

A TUN device is needed so the root qdisc can park packets instead of
dropping them.  Open /dev/net/tun, request TUNSETIFF with
IFF_TUN | IFF_NO_PI | IFF_BACKPRESSURE and keep the fd open without
reading it (run it in the background and stop it at teardown): with
IFF_BACKPRESSURE the full tx ring calls netif_tx_stop_queue() rather than
dropping, so the queue behind the qdisc can grow past 4 GiB of resident
truesize.  A plain 'ip tuntap add' attaches no fd and does not request
IFF_BACKPRESSURE, so it cannot park the queue this way.

  ip link set tun0 txqueuelen 32 up
  ip addr add 10.99.0.1/24 dev tun0
  tc qdisc add dev tun0 root handle 1: cake memlimit 4294967295

  # Then push more than 4 GiB of resident truesize through the qdisc: six
  # UDP senders using large SO_SNDBUFFORCE buffers send 1400-byte
  # datagrams (the reported OOM witness used 6 workers for 100 s on a
  # 12 GiB guest).  On the unfixed kernel buffer_used wraps, the admission
  # test passes, the drop loop is bypassed and the guest runs out of
  # memory; with the fix the counter passes the limit without wrapping and
  # the excess is dropped.

  # The ACK-filter over-count is a separate corner: it needs ack-filter
  # enabled and a queued pure ACK whose truesize is larger than the
  # replacement ACK.  Use a fresh interface (or 'tc qdisc change') rather
  # than a second root 'tc qdisc add' on an interface that already has a
  # qdisc:
  tc qdisc change dev tun0 root cake ack-filter

CONFIG_NET_SCH_CAKE=y and CONFIG_TUN=y are required, and the
memory-residency recipe needs a root-run sender envelope with enough
guest RAM to hold the queued data.

Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260818095927.15901-1-jhs@mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818095927.15901-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/20260818095927.15901-1-jhs@mojatatu.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/QDISC-5RTM.v3.r0.20261020053711-3@mojatatu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y (YES). The memory-limit bypass is
real, the code is in this tree, and the patch applies cleanly. The fix
for the same bug in gred/bfifo/plug already went to five stable trees
and has a CVE. Two things count against it: the author called the series
"hardening" and opted out of stable, and the trigger needs `memlimit`
within about one packet of 4 GiB.

## Phase 1: Commit message

**1.1 Subject.** Record: `net/sched/sch_cake:`, verb "widen". The commit
makes the CAKE memory counter 64-bit so a 32-bit wrap can no longer get
around `memlimit`. The verb doesn't say "fix", but the body describes a
bug fix.

**1.2 Tags.** Record:
- Reported-by: Sashiko (gemini), an AI review bot.
- Closes and Link: sashiko.dev, plus the lore thread of the predecessor
  gred patch.
- Reviewed-by: Victor Nogueira.
- Acked-by: Toke Høiland-Jørgensen, the CAKE author.
- Signed-off-by: Jamal Hadi Salim (the TC maintainer) and Jakub
  Kicinski.
- No Fixes:, no Cc: stable, no Tested-by.

**1.3 Body.** Record:
- `buffer_used` is a u32 sum of `skb->truesize`. Once resident truesize
  passes 2^32 it wraps, the `<= buffer_limit` test passes, and the drop
  loop never runs, so the queue grows until OOM.
- `memlimit` is a u32 attribute, so `buffer_limit` can be as high as
  U32_MAX.
- The commit also covers two side effects of widening:
  - The ACK-filter delta `skb->truesize - ack->truesize` is computed at
    u32, so it is split into two operations.
  - The u32 MEMORY_USED export is clamped, and torn 64-bit reads on
    32-bit CPUs are avoided with u64_stats.
- The message includes a reproducer.

**1.4 Hidden fix?** Record: Yes. The commit message reads like
hardening, but the change restores enforcement of a configured memory
limit.

## Phase 2: Diff analysis

**2.1 Inventory.** Record: one file, `net/sched/sch_cake.c`, about
+22/−4 lines. It touches the struct layout, `cake_enqueue()` (the ACK
path and the high-water update), `cake_init()` (`u64_stats_init`) and
`cake_dump_stats()`. Surgical, single file.

**2.2 Flow.** Record:
- `buffer_used` and `buffer_max_used` change from u32 to u64 (the latter
  as `u64_stats_t`).
- The ACK replacement becomes `+= skb->truesize; -= ack->truesize`. With
  a u32 accumulator the old single expression folded back correctly;
  with u64 it would leave a ~4 GiB over-count.
- The high-water mark is written under `u64_stats_update_begin/end`. The
  enqueue path already holds the qdisc lock.
- The dump takes a seqcount snapshot and exports `min(val, U32_MAX)`.

**2.3 Mechanism.** Record: integer-overflow logic bug. When the u32 sum
wraps, the configured limit is bypassed and memory use is unbounded. The
32-bit tear fix is a data-race fix that the widening makes necessary.

**2.4 Quality.** Record: the fix is obviously correct. `buffer_limit`
stays u32 and is promoted to u64 in the comparison. On 64-bit,
`u64_stats_sync` compiles to nothing. On 32-bit, the writer runs under
the qdisc lock as the seqcount requires. The userspace view stays u32,
so the ABI is unchanged. Regression risk is very low.

## Phase 3: Git history

**3.1 Blame.** Record: the u32 `buffer_used`, `buffer_max_used` and
`buffer_limit` fields come from `046f6fd5daefac` (the CAKE introduction,
v4.19). The ACK expression comes from `0c850344d38828` (also 2018). The
`WRITE_ONCE` on the high-water mark comes from `8fab48d87745a6` (2026),
which is in this tree.

**3.2 Fixes: tag.** Record: none. The commit names `4c660ee8c809` ("fix
32-bit backlog wrap in gred, bfifo and plug enqueue") as its
predecessor. That commit is in v7.3, so it is in this tree.

**3.3 Series.** Record: patch 3/4 of the net-next v3 series "sch_cake:
fixes for accounting and reconfiguration". The cover letter calls the
four patches "independent". Patches 1, 2 and 4 (`d23a16d907dc9`,
`d7010be1ba233`, `700b4c6c70d6a`) are not in HEAD, and this patch does
not need them: it applies cleanly without them.

**3.4 Author.** Record: Jamal Hadi Salim, the net/sched maintainer, who
also wrote the predecessor gred/bfifo/plug fix.

**3.5 Dependencies.** Record: only `u64_stats_*` helpers, which exist
locally (`include/linux/u64_stats_sync.h`, including `u64_stats_set` and
`u64_stats_read`). The patch can be applied on its own.

## Phase 4: Mailing list

**4.1 Thread.** Record: `b4 dig` found
https://patch.msgid.link/QDISC-5RTM.v3.r0.20261020053711-3@mojatatu.com.
The series went through v1, v2 and v3, and the applied version is v3,
the latest.
- v1→v2 added the U32_MAX export clamp (a Sashiko finding).
- v2→v3 added the u64_stats publication for coherent reads on 32-bit.

The cover letter says: "All four are hardening for net-next (no Fixes:,
no Cc: stable): the counter wrap ... predate any contract we could
anchor a regression on." The author does not want these in stable. The
stated reason is that the bug predates anything a Fixes: tag could point
at, not that the patch is risky.

**4.2 Reviewers.** Record: Toke gave a plain Acked-by on 3/4 with no
other comments. Victor gave Reviewed-by. Kuba applied it to net-next.

**4.3 Bug report.** Record: AI-reported (Sashiko). No user reports.

**4.4 Related patches.** Record: the sibling fix `4c660ee8c809` is in
`~/stable-queue/releases/` for 6.1.191, 6.6.160, 6.12.110, 6.18.52 and
7.2.6. It has CVE-2026-90109
(`~/vulns/cve/published/2026/CVE-2026-90109.*`). It is in v7.3 itself,
so 7.3.y already has the gred/bfifo/plug half and lacks only this CAKE
half.

**4.5 Stable discussion.** Record: a lore search found no stable
discussion of this patch.

## Phase 5: Code semantics

**5.1 Functions.** Record: `cake_enqueue`, `cake_init`,
`cake_dump_stats`.

**5.2 Callers.** Record: `cake_enqueue` is the qdisc `.enqueue` hook,
called from `dev_queue_xmit` for every packet on a CAKE-shaped device.
`cake_dump_stats` runs from the RTM_GETQDISC dump. `tc_fill_qdisc`
passes a NULL lock to `gnet_stats_start_copy_compat` (`sch_api.c:965`),
so the dump really is lockless.

**5.3 Callees.** Record: `cake_drop()` in the over-limit loop subtracts
truesize, and the dequeue path (around line 1986) subtracts truesize.
Both work unchanged with u64.

**5.4 Reachability.** Record: reachable with CAP_NET_ADMIN, including
user-namespace root.
- CAKE has no packet-count limit, only `buffer_limit` (`grep sch->limit`
  shows it is used only in the `buffer_limit` calculation).
- Without an explicit `memlimit`, `buffer_limit` is capped at
  `sch->limit * mtu` (about 15 MB by default), so there is no wrap.
- The wrap needs `memlimit` within about one packet's truesize of 2^32,
  for example `memlimit 4294967295`. With U32_MAX the u32 test
  `buffer_used > buffer_limit` can never be true, so the limit is never
  enforced.

**5.5 Similar patterns.** Record: the same bug class was fixed in gred,
bfifo and plug by `4c660ee8c809`.

`mq_init_common(..., &cake_qdisc_ops)` creates cake_mq children through
`cake_init`, so the new `u64_stats_init` runs for those too.

## Phase 6: Local tree

**6.1 Buggy code present?** Record: this tree is v7.3.6. The u32 fields
are at lines 237-239, the ACK expression at line 1853 and the dump at
line 3015. The code has been there since v4.19.

**6.2 Apply.** Record: `git apply --check` on the upstream patch
succeeds. All hunks apply, with offsets of −1 and −17 lines.

**6.3 Related fixes.** Record: none for CAKE is in this tree. There are
no upstream follow-ups to `dc48c97e7c692` up to v7.4-rc5.

## Phase 7: Subsystem

**7.1 Subsystem.** Record: `net/sched`, IMPORTANT. CAKE is widely used
on routers and in OpenWrt.

**7.2 Activity.** Record: active, with many 2026 CAKE commits in this
tree.

## Phase 8: Impact and risk

**8.1 Affected users.** Record: CAKE users who set a near-U32_MAX
`memlimit`.

**8.2 Trigger.** Record: needs CAP_NET_ADMIN (user-namespace root is
enough) and that unusual `memlimit` value. Senders could be local (many
sockets) or forwarded traffic.

**8.3 Severity.** Record: the configured memory limit is bypassed, so
the queue grows without bound and the host can run out of memory. HIGH
when triggered, but the configuration needed to trigger it is narrow.

**8.4 Risk vs benefit.** Record: benefit is medium. It closes the CAKE
member of a bug class that stable already fixed for other qdiscs and
that has a CVE. Risk is very low: about 25 lines, a widened type, and a
seqcount that is a no-op on 64-bit.

## Phase 9: Synthesis

**For backporting:**
- A real overflow that bypasses a configured limit and can lead to OOM.
- Present since v4.19.
- Stable already took the sibling gred/bfifo/plug fix into 6.1, 6.6,
  6.12, 6.18 and 7.2, and it has a CVE.
- Small, applies cleanly, acked by the CAKE author.
- No new API, and the u32 userspace export is kept.

**Against backporting:**
- The author called the series "hardening" with no Cc: stable.
- The trigger needs a pathological `memlimit`.
- The report came from an AI bot, not a user.

**Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (reviewed and acked; three
revisions) |
| 2. Fixes a real bug | PASS (limit bypass) |
| 3. Important issue | PASS, borderline (OOM, narrow trigger) |
| 4. Small and contained | PASS (~25 lines, one file) |
| 5. No new features or APIs | PASS |
| 6. Applies to the local tree | PASS (clean, with offsets) |

**Exception category.** Record: none.

**Decision.** The narrow trigger and the author's opt-out are real
counterpoints. Even so, I'd say yes: the same class of bug was already
taken into five stable trees with a CVE, and this patch is low-risk and
closes the matching hole in CAKE.

## Verification

- **[Phase 1]** Parsed the tags: Sashiko Reported-by, Victor Reviewed-
  by, Toke Acked-by, no Fixes:.
- **[Phase 2]** Read the diff: the ACK delta is split, the struct is
  widened, u64_stats is added, and the export is clamped.
- **[Phase 3]** Ran `git blame`: the fields come from `046f6fd5daefac`
  (2018, v4.19).
- **[Phase 3]** Checked `git merge-base`: `4c660ee8c809` is in v7.3;
  patches 1, 2 and 4 of the series are not in HEAD.
- **[Phase 4]** `b4 dig -a` / `-m`: v1 to v3, the applied version is the
  latest. The cover letter says "hardening for net-next (no Fixes:, no
  Cc: stable)". Toke's reply on 3/4 is a bare Acked-by.
- **[Phase 4]** `~/stable-queue/releases`: the sibling fix shipped in
  6.1.191, 6.6.160, 6.12.110, 6.18.52 and 7.2.6. `~/vulns` lists it as
  CVE-2026-90109.
- **[Phase 4]** `lei` search: no stable discussion found for this patch.
- **[Phase 5]** `sch_api.c:965`: the stats copy uses a NULL lock, so the
  dump is lockless.
- **[Phase 5]** `grep sch->limit`: used only in the `buffer_limit`
  calculation, so CAKE has no packet cap.
- **[Phase 5]** `cake_reconfigure`: without `memlimit`, the limit is
  capped at `sch->limit * mtu`.
- **[Phase 5]** `cake_mq_init` → `mq_init_common(&cake_qdisc_ops)`, so
  children go through `cake_init`.
- **[Phase 6]** `git describe`: v7.3.6.
- **[Phase 6]** `git apply --check`: clean, with offsets of −1 and −17.
- **[Phase 6]** `u64_stats_set`, `u64_stats_read` and the fetch helpers
  exist locally.
- **[Phase 6]** `IFF_BACKPRESSURE` exists in this tree, so the
  reproducer recipe is usable here.
- **[Phase 6]** No upstream follow-ups to `dc48c97e7c692` through
  v7.4-rc5.
- **UNVERIFIED:** I did not compile-test the patch on 7.3.6. I did not
  run the reproducer.

**YES**

 net/sched/sch_cake.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index bc26afdd9be2d..05d4b2e8fefa2 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -63,6 +63,7 @@
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/reciprocal_div.h>
+#include <linux/u64_stats_sync.h>
 #include <net/netlink.h>
 #include <linux/if_vlan.h>
 #include <net/gso.h>
@@ -234,8 +235,10 @@ struct cake_sched_data {
 	u16		tin_cnt;
 
 	/* resource tracking */
-	u32		buffer_used;
-	u32		buffer_max_used;
+
+	struct u64_stats_sync buffer_max_used_sync;
+	u64_stats_t	buffer_max_used;
+	u64		buffer_used;
 	u32		buffer_limit;
 
 	/* indices for dequeue */
@@ -1850,7 +1853,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			qdisc_qstats_drop(sch);
 			ack_pkt_len = qdisc_pkt_len(ack);
 			WRITE_ONCE(b->bytes, b->bytes + ack_pkt_len);
-			q->buffer_used += skb->truesize - ack->truesize;
+			q->buffer_used += skb->truesize;
+			q->buffer_used -= ack->truesize;
 			if (q->config->rate_flags & CAKE_FLAG_INGRESS)
 				cake_advance_shaper(q, b, ack, now, true);
 
@@ -1940,8 +1944,11 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		cake_inc_dsthost_bulk_flow_count(b, flow, q->config->flow_mode);
 	}
 
-	if (q->buffer_used > q->buffer_max_used)
-		WRITE_ONCE(q->buffer_max_used, q->buffer_used);
+	if (q->buffer_used > u64_stats_read(&q->buffer_max_used)) {
+		u64_stats_update_begin(&q->buffer_max_used_sync);
+		u64_stats_set(&q->buffer_max_used, q->buffer_used);
+		u64_stats_update_end(&q->buffer_max_used_sync);
+	}
 
 	if (q->buffer_used <= q->buffer_limit)
 		return NET_XMIT_SUCCESS;
@@ -2847,6 +2854,7 @@ static int cake_init(struct Qdisc *sch, struct nlattr *opt,
 	qd->cur_flow  = 0;
 	qd->config = q;
 
+	u64_stats_init(&qd->buffer_max_used_sync);
 	qdisc_watchdog_init(&qd->watchdog, sch);
 
 	if (opt) {
@@ -2997,6 +3005,8 @@ static int cake_dump_stats(struct Qdisc *sch, struct gnet_dump *d)
 	struct nlattr *stats = nla_nest_start_noflag(d->skb, TCA_STATS_APP);
 	struct cake_sched_data *q = qdisc_priv(sch);
 	struct nlattr *tstats, *ts;
+	u64 buffer_max_used;
+	unsigned int start;
 	int i;
 
 	if (!stats)
@@ -3012,9 +3022,14 @@ static int cake_dump_stats(struct Qdisc *sch, struct gnet_dump *d)
 			goto nla_put_failure;			       \
 	} while (0)
 
+	do {
+		start = u64_stats_fetch_begin(&q->buffer_max_used_sync);
+		buffer_max_used = u64_stats_read(&q->buffer_max_used);
+	} while (u64_stats_fetch_retry(&q->buffer_max_used_sync, start));
+
 	PUT_STAT_U64(CAPACITY_ESTIMATE64, READ_ONCE(q->avg_peak_bandwidth));
 	PUT_STAT_U32(MEMORY_LIMIT, READ_ONCE(q->buffer_limit));
-	PUT_STAT_U32(MEMORY_USED, READ_ONCE(q->buffer_max_used));
+	PUT_STAT_U32(MEMORY_USED, min_t(u64, buffer_max_used, U32_MAX));
 	PUT_STAT_U32(AVG_NETOFF, ((READ_ONCE(q->avg_netoff) + 0x8000) >> 16));
 	PUT_STAT_U32(MAX_NETLEN, READ_ONCE(q->max_netlen));
 	PUT_STAT_U32(MAX_ADJLEN, READ_ONCE(q->max_adjlen));
-- 
2.53.0

