Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874702;
	b=idsJNEtuuFpCVh+GmsLMVRUONXxbuu5gZKAKJqNRxauFa3HTgusbH2vkkdfJCp8hcaxw
	 j8hR1mDhCclMNB8WJbdQn3YQuNsq5W1N99TiD5mysEIoPYWWBfuvFzFWrJelzjz7R612I
	 Vodqf27+3MnJS4wCYIHmljlYJGXvX6Wp726SimTqiSdRgvIR9hzVfbZgBNWqyupgbZwnf
	 s+McTzQcznW4BUhtXtf3EPds0ai/hxpXKdwVxf8lS+uANaHj6/jSrcX6CvXphee3AmspA
	 XTOP2QURolJf7dgeIoM6QSPKsdfjVXx4FswlQVhHsuUUxGIwK+iiApY6SqXtyD7oVpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FqDAkV227BfiJsIIc5a+guYDgZQT3IqLT+Rdwwwk4pY=;
	b=3a3CNT5369+7TUjOieJ8jPEDXf7Qy4pGS/kpgbeiPhvcoQjlX50mMUl0WfH6X66YKHG/
	 kfabVnIZpnha0Ud/fyRC9Z1MhdORt8StLUw8IKW6VFAT9/nxbmUQ3E0u1p7PLT3leWxE6
	 RTQWbKlN+3NjiyNYzXJbabJYveIohCXUkmMeGb/Mpxh/GUibjODGvnqKC34ZFhkFOyY/M
	 AvLt4ajhgzAstSOEZOvQAzZ+8nOV7llcalREJA2BUnET6sVSNroUxySnjjMpPQDa/4dpI
	 RZRaHQmxCQnWuZyYKgZRo9V/+t6BNAS5RwRpBXuc5TU+hiCTtUgEuTz+w/xYzv1xZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIdTPrA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897A8606B984;
	Mon, 21 Dec 2026 17:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIdTPrA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268A91F00AEA;
	Mon, 21 Dec 2026 17:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874702;
	bh=FqDAkV227BfiJsIIc5a+guYDgZQT3IqLT+Rdwwwk4pY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eIdTPrA14jLkgJPHAJDBbPK/QYRJyjrCd2QYZ9ceun+iRdZY/gYZHWyuQzzxO3dzk
	 ulYXYZwmD+2ka4oBvjKfTj6u6wjfAL808u3QnIR8Ivqz6JbFvOClyZQqt3mmFYlmSL
	 qxIREeNzg/1SwxgzQ9Z2KtuzfXoZX8vxWVcYO61TTxtK1NETWpmZGvc/3mJjOdiWHw
	 0OnEMUl55UIAe0gCA98x1Nvm+XSKJBh7mCE3iE5lL1QqMUjDomJoUFKvoVnECjB3bs
	 /iS6wEU1XWxTtoO/+eGbMtkYDb0jqLjP9qsz9qxxmAOzFc5THGx41fPN4bqu1Ix1Mz
	 sGOOQalDSFIeA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] bpf: Fix infinite loop in check_max_stack_depth()
Date: Mon, 21 Dec 2026 12:02:09 -0500
Message-ID: <20261221171316.1184659-814-sashal@kernel.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit f2c33a159190c7186bd5f2aac0812663130d20b2 ]

sort_subprogs_topo() rejects recursion via direct calls, but allows cycles
that go through ld_imm64 BPF_PSEUDO_FUNC, since the address could be taken
for an async callback. The main verifier pass limits the number of frames,
but it doesn't follow calls into global functions.
So the following program passes both:

  static int cb(u32 i, void *ctx) { return foo(i); }
  static int foo(int x)           { return bar(x); }
  int bar(int x)                  { bpf_loop(1, cb, NULL, 0); return 0; }

  SEC("socket") int prog(void *ctx) { return cb(0, NULL); }

cb -> foo -> bar -> bpf_loop -> cb is unbounded recursion.
check_max_stack_depth_subprog() walks this cycle too. None of
the functions use stack and the frame counter is reset by every global
function, so neither stack size nor frame limit is hit and bpf_prog_load()
spins forever.

Reject a call into a subprog that is already in the chain of callers.
Async callbacks are skipped earlier and are not affected.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Eduard Zingerman <eddyz87@gmail.com>
Link: https://patch.msgid.link/20260924031042.1690890-2-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `f2c33a159190` to the checked-out **Linux v7.3.6**
(`1a0388846138e`). This tree contains the verifier bug that can hang a
BPF program load. The fix rejects a recursive call before it overwrites
an active caller link. The upstream patch applies cleanly, and the later
`callx` changes are unnecessary.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `bpf`, the
  action as **Fix**, and the intent as preventing an infinite loop
  during maximum-stack-depth verification.
- **1.2 Record:** The complete trailers are `Signed-off-by: Alexei
  Starovoitov <ast@kernel.org>`, `Acked-by: Eduard Zingerman
  <eddyz87@gmail.com>`, and the submission `Link:` below. There is no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, or stable `Cc`
  trailer. [Original submission](https://patch.msgid.link/20260924031042
  .1690890-2-alexei.starovoitov@gmail.com)
- **1.3 Record:** The author describes a program load that spins in the
  verifier. An earlier pass allows a function-address reference on an
  active path because it could represent an asynchronous callback.
  Global functions are verified separately. During the subsequent stack
  walk, entering a global function resets the frame counter, and a zero-
  stack path can leave the byte counter unchanged. The message gives a
  concrete example and names no affected release.
- **1.4 Record:** This is an explicit termination fix. The diff adds a
  check that can end a previously unbounded walk with `-EINVAL`.

### Phase 2 — Diff and fix quality

- **2.1 Record:** `git show --numstat --patch` showed one hunk, **21
  additions and zero deletions**, entirely in
  `check_max_stack_depth_subprog()` in `kernel/bpf/verifier.c`.
  [Upstream commit](https://git.kernel.org/bpf/bpf-next/c/f2c33a159190)
- **2.2 Record:** The local walker resolves the callee, handles the
  asynchronous-callback exception, saves the return state, and writes
  `dinfo[sidx].caller = idx`. The patch checks the current subprogram
  and its ancestors immediately before those writes. A match emits a
  diagnostic and returns `-EINVAL`. [Local descent
  logic](/home/sasha/linux-cve/kernel/bpf/verifier.c:5494)
- **2.3 Record:** This is a call-graph traversal bug. Each subprogram
  has one caller slot. Re-entering an active subprogram can overwrite a
  link needed to unwind the walk. The new guard preserves the caller
  chain, whose root is initialized to `-1`. [Root
  initialization](/home/sasha/linux-cve/kernel/bpf/verifier.c:5383)
- **2.4 Record:** Checking only active ancestors lets separate branches
  share a callee. The cost is one walk up the current chain per descent
  during verification. I compiled the exact added guard with diagnostic
  calls stubbed out and checked 1,625 synthetic cases. All 1,305 on-
  chain targets returned `-EINVAL`, and all 320 off-chain targets
  passed.

### Phase 3 — Git history

- **3.1 Record:** Line-scoped `git blame` and `git show` traced the
  caller-slot bookkeeping and global frame reset to `ad95d3c758d8`,
  *bpf: Only enforce 8 frame call stack limit for all-static stacks*.
  The more recent blame on the reset line, `33dfc521c20d`, only renamed
  the helper. `e6898ec751e4` introduced the topological-sort exception.
  Ancestry checks placed both relevant behavioral changes in v7.1-rc1,
  after v7.0, and confirmed both are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes:` trailer to follow. I inspected
  the introducing diff directly. It replaced an unconditional frame
  increment with a reset on entry to a global subprogram.
- **3.3 Record:** The last 20 local verifier changes and path-limited
  function-history searches showed related tail-call accounting work,
  including `3513ea9dab6c` and `54c27ea6dadb`. Neither supplies the
  active-chain guard. Upstream, the immediate child of the candidate is
  its regression test, `6cec7366b5ce`.
- **3.4 Record:** `MAINTAINERS` lists both Starovoitov and Zingerman as
  BPF maintainers. Author-scoped history also shows Starovoitov’s
  earlier frame-limit change, `2148794eeaf2`. [BPF
  maintainers](/home/sasha/linux-cve/MAINTAINERS:4950)
- **3.5 Record:** The caller array, scratch index, name lookup, and
  diagnostic helper all exist locally. The candidate is patch 1 of its
  series. The companion test and later indirect-call implementation are
  downstream of it. I found no missing implementation prerequisite.

### Phase 4 — Mailing list and test evidence

- **4.1 Record:** `b4 dig -c` matched the committed patch by patch ID.
  `b4 dig -a` found v1 on September 22 and v2 on September 24. Comparing
  the submissions confirmed that both had the ancestry guard. V2 added
  the structured diagnostic suggested during v1 review. The author
  declined a bot’s proposed attribution to the older async-callback
  change. I found no objection to the guard itself in either retrieved
  thread. [V1 review](https://lore.kernel.org/bpf/58bd021020f98b1ae36acb
  f611049344613d50ea0c768de4430c6923d3544e2f@mail.kernel.org/) ·
  [Author’s reply](https://lore.kernel.org/bpf/DLLI9W7O2V5G.1PNFXWYX854F
  U@gmail.com/)
- **4.2 Record:** `b4 dig -w` confirmed that the BPF list and
  maintainers Daniel Borkmann, Andrii Nakryiko, Eduard Zingerman, and
  Kumar Kartikeya Dwivedi were included. Zingerman explicitly
  acknowledged the fix. [Acknowledgment](https://lore.kernel.org/bpf/c90
  dc97e7ce0362564468a3604acae7b942e4623.camel@gmail.com/)
- **4.3 Record:** In the cover letter, the author says he encountered
  the load hang in a program without `callx`. I found no independent
  user count or syzbot report. [Series cover letter](https://lore.kernel
  .org/bpf/20260924031042.1690890-1-alexei.starovoitov@gmail.com/)
- **4.4 Record:** Patch 2 adds a selftest expecting verifier rejection
  with the recursion diagnostic. Patchwork and GitHub report that the
  series’ x86-64 `test_progs` job passed. The series also drew a GCC
  build complaint about later `callx` test files. The individual
  regression-test log was inaccessible, so the verified CI result is at
  suite level. [Regression test](https://git.kernel.org/bpf/bpf-
  next/c/6cec7366b5ce) · [CI job](https://github.com/kernel-
  patches/bpf/actions/runs/35951148694/job/107481643120) · [Build discus
  sion](https://lore.kernel.org/bpf/cd0ce2d0-8c56-4382-a384-
  24c8a52d6494@linux.dev/)
- **4.5 Record:** Stable-archive searches by subject, function, and
  commit ID found no technical nomination or objection specific to this
  fix. The v7.3.6 release-mail match mentioned the function in a
  different change. Direct web fetches failed, b4 encountered
  intermittent HTTP 503 responses, and the first `lei` queries exhausted
  `/tmp` inodes. I recovered both review threads through b4 and
  completed the archive searches with workspace temporary storage.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The sole modified function is
  `check_max_stack_depth_subprog()`. Semcode was unavailable, so I used
  the hunk, `git grep`, and the local function bodies.
- **5.2 Record:** Its sole direct caller is `check_max_stack_depth()`,
  which starts walks for the main program and asynchronous callback
  roots. `bpf_check()` invokes it after the main and global-subprogram
  verification passes. [Direct caller](/home/sasha/linux-
  cve/kernel/bpf/verifier.c:5604) · [Verifier pass
  order](/home/sasha/linux-cve/kernel/bpf/verifier.c:21637)
- **5.3 Record:** The existing walker uses `bpf_find_subprog()`,
  `round_up_stack_depth()`, and `bpf_subprog_is_global()`. The added
  code reads the existing caller links and uses existing diagnostic
  helpers on rejection. It adds no allocation or lock.
- **5.4 Record:** I traced the userspace path from `bpf()` through
  `BPF_PROG_LOAD`, `bpf_prog_load()`, and `bpf_check()` to the stack-
  depth walk. The affected operation is program loading. [Syscall
  dispatch](/home/sasha/linux-cve/kernel/bpf/syscall.c:6409) · [Verifier
  entry from program load](/home/sasha/linux-
  cve/kernel/bpf/syscall.c:3156)
- **5.5 Record:** `sort_subprogs_topo()` already rejects a direct call
  back to an active subprogram and explicitly skips a function-address
  reference in that case. Other loops in the stack walker already use
  the same `dinfo[tmp].caller` traversal. [Topological
  check](/home/sasha/linux-cve/kernel/bpf/verifier.c:3185) · [Existing
  ancestor walk](/home/sasha/linux-cve/kernel/bpf/verifier.c:5390)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, corroborated
  by the Makefile. The checked-out verifier has the unchecked caller
  assignment and the global frame reset. [Caller
  assignment](/home/sasha/linux-cve/kernel/bpf/verifier.c:5508) · [Frame
  reset](/home/sasha/linux-cve/kernel/bpf/verifier.c:5520)
- **6.2 Record:** `git apply --check --verbose` passed against the
  worktree with 20 lines of context. The index-only check also passed.
  Both reported a nine-line offset. No backport edits were needed, and
  the verifier file remained clean.
- **6.3 Record:** Ancestry, path-limited history, and direct inspection
  found no equivalent guard in this checkout. In particular, the earlier
  topological check leaves the relevant reference case open.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, the BPF verifier. The local Makefile
  builds the verifier and syscall implementation under
  `CONFIG_BPF_SYSCALL`. [BPF build rules](/home/sasha/linux-
  cve/kernel/bpf/Makefile:9)
- **7.2 Record:** `git log -20 -- kernel/bpf` showed active maintenance,
  including recent fixes to verifier stack arguments, callback lifetime,
  and object references. The introducing diff and ancestry establish the
  age of this particular bug.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are BPF program loaders on kernels with
  the BPF syscall enabled. `add_subprogs()` rejects the required
  subprogram operations when the loader lacks BPF capability. The local
  capability check accounts for `CAP_BPF`, the `CAP_SYS_ADMIN` fallback,
  and the applicable token namespace. [Verifier capability
  gate](/home/sasha/linux-cve/kernel/bpf/verifier.c:2982) · [Token
  capability check](/home/sasha/linux-cve/kernel/bpf/token.c:12)
- **8.2 Record:** A qualifying recursive call graph can reach the stack
  walk during verification. The failure follows from the graph and
  accounting rules without a timing race. Its frequency in deployed
  workloads is unverified.
- **8.3 Record:** **High severity.** The reported failure is a program-
  load syscall spinning indefinitely in kernel verification. The
  author’s report and local control flow support that consequence. A
  whole-machine lockup or panic was not established.
- **8.4 Record:** **High benefit, low regression risk.** The patch
  restores termination for the affected load. Its cost on valid programs
  is proportional to active caller depth per traversed edge and confined
  to verification. The guard’s placement preserves the existing
  asynchronous-reference skip.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the locally present
  bug, the author-observed hang, the bounded fix, clean application,
  maintainer acknowledgment, and regression coverage. The trade-off is
  extra verification work on deep call paths. I did not boot a patched
  v7.3.6 kernel or verify an individual CI subtest log. The isolated
  guard test and upstream suite result are the testing evidence used
  here.
- **9.2 Record:** I checked the six requested criteria against the local
  stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Guard precedes the caller-link
write. All 1,625 isolated cases passed, and upstream `test_progs`
passed. |
| Fixes a real user-affecting bug | PASS | The author encountered a hung
load, and v7.3.6 contains the implicated code. |
| Important issue | PASS | A program-load syscall can spin indefinitely.
|
| Small and contained | PASS | One verifier function, 21 added lines,
one hunk. |
| No new feature or API | PASS | Uses existing verifier state,
diagnostics, and error handling. |
| Applies to the local tree | PASS | Both worktree and index
applicability checks succeeded. |

- **9.3 Record:** No exception category is needed. The ordinary stable
  rule for a hang applies.
- **9.4 Record:** The fix has standalone value on v7.3.6 and can be
  taken as written.

**YES**

 kernel/bpf/verifier.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index ec3e02ae6b98a..8af8d02332a41 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -5501,6 +5501,27 @@ static int check_max_stack_depth_subprog(struct bpf_verifier_env *env, int idx,
 			}
 		}
 
+		/*
+		 * sort_subprogs_topo() tolerates cycles in the call graph that
+		 * go through the address of a function being taken, since it
+		 * doesn't know what it is taken for. Such cycle is a recursion
+		 * unless it's an async callback, which are skipped above.
+		 * The main verification pass limits the depth of the recursion,
+		 * but it doesn't follow calls of global functions.
+		 */
+		for (tmp = idx; tmp >= 0; tmp = dinfo[tmp].caller) {
+			if (tmp != sidx)
+				continue;
+			verbose(env, "recursive call from %s() to %s()\n",
+				bpf_subprog_name(env, idx), bpf_subprog_name(env, sidx));
+			bpf_diag_program_structure(
+				env, i, "recursive subprogram call",
+				"Rewrite the recursion as an explicit bounded loop, or split the logic so subprogram calls do not form a cycle.",
+				"This call or callback would make the subprogram call graph recursive. "
+				"The verifier requires a finite, acyclic call graph so it can bound stack depth and analysis.");
+			return -EINVAL;
+		}
+
 		/* store caller info for after we return from callee */
 		dinfo[idx].frame = frame;
 		dinfo[idx].ret_insn = i + 1;
-- 
2.53.0

