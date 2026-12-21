Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874187;
	b=MDnZdQSqqQvoXoMGF+ADpcOcEtpRqHTIyGA6eDHYhJWx6KQs2HM0hGCxDjR62HwjnMBo
	 WqmWn/LzdnbDR+dVJrg0d737GgI/0EZ1B3VkY5Du0asD2a6EgBJHIfw43l/qbOrOnaAvA
	 Y1kz4JrZxF88rAjem4JfBuMHYf3B1WrIoQV+0YxtZ6z8VarDQQbX/tFNAchwlhIH2p780
	 9d5Mmf0QtTE2JpAqku98v2gYfff+G383+OoyCy88qonE0a2RctYFAdOUAxr2uGCnLVxvy
	 ywL9cS7saYSAaCEBOdrT3FDn39urFAQNltLPY+PSyfvsfB4Lk8hKEYNetIeFPgx5HOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=0EdzAXQz5MWRSoIjvTOq4tbS8qRMSnk3jKl0IBSWUSY=;
	b=qu7NlkCecrDYblmmxxXbL7QHcTs8YFTe+6o53HVOtnZpMqsECh1njHQS24u4pTtpr9Hq
	 3/QB9IXbHyNKy9jaRsMmece3ZNDFZvmlDriftW82p92gYxsLzPM11mf12mVE/YFYKDvw9
	 Mx9tlsEvz2IJFyUiJjwsoq4i0HqyYlEdw5PG9AlUIPtY+TIR1KgCIjkUnMKGSTZZuJ5OR
	 X1Yil2Ioz/kt8tfcMn8AA9Xeb/7UBXTjGddum4diwwLyAd1bNnBAS7NnsbX+q63GauGUj
	 Sfdviaqniel9RU43XQ6NDJA+EaHMx7ucXgVyqgGP94btzwDG0wuuZUaBQWtK0JmhTIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9R47jef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB50B60F275A;
	Mon, 21 Dec 2026 17:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9R47jef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48FC1F000DC;
	Mon, 21 Dec 2026 17:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874187;
	bh=0EdzAXQz5MWRSoIjvTOq4tbS8qRMSnk3jKl0IBSWUSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9R47jef8ogSa5zgwHvtgap19FCy24DTGYNy1L/hz5B2+jq4fZfvfkvLrgEZei9Ez
	 gPCsUXmO/qAqk1c4q0BzCEiTji1+7AJgwksVLjxf+cx9oHxzLqi5mxRFkpAdfkMwvu
	 EbVry7hetQeZVLEUkAIuBAuyMpjlMdaBQzRWr+880+DT8M73J3DxZ9O6Y9+udtqcBu
	 XOq5NI4XX3HWKYWg/wPtVHGi7QUM6VkQ9Uke93QNPclUg3I55pNLfYxftKCgiJf+Nf
	 iq439ftsuTorE8pS+3UcOOZdHhJHRUizW4lpSsTi0iKF/euiW6lIOfZcsjyl373JR2
	 k5LKcdIZlQDcw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	David Gow <david@davidgow.net>,
	Michal Simek <michal.simek@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	monstr@monstr.eu,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] microblaze: reset: Call POWER_OFF handlers
Date: Mon, 21 Dec 2026 11:57:21 -0500
Message-ID: <20261221171316.1184659-526-sashal@kernel.org>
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

From: Thomas Weißschuh <linux@weissschuh.net>

[ Upstream commit 4ebcbacb0b0adf827cd9475f36f866deda39cbfd ]

System power off might be implemented through sys_off handlers.

Currently these are not respected on microblaze.

On power_off call into the generic power off function which will execute
all regustered handlers.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Acked-by: David Gow <david@davidgow.net>
Link: https://patch.msgid.link/20260914-kunit-microblaze-v2-3-7d5756e858f8@weissschuh.net
Signed-off-by: Michal Simek <michal.simek@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4ebcbacb0b0a` to the checked-out v7.3.6 tree.** On
MicroBlaze, the reboot syscall recognizes a registered power-off handler
and proceeds with shutdown. The architecture then prints `Machine power
off...` and spins forever without calling that handler. The candidate
adds the missing call to the existing dispatcher. It applies cleanly and
has value independently of the KUnit series that submitted it.
[MicroBlaze power-off hook](/home/sasha/linux-
cve/arch/microblaze/kernel/reset.c:28) · [Generic power-off
path](/home/sasha/linux-cve/kernel/reboot.c:703)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `microblaze: reset`. Action verb `Call`. The
  stated intent is to execute registered `POWER_OFF` handlers during
  machine power-off.
- **1.2 Record:** The complete trailers are `Signed-off-by: Thomas
  Weißschuh <linux@weissschuh.net>`, `Acked-by: David Gow
  <david@davidgow.net>`, `Link: https://patch.msgid.link/20260914-kunit-
  microblaze-v2-3-7d5756e858f8@weissschuh.net`, and `Signed-off-by:
  Michal Simek <michal.simek@amd.com>`. The commit carries no reporter
  or test trailer. [Original
  submission](https://lore.kernel.org/all/20260914-kunit-
  microblaze-v2-3-7d5756e858f8@weissschuh.net/)
- **1.3 Record:** The author says a sys-off handler can implement system
  power-off, but MicroBlaze skips it. The message gives no affected
  version, named board, crash trace, or reproducer. The local source
  establishes the visible symptom: the machine reaches its final
  shutdown notice and stays powered when the skipped handler was
  responsible for removing power.
- **1.4 Record:** This is a correctness fix despite the neutral subject.
  The local kernel uses handler registration to decide whether power-off
  is possible, then its architecture hook discards that decision.
  [Capability check](/home/sasha/linux-cve/kernel/reboot.c:703)

### Phase 2 — Diff

- **2.1 Record:** One file, `arch/microblaze/kernel/reset.c`, one
  insertion, zero deletions. The only modified function is
  `machine_power_off()`.
- **2.2 Record:** The single hunk changes the normal terminal shutdown
  path from *print, spin* to *print, call `do_kernel_power_off()`, spin
  if it returns*. Printing first matters because a successful handler
  can cut power before the next instruction.
- **2.3 Record:** The bug is a missing function call. The dispatcher
  walks the final atomic power-off notifier chain. Its documented
  semantics allow a handler to stop the chain. Preparation callbacks run
  separately and already execute before the architecture hook.
  [Dispatcher](/home/sasha/linux-cve/kernel/reboot.c:676) · [Shutdown
  sequence](/home/sasha/linux-cve/kernel/reboot.c:715)
- **2.4 Record:** The helper is documented for exactly this point in
  shutdown. The edit preserves the existing fallback when a handler
  returns. Regression exposure is limited to final power-off on
  MicroBlaze, where registered callbacks will now execute.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the spin in `reset.c` to
  `42a2478b789c`, first released in v2.6.33. Following it back into
  `setup.c` found the same implementation in `ec9f91018408`, first
  released in v2.6.30. The specific omission of sys-off dispatch dates
  to the availability of that API and helper in v5.19.
- **3.2 Record:** There is no `Fixes:` target to follow. Independently,
  `232edc2f72f5b` introduced the sys-off API and `2b6aa7332f80`
  introduced `do_kernel_power_off()`. Both are ancestors of this
  checkout.
- **3.3 Record:** The local file history includes `7cca9b8b7c5b`, which
  converted **restart** to the generic handler, and `0e9a2a228a1a`,
  which adjusted includes. The power-off loop survived both. The
  candidate was submitted as patch 3/5.
- **3.4 Record:** Thomas Weißschuh also authored the series’ MicroBlaze
  `get_user()` and endian build fixes. `MAINTAINERS` names Michal Simek
  for MicroBlaze and David Gow as a KUnit maintainer. [MicroBlaze
  entry](/home/sasha/linux-cve/MAINTAINERS:17657) · [KUnit
  entry](/home/sasha/linux-cve/MAINTAINERS:14249)
- **3.5 Record:** The only required helper, its declaration, and the
  existing include are present locally. The adjacent uaccess and build
  patches touch different files. Patch 4 supplies an additional handler
  that uses this dispatch. Patch 3 can invoke existing handlers on its
  own.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched by exact patch ID. It found v1 patch
  2/4 and v2 patch 3/5, with v2 the latest revision found. Simek asked
  that the notice precede dispatch so it remains visible. Weißschuh
  agreed and made that change in v2. Gow acknowledged the patch. I found
  no outstanding objection or stable nomination in either thread.
  [Maintainer review](https://lore.kernel.org/all/0b5cbed3-ce1e-4f8c-
  9a24-422eb8a55806@monstr.eu/) · [Gow’s acknowledgment](https://lore.ke
  rnel.org/all/37db7181-3f2d-47ac-985b-da6b1828efa4@davidgow.net/)
- **4.2 Record:** `b4 dig -w` identified Simek, Brendan Higgins, Gow,
  Rae Moar, and the `linux-kernel`, `linux-kselftest`, and `kunit-dev`
  lists among the recipients. Simek’s ordering review and Gow’s
  acknowledgment are documented in their replies.
- **4.3 Record:** The commit link leads to the submission. The archive
  search found the patch discussion and companion handler, with no
  independent physical-board incident or affected-user count.
- **4.4 Record:** The series enabled KUnit on MicroBlaze. Its fourth
  patch provides an optional QEMU-specific power-off mechanism, and its
  fifth adds KUnit configurations. Gow reported that the companion
  handler worked in his test. That provides series-level execution
  evidence; the candidate itself carries an `Acked-by`. [Series cover
  letter](https://lore.kernel.org/all/20260914-kunit-
  microblaze-v2-0-7d5756e858f8@weissschuh.net/) · [Companion handler tes
  t](https://lore.kernel.org/all/c9989a6b-5b49-40d4-b11e-
  51a278757eb0@davidgow.net/)
- **4.5 Record:** Two searches of the stable archive, one for the patch
  subject and one for MicroBlaze plus `do_kernel_power_off` or
  `sys_off`, returned no matches.

### Phase 5 — Code semantics

- **5.1 Record:** `machine_power_off()` is the sole modified function.
- **5.2 Record:** The relevant direct caller on MicroBlaze is
  `kernel_power_off()`. It reaches the hook after shutdown preparation,
  migration to the reboot CPU, and `syscore_shutdown()`. [Direct
  caller](/home/sasha/linux-cve/kernel/reboot.c:715)
- **5.3 Record:** The added callee dispatches `power_off_handler_list`
  and also accommodates a legacy `pm_power_off` callback. A concrete
  local provider is `gpio-poweroff`: its probe registers a
  `SYS_OFF_MODE_POWER_OFF` callback that drives the board’s power-
  control GPIO. [Dispatcher](/home/sasha/linux-cve/kernel/reboot.c:676)
  · [GPIO registration](/home/sasha/linux-cve/drivers/power/reset/gpio-
  poweroff.c:94)
- **5.4 Record:** The userspace path is
  `reboot(LINUX_REBOOT_CMD_POWER_OFF)` → `kernel_power_off()` →
  `machine_power_off()`. Host shutdown requires `CAP_SYS_BOOT` and the
  initial PID namespace. When there is no handler, the syscall converts
  the request to halt before reaching this hook. Built-in KUnit can also
  call `kernel_power_off()` directly. [Reboot
  syscall](/home/sasha/linux-cve/kernel/reboot.c:738) · [PID namespace
  handling](/home/sasha/linux-cve/kernel/pid_namespace.c:320) · [KUnit
  shutdown](/home/sasha/linux-cve/lib/kunit/executor.c:360)
- **5.5 Record:** MicroBlaze already calls `do_kernel_restart()` from
  its restart hook. OpenRISC provides a close power-off analogue: it
  prints its notice, invokes `do_kernel_power_off()`, and then uses its
  architecture fallback. [OpenRISC implementation](/home/sasha/linux-
  cve/arch/openrisc/kernel/process.c:90)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The local hook contains the unconditional spin, and
  the generic power-off dispatcher is present.
- **6.2 Record:** The local `reset.c` and the candidate parent have the
  identical blob `2f66c7963084d`. `git apply --check --verbose`
  succeeded using the actual commit diff. No backport adjustment is
  needed.
- **6.3 Record:** Source inspection and path-limited history found no
  equivalent dispatch in this checkout. The generic preparation call
  does not execute the final power-off chain.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by affected population: architecture-
  specific MicroBlaze code. The operation it controls is the final step
  of machine power-off.
- **7.2 Record:** The latest 20 local MicroBlaze history entries include
  signal handling, uaccess, clock, and build fixes. The specific
  `reset.c` file has seen little churn; its latest local change was the
  2023 include adjustment.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is MicroBlaze systems with a
  registered power-off mechanism. The local GPIO power-off driver is
  selectable on this architecture. The supplied `mmu_defconfig` and
  `system.dts` configure GPIO **restart**; they do not establish a
  default board using GPIO power-off. [Driver
  configuration](/home/sasha/linux-cve/drivers/power/reset/Kconfig:98) ·
  [Default configuration](/home/sasha/linux-
  cve/arch/microblaze/configs/mmu_defconfig:62) · [Board
  description](/home/sasha/linux-
  cve/arch/microblaze/boot/dts/system.dts:284)
- **8.2 Record:** The omission is deterministic on each power-off that
  reaches the hook with a handler. A direct unprivileged host reboot
  syscall is rejected. The number of deployed systems meeting the
  hardware condition is unverified.
- **8.3 Record:** **HIGH** for an affected system. The kernel has
  already shut devices down and then spins indefinitely, leaving the
  requested power-off incomplete. The evidence establishes a shutdown
  failure without requiring any assumption about data loss or security
  impact.
- **8.4 Record:** **High benefit on affected systems, low regression
  risk.** One call gives the configured provider its opportunity to
  remove power. A host-side control-flow test confirmed notice-before-
  dispatch and the fallback when a dispatcher returns. Physical power
  removal on v7.3.6 was not tested locally.

### Phase 9 — Synthesis

- **9.1 Record:** In favor are a deterministic shutdown failure, an
  existing provider and dispatcher, maintainer review, independent
  series-level testing, and an exact source match. The limitations are
  the narrow hardware population and the absence of a physical-board
  report or local hardware run. The decision rests on the verified
  registration and shutdown paths.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Correct and tested | PASS | Documented final-stage helper, upstream
companion-handler test, and local control-flow test of the final
ordering |
| Fixes a real user-visible bug | PASS | The kernel accepts a handler-
backed power-off request and skips the handler |
| Important issue | PASS | The machine remains powered and spins after
shutdown |
| Small and contained | PASS | One insertion in one architecture
function |
| No new feature or API | PASS | Uses the existing sys-off registration
and dispatch contract |
| Applies to this tree | PASS | Identical parent blob and successful
`git apply --check` |

- **9.3 Record:** No exception category is needed. This is an ordinary
  shutdown correctness fix.
- **9.4 Record:** Include the one-line candidate independently in
  v7.3.6. Its benefit applies to handlers that this tree can already
  register.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `4ebcbacb0b0a` with a path-limited subject search and read
its full Git message. Subject, body, author, and all four trailers match
the submission. |
| 2 | Inspected `git show`, `--numstat`, and the changed-file list.
Confirmed one hunk, one insertion, and its position between the notice
and spin. |
| 3 | Used line-limited blame, path-limited file and author logs,
historical file reads, and release-tag ancestry checks. Confirmed the
original loop, its move, the API and helper introductions, and the
adjacent commits’ scope. Checked maintainer roles against `MAINTAINERS`.
|
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, retrieved the v1 mailbox,
and read the review replies and v2 series. Direct web opens failed; `b4`
retrieved the threads and the lore archive search endpoint returned the
bug-report and stable-list search results. |
| 5 | Used `git grep` and source reads in place of unavailable semcode
tools. Checked the MicroBlaze syscall table, capability and PID-
namespace gates, registration and notifier dispatch, GPIO callback,
KUnit caller, and sibling architecture implementations. |
| 6 | Checked the Makefile version, `git describe`, HEAD, source-blob
hashes, file history, and `git apply --check`. Confirmed v7.3.6 contains
the omission and accepts the upstream diff verbatim. |
| 7 | Read the latest 20 path-limited MicroBlaze history entries and
dated history for `reset.c`, establishing current subsystem activity and
low churn in the affected file. |
| 8 | Checked architecture and driver Kconfig, default config, and board
DT. Compiled the original and candidate `reset.c` on the host with a
stub dispatcher. The original printed and spun; the candidate printed
before dispatch; when the stub returned, the candidate spun. All three
checks passed and all processes were reaped. A MicroBlaze kernel build,
physical-board shutdown, and deployment count remain unverified. |
| 9 | Read the checkout’s stable rules and evaluated the six requested
criteria against the code, history, review, test, and applicability
results above. |

**YES**

 arch/microblaze/kernel/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/microblaze/kernel/reset.c b/arch/microblaze/kernel/reset.c
index 2f66c7963084d..774bc1f79119f 100644
--- a/arch/microblaze/kernel/reset.c
+++ b/arch/microblaze/kernel/reset.c
@@ -28,6 +28,7 @@ void machine_halt(void)
 void machine_power_off(void)
 {
 	pr_notice("Machine power off...\n");
+	do_kernel_power_off();
 	while (1)
 		;
 }
-- 
2.53.0

