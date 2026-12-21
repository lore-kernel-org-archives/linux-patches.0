Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874277;
	b=Y3eVX4lSPnc1K157DGYJm6TY1SCHPlcZfKXjkXUU0M80Dy6RtsTS7A7+h21ScWNpTmcZ
	 HD2jds50ub8l+XIR8jw1TP2/ojsi+ciK54LHJVpzm2PqnwNLEI2UsRhSUBhG9RfWiqXnb
	 k3NwfHA7NQt7QFQ8ZG21CTVsDzQuqQkbX1wNLiU9/C/rV7TVy1ONfxBeC5U0lGRtQv3z/
	 odPlhyvPbVaivw7YiAV8RAl29Kt8N8AHt8ORRdOqWtPTchGJGIrn84BMJGMe7AYQny2DJ
	 vCVOLGA4hjS+NxZQlkUj4PzLDty50bIQVidiY8wy0q0TvmIfKBC9vYjNVXWvxJoagZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Nw6XO0lx8zl7KQ7ju/AaKV6lz3Hn12fz8uoEAMB7qR0=;
	b=pzNKUBWWJD7dzNc1iL/EMXaCNmNIu2nim/dvwpaNHcRvKf3I3pIjB+tM0DTl1Kg59NCC
	 RZKwh2JOb0blcjfoLsnoEMaD3dR71xSzmm0/epwXren+W0XFMUOZhBectREihGV5xm1XU
	 xmhnSiKQepiV2gBqd7Pw+sCv+zmhz+aE2gFen9OCD2aoxsbVMmqAigw2QLgmfPnLLFtV5
	 aSu7Vgc4dJMB2kttKYg8sB9hI1e7VhzlVSq+4OaPAbtdEWmYLWugm/ZbwcuHVFAq+0Paw
	 jn8zHoCrhEo5EEggCjPVu1XjG/O8LLHvBKXixlcdQmSGxJlMzavHxbaMhpsg+vbaNZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lErewUqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A128606A654;
	Mon, 21 Dec 2026 17:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lErewUqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CBC81F000DA;
	Mon, 21 Dec 2026 17:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874277;
	bh=Nw6XO0lx8zl7KQ7ju/AaKV6lz3Hn12fz8uoEAMB7qR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lErewUqW/NKvbgMxlu40T80sPqUky9NTliCnJ+ki/AVUmwW/qDW1adLcLQgmPfXJ/
	 3jAk1Uk2V+QIWedxSvbwDoCljGTqKFckmQ1NrRseLn6phoGjUb2JXtj3nr3NMLuBy3
	 6ElGfnamCebAu3Uj/UTeM5e1vdxTA5bIBqdhjVwdHoLFz6uKN37w20r/vMyeBHYwpG
	 yy/WDoR2G3bIIT57+GcTouR7y8GniDyflAovUwOLZdxsJs+msWBLgy/Awcy6ssUfA/
	 erNKXmgfx+VAqyIHKpi+q+xzIxYaRBjwL8qR8iGu0x6/919Y43cFpUGiDbunuUoOlS
	 3JLUWqxwYNPiQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: downgrade BUG_ON EIOCBQUEUED in sock_sendmsg_nosec
Date: Mon, 21 Dec 2026 11:58:11 -0500
Message-ID: <20261221171316.1184659-576-sashal@kernel.org>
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

From: Willem de Bruijn <willemb@google.com>

[ Upstream commit ee1972def665f4ea965bd654925711261a9ad241 ]

sock_sendmsg_nosec() runs in syscall context but calls BUG_ON() if
proto_ops->sendmsg() returns -EIOCBQUEUED. Crashing the kernel on an
unexpected return value is dangerous for production workloads.

This risk is real: any signed integer overflow in a sendmsg handler
that returns 0xfffffdef (-529, -EIOCBQUEUED) triggers this BUG_ON. In
one month, two such bugs were reported in PF_PACKET, reachable by
a local user with CAP_NET_RAW in a user namespace:
- Commit 73e594c19b4f ("af_packet: Don't cast tpacket_hdr.tp_len to int
  in tpacket_parse_header().")
- In review ("net/packet: prevent TX_RING byte count overflow")
  https://lore.kernel.org/netdev/20260925124829.6595-1-ilkka.lappetelainen@gmail.com/

Replace the BUG_ON with DEBUG_NET_WARN_ON_ONCE() to retain debug and
syzbot coverage, and return -EIO so that -EIOCBQUEUED does not leak to
userspace or trigger the BUG_ON(ret == -EIOCBQUEUED) in VFS callers of
sock_write_iter() such as new_sync_write().

Failing gracefully is safe because the original reason for the BUG_ON
is gone. It was added in commit 599bd19bdc4c ("fs: don't allow to complete
sync iocbs through aio_complete") and commit d8725c86aeba ("get rid of the
size argument of sock_sendmsg()") to prevent an async completion from
corrupting a caller's on-stack kiocb. Commit 1b784140474e ("net: Remove
iocb argument from sendmsg and recvmsg") removed that on-stack kiocb.
More recently commit fcc77d33a34c ("net: Remove support for AIO on
sockets") removed socket AIO support entirely.

Signed-off-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20260928020420.3097018-1-willemdebruijn.kernel@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Analysis: net: downgrade BUG_ON EIOCBQUEUED in sock_sendmsg_nosec
(upstream ee1972def665f)

**Tree under evaluation:** v7.3.6 (`git describe HEAD`, Makefile 7/3/6)

## Phase 1: Commit message forensics

**Step 1.1.** Subsystem is `net:` (net/socket.c, the core socket layer).
The verb is "downgrade": a `BUG_ON` becomes a warning plus an error
return.
Record: [net core sockets] [downgrade] [stop crashing the kernel when a
sendmsg handler returns -EIOCBQUEUED]

**Step 1.2.** Tags:
- Author SoB: Willem de Bruijn, a listed `M:` of NETWORKING [SOCKETS],
  which covers net/socket.c.
- Committer SoB: Paolo Abeni, a co-maintainer.
- Link: patch.msgid.link/20260928020420.3097018-1-
  willemdebruijn.kernel@gmail.com.
- None of these: Fixes:, Cc: stable, Reported-by:, Reviewed-by:, Tested-
  by:.

**Step 1.3.** The commit body says:
- Any signed-int overflow in a sendmsg handler that produces 0xfffffdef
  (-EIOCBQUEUED) hits this `BUG_ON`.
- Two such bugs turned up in PF_PACKET within one month. Both are
  reachable with CAP_NET_RAW inside a user namespace.
- An -EIOCBQUEUED that gets past this point also reaches `BUG_ON(ret ==
  -EIOCBQUEUED)` in VFS callers such as `new_sync_write()`.
- The original reason for the BUG_ON (protecting an on-stack kiocb from
  async completion) went away with 1b784140474e and fcc77d33a34c ("net:
  Remove support for AIO on sockets").

Record: the failure is a kernel BUG/oops (a panic with panic_on_oops) in
syscall context. The trigger is any return-value wrap in a sendmsg
handler.

**Step 1.4.** This is hardening that turns a user-reachable assertion
crash into an error return. It is not a cleanup.

## Phase 2: Diff analysis

**Step 2.1.** One file, net/socket.c, +4/-1, all in
`sock_sendmsg_nosec()`. A single surgical hunk.

**Step 2.2.**
- **Before:** `BUG_ON(ret == -EIOCBQUEUED)` oopses.
- **After:** the same condition gives `DEBUG_NET_WARN_ON_ONCE(1)` (a
  WARN only with CONFIG_DEBUG_NET) and `ret = -EIO`.
- Every other return value behaves exactly as before.

**Step 2.3.** Bug category: logic/robustness, an assertion that crashes
the kernel on a path userspace can reach. The -EIO also keeps
-EIOCBQUEUED away from the `BUG_ON`s in fs/read_write.c (lines 494, 596
and 829 in this tree). `sock_write_iter()` → `__sock_sendmsg()` →
`sock_sendmsg_nosec()` feeds those.

**Step 2.4.** The fix is obviously correct.
- The new branch only runs for a value that cannot legitimately occur in
  this tree: no net/ sendmsg code returns -EIOCBQUEUED, and socket AIO
  is gone.
- The `algif_*` hits are recvmsg-side only.
- No locking change, and the hot path is unaffected (the check is
  `unlikely`).
- Regression risk is essentially nil.

## Phase 3: Git history

**Step 3.1.** `git blame` attributes the BUG_ON line to d8725c86aebaf
(Al Viro, 2014). It has been present for over a decade.

**Step 3.2.** There is no Fixes: tag. All the commits the message
references are in HEAD:
- 599bd19bdc4c
- d8725c86aeba
- 1b784140474e
- fcc77d33a34c (v7.2-rc1)
- 73e594c19b4f (v7.3-rc2)

Because fcc77d33a34c is in 7.3, the commit's safety argument ("socket
AIO support removed") holds exactly for this tree.

**Step 3.3.**
- Upstream ee1972def665f landed in v7.4-rc1 via net-next. It is a
  standalone single patch.
- The second PF_PACKET trigger, 2cf81fc9505b1 ("net/packet: prevent
  TX_RING byte count overflow", Cc: stable), is in v7.3-rc6 and
  therefore in this tree.

**Step 3.4.** The author maintains net sockets and reviews af_packet. He
also reviewed the TX_RING overflow fix.

**Step 3.5.** No prerequisites. `DEBUG_NET_WARN_ON_ONCE` exists in
include/net/net_debug.h:152 in this tree.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig -a` found a single revision, "[PATCH net-next] …"
(v1, 2026-09-27). The thread has only the patch and the patchwork-bot
"applied" notice. No review comments, no NAKs, no stable nomination.

**Step 4.2.** Sent to netdev with davem, kuba and others on Cc. It was
applied by co-maintainer Paolo Abeni.

**Step 4.3.** The linked TX_RING bug (2cf81fc9505b1) describes a two-
thread TPACKET_V2 reproducer that triggered this exact BUG on 7.3-rc4
arm64. A CAP_NET_RAW holder (including one in a user namespace) could
panic the host.

**Step 4.4.** It is standalone. The related PF_PACKET fixes are separate
commits that are already in this tree.

**Step 4.5.** ~/stable-queue has no queue or release entry for this
commit. Both PF_PACKET trigger fixes were shipped to stable (for example
6.12.111/113, 6.18.53/56, 7.2.7/10).

## Phase 5: Code semantics

**Step 5.1.** The only function modified is `sock_sendmsg_nosec()`.

**Step 5.2.** Its callers in this tree:
- `__sock_sendmsg()`, used by `sock_sendmsg()`, `sock_write_iter()` and
  `__sys_sendto()`
- the `____sys_sendmsg()` fast path at line 2710

These cover send/sendto/sendmsg/sendmmsg/write on every socket family,
and io_uring send.

**Step 5.3.** It calls `proto_ops->sendmsg` and the tracepoint.

**Step 5.4.** Reachability: this is the main userspace sendmsg path.
Whether the bad value can appear depends on some protocol handler
wrapping its return value.

**Step 5.5.** I did not exhaustively audit all sendmsg handlers in 7.3.6
for unbounded byte accumulation. The two known PF_PACKET instances are
fixed here.

## Phase 6: Local tree

**Step 6.1.** The buggy BUG_ON is present at net/socket.c:803.

**Step 6.2.** `git apply --check` of the upstream patch succeeds. It
applies cleanly.

**Step 6.3.** Neither this change nor an equivalent is present. The
specific known triggers (73e594c19b4f, 2cf81fc9505b1) are already in
this tree.

## Phase 7: Subsystem

- **Step 7.1.** net/socket.c is CORE: every socket user.
- **Step 7.2.** It is actively maintained. The PF_PACKET overflow bugs
  show this bug class is still being found.

## Phase 8: Impact and risk

**Step 8.1.** Affected users: all users.

**Step 8.2.** The trigger needs a separate return-value wrap bug in some
sendmsg handler. Historically those have been reachable by unprivileged
users through user namespaces with CAP_NET_RAW. No known remaining
trigger exists in 7.3.6.

**Step 8.3.** If triggered, the result is an oops (a host panic with
panic_on_oops), which is CRITICAL. After the fix, the same case returns
-EIO.

**Step 8.4.**
- **Benefit:** moderate. Defense in depth that turns an entire class of
  future sendmsg overflow bugs from a kernel crash into an -EIO.
- **Risk:** very low. Four lines, and they only run on a value that
  cannot occur legitimately in this tree.

## Phase 9: Synthesis

**Step 9.1.**

Evidence for:
- A user-reachable BUG_ON in the hottest socket syscall path.
- Two real, reproduced crashes through it in a single month.
- Written by the subsystem maintainer.
- Trivial and applies cleanly.
- Its safety rationale (fcc77d33a34c) holds in this tree.
- It also protects the VFS `new_sync_write()` BUG_ON.

Evidence against:
- No known live trigger remains in 7.3.6, because both PF_PACKET fixes
  are present. That makes this hardening rather than a fix for a
  currently reproducible bug.
- It went through net-next with no stable tag.

Unresolved: I could not prove that no other sendmsg handler in 7.3.6 can
wrap.

**Step 9.2.** Stable rules checklist:

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested? | PASS: trivially correct, in
mainline since v7.4-rc1 |
| 2 | Fixes a real bug that affects users? | PASS (borderline): the
crash is real and was demonstrated; the remaining exposure is latent |
| 3 | Important issue? | PASS: kernel BUG, host panic from user
namespace |
| 4 | Small and contained? | PASS: +4/-1, one function |
| 5 | No new features or APIs? | PASS |
| 6 | Applies to the local tree? | PASS: clean |

**Step 9.3.** It falls in no exception category. It is closest to the
commonly accepted "BUG_ON → WARN + error on a user-reachable path"
hardening.

**Step 9.4.** This removes a kernel crash point that userspace has
demonstrably reached twice recently. The change is tiny and essentially
free of risk, and its precondition (no socket AIO) is satisfied in 7.3.
Even though the known triggers are already fixed here, I lean toward
including it, because it prevents a crash for any future bug of the same
kind.

## Verification

- [Phase 1] Read the full upstream commit ee1972def665f with `git show`:
  tags are as listed, with no Reported-by, Fixes or Cc: stable.
- [Phase 2] Checked the diff against net/socket.c:798-808 in this tree:
  the context is identical. Confirmed `DEBUG_NET_WARN_ON_ONCE` is
  defined in include/net/net_debug.h:152/155.
- [Phase 2] `grep EIOCBQUEUED fs/read_write.c`: BUG_ONs at lines 494,
  596 and 829 exist in this tree.
- [Phase 3] `git blame -L 803,803 net/socket.c`: the line came from
  d8725c86aebaf (Al Viro, 2014).
- [Phase 3] `git merge-base --is-ancestor`: 73e594c19b4f, fcc77d33a34c,
  1b784140474e, 599bd19bdc4c and d8725c86aeba are all in HEAD.
- [Phase 3] `git describe --contains`: fcc77d33a34c is in v7.2-rc1,
  73e594c19b4f in v7.3-rc2, 2cf81fc9505b1 (TX_RING overflow) in
  v7.3-rc6, and ee1972def665f in v7.4-rc1.
- [Phase 3] Read the 2cf81fc9505b1 message: it describes a reproducer
  that hits this exact BUG on 7.3-rc4, with a CAP_NET_RAW panic risk.
- [Phase 3] MAINTAINERS: Willem de Bruijn is an M: of NETWORKING
  [SOCKETS], which includes net/socket.c.
- [Phase 4] `b4 dig -a`: a single v1 "[PATCH net-next]".
- [Phase 4] `b4 dig -m`: the thread is the patch plus the patchwork-bot
  applied notice only. No review discussion, no NAK, no stable
  nomination.
- [Phase 4] ~/stable-queue grep: this commit is in no queue or release.
  Both PF_PACKET trigger fixes are in several stable releases.
- [Phase 5] `git grep EIOCBQUEUED net/ drivers/net/ crypto/`: no sendmsg
  handler returns it. The algif hits are recvmsg-side.
- [Phase 5] `grep sock_sendmsg_nosec/__sock_sendmsg net/socket.c`:
  callers at lines 815, 838, 1266, 2281, 2710 and 2713.
- [Phase 6] `git format-patch | git apply --check` on v7.3.6: applies
  cleanly.
- UNVERIFIED: whether any other sendmsg handler in 7.3.6 can still wrap
  its return value to -529. I did not audit all of them exhaustively.

**YES**

 net/socket.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/socket.c b/net/socket.c
index ed89e3b130afd..e657038e66900 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -800,7 +800,10 @@ static inline int sock_sendmsg_nosec(struct socket *sock, struct msghdr *msg)
 	int ret = INDIRECT_CALL_INET(READ_ONCE(sock->ops)->sendmsg, inet6_sendmsg,
 				     inet_sendmsg, sock, msg,
 				     msg_data_left(msg));
-	BUG_ON(ret == -EIOCBQUEUED);
+	if (unlikely(ret == -EIOCBQUEUED)) {
+		DEBUG_NET_WARN_ON_ONCE(1);
+		ret = -EIO;
+	}
 
 	if (trace_sock_send_length_enabled())
 		call_trace_sock_send_length(sock->sk, ret, 0);
-- 
2.53.0

