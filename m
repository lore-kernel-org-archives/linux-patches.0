Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874687;
	b=YWTnAxhFeKNhChCbowRhnSxexW5PuWCpcflCTk/DXXiJnRONuSq5LkmmwkfZ0A+1SS9P
	 ik9kpFcx7x5dlih7zpGm8wnT6nqT/NYb2thhniMiQ6dUKjRnGQ/pxpLsYkPH7Je1SKCuu
	 Dkjrsqg0KocItvzpjEFdOVsnvElcOpGpNS+3YahJqTBvmIwVSNaw6zxBTxyRLxe4yKoiA
	 dCe0V9U8C+jgLqIKH/7pI7cab4kslWXcBjPCS0Z5B2omgrljZu/vPcK9GyBkZ854MPOsI
	 AjM/8MsuOOOTdw8mNST44u2g69+WHFt7oEd5PhSTePBYMnbmtlADiL1Rw/B+YgMbzVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=L4F80McIoXuvbzqDQf/W1viofFeMx/EBB6kceBrMayo=;
	b=qUJoKZIcy+hLZWIKNZ8F/EumwhyxKTlN/OeEFFqRqVrdRhlE+ApRHBfU1XKgGuJ0ePJ/
	 WYVRw4nw3vAPHae3QS1Eyn4H5EjqlMeLSXJlwIOnsqTeksaVGtg9UPPTNdbZs4UyajjXp
	 R1KQWEHZV1ZXlzbKL3D9cmWZHwNxtdebQ/WduZFctExgyUMFxa5MIOeL2pvXsPONb9o6y
	 hOiDTpiNyL61m1NHSRpjM8FodIxtGNR97SzK7M2Vetu+dbeR2TSS6lkpWrtXXVWpp4jem
	 kODmefndoeaTxvSgoi7MuWA+k9aCNc+gBT2rocYkPoV/OO2FkZjzjYU9G7QLyGylNVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHHWqcnJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A65606F9FC;
	Mon, 21 Dec 2026 17:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHHWqcnJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA3711F000E7;
	Mon, 21 Dec 2026 17:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874687;
	bh=L4F80McIoXuvbzqDQf/W1viofFeMx/EBB6kceBrMayo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FHHWqcnJUkHtBTZ/ktH3BY4TOYOoUJZo5oEDLXtwo1MfYm/+CcWv7YrvRMdoUJbPw
	 lTBUDd5YOPZbdd28B9oFIlG+SHTTCjwK5UG58q6GWgrnIYHzHzUIMbI4gkZZXvI7Cm
	 g/qUe6DvhBWGE7eOmHiS43XRoxdeJn2tC9HOapr+uasItaqY79NRudD3+sJsMuePvk
	 KlISzzps/0YrGbdzw7ZOt+8Wut/mJE8N/GoaQXG/bXZfjkR/ErJH/zSPvqRA91OERJ
	 quo7INqxM/4k/ePJV9OsrsEP5hxf4FZUJnN1eRE8DGfl5pZ0PVEl5/c7cLNW+uw4D6
	 0H3V8L9hiBftg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Khorenko <khorenko@virtuozzo.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	shuah@kernel.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeelb@google.com,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH AUTOSEL 7.3] selftests: cgroup: make test_memcg_sock check flushed sock stats
Date: Mon, 21 Dec 2026 12:02:01 -0500
Message-ID: <20261221171316.1184659-806-sashal@kernel.org>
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

From: Konstantin Khorenko <khorenko@virtuozzo.com>

[ Upstream commit eb69e955de7bdea6aa932fc4cce413ca439a4a5d ]

test_memcg_sock compares memory.current with the "sock " entry of
memory.stat. memory.current changes at charge time, "sock " only when
the memcg stats are flushed: by a memory.stat read once enough updates
are pending (MEMCG_CHARGE_BATCH per online CPU), or by a periodic,
deferrable worker. Nothing in the test makes sure a flush happens:

- tcp_client() takes 16 readings right after connect(). If no flush
  lands among them, "sock " reads 0, and the test either passes on
  0 == 0 without checking anything or, once memory.current shows the
  first charge, cannot pass any more and fails:

    not ok 11 test_memcg_sock

- The final check waits 3 seconds for "sock " to drop to 0, counting on
  the deferrable worker, which can run later than that on an idle
  machine.

Make the test cause the flushes instead of waiting for them. Every page
of socket or anonymous memory that comes and goes in the cgroup counts
towards the flush threshold, and MEMCG_FLUSH_BYTES (twice the vmstat error
test_kmem allows for) is enough to cross it. After that much, either
another flush has reset the count or the next memory.stat read flushes.

- tcp_client() sets a small receive buffer before it connects. Only
  the server's socket is charged to the test cgroup, and with a large
  receive window its data moves straight on to the client; with few
  CPUs the client then drains it between reads and "sock " stays near 0.
  A small window keeps the data queued in the server's socket.
- tcp_client() then keeps reading, comparing after every read, until
  "sock " is nonzero and matches memory.current, for up to four times
  MEMCG_FLUSH_BYTES. A comparison can still miss after a flush: one
  that came midway leaves "sock " behind, and memory.current also holds
  the per-CPU charge stock. The budget leaves room for several flushes.
- After the server has exited, the test allocates and frees
  MEMCG_FLUSH_BYTES of anonymous memory in the cgroup and reads "sock ",
  for up to three rounds until it reads 0. The socket memory is
  uncharged before the first round, so any flush that has gone through
  all CPUs since sees "sock " at 0. A flush still running in parallel
  can reset the count before it reaches the CPU that did the uncharge,
  and the read then misses the uncharge. That flush only has to finish
  its walk over the CPUs for the next read to see it, and each round
  gives it the time of another allocation. Three rounds are a margin for
  a flusher that gets rescheduled midway, not a guarantee: nothing
  bounds how long it can be held up.

MEMCG_CHARGE_BATCH goes to cgroup_util.h, and test_kmem's
MAX_VMSTAT_ERROR uses it too.

Assisted-by: LLM
Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Summary

I'd backport this to 7.3.y. It only touches the cgroup selftests, so it
can't break the kernel. It fixes a test in this tree that fails now and
then and often passes without checking anything. The author measured
that on a kernel from just before v7.3 (v7.3-rc7~11). The case against:
it fixes no kernel bug, it went to for-7.4 with no stable Cc, and an
earlier fix for the same flakiness (6360d444ae32) never reached 6.18.y.

## Phase 1: Commit message

- **1.1 Subject:** Record: `selftests: cgroup:`, verb "make … check". It
  makes test_memcg_sock compare memory.current with memory.stat "sock "
  only after the stats have been flushed.
- **1.2 Tags:** Record: `Assisted-by: LLM`, SoB from Konstantin Khorenko
  (author), SoB from Tejun Heo (cgroup maintainer). There is no
  Reported-by, Tested-by, Reviewed-by, Link, Fixes or stable Cc.
- **1.3 Body:** Record:
  - memory.current changes when memory is charged, but "sock " only
    changes when memcg stats are flushed. The test never makes a flush
    happen.
  - `tcp_client()` takes 16 readings right after connect(). It either
    passes vacuously on 0 == 0, or fails with `not ok 11
    test_memcg_sock` once memory.current shows the charge.
  - The final 3-second poll relies on a deferrable worker that can run
    later than that on an idle machine.
  - The fix makes the test cause the flushes itself: a small SO_RCVBUF,
    reading up to 4×MEMCG_FLUSH_BYTES, and up to three rounds of anon
    alloc/free before the final read.
- **1.4 Hidden fix?** Record: it plainly fixes the test. It does not fix
  the kernel.

## Phase 2: Diff

- **2.1 Changes:** Record:
  - `cgroup_util.h`: adds `MEMCG_CHARGE_BATCH 64` (+3 lines).
  - `test_kmem.c`: `MAX_VMSTAT_ERROR` uses the new macro instead of a
    literal 64 (1 line changed).
  - `test_memcontrol.c`: `tcp_client()` and `test_memcg_sock()` change
    (about +30/−20).
  - It is selftests only, about 60 lines in total.
- **2.2 Flow change:** Record:
  - Reads are now limited by a byte budget instead of a fixed 16
    retries, and a pass needs `sock > 0`.
  - The client socket gets SO_RCVBUF = 64K before connect().
  - The final poll (`cg_read_key_long_poll`, 30×100 ms) becomes up to
    three rounds of `alloc_anon(MEMCG_FLUSH_BYTES)` followed by a read
    of "sock ".
- **2.3 Mechanism:** Record: the test was flaky because of timing. The
  new code crosses `memcg_vmstats_needs_flush()`'s threshold on purpose,
  so a memory.stat read flushes. It also stops vacuous 0 == 0 passes.
- **2.4 Quality:** Record:
  - The kernel side is untouched, so no kernel regression is possible.
  - The test itself could still fail in a new way. The author says three
    rounds is "a margin, not a guarantee".
  - On machines with many CPUs and 64K pages, MEMCG_FLUSH_BYTES gets
    large. Mainline has the same behaviour.

## Phase 3: Git history

- **3.1 Blame:** Record:
  - The tcp_client/test_memcg_sock base comes from 5f8f019380b8 (v4.18).
  - The `sock_post` poll comes from 6360d444ae32 ("make test_memcg_sock
    robust against delayed sock stats", v6.19). Both are in this tree.
- **3.2 Fixes tag:** Record: there is none.
- **3.3 Related changes:** Record: this is patch 2/2. Patch 1/2 is
  216a983640bce ("skip test_memcg_sock under cgroup.memory=nosocket"),
  which is not in 7.3.6. Patch 2/2's context includes the
  `memcg_sockets_disabled()` call that 1/2 adds.
- **3.4 Author:** Record: Konstantin Khorenko (Virtuozzo) is a
  contributor, not a maintainer. Tejun applied the patch.
- **3.5 Dependencies:** Record:
  - The patch fails a plain `git apply --check` (context mismatch at the
    nosocket hunk).
  - `git apply --check -3` applies all three files cleanly.
  - It has no functional dependency on 1/2. `alloc_anon()`,
    `cg_read_key_long()` and `cg_run()` all exist in this tree.

## Phase 4: Mailing list

- **4.1 Thread:** Record:
  - b4 dig found the v1 series "[PATCH 0/2] selftests: cgroup: fix the
    flaky and vacuous test_memcg_sock" (2026-10-12). There was only one
    revision.
  - Tejun replied "Applied 1-2 to cgroup/for-7.4." Nobody objected and
    nobody asked for stable.
  - Cover letter data, on a5ebb76233b79 (v7.3-rc7~11), 30 runs each:

    | Kernel | Unpatched passes (vacuous) | Patched passes (vacuous) |
    |---|---|---|
    | debug | 23/30 (19) | 30/30 (0) |
    | release | 30/30 (12) | 30/30 (0) |

    It also passed 30/30 with only 2 CPUs online.
- **4.2 Recipients:** Record: To Tejun, Michal Koutný, Shakeel Butt and
  Johannes Weiner. Cc linux-mm, cgroups and linux-kselftest. No
  Reviewed-by tags were given.
- **4.3 Bug report:** Record: there is no separate report. The failure
  data is in the cover letter.
- **4.4 Related patches:** Record: the series' 1/2 is 216a983640bce. An
  unrelated, unmerged series ("memcg: Batch mod_memcg_state() for
  MEMCG_SOCK") has its own test_memcg_sock deflake. That series is not
  in mainline.
- **4.5 Stable discussion:** Record: a lore search found nothing about
  this commit on stable.

## Phase 5: Semantic analysis

- **5.1 Functions:** Record: `tcp_client()` and `test_memcg_sock()`,
  plus the `MAX_VMSTAT_ERROR` macro.
- **5.2 Callers:** Record: only the test harness calls them
  (`test_memcontrol`).
- **5.3 Kernel behaviour the test relies on:** Record:
  - `memcg_vmstats_needs_flush()` flushes when `stats_updates >
    MEMCG_CHARGE_BATCH * num_online_cpus()`. `MEMCG_CHARGE_BATCH` is
    64U, and `memcg_stat_format()` calls `mem_cgroup_flush_stats()`.
  - This logic is the same in 7.3.6 and origin/master, so the test's
    assumptions hold here.
- **5.4 Reachability:** Record: userspace selftest only.
- **5.5 Similar patterns:** Record: test_kmem's `MAX_VMSTAT_ERROR` uses
  the same batch reasoning. That is why it is updated here.

## Phase 6: Local tree (v7.3.6)

- **6.1 Code present?** Record: yes. The 16-retry loop,
  `MEMCG_SOCKSTAT_WAIT_RETRIES` and `cg_read_key_long_poll` are all at
  the lines the patch changes.
- **6.2 Backport difficulty:** Record: context-only conflict. A 3-way
  apply is clean, and taking 216a983640bce first makes a direct apply
  clean.
- **6.3 Related fixes here?** Record: only 6360d444ae32, the earlier
  partial fix.

## Phase 7: Subsystem

- **7.1 Subsystem:** Record: tools/testing/selftests/cgroup, PERIPHERAL
  (test code).
- **7.2 Activity:** Record: active. No later fix to test_memcontrol.c
  appears in mainline up to 7.4-rc5.

## Phase 8: Impact

- **8.1 Who is affected:** Record: anyone running cgroup selftests on
  7.3.y, such as stable CI and distro validation.
- **8.2 Trigger:** Record: normal test runs, more often on debug kernels
  and idle machines.
- **8.3 Failure mode:** Record: false failures and vacuous passes. The
  test does not do its job. Severity is LOW–MEDIUM, and it does not
  affect kernel users.
- **8.4 Benefit vs. risk:** Record: modest benefit (a reliable test
  result on stable) against essentially zero kernel risk.

## Phase 9: Synthesis

- **For:**
  - It only touches selftests.
  - The test is in this tree and was shown to fail (and pass vacuously)
    on a v7.3-rc7-based kernel.
  - The author measured the fix on that same base.
  - The kernel flush logic it relies on is the same as mainline.
  - It applies cleanly with `-3`.
- **Against:**
  - It fixes no kernel bug.
  - It went to for-7.4 rather than the fixes branch.
  - The earlier similar deflake, 6360d444ae32, is absent from 6.18.y.
  - About 60 lines of test logic change.
- **Stable rules:**
  1. Correct and tested: PASS (author data on a 7.3-rc7 base).
  2. Real bug: PASS (the test is broken), though it is not a kernel bug.
  3. Important: FAIL in the strict sense. Selftest fixes are routinely
     accepted anyway.
  4. Small: PASS.
  5. No new features: PASS.
  6. Applies: PASS with `-3`, or with 216a983640bce.
- **Exception category:** test fix. It is not formally an exception
  category, but such fixes are taken regularly.

**Backport note:** take 216a983640bce first so the patch applies without
fuzz, or let `git am -3` resolve the context.

## Verification

- [Phase 1] Read the full commit eb69e955de7bd on origin/master: SoBs
  from Khorenko and Tejun, `Assisted-by: LLM`, no other tags.
- [Phase 2] Read the diff: changes are limited to the three selftest
  files.
- [Phase 3] `git blame`: the base is from 5f8f019380b8 (v4.18) and the
  poll from 6360d444ae32 (next-20251219, v6.19). Both are in this tree.
- [Phase 3] `merge-base --is-ancestor`: eb69e955de7bd and 216a983640bce
  are both missing from HEAD.
- [Phase 3] `git apply --check` fails at the `memcg_sockets_disabled()`
  context. `git apply --check -3` applies cleanly.
- [Phase 3] `git log eb69e955de7bd..origin/master` shows no follow-up to
  test_memcontrol.c.
- [Phase 4] `b4 dig -a`: one v1 series, 2 patches. Thread mbox: cover
  letter with the 30-run data, and Tejun's "Applied 1-2 to
  cgroup/for-7.4" with no stable request.
- [Phase 4] `git describe --contains a5ebb76233b79` gives v7.3-rc7~11,
  the base the author tested on.
- [Phase 4] lei search for test_memcg_sock since 2026-10-01: no stable
  thread, only this series and the unmerged MEMCG_SOCK batching series.
- [Phase 5] 7.3.6 `mm/memcontrol.c`: `memcg_vmstats_needs_flush()`
  threshold is `MEMCG_CHARGE_BATCH * num_online_cpus()`, and
  `memcg_stat_format()` flushes. The same function exists in
  origin/master.
- [Phase 5] `include/linux/memcontrol.h:336` has `MEMCG_CHARGE_BATCH
  64U`, which matches the userspace copy.
- [Phase 6] `git describe HEAD` is v7.3.6. The code being changed is at
  test_memcontrol.c:25, :1336, :1369 and :1462, and test_kmem.c:27.
- [Phase 6] presence.sh 6360d444ae32 on 6.18: ABSENT, so the earlier
  deflake was not taken there.
- UNVERIFIED: I did not run the patched test on 7.3.6 myself; the only
  evidence it works here is the author's runs on v7.3-rc7~11.

**YES**

 .../cgroup/lib/include/cgroup_util.h          |  3 ++
 tools/testing/selftests/cgroup/test_kmem.c    |  2 +-
 .../selftests/cgroup/test_memcontrol.c        | 47 +++++++++++--------
 3 files changed, 31 insertions(+), 21 deletions(-)

diff --git a/tools/testing/selftests/cgroup/lib/include/cgroup_util.h b/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
index 5d39c709ac7a4..5307f3bf32a09 100644
--- a/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
+++ b/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
@@ -21,6 +21,9 @@
 
 #define DEFAULT_WAIT_INTERVAL_US (100 * 1000) /* 100 ms */
 
+/* from include/linux/memcontrol.h, which userspace cannot include */
+#define MEMCG_CHARGE_BATCH	64
+
 /*
  * Checks if two given values differ by less than err% of their sum.
  */
diff --git a/tools/testing/selftests/cgroup/test_kmem.c b/tools/testing/selftests/cgroup/test_kmem.c
index 437f2d35f205e..30af47ad69793 100644
--- a/tools/testing/selftests/cgroup/test_kmem.c
+++ b/tools/testing/selftests/cgroup/test_kmem.c
@@ -24,7 +24,7 @@
  * the maximum discrepancy between charge and vmstat entries is number
  * of cpus multiplied by 64 pages.
  */
-#define MAX_VMSTAT_ERROR (sysconf(_SC_PAGESIZE) * 64 * get_nprocs())
+#define MAX_VMSTAT_ERROR (sysconf(_SC_PAGESIZE) * MEMCG_CHARGE_BATCH * get_nprocs())
 
 #define KMEM_DEAD_WAIT_RETRIES        80
 
diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 6a969b4366478..eae511655195c 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -18,11 +18,14 @@
 #include <netdb.h>
 #include <errno.h>
 #include <sys/mman.h>
+#include <sys/sysinfo.h>
 
 #include "kselftest.h"
 #include "cgroup_util.h"
 
-#define MEMCG_SOCKSTAT_WAIT_RETRIES        30
+/* enough page updates for a memory.stat read to flush, see MAX_VMSTAT_ERROR in test_kmem.c */
+#define MEMCG_FLUSH_BYTES	\
+	(2 * sysconf(_SC_PAGESIZE) * MEMCG_CHARGE_BATCH * get_nprocs())
 
 static bool has_localevents;
 static bool has_recursiveprot;
@@ -1333,7 +1336,8 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	const char server[] = "localhost";
 	struct addrinfo *ai;
 	char servport[6];
-	int retries = 0x10; /* nice round number */
+	long budget = 4 * MEMCG_FLUSH_BYTES;
+	int rcvbuf = 64 * 1024;
 	int sk, ret;
 	long allocated;
 
@@ -1347,17 +1351,25 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	if (sk < 0)
 		goto free_ainfo;
 
+	/* keep the data in the server's socket, the one charged to the cgroup */
+	ret = setsockopt(sk, SOL_SOCKET, SO_RCVBUF, &rcvbuf, sizeof(rcvbuf));
+	if (ret < 0)
+		goto close_sk;
+
 	ret = connect(sk, ai->ai_addr, ai->ai_addrlen);
 	if (ret < 0)
 		goto close_sk;
 
 	ret = KSFT_FAIL;
-	while (retries--) {
+	while (budget > 0) {
 		uint8_t buf[0x100000];
 		long current, sock;
+		ssize_t len;
 
-		if (read(sk, buf, sizeof(buf)) <= 0)
+		len = read(sk, buf, sizeof(buf));
+		if (len <= 0)
 			goto close_sk;
+		budget -= len;
 
 		current = cg_read_long(cgroup, "memory.current");
 		sock = cg_read_key_long(cgroup, "memory.stat", "sock ");
@@ -1366,7 +1378,7 @@ static int tcp_client(const char *cgroup, unsigned short port)
 			goto close_sk;
 
 		/* exclude the memory not related to socket connection */
-		if (values_close(current - allocated, sock, 10)) {
+		if (sock > 0 && values_close(current - allocated, sock, 10)) {
 			ret = KSFT_PASS;
 			break;
 		}
@@ -1411,6 +1423,7 @@ static int test_memcg_sock(const char *root)
 	unsigned short port;
 	char *memcg;
 	long sock_post = -1;
+	int flush_rounds = 3;
 
 	if (memcg_sockets_disabled())
 		return KSFT_SKIP;
@@ -1468,21 +1481,15 @@ static int test_memcg_sock(const char *root)
 	if (cg_read_long(memcg, "memory.current") < 0)
 		goto cleanup;
 
-	/*
-	 * memory.stat is updated asynchronously via the memcg rstat
-	 * flushing worker, which runs periodically (every 2 seconds,
-	 * see FLUSH_TIME). On a busy system, the "sock " counter may
-	 * stay non-zero for a short period of time after the TCP
-	 * connection is closed and all socket memory has been
-	 * uncharged.
-	 *
-	 * Poll memory.stat for up to 3 seconds (~FLUSH_TIME plus some
-	 * scheduling slack) and require that the "sock " counter
-	 * eventually drops to zero.
-	 */
-	sock_post = cg_read_key_long_poll(memcg, "memory.stat", "sock ", 0,
-					 MEMCG_SOCKSTAT_WAIT_RETRIES,
-					 DEFAULT_WAIT_INTERVAL_US);
+	/* the uncharge is done, but a flush still walking the CPUs can hide it from a read */
+	while (flush_rounds--) {
+		if (cg_run(memcg, alloc_anon, (void *)MEMCG_FLUSH_BYTES))
+			goto cleanup;
+
+		sock_post = cg_read_key_long(memcg, "memory.stat", "sock ");
+		if (!sock_post)
+			break;
+	}
 	if (sock_post)
 		goto cleanup;
 
-- 
2.53.0

