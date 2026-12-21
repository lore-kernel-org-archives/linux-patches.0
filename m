Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873772;
	b=Kt8Dy3hfmXVLsl06TeVYaCqiY+ohZASq5NIfbPw+YuarZNuT0dYTO05Kci7bCtswuunq
	 /5ml3YwWgj01nAi0s1MN/auoxJD63ZitlJ/etjKy79L++3YE3012qPgIOvhHcWQZ5hi7o
	 i3BfmOiicw+BFwLXe3sEYl7mjmdFzmh26ALKag/tNaySc1jTc4K9W+D5FRXjymAZnhJZj
	 GNbXVQrFMzg6jrI9B4A+0aMAtqCByoc9F/T86w8+C7gMyu4gBJczf13CL8jZsXtMCnBlX
	 E8FiJ2n8B771t94VSdXg2jcbhQdzwpJMZLCzXz7D/gt3RVx13zl5dmSauz8+VN2GTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=dfQ7w/u4nznl4PJa4HOfV4dM7NxVEqVwyOAznFpAvJ4=;
	b=m0mhcNe3lTXVbauV/w947Zz4Pm8DqjQreK/0/7Mw2wThqwCTKnun1eggx9CNigXgDeM5
	 NBXMF1jJ7h9UuAPRue+D+GGK12HO6/WMOp3RasBfPwteqh7Wrn4GEII+kbypH7evyAMzi
	 NHd0c2zJlbKL+LBeAdOOOQTnq5fvUOvCzpT+6ydsA0Y5nyWEkwRKIan4ussHaviUe78ZL
	 zPXJ7EgEEDmTFfOXjhIfQ/5pX8GxuYhWP7JTvm/C72yFUzZTQKSYdtUX/2k0iTt2+WNfc
	 tvaDl95lSVZ2m5g9HKolczxXyWSH9Dw/gdAFGuQ6buJGjNezvSVe0spcZo6AVUlA+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2REYcT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913646081B8C;
	Mon, 21 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2REYcT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B02F1F008B3;
	Mon, 21 Dec 2026 17:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873772;
	bh=dfQ7w/u4nznl4PJa4HOfV4dM7NxVEqVwyOAznFpAvJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A2REYcT2o4fX0bSzjlCRiKpdrYInYBj98RqzU5tpy9DJOMyDBr+++f2Pw+PS4gVO6
	 79AxT7b3rURqnsj6NwYO+tb5+Swl8R0VrpKRM8aFuqIABwJIWuhzG4oszWPtEaVXIw
	 nVBIsqUj9sX8uf3ZFOlNfHrcQS1b5H0OZhs1Tujrsg4NeaP1bZ0fUoqDVB/P2iLeDS
	 LxbdDJzgQH7gMY1FUny7HOxgffxVYCDhHT38HbGr24OFYGOjL/rF2hPDKqKXHQS04Y
	 d/W8o4YnXlRI+o9jXK0FASULETiTc+KlfybjdydB0KzzCzxtFlZXU58XEcPow5Z27t
	 qPShSQ3rmJZxg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	mic@digikod.net,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] docs: landlock: fix ENOMSG condition in create_ruleset kernel-doc
Date: Mon, 21 Dec 2026 11:53:49 -0500
Message-ID: <20261221171316.1184659-314-sashal@kernel.org>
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

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit 2ef355c4e68648b9ba77d39c1b0129d06c0c18a2 ]

The kernel-doc stated ENOMSG applies when handled_access_fs is empty,
but landlock_create_ruleset() returns ENOMSG only when handled_access_fs,
handled_access_net, and scoped are all zero.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260831143125.151360-3-ivanrwcm25@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `2ef355c4e6864` to the checked-out **v7.3.6** tree. Its
userspace documentation says an empty filesystem mask causes `ENOMSG`,
but a valid network-only or scope-only ruleset can succeed. The patch
corrects that distinction in one line, applies cleanly, and produces the
expected kernel-doc output. [Current documentation
comment](/home/sasha/linux-cve/security/landlock/syscalls.c:207) ·
[Ruleset constructor](/home/sasha/linux-
cve/security/landlock/ruleset.c:42)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `docs: landlock`. Action `fix`. The stated
  intent is to correct the `ENOMSG` condition documented for
  `landlock_create_ruleset()`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Iván
  Ezequiel Rodriguez <ivanrwcm25@gmail.com>`, `Signed-off-by: Jonathan
  Corbet <corbet@lwn.net>`, and `Message-ID:
  <20260831143125.151360-3-ivanrwcm25@gmail.com>`. There are no
  reporter, tester, reviewer, acknowledgment, `Fixes`, `Link`, or `Cc`
  trailers.
- **1.3 Record:** The author identifies a mismatch between the
  filesystem-only description and the implementation’s three-field
  check. The commit body names no affected release, crash, or user
  incident. The cover letter says the author found the discrepancy while
  comparing documentation with v7.3-rc1. [Series cover letter](https://l
  ore.kernel.org/all/20260831143125.151360-1-ivanrwcm25@gmail.com/)
- **1.4 Record:** This is an explicit documentation bug. The diff
  contains no hidden runtime fix.

### Phase 2 — Diff analysis

- **2.1 Record:** `security/landlock/syscalls.c` is the only changed
  file, with one insertion and one deletion. The sole hunk changes the
  kernel-doc above `SYSCALL_DEFINE3(landlock_create_ruleset)`. It
  modifies no function body.
- **2.2 Record:** The old error entry names only `handled_access_fs`.
  The replacement names `handled_access_fs`, `handled_access_net`, and
  `scoped` together. It describes ruleset creation after argument
  validation. Version and errata queries return earlier. [Syscall
  implementation](/home/sasha/linux-
  cve/security/landlock/syscalls.c:223)
- **2.3 Record:** The bug is an incorrect description of a syscall
  error. The constructor returns `ERR_PTR(-ENOMSG)` when all three masks
  are zero, and the syscall propagates that error with `PTR_ERR()`.
  [Constructor check](/home/sasha/linux-
  cve/security/landlock/ruleset.c:42) · [Error
  propagation](/home/sasha/linux-cve/security/landlock/syscalls.c:277)
- **2.4 Record:** The replacement matches the predicate exactly.
  Comparing kernel-doc output before and after showed only the intended
  error-entry change. The minor presentation trade-off is that the
  former field cross-reference becomes plain text.

### Phase 3 — Git history

- **3.1 Record:** `265885daf3e50` introduced the filesystem-only
  description in v5.13, when it was accurate. Blame attributes the
  present line to `2fff00c81d4c3`, which changed its markup. The
  description became inaccurate in v6.7 when `fff69fb03dde1` allowed
  network-only rulesets. `21d52e295ad2a` added the third operand,
  `scope_mask`, in v6.12. Both behavior changes are ancestors of the
  local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. The introducing
  changes above were identified from their diffs and release-tag
  ancestry.
- **3.3 Record:** The recent file history includes `50492f942c281`, a
  correction to the same syscall’s flag and return documentation, and
  `b4540a72be413`, which added ruleset tracepoints. Neither corrected
  this error entry. The candidate was patch 2 of 7, but its hunk stands
  alone.
- **3.4 Record:** The scoped author search found this candidate in its
  own history and no commit by the author in the local Landlock history
  searched. `MAINTAINERS` lists Mickaël Salaün for Landlock and Jonathan
  Corbet for documentation. [Landlock maintainership](/home/sasha/linux-
  cve/MAINTAINERS:14704) · [Documentation
  maintainership](/home/sasha/linux-cve/MAINTAINERS:7793)
- **3.5 Record:** Upstream revert `8fdbd353e6928` deserves weight.
  Corbet cited an independent fix in the namespace-permissions change
  `dfec62ac8b246`. Its mainline counterpart, `15dd86021b57a`, adds a
  **fourth** mask and updates the documentation accordingly. Neither
  namespace commit is an ancestor of this checkout. The three-field
  wording is correct here and requires no prerequisite. [Revert](https:/
  /git.kernel.org/linus/8fdbd353e6928492fdc46c359aabd2bfb7630fba) ·
  [Namespace change](https://git.kernel.org/linus/15dd86021b57a)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. Its
  revision search found v1. Corbet accepted the documentation patches
  and questioned authorship disclosure for the series. The retrieved
  thread contains no technical objection, NAK, or stable nomination
  specific to the Landlock change. [Submission](https://lore.kernel.org/
  all/20260831143125.151360-3-ivanrwcm25@gmail.com/) · [Corbet’s
  reply](https://lore.kernel.org/all/87mrti70vy.fsf@trenco.lwn.net/)
- **4.2 Record:** `b4 dig -w` confirmed that Salaün, Corbet, `linux-
  doc`, and `linux-kernel` were included. The thread contains no review
  or test acknowledgment from the Landlock maintainer.
- **4.3 Record:** There is no linked bug report or named affected user.
  The cover letter documents a source comparison. The number of readers
  affected is unverified.
- **4.4 Record:** The other patches concern futex, GPIO, DMA-BUF heaps,
  VDUSE, and ioctl documentation or behavior. None supplies code or
  definitions used by this patch. [Series cover letter](https://lore.ker
  nel.org/all/20260831143125.151360-1-ivanrwcm25@gmail.com/)
- **4.5 Record:** A stable-list search for Landlock, `ENOMSG`, and
  `create_ruleset` returned seven messages concerning other changes. I
  found no stable-specific nomination or objection for this correction.
  The exact-subject stable query returned HTTP 404, so the search cannot
  establish that no discussion exists.

### Phase 5 — Code semantics

- **5.1 Record:** No function changes. The documented syscall and the
  internal constructor of the same name establish whether the text is
  accurate.
- **5.2 Record:** The x86-64 syscall table exposes
  `sys_landlock_create_ruleset` to userspace. The Landlock source search
  found one direct call to the internal constructor, from that syscall.
  [Syscall table](/home/sasha/linux-
  cve/arch/x86/entry/syscalls/syscall_64.tbl:371) · [Constructor
  call](/home/sasha/linux-cve/security/landlock/syscalls.c:277)
- **5.3 Record:** The syscall copies and validates the attributes, then
  passes the three masks to the constructor. The constructor checks for
  an empty ruleset before allocation. On success the syscall calls
  `anon_inode_getfd()` to return a descriptor.
  [Validation](/home/sasha/linux-cve/security/landlock/syscalls.c:239) ·
  [Descriptor creation](/home/sasha/linux-
  cve/security/landlock/syscalls.c:296)
- **5.4 Record:** An ordinary process can reach this creation path with
  Landlock enabled. A local selftest drops capabilities, supplies only
  `handled_access_net`, and expects a valid descriptor. A separate test
  creates a scope-only ruleset. These are concrete counterexamples to
  the old wording. [Network-only test](/home/sasha/linux-
  cve/tools/testing/selftests/landlock/base_test.c:656) · [Scope-only
  test](/home/sasha/linux-
  cve/tools/testing/selftests/landlock/scoped_signal_test.c:874)
- **5.5 Record:** Nearby `ENOMSG` checks handle empty access on
  individual filesystem and network **rules**. They belong to
  `landlock_add_rule()` and have different predicates. [Filesystem rule
  check](/home/sasha/linux-cve/security/landlock/syscalls.c:376) ·
  [Network rule check](/home/sasha/linux-
  cve/security/landlock/syscalls.c:417)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. The local source contains both the stale sentence and
  the three-mask predicate. The userspace API guide imports this exact
  syscall comment. [Documentation inclusion](/home/sasha/linux-
  cve/Documentation/userspace-api/landlock.rst:618)
- **6.2 Record:** The local file’s Git blob matches the candidate
  preimage, `1d02d57f4c48c`. `git apply --check --verbose` passed. No
  backport adjustment is necessary.
- **6.3 Record:** Inspection of the current comment, constructor, file
  history, and namespace-change ancestry found no equivalent correction
  in this tree.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — Landlock is a security module with a
  userspace ABI. This patch affects readers of that ABI documentation.
  [Landlock Kconfig](/home/sasha/linux-cve/security/landlock/Kconfig:3)
- **7.2 Record:** The last 20 local Landlock commits show active
  maintenance, including ruleset validation, tracing, and memory-safety
  fixes. The history in phase 3 dates this particular documentation
  error independently of that recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected audience is developers using Landlock,
  particularly those creating network-only or scope-only policies. The
  error appears in the generated userspace guide.
- **8.2 Record:** The discrepancy is visible whenever a reader checks
  whether zero filesystem access makes an otherwise valid ruleset empty.
  It requires no timing condition or elevated privilege. Frequency in
  deployed applications is unverified.
- **8.3 Record:** **LOW severity.** The documented errno condition is
  wrong. The reviewed evidence establishes no runtime failure, security
  bypass, or data loss.
- **8.4 Record:** The benefit is a precise explanation of which rulesets
  the syscall accepts. Regression risk is very low because the patch
  changes one comment line, applies against the exact preimage, and
  produces the expected documentation.

### Phase 9 — Synthesis

- **9.1 Record:** The local predicate, selftest examples, generated
  guide, and clean application support backporting. The limitations are
  low severity, no documented user incident, and loss of one field
  cross-reference. The upstream revert addresses a different constructor
  signature. Independent runtime testing on v7.3.6 and deployment
  frequency remain unverified.
- **9.2 Record:** The six requested criteria are assessed below. The
  local rules distinguish user-benefiting corrections from trivial
  edits. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The text matches the local
predicate. The kernel-doc extraction test passed. |
| Fixes a real user-facing bug | PASS | The generated guide misdescribes
valid network-only and scope-only requests. |
| Fixes a serious runtime issue | FAIL | The demonstrated impact is
documentation accuracy. |
| Small and contained | PASS | One replaced comment line in one file. |
| No new feature or API | PASS | The diff changes no executable code or
UAPI definition. |
| Applies to this tree | PASS | Exact preimage match and successful `git
apply --check`. |

- **9.3 Record:** The requested documentation-fix exception applies.
  This changes the meaning of a published syscall error condition.
- **9.4 Record:** The correction is worthwhile for v7.3.6 because it
  accurately documents a supported use of the local ABI and carries very
  low regression risk.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the supplied message and `git show` for `2ef355c4e6864`.
Confirmed the subject, body, author, and three trailers. |
| 2 | Compared the before/after Git blobs, commit stat, and sole hunk.
`git diff --check` passed. Ran the checkout’s `scripts/kernel-doc` on
both versions and compared the output. Only the `ENOMSG` entry changed.
|
| 3 | Ran line-limited blame, file- and author-scoped logs, commit
inspection, and `git merge-base --is-ancestor` against release tags and
`HEAD`. Confirmed the original wording, both behavioral milestones, and
absence of the namespace change locally. An initial blame pattern missed
the split-line signature and was rerun successfully by line number. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 12-message thread
and cover letter. Direct web and Atom fetches failed, but b4 retrieved
the thread and completed the broader archive searches. Exact-subject
stable and supplemental hash searches returned HTTP 404. |
| 5 | Semcode was unavailable. Used `git grep` and direct source
inspection for the syscall entry, constructor caller, mask validation,
descriptor return, sibling error paths, and selftest examples. An
initial selftest filename was absent; the scope-only case was located in
`scoped_signal_test.c`. |
| 6 | Checked `git describe HEAD`, Makefile version fields, the local
blob ID, UAPI fields, path-limited history, and `git apply --check
--verbose`. Confirmed v7.3.6 and a clean apply. The initial sandbox
commands failed because `/tmp` had exhausted its inodes. The checkout
checks succeeded on retry. |
| 7 | Read the Landlock and documentation `MAINTAINERS` entries,
Landlock Kconfig and Makefile, and 20 recent subsystem commits. |
| 8 | Inspected the empty-ruleset, capability-dropped network-only, and
scope-only selftests. These were source checks. The running kernel
differed from the checkout, and no v7.3.6 runtime selftest result is
claimed. |
| 9 | Compared the verified behavior, generated output, and
applicability results with the local stable rules and the requested
documentation exception. Removed the temporary review files and
confirmed the reviewed source files were unchanged. |

**YES**

 security/landlock/syscalls.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index b6200ce5b726c..bc43bb64b4dd0 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -204,7 +204,7 @@ const int landlock_abi_version = 11;
  *   scoped;
  * - %E2BIG: @attr or @size inconsistencies;
  * - %EFAULT: @attr or @size inconsistencies;
- * - %ENOMSG: empty &landlock_ruleset_attr.handled_access_fs.
+ * - %ENOMSG: empty handled_access_fs, handled_access_net, and scoped fields.
  *
  * .. kernel-doc:: include/uapi/linux/landlock.h
  *     :identifiers: landlock_create_ruleset_flags
-- 
2.53.0

