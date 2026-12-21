Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874893;
	b=B9tFw0zrs9IzQgqvYLrTuCSbLJUgK2LuWY6xWtC05OMT/hpKVnOp1prOJK/9dYzPzlcU
	 JX5d4VQ5hypvfSTOH0+qZ7dMmBcPw5jVeaQjcMd/4C/AvdJwoU3GfKRobHMueHsehWnRx
	 aJkGpxGdA0yZbKVajNd+k0WHsGjVLl/tN0dvdA012/qknEAM73fGJmA5SdwmKBy98/adW
	 vZJDSnNEs26iZbtd/ucDBEZJLZ97Ht2PsWc40s8POACMQqtC6klDHbdT+it1rJaWcxO+1
	 FdDeDQVV0op6I8Z6kfa5ywcUJxhrj2a1rhobqVQ/OMyKwU8OV3MbSZOY4EI/k+QlBxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=m7y6+wSxn5TF2RenSDj7sk4pEsu6PU0EHq/Ytlg3n3g=;
	b=bhc/jzdEGnZ+1TMbFDgy9N6PWSlnD+j6gZUitWtClUML69scMXg3D0uoQK2q9K1lJk9w
	 544nymrgxHN+y/ZED31CwcVhzRkusVbR/sRYjPe9hHA4nCQmQM9nqsJZMuB9HpnAonej8
	 8qGiwIkLNBB8BbGGXZpvwl9T9MRjxoXNjjj0nKjiUN19GHa2sm21xK25MDABAmJAG8fXu
	 TfpsfPnJMFIf0g7Gw4bOKfwt7JJO+qMHydh6dYIriYXO2VDgvAOdZ0lE6NTTOVP4bEE31
	 sdW1/1pwUsTSzooSguuJUInOLMohG9/y0Fhvke1hv0g/yKvJVaw4VjR15jSEQ0MWB+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFhDJ28Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBDB60C07BB;
	Mon, 21 Dec 2026 17:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFhDJ28Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3CAE1F008B4;
	Mon, 21 Dec 2026 17:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874893;
	bh=m7y6+wSxn5TF2RenSDj7sk4pEsu6PU0EHq/Ytlg3n3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nFhDJ28QTxhlnQWJwpDCLmpj+hFhDkN5piRmNnLAT6oGM0/EH4ZI26S2hQZkgm6ur
	 9oHSuX79W/Mv2qraGXNl13mrlEIZa1F+snjiDiEUxJrxy2m8x9eAPuWOYSZ6amuZUv
	 3XQ1YQrApFV9twpbDw6IX6fj9bt9dnapcTdIq0X2nTjUFEQKAkCMwDVvT1o7r7oKul
	 GvfW9JMaVYZ16AuCrjYJXsaiJsNnYB4qMWLZ0kmtTCGNtG0W54+eIGDQxnLc+FCtXl
	 bf0GsoXdBpeBeVMj6anGqumCI0BrIeFOBxqbQH9uJG4+jmjL7yO5jhSplbIKbdRTNb
	 V2FOv6TcPCL2g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Ridong Chen <ridong.chen@linux.dev>,
	Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	cgroups@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] docs: cgroup-v2: Describe boot-isolated CPUs in cpuset.cpus.isolated
Date: Mon, 21 Dec 2026 12:03:57 -0500
Message-ID: <20261221171316.1184659-922-sashal@kernel.org>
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

From: Guopeng Zhang <zhangguopeng@kylinos.cn>

[ Upstream commit 7abedcd2ab797d9e4ae739402250c2d8a88a95e7 ]

cpuset.cpus.isolated is documented as empty when no isolated partition
exists. This is not true when CPUs are isolated at boot with
isolcpus=domain. cpuset_init() adds those CPUs to the isolated mask,
and isolcpus=<cpu-list> uses domain isolation by default. They remain
listed after a partition using them is released.

Document the boot-isolated CPUs as well.

Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
Reviewed-by: Waiman Long <longman@redhat.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7abedcd2ab797` to the checked-out **v7.3.6** tree. Its guide
says `cpuset.cpus.isolated` will be empty when no isolated partition
exists. On this kernel, a CPU isolated at boot with `isolcpus=domain,15`
can appear in that file before any partition is created and remain there
after a partition releases it. Both behaviors are implemented in this
checkout. The patch corrects one paragraph and applies unchanged. [Local
guide](/home/sasha/linux-cve/Documentation/admin-
guide/cgroup-v2.rst:2656) · [Boot initialization](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:4055) · [Release guard](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:1299)

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | `docs: cgroup-v2`. The verb is **Describe**. The intent
is to explain why the root cpuset file can list boot-isolated CPUs. |
| 1.2 Tags | `Suggested-by: Ridong Chen <ridong.chen@linux.dev>` ·
`Reviewed-by: Ridong Chen <ridong.chen@linux.dev>` · `Signed-off-by:
Guopeng Zhang <zhangguopeng@kylinos.cn>` · `Reviewed-by: Waiman Long
<longman@redhat.com>` · `Signed-off-by: Tejun Heo <tj@kernel.org>`. No
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, `Link`, or stable Cc
trailer appears. |
| 1.3 Body | The author identifies `cpuset_init()` as the source of the
boot-time entries, explains that `isolcpus=<cpu-list>` defaults to
domain isolation, and describes the observable result after partition
release. The message gives no affected version, crash trace, or user
count. |
| 1.4 Hidden fix | This is an explicit documentation correction. It
fixes a verifiably false prediction about what a user will read. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 Inventory | `Documentation/admin-guide/cgroup-v2.rst`, **+3/−2**,
one hunk under *Cpuset Interface Files*. No function changes. |
| 2.2 Before and after | The old paragraph promises an empty file in the
absence of isolated partitions. The replacement includes CPUs isolated
by the boot-time `domain` flag and explains their persistence after
release. |
| 2.3 Mechanism | The guide accounts for only one of the two sources of
CPUs in the mask. The kernel read handler prints the mask directly. |
| 2.4 Quality | The change is confined to the inaccurate sentences. The
`domain` qualification matters because `isolcpus` also accepts `nohz`
and `managed_irq`, which individually select different flags. Both the
original and revised RST entries parsed successfully. [Boot-option
parser](/home/sasha/linux-cve/kernel/sched/isolation.c:328) |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame and introduction | `877c737db935` introduced the public file
and the original wording in the v6.8 development cycle. The wording
became stale in the v6.12 cycle when `c188f33c864e` added boot-isolated
CPUs to the reported mask. `0f4dfdc17b3c` later converted that
initialization to `HK_TYPE_DOMAIN_BOOT`. |
| 3.2 `Fixes` target | The candidate has no `Fixes` trailer. Blame and
the historical diffs independently identify when the documentation
diverged from the implementation. |
| 3.3 Related changes | `6c37d7e074a4` fixed partition release clearing
a boot-isolated CPU. It entered mainline between v7.3-rc1 and v7.3-rc2.
This is the prerequisite for the proposed paragraph’s last sentence. |
| 3.4 Author | Guopeng Zhang also authored `6c37d7e074a4`, its
regression test `87d347a8c854`, and other cpuset fixes. `MAINTAINERS`
lists Waiman Long as cpuset maintainer and Ridong Chen as reviewer.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:6674) |
| 3.5 Dependencies | Ancestry checks place the interface, boot
accounting, mask conversion, and release fix in local `HEAD`. The
documentation patch therefore stands alone here. |

### Phase 4 — Mailing list research

| Step | Record: finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
**v3 1/2**. It found v1, v2, and v3. Ridong suggested clearer wording in
v1. The author retained the `domain` qualification in v2, and patch 1
was unchanged in v3. An automated review questioned persistence on
release. The author identified the older code behind that objection and
pointed to `6c37d7e074a4`. I found no outstanding NAK or stable
nomination in those threads. [v3 patch](https://lore.kernel.org/all/2026
0922092034.68840-2-guopeng.zhang@linux.dev/) · [Author’s response](https
://lore.kernel.org/all/ac00f803-bc13-40f7-8493-1d7b24010c75@linux.dev/)
|
| 4.2 Review | `b4 dig -w` confirmed that the cpuset and cgroup
maintainers and the `cgroups`, `linux-doc`, and `linux-kernel` lists
received the patch. Ridong reviewed the wording, Waiman reviewed the
series, and Tejun signed the commit. [Ridong’s review](https://lore.kern
el.org/all/ae7daed1-8fc6-408f-8201-756efc8c5c7d@linux.dev/) · [Waiman’s
review](https://lore.kernel.org/all/9fadb6a1-df92-4c8f-96f3-
f5fdf43e68d4@redhat.com/) |
| 4.3 Bug report | No separate reporter or linked incident appears in
the documentation commit. The earlier runtime submission gives a
concrete CPU 15 example and describes the old release behavior. The
number of affected users is unknown. [Runtime fix discussion](https://lo
re.kernel.org/all/20260824020140.21130-3-guopeng.zhang@linux.dev/) |
| 4.4 Series | Patch 2 documents `cpuset.cpus.effective` for partition
roots. It changes a different entry and supplies no prerequisite for
patch 1. [Series cover letter](https://lore.kernel.org/all/2026092209203
4.68840-1-guopeng.zhang@linux.dev/) |
| 4.5 Stable history | The stable archive search found discussion of the
underlying runtime fix. I found no stable-specific request or objection
for this documentation change in the returned results. [Runtime fix on
the stable list](https://lore.kernel.org/stable/20260917151351.560072032
@linuxfoundation.org/) |

### Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 Functions | The patch modifies no functions. The relevant
implementation is `housekeeping_isolcpus_setup()`, `cpuset_init()`,
`isolated_cpu_update()`, and `cpuset_common_seq_show()`. |
| 5.2 Callers | Boot initialization calls `cpuset_init()`. A write of
`member` reaches `update_prstate()` through `cpuset_partition_write()`.
Removing a valid partition also reaches `update_prstate(...,
PRS_MEMBER)` through `cpuset_css_killed()`. [Boot
call](/home/sasha/linux-cve/init/main.c:1179) · [Partition
write](/home/sasha/linux-cve/kernel/cgroup/cpuset.c:3679) ·
[Removal](/home/sasha/linux-cve/kernel/cgroup/cpuset.c:3868) |
| 5.3 Callees and mask operations | `cpuset_init()` seeds
`isolated_cpus` with possible CPUs outside the boot-domain housekeeping
mask. On release, `isolated_cpus_update()` calls `isolated_cpu_update()`
for each affected CPU. The latter returns before clearing a CPU outside
that housekeeping mask. [Initialization](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:4055) · [Per-CPU update](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:1287) |
| 5.4 User reachability | The root-only `cpus.isolated` entry selects
`FILE_ISOLATED_CPULIST`. Its read handler prints `isolated_cpus` without
filtering by current partitions. Reading the root file is sufficient to
observe the discrepancy. [File registration](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:3775) · [Read handler](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:3637) |
| 5.5 Corroboration | The boot-parameter guide identifies `domain` as
the default. The in-tree `test_boot_isolated()` puts a boot-isolated CPU
in an isolated partition, switches it back to `member`, and checks the
reported mask against the boot baseline. [Parameter
guide](/home/sasha/linux-cve/Documentation/admin-guide/kernel-
parameters.txt:2785) · [Regression test](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/test_cpuset_prs.sh:1224) |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The old empty-file promise is present at line 2660
alongside both runtime behaviors described by the patch. [Local
paragraph](/home/sasha/linux-cve/Documentation/admin-
guide/cgroup-v2.rst:2660) |
| 6.2 Application | The exact upstream diff passed `git apply --check
--whitespace=error`. No context adjustment or companion patch is
required. |
| 6.3 Equivalent fix | Local file history and the current text confirm
that the guide still needs the correction. The related runtime fixes
already supply the documented behavior. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **IMPORTANT**, cgroup v2 cpuset administration. The
affected interface is specific to users inspecting CPU isolation. |
| 7.2 Activity | The last 20 local `kernel/cgroup` commits include
several changes to partition invalidation and isolated-CPU accounting,
including `439b2fa8a24b` and `7784be974273`. The read and release paths
above were checked against local `HEAD`. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Readers of the cgroup v2 root cpuset interface on SMP
systems with `CONFIG_CPUSETS` and boot-time domain isolation.
[Configuration](/home/sasha/linux-cve/init/Kconfig:1314) |
| 8.2 Trigger | Boot with a valid domain-isolated CPU, including through
the default `isolcpus=<cpu-list>` form, and inspect the root file before
creating a partition or after releasing it. The result is deterministic.
An unprivileged reader with access to the mounted file can observe it.
[File permissions](/home/sasha/linux-cve/kernel/cgroup/cgroup.c:1597) |
| 8.3 Severity | **LOW.** The guide gives an administrator the wrong
expectation about a visible CPU list. The candidate changes no runtime
behavior. |
| 8.4 Trade-off | The benefit is an accurate interpretation of a
nonempty mask after teardown. Regression risk is very low: the complete
diff is five changed lines of prose, and the replacement agrees with the
local implementation. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the direct contradiction
in the local guide, the presence of both runtime prerequisites,
subsystem review, regression-test coverage, and clean application. The
limiting factor is severity. I did not boot this checkout to rerun the
cpuset selftest, and the number of users who encountered the misleading
wording is unverified.

**9.2 Record:** The six requested stable criteria evaluate as follows.
The local rules exclude trivial edits without user benefit. This change
corrects the meaning of a user-visible value. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both claims match the local
source. The revised RST parsed successfully, and the tree contains a
regression test for release persistence. |
| Fixes a real user-facing bug | PASS | The old guide predicts an empty
file in a configuration where the read handler returns boot-isolated
CPUs. |
| Important runtime issue | FAIL | Low-severity documentation defect. No
crash, corruption, deadlock, or security failure is claimed. |
| Small and contained | PASS | One paragraph, +3/−2. |
| No new feature or API | PASS | The file, its permissions, and its
behavior already exist. |
| Applies to this tree | PASS | Exact patch passed the local apply
check. |

**9.3 Record:** The requested documentation-fix exception applies. The
incorrect statement concerns observable behavior.

**9.4 Record:** Backport the paragraph unchanged to this checkout.

### Verification

- **Phase 1:** Matched the subject in path-limited history and read the
  original commit with `git show`. Its author, message, and five
  trailers match the supplied candidate.
- **Phase 2:** Inspected the complete patch and `--numstat`. Docutils
  parsed both revisions as the same `cpuset.cpus.isolated` definition-
  list entry with the intended change in text.
- **Phase 3:** Blamed the guide, initializer, and release guard.
  Inspected the introducing commits, recent file history, author
  history, and `MAINTAINERS`. `git merge-base --is-ancestor` verified
  the release boundaries and all four relevant implementation/interface
  commits against `HEAD`.
- **Phase 4:** Ran `b4 dig`, `-a`, `-w`, and `-m`. Read the three
  revision threads and searched the stable archive by subject and
  interface name. Direct web and Atom fetches failed, but the mailing-
  list messages were retrieved through `b4`, lore mboxes, and `lei`. A
  temporary-space error saving the separate regression-test thread was
  recovered by reading it as a stream.
- **Phase 5:** Used scoped Git and source searches to trace boot
  parsing, partition writes and removal, mask updates, root-file
  registration, and reads. Cross-checked the parameter guide and the
  selftest’s expected boot mask.
- **Phase 6:** Verified the tag, Makefile version, unchanged local
  source files, and stale paragraph. The exact upstream patch passed the
  apply and whitespace checks. Temporary sandbox-space failures on
  source and history reads were retried successfully.
- **Phase 7:** Read the cgroup and cpuset maintainer entries and the
  latest 20 local `kernel/cgroup` commits.
- **Phase 8:** Checked Kconfig, cgroup file-mode generation, and the
  isolation parser. Severity and risk are assessments based on the
  observed interface discrepancy and the prose-only diff.
- **Phase 9:** Compared the findings with the checkout’s stable rules
  and the requested documentation exception. No live-boot test result or
  affected-user count is assumed.

**YES**

 Documentation/admin-guide/cgroup-v2.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index f8bc721ec408f..4afca41193adc 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2657,8 +2657,9 @@ Cpuset Interface Files
 	A read-only and root cgroup only multiple values file.
 
 	This file shows the set of all isolated CPUs used in existing
-	isolated partitions. It will be empty if no isolated partition
-	is created.
+	isolated partitions or isolated at boot time via the "domain"
+	flag of "isolcpus". The latter remain listed even after any
+	partition using them is released.
 
   cpuset.cpus.partition
 	A read-write single value file which exists on non-root
-- 
2.53.0

