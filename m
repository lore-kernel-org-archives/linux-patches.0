Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873491;
	b=sCUxu+YYEpyndJk8CL8Id4RsiWg9mbPoR4MeoD3PkoFWaOVjsmdUKrrOH9sPWYEzDw1M
	 xoY3x0fibcNwCzscxZhsZVm5/DYmQIdRsj6Zt9+3sklBZ9VlzqIVp9yASGfFeVRLvO2Pj
	 TjKh+a2RpOqgq3kVdJNCpztgxrQzOFxJKp3tz7/q1rIp4tiySPLCAeVCiUJ0iWIjzhaxZ
	 qeUFI68eM1gEtvLir42kEwTquczfKFjXDqAto0Si70mh83O9BQ2OSLptu0SSkgrwlXSRF
	 V8EmdDccwReKLJmu3Yib6525c2mTX1sibKfsK5QKeii2y4GkTnghz8sz6wOmY3hue2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=loaae28MOaCMH1lUs5I2nexj0EWlRP9qaIJJudz5uR8=;
	b=0b4TmzGzbxNr0goyf0O1z1/QB4sx8bLrd1J2RCG8E7vdDe0wielFLGEBtTaQRZ82ZbOc
	 h4yZAovf1mLnQNwN93tZKgalfDNdqP+W+yaDIzt/dQCkCjfgyKoFyKU+n5Bmeed563/iX
	 NNsVnmBZa82Y15TAe00vYvah/gONgsjmCHAb1oW4wFHlusgBlzpZ9rL+Dcj6Mntxnr7/3
	 fCdpSSDxKv5h6MbT80c5Mm2VbVHKSvDX0V9sy3l3C6VTnLq6OPCNc1x2ADLAQuBw3RO4A
	 o3yG9yOPgvB6xLhHZSwt026+7oY18zegVe0U4otLxPVeaty5DcZqNlx5XY8Ts+JivEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaOwzuli;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFE96086CFC;
	Mon, 21 Dec 2026 17:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaOwzuli
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8FD91F000DA;
	Mon, 21 Dec 2026 17:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873491;
	bh=loaae28MOaCMH1lUs5I2nexj0EWlRP9qaIJJudz5uR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UaOwzuli/DZ/hJqeaY+DARW4LN1Fv1eIu2idLewfAU+cP8YGwblc2pead0Q6hjK7P
	 RP7GGftqK/KFKCj/uOiZAfyItDouRP1cOJxLCixZlLu3anGsJuWncDQE0nQ1vT7KPx
	 idb9lIbGZpmMNCjvhnRmvPzYN/Cu7YYLE9/aDynQmJZwm06avkaFnJLBerOzBjQOWF
	 8b2RRPrGe5t0ku+q85Pw5cp/c5j1VTxde7qK09SnQ656cg6UT+kgbObAdJU3mm3sow
	 p7Us8TDdSfgEiOB6Olb/r3uBcUFg9PFYOXKnqh4XON9l6aZWfoI3akPozufvI4NYvF
	 l3JsVJ6ZYGg2Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shivang Upadhyay <shivangu@linux.ibm.com>,
	Anushree Mathur <anushree.mathur@linux.vnet.ibm.com>,
	Anushree Mathur <anushree.mathur@linux.ibm.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>,
	mpe@ellerman.id.au,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] powerpc/fadump: collect dump when CPU_STATE_DATA is less than reserved
Date: Mon, 21 Dec 2026 11:51:13 -0500
Message-ID: <20261221171316.1184659-158-sashal@kernel.org>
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

From: Shivang Upadhyay <shivangu@linux.ibm.com>

[ Upstream commit b3d75e2bc299a759de2fd11649c7ed275b1b2067 ]

During Fadump in Qemu VM, when maxcpus value is set to more than current
cpus, following failure is observed.

    [    0.045806] [      T1] rtas fadump: Dump taken by platform is
        incomplete (0)

This is because the CPU_STATE_DATA is allocated for maxcpus, while the
data is only filled for current cpus. As per current implementation
of Fadump, dumped_bytes and source_len for a region have to match,
Which is failing for qemu's case, Even tough the dumped bytes are
reported correctly for only the current cpus. After this /proc/vmcore
generatition also fails.

Allowing dumped_bytes to be lesser than or equal to allocated length, for
CPU_STATE_DATA Fadump region.

Reported-by: Anushree Mathur <anushree.mathur@linux.vnet.ibm.com>
Closes: https://lore.kernel.org/all/5e66daf4-3f55-4044-94a5-4f50bb040849@linux.ibm.com/T/#u
Tested-by: Anushree Mathur <anushree.mathur@linux.ibm.com>
Reviewed-by: Sourabh Jain <sourabhjain@linux.ibm.com>
Signed-off-by: Shivang Upadhyay <shivangu@linux.ibm.com>
[Maddy: Fixed ppc -> powerpc in title]
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20260928101646.415278-1-shivangu@linux.ibm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: "powerpc/fadump: collect dump when CPU_STATE_DATA
is less than reserved" (mainline `b3d75e2bc299a`)

**Local tree:** v7.3.6. The commit is not in this tree, and it applies
cleanly.

**Recommendation: backport.** In a pseries guest started with `maxcpus`
greater than the current CPU count, the capture kernel rejects the
firmware dump, so no vmcore is produced. The fix is a 15-line change
confined to one validation check, follows PAPR, and was reviewed and
tested.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `powerpc/fadump` (pseries RTAS). Verb
  "collect dump when…", which means "stop rejecting valid dumps". It is
  a bug fix.
- **1.2 Tags.**
  - Reported-by and Tested-by: Anushree Mathur (IBM).
  - Reviewed-by: Sourabh Jain (fadump developer).
  - Signed-off-by: Madhavan Srinivasan (powerpc maintainer).
  - Closes: a lore bug report. Link: the v5 posting.
  - No Fixes: tag and no Cc: stable, which is expected for this review.
- **1.3 Body.**
  - With `maxcpus > cpus`, firmware sizes the CPU_STATE_DATA region for
    `maxcpus` but fills it only for present CPUs.
  - The kernel requires `bytes_dumped == source_len`, prints "Dump taken
    by platform is incomplete (0)", and vmcore generation fails.
- **1.4 Hidden fix?** No. It is an open bug fix for validation that is
  too strict.

## Phase 2: Diff

- **2.1 Scope.** One file, `arch/powerpc/platforms/pseries/rtas-
  fadump.c` (+15/-3), one function, `rtas_fadump_process()`. A small
  single-file fix.
- **2.2 Behaviour change.**
  - It now decodes `bytes_dumped` and `source_len` once.
  - For CPU_STATE_DATA it accepts `bytes_dumped <= source_len`.
  - HPTE and REAL_MODE regions still need an exact match.
  - `bytes_dumped > source_len` is still rejected, now reported as
    "corrupted".
  - It adds a pr_debug line.
  - The PARAM_AREA check is rewritten to use the decoded locals, with
    the same meaning.
- **2.3 Mechanism.** Logic fix: a size check that is too strict rejects
  a valid, PAPR-conformant partial CPU-state dump.
- **2.4 Quality.**
  - The boolean `!(eq || (cpu && le))` is correct.
  - The equality case behaves exactly as before.
  - The consumer, `rtas_fadump_build_cpu_notes()`, walks only `num_cpus`
    entries from the REGSAVE header and checks each CPUSTRT marker, so a
    shorter region is parsed correctly.
  - Regression risk is minimal. The code runs only in the capture kernel
    after a crash.

## Phase 3: Git history

- **3.1 Blame.** The check and the per-region loop come from
  `78d5cc15fb7d1` ("add support for multiple boot memory regions", 2024,
  v6.10-era). The equality requirement goes back to `f35120115b767`
  (2019). The buggy code is present in this tree.
- **3.2 Fixes: target.** None given.
- **3.3 File history.** The newest local change is `b3580dd1c68ce` (RTAS
  busy-wait timeout). This file is identical to the upstream parent of
  the fix. It is a standalone patch, not part of a series.
- **3.4 Author.** Shivang Upadhyay (IBM) is a fadump contributor;
  another commit of theirs is `6ed8332639853` (kmsg_dump in the fadump
  panic path), which is unrelated. The patch was merged by the powerpc
  maintainer.
- **3.5 Dependencies.** None. `git apply --check` succeeds on v7.3.6.

## Phase 4: Mailing list

- **4.1 History.**
  - `b4 dig -a` finds v4 (2026-08-28) and v5 (2026-09-28); the merged
    commit is v5.
  - v1 was a QEMU patch padding placeholder CPU entries, posted on qemu-
    devel. During review, Aditya Gupta pointed out that QEMU follows
    PAPR and asked whether the fix belongs in the kernel.
  - v2 moved the fix to the kernel.
  - On v2, Sourabh Jain wrote: "as per PAPR, firmware only promises to
    send CPU data of online CPUs, so it is OK to accept bytes dumped
    less than the source_len for CPU_STATE_DATA." His other comments
    were style points (checkpatch, a redundant variable).
  - There were no NAKs.
- **4.2 Reviewers.** Sourabh Jain reviewed it. linuxppc-dev, the powerpc
  maintainers (mpe, npiggin, chleroy) and Maddy were on Cc. Maddy
  applied it (b4-ty on 2026-10-14).
- **4.3 Bug report.**
  - Reported against a distro 6.12-based kernel running on QEMU pseries
    with `-smp 8,maxcpus=64`.
  - Symptom: "Dump taken by platform is incomplete (0)", followed by a
    storm of OOPSes and a guest crash.
  - The reporter retested with the fix and gave Tested-by.
- **4.4 Series.** Single patch.
- **4.5 Stable discussion.** Not checked: a direct lore web search
  returned 403, and a `lei` query I tried found nothing.

## Phase 5: Code semantics

- **5.1–5.3 Call path.**
  - `rtas_fadump_process()` is called only through
    `fw_dump.ops->fadump_process`.
  - That is called from `fadump_process()` in
    `arch/powerpc/kernel/fadump.c`, early in capture-kernel boot, when
    `dump_active` is set.
  - On failure it jumps to `err_out`, which calls
    `fadump_invalidate_release_mem()`: the elfcorehdr is dropped, the
    preserved memory is released, and `/proc/vmcore` is never exported.
- **5.4 Reachability.** Any pseries LPAR or KVM guest using fadump whose
  firmware dumps fewer CPUs than it reserved space for. With QEMU, that
  means any guest with `maxcpus > cpus`, which is common with libvirt
  CPU-hotplug setups. It is not triggered by unprivileged users; it
  happens after any kernel crash.
- **5.5 Similar patterns.** The PARAM_AREA case still uses an exact
  match, which is fine there.

## Phase 6: Local tree

- **6.1** The buggy check sits at `arch/powerpc/platforms/pseries/rtas-
  fadump.c:472` and is identical to the upstream pre-image.
- **6.2** The patch applies cleanly; the file has no divergence from
  upstream.
- **6.3** No earlier or alternative fix is present.

## Phase 7: Subsystem

- **7.1** powerpc pseries firmware-assisted dump: platform-specific, but
  it is the main crash-dump mechanism on IBM Power.
- **7.2** The subsystem is mature and moderately active.

## Phase 8: Impact and risk

- **8.1 Who is affected.** pseries users (KVM guests and possibly
  PowerVM) with fadump enabled and fewer online CPUs than the firmware
  reserved for.
- **8.2 Trigger.** Deterministic: every fadump capture in that
  configuration.
- **8.3 Severity.**
  - The crash dump is lost: no vmcore, so post-mortem analysis of
    production crashes is impossible.
  - The reporter also saw a cascade of OOPSes in the capture kernel. I
    did not establish that they are caused by the failed-processing
    path, so they do not drive this decision.
- **8.4 Benefit vs risk.** Medium-high benefit: the crash-dump feature
  becomes usable again. Very low risk: a few lines, only the capture-
  kernel path, exact-match behaviour unchanged.

## Phase 9: Synthesis

**For backporting:**
- It is a real, reported, reproducible failure, and the reporter tested
  the fix.
- Reviewed by a fadump developer and merged by the powerpc maintainer.
- PAPR only guarantees data for online CPUs, so the old check was wrong.
- The fix is small, clean, and self-contained.
- The bug is in this tree, and the reporter hit it on a distro
  6.12-based kernel.

**Against backporting:**
- Platform-specific.
- The most visible trigger is QEMU's pseries fadump, which is fairly
  recent.

**Unresolved:**
- Whether PowerVM ever reports a short CPU_STATE_DATA.
- What causes the OOPS cascade.
- Whether stable has discussed this before.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (Tested-by, logic checked) |
| 2. Fixes a real bug | PASS |
| 3. Important issue | PASS (lost crash dump, MEDIUM-HIGH) |
| 4. Small and contained | PASS (+15/-3, one function) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS (clean) |

**Exception category:** Not strictly one. In practice it works like a
firmware-compatibility workaround.

## Verification

- [Phase 1] Read the full commit message of `b3d75e2bc299a` on
  `origin/master`; all tags confirmed as listed.
- [Phase 2] Read the local `rtas_fadump_process()` and
  `rtas_fadump_build_cpu_notes()`: the notes builder loops over
  `num_cpus` from the header and checks CPUSTRT for each.
- [Phase 2] `cpu_state_data_size` comes from the firmware's
  `ibm,configure-kernel-dump-sizes` (`rtas_fadump_dt_scan`), confirming
  source_len is set by the firmware.
- [Phase 3] `git blame`: lines 460–483 come from `78d5cc15fb7d1` (2024),
  the comment from `f35120115b767` (2019).
- [Phase 3] `git merge-base --is-ancestor`: the commit is NOT in HEAD.
  `git describe --contains` places it in mainline after 7.3.
- [Phase 3] `git diff b3d75e2bc299a~1 HEAD -- rtas-fadump.c/.h`: empty,
  so the file is identical. `git apply --check`: applies cleanly.
- [Phase 4] `b4 dig -a`: v4 and v5 found. The v5 mbox has only the patch
  and the maintainer's b4-ty, with no objections.
- [Phase 4] Read the v1/v2 QEMU threads and the v2 kernel thread
  (Aditya's PAPR argument, Sourabh's review); confirmed there were no
  NAKs.
- [Phase 4] Read the original bug report: distro 6.12 kernel, QEMU `-smp
  8,maxcpus=64`, the "incomplete (0)" error, and the OOPS traces.
- [Phase 5] `arch/powerpc/kernel/fadump.c`: `fadump_process()` jumps to
  `err_out` and calls `fadump_invalidate_release_mem()`.
  `elfcorehdr_addr` is never set, so there is no vmcore.
- [Phase 6] `git describe HEAD` = v7.3.6; the buggy check is at line
  472.
- UNVERIFIED: the root cause of the OOPS cascade seen in the report.
- UNVERIFIED: whether PowerVM firmware triggers the same mismatch.
- UNVERIFIED: stable-list history (lore web search returned 403; the
  `lei` query found nothing).
- UNVERIFIED: no ppc64 build was run locally. The file is identical to
  upstream, so the upstream build applies.

**YES**

 arch/powerpc/platforms/pseries/rtas-fadump.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/rtas-fadump.c b/arch/powerpc/platforms/pseries/rtas-fadump.c
index 3bb4ac2ab6cc3..9b9e09f3d9000 100644
--- a/arch/powerpc/platforms/pseries/rtas-fadump.c
+++ b/arch/powerpc/platforms/pseries/rtas-fadump.c
@@ -459,6 +459,8 @@ static int __init rtas_fadump_process(struct fw_dump *fadump_conf)
 	/* Check if the dump data is valid. */
 	for (int i = 0; i < be16_to_cpu(fdm_active->header.dump_num_sections); i++) {
 		int type = be16_to_cpu(fdm_active->rgn[i].source_data_type);
+		uint64_t bytes_dumped = be64_to_cpu(fdm_active->rgn[i].bytes_dumped);
+		uint64_t source_len = be64_to_cpu(fdm_active->rgn[i].source_len);
 		int rc = 0;
 
 		switch (type) {
@@ -469,10 +471,20 @@ static int __init rtas_fadump_process(struct fw_dump *fadump_conf)
 				pr_err("Dump taken by platform is not valid (%d)\n", i);
 				rc = -EINVAL;
 			}
-			if (fdm_active->rgn[i].bytes_dumped != fdm_active->rgn[i].source_len) {
-				pr_err("Dump taken by platform is incomplete (%d)\n", i);
+
+			/*
+			 * Make sure that dump is collected for entire region.
+			 * CPU_STATE_DATA region is allowed to dump less than allocated space.
+			 */
+			if (!(bytes_dumped == source_len ||
+			(type == RTAS_FADUMP_CPU_STATE_DATA && bytes_dumped <= source_len))) {
+				pr_err("Dump taken by platform is %s (%d)\n",
+					(bytes_dumped < source_len ? "incomplete" : "corrupted"), i);
+				pr_debug("type -> %d, bytes_dumped -> %llx, source_len -> %llx\n",
+					 type, bytes_dumped, source_len);
 				rc = -EINVAL;
 			}
+
 			if (rc) {
 				pr_warn("Region type: %u src addr: 0x%llx dest addr: 0x%llx\n",
 					be16_to_cpu(fdm_active->rgn[i].source_data_type),
@@ -482,7 +494,7 @@ static int __init rtas_fadump_process(struct fw_dump *fadump_conf)
 			}
 			break;
 		case RTAS_FADUMP_PARAM_AREA:
-			if (fdm_active->rgn[i].bytes_dumped != fdm_active->rgn[i].source_len ||
+			if (bytes_dumped != source_len ||
 			    fdm_active->rgn[i].error_flags != 0) {
 				pr_warn("Failed to process additional parameters! Proceeding anyway..\n");
 				fadump_conf->param_area = 0;
-- 
2.53.0

