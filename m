Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874707;
	b=xssmjjh7fD00y752z5cEuUZQ2EUp34jGc201HlGw5ckfKFVyub5jfa8JACMen7tnsklv
	 pGQfgGm/RIM8J4uRGjYRMXM9CcRfUiNrkkak1aVygfhsspCaVegNyGWLna/hVIuUGSN1F
	 0yfvKWV8JJcNecn6vslmLCypPUoOrzi8oysyIovRYrZKoeJMjJJUn9uS0rwKRAHDqMOqj
	 N8IDOVp7x+WTl1/oqf4Kq8fpT6qSxs0MoPvYr4RyVXxYzLz5GhPYeZ1/1A2C7qLBtjBQ5
	 cM6ssLLs8EE6qoq2tqjxhdSAEe0/3vJcUiJ3N7nUJluJsY7wDkykeGSJJO3UB7WaBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=PSOryp5N4rWMerP3nQm5tjWxdJHMPglVLMmuJD/e5aE=;
	b=sLKPMsV438VB/QCOcjI6/Myu9s9wdIARlENUCWYNelGyTBcdjBA0jTd/FfUJvrlaXdup
	 ZeW1inN+PVLI7DlQK1+aotDkhXxWHxHNywUSdyW0lMBd7YneKon1K+c4UTzIswWE8KTF7
	 Mz9PMo+gd0s+u/lzGFePRMXIXBrp64nGgnOMeiIP26dwD02Ozrka79TTKUFkLrHqZMho+
	 BulcFRKPClsI+JE0HnSZX/PSN7f4koC5qIt8Gn+kfgBK8K6u2iFebQBHEaSx0NKN0hApk
	 /PHVSCmjSZNiEzNuD1THGqWTxcjV6HCwM7lhmTsfZA2V7ZO23SAmuUBJ4vqaSW9PD9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU95WbGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C43A6071CA3;
	Mon, 21 Dec 2026 17:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU95WbGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB991F000D9;
	Mon, 21 Dec 2026 17:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874707;
	bh=PSOryp5N4rWMerP3nQm5tjWxdJHMPglVLMmuJD/e5aE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EU95WbGEzbb2Rwi1END7fqogMtpXAgzc14wx8rb5uLVrrI5YJE21vn8Xwbc/UkCNA
	 ALzzI0gkW7rCoK/mX+lf/V3A0s76+gdJ16Qy/nS3bB/b5b7PouxwdltvQmfr5MyZno
	 oaQ70BB5T6xAA4CuCgcbFgMYCKA112x6XF02IWj2MJONcuPGUQDHklQRyTJ67I1tty
	 x1AxQLf8/NXCoztgswHyzeNb0ouUws/J56Mn4PpWyM+rKwleaDF8JnJ21FGSn/QgLo
	 6OW5kSXj1M/9mlNmtrH4t3UTOpgnZlzrmTVZp8L7eEF9rB6dzekZrH5PVuJN6f/JEr
	 xRLig7dKajPgw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tingmao Wang <m@maowtm.org>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Sasha Levin <sashal@kernel.org>,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] landlock: Add missing EINVAL case in the doc for landlock_add_rule
Date: Mon, 21 Dec 2026 12:02:11 -0500
Message-ID: <20261221171316.1184659-816-sashal@kernel.org>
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

From: Tingmao Wang <m@maowtm.org>

[ Upstream commit 4feb6879b9ab42cacb905f27a44160b7f1f49d85 ]

This is another way it can return EINVAL but is not documented.  Documenting
it is useful to help rule out errors.

Signed-off-by: Tingmao Wang <m@maowtm.org>
Link: https://patch.msgid.link/20261116233139.206924-1-m@maowtm.org
Signed-off-by: Mickaël Salaün <mic@digikod.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4feb6879b9ab` to the checked-out `v7.3.6` tree.** Its
`landlock_add_rule()` implementation returns `-EINVAL` for an invalid
`rule_type`, its selftest explicitly expects that result, and its
userspace API documentation omits it. The upstream patch applies
cleanly. I verified that it adds exactly one line to the generated
syscall reference. [Implementation](/home/sasha/linux-
cve/security/landlock/syscalls.c:493) · [Selftest](/home/sasha/linux-
cve/tools/testing/selftests/landlock/base_test.c:211) · [Userspace API
reference](/home/sasha/linux-cve/Documentation/userspace-
api/landlock.rst:627)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `landlock`, action `Add`. The subject
  identifies a missing `EINVAL` case in the `landlock_add_rule()`
  documentation.
- **1.2 Record:** The complete trailers, in order, are `Signed-off-by:
  Tingmao Wang <m@maowtm.org>`, `Link:
  https://patch.msgid.link/20261116233139.206924-1-m@maowtm.org`, and
  `Signed-off-by: Mickaël Salaün <mic@digikod.net>`. There are no
  reporter, tester, reviewer, acknowledgment, `Fixes`, or stable
  trailers. [Original submission](https://patch.msgid.link/2026111623313
  9.206924-1-m@maowtm.org)
- **1.3 Record:** The author says the omitted return condition makes
  errors harder to diagnose. The message gives no affected version,
  crash trace, or field report.
- **1.4 Record:** This is an explicit documentation correction. The diff
  contains no hidden runtime fix.

### Phase 2 — Diff

- **2.1 Record:** `security/landlock/syscalls.c` gains one line and
  loses none. The edit is in the kernel-doc for `sys_landlock_add_rule`.
  The hunk header names the preceding `add_rule_capability()` helper,
  but no function body is edited.
- **2.2 Record:** The sole hunk inserts the invalid-`rule_type` case
  between the invalid-flags and inconsistent-access cases. That gives
  callers another input to check when the syscall reports `EINVAL`.
- **2.3 Record:** The defect is an incomplete errno list. The local
  switch handles `LANDLOCK_RULE_PATH_BENEATH` and
  `LANDLOCK_RULE_NET_PORT`, then returns `-EINVAL` in its `default` arm.
  [Local switch](/home/sasha/linux-cve/security/landlock/syscalls.c:493)
- **2.4 Record:** The wording matches the implementation. Kernel-doc
  extracted the patched comment without warnings, and the before/after
  output differed by exactly the intended bullet. Runtime regression
  risk is negligible.

### Phase 3 — Git history

- **3.1 Record:** `265885daf3e5` introduced both the invalid-type
  rejection and the incomplete error list in the original Landlock
  syscall implementation. Ancestry checks place its first release in
  v5.13 and confirm it is in local `HEAD`. Blame traces the current
  switch to `0e0fc7e8eb4a` and the current return line to the scoped-
  cleanup change `16a6f4d3b558`.
- **3.2 Record:** There is no `Fixes` target to follow. I inspected the
  introducing commit identified by blame and verified the original check
  and comment directly.
- **3.3 Record:** Earlier changes clarified file-descriptor and access
  errors (`a13e248ff90e`), revised the errno list (`f4b89d8ce5a8`), and
  documented quiet flags (`29752205db5f`). The invalid-type entry is
  still missing at `HEAD`.
- **3.4 Record:** Tingmao Wang is a Landlock contributor who previously
  changed this syscall’s quiet-flag handling and documentation. Mickaël
  Salaün, the committer and final signatory, is the listed Landlock
  maintainer. [Maintainers entry](/home/sasha/linux-
  cve/MAINTAINERS:14704)
- **3.5 Record:** The upstream context includes newer namespace and
  capability rules. The added sentence depends only on the existing
  default rejection. The clean application to the local two-type
  implementation confirms those newer rules are unnecessary.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the submitted patch by patch ID. Its
  revision search found only v1. The three-message thread contains the
  submission, an automated review reporting no issues, and Salaün’s
  acceptance. Neither reply requested changes, objected, or nominated it
  for stable. [Submission](https://lore.kernel.org/linux-security-
  module/20261116233139.206924-1-m@maowtm.org/) · [Maintainer
  reply](https://lore.kernel.org/linux-security-
  module/20261119.joongia4xahS@digikod.net/)
- **4.2 Record:** `b4 dig -w` and the message headers confirm that Wang
  sent the patch to Salaün and copied Günther Noack and `linux-security-
  module@vger.kernel.org`. Noack is the listed reviewer. The thread
  contains no review reply from him.
- **4.3 Record:** The commit link resolves to the patch submission. The
  thread and targeted archive search produced no separate user bug
  report or affected-user count.
- **4.4 Record:** This was a standalone kernel patch. Wang separately
  submitted the corresponding `landlock_add_rule(2)` man-page
  correction, and Alejandro Colomar confirmed applying it. That follow-
  up explicitly cites the kernel change and adds no kernel prerequisite.
  [Man-page submission](https://lore.kernel.org/all/20261119170554.22464
  1-1-m@maowtm.org/) · [Reply](https://lore.kernel.org/all/av-FNlfcTNAu-
  yf3@devuan/)
- **4.5 Record:** Targeted stable-list searches found no discussion of
  this correction or reason to exclude it. A control query returned the
  `Linux 7.3.6` announcement from the same archive.

### Phase 5 — Code semantics

- **5.1 Record:** The documented symbol is `sys_landlock_add_rule`,
  implemented by `SYSCALL_DEFINE4(landlock_add_rule, ...)`. No function
  is added or modified.
- **5.2 Record:** The syscall is reachable directly from userspace. The
  x86-64 table assigns it number 445. Both the sample sandboxer and the
  selftest wrapper invoke it through `syscall()`. [Syscall
  table](/home/sasha/linux-
  cve/arch/x86/entry/syscalls/syscall_64.tbl:372) · [Sample
  wrapper](/home/sasha/linux-cve/samples/landlock/sandboxer.c:41) ·
  [Selftest wrapper](/home/sasha/linux-
  cve/tools/testing/selftests/landlock/wrappers.h:26)
- **5.3 Record:** The implementation checks initialization and flags,
  then calls `get_ruleset_from_fd()` for a writable ruleset. Recognized
  types dispatch to `add_rule_path_beneath()` or `add_rule_net_port()`.
  An unknown type returns `-EINVAL` before either helper reads
  `rule_attr`. [Syscall body](/home/sasha/linux-
  cve/security/landlock/syscalls.c:476)
- **5.4 Record:** `add_rule_checks_ordering` isolates the precise case.
  A valid ruleset FD, type `0`, null attribute, and zero flags yield an
  expected `EINVAL`. The preceding assertion expects `EBADF` when the FD
  is invalid, confirming why the FD precondition matters. [Ordering
  assertions](/home/sasha/linux-
  cve/tools/testing/selftests/landlock/base_test.c:203)
- **5.5 Record:** The neighboring create-ruleset and restrict-self
  syscall comments already enumerate invalid inputs that produce
  `EINVAL`. The added bullet follows that convention. [Create-ruleset
  documentation](/home/sasha/linux-cve/security/landlock/syscalls.c:200)
  · [Restrict-self documentation](/home/sasha/linux-
  cve/security/landlock/syscalls.c:530)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`, consistent with the Makefile. Both the omission and
  the corresponding error path exist in this checkout. [Local error
  list](/home/sasha/linux-cve/security/landlock/syscalls.c:451)
- **6.2 Record:** `git apply --check --verbose` succeeded on the
  upstream commit diff at a line offset of −175. Applying it to a
  temporary copy of the exact `HEAD` file also succeeded. No backport
  adjustment is required.
- **6.3 Record:** The current source, the generated reference before
  patching, and the file history show no equivalent local correction.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — Landlock is a configurable security
  module with an unprivileged userspace API. The affected artifact is
  its syscall reference. [Kconfig](/home/sasha/linux-
  cve/security/landlock/Kconfig:3) · [API guide](/home/sasha/linux-
  cve/Documentation/userspace-api/landlock.rst:13)
- **7.2 Record:** The last 20 local Landlock commits include ruleset
  changes, tracepoints, and denial-reporting fixes. The subsystem is
  active, while the documentation omission dates to the original
  syscall.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected readers are developers diagnosing
  Landlock rule creation. The userspace guide imports this exact kernel-
  doc block. [Guide inclusion](/home/sasha/linux-
  cve/Documentation/userspace-api/landlock.rst:627)
- **8.2 Record:** On an enabled Landlock system, an unprivileged caller
  can reach this error with valid flags, a writable ruleset FD, and an
  unrecognized type. The result is deterministic. Field frequency is
  unverified.
- **8.3 Record:** **LOW** severity. The syscall rejects the input
  correctly. The user-facing failure is that its error reference leaves
  out a possible diagnosis.
- **8.4 Record:** The diagnostic benefit is modest and concrete. The
  one-line documentation edit has negligible regression risk, giving it
  a favorable risk-benefit balance.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the exact local
  mismatch, the existing selftest assertion, maintainer acceptance,
  clean application, and verified documentation output. The limiting
  consideration is low severity. The number of affected users and
  runtime execution of the selftest on this exact build remain
  unverified.
- **9.2 Record:** The six requested checks give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The switch and selftest
expectation agree. Before/after kernel-doc extraction tested the changed
artifact. |
| Fixes a real user-facing bug | PASS | The published syscall reference
omits an implemented error condition. |
| Fixes a serious runtime issue | FAIL | Severity is low and the defect
is confined to documentation. |
| Small and contained | PASS | One added comment line in one file. |
| No new feature or API | PASS | The documented return value already
exists. |
| Applies to this checkout | PASS | The upstream hunk applies cleanly to
`v7.3.6`. |

- **9.3 Record:** The requested documentation-fix exception applies. The
  local stable rules exclude trivial edits *without user benefit*. This
  edit supplies a missing diagnostic condition.
- **9.4 Record:** Backport the one-line documentation correction to the
  checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited history. `git show -s
--format=fuller` verified the author, committer, body, and all three
trailers. |
| 2 | `git show --numstat -p` verified the single insertion. Compared
the text with the local switch and extracted kernel-doc before and after
patching. |
| 3 | Ran line-limited blame, inspected the original implementation and
earlier documentation diffs, checked release and `HEAD` ancestry, and
searched file and author history. `MAINTAINERS` verified the maintainer
and reviewer roles. |
| 4 | Ran `b4 dig` in default, revision, recipient, and saved-thread
modes. Read all three messages and the separate two-message man-pages
thread. Direct web access failed and direct HTTP returned 403. Lore’s
mailbox interface supplied the messages and supported the targeted
stable searches. A broad historical keyword query was nonspecific and
contributed no verdict evidence. |
| 5 | With no semcode tools available, inspected the syscall tables,
UAPI enum, wrappers, implementation, sibling comments, and selftest
assertions. Confirmed the two local rule types, check ordering, and
default return. |
| 6 | Checked the tag, Makefile, local file history, and actual source.
Ran `git apply --check`, applied to a temporary copy, and compared
`scripts/kernel-doc` output. Both extractions completed without
warnings. `git diff --exit-code HEAD` confirmed the reviewed source file
was untouched. |
| 7 | Read the Landlock Kconfig, Makefile selection, API guide, and last
20 path-limited subsystem commits. |
| 8 | Cross-checked the affected audience, trigger, and severity against
the guide, implementation, and selftest. Runtime execution on this exact
build and field prevalence were not verified or used to decide. |
| 9 | Compared the verified change with the local stable rules and the
requested documentation exception. The diagnostic benefit and clean
applicability support the backport independently of any selection
markers. |

**YES**

 security/landlock/syscalls.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index bc43bb64b4dd0..0b29d56ec8beb 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -454,6 +454,7 @@ static int add_rule_net_port(struct landlock_ruleset *ruleset,
  * - %EAFNOSUPPORT: @rule_type is %LANDLOCK_RULE_NET_PORT but TCP/IP is not
  *   supported by the running kernel;
  * - %EINVAL: @flags is not valid;
+ * - %EINVAL: @rule_type is not valid;
  * - %EINVAL: The rule accesses are inconsistent (i.e.
  *   &landlock_path_beneath_attr.allowed_access or
  *   &landlock_net_port_attr.allowed_access is not a subset of the ruleset
-- 
2.53.0

