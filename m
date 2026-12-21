Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874767;
	b=5Mjf9EbWRSjJPXvrxJAgwYTEgI6nzh56qNVFQjZG6jJ6JaujEV6PxSdWxh/d5AGPz5kL
	 iOZX/qm9rGEycgeURD6s4EMjwU2GK7Xf36w6leVSXbu9aeJcKY4qVOLHEVKu8J21BwWIu
	 8tGmll0A5FFtb1kUtHpC0hfAkBnT3UJiNHU2vh06Y1DiobP3TBVOnRB2qbTkfb3Fyc8u7
	 7k0t2Hvsu0nk92LeRxsJbYpQxucmHjlvOLkwNWZbv2Iv7uuwqxJnXOXQidm+DAuIR6K33
	 hXEk9Asukqrv1+dOYd8Al0v3uFnrTSLKwk5MCClwTN9EmbvaC/aXxZdFgixa8UFXUCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=TsUj6QETJMx/S+lCEGeTQGeNbdQEH8w1ax+X7SML7HY=;
	b=PUqiI4M6WXgc7Pm2rjB7t6ZzRRfZFfGwo9F9x4ibiPWSfjEEJbNOplJ+sDhVkjl4EdUk
	 j39yHKSAMDxM8Jv5WF81ouCVAglI1rvu/Gw0Ky3PC3R1ZlJTv3VAEVrM8trm2a6/8gQ1H
	 4V4d8H7kvNJujC77sV2BlSY2TKMI6N8COGukHwRzeDzZbzA7A+pQC4H+Rvev1WuHbtHDD
	 E9uQCCCaNb2Sb4YLix4ItFkckIOXNiZHFV5q6ngziZ9PH0MekrY8nAAOTQ/f3izo3AtW9
	 Ov0JvXbm8osS03ocWVHYng3AW6tmloFby8GQIcZkgdzCS7hyDGennUNzey2htE7XZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLhR0W3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F3A61464AA;
	Mon, 21 Dec 2026 17:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLhR0W3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C7C1F000DA;
	Mon, 21 Dec 2026 17:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874767;
	bh=TsUj6QETJMx/S+lCEGeTQGeNbdQEH8w1ax+X7SML7HY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SLhR0W3Z+mNctsKbvZB2p611vKeiHY9ok5i7gVdL/7tKOvQJba7IIt3EdliRiR5JZ
	 j9XT1k3no7TvbvCkS7QQiaHPCHg2Z1C3xKlVDWQCVEpwoGkANy14qQT92ayS2/5sl+
	 zIcG/eEH5EK34yNTE1F4vluiTCqUu+/SOQwTwdg0TbzEWUHwkAwG8KTWJaP5e+riCY
	 fWnQ6JOHPj6Cu0X9j5+Zm5EPu8tIHVbhKDDzdwRU2BW0hsJ/IzqbTzGua/brESVFZ4
	 vMCMGj14aCoBCFOeyvpu9BAEGgmx6OohTRFTNDbT6c4JpcblyE2LwXeZPfzgvNNaPt
	 QTm7FHshf8pOA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] tools/power/x86/intel-speed-select: Increase wait time after SST PP level switch
Date: Mon, 21 Dec 2026 12:02:45 -0500
Message-ID: <20261221171316.1184659-850-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit 8f91d453a541026ff7d00d9daa634228c8a2bf45 ]

After an Intel Speed Select Performance Profile (SST PP) level switch, hardware
takes time to update the HWP CAPABILITIES register. The current 2 ms wait time
is insufficient on some platforms, leading to stale capability readings.

Increase the wait time to 10 ms. Because level switching is an infrequent operation
done only during configuration and not in a fast path, the slight delay has
negligible impact.

Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: tools/power/x86/intel-speed-select: Increase wait
time after SST PP level switch (v7.3.6 tree)

This is a borderline YES. The patch changes one line in a userspace tool
(a 2 ms wait becomes 10 ms) to work around a hardware timing problem. It
cannot affect the kernel and applies cleanly to this tree. The benefit
is limited: it only shows up with the `-o` option, and no user report
backs it.

## Phase 1: Commit message

- **1.1 Subject:** Subsystem is `tools/power/x86/intel-speed-select`.
  The action verb is "Increase". The claimed intent: give the hardware
  enough time to update HWP CAPABILITIES after an SST-PP level switch.
- **1.2 Tags:**
  - Signed-off-by: Srinivas Pandruvada, the tool's author and
    maintainer.
  - Signed-off-by: Ilpo Järvinen, the pdx86 maintainer.
  - There is no Fixes:, Reported-by:, Tested-by:, Link: or Cc: stable
    tag.
- **1.3 Body:** After an SST-PP level switch, the hardware takes time to
  update the HWP CAPABILITIES register. The current 2 ms is too short on
  some platforms (not named), so the tool reads stale capabilities. The
  wait becomes 10 ms. The commit argues this is harmless because level
  switching is rare and not a fast path.
- **1.4 Hidden fix?** Yes. This is a hardware timing workaround: reads
  that happen too early return stale data.

Record: the commit fixes stale hardware capability reads by lengthening
a delay. It names no platform and has no reporter.

## Phase 2: Diff analysis

- **2.1 Inventory:** One file, `isst-config.c`, one line changed
  (+1/-1), in `set_tdp_level_for_cpu()`. It is a single-line surgical
  change.
- **2.2 Code flow:** The wait only runs when `force_online_offline &&
  id->cpu >= 0`, which means `perf-profile set-config-level -l N -o`.
  - After the wait, the tool calls `isst_adjust_uncore_freq()`. The TPMI
    version reads uncore frequencies through an ioctl and does not touch
    HWP CAPABILITIES.
  - It then reads the core mask.
  - If cgroup v2 isolation is not used, it onlines or offlines CPUs and
    calls `adjust_scaling_max_from_base_freq()`. That function reads
    `cpufreq/base_frequency`.
  - In `intel_pstate`, `show_base_frequency()`
    (`drivers/cpufreq/intel_pstate.c:832`) takes the CPPC guaranteed
    value or `HWP_GUARANTEED_PERF(MSR_HWP_CAPABILITIES)`. So a stale MSR
    gives a stale `base_frequency`.
- **2.3 Mechanism:** Category h, a hardware timing adjustment. The tool
  reads a hardware register before firmware has updated it after the
  level change.
- **2.4 Quality:** Obviously correct. The only cost is 8 ms more sleep
  in a rarely used configuration command. Kernel regression risk is
  zero.

Record: a delay workaround; regression risk is essentially nil.

## Phase 3: Git history

- **3.1 Blame:** The `usleep(2000)` line traces to 14f0cf6cfa53a (2023,
  code moved). `git log -S` shows it was first added in f981dc171c04c,
  "Set scaling_max_freq to base_frequency" (December 2020, about v5.12).
  The short wait has been in place since then.
- **3.2 Fixes: tag:** None, so there is nothing to follow.
- **3.3 Related changes:** Upstream it sits in a small batch:
  e31e445b6ca10 (macro name), cd0342cbad708 (BIT() UB), 346629565a356
  (clean target), 8f91d453a5410 (this patch) and 0e264bd2743cd (v1.27
  release). None of them is a prerequisite. The patch stands alone.
- **3.4 Author:** Srinivas Pandruvada maintains the tool and writes all
  its version-bump commits.
- **3.5 Dependencies:** None. The pre-image blob `2faff1aead526` is
  exactly the file in v7.3.6.

## Phase 4: Mailing list

- **4.1** `b4 dig -c 8f91d453a5410` found nothing; lore searches failed
  with "Server returned an error". A `lei` search of Srinivas's intel-
  speed-select mail since September 2026 found no standalone posting of
  this patch. It reached mainline through his GIT PULL "for-
  sst-v7.4.rc1" (28 Sep 2026, Message-ID 645699e90b0c…@intel.com). Ilpo
  replied "Pulled into review-ilpo-next. Thanks." on 2 Oct 2026.
- **4.2** There was no review discussion. It went in through the
  maintainer's own pull.
- **4.3** There is no bug report or Reported-by:.
- **4.4** The batch is independent cleanups and fixes plus a version
  bump.
- **4.5** I found no discussion of this patch on the stable list.

## Phase 5: Semantic analysis

- **5.1** Only `set_tdp_level_for_cpu()` changes.
- **5.2** Its callers are `set_tdp_level()`, which iterates over target
  CPUs or power domains. That handles the `perf-profile set-config-
  level` command.
- **5.3** The functions that depend on the wait are
  `adjust_scaling_max_from_base_freq()` (which reads `base_frequency`,
  derived from HWP CAPABILITIES) and CPU online through
  `set_cpu_online_offline()`.
- **5.4** The path is a root or privileged admin command
  (`check_privilege()`). It is not reachable by unprivileged users and
  has no security angle.
- **5.5** This is the only post-switch wait in the tool.

Note on the impact: `adjust_scaling_max_from_base_freq()` only acts if
`scaling_max_freq < base_freq || no_turbo()`. When turbo is off, it
raises the limit regardless of the value read. So the stale read mainly
matters with turbo on and a lowered `scaling_max_freq`. The fact that
`intel_pstate` reads HWP capabilities when a CPU comes online, right
after this wait, is plausible but I have not verified it.

## Phase 6: This tree

- **6.1** The tree is v7.3.6 (Makefile 7.3.6). `usleep(2000)` is at
  `tools/power/x86/intel-speed-select/isst-config.c:1548`, and the bug
  is present.
- **6.2** `git apply --check` passes, so the patch applies cleanly.
- **6.3** There are no intel-speed-select commits in v7.3..v7.3.6, and
  the upstream commit is not in this tree.

## Phase 7: Subsystem

- **7.1** This is a userspace tool for Intel Xeon SST, shipped by
  distros in their kernel-tools / linux-tools packages. It is peripheral
  and only matters on server platforms.
- **7.2** It gets moderate activity, with one release every few months.
- **Precedent:** Stable has taken fixes for this tool before. "Fix file
  descriptor leak in isolate_cpus()" went to 6.12.y and 6.18.y, and
  "Harden daemon pidfile open" went to 6.12.y, 6.18.y and 7.1.y.

## Phase 8: Impact and risk

- **8.1 Who is affected:** Users of SST-PP level switching with `-o` on
  Intel server platforms that update HWP CAPABILITIES slowly.
- **8.2 Trigger:** An admin-run configuration command. It happens every
  time on an affected platform.
- **8.3 Failure mode:** The tool reads stale frequency capabilities, so
  frequency limits can be wrong after a profile switch. That is a
  performance or configuration error, not a crash or corruption.
  Severity is low to medium.
- **8.4 Risk and benefit:** The benefit is modest. The risk is
  essentially zero: one constant in a userspace sleep, with no kernel
  code involved.

## Phase 9: Synthesis

**For backporting:**
- It is a hardware timing workaround by the vendor maintainer.
- It changes one line, has no dependencies and applies cleanly.
- The bug has been present since v5.12.
- Stable has taken fixes for this tool before.
- It cannot introduce a kernel regression.

**Against:**
- No user report, and the affected platforms are not named.
- The effect is narrow (the `-o` path only) and limited to performance
  or configuration.
- There was no public review, because it came in through a pull.

**Unresolved:** I could not identify which platforms need the 10 ms wait
or confirm how the stale CPU-online read shows up for users.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. It is trivially correct and the
   maintainer shipped it in v1.27.
2. Fixes a real bug: PASS. The vendor says some platforms read stale
   values.
3. Important issue: FAIL. It is a performance or configuration problem,
   not a crash or corruption, though it is offset by the hardware-
   workaround exception below.
4. Small and contained: PASS, one line.
5. No new features: PASS.
6. Applies to this tree: PASS (clean apply verified).

**Exception category:** A hardware timing workaround (a delay adjustment
for hardware behaviour).

**Decision:** The benefit is modest, but the risk is zero, the fix is a
vendor-provided hardware timing workaround, and stable already takes
fixes for this tool. On balance that favours backporting.

## Verification

- [Phase 1] Read the upstream commit 8f91d453a5410 with `git show`. Tags
  are only the two SoBs; there is no Reported-by:, Link: or Fixes:.
- [Phase 2] Read `set_tdp_level_for_cpu()` (lines 1544-1594). The wait
  runs only on the `force_online_offline` path; next come the uncore
  adjust, the core mask read, then cgroup v2 isolation or online/offline
  plus `adjust_scaling_max_from_base_freq()`.
- [Phase 2] `drivers/cpufreq/intel_pstate.c:832`:
  `show_base_frequency()` takes the CPPC guaranteed value or
  `MSR_HWP_CAPABILITIES`, which confirms where the stale value comes
  from.
- [Phase 2] `isst-core-tpmi.c:641`: `tpmi_adjust_uncore_freq()` uses the
  `ISST_IF_GET_PERF_LEVEL_INFO` ioctl and does not read HWP caps.
- [Phase 3] `git blame` gives 14f0cf6cfa53a. `git log -S"usleep(2000)"`
  gives f981dc171c04c (December 2020).
- [Phase 3] `git log master -- tools/power/x86/intel-speed-select/`
  shows the batch (e31e445b6ca10, cd0342cbad708, 346629565a356,
  8f91d453a5410, 0e264bd2743cd), with no prerequisites.
- [Phase 4] `b4 dig -c 8f91d453a5410 -a`: the lore server returned
  errors and nothing matched.
- [Phase 4] A `lei q` search for Srinivas's intel-speed-select mail
  since 2026-09-01 found the GIT PULL "for-sst-v7.4.rc1" listing this
  patch, and Ilpo's "Pulled into review-ilpo-next" reply. No standalone
  posting or review was found.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git merge-base --is-
  ancestor 8f91d453a5410 HEAD` says it is not in the tree.
- [Phase 6] `HEAD:isst-config.c` is blob 2faff1aead526, matching the
  patch's pre-image. `git apply --check` succeeds.
- [Phase 7] `git log v<ver>..stable-push/linux-<ver>.y` shows intel-
  speed-select fixes in 6.12.y, 6.18.y and 7.1.y (fd leak, pidfile
  hardening).
- UNVERIFIED: which platforms need more than 2 ms; how much stale HWP
  caps affect `intel_pstate` init when CPUs are onlined right after the
  wait.

**YES**

 tools/power/x86/intel-speed-select/isst-config.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/power/x86/intel-speed-select/isst-config.c b/tools/power/x86/intel-speed-select/isst-config.c
index 2faff1aead526..e1aa4c2853b3f 100644
--- a/tools/power/x86/intel-speed-select/isst-config.c
+++ b/tools/power/x86/intel-speed-select/isst-config.c
@@ -1545,7 +1545,7 @@ static void set_tdp_level_for_cpu(struct isst_id *id, void *arg1, void *arg2, vo
 		struct isst_pkg_ctdp_level_info ctdp_level;
 
 		/* Wait for updated base frequencies */
-		usleep(2000);
+		usleep(10000);
 
 		/* Adjusting uncore freq */
 		if (!is_dmr_plus_platform())
-- 
2.53.0

