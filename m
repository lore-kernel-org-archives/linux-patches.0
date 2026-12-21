Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874031;
	b=qLJg0EaiBZ5XSb1TO7YcLbZLWcWLqiqetgeSwL53nvgqR9evhJ4PC/V06+K8CTsVzvhZ
	 RsLLiVJ1lYQIS0A/CpggPF2UTpawCz4vI5ZNguNkos2yBhJReDGj5sIg2TKFNd4WpO3bi
	 TV24nJa9SOe75C8FS8AzBEuMb4EVJds0qXhkJ7Ofqg8Mn9fnR7XXVVN4W28yYbrWc6/zd
	 UJKZE/O9oHwW1JyQrN1f2XzVMWUxueE/L4qKdmXhKQ2dO7oWK5fc5dHerTgeOYuJFuIU6
	 c8NEGHliwatvRAtHevtbLP5Cua3mlHARscuMRbO1QbmRmksz/9T6hgFjevajmbK8QgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uRFtlmh4a8PGNy8awqbBmbaBQpfuniVTBg6VD3l5wG4=;
	b=pBl7JZxjKZ0qsDLN8TSNq1f6rSD6VbB3Cl0K38tuJ0vrbrQj9W9rYVFgg5w0xunBrwFb
	 KbKW355BBQLJ9GSmoT8pidDrYLfXGMqmzCBHkGmKv8hBKynCtrMOBT3TUzaDPZySJEYhb
	 Yy2ehL+y/E27U2KDNNkMNEUVBLFUSkltM3ujj4wc3vd1NFtpL4OsthtVNmm9NtYQabIXg
	 6Kn4BRZ4ShEGXwMiGt/nAMBHO/5d27Hj/8njU8INrBNt2Y8zWM8q22ZGmFwzTggTpoP/n
	 /8AoYzdpxnZf5Uci6ayizJWe38jeqBiINsOnmptYbAVKNSSUIy0B6d8YTjDaT0wdEbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhRhk3KR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D2D6075432;
	Mon, 21 Dec 2026 17:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhRhk3KR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57581F000D9;
	Mon, 21 Dec 2026 17:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874031;
	bh=uRFtlmh4a8PGNy8awqbBmbaBQpfuniVTBg6VD3l5wG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bhRhk3KRyQ6GLr1wZLQM+tTducPWccBgVGQZA4WthxttnLXh5a0xkhHeDZS9XBZJJ
	 LlLwZxFbEB4MLNCwcSuhe/DcazcL4qIDIYiWxdx0j0WRUfjGdGgIf38d+5NhVmYW5f
	 d+txgolocIMgTvtAGg62rm1eY0Oz5nNLTHEHjwANcM92oBFugEBMzQYh1jK17nzyGh
	 g8f1luGByDhrO5Vd4YYaI57A4b2CdN7tsjYrjXX1mKjMwP5FVsvJTX50ZEJtmSDdlE
	 6vSYhS7pFJuIytaUMGydgc7AgvUTTs9ULrnc1OO3VhYxMHNK7C2PEkyb48lfDqT8/3
	 o2LYc/1uyvnfg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mykola Lysenko <nickolay.lysenko@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Generate verifier/tests.h in a regular recipe
Date: Mon, 21 Dec 2026 11:55:56 -0500
Message-ID: <20261221171316.1184659-441-sashal@kernel.org>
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

From: Mykola Lysenko <nickolay.lysenko@gmail.com>

[ Upstream commit 7292e0ad85d5ff25be81dcb1d2625a024f3a8542 ]

The verifier/tests.h recipe is a $(shell ...) expansion: the command
runs while make expands the recipe line - including under make -n - its
exit status is discarded, and the resulting (empty) expansion is what
make actually executes.

Signed-off-by: Mykola Lysenko <nickolay.lysenko@gmail.com>
Acked-by: Eduard Zingerman <eddyz87@gmail.com>
Link: https://lore.kernel.org/bpf/20260921075855.2065871-6-nickolay.lysenko@gmail.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7292e0ad85d5` to the checked-out Linux v7.3.6 tree.** I
verified that `make -n verifier/tests.h` creates the header on this
tree. I also reproduced a more consequential failure: when an existing
header was stale and could not be rewritten, make returned success and
left a verifier source out of the generated include list. With the
patch, make reported the failure at the correct target. Successful
builds produced byte-identical headers.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests/bpf`, verb **Generate**. The commit
moves verifier header generation into a regular make recipe. |
| 1.2 Tags | `Signed-off-by: Mykola Lysenko
<nickolay.lysenko@gmail.com>`, `Acked-by: Eduard Zingerman
<eddyz87@gmail.com>`, `Signed-off-by: Kumar Kartikeya Dwivedi
<memxor@gmail.com>`. The fourth trailer is the `Link` to the [original s
ubmission](https://lore.kernel.org/bpf/20260921075855.2065871-6-
nickolay.lysenko@gmail.com/). There are no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, or stable `Cc` trailers. |
| 1.3 Body | GNU make runs `$(shell ...)` while expanding the recipe,
including during a dry run. The shell redirects its output to the
header, leaving an empty expansion for make to execute. The old rule
never checks the shell’s exit status. The message specifies no affected
release or runtime failure. |
| 1.4 Hidden fix | The neutral subject describes a build-correctness
fix. Both the unexpected write and the false success were reproducible
on the checkout. |

### Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one hunk, two lines added and two removed.
The only target changed is `verifier/tests.h` in the [BPF selftests
Makefile](/home/sasha/linux-
cve/tools/testing/selftests/bpf/Makefile:927). |
| 2.2 Before and after | The opening `$(shell (` becomes `$(Q)(` and the
closing make-function parenthesis disappears. Make now prints the
command during a dry run and executes it during a real build. |
| 2.3 Mechanism | Build logic and error propagation. When the shell
cannot open the output header, its nonzero status now reaches make. |
| 2.4 Quality and limit | The generator body, inputs, and destination
stay the same. The output comparison below confirms that successful
generation is unchanged. An internal `ls` or `sed` failure can still be
masked by the final `echo`. I verified that limitation for `sed` on both
versions. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `2dfb40121ee8` introduced the verifier generator with
`$(shell ...)`. It first reached mainline in the v5.1 cycle, verified by
ancestry against v5.0 and v5.1-rc1. Blame attributes the current opening
line to `e78e00bd478a` and the source-relative target to `74b5a5968fe8`.
All three are ancestors of local `HEAD`. |
| 3.2 Introducing commit | No `Fixes` trailer to follow. Inspection of
the introducing diff independently confirmed the original wrapper. |
| 3.3 File history | `2a1181540952` addressed removing the generated
header on `make clean`. The local file history also contains other build
fixes, including `a2b83a8c8430`. The expansion-time write survives in
the checked-out rule. |
| 3.4 Author | Mykola Lysenko is a repeat BPF selftests contributor.
Path-limited history includes fixes to subtest numbering and two
selftest memory leaks. Eduard Zingerman, who acknowledged this patch, is
a listed [BPF selftests maintainer](/home/sasha/linux-
cve/MAINTAINERS:5085). |
| 3.5 Prerequisites | The commit belongs to a Makefile series. Its only
make variable, `Q`, is already defined locally. The candidate applied
and worked in isolation. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v8 patch 5/9 by patch
ID. The change became a separate patch in v5. The archived v5, v6, v7,
and v8 diffs all have the same patch ID as the commit. V8 was the latest
matching submission found. BPF CI review questioned whether inner
command failures were still masked. The author confirmed that limitation
and identified output-open failures as a case the patch fixes. [Review
and author response](https://lore.kernel.org/bpf/CAMtxOX16wo4HifDbtsx_gn
jM9rrxiptpWu3oO3GUdpzdsUpgRA@mail.gmail.com/) |
| 4.2 Reviewers | `b4 dig -w` confirmed delivery to
`bpf@vger.kernel.org`, selftests maintainers Andrii Nakryiko and Eduard
Zingerman, and BPF maintainer Kumar Kartikeya Dwivedi, among others.
Zingerman explicitly acknowledged v5. [Maintainer acknowledgement](https
://lore.kernel.org/bpf/4c9b44c253abe75d9fcbc8581e7a4071f2a5c4d6.camel@gm
ail.com/) |
| 4.3 Bug report | The commit links to the patch submission. The archive
search found discussion in the series and review, with no separate user
report identified. The number of affected users is unknown. |
| 4.4 Series context | The author describes the first six patches as
independently usable and reports successful BPF CI builds through the
cumulative intermediate patches. The later build-system restructuring is
unnecessary for this fix. [Series cover letter](https://lore.kernel.org/
bpf/20260921075855.2065871-1-nickolay.lysenko@gmail.com/) |
| 4.5 Stable discussion | Searches of the available stable-list archive
by subject and symptom found no matches. The retrieved patch discussion
contained no stable nomination or NAK. Direct public archive access was
incomplete, so this is a bounded search result. |

### Phase 5 — Code and reachability

| Step | Record: |
|---|---|
| 5.1 Changed functions | No C function changes. The unit of execution
is the `verifier/tests.h` make target. |
| 5.2 Callers | `$(OUTPUT)/test_verifier` depends directly on the
header. `test_verifier` is in `TEST_GEN_PROGS`, which the selftests
`all` target builds. [Binary prerequisite](/home/sasha/linux-
cve/tools/testing/selftests/bpf/Makefile:934) · [Selftests build
target](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:100) |
| 5.3 Callees and consumer | The recipe uses `cd`, `echo`, `ls`, and
`sed` to generate includes from `verifier/*.c`. `test_verifier.c`
includes the header inside its `tests[]` initializer, so the include
list determines which source files contribute test cases. [Test
array](/home/sasha/linux-
cve/tools/testing/selftests/bpf/test_verifier.c:515) |
| 5.4 Reachability | The path is `run_tests` → `all` → `test_verifier` →
`verifier/tests.h`. A builder can also request the header directly. It
runs in userspace during the selftest build. |
| 5.5 Similar patterns | The shared header rule for `prog_tests` and
`map_tests` also uses a shell expansion. This patch fixes the separately
defined verifier target. [Sibling rule](/home/sasha/linux-
cve/tools/testing/selftests/bpf/Makefile:722) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local tree and bug | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The affected rule is present at line 927 and exhibited
both reported behaviors. |
| 6.2 Apply check | `git apply --check --verbose` succeeded with a
15-line offset. The exact upstream diff was then applied to a temporary
copy of the local Makefile for testing. No adjustment was needed. |
| 6.3 Equivalent fix | The local code, path-limited history, and before-
patch tests confirm that the checkout still has the defect. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral to kernel runtime.** The change affects
the build of the userspace BPF verifier selftest. |
| 7.2 Activity | The latest 20 path-limited commits show active
selftests maintenance, including verifier expectations, test
reliability, and build fixes. The generator’s `$(shell ...)` wrapper
dates to 2019. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Developers and test systems building BPF selftests
from this stable tree. |
| 8.2 Trigger | The header must be missing or out of date. A dry run
then writes it if permitted. A real regeneration attempt falsely reports
success if the output cannot be opened. Both were reproduced as an
unprivileged user. Frequency in deployed build environments is
unverified. |
| 8.3 Severity | **Medium for build and test integrity.** I reproduced
make returning success with a stale header that omitted a verifier
source. The demonstrated failure concerns which tests enter the build. |
| 8.4 Trade-off | The benefit is reliable failure reporting and a dry
run that leaves this target untouched. Regression risk is very low: the
patch changes two recipe lines and produced exactly the same header on a
successful build. |

### Phase 9 — Stable decision

**9.1 Record:** The observed false success, reproducible dry-run write,
identical successful output, maintainer acknowledgement, and clean
standalone application favor backporting. The benefit is limited to
selftest builders, and inner pipeline failures remain possible. The full
selftest suite was not run locally. Neither real-world incidence nor
archive completeness drives the verdict.

**9.2 Record:** I applied the six requested criteria against the [local
stable-kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8).

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — targeted before-and-after
tests verified the intended behavior and its limit. |
| Fixes a real user-affecting bug | **PASS** — a builder can receive
success after make fails to regenerate a required header. |
| Important issue | **PASS** — accepting a demonstrably stale verifier
test list is a build-integrity issue. |
| Small and contained | **PASS** — one Makefile target, +2/−2 lines. |
| No new feature or API | **PASS** — only recipe execution and status
handling change. |
| Applies to the local tree | **PASS** — the upstream diff applied
unchanged and passed the focused tests. |

**9.3 Record:** The build-fix category applies. The patch makes a failed
generation step visible to the build.

**9.4 Record:** The verified benefit to v7.3.6 selftest builders
warrants the two-line change independently of the rest of the series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited upstream history and read the
full commit with `git show`. The message and all four trailers matched
the supplied candidate. |
| 2 | Inspected the diff and `--numstat`. In temporary copies, tested
the full local Makefile with GNU make 4.4.1. Dry run, old → patched:
header created → header absent. Successful generation: **36 includes
from 36 sources, byte-identical**. Unwritable output directory: make
exit **0 → 2**. |
| 3 | Blamed the target on `HEAD` and the candidate’s parent, inspected
the three historical diffs, checked release and `HEAD` ancestry with
`git merge-base --is-ancestor`, and read path-limited file and author
histories. These establish the origin, later edits, and contributor
history above. |
| 4 | `b4 dig -c`, `-w`, and `-m` returned the submission, recipients,
and thread. `b4 dig -a` timed out, including a cached retry. A targeted
archive query recovered v5–v8, and `git patch-id --stable` matched all
four to `a0493ef396ba`. Read the cover letter, acknowledgement, CI
objection, and author response. Direct web fetches failed, including an
HTTP 403 on the raw submission. Stable-list mirror searches returned no
matches, while a control query found mail from that list. |
| 5 | Semcode was unavailable. `git grep` and direct source reads traced
the make prerequisites, the `tests[]` initializer, its `ARRAY_SIZE` use,
and the sibling generator. |
| 6 | Checked `git describe HEAD`, the top-level version fields, the
local recipe, relevant history, and patch application. The tested patch
required no edits. The checkout’s Makefile and verifier sources remained
clean. |
| 7 | Read the selftests and general BPF `MAINTAINERS` entries and the
latest 20 path-limited subsystem commits. |
| 8 | Repeated the write-failure test with an existing read-only header
missing one source. The old rule exited **0**, the patched rule exited
**2**, and both left the stale file intact. Separately forced the
generator’s `sed` to fail: both rules exited **0** with zero includes,
confirming the review caveat. |
| 9 | Compared those results with the checked-out stable rules and the
six requested criteria. Validation covered header generation locally.
Full-suite testing is supported only by the author’s series report. |

**YES**

 tools/testing/selftests/bpf/Makefile | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/Makefile b/tools/testing/selftests/bpf/Makefile
index 81c5db5f57fb4..d538b50c42c1d 100644
--- a/tools/testing/selftests/bpf/Makefile
+++ b/tools/testing/selftests/bpf/Makefile
@@ -925,12 +925,12 @@ $(eval $(call DEFINE_TEST_RUNNER,test_maps))
 # them (e.g., test.h is using completely pattern), that it's worth just
 # explicitly defining all the rules explicitly.
 verifier/tests.h: verifier/*.c
-	$(shell ( cd verifier/; \
+	$(Q)( cd verifier/; \
 		  echo '/* Generated header, do not edit */'; \
 		  echo '#ifdef FILL_ARRAY'; \
 		  ls *.c 2> /dev/null | sed -e 's@\(.*\)@#include \"\1\"@'; \
 		  echo '#endif' \
-		) > verifier/tests.h)
+		) > verifier/tests.h
 $(OUTPUT)/test_verifier: test_verifier.c verifier/tests.h $(BPFOBJ) | $(OUTPUT)
 	$(call msg,BINARY,,$@)
 	$(Q)$(CC) $(CFLAGS) $(filter %.a %.o %.c,$^) $(LDLIBS) -o $@
-- 
2.53.0

