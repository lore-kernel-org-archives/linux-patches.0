Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874491;
	b=1ORFcrDeMg2KCwuyj139eNJOKJc+y8w3+2sgahn++RtDp7tlFg73P40hqZwHRltGFVR1
	 uTHZH1ntZoEc7eD6lpMok9v0jGcURTUN4ksA1+FSsAfIe2K+jpE3i5pIghDrw9AwJfwU6
	 nsA60c3BwBT5WhH6ejeRRh941HD5EimJl2IIpJku5PqLSt029p7x9TaZAxCZHk56TsO17
	 mo8cvJiyHgFnyWhk8bUcte+edE/4EFq1Ngcpeoosiv5vLNcdxTnNOdlyqhAq3wnKUekyE
	 zIZW3DJm4xxDNXhilEzU+Jy0mUTfRHmZxkvVMO8ayvuydvVA/Y2HRUer0fVClWXsTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8zCwGlPMiAaTXUCwtt5DUDDFepFKmcXeT6CoqTN+uTU=;
	b=4cdcFJbw6Pg4cVVc9tvB59aPpVRpzHfoU5c6hYzhJgWlQ1HE3rjGgSbhrRlaz5f3efcu
	 d1B3gTpG/tBvAWZEKuou2MG8cw2LmC9k9J0FdhBpoLTenOcXajO+uRabuoA/nqpKmkz7W
	 qTnC2Ux122nBdPI4z1N7MPgAPUJYYHQXXSnU0kNNpuepQly1gx0BrxChIfuZOXvFj0opz
	 Zw1o2alwofOFSnwW8bnms5huo5wfAFGTG7BoTj1MlrycM0K6EfE6BSPA52TAcdcCuW2wm
	 7+iSee+IGaz0GM/eAseeS75cN3O8QoW2B9ddt7myjsmFV/wa3uNCbfZQkI48jRA30Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6LfUWai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E923606F643;
	Mon, 21 Dec 2026 17:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6LfUWai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249CB1F000DE;
	Mon, 21 Dec 2026 17:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874490;
	bh=8zCwGlPMiAaTXUCwtt5DUDDFepFKmcXeT6CoqTN+uTU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I6LfUWaiC5CZbgw/ZKg5jpfejoz7u/Sw/VX0cDVYoRfvEZeAymwnYH9pvvskmse1l
	 c8FtPAaDC5pUmiHlwIODqzusJWDU6QixyD+ET9cS6t392ieDwa2TMWdjuHIH4xlV8w
	 VE/t+RmpnRFgCC3o36VfB1DFFAFeX7IW0UudDRMsV+Lsj6vRTW3pQ+4nnxLKsk/305
	 7Lq46ebiWhQwbd/HibjEiwJgCo/ykYf02ygFP7hBDfDbHqoNPz15psToCHHDDWN+ve
	 Lh2ojVI3uZ4z8gdfptN0hVweWZGVFRp5RfUFpTHzTYtfJKQT647X3bX/HYJNAIsX+w
	 Ki00rwyosGSaQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ben Horgan <ben.horgan@arm.com>,
	Gavin Shan <gshan@redhat.com>,
	James Morse <james.morse@arm.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] arm_mpam: Move MPAMF_ECR write helpers to allow reuse
Date: Mon, 21 Dec 2026 12:00:12 -0500
Message-ID: <20261221171316.1184659-697-sashal@kernel.org>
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

From: Ben Horgan <ben.horgan@arm.com>

[ Upstream commit 63b3495c3d663eab2316e926583e2248679801b1 ]

In preparation for calling mpam_enable_msc_ecr() from the CPU hotplug
handlers move it higher in the file. Move mpam_disable_msc_ecr() too to
keep them together.

Signed-off-by: Ben Horgan <ben.horgan@arm.com>
Tested-by: Gavin Shan <gshan@redhat.com>
Reviewed-by: Gavin Shan <gshan@redhat.com>
Reviewed-by: James Morse <james.morse@arm.com>
Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: arm_mpam: Move MPAMF_ECR write helpers to allow reuse
(upstream 63b3495c3d663)

**Tree:** `git describe HEAD` = v7.3.6.

**Verdict: YES**, but only as a build prerequisite for the next patch in
the series, 9ced048825c79 ("arm_mpam: Restore the error interrupt enable
from mpam_cpu_online()"). The two must be queued together. On its own
this commit is pure code motion with nothing to fix.

### Phase 1: Commit message
- **1.1 Subject:** `arm_mpam:`, verb "Move", relocates the ECR helpers
  "to allow reuse".
- **1.2 Tags:** Author Ben Horgan (Arm). Tested-by and Reviewed-by Gavin
  Shan (Red Hat). Reviewed-by and SoB James Morse, the MPAM maintainer.
  No Fixes:, Reported-by or Cc: stable.
- **1.3 Body:** "In preparation for calling mpam_enable_msc_ecr() from
  the CPU hotplug handlers." It states openly that it is a preparation
  commit.
- **1.4 Hidden fix?** No. It is pure code motion, and the bug fix is in
  the follow-up patch.

### Phase 2: Diff
- **2.1** One file, `drivers/resctrl/mpam_devices.c`, +19/−19. The
  helpers `mpam_enable_msc_ecr()` and `mpam_disable_msc_ecr()` move from
  after `mpam_errcode_names[]` to just after `mpam_reprogram_msc()`,
  ahead of `mpam_cpu_online()`.
- **2.2/2.3** The function bodies are byte-identical, so runtime
  behaviour does not change. Bug category: none in this commit.
- **2.4** Obviously correct, with zero runtime risk.

### Phase 3: Git history
- **3.1/3.2** The helpers came from 49aa621c4dca ("arm_mpam: Register
  and enable IRQs"), which is in this tree.
- **3.3** This is patch 01/12 of "[PATCH v2 00/12] arm_mpam: minor fixes
  at v7.2". The cover letter says it is "still relevant at v7.3". Most
  of the series is already in 7.3.6: patches 03, 04, 05, 06, 07, 10 and
  11 (as 72b31a86cc71b, 2675fc0513ddf, 9b2c71d3e52a2, 57eade54bd7c3,
  c0102add30d41, 00b076a8835c8, 2016ab829baac). Patches 01 and 02 are
  missing.
- **3.5** The follow-up 9ced048825c79 (patch 02) carries `Fixes:
  49aa621c4dca` and is in this tree's range, but it is absent here. It
  adds a call to `mpam_enable_msc_ecr()` inside `mpam_cpu_online()` at
  line 1867. In this tree the helper is defined later, at line 2486,
  with no forward declaration (checked with git grep). The follow-up
  therefore applies textually on its own (`git apply --check` succeeds)
  but would not compile. This commit is exactly what makes it compile.

### Phase 4: Mailing list
- **4.1** `b4 dig` found the submission at
  https://patch.msgid.link/20260917145617.2202986-2-ben.horgan@arm.com
  (v2). The applied version is the latest.
- **4.2** Gavin Shan and James Morse gave R-b on 01 and 02. Shaopeng Tan
  (Fujitsu) gave R-b and Tested-by on the whole series, run on NVIDIA
  Grace.
- **4.3–4.5** The thread has no NAKs and no stable discussion. Neither
  commit is in `~/stable-queue` queue-7.3 or queue-7.4.

### Phase 5: Code semantics
- **5.1–5.3** The helpers write MPAMF_ECR (INTEN or 0), either via
  `mpam_touch_msc()` or directly from `mpam_disable()` and the IRQ path.
- **5.4** The follow-up's bug: when every CPU attached to an MSC goes
  offline (CPU hotplug or PSCI_CPU_OFF), the MSC can lose power and
  MPAMF_ECR.INTEN comes back UNKNOWN. When a CPU comes back online,
  `mpam_cpu_online()` reprograms the configuration but does not restore
  INTEN. MPAM error interrupts can then stay silently disabled, so the
  driver never detects hardware errors or tears itself down. Platforms
  that power down MSCs are affected, which includes Grace-class arm64
  servers.
- **5.5** Not applicable.

### Phase 6: This tree
- **6.1** The code being moved exists here (lines 2486/2496).
- **6.2** The patch applies cleanly at offset +40.
- **6.3** Neither 63b3495c3d663 nor 9ced048825c79 is present.

### Phase 7: Subsystem
- **7.1** arm64 MPAM resctrl driver: peripheral, platform-specific.
- **7.2** Very active; much of the same series already reached 7.3.y.

### Phase 8: Impact and risk
- **8.1** Affects arm64 systems with MPAM.
- **8.2** Triggered by CPU hotplug or suspend that powers down an MSC.
- **8.3** For the follow-up's bug: error interrupts are lost and
  hardware errors go undetected. Severity is MEDIUM.
- **8.4** This commit adds essentially no risk because it is code motion
  only. Its benefit is that the Fixes:-tagged follow-up can be
  backported at all.

### Phase 9: Synthesis
- **For:**
  - It is a required build prerequisite of 9ced048825c79, a
    Fixes:-tagged fix whose target is in this tree.
  - Zero runtime change.
  - Applies cleanly.
  - Reviewed by the maintainer.
  - The rest of the series is already in 7.3.6.
- **Against:** It has no value alone.
- **Stable rules:**

  | Rule | Result |
  |---|---|
  | 1. Correct | PASS |
  | 2. Fixes a real bug | PASS, via the dependent fix |
  | 3. Important issue | PASS, medium severity, via the dependent fix |
  | 4. Small | PASS |
  | 5. No new features | PASS |
  | 6. Applies | PASS |

- **Exception category:** none; this is a prerequisite (Stable-dep-of)
  for 9ced048825c79.

### Verification
- [Phase 1] Tags read from `git show 63b3495c3d663`.
- [Phase 2] Diff checked: helper bodies are identical, only their
  position changes.
- [Phase 3] `git merge-base --is-ancestor`: 49aa621c4dca is in the tree;
  63b3495c3d663 and 9ced048825c79 are absent.
- [Phase 3] `git log origin/master -- drivers/resctrl/mpam_devices.c`
  shows the candidate immediately followed by 9ced048825c79. Both are in
  v7.4-rc1.
- [Phase 3] `git grep` found no forward declaration of the helpers.
- [Phase 3] `git apply --check` on the follow-up alone succeeds; the
  definition order in the source shows it would fail to compile without
  this commit.
- [Phase 4] `b4 dig -c` / `-m`: read the v2 thread (cover letter plus
  replies to 01 and 02). R-b from Gavin Shan and James Morse; Tested-by
  from Shaopeng Tan on NVIDIA Grace; no NAKs.
- [Phase 4] grep of `~/stable-queue` queue-7.3/queue-7.4 for both SHAs:
  not queued.
- [Phase 6] `git apply --check` of the candidate on v7.3.6: clean,
  offset 40.
- [Phase 8] Failure scenario taken from 9ced048825c79's commit message
  and James Morse's review. Not reproduced on hardware (UNVERIFIED).

**YES**

 drivers/resctrl/mpam_devices.c | 38 +++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index aabbe2ad8f1af..31b97de0ebf21 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1857,6 +1857,25 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	mutex_unlock(&msc->cfg_lock);
 }
 
+static int mpam_enable_msc_ecr(void *_msc)
+{
+	struct mpam_msc *msc = _msc;
+
+	__mpam_write_reg(msc, MPAMF_ECR, MPAMF_ECR_INTEN);
+
+	return 0;
+}
+
+/* This can run in mpam_disable(), and the interrupt handler on the same CPU */
+static int mpam_disable_msc_ecr(void *_msc)
+{
+	struct mpam_msc *msc = _msc;
+
+	__mpam_write_reg(msc, MPAMF_ECR, 0);
+
+	return 0;
+}
+
 static void _enable_percpu_irq(void *_irq)
 {
 	int *irq = _irq;
@@ -2483,25 +2502,6 @@ static char *mpam_errcode_names[16] = {
 	[12 ... 15] = "Reserved"
 };
 
-static int mpam_enable_msc_ecr(void *_msc)
-{
-	struct mpam_msc *msc = _msc;
-
-	__mpam_write_reg(msc, MPAMF_ECR, MPAMF_ECR_INTEN);
-
-	return 0;
-}
-
-/* This can run in mpam_disable(), and the interrupt handler on the same CPU */
-static int mpam_disable_msc_ecr(void *_msc)
-{
-	struct mpam_msc *msc = _msc;
-
-	__mpam_write_reg(msc, MPAMF_ECR, 0);
-
-	return 0;
-}
-
 static irqreturn_t __mpam_irq_handler(int irq, struct mpam_msc *msc)
 {
 	u64 reg;
-- 
2.53.0

