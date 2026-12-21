Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874197;
	b=zRpqahx3/979bQlH7nKfMTxw//VpmsmnHxCD8xxb7t0gsZ+//N4BIAJAUOPvSJJDMB1s
	 Gik8IWMTZGc4Y1U+5irYMijd0OLg4FEnXkzdzCfpjeoASVknvQYrOlu8aMZh17s7mj1sf
	 kGYGcKZ3Z4gi/OERzRoGFNALFW1ySOTKQyVUDNaM02tQV4SMatn7El3EIr2C/GT2h7/F5
	 wCBFdudUtdbk+1pyKRnrwS0Npdj4H0X76A/G6cYtwnMJD3wQnfE5S3MeT2qJoSboyi0r3
	 QMl47yDsyLs4gPKDBZcWEvCu8SFGwKtt8R8XH2R5HVrwqY7hxOtMoaM4eGecxxOdO6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0xWXl4zjbb6FLal75QHV56A+sJUGKKufMPrHjehfqqI=;
	b=tdgJqkOiJKA6XQaTNZpivUWHLn/Gns4fiG1iRFAjD1KCSm9E0wO58vKO0VWBPx4a7cbB
	 Gwx4mEoCyxOLPyYnY0o/gG2lQ/XHQ1TmsgrQniyNn31N05xKQUUkL+84CKMFcvYjzHOQZ
	 FIR2lK7iFi6nhg/a6e5V2n0dxjJFNTeNHpsWatEqofHrooeD4SkSfDjJFW1l15a69BSEt
	 G1J+1eLGEpKBnsj7rnHWEaPCS2nt9pnxxssDzZhUNkDdP4+7KBsDIw0VBM5dl/+W8NpIi
	 vzSQTTKFymUKdSief9OtZKvIu0mtls2qcBcZQdzL5Y5Vamrvlj+oSwMcEdSmCCcQH9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX7BWjRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F6060F440F;
	Mon, 21 Dec 2026 17:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX7BWjRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79BD21F008B4;
	Mon, 21 Dec 2026 17:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874197;
	bh=0xWXl4zjbb6FLal75QHV56A+sJUGKKufMPrHjehfqqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZX7BWjRhW760Mz3DcTAEPpIwXuGwY33y8nx3cZwRRLwcxS6/aEwUzoWtcCK/9wlea
	 fhuPKf0ApmSslsI+RK1CPRvjCGC9OSZyjQvVcLDkJi+vuZ2VoWXOkUycS+RKig0xvC
	 naDe83BVmEybK5Gm6+vZF/6sIRaJhQLEP569LJnPhYMoHccME2UYkwEzHu+2X3tS3t
	 SIhy5v1AAW6G31rNup6hRsmYacc5DLIujMzyUVatRPkJqAAT/ylmmUCtleaJG/wqWd
	 9Ejrfye0BxHXdeCTMDvI5Kc9sVc21+efYiScgtjYI4jgYKlp/ItEzj9gZDIzYT21Ka
	 bqdOBnj0rOFdg==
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
Subject: [PATCH AUTOSEL 7.3] netfilter: x_tables: use GFP_KERNEL_ACCOUNT in match/target
Date: Mon, 21 Dec 2026 11:57:26 -0500
Message-ID: <20261221171316.1184659-531-sashal@kernel.org>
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

[ Upstream commit ba100f6f2a0283d546688ef29b25676f77916449 ]

GFP_KERNEL_ACCOUNT is preferred these days for memcg, replace GFP_KERNEL
by GFP_KERNEL_ACCOUNT.

Use GFP_KERNEL_ACCOUNT for objects that are allocated in the xtables
.check path. This includes template ct object with extensions such as
helper and timeout.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `ba100f6f2a02` to the checked-out **Linux
v7.3.6** tree. The strongest reason is `xt_hashlimit`. The kernel
already charges the main xtables rule allocation to the configuring
task’s memory cgroup, but it omits the separately allocated hashlimit
bucket array. On x86-64, that array can account for **8 MiB per table**.
The patch closes that gap, applies without adjustment, and builds across
all 12 affected files. [Hashlimit allocation](/home/sasha/linux-
cve/net/netfilter/xt_hashlimit.c:275) · [Existing xtables
charge](/home/sasha/linux-cve/net/netfilter/x_tables.c:1277)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `netfilter: x_tables`. **Action** `use`. The
stated intent is to charge memory allocated while checking matches and
targets to the active memory cgroup. |
| 1.2 | The sole trailer is `Signed-off-by: Pablo Neira Ayuso
<pablo@netfilter.org>`. There are no `Fixes`, `Reported-by`, `Tested-
by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers. |
| 1.3 | The author describes an allocation-policy change and mentions
conntrack templates, helpers, and timeouts. The message gives no
incident, affected release, trace, or test result. The diff directly
changes the template, helper, and event-cache allocation flags. The
separate timeout-extension call still passes `GFP_ATOMIC`. [Timeout
allocation](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_timeout.c:123) |
| 1.4 | **A real fix is understated by the subject.** A userspace-
configured rule can retain kernel memory outside its creator’s cgroup
charge. The kernel allocation guide explicitly calls for accounting for
untrusted allocations initiated from userspace. [Allocation
guidance](/home/sasha/linux-cve/Documentation/core-api/memory-
allocation.rst:53) |

### Phase 2 — Diff analysis

**2.1 Record:** The patch changes 12 files under `net/netfilter`, with
**21 insertions, 19 deletions, 19 allocation sites, and 14 functions**.
All changes specify a GFP allocation flag.

**2.2 Record:** Each row gives the complete set of changed sites in that
file. Each switches from explicit or default `GFP_KERNEL` to
`GFP_KERNEL_ACCOUNT`.

| File | +/− | Function and allocation affected during setup |
|---|---:|---|
| `nf_conntrack_ovs.c` | 1/1 | `nf_ct_add_helper` requests accounting
for helper-extension storage. |
| `xt_CT.c` | 3/3 | `xt_ct_set_helper` requests it for helper-extension
storage. `xt_ct_tg_check` requests it for the conntrack template and
optional event-cache extension. |
| `xt_IDLETIMER.c` | 4/4 | `idletimer_tg_create` and
`idletimer_tg_create_v1` each charge a new timer object and its copied
sysfs name. |
| `xt_LED.c` | 3/2 | `led_tg_check` charges a new LED trigger’s private
object and copied ID. |
| `xt_RATEEST.c` | 1/1 | `xt_rateest_tg_checkentry` charges the new
xtables rate-estimator object. |
| `xt_TEE.c` | 1/1 | `tee_tg_check` charges private state when an output
interface is specified. |
| `xt_hashlimit.c` | 2/2 | `htable_create` charges the table with its
flexible bucket array and the separately copied name. |
| `xt_limit.c` | 1/1 | `limit_mt_check` charges private rate-limit
state. |
| `xt_quota.c` | 1/1 | `quota_mt_check` charges private quota state. |
| `xt_recent.c` | 2/1 | `recent_mt_check` charges a new recent table
with its bucket array. |
| `xt_statistic.c` | 1/1 | `statistic_mt_check` charges the match’s
private state. |
| `xt_string.c` | 1/1 | `string_mt_check` passes the accounting flag
through `textsearch_prepare` to the search implementation’s
configuration allocator. |

**2.3 Record:** The bug is **missing kernel-memory accounting**.
`GFP_KERNEL_ACCOUNT` adds `__GFP_ACCOUNT` to `GFP_KERNEL`. The local
slab and page allocators consult that bit when charging memory. The
`kvmalloc` fallback also passes the flags through to `vmalloc`, which
matters for the larger hashlimit arrays. The table remains allocated
until its last reference is released. [GFP
definition](/home/sasha/linux-cve/include/linux/gfp_types.h:372) · [Slab
charging](/home/sasha/linux-cve/mm/slub.c:2507) · [Page
charging](/home/sasha/linux-cve/mm/page_alloc.c:5495) · [Table
release](/home/sasha/linux-cve/net/netfilter/xt_hashlimit.c:426)

**2.4 Record:** The fix is mechanically narrow. Allocation sizes,
initialization, locks, reference counts, cleanup, and packet-processing
callbacks retain their existing code. The material behavior change is
that a cgroup charge can fail during setup. Each changed site already
handles allocation failure. The CT event-cache path, for example,
unwinds with its existing `-EINVAL`, while the quota path returns
`-ENOMEM`. [CT error handling](/home/sasha/linux-
cve/net/netfilter/xt_CT.c:185) · [Quota error
handling](/home/sasha/linux-cve/net/netfilter/xt_quota.c:46)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame shows several origins. The string flag line dates to
`4ad3f26162ec` in 2008, the original IDLETIMER name to `0902b469bd25` in
2010, and the shared OVS helper line to `c0c3ab63de60` in 2023. Many
object and flexible-array lines blame to `bf4afc53b77a` and
`323bbfcf1ef8`, which merely removed explicit default arguments. The
accounting gap is verifiable **at least as far back as v4.5** for
`xt_limit`: that release contains both the opt-in accounting policy from
`a9bb7e620efd` and the plain `GFP_KERNEL` private allocation. There is
no single introduction date for all 19 sites. |
| 3.2 | No `Fixes` trailer supplies an introducing commit. The
historical finding above comes from blame, the allocator-policy commit,
and the tagged source. |
| 3.3 | Recent local history includes `305b63e14022` for hashlimit
validation, `ac46f3f35b77` for helper references, and `f43358489db4` for
debug logging. None supplies a prerequisite for this patch. |
| 3.4 | Pablo Neira Ayuso is a listed Netfilter maintainer. His path-
limited history includes nearby xtables and nftables changes, including
`793d9eda4821` and `f43358489db4`. His sign-off establishes authorship.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:18837) |
| 3.5 | The allocation helpers, explicit GFP arguments, and charging
infrastructure all exist locally. The decisive dependency check is that
**every touched file at v7.3.6 is byte-identical to the candidate’s
parent**. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2 by patch ID. `b4 dig -a` surfaced only that
match, but a direct archive search found v1, v2, v3, and the net-next
posting. V2 added accounting to the **hashlimit bucket allocation**. V3
records no change. V3 and the net-next posting both have the committed
patch ID. [v1](https://lore.kernel.org/netfilter-
devel/20260821143827.183963-1-pablo@netfilter.org/) ·
[v2](https://lore.kernel.org/netfilter-
devel/20260903113413.1122606-1-pablo@netfilter.org/) ·
[v3](https://lore.kernel.org/netfilter-
devel/20260907185552.1422008-1-pablo@netfilter.org/) · [net-next
posting](https://lore.kernel.org/netfilter-
devel/20260911084437.1838161-3-pablo@netfilter.org/) |
| 4.2 | `b4 dig -w` identified Pablo and `netfilter-devel` for v2. V1
also copied co-maintainer Florian Westphal. I found no independent
review or test endorsement for this patch in the retrieved threads. |
| 4.3 | The commit and submissions identify no reporter or incident. The
number of affected users and any production impact remain unverified. |
| 4.4 | This was patch 1 of 8 in nf-next v2/v3 and patch 2 of 8 in the
subsequent networking submission. The other accounting patches cover
different objects. The cover letter describes a broader memcg effort and
anticipates follow-ups. The local apply and build checks establish that
this change stands alone. [Cover
letter](https://lore.kernel.org/netfilter-
devel/20260911084437.1838161-1-pablo@netfilter.org/) |
| 4.5 | Stable-list searches for the subject and related
xtables/hashlimit accounting terms returned no matching discussion. I
found no stable nomination, NAK, or technical objection in the retrieved
material. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The 14 changed functions are listed in Phase 2. I used local
source searches and function bodies for the call analysis. |
| 5.2 | `led_tg_check`, `xt_rateest_tg_checkentry`, `tee_tg_check`,
`limit_mt_check`, `quota_mt_check`, `statistic_mt_check`, and
`string_mt_check` are registered check callbacks. CT revisions 0–2 call
`xt_ct_tg_check`, which calls `xt_ct_set_helper`. The two IDLETIMER
check callbacks call their corresponding create routines. The hashlimit
revision wrappers reach `htable_create` through
`hashlimit_mt_check_common`. Both recent revision wrappers call
`recent_mt_check`. The two callers of `nf_ct_add_helper` are OVS
`ovs_ct_copy_action` and TC `tcf_ct_fill_params`. [xtables
dispatch](/home/sasha/linux-cve/net/netfilter/x_tables.c:538) · [OVS
caller](/home/sasha/linux-cve/net/openvswitch/conntrack.c:1441) · [TC
caller](/home/sasha/linux-cve/net/sched/act_ct.c:1367) |
| 5.3 | `nf_ct_tmpl_alloc` passes the supplied flags to its allocator.
The helper and event-cache paths forward them to `nf_ct_ext_add`, which
uses `krealloc`. The string path forwards them through `ops->init` to
`alloc_ts_config`. A timeout-only extension can still be allocated with
`GFP_ATOMIC`. [Template allocation](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_core.c:520) · [Extension
allocation](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_extend.c:115) · [Text-search
allocation](/home/sasha/linux-cve/include/linux/textsearch.h:163) |
| 5.4 | Native IPv4 rule replacement reaches the callbacks through
`do_ipt_set_ctl`, `do_replace`, `translate_table`, entry validation, and
`xt_check_match` or `xt_check_target`. The entry point requires
`CAP_NET_ADMIN` in the network namespace’s owning user namespace.
nftables compatibility initialization also calls the xtables checks.
These are userspace configuration paths. [IPv4 permission check and
dispatch](/home/sasha/linux-cve/net/ipv4/netfilter/ip_tables.c:1618) ·
[nftables compatibility](/home/sasha/linux-
cve/net/netfilter/nft_compat.c:537) |
| 5.5 | The closest precedent is `xt_alloc_table_info`, which already
uses `GFP_KERNEL_ACCOUNT`. Commit `a148ce15375f` explicitly explains the
choice to enforce memcg constraints on xtables allocations. Hashlimit’s
packet-time entries use a separate allocator. This candidate covers the
setup-time table and name. [Main table](/home/sasha/linux-
cve/net/netfilter/x_tables.c:1286) · [Hashlimit entry
allocator](/home/sasha/linux-cve/net/netfilter/xt_hashlimit.c:246) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returns **`v7.3.6`**, at `1a0388846138`. All
19 old allocation sites exist. The working tree’s `.config` has
`CONFIG_MEMCG` disabled, so that configuration does not exhibit the
accounting effect. The tree supports it, and I enabled it for the
isolated build. |
| 6.2 | **Clean apply.** The upstream diff passed `git apply --check
--index`. I also applied it to isolated copies of the local sources,
verified all 12 results against the upstream postimage, and compiled all
12 objects with `CONFIG_MEMCG=y` and the affected extensions enabled. |
| 6.3 | The local file comparison rules out an equivalent call-site
conversion. The existing main-table charge covers a different
allocation. No backport adjustment or companion patch is needed. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT.** This affects Netfilter rule configuration and
shared conntrack-helper setup in OVS and TC. Exposure depends on which
interfaces and extensions a system enables and uses. |
| 7.2 | The subsystem is active. The latest 20 commits under
`net/netfilter` at local `HEAD` include November 2026 changes to
xtables, conntrack, nftables, and flowtables. Blame independently
establishes the age of these allocations. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is workloads in an accounted memory
cgroup that configure one of the affected extensions or helper actions.
A workload with delegated network administration can qualify. |
| 8.2 | The gap occurs during ordinary creation of the relevant state.
Named objects such as hashlimit tables allocate on first creation and
are shared on subsequent lookup. No race or packet traffic is required.
A process without the required namespace capability cannot directly use
the traced native iptables entry point. |
| 8.3 | **HIGH for resource isolation on an affected system.** The local
hashlimit check permits up to 1,048,576 buckets. Each bucket contains
one pointer, yielding 8 MiB of bucket storage on x86-64 before the table
header. Those bytes can be absent from the creator’s cgroup charge for
the table’s lifetime. I found no evidence of a host crash or OOM
attributable to this candidate. [Bucket limit](/home/sasha/linux-
cve/net/netfilter/xt_hashlimit.c:842) · [Bucket
layout](/home/sasha/linux-cve/include/linux/types.h:210) · [Memory limit
semantics](/home/sasha/linux-cve/Documentation/admin-
guide/cgroup-v2.rst:1403) |
| 8.4 | **High benefit for affected cgroups, low regression risk.** The
meaningful compatibility change is that a constrained rule installer may
encounter reclaim or allocation failure it previously avoided. The
existing failure paths handle that outcome. For shared objects, the
charge follows the allocating context, so the first creator can bear the
cost while other rules hold references. |

### Phase 9 — Synthesis

**9.1 Record:** In favor are a verified gap in memory-limit enforcement,
a potentially substantial allocation, an existing xtables accounting
precedent, a clean apply, and successful targeted tests. The
qualifications are the 12-file spread, incomplete coverage of other
allocations such as timeout extensions, and the lack of a verified
production incident or live-kernel memcg measurement.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Verified flag propagation
and compiled all 12 patched objects. A focused test executed the patched
quota check with a test allocator and verified the accounting flags,
successful initialization and cleanup, and `-ENOMEM` on allocation
failure. Live-kernel charging was not measured. |
| 2. Fixes a real user-affecting bug | **PASS** | Separately allocated,
persistent rule state can escape the configuring cgroup’s charge. |
| 3. Important issue | **PASS** | The omission affects enforcement of a
configured memory limit and can cover MiB of storage for one table. |
| 4. Small and contained | **PASS on technical scope** | There are 19
flag changes within one subsystem. The local rules’ 100-line-with-
context limit deserves mention: the default three-line-context diff has
151 hunk-body lines. With one line of context it has 78 and still passes
the indexed apply check. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 5. No new feature or API | **PASS** | The diff uses an existing
allocation flag. It adds no interface, option, or structure field. |
| 6. Applies to this tree | **PASS** | Identical preimages, clean
indexed apply check, matching postimages, and a successful targeted
build on v7.3.6. |

**9.3 Record:** No device-ID, quirk, DT, build-fix, or documentation
exception applies. The justification is the accounting defect itself.

**9.4 Record:** Backport the upstream change as written to this
checkout. The verified hashlimit impact alone warrants correcting the
charge, and all affected sites support the same change without
prerequisites.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the exact subject on `origin/master` with a path-limited
history search. Read the full commit object and trailers. Compared its
timeout claim against `xt_ct_set_timeout` and `nf_ct_set_timeout`. |
| 2 | Inspected the full diff, per-file `--numstat`, all changed
allocation expressions, the local default-GFP macros, and existing
failure handling. Counted hunk bodies at three and one lines of context
and checked that both patches apply. |
| 3 | Ran targeted blame on all 19 changed lines, inspected the default-
argument conversion commits, read the opt-in accounting commit, and
checked tagged source and ancestry. Reviewed path-limited file,
function, and author history and the Netfilter maintainer entry. |
| 4 | Ran `b4 dig` normally and with `-a`, `-w`, and `-m`. Initial
archive requests returned HTTP 403/503. A retry recovered the v2
mailbox, and `lei` recovered v1, v3, the networking thread, and stable-
list search results. Compared mailing-list diffs with `git patch-id
--stable`; v2, v3, the networking submission, and the commit matched. |
| 5 | Traced callback registrations, revision wrappers, native and
nftables entry points, capability checks, OVS/TC callers, and allocator
flag propagation. Compared the main-table, timeout-extension, and
packet-time hashlimit allocation paths. |
| 6 | Checked `HEAD`, Makefile version, local configuration, touched-
file cleanliness, parent-to-`HEAD` equality, and `git apply --check
--index`. Built isolated patched sources with memcg and the affected
options enabled. Verified 12 ELF objects and 12 matching upstream source
postimages. |
| 7 | Read `MAINTAINERS`, relevant Kconfig dependencies, and the latest
20 local subsystem commits. |
| 8 | Checked the UAPI bucket-count field, local validation cap, bucket
layout, refcounted destruction, slab/page charge conditions, and cgroup
memory-limit documentation. The 8 MiB figure is a source-derived size,
not a runtime measurement. |
| 9 | Compared the findings with the checked-out stable rules and ran
the focused quota test. **Unverified** are live-kernel charge deltas,
production incident frequency, and independent runtime testing of all 19
sites. None is assumed in the decision. |

**YES**

 net/netfilter/nf_conntrack_ovs.c | 2 +-
 net/netfilter/xt_CT.c            | 6 +++---
 net/netfilter/xt_IDLETIMER.c     | 8 ++++----
 net/netfilter/xt_LED.c           | 5 +++--
 net/netfilter/xt_RATEEST.c       | 2 +-
 net/netfilter/xt_TEE.c           | 2 +-
 net/netfilter/xt_hashlimit.c     | 4 ++--
 net/netfilter/xt_limit.c         | 2 +-
 net/netfilter/xt_quota.c         | 2 +-
 net/netfilter/xt_recent.c        | 3 ++-
 net/netfilter/xt_statistic.c     | 2 +-
 net/netfilter/xt_string.c        | 2 +-
 12 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/net/netfilter/nf_conntrack_ovs.c b/net/netfilter/nf_conntrack_ovs.c
index b4085af3ad1ce..fe525b324af41 100644
--- a/net/netfilter/nf_conntrack_ovs.c
+++ b/net/netfilter/nf_conntrack_ovs.c
@@ -93,7 +93,7 @@ int nf_ct_add_helper(struct nf_conn *ct, const char *name, u8 family,
 	if (!helper)
 		return -EINVAL;
 
-	help = nf_ct_helper_ext_add(ct, GFP_KERNEL);
+	help = nf_ct_helper_ext_add(ct, GFP_KERNEL_ACCOUNT);
 	if (!help) {
 		nf_conntrack_helper_put(helper);
 		return -ENOMEM;
diff --git a/net/netfilter/xt_CT.c b/net/netfilter/xt_CT.c
index e78660dfdf4b6..205bc6dd98125 100644
--- a/net/netfilter/xt_CT.c
+++ b/net/netfilter/xt_CT.c
@@ -91,7 +91,7 @@ xt_ct_set_helper(struct nf_conn *ct, const char *helper_name,
 		return -ENOENT;
 	}
 
-	help = nf_ct_helper_ext_add(ct, GFP_KERNEL);
+	help = nf_ct_helper_ext_add(ct, GFP_KERNEL_ACCOUNT);
 	if (help == NULL) {
 		nf_conntrack_helper_put(helper);
 		return -ENOMEM;
@@ -182,7 +182,7 @@ static int xt_ct_tg_check(const struct xt_tgchk_param *par,
 	if (info->flags & XT_CT_ZONE_MARK)
 		zone.flags |= NF_CT_FLAG_MARK;
 
-	ct = nf_ct_tmpl_alloc(par->net, &zone, GFP_KERNEL);
+	ct = nf_ct_tmpl_alloc(par->net, &zone, GFP_KERNEL_ACCOUNT);
 	if (!ct) {
 		ret = -ENOMEM;
 		goto err2;
@@ -190,7 +190,7 @@ static int xt_ct_tg_check(const struct xt_tgchk_param *par,
 
 	if ((info->ct_events || info->exp_events) &&
 	    !nf_ct_ecache_ext_add(ct, info->ct_events, info->exp_events,
-				  GFP_KERNEL)) {
+				  GFP_KERNEL_ACCOUNT)) {
 		ret = -EINVAL;
 		goto err3;
 	}
diff --git a/net/netfilter/xt_IDLETIMER.c b/net/netfilter/xt_IDLETIMER.c
index 155d6cc61dfde..2449c091cdf6d 100644
--- a/net/netfilter/xt_IDLETIMER.c
+++ b/net/netfilter/xt_IDLETIMER.c
@@ -148,7 +148,7 @@ static int idletimer_tg_create(struct idletimer_tg_info *info)
 {
 	int ret;
 
-	info->timer = kzalloc_obj(*info->timer);
+	info->timer = kzalloc_obj(*info->timer, GFP_KERNEL_ACCOUNT);
 	if (!info->timer) {
 		ret = -ENOMEM;
 		goto out;
@@ -159,7 +159,7 @@ static int idletimer_tg_create(struct idletimer_tg_info *info)
 		goto out_free_timer;
 
 	sysfs_attr_init(&info->timer->attr.attr);
-	info->timer->attr.attr.name = kstrdup(info->label, GFP_KERNEL);
+	info->timer->attr.attr.name = kstrdup(info->label, GFP_KERNEL_ACCOUNT);
 	if (!info->timer->attr.attr.name) {
 		ret = -ENOMEM;
 		goto out_free_timer;
@@ -197,7 +197,7 @@ static int idletimer_tg_create_v1(struct idletimer_tg_info_v1 *info)
 {
 	int ret;
 
-	info->timer = kmalloc_obj(*info->timer);
+	info->timer = kmalloc_obj(*info->timer, GFP_KERNEL_ACCOUNT);
 	if (!info->timer) {
 		ret = -ENOMEM;
 		goto out;
@@ -208,7 +208,7 @@ static int idletimer_tg_create_v1(struct idletimer_tg_info_v1 *info)
 		goto out_free_timer;
 
 	sysfs_attr_init(&info->timer->attr.attr);
-	info->timer->attr.attr.name = kstrdup(info->label, GFP_KERNEL);
+	info->timer->attr.attr.name = kstrdup(info->label, GFP_KERNEL_ACCOUNT);
 	if (!info->timer->attr.attr.name) {
 		ret = -ENOMEM;
 		goto out_free_timer;
diff --git a/net/netfilter/xt_LED.c b/net/netfilter/xt_LED.c
index caaaf4d2c5842..3cbb8d61d4175 100644
--- a/net/netfilter/xt_LED.c
+++ b/net/netfilter/xt_LED.c
@@ -111,11 +111,12 @@ static int led_tg_check(const struct xt_tgchk_param *par)
 	}
 
 	err = -ENOMEM;
-	ledinternal = kzalloc_obj(struct xt_led_info_internal);
+	ledinternal = kzalloc_obj(struct xt_led_info_internal,
+				  GFP_KERNEL_ACCOUNT);
 	if (!ledinternal)
 		goto exit_mutex_only;
 
-	ledinternal->trigger_id = kstrdup(ledinfo->id, GFP_KERNEL);
+	ledinternal->trigger_id = kstrdup(ledinfo->id, GFP_KERNEL_ACCOUNT);
 	if (!ledinternal->trigger_id)
 		goto exit_internal_alloc;
 
diff --git a/net/netfilter/xt_RATEEST.c b/net/netfilter/xt_RATEEST.c
index 91270d467ffdf..2f6b512b71e80 100644
--- a/net/netfilter/xt_RATEEST.c
+++ b/net/netfilter/xt_RATEEST.c
@@ -139,7 +139,7 @@ static int xt_rateest_tg_checkentry(const struct xt_tgchk_param *par)
 	}
 
 	ret = -ENOMEM;
-	est = kzalloc_obj(*est);
+	est = kzalloc_obj(*est, GFP_KERNEL_ACCOUNT);
 	if (!est)
 		goto err1;
 
diff --git a/net/netfilter/xt_TEE.c b/net/netfilter/xt_TEE.c
index 5d34ceb893eda..48b4104f08598 100644
--- a/net/netfilter/xt_TEE.c
+++ b/net/netfilter/xt_TEE.c
@@ -106,7 +106,7 @@ static int tee_tg_check(const struct xt_tgchk_param *par)
 		if (info->oif[sizeof(info->oif)-1] != '\0')
 			return -EINVAL;
 
-		priv = kzalloc_obj(*priv);
+		priv = kzalloc_obj(*priv, GFP_KERNEL_ACCOUNT);
 		if (priv == NULL)
 			return -ENOMEM;
 
diff --git a/net/netfilter/xt_hashlimit.c b/net/netfilter/xt_hashlimit.c
index 9af0fa895f730..57ac455bc3317 100644
--- a/net/netfilter/xt_hashlimit.c
+++ b/net/netfilter/xt_hashlimit.c
@@ -294,7 +294,7 @@ static int htable_create(struct net *net, struct hashlimit_cfg3 *cfg,
 		if (size < 16)
 			size = 16;
 	}
-	hinfo = kvmalloc_flex(*hinfo, hash, size);
+	hinfo = kvmalloc_flex(*hinfo, hash, size, GFP_KERNEL_ACCOUNT);
 	if (hinfo == NULL)
 		return -ENOMEM;
 	*out_hinfo = hinfo;
@@ -319,7 +319,7 @@ static int htable_create(struct net *net, struct hashlimit_cfg3 *cfg,
 	hinfo->count = 0;
 	hinfo->family = family;
 	hinfo->rnd_initialized = false;
-	hinfo->name = kstrdup(name, GFP_KERNEL);
+	hinfo->name = kstrdup(name, GFP_KERNEL_ACCOUNT);
 	if (!hinfo->name) {
 		kvfree(hinfo);
 		return -ENOMEM;
diff --git a/net/netfilter/xt_limit.c b/net/netfilter/xt_limit.c
index 87d74da14c0b7..ad48b6879b130 100644
--- a/net/netfilter/xt_limit.c
+++ b/net/netfilter/xt_limit.c
@@ -115,7 +115,7 @@ static int limit_mt_check(const struct xt_mtchk_param *par)
 		return -ERANGE;
 	}
 
-	priv = kmalloc_obj(*priv);
+	priv = kmalloc_obj(*priv, GFP_KERNEL_ACCOUNT);
 	if (priv == NULL)
 		return -ENOMEM;
 
diff --git a/net/netfilter/xt_quota.c b/net/netfilter/xt_quota.c
index b05c5c8dac78b..e21ec152d16a7 100644
--- a/net/netfilter/xt_quota.c
+++ b/net/netfilter/xt_quota.c
@@ -50,7 +50,7 @@ static int quota_mt_check(const struct xt_mtchk_param *par)
 	if (q->flags & ~XT_QUOTA_MASK)
 		return -EINVAL;
 
-	q->master = kmalloc_obj(*q->master);
+	q->master = kmalloc_obj(*q->master, GFP_KERNEL_ACCOUNT);
 	if (q->master == NULL)
 		return -ENOMEM;
 
diff --git a/net/netfilter/xt_recent.c b/net/netfilter/xt_recent.c
index d89021f704ba8..00cccf003cff5 100644
--- a/net/netfilter/xt_recent.c
+++ b/net/netfilter/xt_recent.c
@@ -391,7 +391,8 @@ static int recent_mt_check(const struct xt_mtchk_param *par,
 		goto out;
 	}
 
-	t = kvzalloc_flex(*t, iphash, ip_list_hash_size);
+	t = kvzalloc_flex(*t, iphash, ip_list_hash_size,
+			  GFP_KERNEL_ACCOUNT);
 	if (t == NULL) {
 		ret = -ENOMEM;
 		goto out;
diff --git a/net/netfilter/xt_statistic.c b/net/netfilter/xt_statistic.c
index 334e09771abf9..1ffc59d90bb0a 100644
--- a/net/netfilter/xt_statistic.c
+++ b/net/netfilter/xt_statistic.c
@@ -58,7 +58,7 @@ static int statistic_mt_check(const struct xt_mtchk_param *par)
 	    info->flags & ~XT_STATISTIC_MASK)
 		return -EINVAL;
 
-	info->master = kzalloc_obj(*info->master);
+	info->master = kzalloc_obj(*info->master, GFP_KERNEL_ACCOUNT);
 	if (info->master == NULL)
 		return -ENOMEM;
 	atomic_set(&info->master->count, info->u.nth.count);
diff --git a/net/netfilter/xt_string.c b/net/netfilter/xt_string.c
index 8ce25bc9b2775..52c1deb02cdc6 100644
--- a/net/netfilter/xt_string.c
+++ b/net/netfilter/xt_string.c
@@ -54,7 +54,7 @@ static int string_mt_check(const struct xt_mtchk_param *par)
 	if (conf->u.v1.flags & XT_STRING_FLAG_IGNORECASE)
 		flags |= TS_IGNORECASE;
 	ts_conf = textsearch_prepare(conf->algo, conf->pattern, conf->patlen,
-				     GFP_KERNEL, flags);
+				     GFP_KERNEL_ACCOUNT, flags);
 	if (IS_ERR(ts_conf))
 		return PTR_ERR(ts_conf);
 
-- 
2.53.0

