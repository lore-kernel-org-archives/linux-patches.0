Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875076;
	b=4cOm5P8dKQMup85Y7vsLMEXTUC3ikK8DFClMZjFHrSdnRn5c5WYhLakqsBDLX6phGcMp
	 9pp0diNP6+aGLL9LYnl7e3ugwy9Nhg7KTl7cUMAUMWz5qr/jMQGl+fi9d3ydOX61AQ+hx
	 xy9BmworksYcuMyO+kn4uBSwRiN1QlFygiE8vsJMpQZQecmUYKMwfbTt1b2OqREF9MKL/
	 /D43omyOb+GqZGWiPmZ6PbrSsa+gx84rYW3D+Te3rdvTRLksVe7XVz8qEHdo7xOIWl06s
	 pKwdabbOMoFOmlDfV+RSUz83/PZWSKtLNfzVexni/Pzvh/ugeFduo0ZlRlR0nz7z51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=F/DlBGEF/H0W9Qcf/uEhrAdwLA8dLfCCE1MaUAZ7xCk=;
	b=mqRPx+Tff0fcy8qR4i6biupsAdpQav0+gC3S5wAxkzNHfRfGMdF2Jw+1Uo9qRJU6prWX
	 nItKw+rb6re9cUHVqy/mztqCqSxbrhaPeZC4wboKidee6P7yeFBZHWKkSmWjtmpdUvc48
	 wABuqCXXsS5QjTjzjR37fqYbL2tg0PGXxNLLq3v+ZAvnMIIj4rBPuPmtr7Lb9UYYCAU/R
	 nkp6/evqwaT1mSaDT/920Xx5AC3inCC3jjLcl9GHj4SCSscfe3inO3A6T3r1yG8gS6jg8
	 FRi4dk3XzS481z3Dq2v6BR99PmjZvOIrhDvwi8RfuLyArDVbFxmCBrLr2MNKhkWT1jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYinEFMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835466178E57;
	Mon, 21 Dec 2026 17:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYinEFMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9101F000DB;
	Mon, 21 Dec 2026 17:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875076;
	bh=F/DlBGEF/H0W9Qcf/uEhrAdwLA8dLfCCE1MaUAZ7xCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jYinEFMzRYvdK65EaK9zXLW9GV4TbBwycAiyrj0V36cAymX01prcvRxPqLXLum7BB
	 jUCPlSUi9X8HXZ5JNOM8hv/EoOqwQ56gYjqbmhhvxLq2+w+3C+9hClmI7Wi7m48giy
	 CVGa0TeYzXtk1ri63HeWZkj5YklWppAc7oGQ0tdDENyXahLVsZ5ZcmUtVCv9h3f4bz
	 M8nSGEVC33LvBKzKeRGFPRj4oX4rQQycOqu4+KZVOu2bMQvXUbhPsjIcUxgCFerXyF
	 HjLJT5ne7Gce6kT9HX1KXlqtr1GEsp7uE26tKEveS48Ugy5odd9hvS+/wQ2S9Tf4hU
	 5yc91ijy8jYAg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michal Luczaj <mhal@rbox.co>,
	Sashiko <sashiko-bot@kernel.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] bpf, sockmap: Restrict iter-context sockmap updates to iter/sockmap
Date: Mon, 21 Dec 2026 12:05:42 -0500
Message-ID: <20261221171316.1184659-1027-sashal@kernel.org>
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

From: Michal Luczaj <mhal@rbox.co>

[ Upstream commit 18f6c47d1097b703814e97c79239ce9dafb160f8 ]

Among tracing progs, allow only iter/sockmap to update sockmaps and
sockhashes. Previously, any BPF_TRACE_ITER program could perform these
updates, which caused locking issues in specific scenarios [1][2][3]. This
tightening is part of the broader effort to lock down the BPF API [4].

[1]: commit 4d328dd69538 ("bpf, sockmap: Fix af_unix iter deadlock")
[2]: commit 64c2f93fc325 ("bpf, sockmap: Take state lock for af_unix iter")
[3]: https://msgid.link/87echn2fhd.fsf@cloudflare.com
[4]: https://msgid.link/akRZ_e7DJh2aP-2i@john-p8

Reported-by: Sashiko <sashiko-bot@kernel.org>
Suggested-by: Jakub Sitnicki <jakub@cloudflare.com>
Signed-off-by: Michal Luczaj <mhal@rbox.co>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261107-sockmap-update-limit-iter-v3-2-7c0bad1ad036@rbox.co
Closes: https://msgid.link/20260626205814.BAC3C1F000E9@smtp.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `18f6c47d1097` to the checked-out v7.3.6 tree.** Its verifier
still treats every tracing iterator as a safe context for sockmap
mutation. The two earlier AF_UNIX fixes are present, but their locks
protect the UNIX socket iterator. They do not supply socket ownership to
`iter/task_file`, the specific gap the sockmap maintainers identified.
The candidate closes that gap at program load time and applies cleanly.

Carry the selftest adjustment `271e7fdce958` with the fix. For
regression coverage, also take `e16c83fa764f` and its GCC BPF test
correction `7543d8d314b2`. I verified that all three test changes apply
in sequence to this checkout.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `bpf, sockmap` · `Restrict` · Among tracing iterators,
permit only `iter/sockmap` to mutate sockmaps and sockhashes. |
| 1.2 Trailers | `Reported-by` Sashiko `<sashiko-bot@kernel.org>`.
`Suggested-by` Jakub Sitnicki `<jakub@cloudflare.com>`. `Signed-off-by`
Michal Luczaj `<mhal@rbox.co>` and Alexei Starovoitov
`<ast@kernel.org>`. `Reviewed-by` Jiayuan Chen
`<jiayuan.chen@linux.dev>`. `Link` points to the [v3
submission](https://patch.msgid.link/20261107-sockmap-update-limit-
iter-v3-2-7c0bad1ad036@rbox.co). `Closes` points to the [Sashiko
report](https://msgid.link/20260626205814.BAC3C1F000E9@smtp.kernel.org).
No `Fixes`, `Tested-by`, `Acked-by`, or stable `Cc` appears. |
| 1.3 Body | The author identifies the blanket iterator permission as
the root cause and cites two earlier AF_UNIX locking fixes, a discussion
of socket ownership, and the broader BPF API restriction effort. The
message gives no affected release or new crash trace. [Ownership
discussion](https://msgid.link/87echn2fhd.fsf@cloudflare.com) · [API
discussion](https://msgid.link/akRZ_e7DJh2aP-2i@john-p8) |
| 1.4 Hidden fix | The locking purpose is explicit. One detail is
clearer in the code than in the subject: the restriction covers generic
**delete** as well as **update**. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `kernel/bpf/verifier.c`, **+3/−1**. Only
`may_update_sockmap()` changes. |
| 2.2 Before and after | The first edit reads the attachment name from
`prog->aux`. The second changes the tracing condition from accepting any
`BPF_TRACE_ITER` to requiring the exact suffix `sockmap` after
`bpf_iter_`. Other iterator targets reach the existing rejection
diagnostic. This happens during normal program verification. |
| 2.3 Mechanism | This corrects a permission check whose safety
assumption depends on the iterator target. Both socket-map types use
that check for generic mutation. Lookup, redirect, and the dedicated
socket helpers have separate verifier cases. |
| 2.4 Quality and risk | The local verifier validates the BTF target
name and iterator prefix before it examines helper calls. The suffix
comparison therefore has the precondition it needs. The material
regression risk is compatibility: a previously accepted non-sockmap
iterator using either mutation helper will fail to load. [Local
verifier](/home/sasha/linux-cve/kernel/bpf/verifier.c:9088) · [Iterator
target validation](/home/sasha/linux-cve/kernel/bpf/bpf_iter.c:346) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `0126240f448d` introduced the broad iterator permission.
`6550f2dddfab` enabled updates using the BTF socket pointers available
to iterators. Both first appear in the v5.10 release cycle.
`98e948fb60d4` later routed deletion through the same policy. All three
are ancestors of local `HEAD`. |
| 3.2 Introducing fix reference | The candidate has no `Fixes` trailer.
I followed both body references. `4d328dd69538` records a recursive
AF_UNIX socket lock. `64c2f93fc325` records a KASAN use-after-free
involving the UNIX peer during a state transition. Both fixes are in
v7.3.6, and its UNIX iterator takes `lock_sock()` and
`unix_state_lock()` around the callback. [Local UNIX
iterator](/home/sasha/linux-cve/net/unix/af_unix.c:3755) |
| 3.3 Related history | `be39165224d0` already restricts mutation from
several packet-processing program types. It leaves the tracing-iterator
allowance intact. The candidate is patch 2 of an eight-patch series. Its
immediate neighbors adjust the old positive selftest and add a negative
one. |
| 3.4 Author | Local history shows Michal Luczaj contributed multiple
sockmap fixes, including `66efd3368ae1` for unhashed UDP sockets and
`ed1fc5d76b81` for element replacement versus close. The local sockmap
maintainer entry lists Jakub Sitnicki, Jiayuan Chen, and John Fastabend.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:5005) |
| 3.5 Prerequisites | The cover letter identifies two iterator-target
validation changes that allowed v2 to drop an extra program-type check.
Their local equivalents, `b741414a94a7` and `85ffb0a65f29`, are both
present. The latter rejects iterator programs with a target program
before their target name can be used here. No missing runtime
prerequisite was found. [Series cover
letter](https://lore.kernel.org/bpf/20261107-sockmap-update-limit-
iter-v3-0-7c0bad1ad036@rbox.co/) |

### Phase 4 — Mailing list and external evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID. It
found v1 on October 16, v2 on November 2, and v3 on November 7, 2026. V1
discussion raised target-name validation and whether the retained
`iter/sockmap` context guarantees the provenance of every socket
argument. V3 is the matched revision. Jiayuan reviewed patch 2. I found
no NAK or stable nomination for it in the retrieved v3 thread. [V1 discu
ssion](https://lore.kernel.org/bpf/DM6O08VBRY20.1PFUYACCZ38JL@gmail.com/
) · [V3 review](https://lore.kernel.org/bpf/47eae9bc-6d8b-4b73-8fe7-
869753ef9600@linux.dev/) |
| 4.2 Recipients | `b4 dig -w` identified all three local sockmap
maintainers, BPF maintainer Alexei Starovoitov, iterator maintainer
Yonghong Song, and the BPF, netdev, and kselftest lists among the
recipients. Jiayuan’s review is independently present in the thread. |
| 4.3 Report | Sashiko’s report concerned socket state and reference
handling. In the replies, Michal identified `iter/task_file` as a
context without exclusive socket access. Jakub agreed and proposed this
restriction. John endorsed it. This establishes a concrete locking gap.
The thread gives no production-user count or v7.3.6 crash attributable
to that path. [Michal’s analysis](https://lore.kernel.org/bpf/26ecbce0-
48ad-4b53-a0b7-34b59870e010@rbox.co/) · [Jakub’s
conclusion](https://msgid.link/87echn2fhd.fsf@cloudflare.com) · [John’s
endorsement](https://lore.kernel.org/bpf/akWbSP5aMxLYSmM8@john-p8/) |
| 4.4 Series and tests | Patch 1 removes a now-invalid update from the
UNIX iterator selftest. Patch 3 adds rejection coverage. Later patches
cover iterator documentation, `bpf_sock_destroy()`, trusted pointers,
and a build issue. The standard `test_progs` jobs passed on x86-64,
arm64, and s390x. Two GCC BPF jobs failed specifically on the new
negative test. `7543d8d314b2` identifies the CO-RE relocation error that
prevented that test from reaching the verifier check. Both GCC BPF jobs
passed in the correction’s CI run. [Original
CI](https://github.com/kernel-patches/bpf/actions/runs/42401258507) ·
[Test correction](https://patch.msgid.link/20261117122417.340562-1-
jiayuan.chen@linux.dev) · [Corrected CI](https://github.com/kernel-
patches/bpf/actions/runs/44083943280) |
| 4.5 Stable history | The archive search located historical stable
postings of the earlier AF_UNIX deadlock fix. Searches for an
independent stable nomination or objection to **this** restriction were
inconclusive. Neither result determines the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `may_update_sockmap()` is the sole modified
function. |
| 5.2 Callers | Its two call sites are the `BPF_MAP_TYPE_SOCKMAP` and
`BPF_MAP_TYPE_SOCKHASH` branches of `check_map_func_compatibility()`,
reached from `check_helper_call()`. [Verifier call
sites](/home/sasha/linux-cve/kernel/bpf/verifier.c:9256) |
| 5.3 Callees | The predicate resolves the effective program type,
checks the helper and attachment, and issues the existing `verbose()`
diagnostic on rejection. Its new operation is a string comparison. It
acquires no socket or map lock. |
| 5.4 Reachability | `BPF_PROG_LOAD` reaches `bpf_prog_load()` and
`bpf_check()`. At execution time, a read of an iterator FD dispatches
its `show` callback. The task-file callback runs the program with a file
reference and takes no socket ownership. The local socket-map update
operation takes `bh_lock_sock()` and checks socket state. That spinlock
does not establish exclusive process-context ownership. This agrees with
the maintainer discussion. [Program load](/home/sasha/linux-
cve/kernel/bpf/syscall.c:2940) · [Task-file callback](/home/sasha/linux-
cve/kernel/bpf/task_iter.c:345) · [Map update](/home/sasha/linux-
cve/net/core/sock_map.c:600) |
| 5.5 Similar patterns | The local TCP and UDP iterators explicitly take
the socket lock for full TCP sockets and UDP sockets respectively. The
UNIX iterator also takes its state lock. These callbacks demonstrate why
`BPF_TRACE_ITER` alone cannot establish a common locking guarantee. The
local positive `iter/sockmap` selftest exercises the retained
permission. [TCP](/home/sasha/linux-cve/net/ipv4/tcp_ipv4.c:3233) ·
[UDP](/home/sasha/linux-cve/net/ipv4/udp.c:3558) · [Positive verifier
test](/home/sasha/linux-
cve/tools/testing/selftests/bpf/progs/verifier_sockmap_mutate.c:108) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and code | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138`. The Makefile agrees. The broad condition is present at
[verifier.c:9102](/home/sasha/linux-cve/kernel/bpf/verifier.c:9102). |
| 6.2 Application | `git apply --check --verbose` accepted both
candidate hunks with a line-number offset and no conflict. The current
UNIX selftest calls the newly forbidden helper and expects program load
to succeed. I applied the three companion test changes to temporary
copies of the local files in sequence. All applied cleanly. [UNIX
selftest](/home/sasha/linux-
cve/tools/testing/selftests/bpf/progs/bpf_iter_unix.c:87) · [Load
expectation](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/bpf_iter.c:593) |
| 6.3 Equivalent fixes | The AF_UNIX locking fixes, UDP state check, and
restrictions on other program types are present. Inspection of the
actual predicate confirms that none implements this iterator-target
restriction. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** The changed file is the BPF verifier.
The behavior change is confined to socket-map operations from tracing
iterators. |
| 7.2 Activity | The last 20 path-limited commits show active verifier
maintenance, including stack validation, callback restrictions, and
iterator-target checks. Blame establishes that this particular
permission substantially predates that recent work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Config- and workload-specific: kernels supporting the
BPF syscall and networking, running tracing iterators that mutate
sockmaps or sockhashes. The workspace `.config` has `CONFIG_BPF_SYSCALL`
disabled. The v7.3.6 source supports affected configurations. |
| 8.2 Trigger | A suitably authorized user loads a tracing iterator
using a generic socket-map mutation helper, and the iterator executes on
read. Tracing-program load checks BPF and performance-monitoring
capability, with the kernel’s capability fallback and token rules.
Ordinary unprivileged load is rejected. Deployment frequency is
unverified. [Capability checks](/home/sasha/linux-
cve/kernel/bpf/syscall.c:2983) · [Token rules](/home/sasha/linux-
cve/kernel/bpf/token.c:11) |
| 8.3 Severity | **High for locking correctness.** The remaining
ownership gap is verified in local source and confirmed in review. The
cited deadlock and KASAN use-after-free demonstrate the seriousness of
incorrect socket-lock assumptions. Both historical failures have their
own fixes in this tree. A fresh crash or leak through `iter/task_file`
on v7.3.6 is unverified. |
| 8.4 Balance | **Benefit outweighs the compatibility risk.** The
verifier can exclude the identified context before execution, with four
changed lines and no change to runtime locking. The cost is concrete:
programs relying on mutation from another iterator will fail
verification, including the existing UNIX selftest until updated. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for backporting rests on the local ownership
gap, agreement from the sockmap maintainers, validated attachment names,
retained `iter/sockmap` coverage, and clean application. The evidence
against is the deliberate narrowing of accepted programs and the need to
carry the test adjustment. Production prevalence, a new local crash, and
independent stable-list nomination remain unverified. The candidate
restricts iterator targets; it does not establish the provenance of
every pointer a permitted program can obtain.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Target validation precedes
the comparison. Local predicate checks and upstream standard BPF test
jobs passed. The GCC negative-test failure was identified and corrected.
|
| Fixes a real bug | **PASS** | The verifier admits a context that lacks
the required socket ownership. Local code and the maintainer exchange
agree. |
| Important issue | **PASS** | The faulty permission concerns socket-
state synchronization during map mutation, with documented serious
failures in this class. |
| Small and contained | **PASS** | One verifier function, +3/−1. |
| No new features or APIs | **PASS** | Narrows an existing helper
permission. |
| Applies to this tree | **PASS** | Clean application to v7.3.6. Both
attachment-validation prerequisites are present. |

**9.3 Record:** No exception category is needed. This is a verifier
correctness fix.

**9.4 Record:** Include the runtime fix and align the selftests as
described above.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the checkout root and project memory location. No matching
`memory/` directory existed. A bounded search on local `master` returned
no match. A path-limited search including `origin/master` identified
`18f6c47d1097b703814e97c79239ce9dafb160f8`. `git show` verified its
author, subject, references, and trailers. |
| 2 | `git show --numstat` and the full diff verified +3/−1. Read the
local predicate, both callers, the BTF name assignment, the prefix
check, and the order of attachment and instruction validation. |
| 3 | Ran line-limited blame, path-limited file and author history,
targeted message searches, `git show` on the introducing and related
commits, and `merge-base --is-ancestor` against `HEAD` and release tags.
These established the v5.10 origin, later delete policy, earlier fixes,
and local prerequisite equivalents. Cross-checked reviewer roles in
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Direct web fetches failed
and an initial mbox request returned HTTP 503. A retry retrieved v3, and
`b4 mbox` retrieved v1, v2, the report, and both linked discussions.
Stable-index queries encountered HTTP 403/404; a configured archive
query recovered postings of the historical fix. Cross-checked Patchwork,
GitHub job results, failure annotations, the test correction, and its
successful CI jobs. Raw GitHub job logs required repository-admin
access. |
| 5 | No semcode tool was available. Traced callers, helper dispatch,
target registration, iterator reads, callback locking, socket lookup,
and map operations directly in local source. Compared UNIX, TCP, UDP,
and task-file iterator callbacks and the positive sockmap test. |
| 6 | Verified `HEAD` and Makefile version. Dry-ran the runtime patch
and applied the companion diffs to temporary copies. Compiled the exact
baseline and patched predicate bodies in an isolated harness with
program-type resolution and logging stubbed: **33 assertions passed
before and 33 after**. This tested the decision logic. No patched v7.3.6
kernel was booted. |
| 7 | Read the BPF, iterator, and sockmap maintainer entries and
inspected the last 20 path-limited commits for the verifier and
subsystem. |
| 8 | Checked Kbuild, `.config`, load authorization, iterator execution,
socket locking, the earlier lockdep and KASAN reports, and the local
selftest’s load expectation. No production incident count or new v7.3.6
runtime failure was verified. |
| 9 | Checked the conclusion against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7), confirmed upstream ancestry, and verified that the tracked
checkout remained clean. |

**YES**

 kernel/bpf/verifier.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 8af8d02332a41..57424172f8548 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -9114,6 +9114,7 @@ static bool may_update_sockmap(struct bpf_verifier_env *env, int func_id)
 {
 	enum bpf_attach_type eatype = env->prog->expected_attach_type;
 	enum bpf_prog_type type = resolve_prog_type(env->prog);
+	const char *afname = env->prog->aux->attach_func_name;
 
 	if (func_id != BPF_FUNC_map_update_elem &&
 	    func_id != BPF_FUNC_map_delete_elem)
@@ -9124,7 +9125,8 @@ static bool may_update_sockmap(struct bpf_verifier_env *env, int func_id)
 	 */
 	switch (type) {
 	case BPF_PROG_TYPE_TRACING:
-		if (eatype == BPF_TRACE_ITER)
+		if (eatype == BPF_TRACE_ITER &&
+		    !strcmp(afname + strlen(BPF_ITER_FUNC_PREFIX), "sockmap"))
 			return true;
 		break;
 	case BPF_PROG_TYPE_SOCK_OPS:
-- 
2.53.0

