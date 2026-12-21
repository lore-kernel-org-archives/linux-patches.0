Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873732;
	b=1ur0i9ZHyVOXX/0WsVtVrnv0t+Eo+U/X9S3q6okRhlXDZ1r7/69Y/Q95ya8SgxEC20sX
	 gGPaoMo3j2ohy8YK7KrcRLG+Y3C+kR4IINBV264x/euOPxAkeCkR1bxi5wWEUU5meCfWS
	 M2D8h7D+BizYASDW20YLlaY57ayQ+yW3kpCv84JUKTH5kz5B4q7ywpIjRKFXgJ7eDDZky
	 c322V4vGA6n7OGFSlGTMrvBhuwpluhOUKeHke8IsCrlsQWumtxXy8jY6VLtknoUhYeR6O
	 1Fpy/cFQS1E3gxGl0i+1z6Au6g/AzLpBLek9aFYjH+VHdjsTVkW26hkT1zDpHlpT5aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873732;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ui8nRM7YfKF6LqW874zgm4UY5SPhQlXIVK7GBfS8hZE=;
	b=mxrfhi0Ey9pa5A0NzX5bt9BBulzuPgrK2UeJ595QFo0OzXgSGrdJ+1bI7pKnM9f3sJIu
	 x1Qh7G9PvEN0b+FjRGdLcJUwCCuOpTIaBi9OdYCu9Thb4vfoe74WEJRvIyHb9eGhatA66
	 V0KjsuAV6kUJbKo/VaC9nDnFT3uyUHr4Yt9zXX9Ax8uo5UChwgTzxkkQvGmvdJshSzHb/
	 CsUk6RNiu+N+LRTxPUCwKFA51FU+IogUzyHz18OTsXVkIkHqDHPRGGyrThWATtxJYN7mD
	 e26ps4xydHjgtxpx0TK1VoTLIOQ8gBU1DjLAMqnqlFo4eMetddb4bz4uGUCIdmr895Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPTR7YId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962E9606F9C1;
	Mon, 21 Dec 2026 17:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPTR7YId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1201F00AC4;
	Mon, 21 Dec 2026 17:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873732;
	bh=Ui8nRM7YfKF6LqW874zgm4UY5SPhQlXIVK7GBfS8hZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DPTR7YId09KeVZG7YKI9bpi3M4NqiMkpCBViYfPQ+okWx3P+zHWabmsdNN24NUEnI
	 Wqna1d5FBopxF8QnrBNHK9jpI2VJu/d8nBjSJmhIKv7+wsELpDUqbqFXYMqePb/Kqo
	 Ez0EYgwIz1Mwx8MCR5mmmiEoB1rkasoylxMTd7E8Uk3oKnfIJc0x6sKXFU+jSN1GYq
	 XgwvYDiY+3bIvMHySZdOZc8Ut93yysguvvdhtCqDBbHDAB3My/ojbTjjwDTiUseuRI
	 tOoh4a6BBnHIu1Luc191wKcdtTA59wBrVK/2Lp8/WcGmQJRTo95leWZ1V4VpWYtZmg
	 rU2wbb3TWjPIQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Disha Goel <disgoel@linux.ibm.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/filesystems/openat2: fix O_LARGEFILE definitions for non-arm64 architectures
Date: Mon, 21 Dec 2026 11:53:27 -0500
Message-ID: <20261221171316.1184659-292-sashal@kernel.org>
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

From: Disha Goel <disgoel@linux.ibm.com>

[ Upstream commit caddcdb829b212595114ce21d2bc48edcb90a260 ]

The openat2_test.c code previously hardcoded O_LARGEFILE to 0x8000 on
all architectures other than arm64 (aarch64).

However, on several architectures this value is different. For example,
on PowerPC (including ppc64le), O_LARGEFILE is defined as 0x10000,
whereas 0x8000 is actually O_NOFOLLOW.

This mismatch caused the flag_validation test case to pass
O_PATH | O_NOFOLLOW instead of O_PATH | O_LARGEFILE. Since
O_PATH | O_NOFOLLOW is a valid and compatible flag combination, the
kernel successfully opened the file instead of failing with -EINVAL,
causing a false test failure on PowerPC.

Fix this by introducing proper architecture-specific definitions for
O_LARGEFILE matching their respective UAPI asm/fcntl.h values.

Signed-off-by: Disha Goel <disgoel@linux.ibm.com>
Link: https://patch.msgid.link/20260917095707.16986-1-disgoel@linux.ibm.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `caddcdb829b2` to the checked-out v7.3.6 tree.** I ran the
original and patched `openat2.flag_validation` binaries as UID 65534 in
the same ppc64le guest running Debian’s 7.3.6 kernel. The original
expected `-EINVAL` (`-22`) and received file descriptor `3`, failing the
test. The patched binary passed with no skips. The change applies
cleanly and touches only the selftest.

The patch has a coverage gap worth recording. PA-RISC GCC defines
`__hppa__`, so it misses the new `__parisc__` branch. ARM32 and m68k
also retain an incorrect fallback. All three mismatches predate the
candidate.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests/filesystems/openat2`. Action
  `fix`. The stated intent is to supply the kernel ABI value of
  `O_LARGEFILE` to the existing flag-validation test.
- **1.2 Record:** The complete trailers are `Signed-off-by: Disha Goel
  <disgoel@linux.ibm.com>`, `Link: https://patch.msgid.link/202609170957
  07.16986-1-disgoel@linux.ibm.com`, and `Signed-off-by: Christian
  Brauner (Amutable) <brauner@kernel.org>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
  trailers. [Original submission](https://patch.msgid.link/2026091709570
  7.16986-1-disgoel@linux.ibm.com)
- **1.3 Record:** On PowerPC, `0x8000` means `O_NOFOLLOW`. The test
  therefore asks the kernel to perform a valid `O_PATH | O_NOFOLLOW`
  open while expecting `-EINVAL`. The author reports a false failure on
  PowerPC, including ppc64le. The message gives no affected release or
  crash trace. [PowerPC flag definitions](/home/sasha/linux-
  cve/arch/powerpc/include/uapi/asm/fcntl.h:5)
- **1.4 Record:** This is an explicit correctness fix. The diff also
  corrects the bit the test masks when comparing successful `F_GETFL`
  results, a second use the message does not mention. [Flag
  comparison](/home/sasha/linux-
  cve/tools/testing/selftests/filesystems/openat2/openat2_test.c:281)

## Phase 2 — Diff

- **2.1 Record:** One file,
  `tools/testing/selftests/filesystems/openat2/openat2_test.c`, with 9
  insertions and 1 deletion in one preprocessor hunk. No function body
  changes.
- **2.2 Record:** Previously only AArch64 received `0x20000`. The
  candidate extends that branch to Alpha and adds branches for PowerPC
  (`0x10000`), SPARC (`0x40000`), MIPS (`0x2000`), and PA-RISC
  (`0x800`). The fallback remains `0x8000`. These definitions feed both
  the negative test input and the successful-open flag comparison.
- **2.3 Record:** The bug is an architecture-specific ABI constant
  error. The local VFS permits `O_NOFOLLOW` alongside `O_PATH` and
  rejects `O_LARGEFILE` alongside `O_PATH`. Selecting the correct bit
  makes the negative case test the intended rule. [Allowed
  flags](/home/sasha/linux-cve/fs/open.c:1184) · [Rejection
  check](/home/sasha/linux-cve/fs/open.c:1278)
- **2.4 Record:** The five newly specified numeric values match their
  local UAPI headers. Compiler checks confirmed the intended selection
  on PowerPC, Alpha, SPARC, and MIPS. PA-RISC GCC still selects
  `0x8000`. ARM32 and m68k also select `0x8000` although their headers
  specify `0x20000`. The stale `XXX` comment remains. These limitations
  do not undo the verified PowerPC correction.

## Phase 3 — Git history

- **3.1 Record:** `git blame` attributes both the `0x8000` fallback and
  the negative test case to `b28a10aedcd4d`, “selftests: add openat2(2)
  selftests.” Ancestry checks place it after v5.5 and in v5.6-rc1,
  establishing v5.6 as its first mainline release. It is an ancestor of
  local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. The blame-
  identified origin and its local ancestry were verified independently.
- **3.3 Record:** `d538ddb97e066` corrected AArch64 in 2021. Later
  changes moved the test (`fe087927046cd`), migrated it to the harness
  (`215be76e025d1`), and added `OPENAT2_REGULAR` coverage
  (`6045a75399b45`). The PowerPC fallback survived each change.
- **3.4 Record:** Disha Goel has other filesystem selftest
  contributions, including `f8f42dbbb9c60` and `5550456dad376`. The same
  submission included `26915b4664906`, a separate mount-namespace test
  fix. `MAINTAINERS` identifies Christian Brauner as a VFS maintainer
  and Shuah Khan as the selftest framework maintainer. [VFS
  entry](/home/sasha/linux-cve/MAINTAINERS:10061) · [Selftest
  entry](/home/sasha/linux-cve/MAINTAINERS:14225)
- **3.5 Record:** No prerequisite was identified. The candidate edits
  existing definitions, its parent’s file is byte-identical to the local
  file, and its companion edits `resolve_test.c`.

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. `b4
  dig -a` found one revision, v1, patch 1/2. Brauner reported applying
  the series to his VFS tree. The retrieved thread contains no
  objection, requested revision, or stable nomination for patch 1. [Subm
  ission](https://patch.msgid.link/20260917095707.16986-1-
  disgoel@linux.ibm.com) · [Maintainer
  reply](https://lore.kernel.org/all/20260925-entwurf-zierde-
  ohrfeigen-551cda0dfa2b@brauner/)
- **4.2 Record:** `b4 dig -w` listed Disha Goel, Shuah Khan, Aleksa
  Sarai, Christian Brauner, `linux-kselftest`, and `linux-kernel`. The
  independent testing reply explicitly covers only patch 2. [Testing rep
  ly](https://lore.kernel.org/all/20260924063947.1824408-1-
  andy23320@yahoo.com/)
- **4.3 Record:** The linked submission is the author’s PowerPC failure
  report. The targeted archive search found the same four-message
  thread. A separate reporter and affected-user count remain unverified.
- **4.4 Record:** Patch 2 makes `/tmp` a mountpoint for `resolve_test`.
  The PowerPC before-and-after test passed with patch 1 alone.
  [Companion patch](https://lore.kernel.org/all/20260917095707.16986-2-
  disgoel@linux.ibm.com/)
- **4.5 Record:** Date- and subject-limited stable-list searches found
  no matching discussion. A broader keyword query returned nonspecific
  results. I found no stable-specific technical objection or
  endorsement.

## Phase 5 — Code semantics

- **5.1 Record:** No function is added or edited. The affected consumer
  is `TEST_F(openat2, flag_validation)`. [Test body](/home/sasha/linux-
  cve/tools/testing/selftests/filesystems/openat2/openat2_test.c:161)
- **5.2 Record:** The kselftest harness registers the fixture test and
  invokes it from the test executable. The selftests Makefile lists
  `filesystems/openat2` as a target. [Harness](/home/sasha/linux-
  cve/tools/testing/selftests/kselftest_harness.h:406) ·
  [Target](/home/sasha/linux-cve/tools/testing/selftests/Makefile:41)
- **5.3 Record:** The test calls `sys_openat2()`, which calls
  `raw_openat2()` and converts a syscall failure to negative `errno`.
  The successful-open path calls `fcntl(F_GETFL)` and compares returned
  flags. [Syscall wrapper](/home/sasha/linux-
  cve/tools/testing/selftests/filesystems/openat2/helpers.h:33) · [Flag
  readback](/home/sasha/linux-
  cve/tools/testing/selftests/filesystems/openat2/openat2_test.c:264)
- **5.4 Record:** The relevant path is the userspace fixture →
  `openat2(2)` → `do_sys_openat2()` → `build_open_flags()`. The guest
  run confirmed reachability without privilege. [Syscall
  entry](/home/sasha/linux-cve/fs/open.c:1443) · [Validation
  call](/home/sasha/linux-cve/fs/open.c:1409)
- **5.5 Record:** A search of `tools/testing/selftests` found this file
  as the only local selftest defining `O_LARGEFILE`. The same test table
  already has a positive `O_PATH | O_NOFOLLOW` case, so the old PowerPC
  negative case duplicates that input with the opposite expectation.
  [Adjacent cases](/home/sasha/linux-
  cve/tools/testing/selftests/filesystems/openat2/openat2_test.c:170)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. The checkout contains both the incorrect fallback and
  the affected assertion. [Local definition](/home/sasha/linux-
  cve/tools/testing/selftests/filesystems/openat2/openat2_test.c:25) ·
  [Negative case](/home/sasha/linux-
  cve/tools/testing/selftests/filesystems/openat2/openat2_test.c:188)
- **6.2 Record:** `git apply --check --verbose` succeeded. The local
  file and upstream preimage both have blob ID
  `6f5afbe2d8d3101e2e4ede33e9c09ba4a64759d0`. No backport adjustment is
  needed.
- **6.3 Record:** Local path history and the current source confirm that
  the earlier AArch64 correction is present. The PowerPC definition
  still falls through to `0x8000`.

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** for filesystem regression testing. The
  changed file is a userspace test of VFS syscall behavior. The patch
  changes no production kernel object or interface.
- **7.2 Record:** The last 20 local commits under
  `tools/testing/selftests/filesystems` show active maintenance,
  including overlayfs expectation fixes and mount-namespace tests. Blame
  establishes that this particular bug is longstanding.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is architecture-specific
  selftest users. Direct runtime evidence covers ppc64le.
- **8.2 Record:** Running `openat2.flag_validation` on the PowerPC guest
  was sufficient. UID 65534 reproduced the original failure and passed
  the patched test on the same kernel. The trigger is the compiled flag
  value and requires no race.
- **8.3 Record:** **MEDIUM for test reliability.** The harness marks the
  entire `flag_validation` test failed when the kernel correctly opens
  `.`. The observed consequence is a false regression report. No
  production crash, corruption, or security failure was observed or
  claimed.
- **8.4 Record:** The benefit is a reliable regression test on PowerPC
  and correct flag selection on additional verified compiler targets.
  Regression risk is low because the change is confined to one test
  constant and the generic path is unchanged. The remaining architecture
  gaps limit coverage.

## Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes the unprivileged
before-and-after reproduction, the exact local preimage, correct PowerPC
UAPI value, and independence from patch 2. The limitations are test-only
impact, incomplete architecture coverage, and runtime validation on only
two architectures. The number of affected users is unknown.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS for the demonstrated fix | ppc64le
changed from failure to pass on the same kernel. Patched x86-64 also
passed. The PA-RISC guard remains ineffective with GCC. |
| Fixes a real bug affecting users | PASS | An unprivileged run
reproduced the false failure. |
| Important issue | PASS for regression testing | The wrong bit
invalidates an existing syscall validation test on PowerPC. Runtime-
kernel severity is low. |
| Small and contained | PASS | One preprocessor hunk, +9/−1, in one
selftest. |
| No new features or APIs | PASS | Only the values supplied to existing
test logic change. |
| Applies to this tree | PASS | Exact preimage and successful dry-run
application. |

**9.3 Record:** No device-ID, hardware-quirk, DT, build, or
documentation exception applies. The relevant stable rule is the
ordinary real-bug criterion. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

**9.4 Record:** The reproducible PowerPC fix has standalone value for
v7.3.6. The remaining architecture mismatches are pre-existing and do
not require delaying it.

## Verification

- **Phase 1:** Located `caddcdb829b2` on `origin/master`, verified
  upstream ancestry, and read its full message and trailers.
- **Phase 2:** Inspected the diff, numstat, test consumers, and
  architecture UAPI headers. Preprocessed the candidate block for
  PowerPC, ppc64le, AArch64, SPARC, MIPS, ARM32, m68k, and x86-64 with
  Clang. Checked Alpha and PA-RISC with GCC 15 cross-preprocessors. PA-
  RISC selected `0x8000`; ARM32 and m68k did likewise.
- **Phase 3:** Ran line-limited blame, rename-following file history,
  path-limited author and subject searches, original-commit inspection,
  and release ancestry tests. These identified the v5.6 origin, the
  AArch64 correction, and the independent companion patch.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read all four
  archived messages. Direct web and Atom access failed. The b4/liblore
  mbox interface recovered the thread and supported the targeted report
  and stable-list searches.
- **Phase 5:** Semcode was unavailable. Read the harness, fixture,
  helpers, VFS validation, and Makefiles directly, and searched sibling
  selftests for the same definition.
- **Phase 6:** Checked the release, `HEAD`, local code, blob identity,
  file history, and patch applicability. The review left the tracked
  selftest unchanged.
- **Phase 7:** Checked `MAINTAINERS` and the 20 most recent path-limited
  filesystem selftest commits.
- **Phase 8:** The patched native x86-64 test passed 1/1. A PowerPC
  **user-mode** emulator returned success for both flag combinations and
  was inconclusive. A **full-system** ppc64le guest running
  `7.3.6+deb14-powerpc64le` resolved that discrepancy: original 0/1,
  patched 1/1, zero skips, both as UID 65534. The guest used a Debian
  kernel build, and the test sources matched the local file and
  candidate. Runtime behavior on the remaining architectures is
  unverified.
- **Phase 9:** Checked the local stable rules against the observed
  failure, diff scope, test results, and clean application. The guest
  powered down, all verification commands finished, and the temporary
  review directory was removed.

**YES**

 .../selftests/filesystems/openat2/openat2_test.c       | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/openat2/openat2_test.c b/tools/testing/selftests/filesystems/openat2/openat2_test.c
index 6f5afbe2d8d31..e08c94ce05305 100644
--- a/tools/testing/selftests/filesystems/openat2/openat2_test.c
+++ b/tools/testing/selftests/filesystems/openat2/openat2_test.c
@@ -23,8 +23,16 @@
  * XXX: This is wrong on {mips, parisc, powerpc, sparc}.
  */
 #undef	O_LARGEFILE
-#ifdef __aarch64__
+#if defined(__aarch64__) || defined(__alpha__)
 #define	O_LARGEFILE 0x20000
+#elif defined(__powerpc__) || defined(__ppc__)
+#define	O_LARGEFILE 0x10000
+#elif defined(__sparc__)
+#define O_LARGEFILE 0x40000
+#elif defined(__mips__)
+#define O_LARGEFILE 0x2000
+#elif defined(__parisc__)
+#define O_LARGEFILE 0x800
 #else
 #define	O_LARGEFILE 0x8000
 #endif
-- 
2.53.0

