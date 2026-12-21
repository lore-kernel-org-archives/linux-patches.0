Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875298;
	b=Nuoq23JPklYeSwt4tes2KirVHKckU76j6VxV979UgfXUhK3HrlQdiq4JdRykLsMUB3nu
	 jBESoa107PmGA/BZ9fCjRe8cyalpdU7akK9cT1p7EZSMs6rjkVANYNidLJkZreT8IcWg+
	 iYdoWK1tjbWXlqJybQ2Ct7qqOkUxBDz0K0WUiARV6erdUsQi2ZnyerCXSzTqEuAFtxGOL
	 uH+H2+gFtrYmAbixY/SqyIHuThaBk/93N7VAdhaU6GaDXHjjnWDJPr6KQy8ysNGLfpCSF
	 fLHDqc2yCt7bQrKbykmTvIBItHygjxBZtrdOP71JHV+rQgGwa4R/DssZKR+jd5ApVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IJHF9flIOZFUTvqaC3JKlNKFrGLiJCEpVZ7eOUKG0JA=;
	b=2IA7jjYt3LTSkhJ4WwRRAvcfQjB1gy+InAATAAW8cL7UhOPBISHPSMljBjyjQZ339Wm7
	 t1ioUg4UWLrFWy8KAzaQU4qT2M9wE+C902oK32EdQDPMyIpomZebxU9nJdHdANXdt1HxC
	 iR1b21RN7qakNsKZnujbbiwLUaGVZs9sUfTtRsWLaRZMeMAlo085WYgUtMVAT1cGysD9j
	 adUNoG/SjlI9EplXiV6RzB/enH/SAwJggn0UI4hNRDASkCHSMegmWT/ME+UAn90/G4jJD
	 aNx71UbGV/ySIbyRAsB57Xg8xF4UklodGVgwbJs9f2DhPbqMIfvaVBo9/TpNHVEIjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu2see9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15152619C7F1;
	Mon, 21 Dec 2026 17:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu2see9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7DFF1F008B4;
	Mon, 21 Dec 2026 17:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875297;
	bh=IJHF9flIOZFUTvqaC3JKlNKFrGLiJCEpVZ7eOUKG0JA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lu2see9UM6HIWkKd9ITspSaD7ALzxrxVql+nPoFrDRTq5m3p5H0ijyczg+vYcCfT0
	 F/v3dFNOLV66945E2qr/AuwLeBpfhfu695rjRZ33irjn98UObv8a02dUgx68Okmup+
	 jonM+q4yXKrAn8bXtrq92bfrX542p4k7AjpoHZMyZFyOj768EGRoll6jCSwGud94B/
	 aLwC7FJukoExQ3XMMO9fGbw8Fg1A09Ha1UzlHT4i8mlE8yJ5cj9xc0uahWXEgiLi8M
	 m2wAj4ELPckGNHQZoXbPiRigQAHuPuJXPlPMZL3R00wrxACjQxtnGPEJGO6T8tPb/Y
	 l7AHQH1ByYpyA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests/statmount: fix format warnings on 32-bit and s390
Date: Mon, 21 Dec 2026 12:07:37 -0500
Message-ID: <20261221171316.1184659-1142-sashal@kernel.org>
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

[ Upstream commit de48f2a93e4f246a1dbb3c93dc777061e5861bd4 ]

The f_type field of struct statfs is an int on i386 and armhf and an
unsigned int on s390x, and the listmount() results are uint64_t, so
printing them with %lx and %zi warns:

  statmount_test_ns.c:243:56: warning: format '%zi' expects argument of type 'signed size_t', but argument 2 has type 'uint64_t' {aka 'long long unsigned int'} [-Wformat=]

Cast f_type to unsigned long, and print the listmount() results as
unsigned long long.

On i386 and armhf the comparison next to it also sign-extends f_type to
the 64-bit sb_magic, so a file system with the top bit set in its magic,
such as btrfs, fails the test. Compare against the same cast.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Link: https://patch.msgid.link/20261103155508.535010-1-sashal@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `de48f2a93e4f` to the checked-out **Linux
v7.3.6** tree. The decisive issue is a false selftest failure. With
matching Btrfs values, the original i386 test printed `unexpected sb
magic: 0x9123683e != 0x9123683e`. The patched test passed that case and
still rejected a genuine mismatch. Both hunks apply cleanly.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests/statmount`, action `fix`. The
  subject identifies format warnings on 32-bit platforms and s390.
- **1.2 Record:** The trailers are `Signed-off-by: Sasha Levin
  <sashal@kernel.org>`, `Link:` to the original submission, and `Signed-
  off-by: Christian Brauner (Amutable) <brauner@kernel.org>`. There are
  no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailers. Neither sign-off was used as evidence of stable
  suitability. [Original submission](https://patch.msgid.link/2026110315
  5508.535010-1-sashal@kernel.org)
- **1.3 Record:** The body describes two symptoms. The compiler
  diagnoses incompatible `printf` arguments. Separately, a signed 32-bit
  `statfs.f_type` with bit 31 set compares unequal to the matching
  64-bit `statmount.sb_magic`. The author gives Btrfs as an example and
  supplies a compiler diagnostic. No affected kernel release or crash is
  claimed.
- **1.4 Record:** The subject understates the fix. On i386 and armhf the
  comparison can record a failed test even when the kernel returned the
  correct filesystem magic.

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | `statmount_test.c` changes `test_statmount_sb_basic()` by +2/−2.
`statmount_test_ns.c` changes `validate_external_listmount()` by +3/−2.
Total +5/−4 across two userspace selftests. |
| 2.2 | The first hunk converts `sf.f_type` to `unsigned long` for both
the normal comparison and its `%lx` failure diagnostic. The second
changes only the count-mismatch diagnostic, passing two `unsigned long
long` arguments to `%llu`. A count mismatch still returns `NSID_FAIL`. |
| 2.3 | The mechanisms are signed integer widening and variadic format
mismatch. On i386 and armhf, the cast preserves the 32-bit magic as an
unsigned value before comparison with `__u64`. The listmount wrapper
returns `ssize_t`, but the two variables actually passed to the
diagnostic are `uint64_t`. |
| 2.4 | The fix is narrow and preserves the test’s ability to detect bad
results. The i386 controls accepted matching ext4 values and rejected
different filesystem magics both before and after the patch. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Line blame identifies `5bd3cf8cbc8a2` (“add selftest for
statmount/listmount”) as the origin of the magic comparison, first
released in v6.8. `d896f71ce1f2e` (“selftests: add a test for the
foreign mnt ns extensions”) introduced the count diagnostic, first
released in v6.11. Both are ancestors of local `HEAD`. |
| 3.2 | There is no `Fixes:` target. The two origins were identified
independently by blame and checked against release-tag ancestry. |
| 3.3 | Local file history includes mask validation (`2cc02059fbc79`), a
statmount allocation helper (`be1ca3ee8f970`), and a namespace setup
descriptor-leak fix (`8c8fe5c77b604`). The affected lines still blame to
the original tests. |
| 3.4 | Sasha Levin also contributed filesystem selftests, including the
FUSE tests `aba9df180668b` and `e64a46aefc012`. `MAINTAINERS` lists
Christian Brauner for VFS and Shuah Khan for kselftest. |
| 3.5 | No prerequisite was identified. The casts use existing C types,
and the patch applies and compiles against the local test sources
without the neighboring upstream test additions. |

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the patch by patch ID. It found one
  revision, v1, submitted November 3. Christian Brauner replied November
  5 that he had applied it to `vfs.fixes`. The two-message thread
  contains no objection, requested revision, or stable nomination. [Subm
  ission](https://patch.msgid.link/20261103155508.535010-1-
  sashal@kernel.org) · [Maintainer
  reply](https://lore.kernel.org/all/20261105-gemildert-gepfiffen-
  amtsmissbrauch-ac53887498e1@brauner/)
- **4.2 Record:** The patch was sent to Brauner and copied to Miklos
  Szeredi, Shuah Khan, `linux-fsdevel`, `linux-kselftest`, and `linux-
  kernel`. Brauner replied. Recipient status alone establishes no other
  review.
- **4.3 Record:** The submission reports GCC 16 and Clang 21 testing
  with `-m32 -D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64`, and reports that
  KernelCI saw warnings on arm and s390. The link leads to the patch
  itself. No separate bug report or affected-user count was established.
  [Author’s testing notes](https://patch.msgid.link/20261103155508.53501
  0-1-sashal@kernel.org)
- **4.4 Record:** This was a standalone `[PATCH]`. The author mentions
  separate fixes for other selftests. Neither changed hunk depends on
  them.
- **4.5 Record:** I found no independent stable-specific discussion. The
  stable archive returned HTTP 404 for the exact-subject and sign-
  extension queries, while a control query returned results. That limits
  what can be concluded about the archive.

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The two changed functions are `test_statmount_sb_basic()` and
`validate_external_listmount()`. Both are `static` selftest functions. |
| 5.2 | `statmount_test` calls the basic test directly from `main()`
after namespace setup. In `statmount_test_ns`, the path is `main()` →
`test_listmount_ns()` → `validate_external_listmount()` in the parent
process. |
| 5.3 | The basic test obtains the superblock data with `statmount()`,
checks the device with `statx()`, then obtains `f_type` with `statfs()`.
The namespace test gets the child’s namespace ID, calls `listmount()`,
and compares its result with the count received from the child through a
pipe. |
| 5.4 | Running the userspace tests reaches these paths when namespace
setup and the required syscalls succeed. The basic test bind-mounts a
temporary directory under `/tmp` and chroots into it. The filesystem
backing that directory determines the magic being compared. |
| 5.5 | The nearby `test_listmount_empty_root()` passes an actual
`ssize_t` to `%zi`. Nearby namespace-ID diagnostics already cast 64-bit
values to `unsigned long long`. The directory search found one
`sb_magic` comparison. |

The local kernel also confirms the Btrfs example. Btrfs assigns
`BTRFS_SUPER_MAGIC` (`0x9123683e`) to both `s_magic` and the `statfs`
result. VFS copies `s_magic` into the `__u64` statmount field. [Btrfs
superblock setup](/home/sasha/linux-cve/fs/btrfs/super.c:957) · [Btrfs
statfs](/home/sasha/linux-cve/fs/btrfs/super.c:1813) · [VFS
statmount](/home/sasha/linux-cve/fs/namespace.c:5484)

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reports `v7.3.6` at `1a0388846138`. Both
bugs are present in the checkout. [Magic comparison](/home/sasha/linux-
cve/tools/testing/selftests/filesystems/statmount/statmount_test.c:337)
· [Count diagnostic](/home/sasha/linux-cve/tools/testing/selftests/files
ystems/statmount/statmount_test_ns.c:243) |
| 6.2 | `git apply --check --verbose` accepted the upstream diff. The
first hunk had a one-line offset. Neither hunk needed editing. I also
applied it to temporary copies of the local files and compiled those
copies. |
| 6.3 | Path-limited history searches and direct inspection found no
equivalent local correction. The checkout still contains the uncast
comparison and both `%zi` count conversions. |

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** for VFS mount-interface validation. The
  changed files build userspace kselftest programs. The patch changes no
  production VFS code or syscall interface.
- **7.2 Record:** The local filesystem-selftest history shows active
  development, including recent mount-namespace and overlay test
  corrections. The specific expressions under review still date to the
  original tests.

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are developers and CI systems building or running
these selftests. The false failure affects signed-32-bit `f_type` ABIs
such as i386 and armhf. On s390x, I verified the `%lx` warning for its
`unsigned int f_type`. |
| 8.2 | The false failure is deterministic when the test reaches the
comparison on an affected ABI and the test filesystem’s magic has bit 31
set. Building the tests is sufficient to trigger the format diagnostics.
Running the basic test as an ordinary user depends on permission to
create its namespaces. |
| 8.3 | **MEDIUM for validation.** Correct Btrfs data yields a failed
test, and treating format warnings as errors prevents affected test
sources from compiling. The demonstrated runtime failure is in the test
result. |
| 8.4 | **Clear benefit, very low regression risk.** The patch restores
a meaningful pass/fail signal, fixes diagnostics on the affected builds,
and preserves detection of an actual mismatch. The changes are confined
to two test files. |

### Phase 9 — Stable criteria and decision

**9.1 Record:** The evidence for backporting is the reproduced false
failure, independent compiler checks, clean application, and narrow
scope. The benefit is confined to selftest users. The remaining
verification limit is that the runtime fixture supplied controlled
syscall results; I did not run the complete suite on a booted v7.3.6
Btrfs system.

**9.2 Record:** I applied the requested criteria against the checkout’s
[stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The actual i386 test function
accepted matching Btrfs values after the fix and continued to reject a
genuine mismatch. |
| Fixes a real user-visible bug | PASS | The original test emitted a
false failure with matching values. |
| Important issue | PASS | A false regression result and strict-build
failures impair stable-kernel validation. Severity is medium. |
| Small and contained | PASS | +5/−4 across two selftest functions. |
| No new features or APIs | PASS | Only a comparison conversion and
diagnostic argument types change. |
| Applies to this tree | PASS | Both hunks apply directly. Both patched
files compile on all four checked targets. |

**9.3 Record:** The build-fix exception applies to the format
diagnostics. The incorrect runtime test result supplies a separate
reason to backport.

**9.4 Record:** Backport the upstream change as written to v7.3.6.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master` with a path-limited
search. `git show` verified the SHA, author, committer, body, and
complete trailer list. |
| 2 | `git show --numstat -p` verified both hunks and their line counts.
Read the local declarations, control flow, and kselftest format
annotations. |
| 3 | Ran line-limited `git blame`, inspected both introducing commits,
and used `git merge-base --is-ancestor` against `HEAD` and adjacent
release tags. Checked path-limited file, author, and function-name
history plus `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read both
archived messages. Direct web access failed, but `b4` retrieved the
thread. Archive searches covered the subject, bug wording, author, and
stable list. Independent KernelCI logs and the number of affected users
remain unverified. |
| 5 | Used `git grep` and source inspection to trace both callers, the
namespace setup, count transfer, syscall wrappers, and sibling
diagnostics. Checked the UAPI field and both Btrfs magic assignments. |
| 6 | Verified the release with `git describe HEAD` and the Makefile.
Inspected both local lines, ran the clean-apply check, and applied the
patch to temporary copies. The checkout’s selftest files were left
untouched. |
| 7 | Read the VFS and kselftest maintainer entries and the latest 20
path-limited filesystem-selftest commits. |
| 8 | GCC 16 and Clang 21 reproduced the i386 format errors. Clang
reproduced the armhf errors and the s390x `%lx` error. The patched files
produced objects with `-Werror=format` on i386, armhf, s390x, and
x86-64. Both x86-64 binaries linked. Clang also reported a pre-existing,
unrelated `pval` warning. |
| 9 | A native i386 fixture reproduced the original Btrfs failure after
the sandbox initially stopped the 32-bit executable. QEMU i386 ran all
six before/after controls against the actual test function: matching
Btrfs changed from fail to pass, matching ext4 passed both times, and
mismatched values failed both times. |

**YES**

 .../testing/selftests/filesystems/statmount/statmount_test.c | 4 ++--
 .../selftests/filesystems/statmount/statmount_test_ns.c      | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/filesystems/statmount/statmount_test.c b/tools/testing/selftests/filesystems/statmount/statmount_test.c
index 2947546a93673..f6dd150e202c3 100644
--- a/tools/testing/selftests/filesystems/statmount/statmount_test.c
+++ b/tools/testing/selftests/filesystems/statmount/statmount_test.c
@@ -335,10 +335,10 @@ static void test_statmount_sb_basic(void)
 		return;
 	}
 
-	if (sm.sb_magic != sf.f_type) {
+	if (sm.sb_magic != (unsigned long)sf.f_type) {
 		ksft_test_result_fail("unexpected sb magic: 0x%llx != 0x%lx\n",
 				      (unsigned long long) sm.sb_magic,
-				      sf.f_type);
+				      (unsigned long) sf.f_type);
 		return;
 	}
 
diff --git a/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c b/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
index e500905e4c078..c9ef755ffaa72 100644
--- a/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
+++ b/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
@@ -240,8 +240,9 @@ static int validate_external_listmount(pid_t pid, uint64_t child_nr_mounts)
 	}
 
 	if (nr_mounts != child_nr_mounts) {
-		ksft_print_msg("listmount results is %zi != %zi\n", nr_mounts,
-			       child_nr_mounts);
+		ksft_print_msg("listmount results is %llu != %llu\n",
+			       (unsigned long long)nr_mounts,
+			       (unsigned long long)child_nr_mounts);
 		return NSID_FAIL;
 	}
 
-- 
2.53.0

