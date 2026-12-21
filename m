Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874831;
	b=2yoDQ40Ka3ZQZDPuhkPhta6zhORpJ/5enehvgUVFR6JTI1zRWJdhgB+jOrwYsLAYuWi7
	 J49OCO9Tk+pZ5cp421JT9Y72Xy9tnCvCgt1aMqk2eNll0lX3Kc6hDxmXQi41EOOrzQUwo
	 ksIUrcGLLuoogtc0YSLUQw5aF7R4UMbXZykcNdI8APoQFe6Kqdz6biG8A9tHyZtxXDePd
	 uRn7W/woWzGVIGJ+szmVeTao2YR1KvK5QQd1NhgnZBzZUo0UYwu2FvEUOZ/CaTEBb2gxo
	 yNQUnHoEgQf+cARUsG15zqA6PutHHgqeDAXABXwS9/6jz8OHMffCLQC2McwJUbfHVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1obtnU8ussIOfFTzPmsa7nX++AJXjofBKIkDBpoMsD0=;
	b=t8l9uQnIm5IAvxkemO1Zy/SiL3dolIXJ1QGQOKKnoNGqePCHjTHBbGJbMNWrNf9FnSgF
	 eSYCOSbgfv4RSBAkosImfiMyUFpxvCXArmLRzxS2RPhqILHxIAUWL/+CIQtZZ8kIErVG9
	 ZCtANucM29WTlv6Qc/3K/7o5KJtcevfJCdw0GTyiJyMIJ9mdsMBSvQEMTMc9t/nTVbzIw
	 rVV76+bTGFDlb0azaRM98A3Kj3qvdyeh52ZyDY+vUHGz3yyISLq72nYtUhL8xtD2u34tr
	 ZKi5NpHE4WyJWybBEOrLBJq8qoVaPdkEj9w3b8nmTlqwBalntq7L9mFyWzMvPsWDOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRpxRqc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A0960726CD;
	Mon, 21 Dec 2026 17:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRpxRqc+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888631F000DA;
	Mon, 21 Dec 2026 17:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874831;
	bh=1obtnU8ussIOfFTzPmsa7nX++AJXjofBKIkDBpoMsD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aRpxRqc+gpUs0F1mZPrxJYw7ZsmtQeXSS960YNAkrNL88MHL1uTSrrKt77cFNu5hc
	 1/sYiiVasMdbPFR+1apvUqGd5Y+rkgnbyPTTCFKCI1iDthA7bW420Ug40Ir4M5EFvF
	 W5hoG8boEHRARwBsTDwVvSm8/qGK7rXmtEt67u8hi9lZINaDauPxgHl0IV8QrPyc5F
	 0SX9XEI3KDXn34xqkR7uPqEY1goIkux32Y8cIKgBDr5yIK70z2z6XuXkfdZ90hDqDL
	 1CHhctPjYGUOpCRLjqyjTVbTi6GyLPX2Oac/RiZac7NAayW9xakTMLIJdv4L5Nma2z
	 4n+huYbRXPfZw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>,
	kadlec@netfilter.org,
	fw@strlen.de,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] netfilter: conncount: use GFP_KERNEL_ACCOUNT
Date: Mon, 21 Dec 2026 12:03:20 -0500
Message-ID: <20261221171316.1184659-885-sashal@kernel.org>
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

From: Pablo Neira Ayuso <pablo@netfilter.org>

[ Upstream commit 0e28586ee444ae85513c09a7a211483c540df9f5 ]

GFP_KERNEL_ACCOUNT is preferred these days for memcg, replace
GFP_KERNEL by GFP_KERNEL_ACCOUNT.

Allocate the internal nf_conncount datastructure via
GFP_KERNEL_ACCOUNT.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0e28586ee444` to the checked-out v7.3.6 tree.** Each xtables
`connlimit` match allocates a private connection-counting table that
lives until the match is destroyed. Open vSwitch also allocates one
during network-namespace setup. On this tree, those allocations omit the
memory-cgroup charge. In the x86-64 configuration I built, each request
was **4,184 bytes**. The patch applies cleanly, and the only change in
the compiled initializer is the accounting flag. [Allocation
site](/home/sasha/linux-cve/net/netfilter/nf_conncount.c:695) · [Kernel
allocation guidance](/home/sasha/linux-cve/Documentation/core-
api/memory-allocation.rst:53)

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `netfilter: conncount`. The action is
  “use `GFP_KERNEL_ACCOUNT`” for the internal conncount allocation.
- **1.2 Record:** The sole trailer is `Signed-off-by: Pablo Neira Ayuso
  <pablo@netfilter.org>`. The commit identifies no reporter, tester,
  independent reviewer, `Fixes:` target, link, or stable nomination.
- **1.3 Record:** The author describes the allocation flag and gives
  memcg accounting as the reason. The message supplies no incident,
  crash, reproducer, or affected version. [Posted
  patch](https://lists.openwall.net/netdev/2026/09/11/149)
- **1.4 Record:** The understated wording covers a correctness fix. The
  local allocator defaults to `GFP_KERNEL`, while the kernel’s
  allocation guide calls for charging untrusted userspace-triggered
  allocations. The xtables caller makes the omission concrete. [Default
  allocation flag](/home/sasha/linux-cve/include/linux/gfp.h:18) ·
  [xtables caller](/home/sasha/linux-
  cve/net/netfilter/xt_connlimit.c:98)

## Phase 2 — Diff

- **2.1 Record:** One file, `net/netfilter/nf_conncount.c`, one
  insertion and one deletion. The single hunk modifies
  `nf_conncount_init()`.
- **2.2 Record:** After validating the key length, the initializer
  previously called `kvzalloc_obj(*data)`. It now passes
  `GFP_KERNEL_ACCOUNT`. Allocation failure still returns
  `ERR_PTR(-ENOMEM)`. Successful allocation proceeds to the same root
  and work-item initialization. [Initializer](/home/sasha/linux-
  cve/net/netfilter/nf_conncount.c:685)
- **2.3 Record:** The defect is missing kernel-memory accounting.
  `GFP_KERNEL_ACCOUNT` adds `__GFP_ACCOUNT` to `GFP_KERNEL`, charging
  the allocation to the active cgroup context when accounting is
  enabled. `kvzalloc` supplies zeroing in both cases. [GFP
  definition](/home/sasha/linux-cve/include/linux/gfp_types.h:372) ·
  [Zeroing allocation](/home/sasha/linux-cve/include/linux/slab.h:1359)
- **2.4 Record:** The change is surgical. Its behavioral consequence is
  that a cgroup’s memory limit can now affect this setup allocation.
  Both direct callers handle allocation failure. The compiled
  initializer has identical control flow before and after the patch.
  [xtables error handling](/home/sasha/linux-
  cve/net/netfilter/xt_connlimit.c:98) · [Open vSwitch error
  handling](/home/sasha/linux-cve/net/openvswitch/conntrack.c:1621)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the current `kvzalloc_obj` line to
  `eae341ecfc24`, first present in v7.2-rc1. The accounting omission is
  older. `625c556118f3` introduced the shared backend with
  `kmalloc(sizeof(*data), GFP_KERNEL)` in the v4.16 cycle. Its diff also
  shows that the predecessor in `xt_connlimit` used `GFP_KERNEL`. Both
  commits are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. I verified the backend’s
  origin from blame, the introducing diff, and release ancestry.
- **3.3 Record:** Recent file history includes per-instance locks,
  sequence counters, garbage collection, and tuple-comparison fixes. The
  candidate belongs to a wider accounting series. Its one hunk applies
  independently.
- **3.4 Record:** Pablo Neira Ayuso is a listed Netfilter maintainer.
  His adjacent commits changed allocation flags in x_tables, nfnetlink,
  nf_tables, synproxy, sysctl, and NAT. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:18837) · [Series cover
  letter](https://lists.openwall.net/netdev/2026/09/11/154)
- **3.5 Record:** No prerequisite is missing. The local tree has the
  allocation helper, its explicit-flags form, and the flag itself. The
  isolated build used this patch alone.

## Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the patch by patch ID. The recovered
  submissions were v1 **10/10** on August 21, v2 **7/8** on September 3,
  and v3 **7/8** on September 7. All three contain the same conncount
  change. The September 11 net-next posting also matches. I found no
  conncount-specific objection, requested change, or independent test in
  the recovered messages. [Original v3
  submission](https://lore.kernel.org/netfilter-
  devel/20260907185552.1422008-7-pablo@netfilter.org/) · [Net-next
  posting](https://lists.openwall.net/netdev/2026/09/11/149)
- **4.2 Record:** `b4 dig -w` identified Pablo and `netfilter-
  devel@vger.kernel.org`. The net-next posting also copied `netdev` and
  Netfilter maintainer Florian Westphal. The recipient lists establish
  who received it. I found no independent review endorsement. [Posting
  headers](https://lists.openwall.net/netdev/2026/09/11/149)
- **4.3 Record:** There is no linked bug or reporter to follow. I could
  not verify a production incident or a count of affected users.
- **4.4 Record:** The cover letter describes a group of Netfilter memcg-
  accounting changes. The other patches edit separate allocation sites.
  [Cover letter](https://lists.openwall.net/netdev/2026/09/11/154)
- **4.5 Record:** I could not verify a stable-specific nomination or
  objection. The direct stable archive search returned HTTP 403, the
  alternate b4 query returned 404, and the indexed search produced no
  relevant stable discussion.

## Phase 5 — Code semantics

- **5.1 Record:** `nf_conncount_init()` is the only modified function.
- **5.2 Record:** A tree-wide C call-site search found two direct
  callers. `connlimit_mt_check()` allocates state per xtables match.
  `ovs_ct_limit_init()` allocates state per network namespace when Open
  vSwitch conntrack and conncount support are active.
  [xtables](/home/sasha/linux-cve/net/netfilter/xt_connlimit.c:78) ·
  [Open vSwitch](/home/sasha/linux-cve/net/openvswitch/conntrack.c:1600)
- **5.3 Record:** The initializer allocates the object, initializes 256
  roots, obtains a hash seed, and initializes GC work.
  `nf_conncount_destroy()` disables the work, destroys the trees, and
  calls `kvfree(data)`. The omitted charge therefore lasts for the
  object’s lifetime. [Object layout](/home/sasha/linux-
  cve/net/netfilter/nf_conncount.c:35) ·
  [Destruction](/home/sasha/linux-cve/net/netfilter/nf_conncount.c:736)
- **5.4 Record:** IPv4 and IPv6 table replacement validate each match
  through `xt_check_match()`, which invokes its `checkentry` callback.
  The Open vSwitch per-net callback calls `ovs_ct_init()`, then
  `ovs_ct_limit_init()`. Both are setup paths. Packet processing uses
  the previously allocated state. [xtables dispatch](/home/sasha/linux-
  cve/net/netfilter/x_tables.c:563) · [Open vSwitch per-net
  setup](/home/sasha/linux-cve/net/openvswitch/datapath.c:2711)
- **5.5 Record:** The enclosing xtables table allocation already uses
  `GFP_KERNEL_ACCOUNT`. Native nftables connlimit also charges its
  separately allocated list during initialization. The candidate covers
  the shared backend object only. Packet-path tuple and tree-node
  allocations are separate sites. [xtables table](/home/sasha/linux-
  cve/net/netfilter/x_tables.c:1278) · [Native nftables
  list](/home/sasha/linux-cve/net/netfilter/nft_connlimit.c:74) ·
  [Packet-path allocations](/home/sasha/linux-
  cve/net/netfilter/nf_conncount.c:465)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The uncharged allocation is present at line 695.
  [Local source](/home/sasha/linux-cve/net/netfilter/nf_conncount.c:695)
- **6.2 Record:** The working file, `HEAD` blob, and candidate parent
  blob all matched `4292c3d9addde`. `git apply --check --index` passed.
  Applying the candidate in an isolated copy produced the expected
  `eca7a8d330ce6` blob. No adjustment is required.
- **6.3 Record:** I found no equivalent local fix. The file-history
  search’s “accounting” hit, `35d8deb80c30`, concerns counting network
  connections. The allocation itself still uses the default flags.

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT.** This is Netfilter connection-counting
  infrastructure shared with Open vSwitch. The affected population is
  limited to configurations and operations that instantiate this object.
  [Netfilter build selection](/home/sasha/linux-
  cve/net/netfilter/Makefile:81) · [Open vSwitch configuration
  guard](/home/sasha/linux-cve/net/openvswitch/conntrack.c:2045)
- **7.2 Record:** The local 20-commit Netfilter history shows active
  maintenance across conntrack, flowtables, nftables, and IPVS. The
  file-specific history independently establishes that this allocation
  policy predates the recent work.

## Phase 8 — Impact and risk

- **8.1 Record:** The users who benefit are those relying on kernel-
  memory accounting for cgroups whose tasks configure xtables connlimit
  matches or initialize the affected Open vSwitch namespace state.
- **8.2 Record:** The charge is omitted on each qualifying
  initialization, without a race or traffic prerequisite. Legacy rule
  configuration requires `CAP_NET_ADMIN` in the relevant user namespace.
  Network-namespace creation has its own namespace-relative capability
  check. A host-unprivileged process can consequently reach the relevant
  setup where namespace policy grants those capabilities. Deployment
  frequency is unverified. [IPv4 capability check](/home/sasha/linux-
  cve/net/ipv4/netfilter/ip_tables.c:1618) · [IPv6 capability
  check](/home/sasha/linux-cve/net/ipv6/netfilter/ip6_tables.c:1632) ·
  [Namespace capability check](/home/sasha/linux-
  cve/kernel/nsproxy.c:221)
- **8.3 Record:** **MEDIUM.** The verified failure is under-accounting
  of resident kernel memory against the active cgroup’s budget. The
  x86-64 build requested 4,184 bytes per object, so the omission grows
  with the number of live objects. I found no evidence of a crash, host
  OOM, or data corruption attributable to this site. [Memory-controller
  limit semantics](/home/sasha/linux-cve/Documentation/admin-
  guide/cgroup-v2.rst:1403)
- **8.4 Record:** **Moderate benefit, low regression risk.** The patch
  restores enforcement for a repeatable allocation with a lifetime
  controlled by configuration. The main compatibility consequence is
  that setup under a tight memory limit can encounter allocation
  failure. Both callers already propagate the error and unwind their
  preceding setup.

## Phase 9 — Stable decision

- **9.1 Record:** The case for backporting rests on a verified
  accounting omission, two reachable callers, existing error handling,
  an exact source match, and a successful build. The limiting evidence
  is the absence of a verified field incident or live memcg test. The
  resource-accounting defect is directly visible in the code and
  compiled allocator arguments.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both versions compiled.
Disassembly and compile-time assertions verified the exact allocator
flag change. Testing was at object-code level. |
| Fixes a real user-affecting bug | PASS | A persistent allocation made
on behalf of a cgroup omits its charge. |
| Important issue | PASS | The omission weakens enforcement of a
configured memory limit and accumulates across live instances. |
| Small and contained | PASS | One allocation argument in one function.
|
| No new feature or API | PASS | Uses existing allocator and memcg
behavior. |
| Applies to this tree | PASS | Exact preimage, successful apply check,
and successful patched-object build. |

- **9.3 Record:** No exception category applies. This qualifies as a
  resource-accounting correction.
- **9.4 Record:** Backport the individual commit to v7.3.6. Its benefit
  is independent of the other Netfilter accounting patches.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject with a path-limited Git search. `git show -s
--format=fuller` verified the author, body, and sole trailer. |
| 2 | Compared the supplied blobs and checked `git show --numstat`. Read
the local initializer, `default_gfp`, `kvzalloc_obj`, `kvzalloc`, and
`GFP_KERNEL_ACCOUNT`. Together they establish the one-line scope,
retained zeroing, and added charge. |
| 3 | Ran line-limited blame, inspected both historical diffs, and
checked ancestry against `HEAD` and release boundaries. Path-limited
file, function, and author histories established the related changes.
`MAINTAINERS` confirmed the author’s role. |
| 4 | Ran `b4 dig` by hash and with `-a`, `-w`, and `-m`. The initial
lookup encountered HTTP 503. The retry recovered a patch-ID match.
Compared the three archived hunks, v3 mailbox, net-next posting, and
cover letter. The direct stable-list check remained inconclusive. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection for
both callers, callback registration, permission checks, allocation and
destruction, sibling allocations, and the separate packet path. |
| 6 | Checked `git describe`, `HEAD`, Makefile version, working-file
hash, both commit blobs, the index-aware apply check, and local file
history. All source-applicability checks passed. |
| 7 | Checked Kconfig, Makefile selections, Open vSwitch guards, and the
20 most recent path-limited Netfilter commits. |
| 8 | Read the slab and page charging paths and cgroup documentation.
Built baseline and patched `nf_conncount.o` in an isolated x86-64 copy
with `CONFIG_MEMCG=y` and `CONFIG_NETFILTER_CONNCOUNT=y`. Initial
partial-checkout builds lacked build-support headers. After restoring
them, both builds passed. `objdump` showed a 4,184-byte request and a
single changed immediate, `0xdc0` to `0x400dc0`. Compile-time assertions
verified that the difference is exactly `__GFP_ACCOUNT`. |
| 9 | Compared the findings with the checked-out stable rules. Live
memcg behavior, deployment frequency, a production incident, and a
stable-list endorsement remain unverified. None is assumed in the
decision. |

**YES**

 net/netfilter/nf_conncount.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_conncount.c b/net/netfilter/nf_conncount.c
index 4292c3d9addde..eca7a8d330ce6 100644
--- a/net/netfilter/nf_conncount.c
+++ b/net/netfilter/nf_conncount.c
@@ -692,7 +692,7 @@ struct nf_conncount_data *nf_conncount_init(struct net *net, unsigned int keylen
 	    keylen == 0)
 		return ERR_PTR(-EINVAL);
 
-	data = kvzalloc_obj(*data);
+	data = kvzalloc_obj(*data, GFP_KERNEL_ACCOUNT);
 	if (!data)
 		return ERR_PTR(-ENOMEM);
 
-- 
2.53.0

