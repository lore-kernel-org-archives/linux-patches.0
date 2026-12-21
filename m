Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875322;
	b=gQLHISCKjzT9jA2Q4K5qJSNasoDt4P2RV8YpLCjdRilLFFuealJBm2G3XuiqOdLLNFua
	 WBS+WnyEBlM5l9rfmHFC3CENaodm9nHXGY4LsMxDYOnEjOFiApnJ1Se1GUQ8/ETR8N5R6
	 fzLUAhxA3rk9ZHCcoBiHBDGMWAKPPzt7vmD4CuocmOkyEbbR+M0nOTJN4PpQV0TWq/9gm
	 lu5AnCO/5c9MrlKadHdVZhZXa+TAtaf6wgZChCAplkD2Rkf7ZQynUrTJHiN/XSIaow6oD
	 ejxFABdAUz+b/0Z4TJAYLte4z4YwMLx0E66DhfzSg6F0i61yeJaBlZpDK8C/DUiEIIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=o3G2FSMhn3GvZ85p94Tb3/U6BDIFKPvoUwguKbWz3rc=;
	b=ZBpARMrJ+ObZNR1FJO2asIOiIKUKt6xDAliMSD6b14PyS/qZNP2m58GkJkhZgCuLMydZ
	 PqNCauKMkIRC1UUClZyfKgQ7v1xQglw3JP593P0IbjV8McDY3cB8qQ5h+JnG8cnxIXpd4
	 JZMTECZCBUa7iF3xvrM9o1k9pnysXIg2cDdZZvSPfy/32eyl9MlghHiyGtuC0Vdbd9KjC
	 bajImPXjqN/dCwPwcsW73TD8Szk8F2RkH68FQXQNnfiS4XWL0lA+IhFdFk71NZYe8MBGb
	 6hF2dtUK8o6nH4/GvkdleEqMwMmaEhW91Wf1q6ai4iNwT4JWekbtx2JUy0lz6fDW/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYLqM0Kx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B416761A1ACC;
	Mon, 21 Dec 2026 17:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYLqM0Kx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264B41F000DA;
	Mon, 21 Dec 2026 17:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875322;
	bh=o3G2FSMhn3GvZ85p94Tb3/U6BDIFKPvoUwguKbWz3rc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DYLqM0Kx3Ahfme3924u7CaewgrDStHSd3ZXWc+SNJYCbmJ+EcAh0wGB3NTETtPYlf
	 RAdOnk3h4o37XYfh1J5NBHBAkB/1EPHocYgGF/IVSjKYY8lVarwLLkE1qQ5IdvMdc9
	 KB9ouGD9gjzr9oqUJOcdwQeljeOO4XJvnbcg+bakLUosE3qSB/JvU6Os2gsxAoDQF/
	 YZKLid5gVxtiWg1FwAaLohWgixRwhNns+wSk+/NLns0T6fvMn+R4jx26qDxOvxNWTM
	 c+Ak/sWCvGiK3YAi0Zfr4veeTpCGJaCMzB4OiQhSGFLfnsvb3Bhxw1IgBm6Ss2YwaP
	 pQEdGNZZ3GOJA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shaojie Sun <sunshaojie@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	shuah@kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/cgroup: don't crash on a truncated mount entry in cg_find_root()
Date: Mon, 21 Dec 2026 12:07:51 -0500
Message-ID: <20261221171316.1184659-1156-sashal@kernel.org>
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

From: Shaojie Sun <sunshaojie@kylinos.cn>

[ Upstream commit 94e32742e8199f650e9456c4a92dfe5cefb59ba5 ]

cg_find_root() parses /proc/self/mounts with strtok() and assumes that
every field group it walks over is a complete "device mountpoint type
options freq passno" tuple.  That only holds while the buffer is big
enough for the whole file: if the buffer is too small, the last tuple is
cut short, strtok() returns NULL for the missing fields, and the
strcmp(type, ...) and strstr(options, ...) calls that follow dereference
it.

The current buffer is 10 * BUF_SIZE, so reaching this needs a mount table
over 40K, but the crash is easy to hit in a sandbox: with BUF_SIZE
overridden to 6, which leaves a 60-byte buffer, cg_find_unified_root()
segfaults instead of failing.

Stop parsing as soon as a field is missing.  Nothing follows a truncated
entry, so there is nothing to parse after it either.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `94e32742e8199` to the checked-out v7.3.6 tree.** Its cgroup
selftests contain the unchecked mount parser. The patch applies cleanly
and prevents a userspace test process from segfaulting during root
discovery. I tested the guard with v7.3.6’s own `read_text()`
implementation, including valid cgroup v1 and v2 entries and reads that
ended partway through an entry. [Local parser](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:262) · [Original su
bmission](https://lore.kernel.org/all/20260921131556.444661-3-
sunshaojie@kylinos.cn/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests/cgroup`. The action is “don't
crash” when `cg_find_root()` encounters a truncated mount entry. |
| 1.2 Tags | `Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>` and
`Signed-off-by: Tejun Heo <tj@kernel.org>`. These are the only trailers.
|
| 1.3 Body | The author reports that `cg_find_unified_root()` segfaulted
with `BUF_SIZE=6`, which leaves a 60-byte buffer. The parser assumes
each entry supplies the pointers it passes to `strcmp()` and `strstr()`.
The message identifies no affected release. |
| 1.4 Hidden fix | The fix is explicit. The subject names the crash, and
the body identifies both the missing fields and the operations that
consume them. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`tools/testing/selftests/cgroup/lib/cgroup_util.c`. One hunk in
`cg_find_root()`, 10 insertions and 0 deletions. Two added lines
implement the guard. |
| 2.2 Flow | Previously, after extracting tokens, the loop immediately
compared `type`. It now breaks if `mount`, `type`, or `options` is
missing and reaches the existing `return -1`. Earlier matching entries
still return success. |
| 2.3 Mechanism | A missing `type` reaches `strcmp()`. Missing `options`
can reach `strstr()` during v1 controller matching or the v2
`nsdelegate` check. The guard precedes both uses. |
| 2.4 Quality | The fix is narrowly correct. It checks the pointers the
parser consumes. A nonempty but shortened options token can still be
accepted, as can an entry missing only the unused numeric fields. I
verified both limits. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `84092dbcf9017` introduced the unchecked token parsing in
the v4.18 development cycle. The original comparison was conditional on
the device name. `b59b1baab789e` later removed that condition.
`4793cb599b1bd` added the options lookup, and `38e1dd578142b` introduced
the shared controller-aware helper present here. |
| 3.2 Fixes target | The commit has no `Fixes:` trailer. Blame, the
introducing diff, and ancestry checks independently establish the
history. |
| 3.3 File history | The local history includes the move into `lib/`,
the controller helper, and the `PAGE_SIZE` to `BUF_SIZE` rename.
Upstream, the candidate immediately follows `47f4cdbc14247`, which
changed `read_text()` to perform multiple reads. |
| 3.4 Author | Shaojie Sun is a prior contributor to the cgroup
selftests. The local history includes three earlier changes by Sun
involving cgroup core, cpuset, and CPU tests. Tejun Heo is a listed
cgroup maintainer and the candidate’s committer. |
| 3.5 Prerequisites | `47f4cdbc14247` is absent from local `HEAD`. It
changes a separate function. Clean application and tests with the local
single-read implementation establish that the guard works independently.
|

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID. `-a` found one
revision, v1. The four-message thread contains the cover letter, both
patches, and Tejun Heo’s reply accepting the series upstream. It
contains no objection, requested revision, or stable nomination.
[Maintainer reply](https://lore.kernel.org/all/150a0e69f95d9271881d840ad
309f944@kernel.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed inclusion of cgroup maintainers
Tejun Heo, Johannes Weiner, and Michal Koutný, selftest maintainer Shuah
Khan, and the cgroups, linux-kselftest, and linux-kernel lists. The
record establishes inclusion and Tejun’s reply. [Original
submission](https://lists.openwall.net/linux-kernel/2026/09/21/1810) |
| 4.3 Bug report | There is no separate reporter or bug link. The cover
letter records the author’s before-and-after result with the reduced
buffer: the old helper segfaulted and the patched helper returned `-1`.
The number of affected users is unknown. [Author’s test
results](https://lists.openwall.net/linux-kernel/2026/09/21/1837) |
| 4.4 Series | This is patch 2/2. Patch 1 addresses false skips when a
single read ends before the cgroup mount. Patch 2 addresses a missing
field in the bytes actually returned. The report that `test_kill`
started running again belongs to the series and is not evidence for that
outcome from patch 2 alone. [Patch 1](https://lists.openwall.net/linux-
kernel/2026/09/21/1749) |
| 4.5 Stable history | Targeted stable-archive searches for the subject,
function, and truncation wording returned no matches. A release-subject
control query succeeded on the same archive. I found no stable-specific
rationale in either direction. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `cg_find_root()` is the only changed function.
|
| 5.2 Callers | Its two direct callers are `cg_find_unified_root()` and
`cg_find_controller_root()`. Ten cgroup test programs use the unified
wrapper. KVM’s `access_tracking_perf_test` uses the controller wrapper
to find the memory controller when its `lru_gen` path is active. |
| 5.3 Callees | `read_text()` opens and reads `/proc/self/mounts`. The
parser tokenizes it, compares the type and options, optionally checks
`cgroup.controllers`, and copies a matching mountpoint into `root`.
[Helper implementation](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:262) |
| 5.4 Reachability | `test_kill` calls the unified wrapper from `main()`
before setting its test plan. A lookup failure reaches
`ksft_exit_skip()`. `test_core` instead attempts its named-v1 fallback.
The guard lets each caller handle lookup failure as designed.
[test_kill](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/test_kill.c:330) ·
[test_core](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/test_core.c:922) |
| 5.5 Similar code | The nearby `proc_mount_contains()` searches a
terminated buffer directly. `cg_read_lc()` checks each token in its loop
condition. Neither repeats the unchecked mount-tuple pattern. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Its parser passes `type` directly to `strcmp()` after
tokenization. [Unchecked comparison](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:282) |
| 6.2 Application | `git apply --check --verbose` succeeded at line 279
with a 23-line offset. The exact patch then applied to a temporary copy
of the local source and compiled without adjustment. |
| 6.3 Equivalent fixes | Inspection of `HEAD` and path-limited history
found no equivalent guard. The local reader makes one `read()` of at
most `max_len - 1` bytes and NUL-terminates the result. [Local
reader](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:25) |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL to kernel runtime.** The changed code
is a userspace selftest library shared by cgroup and KVM tests. Its
failure affects test execution. |
| 7.2 Activity | The latest 20 path-limited commits show active
maintenance, including cpuset, zswap, and cgroup test-harness fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users running the affected selftests, including
stable-kernel test infrastructure. |
| 8.2 Trigger | Root discovery must reach a final entry missing a
required token before finding a match. A large mount table alone is
insufficient. On this host, the default-size single read ended on a
complete entry. The lookup itself ran as UID 1000. Field frequency with
default builds is unverified. |
| 8.3 Severity | **MEDIUM.** The documented failure is `SIGSEGV` in a
test executable during setup. It aborts that executable’s test run. The
traced path provides no evidence of a kernel oops or data loss. |
| 8.4 Trade-off | The benefit is a reliable lookup result on a
demonstrated crash path used by multiple tests. Regression risk is low:
one local guard, an existing failure return, and successful checks of
both valid and incomplete input. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** the faulty code exists locally, the author
demonstrated the crash, the exact patch applies, and local tests
verified the guard without patch 1. **Limiting factors:** impact is
confined to selftests, default-build incidence is unknown, and a mount
beyond the read boundary can still be missed. |
| 9.2 Stable criteria | **1 PASS** — code inspection, author testing,
and local regression checks. **2 PASS** — demonstrated userspace crash.
**3 PASS** — aborting an entire test executable during setup is a
material failure under the local stable rules. **4 PASS** — one
function, +10/−0. **5 PASS** — no feature or API addition. **6 PASS** —
clean application and compilation against v7.3.6. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exceptions | No exception is needed. This is a directly tested bug
fix. |
| 9.4 Decision basis | The verified standalone fix prevents a selftest
crash at low regression risk. Its value does not depend on crediting it
with patch 1’s improvement in mount discovery. |

### Verification

- **Phase 1.** Checked the repository root, release, Makefile, and
  `HEAD`. The matching project directory had no memory index. A path-
  limited `origin/master` search located the exact commit, and `git
  show` confirmed its subject, body, author, committer, and trailers.
- **Phase 2.** Compared the supplied blob IDs, upstream diff,
  `--numstat`, and local function body. Confirmed the single hunk, its
  two executable lines, and the existing failure return.
- **Phase 3.** Used line-limited `git blame`, path-limited file and
  author histories, `git show`, `MAINTAINERS`, and `git merge-base --is-
  ancestor`. Verified the original parser is absent from v4.17, present
  in v4.18-rc1 and local `HEAD`, and that the companion reader change is
  absent locally.
- **Phase 4.** The initial `b4` lookup returned HTTP 503. A retry
  matched by patch ID. Read the mailbox saved by `b4 dig -m`, checked
  revisions with `-a` and recipients with `-w`, and cross-checked the
  archived submission and cover letter. Direct web access to lore
  failed. The archive’s mailbox search subsequently returned no matching
  stable discussion and answered the control query.
- **Phase 5.** No semcode tool was available. `git grep`, the cgroup
  selftests Makefile, and inspection of the wrapper, caller, and sibling
  function bodies confirmed the call paths and failure handling.
- **Phase 6.** Verified the tracked source matched `HEAD` and ran the
  clean-apply check. Built the patched local helper in a temporary
  directory at both buffer sizes. An intermediate probe build lacked a
  header for `useconds_t`; adding `<unistd.h>` to the temporary probe
  resolved it. The checkout remained unchanged.
- **Phase 7.** Checked subsystem ownership in `MAINTAINERS`, library
  linkage in the selftests build files, and the latest 20 commits under
  `tools/testing/selftests/cgroup`.
- **Phase 8.** Ran the patched lookup unprivileged against live
  `/proc/self/mounts`. The default build found `/sys/fs/cgroup`; the
  reduced-buffer build returned `-1`. Thirteen fixture checks passed
  across missing fields, valid v1/v2 matches, earlier matches, both read
  boundaries, and the limits of the guard. The unpatched crash is
  author-verified. Its frequency on default deployments remains
  unverified.
- **Phase 9.** Checked the local stable rules against the diff, clean
  application, verified call paths, and test results. The verdict uses
  only the checked-out v7.3.6 tree.

**YES**

 tools/testing/selftests/cgroup/lib/cgroup_util.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/cgroup/lib/cgroup_util.c b/tools/testing/selftests/cgroup/lib/cgroup_util.c
index 65cd85c467bb5..cd73471e13d78 100644
--- a/tools/testing/selftests/cgroup/lib/cgroup_util.c
+++ b/tools/testing/selftests/cgroup/lib/cgroup_util.c
@@ -302,6 +302,16 @@ static int cg_find_root(char *root, size_t len, const char *controller,
 		options = strtok(NULL, delim);
 		strtok(NULL, delim);
 		strtok(NULL, delim);
+
+		/*
+		 * A mount entry is "device mountpoint type options freq
+		 * passno".  A field can only be missing if the last entry was
+		 * cut short by the buffer being too small for the file, and
+		 * there is no complete entry left to look at.
+		 */
+		if (!mount || !type || !options)
+			break;
+
 		if (strcmp(type, "cgroup") == 0) {
 			if (!controller || !strstr(options, controller))
 				continue;
-- 
2.53.0

