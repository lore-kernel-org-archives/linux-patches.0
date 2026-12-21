Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873274;
	b=nJMUGrzaNNCxZJVPlyu3AVz5cQaaTZFdjUgpkjE9Uq0HZngVvHioPF4tLoT8xTB03T5t
	 oT+DYsTy5/+frds4vZYrgka9dlj9uxxe/IDI9rcRrwlY1Dez4buhSG+NQos7Pa3wuLKhA
	 fpXl3RQwutobcQ72BUJspVW+P79I6wEovkkWUruLSm7NtTKulLR1pM4bWkEHVQNT8DecM
	 Zk0CEj05KbymkgrS5pHhHrm7LD2DD77pS8M7nErAToUKfGsco/y8XkClQa9mAaBFxQy/r
	 V1zHNAYYq6kBdDGRDWKodwvGe4e2opeyEOuLIedwZr55njzgHbrTAArzAPPpEV07JDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FZ1KUDte8zGAfHsef5Bd6uWBAeAQm1OCbBaOGctfTaQ=;
	b=OsySNeelZbPX/GZCKUYx92A+0M/7zP25d7Fzl0OZ/Z8DgJTMNvIUfCbrFF0BFo8socZ3
	 0IErFw8tul3p4OS4v7NjODoaKDKAYty+B+/lQ0+7pFw+EzaAXJjNL25J4x/cw6kEizgFF
	 y9QdmGgS2o7EFJKUFDgL/WSNeFycjyopHDIaJQjdshxsI8sgCV2SSxbp4qtreSNCQ9ys0
	 wAMqbyzajLBCKkgwn66NiY03FwXtMvV22cfOJfZPFcZ4Hz1T/crjwTKVpVdImI6z72BuM
	 z/CIWnwnifXQHPs1lmXr3WYEwAQH6zp31hFdWwU9acbCR49K/nF0CFVbCSF95w59Nxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGmNQLw8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA7660A381D;
	Mon, 21 Dec 2026 17:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGmNQLw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46691F000DA;
	Mon, 21 Dec 2026 17:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873274;
	bh=FZ1KUDte8zGAfHsef5Bd6uWBAeAQm1OCbBaOGctfTaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gGmNQLw8yNtZsWfs781U3CXUm7ZW9B1AUfnTxVhj3SiCoMF5VFo0ECEcM4771+hxt
	 pdJv+AwxwENQ+T+31rOiNB/dszvRmrn/iXGKct/hS7XWHGTXbqcSh0uwWAILJ2HbjX
	 U+SOOovMEe7tuskevZOiGd4sbKrWONKo6MoGULvnhrQI98Nj76B7dWxhK+J79JAVeW
	 npypm2LqVcMzAdd1RCWnwmos5MrvOGpJL/jKSDTJj1O+iEY4fqRBPo/+LenLDKHq5t
	 F+ru+p1+e0nm9YPHOgmD5UrNqEHX4RydhQDqWNnQ2g16ANJbfdiZi8gduk7ynzNqkE
	 IrQ2LwEddvzRw==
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
Subject: [PATCH AUTOSEL 7.3-6.1] docs: cgroup-v2: Describe effective CPUs of partition roots
Date: Mon, 21 Dec 2026 11:49:16 -0500
Message-ID: <20261221171316.1184659-41-sashal@kernel.org>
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

[ Upstream commit aa4decd2d9ee506b9878c9c4617f29cc08fc41e9 ]

The cpuset.cpus.effective description says that the effective CPUs are
granted by the parent and are normally a subset of cpuset.cpus. This
does not always hold for a valid non-root partition root. Its effective
CPUs are the active CPUs in cpuset.cpus.exclusive.effective after CPUs
assigned to valid child partition roots are removed.

If cpuset.cpus.exclusive differs from cpuset.cpus, the effective CPUs
may therefore be outside cpuset.cpus. Remote partitions also do not
necessarily get their CPUs from their immediate parent.

Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
Reviewed-by: Waiman Long <longman@redhat.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `aa4decd2d9ee5` to the checked-out **Linux v7.3.6** tree. Its
guide gives administrators the wrong rule for interpreting
`cpuset.cpus.effective` on a valid non-root partition. The local
implementation supports the behavior described by the patch, both
diagrams match the code, and the documentation change applies cleanly on
its own.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `docs: cgroup-v2`, verb `Describe`. The commit corrects
the description of effective CPUs for cpuset partition roots. |
| 1.2 Tags | `Suggested-by: Ridong Chen <ridong.chen@linux.dev>` ·
`Reviewed-by: Ridong Chen <ridong.chen@linux.dev>` · `Signed-off-by:
Guopeng Zhang <zhangguopeng@kylinos.cn>` · `Reviewed-by: Waiman Long
<longman@redhat.com>` · `Signed-off-by: Tejun Heo <tj@kernel.org>`.
These are all five trailers. |
| 1.3 Body | The old description says effective CPUs come from the
parent and normally form a subset of `cpuset.cpus`. A valid non-root
partition can have effective CPUs outside that request, and a remote
partition can obtain CPUs from the top cpuset. The observable symptom is
a control-file value the guide predicts incorrectly. The message
identifies no affected version or runtime failure. |
| 1.4 Hidden fix | `Describe` understates the change. The patch corrects
a verifiably inaccurate statement about an existing userspace interface.
|

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `Documentation/admin-guide/cgroup-v2.rst`,
**49 insertions and 10 deletions**. It changes one control-file entry
and no functions. |
| 2.2 Before and after | The old entry applies the parent/subset rule
generally. The replacement explains parent inheritance for members and
invalid roots, then gives the separate calculation for valid non-root
partitions. Two diagrams demonstrate the results. |
| 2.3 Mechanism | For a valid non-root partition, the controller filters
its effective exclusive allocation to active CPUs and removes CPUs
assigned to valid child partitions. In the example, `cpuset.cpus=0-3`,
the exclusive allocation is `2-5`, CPU 5 is offline, and no child has an
allocation. The effective result is `2-4`. **CPU 4 is the concrete
counterexample to the old subset rule.** |
| 2.4 Quality | The wording matches the local mask calculations.
Docutils parsed both diagrams, and independent set-arithmetic checks
passed for all four illustrated outcomes. The patch changes only prose
and examples, so its regression risk is confined to documentation
accuracy. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame attributes the old paragraph to
`4ec22e9c5a90e`, first present in the v5.0 release cycle. The wording
predates the behavior that made it misleading. Remote partitions arrived
with `181c8e091aae1` in the v6.7 cycle. The decisive change for the
subset claim was `737bb142a00d5`, which made `cpuset.cpus.exclusive`
independent of `cpuset.cpus` in the v6.11 cycle. All three are ancestors
of local `HEAD`. |
| 3.2 `Fixes` target | The commit has no `Fixes` trailer. Blame, the
feature commits, and release-tag ancestry establish the relevant history
independently. |
| 3.3 Related changes | The preceding upstream commit, `7abedcd2ab797`,
documents boot-isolated CPUs in `cpuset.cpus.isolated`. The local guide
also includes `8c6412fecad0c`, concerning a child root under an isolated
parent. Neither supplies text or behavior required by this hunk. |
| 3.4 Author | Guopeng Zhang is a recurring cpuset contributor. Path-
limited history includes the boot-isolation implementation
`6c37d7e074a4b`, its selftest `87d347a8c8545`, and `024e82e1d39e2` in
`update_prstate()`. `MAINTAINERS` identifies Waiman Long as cpuset
maintainer and Ridong Chen as reviewer. |
| 3.5 Prerequisites | The exclusive-mask interfaces, remote partitions,
and independent exclusive CPU selection are present locally. The commit
was submitted as patch 2/2 and applies independently of patch 1/2. |

### Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the committed diff by
patch ID to **v3 2/2**. In v1, Ridong Chen requested separate diagrams
for valid roots and member/invalid roots. In v2, he requested an offline
CPU to distinguish the two effective masks and offered his review tag.
V3 incorporated both requests. Waiman Long reviewed the series. The
retrieved discussions contained no outstanding objection or stable
nomination. [v1 review](https://lore.kernel.org/r/8ecbc327-cd54-439c-
8493-78ceb11645bb@linux.dev/) · [v2 review](https://lore.kernel.org/r/4c
5c4ec8-ef44-47d7-99b5-355b5ffdfcf9@linux.dev/) · [v3 patch](https://lore
.kernel.org/r/20260922092034.68840-3-guopeng.zhang@linux.dev/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Long, Chen, cgroup
maintainers Tejun Heo, Johannes Weiner and Michal Koutný, Jonathan
Corbet, and the cgroups, linux-doc and linux-kernel lists were included.
Long’s series review is explicit. [Maintainer review](https://lore.kerne
l.org/r/9fadb6a1-df92-4c8f-96f3-f5fdf43e68d4@redhat.com/) |
| 4.3 Bug report | No `Reported-by` or `Link` trailer identifies a
separate incident. Review establishes the documentation discrepancy. The
number of affected users is unverified. |
| 4.4 Series | Patch 1 describes `cpuset.cpus.isolated`. Patch 2
describes `cpuset.cpus.effective`. The cover letter identifies them as
separate corrections, and the local apply check confirms their
independence. [Series cover letter](https://lore.kernel.org/r/2026092209
2034.68840-1-guopeng.zhang@linux.dev/) |
| 4.5 Stable discussion | Stable-list archive searches for the exact
subject and related `cpuset.cpus.effective` documentation subjects
returned no matches. This is a search result, not evidence of a
maintainer decision. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function changes. The relevant local
implementations are `compute_effective_cpumask()`,
`compute_partition_effective_cpumask()`, `compute_excpus()`,
`remote_partition_enable()`, and `cpuset_common_seq_show()`. |
| 5.2 Callers | `update_cpumasks_hier()` selects the partition or
ordinary calculation according to partition validity and remote state.
`cpuset_hotplug_update_tasks()` also uses these helpers. The
`cpus.effective` file registers `cpuset_common_seq_show()` as its read
handler. |
| 5.3 Callees | The ordinary calculation intersects the request with the
parent’s effective mask and copies the parent mask if that intersection
is empty on v2. The partition calculation calls `compute_excpus()`,
intersects with `cpu_active_mask`, then subtracts each still-valid child
partition’s `effective_xcpus`. Remote enablement calls
`partition_xcpus_add()` with a null parent argument, which selects
`top_cpuset`. |
| 5.4 Reachability | A cpuset configuration write reaches
`cpuset_write_resmask()`, a mask update, and hierarchy recomputation.
Reading `cpuset.cpus.effective` prints the resulting
`cs->effective_cpus`. The discrepancy is directly visible through the
documented file. |
| 5.5 Similar cases | The local partition selftest contains expected
masks for a remote partition using CPUs `2-3` while its immediate parent
has effective CPU `4`, and for a member inheriting its parent’s CPUs
after its request is cleared. These expectations corroborate both sides
of the distinction. [Mask calculation](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:2203) · [Read handler](/home/sasha/linux-
cve/kernel/cgroup/cpuset.c:3607) · [Selftest cases](/home/sasha/linux-
cve/tools/testing/selftests/cgroup/test_cpuset_prs.sh:266) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138e`. The Makefile agrees. The misleading paragraph is
present verbatim, alongside the implementation that contradicts it.
[Local guide](/home/sasha/linux-cve/Documentation/admin-
guide/cgroup-v2.rst:2539) |
| 6.2 Backport difficulty | **Clean apply.** Both `git apply --check
--verbose` against the working tree and `git apply --cached --check
--verbose` against the index accepted the upstream diff. No adjustment
is required. |
| 6.3 Equivalent fixes | Local commits `641635cbb850e` and
`bc6f75f16ceb8` address mask recomputation and partition validity.
Inspection of the current guide confirms that the inaccurate paragraph
remains. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | **IMPORTANT** — the cgroup v2 cpuset controller’s
administration guide. The affected interface reports CPU availability
for cpuset-enabled cgroups. |
| 7.2 Activity | The last 20 non-merge changes under `kernel/cgroup/`
include work on effective CPU calculation, partition validity, and
remote partition updates. The local implementation was therefore checked
directly, including those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Administrators and readers interpreting cgroup v2
cpuset partitions on `CONFIG_CPUSETS` systems. |
| 8.2 Trigger | The subset error becomes visible when a valid partition
has an active exclusive CPU outside `cpuset.cpus`. The parent-source
error is visible with a remote partition. Observing either requires read
access to the file. Remote partition creation checks `CAP_SYS_ADMIN`.
Neither discrepancy depends on a race. Frequency in deployed systems is
unverified. |
| 8.3 Severity | **LOW.** The guide can lead a reader to misinterpret a
correct CPU assignment. The identified defect is in the description. No
crash, corruption, or scheduling failure was reported for this patch. |
| 8.4 Risk and benefit | The benefit is specific and demonstrable: the
corrected rule predicts the CPU list an administrator actually reads.
Backport risk is very low because the patch changes one guide entry,
applies cleanly, and has subsystem review. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes a concrete
counterexample in the local implementation, reviewed wording, verified
examples, and clean standalone application. The limiting factor is low
severity. Deployment frequency and the number of readers affected remain
unknown.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Checked both calculation paths,
validated all example outcomes, and parsed both diagrams with Docutils.
|
| Fixes a real user-facing bug | PASS | The current guide predicts the
wrong relationship between two readable CPU masks. |
| Important runtime failure | FAIL | The demonstrated impact is
incorrect administration guidance, with low severity. |
| Small and contained | PASS | One hunk in one guide entry, `+49/−10`,
including both diagrams. |
| No new feature or API | PASS | The patch documents existing control
files and changes no executable code. |
| Applies to the local tree | PASS | Both working-tree and index dry
runs succeeded. |

**9.3 Record:** The requested documentation-fix exception applies. This
corrects the meaning of a userspace-visible value and has a concrete
benefit beyond editorial cleanup. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10)

**9.4 Record:** The technical evidence supports taking this commit alone
for v7.3.6.

### Verification

- **Phase 1** — Located the commit by a path-limited subject search on
  `origin/master`. `git log` and `git show` confirmed its identity,
  author, body, and five trailers.
- **Phase 2** — Compared the supplied preimage and postimage blobs, raw
  diff, and numstat. Confirmed one documentation hunk and its line
  counts. Docutils parsed the changed subsection into two literal
  diagrams. Four independent set-arithmetic checks passed.
- **Phase 3** — Blamed the paragraph at both the candidate’s parent and
  local `HEAD`. Read the feature commits and checked ancestry against
  `HEAD` and bounding release tags. Path-limited file, author, and
  function-name histories identified the companion patch and related
  implementation changes. Checked reviewer roles in
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:6674).
- **Phase 4** — Ran `b4 dig -c`, `-a`, and `-w`, retrieved all three
  revision threads with `b4 mbox`, and read the reviewer replies and
  cover letters. Direct web access to lore failed, including HTTP 403
  responses. The b4 archive supplied the messages and stable-list search
  results. Initial temporary-file and b4 API attempts failed and were
  superseded by successful in-memory retrieval.
- **Phase 5** — No semcode tools were available. Source searches traced
  cgroup file registration, write handlers, hierarchy and hotplug
  calculations, remote allocation, and the read handler. Inspected the
  matching selftest expectations.
- **Phase 6** — Verified the checkout with `git describe`, `git rev-
  parse`, and the Makefile. Confirmed the examined guide and
  implementation matched `HEAD`. Checked the current paragraph, related
  local commits, and both clean-apply results.
- **Phase 7** — Read the cgroup and cpuset maintainer entries and the
  last 20 non-merge subsystem commits.
- **Phase 8** — Checked the Kconfig entry, remote enablement privilege
  check, control-file read path, and patch scope. **Unverified:**
  deployment frequency and affected-user count. No live partition or
  CPU-hotplug selftest was run.
- **Phase 9** — Compared the verified results with the checkout’s stable
  rules and the requested documentation exception. Sandbox mount
  failures interrupted several initial reads. The substantive checks
  reported above completed on retry.

**YES**

 Documentation/admin-guide/cgroup-v2.rst | 59 ++++++++++++++++++++-----
 1 file changed, 49 insertions(+), 10 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 4afca41193adc..2c445829e24d2 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2536,16 +2536,55 @@ Cpuset Interface Files
 	A read-only multiple values file which exists on all
 	cpuset-enabled cgroups.
 
-	It lists the onlined CPUs that are actually granted to this
-	cgroup by its parent.  These CPUs are allowed to be used by
-	tasks within the current cgroup.
-
-	If "cpuset.cpus" is empty, the "cpuset.cpus.effective" file shows
-	all the CPUs from the parent cgroup that can be available to
-	be used by this cgroup.  Otherwise, it should be a subset of
-	"cpuset.cpus" unless none of the CPUs listed in "cpuset.cpus"
-	can be granted.  In this case, it will be treated just like an
-	empty "cpuset.cpus".
+	It lists the active CPUs available to tasks in this cgroup.
+
+	For a cgroup that is not a valid partition root, an empty
+	"cpuset.cpus" makes "cpuset.cpus.effective" show all CPUs
+	available from the parent cgroup. Otherwise, it is a subset
+	of "cpuset.cpus" unless none of the requested CPUs can be
+	granted. In that case, it is treated like an empty
+	"cpuset.cpus".
+
+	For example::
+
+	  P (cpuset.cpus.effective=0-3)
+	  |
+	  +-- C0 (member):       cpuset.cpus=1-2
+	  |                      cpuset.cpus.effective=1-2
+	  +-- C1 (invalid root): cpuset.cpus=4-5
+	  |                      cpuset.cpus.effective=0-3
+	  \-- C2 (member):       cpuset.cpus=<empty>
+	                         cpuset.cpus.effective=0-3
+
+	C0 gets CPUs 1-2 because they are available from P.
+	None of C1's requested CPUs 4-5 are available from P, so C1 uses P's
+	effective CPUs 0-3 instead.
+	C2 has an empty "cpuset.cpus" and therefore also uses P's effective
+	CPUs 0-3.
+
+	For a valid non-root partition root, "cpuset.cpus.effective" contains
+	the active CPUs from "cpuset.cpus.exclusive.effective" except
+	those granted to valid child partition roots. If
+	"cpuset.cpus.exclusive" is set to a value different from
+	"cpuset.cpus", the effective CPUs need not be a subset of
+	"cpuset.cpus".
+
+	For example, if CPUs 2-5 are allocated to P for exclusive use,
+	CPUs 2-4 are active, CPU 5 is offline, and none of CPUs 2-5 are
+	assigned to a valid child partition root::
+
+	  top (root)
+	  |
+	  \-- P (valid partition root)
+	      cpuset.cpus=0-3
+	      cpuset.cpus.exclusive=2-5
+	      cpuset.cpus.exclusive.effective=2-5
+	      cpuset.cpus.effective=2-4
+
+	P has 2-5 in "cpuset.cpus.exclusive.effective", including the
+	offline CPU 5. CPU 5 is excluded from "cpuset.cpus.effective",
+	leaving 2-4. The result also shows that "cpuset.cpus.effective"
+	need not be a subset of "cpuset.cpus", which is 0-3.
 
 	Its value will be affected by CPU hotplug events.
 
-- 
2.53.0

