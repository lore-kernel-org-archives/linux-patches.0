Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875300;
	b=pEnivQ0RkqMK9UQcsfUv6qiTra/Whklo5sXI+ma5i+hEJSK/ZCJ37laf6X3S/iOp5iOZ
	 TGtvg+CPiVIL29OHqekGGO0KHJ/M+X+ikxTdsC6qIbddn2TXrgYq8Auu6guTdtOxCQib8
	 Z+xG+1qWQZGmyjyLZHYVMvr6EgtoYAHIsduWwmAp1eq3zCf+t1F/N0sBADULeLe7fq7n8
	 c10L082nyDpPkgvSSSd4GqG2DK80npgRxd3mofxpilELl5Pw0b0lqF0AiK351flfpCVvE
	 vlNME3Pv9Ds0Z5vp5iwgVn09Y2vseYA7aqQnv6a6YWt7nShWbJY10B/A2evIuHGfgug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/YARme18+I09QXnvl/cPWbW8IAATaruKnYf47fDKUp8=;
	b=z5w9U1z5I+IoF/ogK58g/N7PiWJXUl7J2gSA62aNhdU9DBjSZQxIZS1p2jvWAZl8Adsq
	 yCpNSi3c8UQHPM6OVnMEjihMBMhm+AK4tqMjfQ+1WpPpbGj+bCws7druBmkjiaCWIlx/G
	 SL/eEpkS35OKRxUOKzfvTL+V3u5V9roYO2oBcJlaV6mDycfIhpLB+amEYE9QQEyZ7gXw6
	 8vXYckPLqai8LMqBpCYqCGaxi9S8pr7xvwG44u+R0qNN3d7l1tmHEp1kcfXNF444Cfq4z
	 sW07j5mUJ5GlXuKfoHCG4WY7qROr8jStdUMr6ZvRpynw1fi4fVXYK7mvcokiQqHFUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOSFErAn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C976074FA8;
	Mon, 21 Dec 2026 17:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOSFErAn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A411F000D9;
	Mon, 21 Dec 2026 17:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875299;
	bh=/YARme18+I09QXnvl/cPWbW8IAATaruKnYf47fDKUp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VOSFErAnFz6hPLWmTEVBb59O17LsKEySUOQSazU3lo4X1aEYiOH4NBFloVnO7uChc
	 MvtPvRR0f92NXiG5mT6BRmSxTmeqJTg8DEKjJt+r1bR3sQ79hKyr7kbsn+HUzQMMjP
	 FE0WQvcF39rHkfpO9AOuav8SafNvDFqM+lhZ1Yp6lO3j/oGqRHhtQl2vG9+r9FP8IT
	 Z+iJVlXD6rnjzrlSJjMoISI0XH14w2LTUNVfGbLNtIJh3FFnWS3XyUBTUvuk8qAh55
	 VakGt/h28sH73xHugVDixxgtjSDlJQgP+SnlAAeV6qEQU/akBAfc3ndApUE94ZIAlf
	 mQh+SdNfA5HWQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fang Xieyan <fangxy@xiaopeng.com>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>,
	jhs@mojatatu.com,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: sched: em_ipt: validate hook value from netlink
Date: Mon, 21 Dec 2026 12:07:38 -0500
Message-ID: <20261221171316.1184659-1143-sashal@kernel.org>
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

From: Fang Xieyan <fangxy@xiaopeng.com>

[ Upstream commit 94cea342e8915812b45f93c56e134041c7fdb4d7 ]

em_ipt_change() accepts the user-provided TCA_EM_IPT_HOOK value
without validating its range.

The value is later used in check_match() as "1 << im->hook".  A hook
value of 32 or greater causes undefined behavior and may undermine the
xt match hook-mask validation.  The value is also passed to
nf_hook_state_init() as a hook index.

Reject hook values outside the supported IPv4/IPv6 Netfilter hook
range after checking the required attributes, before loading the xt
match or allocating the match state.

Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: net: sched: em_ipt: validate hook value from netlink
(upstream 94cea342e8915)

**Tree:** v7.3.6 (`git describe HEAD`, Makefile 7.3.6)

### Phase 1: Commit message forensics
- **1.1** Record: subsystem `net: sched: em_ipt`; verb "validate", which
  means adding a missing input check. The commit rejects out-of-range
  `TCA_EM_IPT_HOOK` values from netlink.
- **1.2** Record: Reviewed-by Weibin Liu (same company as the author);
  Signed-off-by Fang Xieyan (author) and Dave Miller (applier). There is
  no Fixes:, Reported-by:, Link: or Cc: stable tag.
- **1.3** Record: The bug is a user-controlled u32 used as `1 <<
  im->hook` in `check_match()`. A value of 32 or more is undefined
  behaviour and can defeat the xt hook-mask validation. The value is
  also passed to `nf_hook_state_init()`.
- **1.4** Record: This is an explicit input-validation fix, not a hidden
  one.

### Phase 2: Diff analysis
- **2.1** Record: one file, `net/sched/em_ipt.c`, +3/-0, in
  `em_ipt_change()`. Single-file surgical change.
- **2.2** Record: Before, any u32 hook was accepted, stored in
  `im->hook` and shifted in `check_match()`. After, hook ≥
  `NF_INET_NUMHOOKS` (5) returns -EINVAL before the match is loaded or
  anything is allocated, so the error path leaks nothing.
- **2.3** Record: Category is a missing bounds check / UBSAN shift-out-
  of-bounds.
  - Hooks 32 and up cause UB in `1 << im->hook`.
  - Hooks 5..31 give a hook_mask with no bits in 0..4. That skips
    `addrtype_mt_check_hooks()` (verified at
    `net/netfilter/xt_addrtype.c:156-178`), which only tests bits for
    PRE_ROUTING, LOCAL_IN, POST_ROUTING and LOCAL_OUT.
  - `nf_hook_state.hook` is u8 (`include/linux/netfilter.h:79`), so the
    value is also truncated there.
- **2.4** Record: Obviously correct. Valid IPv4/IPv6 hooks are 0..4.
  `NF_INET_INGRESS` == `NF_INET_NUMHOOKS` == 5, and xt matches never use
  it. The `policy` match already insists on PRE_ROUTING (0). Regression
  risk is negligible: only nonsensical hook values are rejected.

### Phase 3: Git history
- **3.1** Record: The unvalidated hook comes from ccc007e4a746b (em_ipt
  introduction, v4.17 cycle). The addrtype path that reaches the shift
  with an arbitrary hook comes from 0c4231c784b4a (v5.3). Both are in
  this tree.
- **3.2** Record: no Fixes: tag. Functionally the bug dates from
  ccc007e4a746b and 0c4231c784b4a.
- **3.3** Record: em_ipt.c is quiet. The last local change is
  d7bf2ebebc2bd. There are no other mainline changes to
  `em_ipt.c`/`ematch.c` after 94cea342e8915, and no follow-up fixes.
  This is a standalone single patch.
- **3.4** Record: the author also has d6ec384c87cc8 (act_ife metadata
  length validation), a similar netlink-validation fix. The author is
  not the maintainer.
- **3.5** Record: no dependencies. `git diff v7.3.6 94cea342e8915~1 --
  net/sched/em_ipt.c` is empty, so the file is identical and the patch
  applies cleanly.

### Phase 4: Mailing list
- **4.1** Record: `b4 dig` found v1 only at
  https://patch.msgid.link/20261026090717.41597-1-fangxy@xiaopeng.com,
  with no later revisions. The netdev bot asked how the bug was found.
  The author replied that it came from automated scanning plus manual
  review, and that it **was reproduced**: with CONFIG_UBSAN_TRAP and
  UBSAN_SHIFT, a `basic` filter with an em_ipt addrtype rev 1 match and
  hook=42 gives an `Oops: invalid opcode` at `check_match.cold`. There
  were no NAKs or objections.
- **4.2** Record: Jamal, Jiri, Eric, Jakub, Paolo, Simon and Eyal Birger
  (the em_ipt author) were on Cc. Patchwork-bot shows it was applied to
  **netdev/net.git** (the fixes tree, not net-next).
- **4.3** Record: no external bug report beyond the author's reproducer.
- **4.4** Record: not part of a series.
- **4.5** Record: no stable-list discussion found; I did not run a
  separate stable lore search.

### Phase 5: Semantic analysis
- **5.1** Record: `em_ipt_change()`, which feeds `check_match()` and
  `em_ipt_match()`.
- **5.2–5.4** Record: The path is RTM_NEWTFILTER → `tc_new_tfilter` →
  classifier ematch tree → `tcf_em_validate` → `em_ipt_change`.
  `rtnetlink_rcv_msg` checks `netlink_ns_capable(..., CAP_NET_ADMIN)`
  (`net/core/rtnetlink.c:4041`), so root in an unprivileged user
  namespace can reach it.
- **5.5** Record: The `policy` match path already validates the hook
  (`policy_validate_match_data`). Only addrtype was open. In em_ipt the
  `in`/`out` devs are always set, so the bypassed addrtype interface
  check does not lead to a NULL dereference. The real impact is the UB /
  UBSAN trap.

### Phase 6: Local tree
- **6.1** Record: the buggy code is present unchanged in 7.3.6.
- **6.2** Record: clean apply (identical file).
- **6.3** Record: no earlier or alternative fix present.

### Phase 7: Subsystem
- **7.1** Record: net/sched ematch, peripheral to important. Needs
  CONFIG_NET_EMATCH_IPT, which distros typically build as a module.
- **7.2** Record: low activity; mature code.

### Phase 8: Impact and risk
- **8.1** Record: config-specific (em_ipt module), reachable from userns
  root.
- **8.2** Record: triggered by a crafted netlink message; deterministic,
  not a race.
- **8.3** Record: UB in the kernel. With UBSAN_TRAP it is an oops
  (reproduced). With UBSAN shift reporting plus panic_on_warn it is a
  panic. Otherwise an xtables hook-validation check is silently
  bypassed. Severity is MEDIUM: userspace-triggerable UB that fuzzers
  routinely hit.
- **8.4** Record: benefit is moderate, risk is very low (3-line early-
  return input check), so the ratio is favourable.

### Phase 9: Synthesis
**For:** userspace-reachable (userns) UB with a reproduced UBSAN oops;
validation-only change; applied through the net fixes tree; applies
cleanly; the bug has existed since v5.3.
**Against:** no real-world report; without UBSAN, practical impact is
limited to bypassing a check that has no harmful consequence in em_ipt.
**Unresolved:** I did not check iproute2 to confirm it never sends a
hook ≥ 5. The only valid xt hooks are 0..4, so this is low concern.

Stable rules:
1. Obviously correct: PASS.
2. Real bug: PASS (reproduced UBSAN trap).
3. Important: PASS at moderate severity (oops under UBSAN_TRAP,
   triggerable from userns).
4. Small: PASS (+3 lines).
5. No new feature: PASS.
6. Applies: PASS (identical file).

No exception category applies.

### Verification
- [Phase 1] `git show 94cea342e8915`: confirmed the tags listed above.
  No Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Read `em_ipt.c` in the tree: `check_match()` uses `1 <<
  im->hook`, `em_ipt_match()` calls `nf_hook_state_init(im->hook)`.
  `nf_hook_state.hook` is u8. `NF_INET_NUMHOOKS` = 5 =
  `NF_INET_INGRESS`.
- [Phase 2] Read `xt_addrtype.c`: `addrtype_mt_check_hooks` tests only
  hook bits 0, 1, 3 and 4; rev 1 uses `.check_hooks`; addrtype has no
  `.hooks` restriction.
- [Phase 3] `git blame` / `describe --contains`: ccc007e4a746b (v4.17
  cycle) and 0c4231c784b4a (v5.3).
- [Phase 3] `git merge-base --is-ancestor 94cea342e8915 v7.4-rc5`: it is
  in mainline 7.4-rc. No follow-up commits to em_ipt or ematch after it.
- [Phase 4] `b4 dig -a`: single v1. Thread mbox read: author reports a
  reproduced UBSAN_TRAP oops with hook=42; applied to netdev/net.git; no
  objections.
- [Phase 5] `net/core/rtnetlink.c:4041`:
  `netlink_ns_capable(CAP_NET_ADMIN)`, so userns-reachable.
- [Phase 6] `git diff v7.3.6 94cea342e8915~1 -- net/sched/em_ipt.c`:
  empty, so a clean apply.
- UNVERIFIED: iproute2's handling of the hook attribute, and any stable-
  list discussion.

This is a tiny, obviously correct check on netlink input. It removes
undefined behaviour that a user namespace can trigger, and the author
reproduced it as an oops under UBSAN_TRAP. It came in through the net
fixes tree and applies cleanly to 7.3.6.

**YES**

 net/sched/em_ipt.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/sched/em_ipt.c b/net/sched/em_ipt.c
index 3650117da47f1..26f1c4269a487 100644
--- a/net/sched/em_ipt.c
+++ b/net/sched/em_ipt.c
@@ -141,6 +141,9 @@ static int em_ipt_change(struct net *net, void *data, int data_len,
 	    !tb[TCA_EM_IPT_MATCH_DATA] || !tb[TCA_EM_IPT_NFPROTO])
 		return -EINVAL;
 
+	if (nla_get_u32(tb[TCA_EM_IPT_HOOK]) >= NF_INET_NUMHOOKS)
+		return -EINVAL;
+
 	nfproto = nla_get_u8(tb[TCA_EM_IPT_NFPROTO]);
 	switch (nfproto) {
 	case NFPROTO_IPV4:
-- 
2.53.0

