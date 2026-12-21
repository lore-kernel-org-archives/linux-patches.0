Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874246;
	b=krZaG8wkvr4eVELZaWtrMTWPSfkdvWSa4a3uCwkl++Njj9obO1Er4OgiChx2bvt3Qjns
	 SywC7tqQxRVAijoNHctzH8tY2x+BHWJhf3Vbfd6spzIrQam7yAzAxMWF5PSTAYgPbRfZd
	 3Q8RSQM4hH4lp/ucsHWMTp0THwdeIl5iLQTNTFlymMlnx8kRNGfIp2UdE+evZlXjiaK9v
	 c9KmYBjCxRSzA7u9GL9FYHylMNmwry2n002GjExXEerheMn6Vn0B3kaQ2VFVjefv0DFEM
	 SOff5jfh58/Oz3GINoS+RusleKfAOUsi6Thb7i9ZujuQySj3Nzg+Ju/fGWSyqxdnFcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ct2X93/6yh0vRd9czMHutxMi12kv4sOUHYFhONF3uyE=;
	b=uHRE/sJlP+LUWfJTWSFeAbkp497WLzUT3MdyQdBhZ94PPDQkh6GZT3XwK+7qHQ5hADi9
	 A4n1tgtlZ4qid5mk9OVB0+caJvQWrYykCeX+GHoV8+tRHlQhakFk7LxW115rwDU3U2Ksn
	 d8XhnNd5XDG4wRiyMWaR/pW6WDR1u/3KDqiMCItYrCKUoF8cklub04Oay7LDcYqX5Lt3l
	 Q5rhtvuihBkr/D9Atas9GGjeUgGzz+ph798yq+eRmR/g72bZYQaSM59hxIM7VM9eNL1H7
	 kxqHPEVTmA8jKWmmMh6MbMWg7u/nlv4wQ7MVNhVRGtCkv21nLxpYWQV9xT0wR9+scBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEV2syMu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71DF60A5BC0;
	Mon, 21 Dec 2026 17:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEV2syMu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A507F1F000DA;
	Mon, 21 Dec 2026 17:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874246;
	bh=ct2X93/6yh0vRd9czMHutxMi12kv4sOUHYFhONF3uyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CEV2syMuGPtmdbbNb5CpTn6WsgMvz7hDa+qFGth25+O5iuhjCvIFPC1DbzIueU54O
	 frHxgCquTCgIV4l72yi6WcwodhvP6dyYUuZ1ihp3S3GphP907LFu+IncO1r52bhFAs
	 Xy2rSUGQJhYp6NdponRh8foqsEQ8ECBhQsIXYdD/HGYEY5UcYgW5IQSANL8nJl+OzZ
	 LgKlBLyHI9/M7lX/Z6HwWgCOVpNiCQ1uinpqOVL08c5wFxPQRHRNrhm+vvnKTKB98m
	 +QQ81X8OBarhqhWDTXE3oDUjLfmwp1/FprbacRAx1fTgfVYshkJn14LgzE5NsQRyCi
	 DFMc5QA43oBJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	sforshee@kernel.org,
	shuah@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/mount_setattr: build with a 64-bit off_t
Date: Mon, 21 Dec 2026 11:57:55 -0500
Message-ID: <20261221171316.1184659-560-sashal@kernel.org>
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

[ Upstream commit 8fa19db00bf36d334ef67b4a2157ecf3f28456cc ]

With glibc on 32-bit architectures, off_t is 32 bits unless
_FILE_OFFSET_BITS=64 is defined, so the 2 GB ftruncate() of the ext4
image gets a negative length and the test fails:

  mount_setattr_test.c:1048:30: warning: implicit conversion from 'long long' to '__off_t' (aka 'long') changes value from 2147483648 to -2147483648 [-Wconstant-conversion]

Build the test with -D_FILE_OFFSET_BITS=64.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Link: https://patch.msgid.link/20261103163924.641377-1-sashal@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `8fa19db00bf36` to the **Linux 7.3.6** tree checked out at the
start of this review. I built its `mount_setattr_test` as a 32-bit glibc
executable and ran all ten idmapped-mount tests. **Before the patch, all
ten failed at the same `ftruncate()` assertion. With the one-line
Makefile change, all ten passed.** [Test results](/tmp/mount-setattr-
review.EkpVThBY/fixture.log)

The shared checkout moved during verification. I pinned the assessment
to its original `HEAD`, `1a0388846138e` (`v7.3.6`), and verified that
the test source, Makefile, and harness used for the builds matched that
snapshot. The runtime tests used a disposable VM with a Debian
`7.3.4+deb14-amd64` guest kernel.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests/mount_setattr`. Action `build`.
  The intent is to compile the mount selftest with a file-offset type
  wide enough for its ext4 image.
- **1.2 Record:** The trailers are `Signed-off-by: Sasha Levin
  <sashal@kernel.org>`, `Link:
  https://patch.msgid.link/20261103163924.641377-1-sashal@kernel.org`,
  and `Signed-off-by: Christian Brauner (Amutable)
  <brauner@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers. The verdict
  rests on the code and test results.
- **1.3 Record:** The message gives the compiler diagnostic and the
  failure mechanism. On a glibc ABI with signed 32-bit `off_t`, the
  requested 2,147,483,648 bytes converts to −2,147,483,648. The test
  expects `ftruncate()` to return zero. The message names no affected
  kernel release.
- **1.4 Record:** The build-oriented subject describes a functional fix.
  The narrowing makes fixture setup fail before the idmapped-mount test
  body runs. [Original submission](https://patch.msgid.link/202611031639
  24.641377-1-sashal@kernel.org)

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, `+1/−1` in
  `tools/testing/selftests/mount_setattr/Makefile`. No C function
  changes.
- **2.2 Record:** The hunk appends `-D_FILE_OFFSET_BITS=64` to the
  existing `CFLAGS` for `mount_setattr_test`. Its effect is visible
  during normal fixture setup, when the test opens the image and sets
  its size before invoking `mkfs.ext4`. [Makefile](/home/sasha/linux-
  cve/tools/testing/selftests/mount_setattr/Makefile:3) ·
  [Fixture](/home/sasha/linux-
  cve/tools/testing/selftests/mount_setattr/mount_setattr_test.c:1046)
- **2.3 Record:** This is a userspace type-width bug. On i386, the
  original executable imports `ftruncate`; the patched executable
  imports `ftruncate64`. A focused runtime check measured `off_t`
  growing from four bytes to eight and the resulting file size growing
  from zero to exactly 2 GiB.
- **2.4 Record:** The fix preserves the intended image size and corrects
  the interface used to request it. The flag applies to the whole test
  executable, so it can also select large-file variants for other libc
  calls there. Both x86-64 builds succeeded, and the file-size check
  succeeded before and after on x86-64.

### Phase 3 — Git history

- **3.1 Record:** `git blame` traced the 2 GiB argument to
  `d37d4720c3e79`, which increased the image from 2 MiB because the
  smaller image could fail ext4 setup. The old size is present in
  `v6.15` and the new size in `v6.16-rc1`. The introducing commit is an
  ancestor of the local `v7.3.6` snapshot. The Makefile flags line was
  last edited by `5d11f2d0eb39d` for a kernel-header search-path fix.
- **3.2 Record:** There is no `Fixes` trailer to follow. I verified the
  introduction independently from the blamed commit’s diff and release
  ancestry.
- **3.3 Record:** Recent history includes `c465f5591aa84`, which raised
  the fixture’s tmpfs capacity, and `0bd92b9fe538b`, which moved a
  wrapper header. Neither changes the width of the `ftruncate()`
  argument.
- **3.4 Record:** Sasha Levin’s path-limited history shows other
  selftest work, including the same-day 32-bit `statmount` warning fix
  `de48f2a93e4f2`. `MAINTAINERS` lists Christian Brauner and Seth
  Forshee for the idmapped-mount tests. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:10093)
- **3.5 Record:** The candidate references no prerequisite commit or new
  helper. The exact patch applies and the patched test builds against
  the local source.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  Its revision search found one v1. The two-message thread contains the
  submission and Brauner’s reply confirming application to `vfs.fixes`.
  Neither message raises an objection or requests a stable backport. [Su
  bmission](https://patch.msgid.link/20261103163924.641377-1-
  sashal@kernel.org) · [Maintainer
  reply](https://lore.kernel.org/all/20261105-beurteilen-derzeit-
  auszog-9c0e0ea59233@brauner/)
- **4.2 Record:** `b4 dig -w` and the message headers confirm that
  Brauner and Forshee were addressed, with Shuah Khan, `linux-fsdevel`,
  `linux-kselftest`, and `linux-kernel` copied. Brauner replied. The
  thread has no individual review or testing trailers.
- **4.3 Record:** The author reported testing with GCC 16 and Clang 21
  using `-m32`, and reported the same warnings in KernelCI’s 32-bit ARM
  builds. The linked message is the patch submission. I found no
  separate bug report or affected-user count. I independently reproduced
  the x86 failure.
- **4.4 Record:** The maintainer’s reply identifies this as patch `1/1`.
  The revision and author searches found no companion patch required for
  this fix.
- **4.5 Record:** The exact-subject stable-list search returned no
  match. A broader search found older fixture-size and page-size
  patches. I found no stable-specific nomination or objection for this
  change in those results.

### Phase 5 — Code semantics

- **5.1 Record:** No function is edited. The affected code is
  `FIXTURE_SETUP(mount_setattr_idmapped)`. [Setup
  definition](/home/sasha/linux-
  cve/tools/testing/selftests/mount_setattr/mount_setattr_test.c:994)
- **5.2 Record:** Ten `TEST_F(mount_setattr_idmapped, …)` cases share
  this setup. The kselftest harness calls the fixture setup in the test
  child and stops before the individual test body on setup failure.
  [Harness call site](/home/sasha/linux-
  cve/tools/testing/selftests/kselftest_harness.h:437)
- **5.3 Record:** The relevant setup sequence is `openat()` →
  `ftruncate()` → `mkfs.ext4` → loop mount. The assertion checks the
  return from `ftruncate()` immediately. The local kernel’s
  `ksys_ftruncate()` returns `-EINVAL` for a negative length. [Fixture
  sequence](/home/sasha/linux-
  cve/tools/testing/selftests/mount_setattr/mount_setattr_test.c:1046) ·
  [Kernel length check](/home/sasha/linux-cve/fs/open.c:198)
- **5.4 Record:** Running the userspace selftest reaches this path
  through the harness. The full fixture first creates a mount namespace
  and performs mounts. The file-size failure itself was reproducible
  with an unprivileged process and an ordinary temporary file.
- **5.5 Record:** The local `memfd` and futex selftests also use
  `-D_FILE_OFFSET_BITS=64`. There is one `ftruncate()` call in the
  `mount_setattr` test directory. [memfd Makefile](/home/sasha/linux-
  cve/tools/testing/selftests/memfd/Makefile:2) · [futex
  Makefile](/home/sasha/linux-
  cve/tools/testing/selftests/futex/functional/Makefile:6)

### Phase 6 — Applicability to the local tree

- **6.1 Record:** At `1a0388846138e`, Makefile line 3 lacks the flag and
  test line 1048 passes `2147483648` to `ftruncate()`. The checked-out
  stable source contains both conditions needed for the bug.
- **6.2 Record:** `git apply --check --verbose` passed. The target
  Makefile and test source are each byte-for-byte identical to their
  counterparts in the candidate’s parent. No adjustment is needed.
- **6.3 Record:** The scoped history and source checks found no
  equivalent local fix. Building and running the unpatched snapshot
  confirmed the bug remains observable.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, with impact confined to filesystem
  selftest coverage. The affected executable tests VFS idmapped mounts.
  The patch changes only its build flags. [Selftest
  target](/home/sasha/linux-cve/tools/testing/selftests/Makefile:81)
- **7.2 Record:** The directory’s recent history shows ongoing
  maintenance, including fixture sizing, new mount test cases, and
  harness integration. The history identifies the 2 GiB size change
  specifically as the origin of this failure.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are developers and CI systems building
  this selftest for a glibc ABI whose default `off_t` is 32 bits. The
  failure removes coverage of all ten tests sharing the fixture.
- **8.2 Record:** The trigger is deterministic whenever such a build
  reaches image creation. It requires neither memory pressure nor a
  race. Building the test also fails if the conversion diagnostic is
  promoted to an error.
- **8.3 Record:** **MEDIUM** severity for kernel validation. The
  original executable failed all ten tests at line 1048, obscuring
  whether the kernel’s idmapped-mount operations worked. The observed
  failure was in the test process.
- **8.4 Record:** **High benefit for affected test runs, low regression
  risk.** The same guest ran both binaries: `0/10` passed before and
  `10/10` after, with zero skips. The patch changes one compiler flag
  for one executable. [Before-and-after test log](/tmp/mount-setattr-
  review.EkpVThBY/fixture.log:56)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a reproduced runtime
  failure, successful before-and-after testing, a maintainer-confirmed
  standalone patch, and clean applicability. The limiting factor is the
  narrow population affected. ARM execution and the total number of
  affected users remain unverified.
- **9.2 Record:** Applying the requested criteria to the local tree
  gives the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Correct 2 GiB file size and
  ten passing fixture tests |
  | Fixes a real user-visible bug | PASS | Ten reproducible false
  failures in the 32-bit selftest |
  | Important issue | PASS | An entire fixture loses coverage; strict
  builds also fail |
  | Small and contained | PASS | One Makefile line replaced, `+1/−1` |
  | No new feature or API | PASS | Uses an existing libc build flag |
  | Applies to the local tree | PASS | Matching source blobs, clean
  apply check, successful build |

- **9.3 Record:** The **build-fix** exception applies. Correcting the
  build also restores runtime test coverage.
- **9.4 Record:** The direct backport is warranted for the starting
  `v7.3.6` snapshot.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, version Makefile, and `make
kernelversion`. Found the exact candidate by path-limited subject search
on `origin/master`; the local `master` search returned no match. Read
its full message and trailers. |
| 2 | Inspected the patch, line counts, local Makefile, fixture, and
glibc declarations. Built the actual target before and after with Clang
21.1.8. Both x86-64 builds passed. The initial i386 builds lacked
development headers; after extracting matching glibc development files
under `/tmp`, both built and only the original emitted the narrowing
warning. `nm` confirmed the i386 symbol change. |
| 3 | Blamed the flag and size lines, inspected the introducing diff,
checked release-tag contents and ancestry, and searched file, subsystem,
and author history with path limits. These checks distinguished the
image-size regression from nearby fixture fixes. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both archived
messages. Direct web requests failed, including HTTP 403 from the HTML
endpoint. Public-inbox mailbox queries succeeded for the bug
description, author, and stable-list searches. |
| 5 | Semcode was unavailable. Inspected the harness macros, ten fixture
registrations, libc prototypes, syscall length check, and analogous
selftest Makefiles. The built executable’s test listing confirmed the
ten cases. |
| 6 | Compared Git blob IDs and ran the exact diff through `git apply
--check`. After detecting the concurrent checkout change in the reflog,
rechecked the source and harness against the original commit. |
| 7 | Read the idmapped-mount and kselftest `MAINTAINERS` entries, top-
level selftest target list, and the latest 20 path-limited subsystem
commits. |
| 8 | Verified that `-Werror=constant-conversion` fails before and
passes after. The sandbox blocked native i386 execution and mount
namespace creation. A separate unprivileged i386 run returned `EINVAL`
before and produced a 2 GiB file after. Both x86-64 probes produced 2
GiB. The disposable VM then ran all ten actual i386 fixture cases with
each binary and shut down successfully. |
| 9 | Checked the local stable rules against the verified diff, build,
and runtime results. The ARM observation is attributed to the submitter;
the independent runtime evidence is from x86. |

**YES**

 tools/testing/selftests/mount_setattr/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mount_setattr/Makefile b/tools/testing/selftests/mount_setattr/Makefile
index 4d4f810cdf2c1..2e5b16fcdf10c 100644
--- a/tools/testing/selftests/mount_setattr/Makefile
+++ b/tools/testing/selftests/mount_setattr/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 # Makefile for mount selftests.
-CFLAGS = -g $(KHDR_INCLUDES) -Wall -O2 -pthread
+CFLAGS = -g $(KHDR_INCLUDES) -Wall -O2 -pthread -D_FILE_OFFSET_BITS=64
 
 LOCAL_HDRS += ../filesystems/wrappers.h
 
-- 
2.53.0

