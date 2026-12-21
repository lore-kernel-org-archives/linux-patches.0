Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873384;
	b=suMuw6SKQslUvBFuvdBcGNpk6c7SMMjeV+NsHbQ9plfJiHsAY9zwZugXOoeWwDDpHPN4
	 o5ccMthBrDFag3DHhOdNoDhS0dtdUmDHa29R9yIwiWqE3v9iDrB6+57OlenoD89nDI7/k
	 yG80jBuBttkSkBXaBcSotKbi+1m/TzhBJPM3zTGjPuOaLvdeZkGs5oep+THB5Ge/PpAGV
	 qbWx6KorLYU9BqZF3dLmu/GsSdmi7d1/M2R/flCmiDDH/fkYJVf8A/ukGWszW0gclDtNC
	 8dVmPHEwYSJpIIGcmfOz4lPkRzhQttSruNbLmUSbmeTCIiAh9YZH9ZrzMQvc2ZXfNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LbGCViy8RDLoLOAsXdQxTIMqJhud+U70pvDGHg1eYNM=;
	b=DETPgbAXrKh//7w683V8QAMD1DkKCUGw9qwxGBqgpVPyoMDnutDMgRH1Fm+ZaK1l+XPm
	 7gGsDJ3YNSxy4WgllF8OQEPL34B9goHiZejMMjvtwsy8L8FyiAWUxCgenCn/dLSW5VMoF
	 /cwImqMSd98rYtnsmJP7NaYo1QaBrNLKTZ3Om3Ok0H5EdVvXRAtqGFgVLHxHru+nA2JJs
	 39edRtwlcJj+lOVbmevF3z4Q6G1ijj5FxfKGHbS/Qe03CNVSngxKd3rB18TG4BgA/6FIL
	 SRgxJ4LuOXJY+Xf+i/QzLhN0t2VKA9aACzE7mN947hKSfVh41n1C1GiBLq+W0+W1Emg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3sSlXKx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F296606DA57;
	Mon, 21 Dec 2026 17:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3sSlXKx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4AB1F00ACA;
	Mon, 21 Dec 2026 17:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873384;
	bh=LbGCViy8RDLoLOAsXdQxTIMqJhud+U70pvDGHg1eYNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j3sSlXKx+M3PQSl+83L17Cn7ZeHA3c20Yn1peYTp+uvL+/hHvyqsypWwakk/mrDTr
	 UinuTnyPku06M3IR8gHQwn/j/B0xUhnMw4S8WpZvVO3VX92NCJ8/QdxyIvpwQcnENy
	 Z6Hqo5cQO/44EETe0t5wuiXScC0kT/bRAbWZSewHpADm8ZkdTpDqLupP6XMLpUMWCX
	 QHJn5jfCYioSIVbQDeRFjV9cs8/IBsFG8BwhSQL9GTfQzxlHZ7m2T1+V78TeTPnHAw
	 A2Pfl7SAhxL93HXfOdb8b5hy+gVMR1R8ijplEuejMBlPkcsmyYKQNIgosnGsBiFoh+
	 H8L1vEE7nOfXg==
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
Subject: [PATCH AUTOSEL 7.3] netfilter: nfnetlink: use GFP_KERNEL_ACCOUNT
Date: Mon, 21 Dec 2026 11:50:17 -0500
Message-ID: <20261221171316.1184659-102-sashal@kernel.org>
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

[ Upstream commit ef2344e67c0cfa4add7edba89881e9ccddad31c0 ]

GFP_KERNEL_ACCOUNT is preferred these days for memcg, replace
GFP_KERNEL by GFP_KERNEL_ACCOUNT.

Use GFP_KERNEL_ACCOUNT for objects that are created from nfnetlink
subsystems.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ef2344e67c0c` to the checked-out Linux v7.3.6 tree.** A
process can create persistent Netfilter objects whose slab memory
escapes its memory cgroup’s accounting. On this tree, the patch adds the
accounting flag at all six affected allocations, applies without
adjustment, and compiles with all four affected subsystems enabled. The
reason to backport is enforcement of an existing resource limit. I found
no report of a host crash or OOM attributable to these sites.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `netfilter: nfnetlink`. Action `use`. The
  stated intent is to charge allocations made on behalf of nfnetlink
  requests to the active memory cgroup.
- **1.2 Record:** The sole trailer is `Signed-off-by: Pablo Neira Ayuso
  <pablo@netfilter.org>`. The commit has no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailer.
- **1.3 Record:** The author describes a preference for
  `GFP_KERNEL_ACCOUNT` and identifies the allocations to change. The
  message gives no affected version, observed symptom, reproducer, or
  test result.
- **1.4 Record:** The understated wording covers a correctness fix. The
  local allocator skips the cgroup charge for ordinary unaccounted slab
  allocations. Several of these objects survive the request that created
  them, so their memory stays outside the requesting cgroup’s limit.
  [Allocation guidance](/home/sasha/linux-cve/Documentation/core-
  api/memory-allocation.rst:53) · [Slab charge
  decision](/home/sasha/linux-cve/mm/slub.c:2507)

### Phase 2 — Diff

**2.1 Record:** Four files, five functions, six allocations, **9
insertions and 6 deletions**. All changes are in Netfilter.

**2.2 Record:** Each hunk changes a normal control-plane allocation from
explicit or default `GFP_KERNEL` to `GFP_KERNEL_ACCOUNT`.

| File | Function | Before → after |
|---|---|---|
| [nfnetlink_acct.c](/home/sasha/linux-
cve/net/netfilter/nfnetlink_acct.c:115) `+1/−1` | `nfnl_acct_new` |
Charges a newly created named counter, including its optional quota
storage. The counter is linked into the network namespace’s list. |
| [nfnetlink_cthelper.c](/home/sasha/linux-
cve/net/netfilter/nfnetlink_cthelper.c:338) `+2/−1` |
`nfnl_cthelper_update_policy_all` | Charges the temporary expectation-
policy array. The handler validates entries before updating the helper
and frees the array before returning. |
| [nfnetlink_cttimeout.c](/home/sasha/linux-
cve/net/netfilter/nfnetlink_cttimeout.c:74) `+5/−3` across both hunks |
`ctnl_timeout_parse_policy` | Charges the temporary attribute table used
to parse a timeout policy. The parser frees it before returning. |
| Same file | `cttimeout_new_timeout` | Charges both the named timeout
wrapper and its separately allocated protocol policy. Both survive
successful creation. |
| [nfnetlink_osf.c](/home/sasha/linux-
cve/net/netfilter/nfnetlink_osf.c:328) `+1/−1` | `nfnl_osf_add_callback`
| Charges the fingerprint allocation. The handler frees a duplicate and
retains a new entry on the fingerprint list. |

- **2.3 Record:** The bug is missing resource accounting.
  `GFP_KERNEL_ACCOUNT` adds exactly `__GFP_ACCOUNT`. With kernel-memory
  accounting active, the allocator uses the current object cgroup and
  charges non-root usage. [Flag definition](/home/sasha/linux-
  cve/include/linux/gfp_types.h:372) · [Object
  charge](/home/sasha/linux-cve/mm/memcontrol.c:3617)
- **2.4 Record:** The fix is surgical. Sizes, zeroing, locking,
  ownership and cleanup are preserved. A charge can now fail under
  cgroup pressure, and every changed allocation already handles failure
  with `-ENOMEM` or the appropriate unwind. A before-and-after
  preprocessor check confirmed that the accounting bit was the only GFP
  bit added at each site.

### Phase 3 — Git history

- **3.1 Record:** Blame and originating diffs distinguish the age of the
  allocations from the age of the accounting rule. The OS fingerprint
  allocation originated in `11eeef41d5f6` (v2.6.31), the counter in
  `9413902796f5` (v3.3), and the named timeout in `50978462300f` (v3.4).
  The quota-sized counter dates to `683399eddb9f` (v3.16). Memcg adopted
  opt-in `__GFP_ACCOUNT` in `a9bb7e620efd` (v4.5). The helper and
  timeout scratch arrays moved from stack to heap in `1446385904ad` and
  `8039ab43eeac` (both v4.17). The timeout wrapper and policy became
  separate allocations in `7d6a9cdb8d3a` (v7.2). All these commits are
  ancestors of local `HEAD`.
- **3.2 Record:** No `Fixes` target was supplied. The originating diffs
  above establish the relevant history independently.
- **3.3 Record:** Recent changes include allocator spelling conversions,
  a timeout module-unload fix (`fec9b1de0d02`), and a helper
  expectation-limit fix (`278296b69fae`). The candidate was submitted in
  a series, but its six flag changes stand alone.
- **3.4 Record:** Pablo Neira Ayuso is a listed Netfilter maintainer and
  a regular author in the local subsystem history. He also authored the
  adjacent x_tables accounting change, `ba100f6f2a02`. [Netfilter
  maintainers](/home/sasha/linux-cve/MAINTAINERS:18837)
- **3.5 Record:** No prerequisite backport is needed. The typed
  allocators accept explicit GFP flags in this checkout, and the four
  local file blobs exactly match the candidate’s parent.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the September 11 net-next submission
  by patch ID. `b4 dig -a` found that submission only. A broader archive
  search found the earlier August 21, September 3 and September 7 nf-
  next revisions. Those three have identical patch IDs. The final
  submission adapts the timeout-wrapper hunk to the intervening
  `kzalloc_obj()` conversion. I found no later revision or objection to
  this patch in the retrieved threads. [First
  posting](https://lore.kernel.org/netfilter-
  devel/20260821143827.183963-2-pablo@netfilter.org/) ·
  [v2](https://lore.kernel.org/netfilter-
  devel/20260903113413.1122606-2-pablo@netfilter.org/) ·
  [v3](https://lore.kernel.org/netfilter-
  devel/20260907185552.1422008-2-pablo@netfilter.org/) · [Final
  submission](https://lore.kernel.org/netfilter-
  devel/20260911084437.1838161-4-pablo@netfilter.org/)
- **4.2 Record:** `b4 dig -w` showed both `netfilter-devel` and
  `netdev`, Netfilter co-maintainer Florian Westphal, and networking
  maintainers among the recipients. The retrieved thread contains an
  automated application notice. It supplies no independent review or
  test endorsement for this patch.
- **4.3 Record:** Neither the commit nor the retrieved discussions
  identify a reporter, affected deployment, or incident count. The user
  impact follows from the allocation and charging code.
- **4.4 Record:** The final posting was patch 3/8. The cover letter
  describes a broader memcg accounting effort across x_tables,
  nfnetlink, nf_tables, synproxy, sysctl, NAT and conncount. The other
  patches are unnecessary to charge these six allocations. [Series cover
  letter](https://lore.kernel.org/netfilter-
  devel/20260911084437.1838161-1-pablo@netfilter.org/)
- **4.5 Record:** Stable-archive searches by subject and commit ID found
  no nomination, objection, or reason to withhold the patch. An
  independent query for the v7.3.6 release returned results from the
  same archive.

### Phase 5 — Code semantics

- **5.1 Record:** The five modified functions are listed in Phase 2. The
  patch adds no function.
- **5.2 Record:** The accounting, timeout-create and fingerprint-add
  functions are registered Netfilter netlink callbacks. The helper
  update reaches `nfnl_cthelper_update_policy_all` through
  `nfnl_cthelper_new` → `nfnl_cthelper_update` →
  `nfnl_cthelper_update_policy`. Both `cttimeout_new_timeout` and
  `cttimeout_default_set` call the timeout parser. The affected
  operations use `NFNL_CB_MUTEX` dispatch. [Netfilter
  dispatcher](/home/sasha/linux-cve/net/netfilter/nfnetlink.c:281)
- **5.3 Record:** Counter, timeout and fingerprint creation publish
  retained objects with `list_add_tail_rcu`. The helper update calls
  `nfnl_cthelper_update_policy_one` before copying validated values. The
  timeout parser calls `nla_parse_nested_deprecated` and the protocol’s
  `nlattr_to_obj`. Both scratch allocations have matching `kfree` calls.
- **5.4 Record:** Userspace netlink sends reach the kernel receiver
  through `netlink_unicast_kernel`, then `nfnetlink_rcv` dispatches the
  request. The receiver checks `CAP_NET_ADMIN` in the network
  namespace’s owning user namespace. Helper updates and OS fingerprint
  additions also require that capability in the initial user namespace.
  Accounting and named timeouts are therefore relevant to delegated
  network administrators. [Netlink capability check](/home/sasha/linux-
  cve/net/netlink/af_netlink.c:899) · [Netfilter receive
  gate](/home/sasha/linux-cve/net/netfilter/nfnetlink.c:650) · [Initial-
  namespace check](/home/sasha/linux-cve/kernel/capability.c:413)
- **5.5 Record:** The local helper-create path already uses
  `GFP_KERNEL_ACCOUNT` for its two persistent allocations. This patch
  extends charging to that helper’s temporary update array. [Existing
  helper allocations](/home/sasha/linux-
  cve/net/netfilter/nfnetlink_cthelper.c:233)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile confirms `7.3.6`. All six original
  allocation expressions are present.
- **6.2 Record:** The upstream diff passed `git apply --check` on the
  checkout. In a temporary copy of local `HEAD`, the unmodified patch
  applied and all four affected x86-64 objects compiled with
  `CONFIG_MEMCG=y` and the four affected Netfilter options enabled.
- **6.3 Record:** The original expressions, identical parent blobs and
  scoped history show that this checkout has no equivalent fix at the
  six sites.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, configuration-specific networking code.
  These allocations serve Netfilter administration. Packet processing
  does not perform the six changed allocations.
- **7.2 Record:** The subsystem is active. The 20 most recent local
  `net/netfilter` history entries include November fixes to nfnetlink,
  conntrack, flowtable and nftables. The allocation history in Phase 3
  establishes that the accounting gap predates that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is workloads in memory cgroups
  using one or more of `CONFIG_NETFILTER_NETLINK_ACCT`,
  `CONFIG_NF_CT_NETLINK_HELPER`, `CONFIG_NF_CT_NETLINK_TIMEOUT`, or
  `CONFIG_NETFILTER_NETLINK_OSF`. The checkout’s existing `.config`
  disables `CONFIG_MEMCG`. I enabled it in the isolated test build
  because the verdict covers configurations supported by the tree.
  [Netfilter build mappings](/home/sasha/linux-
  cve/net/netfilter/Makefile:27)
- **8.2 Record:** The trigger is an authorized create, update, or
  default-policy operation that reaches an affected allocation. It
  requires no race. A caller lacking the applicable capability fails the
  receive check. Deployment frequency is unverified.
- **8.3 Record:** **HIGH for workloads relying on memory-limit
  enforcement.** Persistent objects occupy kernel memory after the
  request completes, while their allocation cost is excluded from the
  requesting cgroup’s charge. The two temporary arrays have a smaller,
  request-lifetime impact. A host OOM, crash, or privilege escalation is
  unverified and carries no weight in the verdict. [Cgroup hard-limit
  semantics](/home/sasha/linux-cve/Documentation/admin-
  guide/cgroup-v2.rst:1403)
- **8.4 Record:** The benefit outweighs the low regression risk. The
  patch brings retained object memory under the configured limit. The
  principal behavior change is that a request can encounter memory
  pressure or fail when the cgroup cannot pay the charge. The handlers
  already implement those failure paths.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the verified charge
  omission, persistent object lifetimes, namespace-delegated
  reachability, exact applicability, and successful targeted build. The
  qualifications are limited configuration scope, capability checks, and
  the smaller benefit for scratch buffers. Runtime accounting
  measurements, deployment incidence and independent testing remain
  unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | All six preprocessed allocations
gained only the accounting bit. All four patched objects compiled.
Testing was compile-time. |
| Fixes a real user-affecting bug | PASS | Persistent allocations are
omitted from the requesting cgroup’s charge. |
| Important issue | PASS | The omission weakens enforcement of a
configured memory limit. |
| Small and contained | PASS | Four related files, `+9/−6`, 72 diff
lines with standard context and headers. |
| No new feature or API | PASS | Uses the existing memory controller and
allocation flag. |
| Applies to the local tree | PASS | Exact preimage, clean application
and successful object builds. |

- **9.3 Record:** No exception category applies. This qualifies as a
  resource-accounting fix.
- **9.4 Record:** Backport the candidate as submitted to v7.3.6.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the candidate by exact subject in path-limited history.
Read `git show -s --format=fuller` and checked its body and sole trailer
against the submitted mail. |
| 2 | Compared `git show --numstat`, the function-context diff and the
standard-context diff. Read the GFP definitions, slab cache selection,
charge failure handling and each allocation’s unwind path. |
| 3 | Blamed all six sites, inspected originating and conversion diffs,
and checked release boundaries and local ancestry with `git merge-base
--is-ancestor`. Inspected path-limited file, function and author
histories and `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, revision, recipient and mbox modes.
Direct web fetches failed with HTTP 403. The `b4` and `liblore` archive
queries recovered the threads. Compared the earlier patch IDs and diffed
v3 against the final posting. Stable-list searches returned no match,
and the release query verified the index answered. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to trace
the netlink receiver, callback registrations, helper and parser callers,
capability gates, list insertion, deletion and scratch frees. |
| 6 | Checked `git describe HEAD`, the Makefile, all four Git blob IDs,
the working-tree diff and `git apply --check`. Initial scratch-build
attempts omitted build-support files. After adding those files from the
same `HEAD`, the build succeeded. Confirmed all four outputs were x86-64
ELF objects. |
| 7 | Read Netfilter Kconfig and Makefile mappings and examined the 20
most recent path-limited subsystem commits. |
| 8 | Followed the slab charge through `current_obj_cgroup()` and
`obj_cgroup_charge_pages()` to the memory counter. Compared the local
cgroup documentation, capability checks, and persistent and temporary
object lifetimes. |
| 9 | Compared baseline and patched preprocessor output at each
allocation, verified the six flag assertions, rebuilt the patched
objects, and checked the local stable rules. No patched kernel was
booted. |

**YES**

 net/netfilter/nfnetlink_acct.c      | 2 +-
 net/netfilter/nfnetlink_cthelper.c  | 3 ++-
 net/netfilter/nfnetlink_cttimeout.c | 8 +++++---
 net/netfilter/nfnetlink_osf.c       | 2 +-
 4 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nfnetlink_acct.c b/net/netfilter/nfnetlink_acct.c
index 8ff1e0ad5cb0d..1a366fbd81332 100644
--- a/net/netfilter/nfnetlink_acct.c
+++ b/net/netfilter/nfnetlink_acct.c
@@ -112,7 +112,7 @@ static int nfnl_acct_new(struct sk_buff *skb, const struct nfnl_info *info,
 		size += sizeof(u64);
 	}
 
-	nfacct = kzalloc(sizeof(struct nf_acct) + size, GFP_KERNEL);
+	nfacct = kzalloc(sizeof(struct nf_acct) + size, GFP_KERNEL_ACCOUNT);
 	if (nfacct == NULL)
 		return -ENOMEM;
 
diff --git a/net/netfilter/nfnetlink_cthelper.c b/net/netfilter/nfnetlink_cthelper.c
index 5b6a09f46903f..a09b2fdbf9b4e 100644
--- a/net/netfilter/nfnetlink_cthelper.c
+++ b/net/netfilter/nfnetlink_cthelper.c
@@ -335,7 +335,8 @@ static int nfnl_cthelper_update_policy_all(struct nlattr *tb[],
 	struct nf_conntrack_expect_policy *policy;
 	int i, ret = 0;
 
-	new_policy = kmalloc_objs(*new_policy, helper->expect_class_max + 1);
+	new_policy = kmalloc_objs(*new_policy, helper->expect_class_max + 1,
+				  GFP_KERNEL_ACCOUNT);
 	if (!new_policy)
 		return -ENOMEM;
 
diff --git a/net/netfilter/nfnetlink_cttimeout.c b/net/netfilter/nfnetlink_cttimeout.c
index e751f2b9c51d4..c667a29d92f1d 100644
--- a/net/netfilter/nfnetlink_cttimeout.c
+++ b/net/netfilter/nfnetlink_cttimeout.c
@@ -71,7 +71,8 @@ ctnl_timeout_parse_policy(void *timeout,
 	struct nlattr **tb;
 	int ret = 0;
 
-	tb = kzalloc_objs(*tb, l4proto->ctnl_timeout.nlattr_max + 1);
+	tb = kzalloc_objs(*tb, l4proto->ctnl_timeout.nlattr_max + 1,
+			  GFP_KERNEL_ACCOUNT);
 
 	if (!tb)
 		return -ENOMEM;
@@ -150,14 +151,15 @@ static int cttimeout_new_timeout(struct sk_buff *skb,
 		goto err_proto_put;
 	}
 
-	timeout = kzalloc_obj(*timeout);
+	timeout = kzalloc_obj(*timeout, GFP_KERNEL_ACCOUNT);
 	if (timeout == NULL) {
 		ret = -ENOMEM;
 		goto err_proto_put;
 	}
 
 	timeout->timeout = kzalloc(sizeof(*timeout->timeout) +
-				   l4proto->ctnl_timeout.obj_size, GFP_KERNEL);
+				   l4proto->ctnl_timeout.obj_size,
+				   GFP_KERNEL_ACCOUNT);
 	if (!timeout->timeout) {
 		ret = -ENOMEM;
 		goto err;
diff --git a/net/netfilter/nfnetlink_osf.c b/net/netfilter/nfnetlink_osf.c
index 92002079f8eab..e4835b0f4bb1a 100644
--- a/net/netfilter/nfnetlink_osf.c
+++ b/net/netfilter/nfnetlink_osf.c
@@ -325,7 +325,7 @@ static int nfnl_osf_add_callback(struct sk_buff *skb,
 	    !memchr(f->version, 0, MAXGENRELEN))
 		return -EINVAL;
 
-	kf = kmalloc_obj(struct nf_osf_finger);
+	kf = kmalloc_obj(struct nf_osf_finger, GFP_KERNEL_ACCOUNT);
 	if (!kf)
 		return -ENOMEM;
 
-- 
2.53.0

