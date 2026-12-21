Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874444;
	b=VZZXR3Ee3sZDMFf+IgwIiF74sW00Q0rcVwUQ89bYKK3ZbE9VMD/v37BnxiGNZ0JWD/SO
	 imOCVSFeVlc+D+0AMbjRU+7mWw8FpRimqnvD7Smg7TqXVt83BImncU1UaT30X02zAz/aU
	 xlck5ll2vi3cGr3VT+gXlzmpU2oWiBpASS6m0FYIMZ4rdIhdgwMxn/WQ5SaikhsC477ob
	 JwZS86wRmymSA7rF/4HkJFj2Fn5AbgfB0slSST6rGbbUbUhC3G+IUwmTUy3zPdCm6Jhi9
	 Bdqc0N0S7/RF8zFKehIasxBCkpXYjrbYSqMKfP518N9lzjXH10yhcng7KtgkB4Fp5Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ru6LalIzj2fmr37c0ioZOYggYmiJMIMgtoqLp9bLE/o=;
	b=V1wJ8k9eP4HD/nJGnglBKV9Lzh3EqbI9ZIeBxUYxzOQrPIK81O/OYyxSlSZ2+uC8nCo+
	 +KtUhBTE88TATOVbsd9b/Qx56wOinWxc/vq3p00E/mBu1Rc8zDlgPM7eFAtNCEng/9n1c
	 xrUqUSt4LxAMr33QgI+iduml1BWGYaXpOVJxmjt72cWRaInmGP2MpSrnHQinpSB159Xyb
	 y/kaPnUVeTLMFdOCdfb9RaVuJAmtFaHbluUtGspHOaaWbiTG9e4LEAA65La4z3gLqC722
	 wDlZ3Cx4x14VlXw+nz7Aywbzjn93QDYSj+nj+27ug4jLSwY9E3mRwB9sXtdk2zjf5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdpODW0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E4E606F14C;
	Mon, 21 Dec 2026 17:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdpODW0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BAD1F000DB;
	Mon, 21 Dec 2026 17:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874444;
	bh=ru6LalIzj2fmr37c0ioZOYggYmiJMIMgtoqLp9bLE/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EdpODW0Q3kJ2L9LZzV4d4yse2mOE/bC56iQjvnD5UA5quwLeqg19rxNqEinco2g4N
	 qKIINpbqAlWME5N79JlrzbiNh0l3yzSslnea0Fu58XA2uYTGCnie5LC/7aXvgEd2RI
	 XJum4P93xGLdAXNnw2OcRFwKXyX8W4AVkx41ctM6gbenxVNMwSytL72yRSfOt+W6Gu
	 rgn+M3Tey7ub366z4KpPIkWFoCPr0oxqB4OdEAcNYq1KmZSYb91Wufh2cIo2JPF6Pf
	 DGBDFuSzlMeLYsCm4eNvq1GGSJXcNVyU/lyAgEtWXKfQJzIzWelStSffj26mJjJJ9W
	 ITTo1x3eQWMmA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: account for the separator in add_arg() bounds checking
Date: Mon, 21 Dec 2026 11:59:41 -0500
Message-ID: <20261221171316.1184659-666-sashal@kernel.org>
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

[ Upstream commit 2f897199494f8532245e3066af07d8e0fd75efc4 ]

add_arg() checks whether command_line and arg fit in the fixed
COMMAND_LINE_SIZE buffer, but when command_line is non-empty it inserts
an additional space before appending arg. The current guard does not
account for that separator, so a non-empty command line can pass the
check and still overflow by one byte.

Count the separator when command_line already contains data.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Link: https://patch.msgid.link/20260330062921.40824-1-pengpeng@iscas.ac.cn
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2f897199494f` to the checked-out v7.3.6 tree.** Its UML boot
code still omits the separating space when deciding whether another
argument fits. That lets the terminating NUL fall one byte beyond the
4096-byte buffer. The upstream patch applies cleanly, and the corrected
helper passed all 46 focused tests.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | `um` is User-Mode Linux. The action is “account for” the
separator in `add_arg()`’s capacity check. |
| 1.2 | The complete trailers are `Signed-off-by: Pengpeng Hou
<pengpeng@iscas.ac.cn>`, `Link:
https://patch.msgid.link/20260330062921.40824-1-pengpeng@iscas.ac.cn`,
and `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. There are
no reporter, tester, reviewer, acknowledgment, `Fixes`, or stable
trailers. |
| 1.3 | The author describes a one-byte overflow when appending to a
non-empty command line. The guard counts the strings and terminating NUL
but omits the space the function inserts. The message gives no crash
trace, affected release, or observed downstream symptom. |
| 1.4 | This is an explicit bounds fix. Both the message and the changed
expression identify the missing byte. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, one function, one hunk. `arch/um/kernel/um_arch.c`
gains six lines and loses one, all in `add_arg()`. |
| 2.2 | Before the patch, the guard reserved one byte beyond the
combined string lengths for the NUL. Afterward, it reserves one
additional byte whenever `command_line[0]` is nonzero. An oversized
append takes the existing warning and `exit(1)` path before either
`strcat()`. |
| 2.3 | This is an off-by-one write. On a non-empty line, the space,
argument, and NUL must all fit. At the boundary the old guard accepts,
the NUL is the first byte outside the array. |
| 2.4 | The new condition matches the append logic exactly. It preserves
exact fits, including a first argument that needs no separator. In an
isolated test of the corrected function, all 28 valid appends produced
the expected string and all 18 oversized appends produced the expected
warning and exit status. |

The buffer size and the append logic are directly visible in the
checkout. [UML buffer size](/home/sasha/linux-
cve/arch/um/include/asm/setup.h:9) · [Local
`add_arg()`](/home/sasha/linux-cve/arch/um/kernel/um_arch.c:45)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the guard and space append to `1da177e4c3f41`, the
Linux 2.6.12-rc2 Git import. Reading that snapshot confirms both
operations were present together. This is the earliest verified version.
|
| 3.2 | There is no `Fixes:` target. An ancestry check independently
confirms the initial import is an ancestor of local `HEAD`. |
| 3.3 | Later commits changed the separator condition’s formatting
(`ba180fd43715`) and the warning function (`0936d4f3d5a3`). Neither
corrected the arithmetic. Recent file history includes SMP and x86
alternatives work. |
| 3.4 | The path-limited author search found only this candidate by
Pengpeng Hou through the candidate revision, and no earlier UML commit
by that author in local `HEAD`. Johannes Berg, the committer and second
signatory, is a listed UML maintainer. |
| 3.5 | The fix introduces a local `size_t` and uses the existing buffer
and limit. The candidate’s parent and local `HEAD` have identical blobs
for the entire file. No prerequisite or adaptation is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. It found one
revision, v1, dated March 30, 2026. The retrieved thread contained only
the submission, with no review objection, change request, or stable
nomination. [Original submission](https://patch.msgid.link/2026033006292
1.40824-1-pengpeng@iscas.ac.cn) |
| 4.2 | The recipients included all three listed UML maintainers,
Richard Weinberger, Anton Ivanov, and Johannes Berg, plus `linux-um` and
`linux-kernel`. Berg’s sign-off is recorded in Git. [UML maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:28498) |
| 4.3 | The commit link leads to the patch itself. The retrieved record
contains the author’s bounds analysis and supplies no independent
incident report, crash, or affected-user count. |
| 4.4 | This was patch 4/4. Patches 1–3 addressed tracing probes, SPARC
LED proc writes, and PowerPC pSeries bus attributes, respectively. None
supplies code used by the UML change. [Same-day
submissions](https://lists.openwall.net/linux-kernel/2026/03/30/) |
| 4.5 | Stable-list searches by subject and by the underlying bounds
terms found no matching discussion. A control query returned the v7.3.6
announcement from the same archive. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | `add_arg()` is the only modified function. It is private to this
file and marked `__init`. |
| 5.2 | `linux_main()` is its only direct caller. Its three call sites
append a retained launch argument, the default root argument, or the
default console argument. |
| 5.3 | `add_arg()` measures with `strlen()`, rejects excessive lengths
through `os_warn()` and `exit(1)`, and assembles the string with
`strcat()`. |
| 5.4 | The UML host executable’s `main()` passes `argc` and `argv` to
`linux_main()`. That function calls `uml_checksetup()` before forwarding
retained arguments to `add_arg()`. The path is reachable during ordinary
UML startup, before guest userspace runs. |
| 5.5 | A scoped search found both `strcat(command_line, …)` calls
together in this helper. The later `setup_arch()` copy into
`boot_command_line` uses bounded `strscpy()`. |

[Host entry point](/home/sasha/linux-cve/arch/um/os-Linux/main.c:153) ·
[Three append sites](/home/sasha/linux-cve/arch/um/kernel/um_arch.c:315)
· [Later bounded copy](/home/sasha/linux-
cve/arch/um/kernel/um_arch.c:416)

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138`. The
checked-out source contains the faulty guard. |
| 6.2 | `git apply --check --verbose` accepted the upstream diff
directly. The matching preimage blob is `e4ee693961e4e`. |
| 6.3 | The local source still performs the unchecked separator append,
and the scoped history search found no equivalent local correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL by reach.** This code implements architecture-
specific UML startup. |
| 7.2 | `arch/um` is actively maintained. Its latest 20 local history
entries included time-travel scheduling, host compatibility, networking,
and architecture integration changes. The age of this particular guard
is established independently by blame. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users launching a UML kernel. The
local UML guide confirms an unprivileged host user can run it. [UML user
guide](/home/sasha/linux-
cve/Documentation/virt/uml/user_mode_linux_howto_v2.rst:35) |
| 8.2 | The trigger is deterministic and confined to a non-empty command
line at the capacity boundary. Either a retained launcher argument or an
automatically appended default can reach the helper. Field frequency is
unknown. |
| 8.3 | **HIGH for memory safety, with narrow exposure.** The
demonstrated defect is a bounds check that permits a one-byte out-of-
bounds NUL write in UML initialization. A resulting crash or privilege
escalation is unverified. |
| 8.4 | **Benefit outweighs very low regression risk.** The fix prevents
an invalid write while preserving valid command lines, the existing
error handling, and the interface. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** a reachable memory-safety defect in local `HEAD`, an
exact arithmetic correction, passing boundary tests, and a clean apply.
**Limitations:** the affected path is UML boot, exposure is confined to
one boundary, and no independent field incident or full UML boot test
was verified. |
| 9.2 | **1. Correct and tested — PASS** (source inspection and 46
helper tests). **2. Real user-reachable bug — PASS** (host launch path).
**3. Important issue — PASS** (out-of-bounds write). **4. Small and
contained — PASS** (one function, +6/−1). **5. No new feature or API —
PASS** (private guard only). **6. Applies to this tree — PASS**
(identical preimage and clean apply check). [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 | No exception category is needed. The ordinary bug-fix criteria
apply. |
| 9.4 | The technical evidence supports taking the upstream change
unchanged for this checkout. |

### Verification

- **Phase 1.** Read the full Git message and trailers, and matched the
  supplied subject and description to `2f897199494f`.
- **Phase 2.** Inspected the patch and `--numstat`. Compiled the
  corrected helper against the checkout’s UML buffer size and checked
  accepted strings, separators, diagnostics, and exit status. All 46
  cases passed.
- **Phase 3.** Ran line-limited blame, inspected the initial import and
  subsequent edits, checked ancestry, and searched author, subject, and
  recent history with path limits.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the retrieved
  mailbox and cross-checked the four submissions in the LKML archive.
  Direct web and feed requests failed, but b4’s archive client returned
  the patch and completed the stable searches. Control queries verified
  the search service was responding.
- **Phase 5.** Semcode was unavailable. Used `git grep` and source
  inspection to verify the caller, all three call sites, the callees,
  the buffer definition, and the later copy.
- **Phase 6.** Verified the release from both Git and the Makefile,
  compared the local and upstream-parent blobs, checked ancestry, and
  ran `git apply --check`. The reviewed source matched `HEAD`.
- **Phase 7.** Checked the UML `MAINTAINERS` entry and the latest 20
  path-limited subsystem commits.
- **Phase 8.** Checked unprivileged launch support against the UML guide
  and assessed the write boundary from the actual buffer declaration and
  append operations.
- **Phase 9.** Compared the verified scope, behavior, tests, and
  applicability with the local stable rules. Testing was limited to the
  corrected helper. The pre-Git introduction date and real-world failure
  frequency remain unverified.

**YES**

 arch/um/kernel/um_arch.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/um/kernel/um_arch.c b/arch/um/kernel/um_arch.c
index e4ee693961e4e..13e84e605630b 100644
--- a/arch/um/kernel/um_arch.c
+++ b/arch/um/kernel/um_arch.c
@@ -44,7 +44,12 @@ static char __initdata command_line[COMMAND_LINE_SIZE] = { 0 };
 
 static void __init add_arg(char *arg)
 {
-	if (strlen(command_line) + strlen(arg) + 1 > COMMAND_LINE_SIZE) {
+	size_t len = strlen(command_line) + strlen(arg) + 1;
+
+	if (command_line[0])
+		len++;
+
+	if (len > COMMAND_LINE_SIZE) {
 		os_warn("add_arg: Too many command line arguments!\n");
 		exit(1);
 	}
-- 
2.53.0

