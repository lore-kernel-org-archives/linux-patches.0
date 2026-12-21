Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873361;
	b=Sz959rp3Yd5zlIPUu2w9fbwejha5VK1K+ePEEy54I7u2sk+KoVb2D2av+DVPCsfdHWwo
	 4Her8LcvEmAzzMAB+tuojBlMZQbU+yiCn3W7iWEikeAEHb6YUOb0tAtxKXeNm0YR5pgyT
	 u32/q3qIvewZuq8QP8m3SHPuyOM12y0POp8q/Nt8ePe6A6phy4JYVDXGr5qTO0jUS2G6o
	 P4Z3AiApyI45jfyh9qY3cpGdD8bgPjQAS7w0xP+89WWXQ5s41+SvfpqBp//cJ3WNyrIJ8
	 J69JSRCpqFBh34NpYyCTkaMmRFjFDEmm29wyCyuZ6FEGcay7ET3CFr1l7fwHPgtm6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xSzRJ9cBZ0PO27tC+e9MH4MHyRh3AwCGI2Va5CgHg3k=;
	b=sbINj+hzxi+IijqUAFbs4Uk82v/PPzi5hs0uCDHluzQsJUiEGFN1ig/ggzbHO+PVNWxH
	 zDneAop3oDqe+KS30d4tEF3bbw0cbngotRHe71BuwRK+w7kS6GKqUNwVDTV2T/NfajaZb
	 ueVe5CGgba7Mz0r5gLuWXGSgt7TXnRfHYeHU3A7m5oTANKYpIIWXJI+R94hHK+i8t+Cvz
	 mDPYMtLRbYViDb8E0nXRJbTgwOqZ14M9FVUMvYoxkg8aXPge06cJd9hPob2x3e1H5kdVb
	 Y7yi20HodUKPX1VAPHDBHjxU4iOgIwUo0J6C4bxaiikw6yTJn+1qYwSg382kJoFUuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9VhAO8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE12606BA79;
	Mon, 21 Dec 2026 17:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9VhAO8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D8C1F000D9;
	Mon, 21 Dec 2026 17:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873361;
	bh=xSzRJ9cBZ0PO27tC+e9MH4MHyRh3AwCGI2Va5CgHg3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O9VhAO8sBoOVCFEkCEN8z46+5Qii7f0F4iYsfifHjobYBAdBvKdqF1C9xzs57sanc
	 N9JpVx09k22AASmTqP62OiqrfbqYcnJflyMvjfPTBERYWSXOpslY16jYmvnirmhAm7
	 enrN9Q+xNX1xIcv9kWP9baA9IdcWuZTAh3S2InW2AOrrz+oA+wu9YldpgdTJXCbYq/
	 fq4Lc0rCjgQ5nF1TxhTZOkDS1NpBuQkVcTMrJR0zSI1GF9uSNex+536eyr9OZhNsLO
	 zs5FHkm4rjr81GIZh/9kOxuvncznPliNWT6Vza6z8ERaMIloTkTLILi8UE4YdjkjT+
	 pIAsWSH8pEcbQ==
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
Subject: [PATCH AUTOSEL 7.3] netfilter: nf_tables: use GFP_KERNEL_ACCOUNT
Date: Mon, 21 Dec 2026 11:50:05 -0500
Message-ID: <20261221171316.1184659-90-sashal@kernel.org>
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

[ Upstream commit e8609e8d56fb83e407098ffbe21c068fd5e6cbf9 ]

GFP_KERNEL_ACCOUNT is preferred these days for memcg, replace
GFP_KERNEL by GFP_KERNEL_ACCOUNT.

Just a few leftover in nft_ct and the pipapo set backend,
including alloc_percpu() calls.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e8609e8d56fb` to the checked-out v7.3.6 tree.** Five
allocations made during nftables configuration still omit the memory-
cgroup charge. Two of them allocate a pointer for every possible CPU, so
the accounting error grows with the machine’s CPU count. The patch
applies cleanly. I compiled both affected objects before and after
applying it and verified that all five allocator calls gained exactly
the accounting flag. [Upstream
commit](https://git.kernel.org/netdev/net-next/c/e8609e8d56fb)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `netfilter: nf_tables`. Verb `use`. The stated
intent is to apply `GFP_KERNEL_ACCOUNT` to remaining conntrack and
PIPAPO allocations. |
| 1.2 Tags | The sole trailer is `Signed-off-by: Pablo Neira Ayuso
<pablo@netfilter.org>`. There are no reporter, tester, reviewer,
acknowledgement, link, `Fixes`, or stable trailers. |
| 1.3 Body | The author identifies allocations left out of memcg
accounting, including `alloc_percpu()` calls. The message gives no
affected version, observed failure, reproducer, or test result. |
| 1.4 Hidden fix | The wording describes a preference, but the flags
have different behavior. The local allocation guide requires accounting
for untrusted allocations triggered from userspace. These five
allocations contribute to an nftables configuration’s memory footprint.
[Local allocation guidance](/home/sasha/linux-cve/Documentation/core-
api/memory-allocation.rst:53) |

### Phase 2 — Diff and allocation behavior

**2.1 Record:** Two files, four functions, five allocation sites.
`net/netfilter/nft_ct.c` changes by **+3/−2** and
`net/netfilter/nft_set_pipapo.c` by **+3/−3**. Total **+6/−5**.

**2.2 Record:**

| Function and allocation | Before → after |
|---|---|
| `nft_ct_timeout_parse_policy()` | The temporary netlink attribute-
pointer table uses the `kzalloc_objs()` default → explicitly requests
accounting. The parser frees the table before returning. |
| `nft_ct_timeout_obj_init()` | The protocol-specific timeout policy
uses plain `GFP_KERNEL` → requests accounting. The policy survives
successful initialization and is retained by the timeout object. |
| `pipapo_clone()` | The working copy’s per-CPU scratch-pointer
allocation uses `alloc_percpu()` → uses `alloc_percpu_gfp()` with
accounting. |
| `nft_pipapo_init()` | Both the initial match structure with its field
array and the per-CPU scratch pointers gain accounting. The separately
allocated scratch buffers were already charged. |

**2.3 Record:** This fixes resource accounting. `GFP_KERNEL_ACCOUNT`
adds `__GFP_ACCOUNT` to `GFP_KERNEL`. The local per-CPU allocator checks
that bit before charging the active non-root object cgroup. Its charge
includes the allocation size multiplied by `num_possible_cpus()`. [GFP
definitions](/home/sasha/linux-cve/include/linux/gfp_types.h:372) ·
[Per-CPU charge](/home/sasha/linux-cve/mm/percpu.c:1616) · [Charge size
calculation](/home/sasha/linux-cve/mm/percpu-internal.h:153)

**2.4 Record:** The change is surgical. Allocation sizes, ownership,
cleanup, locking, and packet evaluation are unchanged. A cgroup unable
to fund a charge can now encounter an allocation failure during
configuration. Each changed site already handles allocation failure.

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `7e0b2b57f01d` introduced both timeout allocations with
`GFP_KERNEL`, first released in v4.19. `3c4287f62044` introduced the
PIPAPO match allocation and both unaccounted per-CPU allocations, first
released in v5.6. Later commits `bf4afc53b77a` and `323bbfcf1ef8` made
the default GFP argument implicit. `76313d1a4aa9` changed the scratch-
pointer type. All five omissions are present at local HEAD. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. The introducing
diffs and release ancestry were checked directly. |
| 3.3 Related history | `33758c891479` established nftables accounting
to protect hosts running memcg-restricted containers. `69e687cea79f`
subsequently charged omitted objects, including PIPAPO lookup tables,
mapping tables, scratch buffers, and the clone header. Both commits are
ancestors of local HEAD. The candidate covers allocations those fixes
missed. |
| 3.4 Author | The local `MAINTAINERS` file names Pablo Neira Ayuso as a
Netfilter maintainer. He authored `69e687cea79f` and the adjacent
`x_tables` and `nfnetlink` accounting changes. [Netfilter
maintainers](/home/sasha/linux-cve/MAINTAINERS:18837) |
| 3.5 Dependencies | The adjacent changes affect other files. All
allocation interfaces used here exist in v7.3.6. The candidate compiled
on its own. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched **nf-next v3 3/8** by
patch ID. Its revision listing was incomplete, so I compared the
archived submissions. V2 dropped the change to
`nft_ct_tmpl_alloc_pcpu()`. V3 added the two PIPAPO per-CPU sites. The
later net-next posting has the same patch ID as v3 and the commit. I
found no patch-specific objection or stable nomination in the retrieved
threads. [Initial posting](https://lore.kernel.org/netfilter-
devel/20260821143827.183963-3-pablo@netfilter.org/) ·
[v2](https://lore.kernel.org/netfilter-
devel/20260903113413.1122606-3-pablo@netfilter.org/) ·
[v3](https://lore.kernel.org/netfilter-
devel/20260907185552.1422008-3-pablo@netfilter.org/) |
| 4.2 Reviewers | `b4 dig -w` identified Pablo and `netfilter-
devel@vger.kernel.org` on the matched posting. Independent review or
testing was not documented in the messages I retrieved. |
| 4.3 Bug report | There is no linked report or named reporter. I could
not verify a production incident or an affected-user count. |
| 4.4 Series context | The net-next cover letter describes a broader
Netfilter memcg accounting effort. This patch was forwarded as 4/8. Its
two files can be changed independently of the other patches. [Cover lett
er](https://lore.kernel.org/netdev/20260911084437.1838161-1-
pablo@netfilter.org/) · [Forwarded
patch](https://lore.kernel.org/netfilter-
devel/20260911084437.1838161-5-pablo@netfilter.org/) |
| 4.5 Stable discussion | List-filtered searches for the candidate
subject and PIPAPO accounting found no stable-specific nomination,
objection, or reason to exclude it. Archive access was intermittent, so
this finding is limited to the messages retrieved. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `nft_ct_timeout_parse_policy()`,
`nft_ct_timeout_obj_init()`, `pipapo_clone()`, and `nft_pipapo_init()`.
|
| 5.2 Callers | The timeout object’s `.init` callback calls the policy
parser. Both generic and AVX2 PIPAPO set types use `nft_pipapo_init()`.
`pipapo_maybe_clone()` calls `pipapo_clone()` when insertion,
deactivation, or an update walk needs a working copy. |
| 5.3 Callees | The timeout paths parse nested attributes, call the
protocol’s `nlattr_to_obj` callback, and retain the initialized policy.
PIPAPO initialization publishes the match structure. Cloning allocates
the per-CPU pointers before constructing the working tables. [Timeout
implementation](/home/sasha/linux-cve/net/netfilter/nft_ct.c:844) ·
[Clone](/home/sasha/linux-cve/net/netfilter/nft_set_pipapo.c:1431) ·
[Set initialization](/home/sasha/linux-
cve/net/netfilter/nft_set_pipapo.c:2282) |
| 5.4 Reachability | Netlink delivers the configuration request
synchronously to `nfnetlink_rcv()`. Its batch dispatcher reaches the
nftables object, set, and element callbacks. The sender needs
`CAP_NET_ADMIN` in the user namespace owning the socket’s network
namespace. These allocations occur during ruleset configuration, outside
packet lookup. [Capability check](/home/sasha/linux-
cve/net/netfilter/nfnetlink.c:659) · [Namespace
scope](/home/sasha/linux-cve/net/netlink/af_netlink.c:899) |
| 5.5 Similar code | The generic nftables set and object allocations
already request accounting. `nft_counter` uses the same
`alloc_percpu_gfp(..., GFP_KERNEL_ACCOUNT)` pattern. PIPAPO already
charges its larger scratch buffers and lookup tables. [Counter
allocation](/home/sasha/linux-cve/net/netfilter/nft_counter.c:72) ·
[PIPAPO scratch allocation](/home/sasha/linux-
cve/net/netfilter/nft_set_pipapo.c:1221) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. Both target files match the candidate’s parent byte-for-
byte. All five original allocation expressions are present. |
| 6.2 Backport difficulty | `git apply --check --index` passed. The
unchanged upstream diff also applied to a temporary copy and compiled
with `CONFIG_MEMCG`, `CONFIG_SMP`, `CONFIG_NF_TABLES`, `CONFIG_NFT_CT`,
and `CONFIG_NF_CONNTRACK_TIMEOUT` enabled. No adjustment is required. |
| 6.3 Equivalent fixes | The earlier accounting commits are present.
Inspection of the five live allocation expressions confirms that none
receives the candidate’s charge through its existing flags or helper
default. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** The affected subsystem is the
nftables configuration path for conntrack timeout objects and PIPAPO
sets. Its impact is specific to users of those facilities. |
| 7.2 Activity | The latest 20 local `net/netfilter` commits include
nftables, flowtable, conntrack, and IPVS fixes. Recent history in the
two target files includes PIPAPO transaction recovery and timeout-object
lifetime fixes. Neither resolves the accounting omission. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using kernel memory accounting where a non-
root cgroup configures nftables timeout objects or PIPAPO sets. The
timeout path additionally depends on conntrack timeout support. |
| 8.2 Trigger | Ordinary creation of the relevant object or set, or a
PIPAPO modification that needs a clone. The omission is deterministic
and requires namespace-scoped network administration privileges.
Deployment frequency is unverified. |
| 8.3 Severity | **MEDIUM.** The verified consequence is that the
cgroup’s recorded and limited memory usage omits these allocations. The
persistent cost grows with object count, and the per-CPU portion also
grows with possible CPU count. A crash, host OOM, or privilege
escalation attributable to these five sites was not established. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The patch
restores enforcement of an existing resource limit. The main
compatibility effect is that a ruleset operation near its cgroup limit
can now face reclaim or allocation failure for memory it previously
obtained without a charge. [Memory-limit semantics](/home/sasha/linux-
cve/Documentation/admin-guide/cgroup-v2.rst:1403) |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the verified accounting
gap, its persistence across object lifetimes, the per-CPU cost, the
established nftables accounting policy, and the clean build and apply
checks. The evidence limiting urgency is that the larger PIPAPO buffers
are already charged and no incident was documented. Runtime behavior
under a constrained cgroup and the magnitude in production remain
unmeasured.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Source inspection, two
target-object builds, and a before/after compiled-code comparison
verified the flag change at all five calls. Testing was compile-time. |
| Fixes a real user-affecting bug | **PASS** | Memory allocated by
reachable nftables configuration operations escapes the intended cgroup
charge. |
| Important issue | **PASS** | The omission weakens enforcement of a
configured memory limit. This is a resource-isolation issue of medium
severity. |
| Small and contained | **PASS** | +6/−5 across two Netfilter files, 53
diff lines including context and headers. |
| No new feature or API | **PASS** | All accounting and allocator
interfaces already exist in the target. |
| Applies to this tree | **PASS** | Exact preimages, clean indexed apply
check, and successful isolated build on v7.3.6. |

**9.3 Record:** No device-ID, quirk, device-tree, build, or
documentation exception applies. The ordinary correctness-fix criteria
cover this patch.

**9.4 Record:** The independently verified effect on cgroup accounting
justifies backporting the upstream patch unchanged to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, HEAD, Makefile version, and `git
describe`. Located the exact upstream subject with path-limited history
and read the full commit message and trailers. |
| 2 | Read `git show --numstat`, every hunk, the surrounding functions,
and the slab, GFP, and per-CPU helper definitions. Confirmed five flag
changes and existing failure handling. |
| 3 | Ran line-limited `git blame`, inspected the original and
intervening diffs, and checked release-tag and HEAD ancestry with `git
merge-base --is-ancestor`. Reviewed path-limited file, author, function,
and accounting history and the Netfilter `MAINTAINERS` entry. |
| 4 | Ran `b4 dig` in match, revisions, recipients, and mbox modes.
Direct web access failed and the mbox fetch returned HTTP 503. Recovered
the messages with read-only `lei` queries, compared revision diffs and
patch IDs, and read the forwarded cover letter and thread. Some direct
stable-archive queries failed or timed out. Successful list-filtered
searches returned no matching discussion. |
| 5 | Semcode was unavailable. Used local source searches and function-
body inspection to trace synchronous netlink delivery, the privilege
check, callback registrations, clone callers, allocator hooks, and
sibling accounting patterns. |
| 6 | Compared HEAD with the candidate parent for both files and ran
`git apply --check --index`. Built patched and unpatched x86-64 objects
with the relevant options enabled. `objdump` comparison found exactly
five changed allocator flag arguments, each differing only by the
accounting bit. The temporary build was removed. |
| 7 | Read the Netfilter Kconfig, Makefile, maintainer entry, and latest
20 path-limited subsystem commits to verify scope and activity. |
| 8 | Checked the per-CPU size formula, slab and per-CPU charging
conditions, object lifetimes, and cgroup `memory.max` documentation.
Runtime impact and incident frequency remain unverified. |
| 9 | Checked the local stable rules, upstream ancestry, patch size, and
`checkpatch.pl` result. Checkpatch produced no diagnostics. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7) |

**YES**

 net/netfilter/nft_ct.c         | 5 +++--
 net/netfilter/nft_set_pipapo.c | 6 +++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/net/netfilter/nft_ct.c b/net/netfilter/nft_ct.c
index 9dbf127df9c81..3c4c2faa73984 100644
--- a/net/netfilter/nft_ct.c
+++ b/net/netfilter/nft_ct.c
@@ -848,7 +848,8 @@ nft_ct_timeout_parse_policy(void *timeouts,
 	struct nlattr **tb;
 	int ret = 0;
 
-	tb = kzalloc_objs(*tb, l4proto->ctnl_timeout.nlattr_max + 1);
+	tb = kzalloc_objs(*tb, l4proto->ctnl_timeout.nlattr_max + 1,
+			  GFP_KERNEL_ACCOUNT);
 
 	if (!tb)
 		return -ENOMEM;
@@ -934,7 +935,7 @@ static int nft_ct_timeout_obj_init(const struct nft_ctx *ctx,
 	}
 
 	timeout = kzalloc(sizeof(struct nf_ct_timeout) +
-			  l4proto->ctnl_timeout.obj_size, GFP_KERNEL);
+			  l4proto->ctnl_timeout.obj_size, GFP_KERNEL_ACCOUNT);
 	if (timeout == NULL) {
 		ret = -ENOMEM;
 		goto err_proto_put;
diff --git a/net/netfilter/nft_set_pipapo.c b/net/netfilter/nft_set_pipapo.c
index 978bb0c011068..a40f9d952184c 100644
--- a/net/netfilter/nft_set_pipapo.c
+++ b/net/netfilter/nft_set_pipapo.c
@@ -1441,7 +1441,7 @@ static struct nft_pipapo_match *pipapo_clone(struct nft_pipapo_match *old)
 	new->field_count = old->field_count;
 	new->bsize_max = old->bsize_max;
 
-	new->scratch = alloc_percpu(*new->scratch);
+	new->scratch = alloc_percpu_gfp(*new->scratch, GFP_KERNEL_ACCOUNT);
 	if (!new->scratch)
 		goto out_scratch;
 
@@ -2298,14 +2298,14 @@ static int nft_pipapo_init(const struct nft_set *set,
 	if (field_count > NFT_PIPAPO_MAX_FIELDS)
 		return -EINVAL;
 
-	m = kmalloc_flex(*m, f, field_count);
+	m = kmalloc_flex(*m, f, field_count, GFP_KERNEL_ACCOUNT);
 	if (!m)
 		return -ENOMEM;
 
 	m->field_count = field_count;
 	m->bsize_max = 0;
 
-	m->scratch = alloc_percpu(struct nft_pipapo_scratch *);
+	m->scratch = alloc_percpu_gfp(struct nft_pipapo_scratch *, GFP_KERNEL_ACCOUNT);
 	if (!m->scratch) {
 		err = -ENOMEM;
 		goto out_scratch;
-- 
2.53.0

