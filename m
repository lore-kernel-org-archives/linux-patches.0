Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874948;
	b=1EZTax9FngqwHR7sSgxwmD5Nj4l6EqXrQyQFPm4nF73uqsa7GFQE0ec3N9Y1t4j4LGWX
	 fCVWZrH6bWuFneTlHjbLK89wePVMhceKQCD5qKJHO0OEBZkQOUvglngPjJlJUJO6udXpT
	 eONm9Mo886ZmJRY5oWI1swViFWAA/FOjTmPZMoWsiZd/f/jfCpml1dt+ZeytIAyHxzS9d
	 TL44pO/7TvkFqevlLw+wBsxGu5NhpBnfZvqzCx45qZYahtQtW9Q0qWiYrifAvx7KNMvUK
	 mPFDKWMiyeUM1POucydp6mSI0jazCuLW7e0ne2h4ZRLfJzEw+OWLy5WFMuMML7oLUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=+FM+aMcHr66QiYufO6ytfzqu/sRfw+4p9U/c7Rdk8MM=;
	b=uZjUs5QTnuBdYDySAEhLUlF3mH/psnhtbo0WXdAB+P5KZ/TY53eoxNgD+grVeIVyyIV2
	 iBmFAHUQvH6QQrXqfyhK6cmRryULY1+0lOUu0e9q8I/ZRrdKw5KxjqLvCmNNQXVg9n9ab
	 pnRcZd6KH56OlwzvNLaRNVP2o4AbfWCV3ZzqJgL0cCORKtpSHMXfo1x2RZpWuhjMl/XPv
	 H9rX0czlYFw3h7YiUOIwWwysm6UrEQcmKn2dmQ/2HJbPZsWte4//APr4x9a8ofw1N6pV8
	 OkppGUzasGusdOxUy20lX1OM2YIjua2daAnvxB4GBHC8z8F0zGOsvdA5o7PsnxOR+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFzfOBPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F91F60C3737;
	Mon, 21 Dec 2026 17:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFzfOBPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262D51F000D9;
	Mon, 21 Dec 2026 17:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874947;
	bh=+FM+aMcHr66QiYufO6ytfzqu/sRfw+4p9U/c7Rdk8MM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFzfOBPEi3/2sLVHc/acvzBpuzhSCbTSRs5Ixk5cEYXGdQyix6T9QCUcK0CH26YtD
	 g3mvU1KqN6WiqSVSkZClkcm+S0nv4Qmv/67VXCt3DaAEyAaEJec00rDde0tz0te7uG
	 oeKkzI0/ynOed3mOKQ3i8obWZvxlfJs/fpvaEOfhIeg/O0/lIDKclOZ1WBMNB0HT+I
	 bbv+uiMtp/tO+yoJ4avd7U7qQ99Ko9gYepEbmvI1U4qjeQzGaDmYf4Qpu6d8djSs/a
	 N9x4l8uSVpq4IOgqFARVmGmtF32q/dQhiDGVDHkczz7YDjZ9qK9CeEZFJSI7K//thc
	 Qm3KBUuo5Ml8A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Ricardo=20B=2E=20Marli=C3=A8re=20=28SUSE=29?= <ricardo@marliere.net>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>,
	warthog9@eaglescrag.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ktest: Accept quoted bad term in git bisect output
Date: Mon, 21 Dec 2026 12:04:29 -0500
Message-ID: <20261221171316.1184659-954-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>

[ Upstream commit 5b598ba5f3bf367944956cee59c6d078c53ca694 ]

Git commit 0c0f93e7fa64 ("bisect: print bisect terms in single quotes")
changed the completion message to put single quotes around the bisect term.
run_git_bisect() only recognizes "is the first bad commit", so it misses
completion and continues the bisect loop with newer Git.

Accept both quoted and unquoted forms to retain compatibility with older
Git versions.

Link: https://git.kernel.org/pub/scm/git/git.git/commit/?id=0c0f93e7fa645c1058226a9bfde9e2b4441edf96
Assisted-by: LLM
Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It's a one-line regex fix in a
developer tool. Without it, ktest's bisect mode never finishes when run
with a Git release newer than 2.53, the version installed here.

## Phase 1: Commit message
- **1.1 Subject:** the subsystem is `ktest:` and the verb is "Accept".
  The commit makes `run_git_bisect()` recognise the quoted completion
  message that newer Git prints.
- **1.2 Tags:**
  - Link to Git commit 0c0f93e7fa64 ("bisect: print bisect terms in
    single quotes")
  - Assisted-by: LLM
  - SoB from the author, Ricardo B. Marlière (SUSE)
  - SoB from Steven Rostedt, the ktest maintainer, who merged it
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable (expected for this
    review).
- **1.3 Body:** Git changed `"%s is the first %s commit"` to `"%s is the
  first '%s' commit"`. ktest only matches the unquoted form, so it
  misses the end of the bisect and keeps looping. The fix accepts both
  forms so older Git still works.
- **1.4 Hidden fix?** No. It is openly a fix for ktest's bisect mode
  breaking under newer Git.

## Phase 2: Diff
- **2.1:** one file, `tools/testing/ktest/ktest.pl`, +1/-1, in
  `run_git_bisect()`.
- **2.2:**
  - Before: only `^<hex> is the first bad commit` counts as completion.
  - After: `bad` or `'bad'` is accepted. `$1` still captures the hex SHA
    and the new group is `$2`, so `$bisect_bad_commit = $1` still gets
    the right value.
- **2.3 Category:** a logic fix that keeps ktest compatible with a newer
  Git. With newer Git the match fails and the function falls through to
  `return 1` ("keep bisecting").
- **2.4 Quality:** obviously correct and strictly a superset of the old
  match. It cannot break older Git. It is a userspace Perl script, so it
  has no effect on the kernel at runtime.

## Phase 3: Git history
- **3.1 Blame:** the regex comes from a75fececff3cc1 (Steven Rostedt,
  2010-11-02), so it has been in every tree since 2.6.37-era.
  `$bisect_bad_commit` was added by b5f4aea687797b in 2011.
- **3.2 Fixes: target:** none. The "breaking" change is in Git, not in
  the kernel.
- **3.3 Related changes:** mainline commit 5b598ba5f3bf3 sits on top of
  unrelated ktest changes (config-key sorting, total run time). It
  doesn't depend on them.
- **3.4 Author:** Ricardo is an occasional contributor. Steven Rostedt
  maintains ktest and applied the patch.
- **3.5 Prerequisites:** none. `git apply --check` on v7.3.6 succeeds
  with an offset of -11 lines.

## Phase 4: Mailing list
- **4.1 Series:** `b4 dig -a` found v1 (2026-10-09) and v2 (2026-10-20).
  v2 is the version that was applied.
- **4.2 Review:** Steven asked for the non-capturing `(?:…)` group from
  v1 to be dropped, and v2 did that.
  - Ricardo: "it actually hit the problem while running a test". So a
    real user hit it.
  - Steven: "we still need to support older versions of git. Thus, we
    still need this patch."
  - Steven also said he would ask the Git developers not to change
    messages that other tools parse.
- **4.3 Git-side change:** a web-fetch sub-agent read Git commit
  0c0f93e7fa64 on GitHub (the kernel.org page returned 403). It reported
  that the commit, by Jonas Rebmann and merged by Junio Hamano, changes
  `printf("%s is the first %s commit\n"` to `printf("%s is the first
  '%s' commit\n"` in `bisect.c`.
- **4.4 Series context:** single standalone patch.
- **4.5 Stable discussion:** none in the thread.

## Phase 5: Code semantics
- **5.1 Function:** `run_git_bisect()`.
- **5.2 Callers:** `ktest.pl:3248` (initial `git bisect bad $bad`) and
  `ktest.pl:3260`, the `do { run_bisect; run_git_bisect "git bisect
  $result" } while ($test)` loop in the bisect test type.
- **5.3/5.4 What breaks without the fix:** when Git reports completion,
  the match fails, the function returns 1 and the loop runs again. Each
  extra pass rebuilds, reboots and retests the commit at HEAD, then
  sends the same good/bad verdict back to Git, which presumably prints
  the completion message again.
  - The likely result is an endless build/boot loop, and "Bad commit was
    []" never gets filled in.
  - I worked this out from the loop code but did not run it with a
    post-2.53 Git.
- **5.5 Other matches:** no other site in ktest.pl parses "first bad
  commit".

## Phase 6: This tree
- **6.1:** this tree is v7.3.6. The unquoted-only regex is at
  `tools/testing/ktest/ktest.pl:3022`.
- **6.2:** applies cleanly (offset only).
- **6.3:** there are no ktest commits in v7.3..HEAD, so no earlier fix
  is present.
- **Precedent:** 6.12.y has taken ktest fixes before, e.g. "ktest.pl:
  Check kernelrelease return in get_version" and "ktest.pl: Prevent
  recursion of default variable options".

## Phase 7: Subsystem
- **7.1:** `tools/testing/ktest` is a peripheral test tool that kernel
  developers and CI setups use to bisect stable kernels.
- **7.2:** the tool is maintained and actively developed.

## Phase 8: Impact and risk
- **8.1 Affected:** anyone who runs ktest in bisect mode from this tree
  with a Git that includes 0c0f93e7fa64. Distributions will move to that
  Git over time.
- **8.2 Trigger:** every bisect that finishes. It does not depend on
  timing.
- **8.3 Severity:** medium for this tool. The bisect feature stops
  working, but the kernel itself is not affected.
- **8.4 Benefit vs risk:** the benefit is moderate, and it is the same
  kind of fix as making the tree build with a newer toolchain. The risk
  is close to zero: one line, a superset match, and not kernel runtime
  code.

## Phase 9: Synthesis
- **For:**
  - A real user hit the bug.
  - The maintainer explicitly kept the patch for older-Git
    compatibility.
  - It is a one-line change, obviously correct, and applies cleanly.
  - Stable has taken ktest fixes before.
  - It keeps an in-tree tool working with current userspace tooling.
- **Against:** it only affects a test tool, not the kernel.
- **Stable rules:**
  1. Obviously correct: PASS. The regex was tested in Perl against both
     forms.
  2. Real bug: PASS. A user reported hitting it.
  3. Important: PASS, in a limited sense. A core tool feature becomes
     unusable, which is comparable to a toolchain-compatibility fix.
  4. Small: PASS (1 line).
  5. No new feature: PASS.
  6. Applies to this tree: PASS.
- **Exception category:** close to a build/tooling-compatibility fix.

## Verification
- [Phase 1] Read the upstream commit 5b598ba5f3bf3 with `git show`. It
  is in next-20261030.
- [Phase 2] Ran the old and new regexes through Perl. Old misses
  `'bad'`. New matches both forms and `$1` is the SHA (`abc123`).
- [Phase 3] `git blame`: the regex dates from a75fececff3cc1 (2010).
  `git log v7.3..HEAD -- tools/testing/ktest/` is empty. 6.12.y carries
  earlier ktest fixes.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6 succeeds
  with an offset of -11.
- [Phase 4] `b4 dig -a` found v1 and v2. I downloaded both threads with
  `b4 mbox` and read Steven's review, Ricardo's "actually hit the
  problem", and Steven's "we still need this patch".
- [Phase 4] The web-fetch sub-agent confirmed the Git format-string
  change in 0c0f93e7fa64 from the GitHub page.
- [Phase 4] Local Git 2.53.0 still prints the unquoted "is the first bad
  commit" (checked with a test bisect), so the change landed after 2.53.
- [Phase 5] Read the bisect loop at `ktest.pl:3237-3270`.
  `run_git_bisect` returning 1 keeps the `do…while` going.
- UNVERIFIED: which Git release first ships 0c0f93e7fa64.
- UNVERIFIED: the exact behaviour of a post-2.53 Git when `git bisect
  good/bad` is repeated after completion. I inferred the endless loop
  from the code and did not observe it.

**YES**

 tools/testing/ktest/ktest.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index f94ed2e988873..5bee1c9a351aa 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -3019,7 +3019,7 @@ sub run_git_bisect {
     doprint "SUCCESS\n";
     if ($output =~ m/^(Bisecting: .*\(roughly \d+ steps?\))\s+\[([[:xdigit:]]+)\]/) {
 	doprint "$1 [$2]\n";
-    } elsif ($output =~ m/^([[:xdigit:]]+) is the first bad commit/) {
+    } elsif ($output =~ m/^([[:xdigit:]]+) is the first (bad|'bad') commit/) {
 	$bisect_bad_commit = $1;
 	doprint "Found bad commit... $1\n";
 	return 0;
-- 
2.53.0

