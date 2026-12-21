Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873691;
	b=4jxXeiad1Od6MGYKbqmDImRF3CiYZmp4Q35zi2lJnu4l3/jN5cGi3VFvFQ3rAy1wUcVb
	 Xsolqrn8L7+Q0ackp1+Dequ6lE6smbHZNFWlIdtP44z8agh36erHSJsInHKY74CW2uLw7
	 G885unOugoFbhgM5WAUbVTj7vSVkL+p2qjua1qf1fD01uKQhyC7rWDR3mdWDJfY/KlGoY
	 FRrlK88HtEz5BEtcjHuTgiSm2zKD1Ki67cdjtAYP2WsZty2bHElYbIJLlQbrtld73nldC
	 Eu5TJdARJrKZUfNsI2Mq0bqtFER/0tZVY3SpgNbGiDVK1gIno9n5yhNgtzsBv7pfprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9sQtibMdwExujLl0Ni5VzcHfo9pgFU5a58snpng12G8=;
	b=e1wzIPFVYtl1Di9KINtux3dEy6RHZzD+cV9A0q7vZrEjI2v00Ss28F32ZNpzEwYnv1fx
	 vq9NpBdG/9ME5Fckel48LtsgMjCkWHHrHhnCCoFJHDrs7LKepfgq+o+mMlI3/1r34RcMn
	 BGo6RdWx7NdXU/4oPJyAtbSG5FJlOUnvLqnUeV6NMhuu+Hwq6UuAqC/RrSF6xqZade0Wt
	 NjeJ0ZzwZEATuSoYg2YtJLno6c7DNaJMwWrzJ/3qBQW+EFVGY7HCpC8LgVQlIbSuLy3ka
	 oeIQVRCvIFN54lAYIi/ToNQXWkUQw+WUkbYRRqC4rdDv70rJLl0NoNnb8zYeK3ei44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhmE1VDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C25606EB2E;
	Mon, 21 Dec 2026 17:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhmE1VDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1B21F000DA;
	Mon, 21 Dec 2026 17:21:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873691;
	bh=9sQtibMdwExujLl0Ni5VzcHfo9pgFU5a58snpng12G8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BhmE1VDJ45FV5fRxKZY0mXjsn/Nh6hkHwuiwdxkg51epyHU5Mc8VhUU/et55wVWY8
	 HvtlWKzZkcbJMVBXPQrZG6ESSmLOUv+1diCfeaJJzXd2ve6W5EcWP5VVCOSRedPyl8
	 jnTbAw10bPbbqn4TPpmSz1XEmjQsvGxmTRbckSQT1IBu4dlatreRf3Md/N3/3+30n6
	 aR1rnHaqTCNSKYRIomH899+tHLSTpGQcvL0k/k+W7n5aPa7Exwh+Gxj6tk7SsKDQtE
	 XkuFmN+WmNwBFgXqnLfJeRqA0dwtHOmpbGKFtt/5ZbQ6GZbrSW94bYU8B0ZMNGC3r5
	 5SH2Vtzm3Z3DA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Luis Vieira <luisflavieira@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	daniel@iogearbox.net,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] libbpf: Fix program log buffer size validation
Date: Mon, 21 Dec 2026 11:53:03 -0500
Message-ID: <20261221171316.1184659-268-sashal@kernel.org>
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

From: Luis Vieira <luisflavieira@gmail.com>

[ Upstream commit 8cca9a6bb68181bf50f3a9b4c54c06cd695be4dc ]

bpf_program__set_log_buf() checks the existing prog->log_size instead
of the incoming log_size argument when enforcing the UINT_MAX limit.
As a result, an oversized value can be accepted.

The setter also accepts a non-NULL log_buf with a zero log_size, while
bpf_prog_load() rejects mismatched log buffer and size values.

Validate the log buffer and size pair consistently with bpf_prog_load(),
and check the supplied log_size against UINT_MAX.

Signed-off-by: Luis Vieira <luisflavieira@gmail.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Acked-by: Mykyta Yatsenko <yatsenko@meta.com>
Link: https://lore.kernel.org/bpf/20260915-libbpf-log-buf-fix-v2-1-2feca3fa4842@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8cca9a6bb681` to the checked-out Linux v7.3.6 tree.** I
reproduced a failure that persists beyond the caller’s original mistake.
On the unpatched 64-bit library, `bpf_program__set_log_buf()` accepted
`UINT_MAX + 1`, stored it, and then rejected both a valid replacement
buffer and a request to clear the buffer. With the patch, the setter
rejected the oversized request, preserved the previous configuration,
and accepted both subsequent calls.

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `libbpf`. Action `Fix`. The stated intent is
to validate the buffer and size supplied to the per-program verifier-log
setter. |
| 1.2 Tags | `Signed-off-by: Luis Vieira <luisflavieira@gmail.com>`;
`Signed-off-by: Andrii Nakryiko <andrii@kernel.org>`; `Acked-by: Mykyta
Yatsenko <yatsenko@meta.com>`; `Link:` to the [v2
submission](https://lore.kernel.org/bpf/20260915-libbpf-log-buf-
fix-v2-1-2feca3fa4842@gmail.com/). The committed message has no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies two incorrect successes. The setter
checks the *stored* size against `UINT_MAX`, and its pointer check
accepts a non-NULL buffer with zero size. The lower-level loader rejects
that second combination. The message gives no affected version, crash
trace, or field report. |
| 1.4 Hidden fix | The subject explicitly identifies a bug. The
additional consequence established locally is that storing an oversized
value prevents subsequent valid setter calls on the same program. |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `tools/lib/bpf/libbpf.c`, with two
insertions and two deletions in one hunk. The only modified function is
`bpf_program__set_log_buf()`. |
| 2.2 Before and after | The first condition used to reject only NULL
with nonzero size. It now rejects either pointer/size mismatch. The
second condition used to validate `prog->log_size`. It now validates the
incoming `log_size` before assigning either field. |
| 2.3 Mechanism | This is an input-validation and state-management bug.
Once the old setter stores an oversized value, the stale-value check
rejects every later otherwise-valid update. The new check prevents that
state from being created. |
| 2.4 Quality and risk | Both edits are confined to pre-load argument
validation. The loaded-object guard and successful assignment path are
intact. The observable compatibility change is earlier `-EINVAL` for
invalid inputs, including a non-NULL zero-sized buffer that could
previously go unused if loading succeeded without logging. [Local
setter](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:9979) · [Log
selection and retry](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:8071)
|

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Origin | Blame attributes both faulty predicates to
`b3ce90795035`, *libbpf: Add per-program log buffer setter and getter*.
Its diff introduces both lines. Ancestry checks place it after v5.16 and
in v5.17-rc1, and confirm it is an ancestor of this checkout. |
| 3.2 `Fixes` target | The committed patch has no target to follow. The
original v1 submission named `b3ce90795035`, independently corroborating
blame. |
| 3.3 Nearby changes | `e8af068239ca` changed error reporting through
`libbpf_err()`. `9a9e347835d0` changed the object-state guard. Both
predicates survived those edits. Recent local commit `ad60225d9958`
concerns log-level propagation for light skeleton loaders. |
| 3.4 Author | Luis Vieira also authored nearby libbpf fixes for ELF
symbol-table entry size and cleanup on invalid CO-RE relocation offsets.
The local `MAINTAINERS` file lists Andrii Nakryiko, the committer and
original setter author, as a libbpf maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:5019) |
| 3.5 Dependencies | The patch uses existing parameters, constants, and
error handling. It is a standalone submission. Applying it to a copy of
the checkout and building the library required no prerequisite change. |

### Phase 4 · Mailing-list review

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the commit by patch
ID. V1 was posted September 14, 2026. Mykyta Yatsenko agreed with the
size correction, suggested checking both pointer/size mismatches,
questioned the need for a dedicated unit test, and suggested targeting
`bpf-next`. V2 on September 15 incorporated that feedback and received
his ack. It was the latest revision found. Neither retrieved thread
contains a human NAK or explicit stable nomination. [V1 review](https://
lore.kernel.org/bpf/05221557-59b5-4d93-ac55-d9e372d0862b@gmail.com/) ·
[V2 thread](https://lore.kernel.org/bpf/20260915-libbpf-log-buf-
fix-v2-1-2feca3fa4842@gmail.com/) |
| 4.2 Review coverage | The recipients included both listed libbpf
maintainers, Andrii Nakryiko and Eduard Zingerman, listed reviewer Ihor
Solodrai, and the BPF and Linux kernel mailing lists. Mykyta supplied
the explicit ack. [V2 acknowledgement](https://lore.kernel.org/bpf/f0508
8d8-749f-450b-96d6-a1df93edc02d@gmail.com/) |
| 4.3 Bug report and testing | The commit link leads to the patch. The
two threads contain seven messages in total. I found no separate user
report or affected-user count. V1 proposed an oversized-input selftest,
which v2 removed during review. The linked CI job was an automated code
review that raised a `Fixes`-tag question. Runtime evidence for this
assessment comes from the local tests below. [V1
submission](https://lore.kernel.org/bpf/20260914-libbpf-log-buf-
fix-v1-1-f592caffcc71@gmail.com/) · [CI job](https://github.com/kernel-
patches/bpf/actions/runs/35007077686) |
| 4.4 Series | V1 and v2 are revisions of one patch. Neither submission
identifies a companion patch required for the fix. |
| 4.5 Stable discussion | I found no stable-specific discussion. The
stable archive returned HTTP 404 for the targeted searches, while a
control search found the v7.3.6 release thread. An archive-wide absence
is unverified and has no bearing on the verdict. |

### Phase 5 · Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `bpf_program__set_log_buf()` is the sole modified
function. Its declaration is public and its symbol is exported by
libbpf. [Declaration](/home/sasha/linux-cve/tools/lib/bpf/libbpf.h:1021)
· [Symbol map](/home/sasha/linux-cve/tools/lib/bpf/libbpf.map:321) |
| 5.2 Callers | A tree-wide exact-symbol search found 12 direct calls
across seven BPF selftest files, covering log buffers, log fixups,
tracing failures, function replacement, struct-ops, and the shared test
loader. These are userspace callers configuring programs before load.
[Log-buffer selftest](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/log_buf.c:64) · [Shared test
loader](/home/sasha/linux-
cve/tools/testing/selftests/bpf/test_loader.c:755) |
| 5.3 Callees | The setter’s only callee is `libbpf_err()`, which sets
`errno` for a negative return. Success stores the pointer and size. The
setter allocates no memory, takes no lock, and issues no syscall. [Error
helper](/home/sasha/linux-cve/tools/lib/bpf/libbpf_internal.h:603) |
| 5.4 Load path | `bpf_object__load()` reaches `bpf_object_load()` →
`bpf_object__load_progs()` → `bpf_object_load_prog()` →
`bpf_prog_load()`. The program’s custom buffer is selected when logging
is active, including a retry after an initial load failure. Its `size_t`
length is assigned to a `__u32` load option. The lower-level loader
rejects non-NULL/zero before its program-load syscall. I also verified
that rejection by calling it directly. [Buffer selection and
conversion](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:8078) · [Option
type](/home/sasha/linux-cve/tools/lib/bpf/bpf.h:119) · [Loader
check](/home/sasha/linux-cve/tools/lib/bpf/bpf.c:355) |
| 5.5 Similar checks | `bpf_prog_load()` already uses the proposed
symmetric pointer/size check. Object-open and BTF-load code check the
incoming length against `UINT_MAX`. The per-program setter was the only
matching check against a stored `->log_size` in `tools/lib/bpf`.
[Object-open check](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:8528) ·
[BTF-load check](/home/sasha/linux-cve/tools/lib/bpf/bpf.c:1338) |

### Phase 6 · Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The Makefile agrees. Both original checks are present
in the local setter. [Version](/home/sasha/linux-cve/Makefile:2) ·
[Faulty predicates](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:9981) |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded with
a 12-line offset. The unmodified upstream diff also applied to a
temporary source copy, which built successfully. No adjustment was
necessary. |
| 6.3 Equivalent fix | The path-limited history search found no
equivalent setter fix. Direct inspection and the unpatched runtime test
confirm that both defects are still present. |

### Phase 7 · Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, scoped to the userspace libbpf
library shipped with the kernel source. The changed code configures per-
program verifier logging. |
| 7.2 Activity | The latest 20 local `tools/lib/bpf` history entries
include November fixes to loader logging, struct-ops validation, BTF
bounds checking, and program cloning. Blame establishes that the faulty
predicates predate this recent activity. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Applications using this tree’s libbpf to
configure a per-program verifier-log buffer. The oversized-input case
requires `size_t` to represent values above `UINT_MAX`. The non-
NULL/zero case has no such width requirement. |
| 8.2 Trigger | A single invalid setter call is sufficient. I reproduced
the setter behavior under UID 1000 on an opened BPF object, without
loading a program. No timing condition is involved. Field frequency is
unknown. |
| 8.3 Severity | **MEDIUM functional impact.** The old setter reports
success, stores an unusable configuration, and in the oversized case
prevents even a valid replacement or clear on that program. A non-
NULL/zero pair can instead surface as a later load-time `-EINVAL` when
logging is used. No kernel crash, corruption, or security impact was
established. |
| 8.4 Trade-off | **Modest, demonstrated benefit and very low backport
risk.** The patch makes failures actionable at the API call that
supplied the invalid arguments and preserves the preceding usable state.
Valid configurations and the inclusive `UINT_MAX` setter boundary passed
the before-and-after tests. |

### Phase 9 · Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** reproducible false success and
persistent configuration failure, a longstanding defect in this
checkout, reviewer acknowledgement, successful build, and clean
application. **Against:** the caller must supply invalid arguments, and
applications can observe an earlier error. **Unresolved:** production
incidence, separate stable-list discussion, and end-to-end effects in
deployed applications. |
| 9.2 Stable rules | **1 PASS** — both predicate changes are directly
verifiable and the local API tests passed. **2 PASS** — an ordinary
userspace caller can observe the wrong return and stored state. **3
PASS** — the persistent rejection of valid corrections and potential
loss of verifier diagnostics give this a concrete, moderate user impact
under the local rules. **4 PASS** — one function, +2/−2. **5 PASS** —
the existing API and ABI are preserved. **6 PASS** — the patch applied
and built against v7.3.6. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10) |
| 9.3 Exceptions | None applies. The technical basis is a user-visible
correctness fix. |
| 9.4 Decision | The demonstrated failure of subsequent valid calls is
sufficient to justify this two-condition backport to v7.3.6. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository root, detached HEAD, release tag, and
Makefile version. The matching project directory had no `memory/` index.
A date- and path-limited subject search located the upstream commit on
`origin/master`. `git show` confirmed its message, author, committer,
and trailers. |
| 2 | Inspected the original diff, `--numstat`, local setter body, and
loader checks. Confirmed one hunk, +2/−2, and validation before
assignment. `git diff --check` passed. |
| 3 | Ran line-limited blame, inspected `b3ce90795035`, and checked
ancestry against v5.16, v5.17-rc1, and HEAD. Inspected the two
intervening error/state changes, recent file history, author-filtered
libbpf history, function-name history, and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes separately
after the combined invocation reported mutually exclusive options.
Retrieved v1 with `b4 mbox` and read both threads. Direct web fetches
failed, but `b4` recovered the original mail. The archive search found
the same seven messages. The dedicated stable queries returned 404 and
the control query succeeded. Checked the linked CI job’s type and
result. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to identify direct callers, follow the load chain, inspect
the exported API and integer types, and compare sibling checks. A direct
call to the local `bpf_prog_load()` with non-NULL/zero returned
`-EINVAL` with `errno == EINVAL`. |
| 6 | Dry-ran the upstream diff, applied it to a temporary copy, and
built both local static libraries. The initial make invocation needed a
trailing slash on `OUTPUT`; both corrected builds completed. Final
status showed no changes under the library or selftest paths. |
| 7 | Inspected the latest 20 path-limited subsystem history entries and
the local libbpf maintainership entry. |
| 8 | Linked the same public-API harness against each library. Checked
return code, error `errno`, stored pointer, and stored size for clear,
ordinary valid input, each pointer/size mismatch, `UINT_MAX`, `UINT_MAX
+ 1`, valid replacement, and subsequent clear. All eight observed
outcomes per build matched the analysis. The test exercised the setter
on a real opened object. Full kernel loading and 32-bit runtime behavior
were not tested. |
| 9 | Read the checked-out stable rules and compared them with the
scope, applicability, review, and functional results. The verdict relies
on the reproduced userspace failure. |

**YES**

 tools/lib/bpf/libbpf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index db9f790333cc7..06a7b948c8953 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9976,9 +9976,9 @@ const char *bpf_program__log_buf(const struct bpf_program *prog, size_t *log_siz
 
 int bpf_program__set_log_buf(struct bpf_program *prog, char *log_buf, size_t log_size)
 {
-	if (log_size && !log_buf)
+	if (!!log_buf != !!log_size)
 		return libbpf_err(-EINVAL);
-	if (prog->log_size > UINT_MAX)
+	if (log_size > UINT_MAX)
 		return libbpf_err(-EINVAL);
 	if (prog->obj->state >= OBJ_LOADED)
 		return libbpf_err(-EBUSY);
-- 
2.53.0

