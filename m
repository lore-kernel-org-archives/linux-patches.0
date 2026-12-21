Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873710;
	b=IuFpNzRO2c+/35X6SCRrJ59rMQ/k2rR3g/Gj9WfvwzAf3XTVJe+c3W+0H8PyQs3PdfSD
	 rE7diE5ltvtfEHRlPDaWkq6bO0LKcwDDQO5hV3dtGJ0Fdeiv8RLYNkbkiWabYeVqIJpLX
	 1l2D6er3GAfw8rAyEIoNDm3fzkztYt92aD0G+GnbDOrTHMWrXYxYyVo/FlW98ooY0GnwT
	 oI5uWXy671fhb4f6Yuz/HUv1IIBvVuYVi0TrAPefDKhc1LDKZZsELR4JR/43IFrsqOtzd
	 gpz2jrl2ru8z1c0m1BJurPp6T/6XLW4Po7eI4UNCOy6E8hN5xVG5h812xP/wQhYmAYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=TaALGYjsr9B7L1WudRo7QMV5mbXQd0kBwQsygSgh+ek=;
	b=lPhf/QBSKDIVtsPA6+NdDsb/2T5omxT54qsa7NPj/yPVWK6vG2zr9GZIR5DV2nQrf7JQ
	 EoFx3m6jPPu9aJ5ZnxSGJ+Ewprj3pyPtIdM4YjHiuMLD34X6v0VijTOJwCn9RRnIU4lLr
	 SiixyrmALHjqVCKl1EkinaMGwSYq2OwVmLlioAIYBnODSFQnkp11fmshzBiQ0ptIkdyKN
	 75DU2CjisONDg1uuDkbS8ErJ59bttm4ddp92/Dz0m+6fRd+JACBqA8MKqSCeP6HEby2uN
	 KExWR9LrvHdO5TM1LpueE5Yg63ykdGaEOgcXhdM1Mcd6GwJwcaomdF1XiLr1uBWWn9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OylU4Xir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2977C607EABC;
	Mon, 21 Dec 2026 17:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OylU4Xir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F5491F000DA;
	Mon, 21 Dec 2026 17:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873709;
	bh=TaALGYjsr9B7L1WudRo7QMV5mbXQd0kBwQsygSgh+ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OylU4XirJmkiz7FyFhDfyUsVSbHCb2UClIFstPjMZic+YZPqJ5VCAlxZTmG1WDOzh
	 /wIVAgLxGCtlkmHRkP3L7n+ep4uVcwyveNdKAL1U50udVQN/JlH/uoy16pj8JiH5Sk
	 bmULwPw84VxA7wCCLPIWif1gVvYCaP7NkFNWGP9HsAtjjRCQL2NpyOALK0t8cVgEsl
	 9yXS7OgKxeC/YXOhBFUHOwmNT21TD7O7ecf0ETfI/SvUzWioqE4HuFiUKAaGiMx+0u
	 YUZwTZK85ZjVFtxcYwC635FUuRCXyMFIV/mjXipt5Md4una0mg5xLLM6n3d9DUOCGj
	 t9RKDmvT6drNw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Julian Braha <julianbraha@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	andersson@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] tee: remove TZMEM_MODE_GENERIC
Date: Mon, 21 Dec 2026 11:53:13 -0500
Message-ID: <20261221171316.1184659-278-sashal@kernel.org>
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

From: Julian Braha <julianbraha@gmail.com>

[ Upstream commit 35abc3cd8ab65dd7d07d4fc48a0d7048ce47d055 ]

'select' does not work on config options in a 'choice', so currently it is
possible to enable QCOMTEE without QCOM_TZMEM_MODE_SHMBRIDGE, even though
this is needed at runtime.

There are no users of the generic allocator option,
QCOM_TZMEM_MODE_GENERIC, so let's remove it. Then, we can remove the
containing choice..endchoice, which allows the 'select' to work as
intended.

Suggested-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Link: https://patch.msgid.link/20260807175041.3299349-1-julianbraha@gmail.com
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `35abc3cd8ab6` to the checked-out **v7.3.6** tree. I reproduced
a configuration in which QCOMTEE builds successfully but its shared-
memory registration callback compiles to an immediate return of zero.
With the patch, the same configuration builds a callback that calls
`qcom_tzmem_shm_bridge_create()`. That distinction matters on firmware
that requires buffers to be registered before QTEE will use them.
[QCOMTEE maintainer’s explanation](https://lore.kernel.org/all/4da5a8eb-
3d22-4aa6-9fc2-31143aad384a@oss.qualcomm.com/)

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `tee`, action `remove`. The subject names
  the deleted configuration symbol. The intent is to make QCOMTEE’s
  existing SHM Bridge dependency effective.
- **1.2 Record:** `Suggested-by` Arnd Bergmann `<arnd@arndb.de>`.
  `Signed-off-by` Julian Braha `<julianbraha@gmail.com>`. `Reviewed-by`
  Arnd Bergmann `<arnd@arndb.de>`, Nathan Chancellor
  `<nathan@kernel.org>`, and Bartosz Golaszewski
  `<bartosz.golaszewski@oss.qualcomm.com>`. Final `Signed-off-by` Nathan
  Chancellor `<nathan@kernel.org>`. The commit has one `Link` trailer
  and no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer. [Link trailer](https://patch.msgid.link/20260807175041.329934
  9-1-julianbraha@gmail.com)
- **1.3 Record:** The author identifies a Kconfig `select` targeting a
  member of a `choice`. Kconfig can retain the generic default while
  enabling QCOMTEE. The message describes a runtime dependency and gives
  no affected release, crash trace, or hardware test result.
- **1.4 Record:** This is a functional fix behind a removal subject. It
  changes which implementation a valid QCOMTEE configuration compiles.
  Generic allocation remains available when SHM Bridge is disabled.

### Phase 2 · Diff

- **2.1 Record:** `drivers/firmware/qcom/Kconfig` changes by +5/−21 and
  `drivers/firmware/qcom/qcom_tzmem.c` by +2/−2. Total +7/−23 across two
  files. No function body changes.
- **2.2 Record:** The Kconfig hunk replaces the generic-default choice
  with a standalone SHM Bridge boolean depending on `QCOM_TZMEM`. The
  first C hunk compiles the generic stubs whenever that boolean is off.
  The second makes the existing bridge implementation the other branch.
- **2.3 Record:** This is a configuration correctness bug. The old
  choice can override the driver’s intended selection. The standalone
  boolean honors it for both built-in and modular QCOMTEE.
- **2.4 Record:** The patch is narrow and preserves the allocator’s
  existing runtime checks for unsupported firmware and listed platforms.
  Its material regression risk is on configurations that previously
  compiled generic mode and will now attempt bridge initialization at
  SCM probe. The SM7125 case is detailed in phase 8.

### Phase 3 · History

- **3.1 Record:** Blame dates the allocator choice to `84f5a7b67b61` and
  its bridge member to `f86c61498a57`, both first present in v6.11. The
  invalid selection began with `d6e290837e50` (“tee: add Qualcomm TEE
  driver”), first present in v6.18. All three are ancestors of this
  checkout.
- **3.2 Record:** There is no `Fixes` trailer. I independently traced
  the selecting line to `d6e290837e50` and verified the original driver
  commit.
- **3.3 Record:** Relevant local history includes `8aa1e3a6f0ff`, which
  exported bridge create/delete, `9941fe8a04f3`, which fixed probe
  retry, and `efa67bcf1a14`, which changed one-time initialization. The
  current source still contains the original choice and selector.
- **3.4 Record:** `MAINTAINERS` lists Julian Braha as a Kconfig
  reviewer, Nathan Chancellor as a Kconfig maintainer, and Bartosz
  Golaszewski as the Qualcomm TrustZone allocator maintainer. The path-
  limited author search found this candidate as Braha’s only matching
  commit in the searched Qualcomm firmware and TEE directories.
- **3.5 Record:** The candidate uses the driver, allocator, and bridge
  helpers already present locally. It applies and builds independently.
  The later Kconfig diagnostic discussed during review is a consumer of
  this cleanup, not a prerequisite. [Review discussion](https://lore.ker
  nel.org/all/20260831235305.GA2963642@ax162/)

### Phase 4 · Mailing lists

- **4.1 Record:** `b4 dig` matched v3 by patch ID. `b4 dig -a` returned
  v2 and v3, and v3 linked the differently titled v1. V1 removed the
  ineffective `select`. V2 removed the choice but lost the intended
  compile-time fallback. At Arnd’s request, v3 restored that fallback.
  Nathan’s remaining comment concerned readability of the negative
  preprocessor condition. I found no v4 or unresolved objection in the
  retrieved threads. [V1](https://lore.kernel.org/all/20260715092539.183
  84-1-julianbraha@gmail.com/) · [V2 review](https://lore.kernel.org/all
  /a2c4c420-d7df-4fad-a952-e77192e1822b@app.fastmail.com/) · [V3
  review](https://lists.trustedfirmware.org/archives/list/op-tee%40lists
  .trustedfirmware.org/thread/K2WCS752MNDS4PU3JA5EXH2J25H5TI27/)
- **4.2 Record:** `b4 dig -w` showed QCOMTEE maintainer Amirreza
  Zarrabi, TEE maintainer Jens Wiklander, Bartosz, Arnd, Nathan, and the
  OP-TEE and Linux kernel lists among the recipients. Arnd, Nathan, and
  Bartosz supplied the final reviews. [V3 thread](https://lore.kernel.or
  g/all/20260807175041.3299349-1-julianbraha@gmail.com/)
- **4.3 Record:** The author found the issue with the Kconfig analyzer
  `kconfirm`. Harshal Dev confirmed that TrustZone can refuse the
  unregistered memory. Amirreza identified the precise failing
  combination: firmware has SHM Bridge enabled while Linux has compiled
  it out. The thread establishes the failure mechanism but gives no
  affected-user count. [Harshal’s confirmation](https://lore.kernel.org/
  all/6600d003-709e-4186-98c4-a9ac263d7d6b@oss.qualcomm.com/) ·
  [Amirreza’s clarification](https://lore.kernel.org/all/4da5a8eb-3d22-
  4aa6-9fc2-31143aad384a@oss.qualcomm.com/)
- **4.4 Record:** V3 was a single patch. The Kbuild discussion concerned
  a subsequent diagnostic for selecting choice members. [Kbuild follow-
  up](https://lore.kernel.org/all/20260917234456.GA1570097@ax162/)
- **4.5 Record:** The retrieved threads contain no explicit stable-
  backport request or objection. Direct stable-archive searches returned
  HTTP 403/503, so separate stable-list discussion remains unverified.

### Phase 5 · Code semantics

- **5.1 Record:** The changed guards select implementations of
  `qcom_tzmem_init()`, `qcom_tzmem_init_area()`, and
  `qcom_tzmem_cleanup_area()`. They also enclose the exported bridge
  create/delete implementations. [Allocator source](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_tzmem.c:53)
- **5.2 Record:** SCM probe reaches allocator initialization through
  `qcom_tzmem_enable()` and `qcom_tzmem_do_init()`. Pool allocation or
  growth calls the area initializer. Pool destruction calls area
  cleanup. QCOMTEE’s shared-memory registration and unregistration
  callbacks use the exported bridge helpers. [SCM
  probe](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_scm.c:2862) ·
  [QCOMTEE callbacks](/home/sasha/linux-
  cve/drivers/tee/qcomtee/shm.c:102)
- **5.3 Record:** Bridge initialization checks the platform list and
  calls `qcom_scm_shm_bridge_enable()`. When the bridge is active,
  create/delete issue SCM operations. With bridge support compiled out,
  the public header supplies a create stub returning zero and an empty
  delete stub. [Allocator implementation](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_tzmem.c:90) · [Header
  stubs](/home/sasha/linux-
  cve/include/linux/firmware/qcom/qcom_tzmem.h:65)
- **5.4 Record:** A userspace QTEE object invocation reaches
  `qcomtee_object_do_invoke_internal()`, which allocates message buffers
  from the TEE pool. The pool calls `qcomtee_shm_register()` before the
  invocation passes buffer addresses to SCM. The defect therefore
  affects ordinary service calls from a process with access to the
  device. [Invocation](/home/sasha/linux-
  cve/drivers/tee/qcomtee/core.c:743) · [Buffer
  registration](/home/sasha/linux-cve/drivers/tee/qcomtee/shm.c:102)
- **5.5 Record:** A repository-wide symbol search found QCOMTEE as the
  only selector of this bridge symbol. The generic symbol occurs only in
  the choice and allocator guard. The arm64 defconfig explicitly sets
  `QCOMTEE=m` and SHM Bridge `y`, so it already avoids the mismatch.
  [arm64 defconfig](/home/sasha/linux-
  cve/arch/arm64/configs/defconfig:275)

### Phase 6 · Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Both the ineffective selector and the generic-default
  choice are present. [Selector](/home/sasha/linux-
  cve/drivers/tee/qcomtee/Kconfig:8) · [Choice](/home/sasha/linux-
  cve/drivers/firmware/qcom/Kconfig:37)
- **6.2 Record:** `git apply --check` passed against this checkout. The
  exact diff also applied to an isolated copy of the target files
  without adjustment. Local allocator changes do not conflict with
  either C hunk.
- **6.3 Record:** There is no equivalent local fix. Six paired arm64
  `olddefconfig` runs produced the following results.

| Configuration input | SHM Bridge on v7.3.6 | SHM Bridge after patch |
|---|---:|---:|
| QCOMTEE built in, allocator mode unspecified | `n` | `y` |
| QCOMTEE built in, existing generic selection | `n` | `y` |
| QCOMTEE modular, existing generic selection | `n` | `y` |
| QCOMTEE, SCM, and TZMEM all modular | `n` | `y` |
| QCOMTEE disabled, generic selected | `n` | `n` |
| QCOMTEE disabled, bridge explicitly selected | `y` | `y` |

### Phase 7 · Subsystem context

- **7.1 Record:** **IMPORTANT**, platform-specific. The affected paths
  implement Qualcomm trusted-firmware communication and shared memory
  for QTEE clients.
- **7.2 Record:** The last 20 local subsystem commits show active
  maintenance, including SCM probe handling, TZMEM initialization, PAS
  services, and QCOMTEE fixes. File history distinguishes those changes
  from this configuration defect.

### Phase 8 · Impact and risk

- **8.1 Record:** The affected population is users of a kernel
  configured with QCOMTEE and generic TZMEM on a platform whose secure
  firmware requires bridge registration.
- **8.2 Record:** The configuration mismatch is deterministic. An
  ordinary QTEE request can encounter it once such a kernel is deployed.
  Access depends on device permissions. Field prevalence and
  unrestricted unprivileged access are unverified.
- **8.3 Record:** **High functional severity for affected users.** QTEE
  services that need registered message buffers can fail even though
  Linux reports registration success. The evidence establishes loss of
  driver functionality. It supplies no observed security breach,
  corruption, or kernel panic from this defect.
- **8.4 Record:** The benefit is restoring a required driver operation.
  The implementation risk is generally low, with one concrete platform
  caveat. Upstream `e2467151dcab0` documents boot-time RCU stalls with
  SHM Bridge on SM7125. This checkout supports SM7125 and lacks that
  platform exclusion. A custom kernel switching from generic mode could
  newly encounter that issue. The one-line SM7125 workaround also
  applies cleanly alongside the candidate and merits consideration for
  those deployments. [SM7125 fix](https://git.kernel.org/linus/e2467151d
  cab02a7b134eac32b74fb8267bc2a24)

### Phase 9 · Synthesis

- **9.1 Record:** The case for backporting rests on a reproduced invalid
  configuration, compiled-object proof of skipped registration,
  maintainer confirmation of the firmware consequence, and a clean two-
  file fix. The main counterweight is SM7125 exposure when changing
  allocator mode. The stock arm64 defconfig already enables the bridge.
  Hardware execution, affected-user count, and separate stable-list
  discussion remain unverified.
- **9.2 Record:** The stable criteria apply as follows.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Six before/after Kconfig pairs,
targeted arm64 builds, and object-code inspection |
| Fixes a real user-affecting bug | PASS | The old callback returns
success without registering memory that firmware requires |
| Important issue | PASS | Affected configurations lose QTEE service
functionality |
| Small and contained | PASS | +7/−23 across two files, with two C guard
edits |
| No new feature or API | PASS | Uses existing allocator implementations
and driver interfaces |
| Applies to this tree | PASS | Exact patch passes the apply check and
builds against v7.3.6 |

- **9.3 Record:** No exception is needed. This is a runtime dependency
  fix. The affected configuration can compile successfully before the
  change.
- **9.4 Record:** The verified loss of QTEE functionality warrants
  backporting the candidate to this checkout.

### Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history and read the full Git message and trailers for
  `35abc3cd8ab65dd7d07d4fc48a0d7048ce47d055`.
- **Phase 2.** Checked `git show --numstat --patch`, `git diff --check`,
  the local Kconfig choice evaluator, both allocator branches, and the
  public header. The counts, selection logic, and stub behavior match
  the analysis.
- **Phase 3.** Ran line-limited blame on both changed files and the
  QCOMTEE selector. Checked the introduction commits against release
  tags and `HEAD` with `git merge-base --is-ancestor`. Reviewed path-
  limited file, author, and related-commit histories and the relevant
  `MAINTAINERS` entries.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all four
  messages in each of the v1 and v2 threads and all six in v3. The
  revision search had intermittent HTTP 503 responses. Direct web access
  to lore also failed, but the retrieved mailboxes and OP-TEE archive
  supplied the original discussion. The separate stable-list search
  remained inconclusive.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  source inspection to trace SCM probe, pool allocation and cleanup, TEE
  ioctl dispatch, QTEE message allocation, bridge registration, and the
  firmware call. Searched tracked sources and defconfigs for both mode
  symbols.
- **Phase 6.** Verified the release using `git describe HEAD` and the
  Makefile. Compared the target blobs, checked and applied the exact
  patch in isolation, and ran all twelve `olddefconfig` evaluations.
  Built the arm64 allocator and QCOMTEE objects before and after the
  fix, plus the patched generic allocator.
- **Phase 7.** Read the subsystem documentation, maintainer entries, and
  20 most recent local commits under Qualcomm firmware and QCOMTEE.
- **Phase 8.** `llvm-objdump` showed the original
  `qcomtee_shm_register()` returning zero immediately and the patched
  callback calling `qcom_tzmem_shm_bridge_create()`. `llvm-nm` confirmed
  the patched allocator exports the corresponding helpers. Checked the
  SM7125 commit, local device trees and exclusion list, and verified
  that its quirk applies alongside the candidate.
- **Phase 9.** Compared the findings with the checkout’s stable rules
  and verified upstream ancestry. Testing covered configuration and
  targeted compilation. No physical Qualcomm hardware test or full-
  kernel boot was performed. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

**YES**

 drivers/firmware/qcom/Kconfig      | 26 +++++---------------------
 drivers/firmware/qcom/qcom_tzmem.c |  4 ++--
 2 files changed, 7 insertions(+), 23 deletions(-)

diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
index c7f8413ab996c..95b968d88dc39 100644
--- a/drivers/firmware/qcom/Kconfig
+++ b/drivers/firmware/qcom/Kconfig
@@ -34,33 +34,17 @@ config QCOM_TZMEM
 	tristate
 	select GENERIC_ALLOCATOR
 
-choice
-	prompt "TrustZone interface memory allocator mode"
-	depends on QCOM_TZMEM
-	default QCOM_TZMEM_MODE_GENERIC
-	help
-	  Selects the mode of the memory allocator providing memory buffers of
-	  suitable format for sharing with the TrustZone. If in doubt, select
-	  'Generic'.
-
-config QCOM_TZMEM_MODE_GENERIC
-	bool "Generic"
-	help
-	  Use the generic allocator mode. The memory is page-aligned, non-cachable
-	  and physically contiguous.
-
 config QCOM_TZMEM_MODE_SHMBRIDGE
-	bool "SHM Bridge"
+	bool "TrustZone interface memory allocator: SHM Bridge"
+	depends on QCOM_TZMEM
 	help
-	  Use Qualcomm Shared Memory Bridge. The memory has the same alignment as
-	  in the 'Generic' allocator but is also explicitly marked as an SHM Bridge
-	  buffer.
+	  Use Qualcomm Shared Memory Bridge as memory allocator. The memory has the
+	  same alignment as in the 'Generic' allocator, which is used when this option
+	  is disabled, but is also explicitly marked as an SHM Bridge buffer.
 
 	  With this selected, all buffers passed to the TrustZone must be allocated
 	  using the TZMem allocator or else the TrustZone will refuse to use them.
 
-endchoice
-
 config QCOM_QSEECOM
 	bool "Qualcomm QSEECOM interface driver"
 	depends on QCOM_SCM=y
diff --git a/drivers/firmware/qcom/qcom_tzmem.c b/drivers/firmware/qcom/qcom_tzmem.c
index 9fca7d3029433..4ba798fe01af1 100644
--- a/drivers/firmware/qcom/qcom_tzmem.c
+++ b/drivers/firmware/qcom/qcom_tzmem.c
@@ -50,7 +50,7 @@ static struct device *qcom_tzmem_dev;
 static RADIX_TREE(qcom_tzmem_chunks, GFP_ATOMIC);
 static DEFINE_SPINLOCK(qcom_tzmem_chunks_lock);
 
-#if IS_ENABLED(CONFIG_QCOM_TZMEM_MODE_GENERIC)
+#ifndef CONFIG_QCOM_TZMEM_MODE_SHMBRIDGE
 
 static int qcom_tzmem_init(void)
 {
@@ -67,7 +67,7 @@ static void qcom_tzmem_cleanup_area(struct qcom_tzmem_area *area)
 
 }
 
-#elif IS_ENABLED(CONFIG_QCOM_TZMEM_MODE_SHMBRIDGE)
+#else
 
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <linux/of.h>
-- 
2.53.0

