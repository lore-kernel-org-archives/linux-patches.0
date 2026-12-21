Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874192;
	b=Pe7xtJRAjl0RoL1dq9aVGt1iM7I7WES12PK2gaceJWF1/AnwviLVV8bKlefOSLoW2JU+
	 A9EwoOu+xcNjyH3JWi9EaO/xrP5uafnydPzboaQYUmhtqJ1YeTclE0dm8WIX8XnCsGlJr
	 8wf+EswSy02HyBJzq7wv6+cOO1mOGzIFYV1K4M/ck7k0x883UDPwhwzyx2chmydG5O2OD
	 QK6GJEcLlEiO1rc9HQ9KneJbIqyqH7JK9A9JBYc++mmeNEsjHnkaAS4rrbzDzdUkzwnJn
	 Wg4msmQu5xtcbGJK3t8W0lH5zk+G1fFdD/lc/BHb7Xkrgrb3uZmvy5HzB03+x1m/sdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ONBC5+ZcvOqKnCLbIpEeHwz5aVNRcvCbTuv48u6G8IQ=;
	b=NbQbjfw4Kc8uh/aH3NRfFiOEHQfBWbcCmeUcOjvCdfhmZi4mDhreiPlEu7nh/y9fboUg
	 Zy6HgRLqkXM47BlaE8t12XnGCy2djGYqqib5aQndnhk+GkAfIKfAsUhb80WcLS9RzJ7Nl
	 lDchpa21+R9pGTNxECqhuORp2JWS1pBGq8ceQWS0q8Qz31piGiIcfot9HE/Pvt3qibtUi
	 TOOhZxSHsad3y0cpg24vksuMnC/vbD13qo5sfoLMcdEwT8LPkAyfIZWHj1yWfSYBXAQ4f
	 6etbkfrWbYTx71/dSAQlzAZUoGEbdkPXisb2+QVtmaUqgpmeRttFkLtYNIXYonrEeHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huZ0Ft5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C34607919D;
	Mon, 21 Dec 2026 17:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huZ0Ft5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD611F000DC;
	Mon, 21 Dec 2026 17:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874192;
	bh=ONBC5+ZcvOqKnCLbIpEeHwz5aVNRcvCbTuv48u6G8IQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=huZ0Ft5ALREjttIYT4atTqCQXEztfkdjGGqLm/90XrzdMTmDhN9Cubk8IfhlHJaL+
	 ELozuvvTVSLVnPuoAkdi9F34yUa6xFi+IFcPBlv8Vsfs/w571VE08X72uSRP3pn3Kc
	 7DTLPOp1r3eo9Rm5WnAtrnHNbNEV03hBCnbBy/MGt4V2Akj7Trsin22r1kHKV6JRdw
	 abTc/M4ZXdNUb3uIvc+8QJCFtTx42CPF75lxV+osi0G7Gjznky73dEj/WunVNKsZQe
	 VUKJnXNRBuoU3vpb2cUHG+L/LRGckaCQfzFp7K2xNluYWNPT1vWQtWaVLGt9xI3IQB
	 Mu7UcbhXmehwg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	kernel test robot <yi1.lai@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] libfs: hold one mount reference for all pins
Date: Mon, 21 Dec 2026 11:57:24 -0500
Message-ID: <20261221171316.1184659-529-sashal@kernel.org>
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

[ Upstream commit 02a336a831f02a18047bacbd49018a237af8a172 ]

simple_pin_fs() takes a reference on the internal mount for every pin
and simple_release_fs() drops it again. So every debugfs, tracefs,
securityfs, configfs, apparmorfs, drm and vfio file that is created and
removed costs a mntget() and a mntput() on that mount.

The mount comes from vfs_kern_mount() and not from kern_mount(), so it
never gets MNT_NS_INTERNAL and mntput_no_expire() can't take the fast
path for it. Each of those mntput()s ends up in
mntput_no_expire_slowpath(), takes mount_lock and sums the per-cpu
counters in mnt_get_count() to find out whether it dropped the last
reference. It never did for anything but the last pin, that's what the
pin count is for.

The reference per pin never bought anything. The pin count under
pin_fs_lock is what keeps the mount alive, nothing looks at the mount's
refcount to find out how many pins there are and the mount is only torn
down once the last pin is gone.

Keep the reference vfs_kern_mount() returned as the one reference the
pins hold. Further pins only bump the count and the last
simple_release_fs() drops the reference. The refcount of a pinned mount
now changes when it is first pinned and when the last pin goes away.
Everything in between is a spinlock and a counter.

Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202610130959.d3ca4cfa-lkp@intel.com
Link: https://patch.msgid.link/20261026-work-libfs-pin_fs-v1-1-99ef52ee10a3@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `02a336a831f0` to the checked-out Linux v7.3.6 tree.** This
tree contains the change against which Intel’s kernel test robot
measured a **28.2% drop in `stress-ng` KVM throughput**, from 2,245 to
1,612 operations per second. The benchmark repeatedly creates and
destroys VMs. I traced that workload to the per-file debugfs mount
releases that this patch eliminates. The patch applies cleanly, builds,
and passed focused reference-lifetime tests. **The percentage of
throughput recovered by the patch remains unverified.** [Intel
regression report](https://lore.kernel.org/oe-lkp/202610130959.d3ca4cfa-
lkp@intel.com) · [Upstream
patch](https://patch.msgid.link/20261026-work-libfs-
pin_fs-v1-1-99ef52ee10a3@kernel.org)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** `libfs`. **Verb:** “hold.” The intent is to let
all outstanding pins on one internal mount share a single mount
reference. |
| 1.2 | All four trailers are `Reported-by: kernel test robot
<yi1.lai@intel.com>`, `Closes:` the Intel report, `Link:` the original
submission, and `Signed-off-by: Christian Brauner (Amutable)
<brauner@kernel.org>`. There is one reporter. The commit carries no
`Fixes`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable Cc trailer.
[Closes target](https://lore.kernel.org/oe-lkp/202610130959.d3ca4cfa-
lkp@intel.com) · [Link target](https://patch.msgid.link/20261026-work-
libfs-pin_fs-v1-1-99ef52ee10a3@kernel.org) |
| 1.3 | The author identifies a redundant last-reference check on every
pin release. These mounts have a null `mnt_ns`, so each non-null
`mntput()` takes the mount write lock and counts references. The commit
body gives no affected version, crash trace, or timing. The linked
report supplies the workload, regression commit, and measurement. |
| 1.4 | The subject understates the stable relevance. The code change is
an optimization, but the linked report documents a substantial
regression on a userspace workload. The evidence supports a performance
fix. It does not establish a reference leak, premature unmount, or
lockup. |

## Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 | One file, `fs/libfs.c`, with **7 additions and 5 deletions**
across `simple_pin_fs()` and `simple_release_fs()`. |
| 2.2 | **Pin hunk.** Previously every successful pin took
`mntget(*mount)`, and the first creator dropped its temporary mount
reference. With the patch, the winning creator publishes the mount and
transfers its initial reference by clearing the local `mnt`. Later pins
increment `*count`. A competing creator that finds a published mount
still drops its own unused mount. **Release hunk.** Previously every
release dropped a mount reference. Now only the decrement to zero saves
the mount, clears the shared pointer under `pin_fs_lock`, and drops the
reference after unlocking. |
| 2.3 | **Performance regression in reference accounting.** On this tree
`mnt_get_count()` makes two passes over all possible CPUs under
`CONFIG_SMP`, separated by `smp_mb()`. An intermediate pin release
previously paid that cost even though another pin held the mount alive.
The patched intermediate release passes `NULL` to `mntput()`, which
returns immediately. [Local count implementation](/home/sasha/linux-
cve/fs/namespace.c:291) · [Local release slow path](/home/sasha/linux-
cve/fs/namespace.c:1417) |
| 2.4 | The ownership argument holds across allocation failure,
competing first pins, independent mount references, and a new pin
arriving while the previous mount’s final put is in progress. I
exercised those cases with the extracted helper bodies. The patch adds
no lock, changes no signature, and keeps the final `mntput()` outside
the spinlock. The residual risk is the shared use of these helpers
across several subsystems. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the per-pin `mntget()` and per-release `mntput()`
to `1da177e4c3f41`, the Linux 2.6.12-rc2 Git import. Their earlier
origin is unverified. The **measured regression** has a more recent
boundary. Commit `7eb84d54fac5` introduced the two-pass count, first
appearing in a release candidate at v7.3-rc7. It is an ancestor of local
`HEAD`. |
| 3.2 | There is no `Fixes:` target. I followed `7eb84d54fac5` from the
report and verified that its parent is `bba9960c073d`, Intel’s
comparison baseline. The change fixed an undercount during synchronous
unmount. The candidate preserves that correctness fix and reduces how
often pin releases need the count. |
| 3.3 | The recent local `fs/libfs.c` history covers writeback, lookup,
and other helpers. Upstream changes between the local file and the
candidate’s parent affect other lines. The submitted patch stands alone.
|
| 3.4 | `MAINTAINERS` lists Christian Brauner as a VFS maintainer. He
authored both the two-pass counting change and this candidate. His local
filesystem history also includes `statmount` and `listmount` fixes. [VFS
maintainer entry](/home/sasha/linux-cve/MAINTAINERS:10061) |
| 3.5 | No prerequisite backport is needed. The candidate uses existing
helpers and locking. Local commit `a291a5cf0023e` removed redundant
barriers around the count, but the local slow path still takes the lock
and sums the counters on every non-null release of this mount. |

## Phase 4 — Mailing lists and benchmark

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by exact patch ID. Its revision
search returned one v1 dated October 26, 2026. The retrieved thread
contained the submission alone. I found no reviewer objection, requested
revision, stable nomination, or independent test result in it.
[Submission](https://patch.msgid.link/20261026-work-libfs-
pin_fs-v1-1-99ef52ee10a3@kernel.org) |
| 4.2 | The patch went to `linux-fsdevel`, with Alexander Viro, Jan
Kara, the robot, and Christian Brauner copied. Viro is listed as a VFS
maintainer and Kara as a reviewer. Neither supplied a review trailer or
a reply in the retrieved thread. |
| 4.3 | Intel reported **2,245 → 1,612 operations/s** in a 60-second
`stress-ng` KVM test at 100% threads on a two-socket, 192-thread Xeon
system. Its published config enables SMP and debugfs and builds KVM as a
module. The report compares the regression commit with its parent. It
contains no run with this candidate applied. One automated reporter and
one hardware configuration are documented. [Robot
report](https://lore.kernel.org/oe-lkp/202610130959.d3ca4cfa-
lkp@intel.com) · [Intel test materials](https://download.01.org/0day-
ci/archive/20261013/202610130959.d3ca4cfa-lkp@intel.com/) |
| 4.4 | The submission is a single patch. Searches by subject and report
identifier located the patch and the original report. The VFS
maintainer’s merge summary in `0c8bf38058e5a` confirms the per-file
slow-path explanation. I found no companion patch or published recovery
measurement. |
| 4.5 | Stable-list searches by candidate hash, regression hash, report
identifier, and subject terms returned no matching discussion. This
search result carries no weight in the technical verdict. |

## Phase 5 — Callers and reachability

| Step | Record: |
|---|---|
| 5.1 | The only modified functions are the exported `simple_pin_fs()`
and `simple_release_fs()`. [Local implementations](/home/sasha/linux-
cve/fs/libfs.c:1096) |
| 5.2 | Direct callers include debugfs and tracefs creation, failure
cleanup, and recursive removal helpers, securityfs and AppArmor entry
creation/removal, configfs pin/release wrappers, DRM and AMD KFD inode
allocation/free, VFIO device and inode lifetime paths, and
`iomem_init_inode()`. These include normal object creation and
destruction as well as initialization and failure cleanup. |
| 5.3 | The relevant callees are `vfs_kern_mount()`, the `pin_fs_lock`
operations, and `mntget()`/`mntput()`. `vfs_kern_mount()` uses
`fc_mount()` without setting `MNT_NS_INTERNAL`. For these mounts the
release proceeds through `mntput_no_expire_slowpath()`,
`lock_mount_hash()`, and `mnt_get_count()`. [Mount
creation](/home/sasha/linux-cve/fs/namespace.c:1300) · [Release
routing](/home/sasha/linux-cve/fs/namespace.c:1467) |
| 5.4 | The reported stressor repeatedly issues `KVM_CREATE_VM` and
closes the VM fd. With debugfs initialized, `kvm_create_vm_debugfs()`
creates entries for VM and vCPU statistics. Final VM teardown calls
`kvm_destroy_vm_debugfs()`, then `debugfs_remove()`. Its `remove_one()`
callback releases a pin **for each removed entry**. This connects the
measured workload to the exact hunk. [Benchmark source at the tested
revision](https://github.com/ColinIanKing/stress-
ng/blob/f179fd9c6/stress-kvm.c) · [KVM statistics
creation](/home/sasha/linux-cve/virt/kvm/kvm_main.c:1008) · [debugfs
removal](/home/sasha/linux-cve/fs/debugfs/inode.c:758) |
| 5.5 | Tracefs uses the same temporary pin around recursive removal.
AppArmor also illustrates why independent references remain valid.
`aa_mk_null_file()` takes its own `mntget(mount)` for `aa_null.mnt`
before releasing its pin. The candidate preserves that reference.
[Tracefs removal](/home/sasha/linux-cve/fs/tracefs/inode.c:758) ·
[AppArmor caller](/home/sasha/linux-
cve/security/apparmor/apparmorfs.c:2826) |

## Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138`. Both the per-pin ownership code and the two-pass SMP
counter are present. |
| 6.2 | `git apply --check --verbose` succeeded without offsets or
conflicts. I applied the patch to a temporary copy of the local file and
built `libfs.o` against this checkout. Both helper symbols were present
in the resulting x86-64 object. No backport adjustment was required. |
| 6.3 | Inspection of the local helper bodies, scoped history searches,
and the namespace barrier follow-up found no equivalent fix. Local
`simple_release_fs()` still calls `mntput()` on the mount for every
release. [Local release helper](/home/sasha/linux-cve/fs/libfs.c:1117) |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **CORE — VFS infrastructure.** The helper is shared, while the
demonstrated impact is confined to workloads that exercise its callers.
|
| 7.2 | The last 20 local `fs/` changes show active maintenance,
including `namei`, splice, writeback, and filesystem fixes. Blame
establishes that the pin ownership pattern itself is long-standing. The
recent change relevant to this decision is the higher cost of counting
mount references. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The measured population is KVM users repeatedly creating and
destroying VMs on an SMP system with debugfs active. Other pin-helper
users execute the same accounting, but their performance impact was not
measured. |
| 8.2 | Ordinary VM creation and final release reach the path. No
unusual error or race is needed. A process permitted to open `/dev/kvm`
and create a VM can exercise it. Access depends on device permissions.
The report provides no estimate of how often production workloads create
VMs at the tested rate. |
| 8.3 | **MEDIUM severity — substantial throughput regression.** Intel
measured 28.2% less throughput under the stated conditions. The
retrieved evidence documents no crash, hang, corruption, or security
impact. |
| 8.4 | **High benefit for the demonstrated workload, low implementation
risk.** In a focused test with 128 overlapping pins, the original
helpers made 128 explicit `mntget()` calls and 129 non-null `mntput()`
calls, including the creator’s temporary put. The patched helpers made
zero explicit gets and one non-null put. Both implementations released
the mount at the correct time. This verifies the work eliminated without
assigning a throughput gain to the patch. |

## Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** A substantial measured regression, its introducing
commit in local history, a verified workload-to-helper path, a self-
contained upstream patch, a clean build, and passing ownership tests.
**Against:** The change affects shared VFS lifetime code, and the
performance evidence comes from one synthetic workload. **Unresolved:**
Throughput on patched v7.3.6, production impact, and independent in-
kernel runtime validation. |
| 9.2 | The six requested criteria are assessed below. The local rules
specifically recognize notable performance regressions and call for
distribution-user impact evidence for that submission route. Intel used
an `x86_64-rhel-9.4` configuration. I found no separate distribution-
user report. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:16) |
| 9.3 | No device-ID, quirk, device-tree, build, or documentation
exception applies. |
| 9.4 | The measured regression exists in this tree’s history, and the
candidate demonstrably eliminates a repeated global-lock and CPU-scan
operation on the measured path. That is sufficient technical benefit for
this small backport. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Ownership checks,
isolated build, and focused execution tests passed. End-to-end KVM
recovery remains unmeasured. |
| 2. Real bug affecting users | **PASS** | A userspace KVM workload lost
measurable throughput after a commit present in this checkout. |
| 3. Important issue | **PASS** | A 28.2% throughput regression on the
documented workload is material. |
| 4. Small and contained | **PASS** | Two adjacent helpers in one file,
+7/−5. |
| 5. No new feature or API | **PASS** | Both signatures and exports are
preserved. |
| 6. Applies to this tree | **PASS** | The exact diff applied and the
patched translation unit compiled. |

## Verification

- **Phase 1.** Read the upstream Git object and compared its subject,
  body, and four trailers with the submitted message and archived patch.
- **Phase 2.** Inspected both diff hunks, allocation and publication,
  the null guard in `mntput()`, `mount_lock`, and both SMP counter
  passes. `checkpatch.pl` reported zero errors and warnings.
- **Phase 3.** Ran bounded blame on both helpers and the release slow
  path. Inspected the initial import, regression commit, its parent, and
  the later barrier change. Used path-limited file and author histories,
  checked `MAINTAINERS`, and verified ancestry with `git merge-base
  --is-ancestor`.
- **Phase 4.** Ran `b4 dig` by commit, revision, recipients, and thread.
  Read the patch and robot mboxes, Intel’s config and job metadata, and
  the VFS merge summary. Direct web fetches and some archive queries
  failed or timed out. Direct mbox downloads and narrower `lei` searches
  succeeded. The retrieved threads contained no follow-up test.
- **Phase 5.** Semcode was unavailable. Used `git grep` with function
  context, inspected the callers’ pin counters, and traced the tested
  stress-ng revision through KVM creation, final release, and recursive
  debugfs removal. Checked tracefs and AppArmor as independent caller
  patterns.
- **Phase 6.** Verified the tag, commit, and Makefile version. Compared
  the upstream parent with local code, searched local history for
  equivalent fixes, checked application, built the patched object in a
  temporary directory, and inspected its symbols. The reviewed source
  files showed no working-tree changes.
- **Phase 7.** Checked the VFS ownership entry and the last 20 local
  `fs/` commits against the helper-specific blame.
- **Phase 8.** Compiled and ran the original and patched helper bodies
  with test doubles for mount and lock operations. Checked allocation
  failure, overlapping pins, two competing first creators, a separately
  held mount reference, and a new pin during the previous mount’s final
  put. All checks passed.
- **Phase 9.** Compared the findings with the checked-out stable rules.
  **Unverified:** No patched KVM benchmark or distribution-user impact
  report was found. This environment has no `/dev/kvm`, and its build
  config disables KVM. The recommendation relies on the reported
  regression and the verified removal of slow-path calls, with no
  assumed recovery percentage.

**YES**

 fs/libfs.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/libfs.c b/fs/libfs.c
index 53b3d12566406..a84c46ffe0755 100644
--- a/fs/libfs.c
+++ b/fs/libfs.c
@@ -1074,10 +1074,11 @@ int simple_pin_fs(struct file_system_type *type, struct vfsmount **mount, int *c
 		if (IS_ERR(mnt))
 			return PTR_ERR(mnt);
 		spin_lock(&pin_fs_lock);
-		if (!*mount)
+		if (!*mount) {
 			*mount = mnt;
+			mnt = NULL;
+		}
 	}
-	mntget(*mount);
 	++*count;
 	spin_unlock(&pin_fs_lock);
 	mntput(mnt);
@@ -1087,11 +1088,12 @@ EXPORT_SYMBOL(simple_pin_fs);
 
 void simple_release_fs(struct vfsmount **mount, int *count)
 {
-	struct vfsmount *mnt;
+	struct vfsmount *mnt = NULL;
 	spin_lock(&pin_fs_lock);
-	mnt = *mount;
-	if (!--*count)
+	if (!--*count) {
+		mnt = *mount;
 		*mount = NULL;
+	}
 	spin_unlock(&pin_fs_lock);
 	mntput(mnt);
 }
-- 
2.53.0

