Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874561;
	b=m+uYNkNWZOswxVgh1j4w3hCbwYwNiEIIlTNquUzVqNyVsR1QzCNJCbGEfUz5cmwQAfH+
	 askBu2K+w0mXroBaVUtaVgrkN1QtDYtO5SmFsOrb8h6NJjjJw06ONuNhZ95ZL1uGQoprB
	 VyJ8Z9H6/LXGSSKqxi0g2BfFr5iCEtO8T3JR+BkyhG8aYsM0sJMhlH7oPyDg7J/ySQWbK
	 cOx73QHpjnkxWScvHB1PZYOOykUclsuxC80Yuwdwz+1BEzcYdU8TQtr1Tmia6TBkEzElt
	 UMle73pJ2O9DJrGfpkcyfQj9Ofx4qLeie8pZ8F33wH7PgyPJH0xmiKGqEtfuX9b1UZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=h2PJD9qpmU3tWudwNYhibAW0DmRA51cso/VPn+6MUl0=;
	b=Gu5slHcBz5bdiPY9yrHhbWhVv7mJybPtFDNYOhHeAwuP4X0ul6XwcloH7CjTGMB5D4EO
	 xbyqurL2LSgxluxvD5rTIY20dpgvDfKwpCLRBuiYIodGlUOuTN8ktOqxznBNQ5MNSiiyi
	 DURM2M619HYwrkG2CVo+qotLxNZSgLERXKbpgRbSWzjKGXpLKCAtCvkLICkq9GpcjDp46
	 2AqXuhSdW/H4ArN0S37dOhkLtSRpr3NXwVFSy6qO/ecexMD9NqOpuls7AbXvrhoAuO+Zy
	 oPzBfvQnCnHrWY2vGquqj9A5xiSqVVAnHGcbFsQIxMAiRWgbCnNwq/k3NR9b6fbsAQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jS8Iy/cT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C08612A716;
	Mon, 21 Dec 2026 17:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jS8Iy/cT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C558E1F00AE8;
	Mon, 21 Dec 2026 17:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874561;
	bh=h2PJD9qpmU3tWudwNYhibAW0DmRA51cso/VPn+6MUl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jS8Iy/cTxYHmJmyXIPZJeXXh9837e5dcziZ0ATW3SAktQbRpZEU9Y9QSIbiJ5+mUU
	 +6eeGV3rHBfK0KPRQ4dnbs4dxBteZ6+eGW94zh5QnoFPvi7hMpZU3qYrcD4UtyJOCz
	 3I4mbNPjUoBswonh5TLXwqsVLy2KVdMkmC3OBFIjFt4iYAsapyO9aNafeu+Bl1xmh1
	 0pldYqREnA3/4ZlVAEm6CH3W+QdvmSbsLZVuzNzxSj7nSoxnRIKgScx4E3PN3iX038
	 qF4leu8X/SIUNA5j21oSTx5YnnDw1VGnvYSx2kj6AFxpCG2//IADDDmOqbWa6ts/Qj
	 G4gtMnoy62o1A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shaojie Sun <sunshaojie@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	shuah@kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/cgroup: read the entire file in read_text()
Date: Mon, 21 Dec 2026 12:00:51 -0500
Message-ID: <20261221171316.1184659-736-sashal@kernel.org>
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

From: Shaojie Sun <sunshaojie@kylinos.cn>

[ Upstream commit 47f4cdbc14247502479bdde4511022c16d91eed4 ]

read_text() issues a single read(2) and returns whatever it got, so a
caller that asks for a whole file silently gets a prefix of it instead.
For a seq_file larger than one page it never gets more than that prefix:
seq_read_iter() copies out at most one internal PAGE_SIZE buffer per call
and leaves the rest for the next read(2), no matter how much room the
caller's buffer has.

/proc/self/mounts is one of those files, so cg_find_root() only ever sees
the first 4K of the mount table.  On a machine with ~80 mounts the cgroup2
entry already sits past that limit: the file is 7177 bytes, the single
read(2) into the 40K buffer in cg_find_root() returns 4035 bytes, and the
cgroup2 line starts at offset 4953.  cg_find_root() then fails, and every
test that calls cg_find_unified_root() -- test_core, test_cpu, test_cpuset,
test_freezer, test_hugetlb_memcg, test_kill, test_kmem, test_memcontrol,
test_pids and test_zswap -- exits with SKIP "cgroup v2 isn't mounted"
without running a single test.

proc_mount_contains() searches only that same prefix, so a mount option
listed later in /proc/mounts is reported as absent, which is what the
probes in test_memcontrol and test_hugetlb_memcg are based on.

Read until the buffer is full or EOF instead.  A partial read is still
possible when max_len is too small, so callers that deliberately read a
prefix, such as cg_read_strcmp(), keep working.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `47f4cdbc14247` to the checked-out v7.3.6 tree.** I
reproduced the false mount lookup with the local selftest code. Given a
5,580-byte mount table with cgroup2 at offset 5,510, the original helper
missed both the mount and its `memory_recursiveprot` option. The
candidate found both. It applies cleanly, and all ten local cgroup test
binaries built against it.

I also recommend taking companion commit `94e32742e8199` immediately
afterward. The reader fix works independently, but it can now reach the
caller’s 40 KiB limit and stop partway through a mount entry. The
companion makes the local parser handle that case and applies cleanly
after this candidate.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests/cgroup`. The action is “read.”
  The intent is to keep reading after a successful short read until EOF
  or the caller’s buffer limit.
- **1.2 Record:** The complete trailers are `Signed-off-by: Shaojie Sun
  <sunshaojie@kylinos.cn>` and `Signed-off-by: Tejun Heo
  <tj@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
  `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers.
- **1.3 Record:** The author measured 4,035 bytes on the first read of a
  7,177-byte mount table, with cgroup2 at offset 4,953. The reported
  symptoms were false cgroup-v2 skips and missed mount options. The
  message gives no affected kernel version. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/09/21/1749)
- **1.4 Record:** This is an explicit correctness fix. The short read
  succeeds, so callers receive a valid-looking string and have no
  indication that more records were available.

### Phase 2 — Diff

- **2.1 Record:** One hunk in one function, `read_text()`, in
  `tools/testing/selftests/cgroup/lib/cgroup_util.c`. The diff adds 29
  lines and removes six.
- **2.2 Record:** Previously, the helper opened the file, read once,
  terminated the returned prefix, and closed the descriptor. The new
  loop appends each successful read, retries `EINTR`, stops at EOF or
  `max_len - 1`, and NUL-terminates on success. A hard read error is
  saved before `close()` and returned as negative errno.
- **2.3 Record:** The bug is treating a short read as EOF. The local
  proc mounts implementation uses `seq_read_iter()`. One qualification
  to the commit message matters: its internal buffer starts at
  `PAGE_SIZE` and can grow for a large record. The fix relies only on
  the verified fact that a read can return before EOF. [Proc mounts
  operations](/home/sasha/linux-cve/fs/proc_namespace.c:313) · [Sequence
  reader](/home/sasha/linux-cve/fs/seq_file.c:209)
- **2.4 Record:** The loop preserves bounded prefix reads, including the
  one-character zswap reads. Focused tests passed for EOF, small
  buffers, interruption, and hard errors. The remaining regression risk
  is in the mount parser when the destination fills mid-entry.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the single `read()` to Roman
  Gushchin’s `84092dbcf9017`, which also used the helper to locate the
  unified root. Ancestry checks place it in v4.18-rc1 and v4.18, after
  v4.17. It is an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. I inspected the
  introducing commit identified by blame directly.
- **3.3 Record:** Relevant local history includes `6c26df84e1f2f` for
  negative errno returns, `2c754a84ff16a` for the library move, and
  `e32e6f02168f2` for empty-string comparison. The single-read
  implementation survived those changes. The candidate was submitted as
  patch 1 of 2.
- **3.4 Record:** Shaojie Sun previously contributed local selftest
  changes `2d19207f3fc8e`, `44f57a2b1b9fa`, and `77bc7e952f660`.
  `MAINTAINERS` lists the committer, Tejun Heo, as a cgroup maintainer.
  [Cgroup maintainers](/home/sasha/linux-cve/MAINTAINERS:6646)
- **3.5 Record:** The reader needs no earlier prerequisite. Its upstream
  parent and local `HEAD` have the identical file blob, `2596c12cd8645`.
  The parser fix is a subsequent commit whose parent is this candidate.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched patch 1/2 by exact patch ID. `b4 dig
  -a` found v1, dated September 21, 2026. The retrieved four-message
  thread contains the cover letter, both patches, and Tejun Heo’s
  acceptance of both. It contains no objection, requested revision, or
  stable nomination. [Original thread](https://lore.kernel.org/all/20260
  921131556.444661-2-sunshaojie@kylinos.cn/) · [Maintainer reply](https:
  //lore.kernel.org/all/150a0e69f95d9271881d840ad309f944@kernel.org/)
- **4.2 Record:** `b4 dig -w` confirmed that Tejun Heo, Johannes Weiner,
  Michal Koutný, Shuah Khan, and the cgroups, linux-kselftest, and
  linux-kernel lists were included. Tejun’s reply establishes maintainer
  acceptance. The thread supplies no independent `Tested-by`.
- **4.3 Record:** The author’s cover letter provides the machine
  measurements and reports that `test_kill` went from skipping to
  announcing a four-test plan. That establishes restored test execution
  on the reported setup. The number of other affected users is unknown.
  [Author’s test report](https://lists.openwall.net/linux-
  kernel/2026/09/21/1837)
- **4.4 Record:** Patch 2/2, `94e32742e8199`, checks for missing mount
  fields before the parser uses them. This covers a table that exceeds
  the destination even after short reads are handled. [Companion
  patch](https://lists.openwall.net/linux-kernel/2026/09/21/1810)
- **4.5 Record:** I found no stable-specific discussion in the retrieved
  thread or indexed search results. Direct stable-archive queries
  returned HTTP 403/404, so the wider stable-list history remains
  unverified and carries no weight in the decision.

### Phase 5 — Code semantics

- **5.1 Record:** `read_text()` is the only modified function.
- **5.2 Record:** Its direct local callers are `cg_read()`,
  `cg_find_root()`, `proc_mount_contains()`, `cgroup_feature()`,
  `proc_read_text()`, `is_swap_enabled()`, `zswap_shrinker_enabled()`,
  and `check_zswap_enabled()`. These run in userspace test processes.
  [Shared helper](/home/sasha/linux-
  cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:25)
- **5.3 Record:** The helper calls `open()`, `read()`, and `close()`.
  The change adds no allocation, locking, or kernel interface.
- **5.4 Record:** Ten cgroup binaries call `cg_find_unified_root()`,
  which calls `cg_find_root()`, which reads `/proc/self/mounts`. Nine
  have a direct skip at that check. **`test_core` is the local
  exception**: it first attempts a named v1 hierarchy, so loss of v2
  coverage need not skip the whole binary. `test_memcontrol` and
  `test_hugetlb_memcg` also inspect mount options. KVM’s access-tracking
  test reaches the same parser through `cg_find_controller_root()` on
  its LRU-generation path. [Core fallback](/home/sasha/linux-
  cve/tools/testing/selftests/cgroup/test_core.c:922) · [Memory option
  probes](/home/sasha/linux-
  cve/tools/testing/selftests/cgroup/test_memcontrol.c:1815) · [KVM
  caller](/home/sasha/linux-
  cve/tools/testing/selftests/kvm/access_tracking_perf_test.c:573)
- **5.5 Record:** `test_core` already loops over short reads in
  `touch_anon()`. The sched_ext selftests have a separate single-read
  helper used by `file_read_long()` with a 128-byte buffer. I found no
  corresponding mount-table lookup in that helper. [Cgroup read
  loop](/home/sasha/linux-
  cve/tools/testing/selftests/cgroup/test_core.c:28) · [sched_ext
  helper](/home/sasha/linux-
  cve/tools/testing/selftests/sched_ext/util.c:14)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, the Makefile
  reports `7.3.6`, and `HEAD` is `1a0388846138e`. The checkout still
  contains the single read at line 34. [Local
  implementation](/home/sasha/linux-
  cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:34)
- **6.2 Record:** `git apply --check --verbose` passed against the
  checkout. No path or content adjustment is required. The companion
  also passed a zero-fuzz dry run after the candidate.
- **6.3 Record:** Path-limited history and direct source inspection
  found no equivalent reader fix. The local parser also lacks the
  companion’s field checks. Neither upstream commit is an ancestor of
  this `HEAD`.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT for cgroup validation.** The changed
  source builds into userspace selftests. Its shared use gives one
  failed discovery check a broad effect across the suite.
- **7.2 Record:** The latest 20 local commits touching the cgroup
  selftest directory include cpuset and zswap fixes. The subsystem is
  active, while blame dates this particular defect to 2018.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are people and CI systems running these
  selftests, particularly on mount namespaces where the relevant record
  appears late.
- **8.2 Record:** The trigger is a successful short read ending before
  the needed mount or option. It depends on mount-table layout. I
  exercised the lookup as UID 1000. On the host’s real
  `/proc/self/mounts`, the original helper read 4,044 of 4,974 bytes.
  The host’s cgroup2 entry was inside that first chunk, so I used a
  controlled late-entry table to verify the false lookup separately.
- **8.3 Record:** **MEDIUM severity.** A mounted hierarchy can be
  reported absent, entire test binaries can skip, and memory tests can
  use incorrect option information. The demonstrated impact is lost or
  misleading validation coverage.
- **8.4 Record:** **High benefit for affected test runs, low
  implementation risk.** The candidate recovered both the root and the
  option in the controlled test. The root and option buffers still hold
  at most 40,959 and 16,383 data bytes respectively. The companion
  addresses incomplete fields at the root buffer boundary. [Root buffer
  and parser](/home/sasha/linux-
  cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:262) · [Option
  buffer](/home/sasha/linux-
  cve/tools/testing/selftests/cgroup/lib/cgroup_util.c:553)

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a measured failure,
  independent before-and-after verification, ten successful binary
  builds, an exact preimage match, and maintainer acceptance. The main
  concern is the fixed-capacity parser boundary. Wider deployment
  frequency and independent full-suite runtime results remain unknown.
- **9.2 Record:** The local rules admit a demonstrated user-bothering
  bug, including failures outside the named crash and corruption
  examples. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The bounded loop passed live-
file and controlled short-read tests. The author also tested
`test_kill`. |
| Fixes a real bug affecting users | PASS | The same root and option
queries failed before the patch and succeeded afterward. |
| Important issue | PASS | Medium-severity loss of cgroup validation,
including whole-binary false skips. |
| Small and contained | PASS | One function, one file, 29 additions and
six deletions. |
| No new features or APIs | PASS | The existing helper signature and
caller-supplied bounds are preserved. |
| Applies to the local tree | PASS | Identical preimage, successful
apply check, and successful selftest builds. |

- **9.3 Record:** No device-ID, quirk, DT, build, or documentation
  exception is needed. This is a functional selftest fix.
- **9.4 Record:** Include the candidate in v7.3.6’s stable series. Its
  independent benefit is demonstrated, and the follow-up for the
  remaining parser boundary is available and directly applicable.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject on a named upstream ref. Read the full commit
body, author, committer, and both trailers with `git show`. |
| 2 | Inspected the patch, `--numstat`, `git diff --check`, the local
proc mounts operations, and `seq_read_iter()` allocation and fill paths.
Confirmed the single hunk and the short-read mechanism. |
| 3 | Ran line-limited blame, inspected the original file, checked
release ancestry, and searched path-limited file and author history.
Compared blob IDs and checked the companion’s parent. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read all
four archived messages and cross-checked the original submission and
cover letter against a second archive. An additional newer-revision
lookup returned HTTP 503. The stable-archive failures are recorded in
4.5. |
| 5 | Searched call sites and read the helper bodies, ten test startup
paths, KVM caller, option probes, and sibling read patterns. Confirmed
the `test_core` fallback. |
| 6 | Checked the tag, Makefile, `HEAD`, local file history, ancestry,
and apply results. The companion dry run passed after correcting the
path-strip level for the temporary source layout. |
| 7 | Checked `MAINTAINERS`, the selftest Makefiles, and the latest 20
path-limited subsystem commits. |
| 8 | Compiled both helper versions. Compared their live procfs output
with a read-to-EOF reference, then tested a controlled late mount and
option. Verified prefix reads, NUL termination, empty input, open
failure, `EINTR` retry, and a hard error after partial progress. All
focused checks passed. |
| 9 | Built all ten local cgroup test binaries with the candidate and
checked the local stable rules. Full runtime execution of all ten
binaries was **unverified**. The focused tests used userspace code from
this checkout on the host kernel. |

**YES**

 .../selftests/cgroup/lib/cgroup_util.c        | 35 +++++++++++++++----
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/cgroup/lib/cgroup_util.c b/tools/testing/selftests/cgroup/lib/cgroup_util.c
index 2596c12cd8645..65cd85c467bb5 100644
--- a/tools/testing/selftests/cgroup/lib/cgroup_util.c
+++ b/tools/testing/selftests/cgroup/lib/cgroup_util.c
@@ -24,20 +24,43 @@ bool cg_test_v1_named;
 /* Returns read len on success, or -errno on failure. */
 ssize_t read_text(const char *path, char *buf, size_t max_len)
 {
-	ssize_t len;
+	size_t total = 0;
+	ssize_t len, ret;
 	int fd;
 
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		return -errno;
 
-	len = read(fd, buf, max_len - 1);
-
-	if (len >= 0)
-		buf[len] = 0;
+	/*
+	 * A single read() is not enough.  procfs and sysfs are backed by
+	 * seq_file, and seq_read_iter() copies out at most one internal
+	 * buffer (PAGE_SIZE) per call, leaving the rest for the next read().
+	 * Reading only once therefore silently drops everything past the
+	 * first page, no matter how big the caller's buffer is.
+	 *
+	 * Loop until the buffer is full or EOF.  A full buffer still means
+	 * the file may be longer than max_len, but that is now limited by
+	 * the caller's buffer rather than by a page of seq_file output.
+	 */
+	while (total < max_len - 1) {
+		len = read(fd, buf + total, max_len - 1 - total);
+		if (len < 0) {
+			if (errno == EINTR)
+				continue;
+			ret = -errno;
+			goto out;
+		}
+		if (!len)
+			break;
+		total += len;
+	}
 
+	buf[total] = 0;
+	ret = total;
+out:
 	close(fd);
-	return len < 0 ? -errno : len;
+	return ret;
 }
 
 /* Returns written len on success, or -errno on failure. */
-- 
2.53.0

