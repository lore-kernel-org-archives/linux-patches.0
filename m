Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873945;
	b=3Lso1ZfgCafKya6VuNsy4XBi3vfuXPR7zQbFWqBf+3kErnm5AvW+LlBZoC7nYf1W5tJP
	 u1tyISLxqLVgF3gjDgxSV5bDVtaiJG4OqWkncOQwNZuxZmzl5vkYnP5yqOo77jMO6Ehzu
	 y0lCLkgXjONRRjESIVMG2D8d5b0zepS2yYoy1dZc0DDjZoHW91EPzgTm8PMneS+XdIlIw
	 HdYxLG73VSAI0RMgLYas9LqGjrJMPZYEjxgTtahy7C44nZe+TDmLWK9fYFiOGIpXwz1PC
	 pxF4U8UXakVr153NvyN7ngcDj2KtZZTUBIAsnHqVJWebrpOAbBlLC8BWcMwgqIbKYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=S6cxCJ2qHK/P9FChBXdp3V0iFeJV/416mM2qfL9AL4U=;
	b=o0Ke0Sxx5R+lOWpJWSFTZdin3nALvRoBhBxULj3r7ji8vQ/b4cpv7WiNC3U8ha8CMafG
	 eR1d+Dvm202sAifKW0iOBuafO98U+UaonPIMtvNpIEQtCuWQa4nDXbvP46vBaRaEPsStg
	 wJD7hJZLIk52H0cYKoK/ZRUPDP5N+egBJ8wXYu9hkNEDSHjqCMCLN/Nd4Kkk5h4c9wuk1
	 fEHrcWb4qPK1V5Bj5ZnjIlWCqy61yO8PM3W4Bp7U/M8YzE2Y9XiHjmYypxigrMuEH/y/9
	 kPojFzs+jgZFEQe46ftSxkCoHhnDfRnuGX8ugOJFVtiRx64vp0JMtEOgfnl3NI5/4yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCCS8dJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A1C606AB18;
	Mon, 21 Dec 2026 17:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCCS8dJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16171F000DC;
	Mon, 21 Dec 2026 17:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873945;
	bh=S6cxCJ2qHK/P9FChBXdp3V0iFeJV/416mM2qfL9AL4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lCCS8dJ4ZxQkFmt8Ry3KbNggTr6ksg3fSJ7JuRRXQjH8a43OCzxrJYCS6O3w+z731
	 OSJHZWHCRXtGn9sbp9iKKXCXGWbjdqCZXBIc55LlnkxdGq7QItlsZgtGgg+VgMacwA
	 kc/LnafmwkkOFSEOTORkcsi0P3Uz5A0uYr9RT9qWZiIN0MDwMRhfzHsilWCSWdSdsH
	 pTO38/WqFDQaqsDT3HFbfnaslV7XdtWK28lwRYzz7kWYsuFk+KAJiBNoaFgBUE2Rfv
	 5HCUO+Vmi17IeAhZWu3D0oRrT7Ik388js53xr4ACIFW5IgbeoYIjnhXuE29U+a2jlh
	 a/QfiqIjIT6DA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhixing Chen <running910@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Guard link cleanup in fexit_bpf2bpf
Date: Mon, 21 Dec 2026 11:55:16 -0500
Message-ID: <20261221171316.1184659-401-sashal@kernel.org>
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

From: Zhixing Chen <running910@gmail.com>

[ Upstream commit 80ed1435d97d1d77d706078f2f25c3d8673aac0a ]

test_fexit_bpf2bpf_common() can jump to the common cleanup path before
the link array is allocated, for example if bpf_prog_get_info_by_fd()
fails. The cleanup loop still indexes link[i] unconditionally, which can
dereference a NULL pointer and hide the original failure.

Guard the loop so the test reports the original failure instead.

Signed-off-by: Zhixing Chen <running910@gmail.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20260917093928.48495-1-running910@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `80ed1435d97d` to the checked-out Linux v7.3.6 tree.** Two
error paths reach cleanup with `link == NULL`, and all seven local
callers pass a positive `prog_cnt`. Cleanup can therefore crash the
userspace `test_progs` runner while it is handling an earlier failure.
The patch applies cleanly, and a focused test verified that the guard
handles a missing array while still destroying links after partial
setup. [Local selftest](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c:82)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests/bpf`. Action `Guard`. The stated
intent is to protect link cleanup in `fexit_bpf2bpf`. |
| 1.2 Tags | `Signed-off-by: Zhixing Chen <running910@gmail.com>` and
`Signed-off-by: Andrii Nakryiko <andrii@kernel.org>`. The sole `Link:`
points to the [original submission](https://lore.kernel.org/bpf/20260917
093928.48495-1-running910@gmail.com/). There are no `Fixes`, `Reported-
by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers. |
| 1.3 Body | The author identifies a failed `bpf_prog_get_info_by_fd()`
call as one route to cleanup before allocation. The resulting NULL
dereference can obscure the original test failure. The message gives no
affected version, crash trace, or observed incident count. |
| 1.4 Hidden fix | The bug is explicit. The message identifies both the
invalid access and its consequence for the test runner. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c`, one function,
`test_fexit_bpf2bpf_common()`, and one hunk. Four lines added and two
removed. |
| 2.2 Before and after | Previously every exit through `close_prog`
evaluated `link[i]` for each expected program. The patch checks `link`
before entering that loop. Both object closes and both `free()` calls
still execute. |
| 2.3 Mechanism | This is a NULL **array-base** dereference.
`bpf_link__destroy()` accepts a NULL element, but C evaluates `link[i]`
before calling it. A failed info query leaves the base NULL. A failed
`calloc()` for `link` reaches the same label. [Allocation and error
paths](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c:83) · [libbpf
destructor](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:11439) |
| 2.4 Quality | The guard tests exactly the condition needed to index
the array. Once allocation succeeds, `calloc()` supplies NULL entries
for unfilled slots and the loop visits every slot, including links
attached before a later failure. Regression risk is very low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | `8f9081c92523` replaced a fixed array with a heap
allocation and indexed it during allocation-failure cleanup. Its
original per-element check already evaluated `link[i]`. Tag ancestry
places this change first in v5.5. `463c2149ede7`, present by v5.13-rc1,
added the pre-allocation info-query exit. Both are ancestors of local
`HEAD`. |
| 3.2 `Fixes` target | No trailer to follow. Inspection of the
introducing diff independently established the origin. |
| 3.3 File history | `bad2e478af3b` simplified per-element destruction.
`c5a237a4db21` switched to the typed info-query API. Neither addressed
the missing array check. The more recent upstream file change
`0b9fc795f83f` added a separate subtest outside this helper. |
| 3.4 Author | A path-limited author search found this candidate as
Zhixing Chen’s only BPF-selftest commit through the candidate revision,
and no matches at local `HEAD`. The local maintainer entry names Andrii
Nakryiko and Eduard Zingerman as selftest maintainers.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:5085) |
| 3.5 Prerequisites | The patch uses the local `link` variable and
existing destructor. It adds no dependency. Comparing the local file
with the upstream preimage and checking the actual patch confirmed it
can stand alone. |

### Phase 4 — Mailing-list and CI evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch ID. `-a` found one
revision, v1. The thread contains the submission, an automated review,
and a maintainer-tree application notice. The review bot recognized the
NULL dereference but suggested `cd241b77f5b7` as its origin. That object
could not be resolved locally, and the original `8f9081c92523` diff
establishes where the faulty allocation cleanup entered this history.
The thread contains no NAK or stable nomination. [Review thread](https:/
/lore.kernel.org/bpf/20260917093928.48495-1-running910@gmail.com/) |
| 4.2 Recipients | `b4 dig -w` and the original headers identify
`bpf@vger.kernel.org`, Andrii Nakryiko, Eduard Zingerman, Ihor Solodrai,
and the author. Nakryiko signed and committed the patch. |
| 4.3 Report and testing | The linked message is the patch submission.
No separate user or syzbot incident was verified. The CI commit contains
the exact candidate hunk. Its BPF CI run passed `test_progs` jobs on
x86-64, arm64, and s390x. The separate AI review workflow recorded a
failure and raised the `Fixes` attribution question. [BPF CI
run](https://github.com/kernel-patches/bpf/actions/runs/35207994234) ·
[Automated review run](https://github.com/kernel-
patches/bpf/actions/runs/35207993886) |
| 4.4 Series | The patch-ID match, revision listing, and author/subject
search identified a single standalone submission. |
| 4.5 Stable discussion | No stable-specific discussion was verified.
Direct archive requests returned HTTP 403 or 404, and the indexed search
returned no results. This finding carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | Only `test_fexit_bpf2bpf_common()` changes. |
| 5.2 Callers | Seven local functions call it: `test_target_no_callees`,
`test_target_yes_callees`, `test_func_replace`,
`test_func_replace_verify`, `test_func_replace_multi`,
`test_func_replace_void`, and `test_func_replace_global_func`. Each
passes `ARRAY_SIZE()` of a nonempty array. |
| 5.3 Callees | The helper loads a target, fetches program information,
allocates the link and program arrays, and attaches tracing programs.
Cleanup calls `bpf_link__destroy()`, `bpf_object__close()`, and
`free()`. The libbpf destructor and object-close functions both accept
NULL arguments. [Helper](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c:57) · [Object
close](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:9644) |
| 5.4 Reachability | `test_progs` dispatches `run_one_test()` to
`serial_test_fexit_bpf2bpf()`, which invokes the selected subtest and
then the shared helper. The invalid access occurs in the userspace
runner during that invocation. [Runner dispatch](/home/sasha/linux-
cve/tools/testing/selftests/bpf/test_progs.c:1436) · [Subtest
registration](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c:635) |
| 5.5 Similar patterns | `bpf_obj_id.c` and `cgroup_link.c` also destroy
indexed links during cleanup. Both declare their link arrays as local
arrays, so their array storage exists when cleanup runs. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` reports `v7.3.6` at
`1a0388846138`. The Makefile agrees. The checked-out file matches its
`HEAD` blob and still contains the unguarded loop at line 167. [Local
cleanup](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c:166) |
| 6.2 Backport difficulty | `git apply --check --verbose` passed. The
local file differs from the candidate’s upstream preimage only in later
subtest code. The patch also applied to a temporary copy of the local
file without adjustment. |
| 6.3 Equivalent fixes | The local history search found related API and
cleanup changes. Direct inspection confirms that both NULL-base paths
remain reachable in this checkout. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for runtime impact. The affected
component is the userspace BPF selftest runner. The patch changes one
test source file. |
| 7.2 Activity | The latest 20 local commits touching
`tools/testing/selftests/bpf/` include fixes to test timing, cleanup,
and reporting. The subsystem is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | People and CI systems running the affected BPF
selftests against the stable kernel. |
| 8.2 Trigger | Target program load must first succeed. Then either the
info query fails or the link-array allocation fails. A failed initial
target load returns directly. The target program types have capability
checks at load time. No ordinary unprivileged workload trigger or real-
world failure frequency was established. [Target
loader](/home/sasha/linux-
cve/tools/testing/selftests/bpf/testing_helpers.c:288) · [Kernel
capability checks](/home/sasha/linux-cve/kernel/bpf/syscall.c:3006) |
| 8.3 Severity | **MEDIUM overall.** A secondary userspace crash can
interrupt the serial test run and obscure which assertion originally
failed. The demonstrated impact is confined to test execution and
diagnostics. |
| 8.4 Risk versus benefit | The benefit is preserving the original
failure and allowing the runner to continue. The regression risk is very
low because the guard skips iteration only when no link array exists.
Four focused cleanup cases passed, including partial attachment. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** confirmed local defect, seven
reachable callers, clean application, passing upstream CI, and focused
cleanup tests. **Against:** the impact is limited to selftests and
requires an earlier error. **Unresolved:** field frequency, stable-list
discussion outside the retrieved thread, and whether upstream CI
exercised either early error. |
| 9.2 Stable criteria | **1 PASS** — the condition is directly justified
and the cleanup cases were tested. **2 PASS** — the local code can
access a NULL array. **3 PASS** — a test-runner crash can interrupt
stable validation. **4 PASS** — one hunk, +4/−2. **5 PASS** — no feature
or API addition. **6 PASS** — the upstream hunk applies cleanly. The
candidate is also an ancestor of the Torvalds `origin/master` ref.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9) |
| 9.3 Exceptions | No exception is needed. The patch qualifies as a
direct fix for a userspace selftest crash. |
| 9.4 Decision | Backport the upstream hunk unchanged to the local
v7.3.6 tree. |

### Verification

- **Phase 1:** Matched the supplied subject, body, trailers, and blob
  IDs to `git show 80ed1435d97d`. Initial subject searches at `HEAD` and
  the local `master` found no match. A path-limited upstream-ref search
  recovered the commit.
- **Phase 2:** Compared both supplied blobs and the upstream commit
  diff. Read the complete local helper, its assertions, and both libbpf
  cleanup implementations.
- **Phase 3:** Used line-limited `git blame`, inspected the introducing
  and follow-up diffs, checked ancestry against release tags and `HEAD`,
  and searched the affected file and author history. These checks
  distinguish the original allocation bug from the later info-query
  path.
- **Phase 4:** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read all three messages. Direct web and stable-archive searches
  were unavailable or returned no matches. A Patchwork lookup timed out.
  The GitHub API independently verified the exact CI hunk and the
  separate build/test and automated-review results.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  source inspection to enumerate all seven callers, verify their
  positive counts, trace serial dispatch, and compare sibling cleanup
  loops.
- **Phase 6:** Checked the release tag, Makefile version, local blob,
  upstream preimage, file history, and patch applicability. Applied the
  candidate only to a temporary copy. The repository file remained
  clean.
- **Phase 7:** Read the BPF selftests maintainer entry and the latest 20
  path-limited subsystem commits.
- **Phase 8:** Checked the target programs, loader, capability gates,
  runner dispatch, and crash handler. Compiled the exact patched cleanup
  block with UBSan and instrumented cleanup calls. Missing array,
  allocated empty array, one live link, and three live links all passed.
  An initial indentation warning in the harness was corrected before the
  successful run. The full local `test_progs` binary was not run.
- **Phase 9:** Compared the findings with the checked-out stable rules
  and confirmed mainline ancestry. The recommendation rests on the local
  failure paths, clean applicability, and verified cleanup behavior.

**YES**

 tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
index 2523c07a16c65..99a81bbe66934 100644
--- a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
@@ -164,8 +164,10 @@ static void test_fexit_bpf2bpf_common(const char *obj_file,
 		goto close_prog;
 
 close_prog:
-	for (i = 0; i < prog_cnt; i++)
-		bpf_link__destroy(link[i]);
+	if (link) {
+		for (i = 0; i < prog_cnt; i++)
+			bpf_link__destroy(link[i]);
+	}
 	bpf_object__close(obj);
 	bpf_object__close(tgt_obj);
 	free(link);
-- 
2.53.0

