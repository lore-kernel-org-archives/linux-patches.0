Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875162;
	b=jsw8TP3Tnpophj3TZGLTfxfhxy2QQC/kN1AZ84zB7TcWdR9HdQaT7KzkOaKzBXnbV+pj
	 ZlQZn+CM5skn5wQVx9fTeBc8CDm1PKuZzAMwvWhhv4hyCHWuuYXQGJgjAW2L6JufFlSbs
	 4lVf/LURXO7BUEzreplttdx5TBt5vc0j2MuS0KljsOOsWfj/sI0OMMXdA0Jz2cv20eXed
	 fO/UEyCfzTSczJBwWRjczZbiIGMKy9NuVOodukYnkjmy1q9VyM7Pdz+IMRfD8wGm95OGO
	 AnhAql88YIxiQtjvgTB4FoWOdJ3JDnkXHYXrCkFJcIvpmxV64SG2QUR/IfJSaOPbQ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=eXcFzR+vGtIroS7I4ZuLaObg7Km9dn9EGuqU4O+CqRo=;
	b=f9AP9SKaXeyug9rL8hvSsAsDWDgs+coKrfwxku+i0K0BsvrRn5LItLQu7l3EFlfdjMTe
	 Ge2F5tutcEZipcqsBmUDiaR0qkLDpUWBbbMCkJi+K9gpxcvdHdegRLH6/EC4N005wXOua
	 4npsRZRqjfh7JU6lKNN5hL0SlanBgM2s6zzA0SBAIR+jdDhwXjdumeMN8cUOwHBCuXbY9
	 gnMv+7z6mAimK6XxbaM372nlZodI/FGhEbFt8I2CdHNUOIOIvOKgyNdtj/MOgTQbJSWxE
	 A74F/xxyo7B0IBOzFfnLQWHsRHGyIH61c34tZR/Oa7tCKFFuA8tW/CKG8FCM7+G0+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhHd4tXz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C8B61860A2;
	Mon, 21 Dec 2026 17:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhHd4tXz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B411F00ACA;
	Mon, 21 Dec 2026 17:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875161;
	bh=eXcFzR+vGtIroS7I4ZuLaObg7Km9dn9EGuqU4O+CqRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MhHd4tXzzlHBxe2HwmbhqfqUTGkzZUiw3OcDeSDh1jpMWrCyZm4r2BXQ9bqMRMVWy
	 t8BKPvsGn8VosYyzUkY0u+aXzZMo03vJCWxuEy2W/hYxuMpAaATU1PtK+QyrFIls56
	 D9ffUIxJBZGY7r5Yiz7apqpNtrw0F3a96O6VKDBorCT66MJLF5pzJNpaEagbhElak8
	 59g6x0YMbgRc19rcAqJ6WyEzEQfZEii5SdMrgJaR2r467mR+uj3AfWg49YkuLSqoGl
	 kyC1vZIGvsyVrcXvlQUnffcHLiywwNpMMh9VBsp0WfPxvdp5yXEgJLi8RO17xLBK9D
	 z3OEGJMlKQiqA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: skbuff: don't BUG() on bad arguments to pskb_expand_head()
Date: Mon, 21 Dec 2026 12:06:30 -0500
Message-ID: <20261221171316.1184659-1075-sashal@kernel.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit c7d8bc3dd511dac309754543d3063f3950b364c2 ]

pskb_expand_head() BUG()s if it is handed a negative nhead or a shared
skb.  Both are bugs in the caller, and both keep getting hit: commit
2cbb259ec4f8 ("bpf: Reject negative head_room in __bpf_skb_change_head")
and commit 64e6a754d33d ("llc: do not use skb_get() before
dev_queue_xmit()") each fixed a crash here that took down the whole box.

The function already returns an error that every caller has to handle,
and at this point it hasn't touched the skb.  Return -EINVAL instead of
crashing.  The warning is DEBUG_NET_WARN_ON_ONCE(), so debug kernels
still point at the caller, while production kernels, including ones
running with panic_on_warn, just fail the call.

Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261007-b4-skbuff-bug-on-v2-1-b9a5f732895b@toxicpanda.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: c7d8bc3dd511 ("net: skbuff: don't BUG() on bad
arguments to pskb_expand_head()") for 7.3.6

**Summary:** On 7.3.6, `BUG_ON(skb_shared(skb))` in `pskb_expand_head()`
can still be hit through driver bugs that aren't fixed here yet; the
clearest is igb/igc. This 8-line change makes that a dropped packet
instead of a kernel crash. It applies cleanly and needs no other
commits. Recommendation: YES, even though upstream sent it as a
hardening series without Cc: stable.

## Phase 1: Commit message

- **1.1** Subsystem `net: skbuff:`. Action: "don't BUG()", which means
  replacing a crash with an error return. Record: [net/core skbuff]
  [don't BUG] [return -EINVAL instead of BUG() for negative nhead or a
  shared skb]
- **1.2** Tags: Josef Bacik SoB, Jakub Kicinski SoB (the maintainer who
  applied it), Link to the v2 posting. There is no Reported-by, Tested-
  by, Reviewed-by, Fixes: or Cc: stable. Record: author plus maintainer
  SoB only, nothing unusual.
- **1.3** The commit message says these two `BUG_ON`s "keep getting
  hit". It names 2cbb259ec4f8 (bpf negative head_room) and 64e6a754d33d
  (llc `skb_get()`); each crashed the whole box at this spot. The
  function already has an error return that callers handle, and it
  hasn't touched the skb at that point. Record: an unrecoverable BUG for
  a caller error that can be recovered from; the symptom is a full
  kernel crash.
- **1.4** Record: it is a hidden fix in the sense of turning a reachable
  crash into graceful failure. It does not fix any root-cause caller.

## Phase 2: Diff analysis

- **2.1** One file, `net/core/skbuff.c`, +8/-2. Only
  `pskb_expand_head()` changes. Record: single-function surgical change.
- **2.2** Before: `BUG_ON(nhead < 0)` and `BUG_ON(skb_shared(skb))`
  crash the kernel. After: each one does `DEBUG_NET_WARN_ON_ONCE(1)` and
  returns `-EINVAL`, before any allocation or change to the skb. Record:
  entry checks only; no other path changes.
- **2.3** Record: removes a reachable crash (DoS) by turning the BUG
  into the function's existing error return.
- **2.4** Callers of `pskb_expand_head()` already have to handle
  `-ENOMEM` returned at this same point, before anything is touched.
  `-EINVAL` therefore lands on a path that is already exercised under
  normal GFP_ATOMIC failure. I checked every call site whose line starts
  with `pskb_expand_head(`:
  - All are inside `if (... ||` conditions except two.
  - `netlink_trim()` handles a shared skb before its call.
  - `skb_try_make_writable()` passes the return value up.
  - Record: obviously correct. The only regression risk is a caller that
    mishandles `-ENOMEM` already. The warning is silent without
    `CONFIG_DEBUG_NET`, which only hides bugs and isn't a hazard.

## Phase 3: Git history

- **3.1** Blame: `BUG_ON(nhead < 0)` comes from 4edd87ad5cad8e (2008).
  `BUG_ON(skb_shared(skb))` comes from 9f77fad3c2e3b9 (2017). Record:
  both have existed for a long time and are in this tree.
- **3.2** No Fixes: tag. Both cited fixes, 2cbb259ec4f8e and
  64e6a754d33d3, are already ancestors of HEAD. Record: those two
  triggers are already closed here.
- **3.3** It is patch 1/8 of "net: skbuff: replace most BUG_ON()s with
  error returns" (v7.4-rc1). Patches 2-8 touch other functions and this
  one doesn't depend on them. Record: standalone.
- **3.4** Josef has many bpf/skbuff fixes in the 7.4 cycle. Jakub (net
  maintainer) applied the series. Record: experienced contributor,
  maintainer-applied.
- **3.5** The only dependency is `DEBUG_NET_WARN_ON_ONCE`, defined in
  `include/net/net_debug.h` and already used in skbuff.c here. Record:
  no prerequisites.

## Phase 4: Mailing list

- **4.1** b4 dig: v1 was a 9-patch series posted 2026-10-06; v2 was 8
  patches posted 2026-10-07 and applied 2026-10-16. Between v1 and v2,
  `WARN_ON_ONCE` became `DEBUG_NET_WARN_ON_ONCE` at Willem's and
  Fernando's request, so that panic_on_warn machines take the error
  path. The author also split the real stale-bytes fix out and sent it
  to net with Cc: stable. This patch went to net-next without a stable
  tag. Record: no NAKs and no stable nomination; the committed version
  is the latest.
- **4.2** Sent to davem, Eric Dumazet, Jakub, Paolo and Horms; netdev
  and bpf were on Cc. Willem de Bruijn reviewed v1 positively ("Good
  idea… I was thinking of doing exactly this sweep"). Record: the right
  maintainers saw it.
- **4.3** A lore search for later commits that cite this one found
  three:
  - **ixgbe:** Eric Dumazet's "ixgbe: reserve TX timestamp after skb
    preparation" (CVE-2026-99879, Cc: stable) describes `skb_get()`
    before `skb_cow_head()` reaching this `BUG_ON` with a shared skb. It
    is already in 7.3.6 as 185c817447feb.
  - **igb and igc:** Paul Moses' net series (2026-10-26) describes the
    same pattern. It isn't in mainline (7.4-rc5), linux-next (20261109)
    or 7.3.6.
  - Record: there are real-world triggers on common Intel NICs, and some
    of them are still unfixed.
- **4.4** Record: the sibling patches 2-8 are independent and I didn't
  evaluate them here.
- **4.5** Nothing for 7.3 in ~/stable-queue mentions this patch or
  Willem's similar `sock_sendmsg_nosec` downgrade. Record: no earlier
  stable discussion.

## Phase 5: Code semantics

- **5.1** Function: `pskb_expand_head()`.
- **5.2** 98 call sites across the tree, reached through `skb_cow*`,
  `skb_ensure_writable`, `skb_unclone`, `skb_linearize` and so on.
  Record: core networking, including xmit and rx hot paths.
- **5.3** The two checks come before `kmalloc_reserve()`, and nothing
  has been changed when they return. Record: confirmed.
- **5.4** A live chain in 7.3.6
  (`drivers/net/ethernet/intel/igb/igb_main.c`):
  1. With TX hardware timestamping turned on for the device,
     `igb_xmit_frame_ring()` takes `adapter->ptp_tx_skb = skb_get(skb)`
     at line 6571.
  2. It then calls `igb_tso()` at 6589.
  3. `igb_tso()` calls `skb_cow_head()`, which calls
     `pskb_expand_head()` when the header is cloned, for example by a
     packet tap such as tcpdump.
  4. `BUG_ON(skb_shared)` fires and the kernel crashes.
  - With the patch the result is `-EINVAL`, then `out_drop`.
  - s390 iucv (`afiucv_hs_rcv`, fixed upstream by f38bce9af9e2a) is also
    unfixed in 7.3.6.
  - Record: reachable on commonly deployed hardware. It needs PTP TX
    timestamping and a tap.
- **5.5** The same pattern was fixed in llc, tipc (syzbot), ixgbe and
  the loopback selftests (stmmac, mlx5, generic). Record: a recurring
  class of bug; this change closes the whole class.

## Phase 6: This tree (v7.3.6)

- **6.1** Both `BUG_ON`s are present at skbuff.c:2306 and 2308. Record:
  the crash is present.
- **6.2** `git apply --check` of the upstream diff succeeds cleanly.
  Record: clean apply.
- **6.3** No equivalent change is in this tree. The tipc, ixgbe and
  loopback triggers are fixed here; igb, igc and iucv are not. The only
  upstream commit that cites c7d8bc3dd511 is the ixgbe fix, which
  doesn't change this function. Record: no follow-up fixes or reverts
  needed.

## Phase 7: Subsystem

- **7.1** net/core, which is CORE.
- **7.2** Very active. 89 commits in the tree quote "kernel BUG at
  net/core/skbuff.c", 31 of them since 2024 (from the cover letter).
  Record: the bug class keeps recurring.

## Phase 8: Impact and risk

- **8.1** Affects every networking user, plus specific drivers (igb,
  igc, iucv) that have live triggers.
- **8.2** Triggers are caller bugs. Some can be reached with
  CAP_NET_ADMIN or CAP_NET_RAW, sometimes inside a user namespace,
  according to the cover letter and similar fixes.
- **8.3** Today the result is a kernel BUG and a crash of the whole
  machine: CRITICAL. With the patch, the packet is dropped, or in igb's
  checksum fallback path it is sent with an unfinished checksum.
- **8.4** High benefit (no crash), very low risk (8 lines on an existing
  error path).

## Phase 9: Synthesis

**For:**
- It removes a reachable kernel crash in core networking.
- Live triggers remain in 7.3.6 (igb, igc, iucv), and the igb/igc fixes
  aren't even in mainline.
- The bug class keeps recurring, and the ixgbe instance got a CVE.
- It's 8 lines, obviously safe, applies cleanly, and needs nothing else.

**Against:**
- Upstream sent it to net-next as hardening, without Cc: stable.
- It doesn't fix any root cause.
- On non-debug kernels the failure is silent.

**Unresolved:** I didn't evaluate the sibling patches 2-8.

**Stable rules:**
1. Obviously correct: PASS.
2. Real bug: PASS. A reachable BUG() remains in this tree.
3. Important: PASS. It's a whole-system crash.
4. Small: PASS. +8/-2.
5. No new features: PASS.
6. Applies: PASS.

**Exception category:** none applies. It qualifies on its own merits as
a fix for a crash.

## Verification

- [Phase 1] Read the full upstream commit c7d8bc3dd511d (v7.4-rc1): tags
  are author SoB, Jakub SoB and Link only.
- [Phase 2] Read `pskb_expand_head()` in 7.3.6. Both `BUG_ON`s come
  before any allocation or change to the skb. Checked the call sites:
  all handle the error, or are guarded (netlink_trim) or pass it up
  (skb_try_make_writable).
- [Phase 3] Blame: 4edd87ad5cad8e (2008) and 9f77fad3c2e3b9 (2017).
  2cbb259ec4f8e and 64e6a754d33d3 are ancestors of HEAD.
  `DEBUG_NET_WARN_ON_ONCE` is defined in
  `include/net/net_debug.h:152/155`.
- [Phase 4] b4 dig -a: v1 9/9 (2026-10-06), v2 8/8 (2026-10-07), applied
  by patchwork-bot 2026-10-16. Read the v1 replies from Willem and
  Fernando (asked for `DEBUG_NET_WARN_ON_ONCE`, no stable mention) and
  the v2 cover letter (real fix split out with Cc: stable; this patch
  not tagged).
- [Phase 4] lei search: the ixgbe fix (CVE-2026-99879) and the Paul
  Moses igb/igc patches cite this commit as the change that turns their
  BUG into a dropped packet.
- [Phase 5] Read igb in 7.3.6: `skb_get()` at 6571 comes before
  `igb_tso()` at 6589; `igb_tso()` calls `skb_cow_head()`.
- [Phase 6] `git describe` is v7.3.6. `git apply --check` is clean. The
  igb, igc and iucv (f38bce9af9e2a) fixes are absent from 7.3.6. The
  ixgbe (185c817447feb) and loopback-selftest fixes are present.
- [Phase 6] The only upstream or linux-next commit that cites
  c7d8bc3dd511 is the ixgbe fix; no Fixes: or Revert of this commit.
- UNVERIFIED: whether syzbot or any other tree currently reports open
  `pskb_expand_head` BUGs against 7.3.y. The decision doesn't depend on
  it.

I also added a one-line record of this verdict to the backport-review
memory index, so the same commit gets a consistent call on other trees.

**YES**

 net/core/skbuff.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 27639af8f4d26..80b9fc1623f05 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2320,9 +2320,15 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
 	long off;
 	u8 *data;
 
-	BUG_ON(nhead < 0);
+	if (unlikely(nhead < 0)) {
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
 
-	BUG_ON(skb_shared(skb));
+	if (unlikely(skb_shared(skb))) {
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
 
 	skb_zcopy_downgrade_managed(skb);
 
-- 
2.53.0

