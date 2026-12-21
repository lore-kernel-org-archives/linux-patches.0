Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874901;
	b=gaELzagNyVdeq2cfQkOXJPA16F7MwZDm393Wm6AtGBFrL41Dz9MEpD4+XSPZYjHl+TWM
	 3v0Q/LIjp0lbITqtVeWCM3OXFSnajLG43sxJ9TCmX4StM6RpbiAnBlWOZozXFOLKc4kj/
	 /fyGTgL7DIOgEOFYuoXzqOcpPoDdQMjJNGJE5HVepWKPSvXwz1L3eVywZZLwjkQW4HJAO
	 v4PnHQpAlheknGdBLDQslRveLiPVxuzZeMbeS2f2pPFkHbqSiczHNoX0ViQ1SrizSypRV
	 IIX6lUMPMfbU1gnRYezjqMq9p5UEVwjDkNvlqRjuFgQwK+xnLZX9vX39NmurF4Py7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nT7iPsZUppC54Ia9TAsvG1TXdraBtY48SbAgUF1E3FI=;
	b=grv8eN1KXvdBGz5Omlat76U2+w3Lk0AaPNfRUMwMrH1umjOBW+S2GLK1z/K2G4D+VArk
	 lOprQeOjSC7byYD4CkO+C8g81O/GZ6wg+LJUTdvPWWuFPsTp4GK9YlIBWtc9eEjJ3RzXg
	 VFCBxiBZCoiG8+KN2DVRb2SP1dDm2sybz1Km2G0XkR91mYqQnPFgk5LAL275JF+JyQyj+
	 VzOcHbGlwZjh6Chry+Hv78d7978KANTk1SfEcx/zG+bKIKmlOrT3tFJgA/b4S72xhI1+Z
	 YcYyeU8rMTSc25gnsSQtR4bWv/V1vnbvv0yZFkCk9Dkzidiq39YqQv4ROukjzrifr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPj+Xy+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88659615D03E;
	Mon, 21 Dec 2026 17:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPj+Xy+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4895D1F000DA;
	Mon, 21 Dec 2026 17:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874901;
	bh=nT7iPsZUppC54Ia9TAsvG1TXdraBtY48SbAgUF1E3FI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gPj+Xy+t1dIN1imIL+bB3S/zorTYjINc0Klh1v//VgcN82EJpNzxq5BQ0Vctm/C9i
	 dfWSh125WcQKCYPGUgSGFjqQ0x5gJLvf9qjJuBPCqrQWUdilrOu/g/jbCqwmaCgIZF
	 UjkbWF4q5gpFZ1PYehhW39TcBZia0x7vo06hjBl4fdVvwpOMhbb8OtTdWugrYgREBX
	 OvcRzx6+u4jNWzMaV3QliD1DKJYHnhZDjXGaVptPCP08xwHFS97AbKEVho3KUbuVFD
	 +RwoolS36HrgtwbeJ97HtgoK4wNilmzCKFBSzx8YLclSythQi4nQgzganLP0nP+TbQ
	 y8vqYyCSm9nBg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: use %pB to print functions in stack traces
Date: Mon, 21 Dec 2026 12:04:02 -0500
Message-ID: <20261221171316.1184659-927-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit ca6b181232d7d76d40075c80959c6a2cbed4b353 ]

In a stack trace we get the return address, so if the call is at
the end of a function, it can get printed as the next function,
e.g.

  vpanic+0x1d3/0x435
  abort+0x0/0x4e
  do_exit+0x29c/0xcb7
  sys_exit_group+0x0/0x16
  pid_child_should_wake+0x0/0x83

Use %pB like on x86, which resolves the name with address - 1,
in the same example I get:

  vpanic+0x1d3/0x435
  panic+0x55/0x55
  do_exit+0x29c/0xcb7
  do_group_exit+0xbe/0xbe
  sys_exit_group+0x16/0x16

Link: https://patch.msgid.link/20260924085002.3ff9ca1de60a.I5ff299b6f3196ad3c51c3032a90c7158c1bbccda@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `ca6b181232d7` to the checked-out **Linux
v7.3.6** tree. The author demonstrated a UML panic trace in which three
of five frames named the wrong function. One frame identified `abort()`
where the caller was `panic()`. The local tree has the same formatter,
and a focused test against its kallsyms code confirmed the boundary
error. The patch applies cleanly and changes one format specifier. [UML
trace printer](/home/sasha/linux-cve/arch/um/kernel/sysrq.c:17) ·
[Original patch and traces](https://lore.kernel.org/linux-um/20260924085
002.3ff9ca1de60a.I5ff299b6f3196ad3c51c3032a90c7158c1bbccda@changeid/)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `um`, action `use`. The stated intent is to
  print saved return addresses using the kernel’s backtrace symbol
  formatter.
- **1.2 Record:** The complete trailers are `Signed-off-by: Johannes
  Berg <johannes.berg@intel.com>` and the `Link:` to the [original submi
  ssion](https://patch.msgid.link/20260924085002.3ff9ca1de60a.I5ff299b6f
  3196ad3c51c3032a90c7158c1bbccda@changeid). There are no reporter,
  tester, reviewer, acknowledgment, `Fixes:`, or `Cc:` trailers.
- **1.3 Record:** A call at the end of a function can leave a return
  address equal to the start of the next symbol. The author showed three
  corrected names, `abort` → `panic`, `sys_exit_group` →
  `do_group_exit`, and `pid_child_should_wake` → `sys_exit_group`. The
  message gives no affected release.
- **1.4 Record:** This is an explicit diagnostic correctness fix despite
  the neutral subject verb. The before-and-after output demonstrates
  incorrect function identities.

## Phase 2 — Diff

- **2.1 Record:** One file, `arch/um/kernel/sysrq.c`, one insertion and
  one deletion, one hunk in `_print_addr()`.
- **2.2 Record:** `%pS` resolves the supplied address directly. `%pB`
  looks up `address - 1`, then kallsyms restores the displayed offset to
  the original return address. This explains why `panic+0x55/0x55` is
  correct at the boundary. [Formatter dispatch](/home/sasha/linux-
  cve/lib/vsprintf.c:985) · [Offset calculation](/home/sasha/linux-
  cve/kernel/kallsyms.c:471)
- **2.3 Record:** The bug is a symbol-lookup boundary error in the
  stack-printing path. The stack walker supplies the address, and the
  callback chooses how to label it.
- **2.4 Record:** The fix uses the documented formatter for backtraces.
  A limited risk applies to stack words marked `?`. If a guessed word is
  a direct function pointer at a symbol start, `%pB` can label it with
  the preceding symbol. The raw address and uncertainty marker remain
  available to the reader. [Format documentation](/home/sasha/linux-
  cve/Documentation/core-api/printk-formats.rst:108) · [UML stack
  scan](/home/sasha/linux-cve/arch/um/kernel/stacktrace.c:16)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the current `printk` line to
  `1ad87824f4cf1`, which added log-level handling. `d75f773c86a2b`
  introduced the literal `%pS` for v5.2. The underlying direct lookup is
  older. The initial Git snapshot, `1da177e4c3f41` at v2.6.12-rc2,
  already passed the unadjusted UML stack address through
  `print_symbol()` to `kallsyms_lookup()`. Its exact pre-Git origin is
  unverified.
- **3.2 Record:** There is no `Fixes:` target to follow. Ancestry checks
  confirmed both the `%pS` conversion and the later log-level change are
  in local `HEAD`.
- **3.3 Record:** Related file history includes `2975e4a282964`, which
  addressed KASAN reports during stack dumping, and `0f659ff362eac`,
  which corrected which task was dumped. The candidate is a standalone
  change to the output callback.
- **3.4 Record:** The local `MAINTAINERS` file lists Johannes Berg as a
  UML maintainer. His recent UML history includes linker-layout, stub-
  compilation, and memory-protection work. [UML maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:28498)
- **3.5 Record:** No prerequisite backport is needed. The callback,
  `%pB` dispatch, and `sprint_backtrace()` implementation all exist
  locally. [Backtrace helper](/home/sasha/linux-
  cve/kernel/kallsyms.c:568)

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  Its revision lookup found one v1 dated September 24, 2026. The
  retrieved thread contained one message, with no reviewer reply,
  objection, or stable nomination. [Archived
  thread](https://lore.kernel.org/linux-um/20260924085002.3ff9ca1de60a.I
  5ff299b6f3196ad3c51c3032a90c7158c1bbccda@changeid/t.mbox.gz)
- **4.2 Record:** `b4 dig -w` and the message headers identify Berg as
  sender, `linux-um@lists.infradead.org` as recipient, and Berg’s Intel
  address on Cc. No independent review was recorded in that thread.
- **4.3 Record:** The linked submission contains the author’s observed
  traces. A separate reporter and the number of affected installations
  are unverified.
- **4.4 Record:** The submission was a single unnumbered `[PATCH]`. The
  patch-ID match, revision lookup, and thread agree.
- **4.5 Record:** Broader lore and stable-list searches returned HTTP
  403. A web search found no indexed match. Discussion outside the
  retrieved thread is **unverified** and carries no weight in the
  decision.

## Phase 5 — Code semantics

- **5.1 Record:** `_print_addr()` is the sole modified function.
- **5.2 Record:** It is registered as `stackops.address`. UML
  `show_stack()` passes those operations to `dump_trace()`, which calls
  `ops->address()` for candidate kernel-text addresses. The management-
  console stack command can reach this path in UML interrupt context.
  [Callback registration](/home/sasha/linux-
  cve/arch/um/kernel/sysrq.c:25) · [Callback
  invocation](/home/sasha/linux-cve/arch/um/kernel/stacktrace.c:38) ·
  [Console dispatch](/home/sasha/linux-
  cve/arch/um/drivers/mconsole_kern.c:78)
- **5.3 Record:** `_print_addr()` calls `printk()`. With
  `CONFIG_KALLSYMS`, the changed conversion selects `sprint_backtrace()`
  in place of `sprint_symbol()`. Without kallsyms, both conversions use
  the same hexadecimal-address fallback. [Formatter
  dispatch](/home/sasha/linux-cve/lib/vsprintf.c:985)
- **5.4 Record:** A verified panic path is `vpanic()` → `dump_stack()` →
  `dump_stack_lvl()` → `__dump_stack()` → `show_stack()` →
  `dump_trace()` → `_print_addr()`, when the panic stack-dump condition
  is met. A host user with access to the UML management socket can also
  request a task stack through `mconsole_stack()`. [Panic
  path](/home/sasha/linux-cve/kernel/panic.c:659) · [Generic stack
  dump](/home/sasha/linux-cve/lib/dump_stack.c:91) · [Management-console
  command](/home/sasha/linux-cve/arch/um/drivers/mconsole_kern.c:662)
- **5.5 Record:** Local x86 code uses `%pBb` for backtrace entries and
  `%pS` for the register instruction pointer. UML’s separate
  `save_addr()` callback stores reliable raw addresses and bypasses the
  printer. [x86 stack printer](/home/sasha/linux-
  cve/arch/x86/kernel/dumpstack.c:70) · [UML address
  capture](/home/sasha/linux-cve/arch/um/kernel/stacktrace.c:44)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, and the
  Makefile confirmed 7.3.6. The affected `%pS` is present at [sysrq.c
  line 21](/home/sasha/linux-cve/arch/um/kernel/sysrq.c:21).
- **6.2 Record:** Local `HEAD` and the candidate’s parent have the
  identical target-file blob,
  `13ee5666668dd450ed377289a3c222b566467c16`. `git apply --check
  --verbose` succeeded without adjustment.
- **6.3 Record:** The file history and current implementation show no
  equivalent local correction. The callback still passes the unadjusted
  address to `%pS`.

## Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, architecture-specific UML diagnostics.
  The patch changes only UML’s caller of the shared formatter.
- **7.2 Record:** UML is maintained and active. The last 20 local
  `arch/um` history entries include November 2026 scheduler-yield and
  host-compatibility fixes. The trace printer itself has a much longer
  history.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is people reading symbolic
  stack dumps from UML kernels with `CONFIG_KALLSYMS`.
- **8.2 Record:** A printed saved return address must coincide with the
  next symbol’s start. The result follows deterministically from the
  address layout. The author observed three instances in one trace.
  Population-wide frequency and an unprivileged guest trigger are
  unverified.
- **8.3 Record:** **MEDIUM diagnostic severity.** The demonstrated
  failure supplies false caller identities during panic diagnosis. The
  panic itself occurs independently of this output bug.
- **8.4 Record:** The benefit is accurate attribution of boundary frames
  in UML failure reports. Regression risk is **very low** given the
  single formatter change, the existing x86 precedent, and the retained
  raw addresses. The main qualification is the interpretation of `?`
  entries described in Phase 2.

## Phase 9 — Stable decision

- **9.1 Record:** The case for inclusion is the demonstrated false call
  chain, the matching local code, the established formatter, and the
  clean application. The limiting factors are the UML-only scope, the
  diagnostic-only impact, and the ambiguity of guessed stack entries. I
  verified the formatter with a synthetic symbol table. I did not boot a
  patched UML kernel or independently reproduce Berg’s exact panic.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Author’s before-and-after trace,
documented formatter semantics, and four focused local test cases |
| Fixes a real user-visible bug | PASS | Three incorrect caller names in
the submitted trace |
| Important issue | PASS | In my assessment, falsely identifying several
callers in a panic report materially impairs its diagnostic purpose |
| Small and contained | PASS | One format character in one UML callback
|
| No new feature or API | PASS | Uses existing `%pB` support |
| Applies to this tree | PASS | Identical preimage and successful `git
apply --check` |

- **9.3 Record:** No device-ID, quirk, device-tree, build, or
  documentation exception applies.
- **9.4 Record:** Accurate caller attribution warrants this backport on
  its own technical merits.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the workspace and Git root, checked project-memory
indexes, and located the candidate with a single-file subject search.
`git log --format=fuller` verified the author, message, example, and
trailers. Initial sandbox commands failed because `/tmp` had exhausted
its inodes. The read-only checks succeeded on retry outside the sandbox.
|
| 2 | `git show --numstat` and the function-context diff verified the
one-line replacement. Read `symbol_string()`, `get_symbol_pos()`,
`__sprint_symbol()`, both formatter helpers, and the local printk format
documentation. |
| 3 | Ran line-limited blame, inspected the historical diffs and initial
Git snapshot, checked release ancestry, and searched file- and author-
scoped history. Read the UML maintainer entry. |
| 4 | Ran `b4 dig -c ca6b181232d7`, then `-a` and `-w`. Fetched and
parsed the compressed thread to verify its count, headers, and body.
Direct web retrieval and broader archive queries failed, as recorded
above. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace callback registration, panic and management-console
callers, the separate address-saving path, and x86’s stack and register
formatters. |
| 6 | Checked the tag and Makefile, compared `HEAD`, the working file,
and the candidate parent, ran the clean-apply check, and searched the
target file’s history for related fixes. |
| 7 | Read the last 20 local `arch/um` history entries and the UML
`MAINTAINERS` and Kconfig entries. |
| 8 | Compiled the checkout’s symbol-position and formatting functions
against a synthetic symbol table. After correcting a test-stub
signature, all four cases passed. At the boundary, direct lookup
selected `next` and backtrace lookup produced `caller+0x55/0x55`. Two
interior addresses and an unmapped address gave matching results across
both formatters. |
| 9 | Compared the verified impact, scope, test evidence, and
applicability with the checked-out stable rules. The recommendation does
not depend on unverified mailing-list history or trigger frequency. |

**YES**

 arch/um/kernel/sysrq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/um/kernel/sysrq.c b/arch/um/kernel/sysrq.c
index 13ee5666668dd..5a2c28e092949 100644
--- a/arch/um/kernel/sysrq.c
+++ b/arch/um/kernel/sysrq.c
@@ -18,7 +18,7 @@ static void _print_addr(void *data, unsigned long address, int reliable)
 {
 	const char *loglvl = data;
 
-	printk("%s [<%08lx>] %s%pS\n", loglvl, address, reliable ? "" : "? ",
+	printk("%s [<%08lx>] %s%pB\n", loglvl, address, reliable ? "" : "? ",
 		(void *)address);
 }
 
-- 
2.53.0

