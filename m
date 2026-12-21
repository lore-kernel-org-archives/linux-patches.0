Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873567;
	b=EoLKM6OaeQqJYRoWlflYnchzT7pyg7gfJvUHOGMZazc3WotzC28aKhk2GyVDc5S0K6nt
	 DHwD14Xnt5eDf+eOIeSXvUwF1TRItrgHGfD0VfAM0Hr9tbC3hrBtfv1V6EAKbVjAy2poj
	 1wZbL8L6inz//4BUOS1I9fFDYGAqDM6QknO3+VUqN6s4B9Co0yN5RVmyJ+8VNV7C7psE3
	 Vsx5Gz6/Bv64/IlnEJ/LTlRZVRmbsI0Oio7XTB6p6aXSUdV7dVM7NeDECJUcoignGXaiR
	 9gsbRoYN+jaUR6okWCLjaT6T8+NJHSpusu7Onuznq1iwyl7yOpfb23R/Xw93cTMJcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MM0cG6aRRyHb/QiepqXLzLUHsa9o4x8qbTfwr6E9vio=;
	b=xWpTHSzWiR2hO2QH/b+XyxcVAq14dFEvh9JZjyWtgTx3552NDKuUOa5zSbExPtgXbKSn
	 zCrFySfGAEa+ouRM/78cgPpIrNtfOHZgqZlV143mUPQ5mYKMufG3nmJNZn3cvhCzchmCL
	 zo6WMH2NXDkLsEREsPMahMpseLVKEsJImTcWXYOPBmUDwBdgDHL/tW2psGKIzUiDaC0Ch
	 EL3GU8FnC/A+/Hk6/hoHajAI6mABd2Ck0Qe2hVzbrTVlUyxQK2OIXqhU8F589ELMZNBzU
	 LzgIneYaDGOsJ5B6Y5LD+Sn5NGfTXppFWkiuNyhSfZB4IkrNXlukpfvO3phWumAnyuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBHMmGcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF6A606CB9E;
	Mon, 21 Dec 2026 17:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBHMmGcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23FB1F000E8;
	Mon, 21 Dec 2026 17:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873566;
	bh=MM0cG6aRRyHb/QiepqXLzLUHsa9o4x8qbTfwr6E9vio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lBHMmGcqdjtG5z40mTSaAxMgaivSJMtUDiegUdLcmETPc+BoB+GSbjKImGCkwdNDD
	 AWonPFGaQLmwbqcVHzCax8qbSD6KrDz31FlsK6ZH5efxWOgRMZhv0ZRaX/YgCpp1Vs
	 4KWW5tpvgm2SraqYoDLuYovH8muM/22a1hQgkh6CBedEvbWbwpt4eFCCWb1QSUHB+f
	 WPrGBOLObWa7165p31Z3CB+2FOWoLegoRIKXyHPCXr5J6AmpEUvG7v6Fw4kbJCL//g
	 jPwjIq13UmUe7PepE92uxbzj8Geehqu4bNJjHhsk93bJxCfJDubgrmZOUjbFzYMpIl
	 +DTVT9O6ebf7Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] memcg: make MEMCG select BLK_CGROUP
Date: Mon, 21 Dec 2026 11:51:53 -0500
Message-ID: <20261221171316.1184659-198-sashal@kernel.org>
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

[ Upstream commit 7693e1350b06191143724da742559fb47211348e ]

Memcg reclaim only relies on writeback throttling if
writeback_throttling_sane() does. Since commit 97c9341f7271 ("mm:
vmscan: disable memcg direct reclaim stalling if cgroup writeback
support is in use") that's the case if the memory controller is on the
default hierarchy and CONFIG_CGROUP_WRITEBACK is set. Otherwise
shrink_folio_list() sleeps in folio_wait_writeback() for a folio that
is under writeback and already marked for reclaim if the allocation may
enter the filesystem.

CONFIG_CGROUP_WRITEBACK is enabled whenever CONFIG_MEMCG and
CONFIG_BLK_CGROUP are. So with CONFIG_MEMCG=y and CONFIG_BLK_CGROUP=n
memcg reclaim on cgroup v2 waits for writeback just like it does on
cgroup v1.

That wait can deadlock against freezing a filesystem. Loop takes freeze
protection on the backing filesystem for its writes. A task in the
middle of a write() to the backing filesystem holds freeze protection
as well.

If that task enters memcg reclaim it can end up waiting for writeback of
a folio that belongs to a filesystem on the loop device. If a freeze of
the backing filesystem is pending the loop worker blocks when it tries
to write that folio out. And the freeze waits for the task in reclaim to
drop its freeze protection. The same applies to other drivers that serve
block I/O by writing to a file on a local filesystem and take freeze
protection for it, e.g., the scsi target's fileio backend.

Make CONFIG_MEMCG select CONFIG_BLK_CGROUP if CONFIG_BLOCK is set. Then
CONFIG_CGROUP_WRITEBACK is always enabled together with memcg and memcg
reclaim on cgroup v2 doesn't sleep in folio_wait_writeback() anymore.
a
Without CONFIG_BLOCK there are no block devices that could deadlock
like this.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7693e1350b06` to the checked-out v7.3.6 tree.** This tree
permits a configuration in which cgroup v2 memory reclaim can wait
indefinitely for writeback while holding a filesystem freeze lock. The
patch removes that wait by enabling the existing cgroup-writeback path.
It applies cleanly, and local Kconfig tests confirmed the intended
change. [Local Kconfig](/home/sasha/linux-cve/init/Kconfig:1090) ·
[Reclaim decision](/home/sasha/linux-cve/mm/vmscan.c:1197)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `memcg`, action “make … select.” The stated
  intent is to make the memory controller select the block I/O
  controller when block support is enabled.
- **1.2 Record:** The complete trailers are `Signed-off-by: Christian
  Brauner (Amutable) <brauner@kernel.org>`, `Acked-by: Shakeel Butt
  <shakeel.butt@linux.dev>`, and `Signed-off-by: Tejun Heo
  <tj@kernel.org>`. There is no `Fixes:`, `Reported-by:`, `Tested-by:`,
  `Reviewed-by:`, `Link:`, or stable `Cc:` trailer. [Upstream commit](ht
  tps://linux.googlesource.com/linux/kernel/git/torvalds/linux.git/%2B/7
  693e1350b06191143724da742559fb47211348e)
- **1.3 Record:** The author describes a circular wait. A writer holds
  freeze protection while reclaim waits for a folio. Completing that
  folio’s writeback needs a loop worker to acquire freeze protection on
  the same backing filesystem. The pending freeze waits for the original
  writer. The message identifies `97c9341f7271` as the historical
  reclaim change and supplies no affected release number or crash trace.
- **1.4 Record:** The subject describes a configuration dependency. The
  body explicitly identifies the user-visible bug as a filesystem freeze
  and writes that can hang indefinitely.

### Phase 2 — Diff

- **2.1 Record:** `init/Kconfig`, **+1/−0**, one hunk in `config MEMCG`.
  No C function changes.
- **2.2 Record:** Before the patch, `MEMCG=y` and `BLOCK=y` permit
  `BLK_CGROUP=n`, which disables `CGROUP_WRITEBACK`. The added `select
  BLK_CGROUP if BLOCK` makes both symbols resolve to `y` in that
  configuration. [Local symbol definitions](/home/sasha/linux-
  cve/init/Kconfig:1130)
- **2.3 Record:** This fixes a deadlock caused by configuration-
  dependent reclaim behavior. With cgroup writeback compiled in and
  memory on the default hierarchy, `writeback_throttling_sane()` returns
  true. `shrink_folio_list()` then takes the branch that continues
  scanning before it can reach `folio_wait_writeback()`.
  [Predicate](/home/sasha/linux-cve/mm/vmscan.c:240) · [Wait
  site](/home/sasha/linux-cve/mm/vmscan.c:1223)
- **2.4 Record:** The `if BLOCK` condition satisfies `BLK_CGROUP`’s own
  dependency. The main regression consideration is that builds which
  previously omitted the I/O controller now compile `blk-cgroup.o`,
  register the existing `io` controller, and enable cgroup writeback.
  That is a real change for deliberately minimal builds. [Block build
  rule](/home/sasha/linux-cve/block/Makefile:19) · [Controller
  registration](/home/sasha/linux-cve/include/linux/cgroup_subsys.h:24)

### Phase 3 — Git history

- **3.1 Record:** `e62e384e9da8` introduced the memcg writeback wait in
  v3.6. `97c9341f7271` introduced the cgroup-writeback exception in
  v4.2. Local blame traces the compile-time guard to that commit. For
  loop, `39d86db34e41` restored write freeze protection in v6.16 and
  explains that an earlier buffered path already took it. These dates
  establish the history of the components; the first release with the
  complete deadlock remains unverified.
- **3.2 Record:** There is no `Fixes:` target. I followed the body’s
  reference to `97c9341f7271` and verified it is an ancestor of local
  `HEAD`. Its diff deliberately preserves direct reclaim stalls when
  cgroup-aware writeback is unavailable.
- **3.3 Record:** The local and candidate-side `init/Kconfig` histories
  show no companion change needed for this hunk. The candidate’s
  immediate parent changes cpuset, and the preceding Kconfig history
  contains unrelated changes.
- **3.4 Record:** Christian Brauner is a listed VFS maintainer and has
  prior cgroup work, including `b66c7af4d86d`. Shakeel Butt is a listed
  memcg maintainer. Tejun Heo is a listed cgroup and block-I/O
  controller maintainer. [VFS maintainers](/home/sasha/linux-
  cve/MAINTAINERS:10061) · [Cgroup maintainers](/home/sasha/linux-
  cve/MAINTAINERS:6646) · [Memcg maintainers](/home/sasha/linux-
  cve/MAINTAINERS:6700)
- **3.5 Record:** All three Kconfig symbols and the runtime predicate
  exist locally. The predicate rename in `b5ead35e7e1d` and the mapping-
  specific protection in `0c4f8ed498ce` are present. The candidate works
  standalone.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` could not recover the original submission.
  Direct lore queries returned server errors, and mirror searches by
  patch ID and subject found no original posting. Tejun Heo’s public
  pull request independently identifies the filesystem-freeze deadlock
  as the reason for this change. Original revisions, objections, and
  reviewer nominations remain unverified. [Maintainer pull
  request](https://lkml.iu.edu/2611.1/24136.html)
- **4.2 Record:** `b4 dig -w` did not recover the original recipient
  list. The commit itself establishes Butt’s acknowledgment and Heo’s
  sign-off.
- **4.3 Record:** The candidate links no bug report. In a later
  discussion, Heo reported reproducing the same writeback/freeze cycle
  under **legacy memcg**, and Chris Down independently confirmed it.
  Their runtime tests covered a separate legacy fix. The number of
  affected users and a runtime test of this exact v2 candidate remain
  unverified. [Heo’s report](https://lore-kernel.gnuweeb.org/linux-
  mm/17d0d1395c0237d201a1abb2473d51f5%40kernel.org/) · [Down’s confirmat
  ion](https://yhbt.net/lore/cgroups/awom5tLa6tNWPZYK@chrisdown.name/)
- **4.4 Record:** The later patch addresses the wait that remains on the
  legacy hierarchy. The v2 Kconfig change works independently of that
  proposal. `b4 dig -a` did not establish the candidate’s submission
  history.
- **4.5 Record:** Searches of the stable-list mirror found no matching
  discussion of the candidate. I could verify neither a stable
  nomination nor a technical objection there.

### Phase 5 — Code semantics

- **5.1 Record:** The diff modifies no function. The two decisive
  functions are `writeback_throttling_sane()` and `shrink_folio_list()`.
- **5.2 Record:** The predicate is called by `shrink_folio_list()`,
  `too_many_isolated()`, `handle_reclaim_writeback()`, and
  `shrink_node()`. Both conventional LRU reclaim through
  `shrink_inactive_list()` and multigenerational LRU eviction through
  `evict_folios()` reach the folio scanner. Its other direct callers are
  `reclaim_clean_pages_from_list()` and `reclaim_folio_list()`. [Local
  reclaim code](/home/sasha/linux-cve/mm/vmscan.c:1057)
- **5.3 Record:** The predicate checks whether reclaim targets a memory
  cgroup and whether the memory controller uses the default hierarchy.
  The scanner also checks writeback, the reclaim mark, permission to
  enter the filesystem, and a mapping-specific deadlock flag. On the
  affected branch it unlocks the folio before waiting, but the writer
  still holds its filesystem freeze protection.
  [Scanner](/home/sasha/linux-cve/mm/vmscan.c:1186) · [VFS write
  protection](/home/sasha/linux-cve/fs/read_write.c:683)
- **5.4 Record:** An ordinary buffered write can charge a new page-cache
  folio. A charge under pressure can enter
  `try_to_free_mem_cgroup_pages()` and reach the scanner. On the I/O
  side, loop takes `kiocb_start_write()` on the backing file. On the
  freeze side, `freeze_super()` waits for existing writers at
  `SB_FREEZE_WRITE`. These local paths establish all three wait
  dependencies. [Page-cache charge](/home/sasha/linux-
  cve/mm/filemap.c:954) · [Memcg reclaim](/home/sasha/linux-
  cve/mm/memcontrol.c:2734) · [Loop write](/home/sasha/linux-
  cve/drivers/block/loop.c:398) · [Freeze wait](/home/sasha/linux-
  cve/fs/super.c:2238)
- **5.5 Record:** FUSE sets the mapping-specific deadlock flag. The
  local loop path has no corresponding general protection for folios on
  a filesystem mounted on loop. The SCSI fileio example also holds for
  its synchronous write path, where `fd_do_rw()` calls
  `vfs_iter_write()` and the VFS takes freeze protection. [FUSE
  mapping](/home/sasha/linux-cve/fs/fuse/file.c:3148) · [SCSI
  fileio](/home/sasha/linux-cve/drivers/target/target_core_file.c:312) ·
  [VFS iterator write](/home/sasha/linux-cve/fs/read_write.c:981)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138e`. The source permits the affected configuration and
  contains the wait. The workspace’s current `.config` has `MEMCG`
  disabled. The recommendation covers supported builds of this source
  tree.
- **6.2 Record:** `git apply --check --verbose` succeeded with a five-
  line offset and no edits. I also applied the exact diff to a temporary
  copy of the local Kconfig sources and ran `make olddefconfig` before
  and after. The four input cases produced these results.

  | Requested `MEMCG / BLOCK / BLK_CGROUP` | Before `BLK_CGROUP /
  CGROUP_WRITEBACK` | After `BLK_CGROUP / CGROUP_WRITEBACK` |
  |---|---|---|
  | `y / y / n` | `n / n` | `y / y` |
  | `y / y / y` | `y / y` | `y / y` |
  | `y / n / n` | `n / n` | `n / n` |
  | `n / y / n` | `n / n` | `n / n` |

- **6.3 Record:** The local FUSE safeguard does not cover the
  demonstrated loop dependency. Inspection of the local predicate,
  Kconfig, and path-limited history found no equivalent general fix.

### Phase 7 — Subsystem

- **7.1 Record:** **CORE** — memory reclaim, cgroup writeback, and their
  interaction with filesystem freeze protection. Exposure depends on
  configuration and workload.
- **7.2 Record:** The subsystem is active on this branch. Recent local
  history includes `b558ac673e65` in memcontrol and `700b16f5150c` in
  vmscan. Neither changes the configuration dependency or removes this
  wait.

### Phase 8 — Impact and risk

- **8.1 Record:** The beneficiaries are block-enabled kernels built with
  memcg and without the block I/O controller, running the memory
  controller on cgroup v2. Builds that already enable both controllers
  already take the protected path.
- **8.2 Record:** The hang requires reclaim under memory pressure and an
  overlapping freeze involving dependent file-backed I/O. A writer can
  participate with ordinary write access. The userspace freeze ioctl
  separately requires `CAP_SYS_ADMIN` in the superblock’s user
  namespace. Field frequency is unknown. [Freeze permission
  check](/home/sasha/linux-cve/fs/ioctl.c:385)
- **8.3 Record:** **CRITICAL for affected filesystem operations.** The
  writes and freeze can remain blocked indefinitely. The local wait
  loops while writeback is outstanding. The evidence establishes a hang;
  a panic or data loss was not demonstrated. [Writeback wait
  implementation](/home/sasha/linux-cve/mm/page-writeback.c:3060)
- **8.4 Record:** **High benefit for exposed builds, low backport
  risk.** The change removes one edge of a verified circular wait using
  an existing reclaim path. The cost is enabling block-cgroup and
  writeback infrastructure in configurations that previously omitted it.
  Runtime and footprint costs were not measured.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the local wait
  cycle, the memcg maintainer’s acknowledgment, clean application, and
  configuration tests. The evidence against is the wider build and
  runtime footprint for minimal configurations. Remaining uncertainties
  are field prevalence, exact-candidate runtime testing, and the
  original submission history.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | **PASS** | Eight local Kconfig runs
  verified the actual change. The resulting reclaim branch was verified
  in source. |
  | Fixes a real user-visible bug | **PASS** | The local writer,
  writeback, and freezer have a circular dependency. Maintainers
  reproduced the shared wait cycle. |
  | Important issue | **PASS** | Filesystem freeze and writes can hang
  indefinitely. |
  | Small and contained | **PASS** | One added line in one Kconfig
  stanza. |
  | No new feature or API | **PASS** | Selects an existing controller
  and existing writeback behavior. |
  | Applies to this tree | **PASS** | Exact upstream diff applies and
  passes Kconfig resolution on v7.3.6. |

- **9.3 Record:** No exception is needed. This qualifies under the
  ordinary stable rule for a hang.
- **9.4 Record:** Backport the upstream hunk unchanged to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact non-merge commit by subject and `init/Kconfig`
path. Read the complete commit body and trailers and cross-checked the
upstream record. |
| 2 | Ran `git show --numstat --patch`. Inspected the three local
Kconfig definitions, the reclaim branch, block object selection, and
`io` controller registration. |
| 3 | Ran line-limited blame, inspected the historical diffs, and used
`git merge-base --is-ancestor` against `HEAD` and the release boundaries
cited above. Checked path-limited file and author history and the
relevant `MAINTAINERS` entries. |
| 4 | Ran `b4 dig` by hash, revision, and recipients. Retried the
primary lookup and searched public-inbox mirrors by patch ID, subject,
author, and stable-list terms. Read the maintainer pull request, the
separate legacy report, and its test confirmation. Original thread and
recipient list remain unverified. |
| 5 | Semcode was unavailable. Used scoped source searches and function-
body reads across MM, VFS, loop, SCSI fileio, and FUSE to verify
callers, wait conditions, freeze protection, and the existing mapping
safeguard. |
| 6 | Verified `HEAD`, Makefile version, local `.config`, clean patch
application, and relevant local history. All eight final `make
olddefconfig` runs finished without diagnostics. Comparing generated
configs showed only `BLK_CGROUP` and `CGROUP_WRITEBACK` changed in the
affected case. |
| 7 | Read subsystem ownership and the recent path-limited MM and cgroup
histories. |
| 8 | Inspected the freeze capability check, writer semaphore, and folio
wait loop. Severity and risk are assessments from those paths. Field
frequency, overhead, and a runtime test of the exact candidate remain
unverified. |
| 9 | Compared the verified scope, behavior, tests, and applicability
with the checkout’s stable rules. |

**YES**

 init/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/init/Kconfig b/init/Kconfig
index ad592fdf29af4..d600af1683c64 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1093,6 +1093,7 @@ config MEMCG
 	select EVENTFD
 	select SLAB_OBJ_EXT
 	select VM_EVENT_COUNTERS
+	select BLK_CGROUP if BLOCK
 	help
 	  Provides control over the memory footprint of tasks in a cgroup.
 
-- 
2.53.0

