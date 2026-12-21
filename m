Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874783;
	b=LHN6x7a0zsqVtubENt01jOPHuR5iJDRBVVSVyak0+4pMQ128yOYWwiXL+S3rZbi4zDg0
	 flE0SzjuxRA04vhR3WT/2gTcmMsuhRll1cQXjBVfhRrH7q94yVO8SkCrzw5mE2brFEFwm
	 KgQr1dyeLgJopiAVNVTBKdwHTx4nS2RAVqIATv57z4S0Kg3uf9YAy4pNU/9Z2KRssakkr
	 fshgZpose58WbEKdTAXZGlLPNxKLE+AtGQAdYKtqrfwYP2D1yHcsZLCT4jfRZBmm8eSXc
	 FCjSbCY8cUOjt71evYMT2NaNM7//iE0+rxxNSyZorVlFSvDx8KYoOfGiQoQXMC8d6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=If/PNfi2u3WToWl3osfurmbYeAusRzRP/EgpNOHxJso=;
	b=Nepej1Z+DmKoy6+DhK2gJjQqj3i8FYKkzEGmxVNFc6FUyPMiNuqNfHwU/he3bY5zQ/yH
	 1PZCxg4XAZlije+fpnVzzi/F/TAYwM9dF/kXJCeATQVx2HN81OhTyMyhNmC9EkCvdR1Qm
	 cXXT6btG9s/qdccTcOmKWQUF/ETFgZhFMzkTrUbCUFMjCHSRGtXzNnvggydaMzfT/DPpf
	 sb0tPKW9B/bMv+VlKba5k1qDD9fI2wx3qzbyXywA6dBer/k7ZTkbhVsAeOKWbWVmVAzs1
	 1h2a84uZ+OBQOkk1vriGp/GP0I9XTbZx5pWFqjzIzTeaR5AhvnJc5lOWIGDd/Bqt0Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mApZgmeb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324A360BAE9E;
	Mon, 21 Dec 2026 17:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mApZgmeb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08421F000E4;
	Mon, 21 Dec 2026 17:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874783;
	bh=If/PNfi2u3WToWl3osfurmbYeAusRzRP/EgpNOHxJso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mApZgmebRdp32vneCQfH53w3yOwp2HyOwZ37d7PZ7VAjpHhOOVP8NhtXajhfO/pAD
	 nIHgIoxi4PNCAIEFpgGHzHFFRAlqMO6aCYBtxnWz3FRwpSzEmRVRUQoftmeDPtiVP8
	 q3q7gPnTiIXRLIaKGTlBKjDknDiOXE3UVT7zUlW6Uc1uAZJfLaUwugWOELBRWulO/x
	 QJen67eAp1bKnhHbh+az9a146f3i2j8yJra00W9547HG2owJQt3N7jKXvW9zjwlAUe
	 HhScQe5/A9T9tLSISddEvVW4f5DS3jKTyhg9Rz27MDP6lJ34D5TsdQGQbrutqed8/s
	 CAVQB0Kn+NvKw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Daniel Vacek <neelx@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: scrub: fix race leading to use-after-free in the scrub progress ioctl
Date: Mon, 21 Dec 2026 12:02:54 -0500
Message-ID: <20261221171316.1184659-859-sashal@kernel.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit e6dc2b2e22556d88bf4ce9e7821ddd40c061f635 ]

If the scrub progress ioctl is called when replace is about to finish, we
have a race that can result in a use-after-free of the scrub context:

1) A scrub is finishing and is at btrfs_scrub_dev();

2) A concurrent task called the scrub progress ioctl and is in
   btrfs_scrub_progress(), where it takes the device_list_mutex and grabs
   the device. Then it starts using the device's scrub context (for a
   memcpy operation);

3) While the scrub progress ioctl task is running, the scrub task sets
   the device's scrub_ctx to NULL (acquiring fs_info->scrub_lock) and
   then calls scrub_put_ctx() against the scrub context, dropping the
   last reference and freeing the memory - while the scrub progress ioctl
   task is still using it, resulting in a use-after-free.

Fix this by changing btrfs_scrub_progress() to take fs_info->scrub_lock
before using the scrub context.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local **Linux v7.3.6** tree contains the use-after-free. The scrub
progress ioctl holds `device_list_mutex` while copying statistics, but
scrub completion can detach and free the context without taking that
mutex. Commit `e6dc2b2e2255` closes that lifetime gap with the existing
`scrub_lock`. It applies cleanly, and the patched Btrfs object compiled
for this tree.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `btrfs: scrub`, action `fix`. The stated
  intent is to prevent a use-after-free in the scrub progress ioctl.
- **1.2 Record:** The commit has four trailers. `Reviewed-by: Qu Wenruo
  <wqu@suse.com>`, `Reviewed-by: Daniel Vacek <neelx@suse.com>`,
  `Signed-off-by: Filipe Manana <fdmanana@suse.com>`, and `Signed-off-
  by: David Sterba <dsterba@suse.com>`. There is no `Fixes`, `Reported-
  by`, `Tested-by`, `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The author describes a progress query overlapping the
  end of device replacement. The query uses the scrub context while
  completion can clear the device pointer and drop the final reference.
  The stated failure is a read from freed memory. The message gives no
  affected version, observed crash, or sanitizer trace.
- **1.4 Record:** This is an explicit memory-safety fix. The subject
  identifies the failure, and the body identifies both sides of the
  race.

## Phase 2 — Diff

- **2.1 Record:** One hunk changes one function,
  `btrfs_scrub_progress()`, in `fs/btrfs/scrub.c`. The diff has 6
  insertions and 3 deletions.
- **2.2 Record:** Previously, a successful device lookup led directly to
  reading `dev->scrub_ctx` and copying `sctx->stat`. The patch takes
  `scrub_lock` before reading the pointer and releases it after the
  conditional copy. The three results remain `-ENODEV` for a missing
  device, `-ENOTCONN` for a device without a scrub context, and `0`
  after a successful copy.
- **2.3 Record:** This is an object-lifetime race. Completion clears
  `dev->scrub_ctx` under `scrub_lock`, then drops its reference. With
  the patch, a reader that finds the context finishes copying before
  completion can detach it. A reader arriving after detachment sees
  `NULL`. [Local teardown](/home/sasha/linux-cve/fs/btrfs/scrub.c:3183)
  · [Final reference release](/home/sasha/linux-
  cve/fs/btrfs/scrub.c:430)
- **2.4 Record:** The lock order is already used by `btrfs_scrub_dev()`
  during setup. The additional critical section covers a pointer read, a
  check, and a fixed-size kernel copy. The later copy to userspace runs
  after both mutexes have been released. The identifiable regression
  risk is extra contention during a progress query. [Scrub
  setup](/home/sasha/linux-cve/fs/btrfs/scrub.c:3080) · [Ioctl
  wrapper](/home/sasha/linux-cve/fs/btrfs/ioctl.c:3156)

## Phase 3 — Git history

- **3.1 Record:** Blame and inspection of `a2de733c78fa7` (`btrfs:
  scrub`) show that the original reader and teardown already used
  different mutexes. `475f63874d739` exposed the reader through the
  ioctl. Both were present by **v3.0-rc1**, making **v3.0** the first
  release with this path. Later commits renamed the context and
  introduced the current reference-release helper.
- **3.2 Record:** There is no `Fixes` target to follow. Direct
  inspection of the introducing commits and ancestry checks establish
  the origin independently.
- **3.3 Record:** Nearby scrub commits fix a RAID56 error return
  (`387d5be169e66`) and a lost cancellation wakeup (`bda65e5115fe6`).
  Their diffs affect separate operations. The candidate was posted as
  patch 1 of 2.
- **3.4 Record:** Filipe Manana is a regular Btrfs contributor. His
  path-limited history includes both neighboring scrub fixes. The local
  `MAINTAINERS` entry names David Sterba, who signed and committed this
  patch. [Btrfs maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:5675)
- **3.5 Record:** The lifetime fix stands alone. The subsequent
  `8b797abaaf0f9` adds `sctx->stat_lock` to address concurrent updates
  to the statistics. It builds on this candidate and serves a separate
  purpose.

## Phase 4 — Mailing-list review

- **4.1 Record:** `b4 dig` matched the patch by patch ID to October 16,
  2026, **v2 1/2**. The v1 submission covered the statistics race. The
  v2 cover letter says the author added the lifetime fix as patch 1. Qu
  Wenruo reviewed the whole v2 series, and Daniel Vacek reviewed this
  patch individually. The retrieved thread contains no objection or
  stable nomination. [Patch submission](https://lore.kernel.org/linux-bt
  rfs/1c760438fbab8c2d2bfe31a9c9dfd3d7c6637949.1792170434.git.fdmanana@s
  use.com/) · [Series cover letter](https://lore.kernel.org/linux-
  btrfs/cover.1792170434.git.fdmanana@suse.com/)
- **4.2 Record:** `b4 dig -w` lists `fdmanana@kernel.org` and `linux-
  btrfs@vger.kernel.org`. The latter is the designated subsystem list.
  The review replies independently confirm both `Reviewed-by` trailers.
  [Qu Wenruo’s review](https://lore.kernel.org/linux-
  btrfs/b3fad824-1538-40dd-8e3d-dcb06b993e8c@gmx.com/) · [Daniel Vacek’s
  review](https://lore.kernel.org/linux-btrfs/CAPjX3FcnYqtVLEFCmsdi8A9t_
  jxBrzwx-g90LonRU8njiLDTrg@mail.gmail.com/)
- **4.3 Record:** There is no linked bug report or named reporter. The
  retrieved thread documents the mechanism but supplies no independent
  crash report, affected-user count, or runtime test result.
- **4.4 Record:** Patch 2 adds the statistics spinlock around the copy
  to prevent load tearing. Patch 1 supplies the lifetime protection
  needed before the reader can safely use any field of the context,
  including that spinlock. [Companion
  patch](https://lore.kernel.org/linux-btrfs/9e108b4bf1d4ecb1420521ffaa0
  603c6f9159ab5.1792170434.git.fdmanana@suse.com/)
- **4.5 Record:** Targeted stable-list searches found no discussion of
  this candidate or its underlying race. A control query returned the
  v7.3.6 release thread from the same archive. This finding is limited
  to the searches performed.

## Phase 5 — Code semantics

- **5.1 Record:** `btrfs_scrub_progress()` is the only modified
  function. [Local reader](/home/sasha/linux-cve/fs/btrfs/scrub.c:3283)
- **5.2 Record:** Its sole direct caller in Btrfs is
  `btrfs_ioctl_scrub_progress()`, reached through the
  `BTRFS_IOC_SCRUB_PROGRESS` case in `btrfs_ioctl()`. It runs in ioctl
  process context. [Dispatch](/home/sasha/linux-
  cve/fs/btrfs/ioctl.c:5648) · [Direct call](/home/sasha/linux-
  cve/fs/btrfs/ioctl.c:3169)
- **5.3 Record:** The reader calls `btrfs_find_device()` and copies the
  statistics into a kernel buffer. On the teardown side,
  `scrub_put_ctx()` tests the reference count and `scrub_free_ctx()`
  ultimately calls `kvfree(sctx)`. [Device lookup](/home/sasha/linux-
  cve/fs/btrfs/volumes.c:7518) · [Context release](/home/sasha/linux-
  cve/fs/btrfs/scrub.c:417)
- **5.4 Record:** The ioctl is reachable from userspace and requires
  `CAP_SYS_ADMIN` in the initial user namespace. Ordinary scrub, device-
  replacement start, and resumed replacement all call
  `btrfs_scrub_dev()` and share the affected completion path.
  [Capability check](/home/sasha/linux-cve/fs/btrfs/ioctl.c:3162) ·
  [Capability implementation](/home/sasha/linux-
  cve/kernel/capability.c:413) · [Ordinary scrub](/home/sasha/linux-
  cve/fs/btrfs/ioctl.c:3123) · [Replacement start](/home/sasha/linux-
  cve/fs/btrfs/dev-replace.c:711) · [Replacement
  resume](/home/sasha/linux-cve/fs/btrfs/dev-replace.c:1316)
- **5.5 Record:** A search of `dev->scrub_ctx` accesses found that
  `btrfs_scrub_cancel_dev()` already takes `scrub_lock` before obtaining
  and using the context. Scrub setup publishes the pointer under that
  mutex, and completion clears it under the same mutex.
  [Cancellation](/home/sasha/linux-cve/fs/btrfs/scrub.c:3265) ·
  [Publication](/home/sasha/linux-cve/fs/btrfs/scrub.c:3121)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The checked-out reader still performs the copy under
  `device_list_mutex` alone. The tracked source matches `HEAD`. [Local
  reader](/home/sasha/linux-cve/fs/btrfs/scrub.c:3290)
- **6.2 Record:** `git apply --check --index --verbose` accepted the
  upstream diff with a six-line offset. No edits or prerequisite
  backports were needed. An isolated x86-64 build of the patched
  `fs/btrfs/scrub.o` succeeded with `CONFIG_BTRFS_FS=y`.
- **6.3 Record:** Local file history and direct source inspection found
  no equivalent lifetime fix. The related local `54df8b80cc63a` updates
  the reported `last_physical` value. The reader still lacks the
  teardown mutex.

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, filesystem-specific. The affected code
  implements a Btrfs maintenance ioctl. The scope is systems running
  Btrfs scrub or device replacement and querying progress. [Btrfs
  configuration](/home/sasha/linux-cve/fs/btrfs/Kconfig:3)
- **7.2 Record:** The last 20 local `fs/btrfs/` commits show active
  maintenance across scrub, defrag, RAID56, qgroups, and inode handling.
  Blame dates this particular locking mismatch to the original scrub
  implementation.

## Phase 8 — Impact and risk

- **8.1 Record:** Affected systems need Btrfs support, a mounted Btrfs
  filesystem, and a privileged progress query. The workspace’s existing
  `.config` disables Btrfs. The source tree supports it, and the
  isolated build explicitly enabled it.
- **8.2 Record:** The query must overlap scrub-context teardown on the
  queried device. This timing condition exists in both ordinary scrub
  and replacement. The privilege check excludes an unprivileged caller.
  Field frequency is unverified.
- **8.3 Record:** **HIGH** severity. The source establishes a kernel
  read from a context whose last reference can be dropped during the
  copy. A production crash, privilege escalation, or on-disk corruption
  was not established.
- **8.4 Record:** **High benefit, low regression risk.** The fix removes
  a reachable memory-safety error using an established lock order.
  Additional waiting is confined to progress queries that find a device.
  The patch preserves the ioctl’s return values and data layout.

## Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the local lifetime
  mismatch, reachable ioctl, longstanding bug, two independent reviews,
  clean application, successful object build, and focused reader tests.
  The costs and limitations are an additional mutex acquisition and the
  absence of a live-kernel concurrency test. The separate statistics
  race does not reduce the lifetime protection this patch provides.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The mutex serializes reader and
detach. The object compiled, and an isolated test of the patched
function checked lock order, copy protection, and all three return
paths. |
| Fixes a real user-reachable bug | PASS | The privileged ioctl reader
can use the context during its final release. |
| Important issue | PASS | A kernel use-after-free is a high-severity
memory-safety defect. |
| Small and contained | PASS | One function, one hunk, 6 insertions and
3 deletions. |
| No new feature or API | PASS | The change adds internal locking and
preserves the ioctl interface. |
| Applies to the local tree | PASS | The exact upstream diff passed the
indexed applicability check and compiled on v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies
  directly as a memory-safety bug fix.
- **9.4 Record:** The technical evidence supports backporting
  `e6dc2b2e2255` to the checked-out v7.3.6 tree.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject with a path-limited `git log` on
`origin/master`. `git show` verified the author, committer, full
message, and four trailers. |
| 2 | `git show --numstat --patch`, `git diff --stat`, and `git show
--check` confirmed the one-function diff, counts, and clean whitespace.
Read the reader, teardown, reference release, and nested setup locks in
the local source. |
| 3 | Blamed the reader and teardown ranges. Inspected the original
scrub implementation, ioctl introduction, renames, neighboring fixes,
and statistics follow-up. `git merge-base --is-ancestor` and release-tag
source checks established the origin and local ancestry. Path-limited
author and file logs verified the surrounding history. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read the six-
message v2 thread and checked the v1 archive results. Direct web access
to lore failed, but b4 retrieved the thread. Stable-specific queries
returned the archive’s no-match response, and a control query succeeded.
|
| 5 | Semcode was unavailable. `git grep` and source reads verified the
direct caller, ioctl dispatch, file operations, capability semantics,
scrub and replacement callers, context accesses, mutex initialization,
and final free. |
| 6 | Verified the tag, Makefile version, source blob, and indexed patch
application. Applied the patch to a temporary copy of `HEAD`. Initial
build attempts lacked headers in the temporary source export. After
supplying them from `HEAD`, Kbuild produced an x86-64 `scrub.o`, and
`nm` confirmed `btrfs_scrub_progress` in it. The tracked checkout
remained unchanged. |
| 7 | Read Btrfs `Kconfig`, `Makefile`, and `MAINTAINERS`. Checked 20
local subsystem commits and recent scrub-file history. |
| 8 | Compiled and ran an isolated test using the exact patched function
body and instrumented lookup, copy, and mutex operations. After
exporting the UAPI header for userspace compilation, all three cases
passed. The test verified the copied bytes, both mutexes held during the
copy, lock order, and release on return. |
| 9 | Checked the local stable rules against the source, history,
review, build, and test evidence. **Unverified:** live-kernel
concurrency behavior, field incidence, and any resulting production
crash. |

**YES**

 fs/btrfs/scrub.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 91e441d0ff3cb..677b3bd0fa913 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -3295,10 +3295,13 @@ int btrfs_scrub_progress(struct btrfs_fs_info *fs_info, u64 devid,
 
 	mutex_lock(&fs_info->fs_devices->device_list_mutex);
 	dev = btrfs_find_device(fs_info->fs_devices, &args);
-	if (dev)
+	if (dev) {
+		mutex_lock(&fs_info->scrub_lock);
 		sctx = dev->scrub_ctx;
-	if (sctx)
-		memcpy(progress, &sctx->stat, sizeof(*progress));
+		if (sctx)
+			memcpy(progress, &sctx->stat, sizeof(*progress));
+		mutex_unlock(&fs_info->scrub_lock);
+	}
 	mutex_unlock(&fs_info->fs_devices->device_list_mutex);
 
 	return dev ? (sctx ? 0 : -ENOTCONN) : -ENODEV;
-- 
2.53.0

