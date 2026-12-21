Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873836;
	b=SJWg0qA6NTjSbDCNHaw1cr8nMxx52sPfwAnQSSoaH6ZHNDA80NKbQur2ynmd6aRl8gbg
	 YTN4KHGnzQ0MFabYb21o9eQDGHeMmXyWFLqEvVvb+bgh3qcj08KRjaeUoIsjFaNfjuKYM
	 djL97wAoIrwHoAE6PYLZ3yyUtYJUD1sADTjw6kbx4OVLOG4Bbpy0yKRzePLn6dpSNrOQ3
	 Qa63fyT1rzuHcge1S29GUhtXN6KERBgiyUpYyfppnXB8pkXLwCvWqvexv9z+QLedZQHTp
	 G5geO+ZJj6gz2HMktImYyN13OYO9oqXuDvXAspn0L2vD2NrgnRN1Bo5xZhVhWG/shZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OadgpF6rH6350Dssw8fwWowm2KpLPzTVsPHrSV6Ain4=;
	b=SPfS6k9JXJbAnRADbyf9QHCeH9gDOTbGzDwg8T3XrL0AVIPVIdFIgouuFWgG8MYb+4hk
	 2AWIynMAlmauCLtd81eMkCfEFvaefBPMJuJjNbM0S1kiRFa4hBM9J9vIy4d0EV2L0GhAb
	 hEJvRToTX3nqgW3mWlrZz61qwzG+r1GuoHaYhdJqnjtshl5Id3pFlxKXpiNS4UrR1g4O4
	 ZPo9vXMAmmVBLxq8ZGLi+vk8nmSF43WArIj5AG6TQk5JVOfjK8eLtalziWftLgtva6wCC
	 x+YI+VUccqXUKo7RTTcGBm6GA+kujEd9hpvTI7wl3amgAL4Oi7tj5finJthEzb5hDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="buE/3oFm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AB660726D3;
	Mon, 21 Dec 2026 17:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buE/3oFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4859D1F000D9;
	Mon, 21 Dec 2026 17:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873836;
	bh=OadgpF6rH6350Dssw8fwWowm2KpLPzTVsPHrSV6Ain4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=buE/3oFm1zy+VEVzEdmIAJ5r+yBbpK7Ha5J25cAa5MRMWAkl1vYYFNkrwLD07E3Dk
	 FG2hWHODt1ZpCu0wQeqoE7nnsSywBDcNf3tl1m3wOSOch5MgOTCDxg38W+Uo8ZWMYu
	 nXqWfEUYnA1h/BVoscuwgDG5msdDryFCUC3THAdAu/eew0ble94qVH2HLHEf0AQ3KH
	 OHABDWoq5udKveUTGb4yJ6itBOwiRgGx2EJQFOgs3UYLRoL/drdpLP0YZBN9Gnvpud
	 sB3/BpIIRtwLgxDU+voOk6KqgB9WIk6sSjnKZaxNFroqRBn6uYFcLGzr6cHVcQZTCP
	 4JhM1vK2S+q3A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/filesystems: check short buffers for statmount() strings
Date: Mon, 21 Dec 2026 11:54:23 -0500
Message-ID: <20261221171316.1184659-348-sashal@kernel.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit e4ada0bf878ad3d1f348e2fe544ffad25ed8be2b ]

Request strings that end up empty with buffers that aren't larger than
the fixed part of struct statmount and check that:

- every request fails with EOVERFLOW

- nothing is written past the end of the buffer, a guard page right
  behind it catches that

The buffer sizes run from zero up to sizeof(struct statmount) and the
requests cover STATMOUNT_FS_TYPE, STATMOUNT_FS_SUBTYPE and
STATMOUNT_MNT_UIDMAP.

Link: https://patch.msgid.link/20261021-work-mount-statmount_listns_fixes-v1-2-8917a4c1bd14@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: e4ada0bf878ad "selftests/filesystems: check short
buffers for statmount() strings" for 7.3.6

**Short answer: YES.** The commit fixes no bug itself; it is the
regression test for a kernel fix that 7.3.y already ships. It applies
cleanly, compiles, passes 18/18 on a 7.3.4 kernel and only touches
`tools/`.

## Phase 1: Commit message

- **1.1 Subject.** Prefix `selftests/filesystems:`, verb "check". It
  adds a new test case.
- **1.2 Tags.**
  - Present: one `Link:` (patch.msgid.link …-v1-2-…, so patch 2/6) and
    the author's SoB (Christian Brauner, VFS maintainer).
  - Absent: Fixes:, Reported-by:, Reviewed-by:, Tested-by:, Cc: stable.
- **1.3 Body.** The test asks for strings that come out empty (FS_TYPE,
  FS_SUBTYPE, MNT_UIDMAP), using buffers from 0 up to `sizeof(struct
  statmount)` bytes. It checks that each call fails with EOVERFLOW and
  that nothing is written past the buffer; a guard page catches any
  overrun.
- **1.4 Hidden fix?** No. It only adds a test. It covers patch 1/6,
  11eef75006819 ("statmount: don't copy the reserved empty string past
  the buffer"). That fix closes an unprivileged one-byte write past the
  caller's buffer and carries `Cc: stable`.

## Phase 2: Diff

- **2.1 Scope.** One file, `statmount_test.c`, about 60 lines added and
  1 changed.
  - Adds `#include <sys/mman.h>`.
  - Adds the new function `test_statmount_string_short_buffer()`.
  - Plan count goes from 17 to 18, plus the call from `main()`.
- **2.2 Flow.** It maps two pages and makes the second `PROT_NONE`. It
  places a buffer of each size so it ends exactly at the guard page,
  then loops over 3 masks × 5 sizes expecting `ret == -1 && errno ==
  EOVERFLOW`. Either a fault (EFAULT) or a success counts as a failure.
- **2.3 Category.** Test only. It exercises the `bufsize <=
  sizeof(ks->sm)` check in `prepare_kstatmount()`.
- **2.4 Quality.** Self-contained and simple. No kernel code is touched,
  so there is no runtime risk.

## Phase 3: Git history

- **3.1 Blame.** The code under test, `prepare_kstatmount()` at
  `fs/namespace.c:6061-6063`, comes from a522c991eb26a. That is the
  7.3.y backport of 11eef75006819, and it is in v7.3.4 (`git describe
  --contains` → v7.3.4~240).
- **3.2 Fixes:** None on this commit. The fix it covers is `Fixes:
  e52e97f09fb6`, and that fix is already in this tree.
- **3.3 Series.** 6 patches: 1, 3 and 5 are kernel fixes, 2, 4 and 6 are
  their selftests.
  - All three kernel fixes are in this tree: a522c991eb26a,
    b399a48c1ee79 and d855919d745eb.
  - None of the three selftests is in it.
  - Upstream after this commit, de48f2a93e4f2 fixes 32-bit/s390 format
    warnings on other lines (sb_basic and statmount_test_ns.c). It does
    not fix this commit's code.
- **3.4 Author.** Christian Brauner is the VFS maintainer.
- **3.5 Dependencies.** Everything it needs is in 7.3.6: `ARRAY_SIZE`
  (kselftest.h:64), `STATMOUNT_FS_SUBTYPE`/`STATMOUNT_MNT_UIDMAP`
  (tools/include/uapi/linux/mount.h:226,231), and
  `root_id`/`statmount()` (already in the test).

## Phase 4: Mailing list

- **4.1** `b4 dig` found a single revision, v1 [PATCH 2/6], dated
  2026-10-21. The thread has 14 messages; Brauner applied the series to
  `vfs.fixes` the same day.
- **4.2** Recipients were linux-fsdevel, Viro, Jan Kara, Jeff Layton and
  stable@. Jeff Layton and Jan Kara reviewed patches 1, 3 and 5; nobody
  replied to the selftest patches.
- **4.3** The cover letter credits reports from shaos and says: "All
  three come with selftests." Only the kernel fixes were tagged for
  stable.
- **4.4/4.5** There were no NAKs and no stable discussion of the
  selftests.

## Phase 5: Code semantics

- **5.1–5.3** The new test calls `statmount(2)`, which reaches
  `prepare_kstatmount()`. For any string request, `STATMOUNT_STRING_REQ`
  (fs/namespace.c:6042) covers FS_TYPE, FS_SUBTYPE and MNT_UIDMAP, so
  the call returns EOVERFLOW whenever `bufsize <= sizeof(sm)`.
- **5.4** The fixed bug can be reached by unprivileged users through
  `statmount()`.
- **5.5** Siblings 4/6 and 6/6 cover the other two fixes; they are not
  needed for this one.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6, and it contains the fix the test checks.
- **6.2** `git apply --check` succeeds (rc=0). The only difference from
  upstream's pre-image is `"bfs"` in the `known_fs` list, which is
  outside the hunks. I compiled the patched test against this tree's
  headers with no warnings. On the host kernel, 7.3.4+deb14 (whose base,
  v7.3.4, contains the fix), `unshare -Urm ./statmount_test` gave 18/18
  pass, including "ok 15 statmount string short buffer".
- **6.3** The new test is not already in the tree.

## Phase 7: Subsystem

- **7.1** VFS selftests (`tools/`), so peripheral for runtime but they
  test core VFS.
- **7.2** The area is actively maintained, and 7.3.y already carries
  other new tests that go with fixes (8a62ae988a1c7, d82e7f2084dfe,
  3c470249f35a3).

## Phase 8: Impact and risk

- **8.1** Kernel users are not affected at all. kselftest users and CI
  systems (KernelCI, LKFT) get regression coverage for a fix that is
  already backported.
- **8.2/8.3** No runtime failure mode. The test would only fail if the
  backported fix were missing or regressed, which is its purpose.
- **8.4** Benefit is moderate: it protects a fix to an unprivileged
  write past the user buffer. Risk is close to zero, since only `tools/`
  is touched and the test passes here.

## Phase 9: Synthesis

**For:**
- It is the matching test for a `Cc: stable` fix already in 7.3.y.
- It applies cleanly, compiles and passes on this tree.
- It cannot affect the running kernel.
- 7.3.y already takes regression tests that go with fixes.

**Against:**
- It fixes no bug, so on a strict reading of rule 2 it does not qualify.
- The maintainer did not tag it for stable.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (checked by building and running
   it here).
2. Fixes a real bug: FAIL on its own. It is the test for a backported
   fix.
3. Important issue: PASS indirectly; the covered bug is an unprivileged
   overrun of the user's buffer.
4. Small and contained: PASS (one file, about 60 lines).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

**Exception category:** none formally. It is a test that goes with a
fix, which stable trees routinely take, 7.3.y included.

**Decision:** The fix it covers is in this tree, the test passes here,
and it has no runtime risk. Taking it gives kselftest users on 7.3.y a
way to catch a regression of that fix.

## Verification

- [Phase 1] Parsed tags: only Link: and SoB; the Link: msgid marks it as
  v1 2/6.
- [Phase 2] Read the full diff: one new test function, include, and plan
  count change, all in `statmount_test.c`.
- [Phase 3] `git log -S` / `git show a522c991eb26a`: the fix (upstream
  11eef75006819, `Cc: stable`, `Fixes: e52e97f09fb6`) is in this tree;
  `git describe --contains` gives v7.3.4~240.
- [Phase 3] `git log v7.3..HEAD --grep`: listmount and listns cursor
  fixes present (b399a48c1ee79, d855919d745eb); none of the series
  selftests present.
- [Phase 3] `git show de48f2a93e4f2`: later upstream format fix touches
  different lines; not a follow-up to this commit.
- [Phase 3] Checked headers: `ARRAY_SIZE` in kselftest.h:64; STATMOUNT
  macros in tools/include/uapi/linux/mount.h.
- [Phase 4] `b4 dig -a`: single v1 revision. `b4 dig -m`: 14-message
  thread, applied to vfs.fixes, reviews only on 1/3/5, cover letter tags
  only the kernel fixes for stable, no NAKs.
- [Phase 5] Read `prepare_kstatmount()` (fs/namespace.c:6048-6072) and
  `STATMOUNT_STRING_REQ` (6042): EOVERFLOW for `bufsize <= sizeof(sm)`
  on all three masks the test uses.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check`: rc=0. gcc
  compile of the patched file: no warnings. Run under `unshare -Urm` on
  7.3.4+deb14: 18/18 pass.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests`: 86 selftest
  commits, including test additions that go with fixes.
- UNVERIFIED: that the Debian 7.3.4+deb14 host kernel carries the exact
  a522c991eb26a change (assumed from its v7.3.4 base). The verdict does
  not rest on this; it rests on the code check in Phase 5 and the clean
  apply.

**YES**

 .../filesystems/statmount/statmount_test.c    | 61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/statmount/statmount_test.c b/tools/testing/selftests/filesystems/statmount/statmount_test.c
index 60c2c544db6a4..2947546a93673 100644
--- a/tools/testing/selftests/filesystems/statmount/statmount_test.c
+++ b/tools/testing/selftests/filesystems/statmount/statmount_test.c
@@ -7,6 +7,7 @@
 #include <sched.h>
 #include <fcntl.h>
 #include <sys/param.h>
+#include <sys/mman.h>
 #include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/statfs.h>
@@ -578,6 +579,63 @@ static void test_statmount_string(uint64_t mask, size_t off, const char *name)
 	free(sm);
 }
 
+/*
+ * A string request needs a buffer that is larger than the fixed part of
+ * struct statmount. That's true even if the string turns out to be empty
+ * since the empty string itself is placed past the fixed part.
+ */
+static void test_statmount_string_short_buffer(void)
+{
+	const struct {
+		uint64_t mask;
+		const char *name;
+	} reqs[] = {
+		{ STATMOUNT_FS_TYPE,	"fs type" },
+		{ STATMOUNT_FS_SUBTYPE,	"fs subtype" },
+		{ STATMOUNT_MNT_UIDMAP,	"mount uidmap" },
+	};
+	const size_t sizes[] = { 0, 1, 100, sizeof(struct statmount) - 1,
+				 sizeof(struct statmount) };
+	long page = sysconf(_SC_PAGESIZE);
+	unsigned char *map;
+	size_t i, j;
+	int ret;
+
+	map = mmap(NULL, 2 * page, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (map == MAP_FAILED) {
+		ksft_test_result_fail("mmap: %s\n", strerror(errno));
+		return;
+	}
+
+	/* Anything written past the end of the buffer faults. */
+	if (mprotect(map + page, page, PROT_NONE)) {
+		ksft_test_result_fail("mprotect: %s\n", strerror(errno));
+		goto out;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(reqs); i++) {
+		for (j = 0; j < ARRAY_SIZE(sizes); j++) {
+			/* The buffer ends right at the guard page. */
+			struct statmount *sm = (void *)(map + page - sizes[j]);
+
+			errno = 0;
+			ret = statmount(root_id, 0, 0, reqs[i].mask, sm,
+					sizes[j], 0);
+			if (ret != -1 || errno != EOVERFLOW) {
+				ksft_test_result_fail("statmount %s with %zu byte buffer: %s\n",
+						      reqs[i].name, sizes[j],
+						      ret ? strerror(errno) : "success");
+				goto out;
+			}
+		}
+	}
+
+	ksft_test_result_pass("statmount string short buffer\n");
+out:
+	munmap(map, 2 * page);
+}
+
 static void test_listmount_tree(void)
 {
 	ssize_t res;
@@ -869,7 +927,7 @@ int main(void)
 
 	setup_namespace();
 
-	ksft_set_plan(17);
+	ksft_set_plan(18);
 	test_listmount_empty_root();
 	test_statmount_zero_mask();
 	test_statmount_mnt_basic();
@@ -884,6 +942,7 @@ int main(void)
 	test_statmount_string(all_mask, str_off(mnt_root), "mount root & all");
 	test_statmount_string(all_mask, str_off(mnt_point), "mount point & all");
 	test_statmount_string(all_mask, str_off(fs_type), "fs type & all");
+	test_statmount_string_short_buffer();
 
 	test_listmount_tree();
 	test_statmount_by_fd_unmounted();
-- 
2.53.0

