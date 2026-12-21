Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873766;
	b=AAqftRJzX3h+an/u2NPLoc6XKMoW+eCn2mGi+OnOujZY7QXvgkUwOn6bDbC3CQ9Ajdqw
	 H3IAjoy9W3JNvFkFLmnGHdftJca2JZxiL+uDNgLnFhUTVruCqA7caeB6E5BwE5vwJtykh
	 0mZ7nIUGfuTqEbbrKaVFfFdbP/wLwui48xfbKCALl32/uiVnzwmcxPOP6wTyAEk8sAMXc
	 4KIjqeR5oKizAp0V6eQkV9oc74lLSnBx3V1jPqI8NmCV6xme9Eubpm5p15z70gyMD/nYf
	 kDVTmbPr1pr3tmk0vXIrBkvhw32bCzMttkCa0xceB6pFJmR+mSsh90V1w2JFATZkxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/YP4GyYomsyUUU4F8ZDl5RUbk/BkpnkVaUgLJfd4FKY=;
	b=E3u/LIrowuC5SI+wAA+juGD79Q07eJrLdpDeCel1B4eJRlOKkroljbGQ+kyTXUmCrHEW
	 /YwGcO8YJjSFE8GbJ8Y4qKn0zAFKgKiMJgA7YQgTNAn09+FhZrGgpVlrtKnTxcbUEaU57
	 8xTgALR2ujr47G+G7eP3nD8wzb+Emoo4qbug4f0n4E/nZl6nLkYaJ56IwdsoWOML6i8NN
	 bBgyTt/SOctXLgWF0XwynbwKLpJuT41eEKyIkp0krPNIG2LhyP5l6up+GtGiK9wV08NYM
	 VpDVLtOqI9wf4GeWR2Hw1w7QTuBY681rFE+ld9ZNCSXqi4BIHAu6vj1JbfGY/N4Q8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U3GhiSE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2CD606F9FC;
	Mon, 21 Dec 2026 17:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3GhiSE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108DD1F000DD;
	Mon, 21 Dec 2026 17:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873766;
	bh=/YP4GyYomsyUUU4F8ZDl5RUbk/BkpnkVaUgLJfd4FKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U3GhiSE/q/ylev1M8IReiAsYW/QEKKtkiYLefuqMzpPEfdvfr4ZPNes2NQggcSZjT
	 ghL6J9pDBmiOudE/eiIA8ZShufZQGQMAVU4Ld+GEdptApAKBZfG4WqqE8s2QS44C25
	 WQV+uDYonhKvgHeXo0mkVrLYcb17ksepFZU3cywcJ/Ku/g3499dLFrpHG/CS3O6bxI
	 D3RdTZEF+uoZdA0nIIKggrduzEK4wqdhjbMM09Z8o7KlkG/DlMlVuiAlNMwzMlF+ak
	 Fwxy9x0MxuBoP8vU36dy8Issbykq86tTg2f9Srqjfvic4qsXVi9otrTT0Uqw9tc6gG
	 kgq7uWx58em4w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Yijie Yang <yijie.yang@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	mathieu.poirier@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] remoteproc: qcom_q6v5_pas: add per-PD proxy performance states for Hawi CDSP
Date: Mon, 21 Dec 2026 11:53:46 -0500
Message-ID: <20261221171316.1184659-311-sashal@kernel.org>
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

From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

[ Upstream commit 2eb7702db31d4b468bbb9380dddf1dd3443cac6b ]

The proxy power domain enable path requests INT_MAX performance
state for every proxy PD. On Hawi, the NSP proxy power domain's
RPMH power domain has no OPP at INT_MAX, while CX and MXC accept
INT_MAX, mapping to their maximum supported level.

Introduce a proxy_pd_performance_states array in qcom_pas_data
to allow per-PD RPMH levels to be declared explicitly. Platforms
that omit this field retain the existing INT_MAX behaviour.

Add Hawi CDSP remoteproc support with the following proxy PD
performance states:

  CX:  RPMH_REGULATOR_LEVEL_TURBO
  MXC: RPMH_REGULATOR_LEVEL_TURBO
  NSP: RPMH_REGULATOR_LEVEL_NOM

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Link: https://lore.kernel.org/r/20260914084312.3812408-3-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `2eb7702db31d` to the checked-out **Linux v7.3.6** tree. This
tree already advertises Hawi CDSP support through an SM8550 device-tree
fallback. That fallback votes for the maximum performance state on the
NSP power domain. During bring-up, the author found that updated Hawi
firmware no longer supported the turbo NSP level. The patch corrects the
vote for device trees that `v7.3.6` already accepts, and the driver
patch applies cleanly. [Local binding](/home/sasha/linux-cve/Documentati
on/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml:43) · [Author’s
firmware
report](https://lore.kernel.org/r/20260907110432.tgsesr4b5ylki7gq@hu-
mojha-hyd.qualcomm.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `remoteproc: qcom_q6v5_pas`, action `add`.
  The stated intent is to give Hawi CDSP individual proxy power-domain
  votes during firmware startup.
- **1.2 Record:** The complete trailers are `Reviewed-by: Abel Vesa
  <abel.vesa@oss.qualcomm.com>`, `Tested-by: Yijie Yang
  <yijie.yang@oss.qualcomm.com>`, `Signed-off-by: Mukesh Ojha
  <mukesh.ojha@oss.qualcomm.com>`, `Link:` to the submission below, and
  `Signed-off-by: Bjorn Andersson <andersson@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Acked-by`, or `Cc` trailers. [Original submis
  sion](https://lore.kernel.org/r/20260914084312.3812408-3-
  mukesh.ojha@oss.qualcomm.com)
- **1.3 Record:** The message says CX and MXC accept the maximum vote,
  while Hawi NSP requires a lower level. It specifies `TURBO`, `TURBO`,
  and `NOM`, respectively. It supplies no kernel version, crash trace,
  or exact error code.
- **1.4 Record:** The `add` subject understates the fix. The existing
  binding explicitly promises SM8550 compatibility, and the maintainer
  identified that promise as broken during review. [Maintainer’s
  review](https://lore.kernel.org/r/apWhseqV8vdufajf@baldur)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/remoteproc/qcom_q6v5_pas.c`,
  changes by **+48/−1**. The two modified functions are
  `qcom_pas_pds_enable()` and `qcom_pas_probe()`.
- **2.2 Record:** The eight hunks add the RPMh level header, add a state
  pointer and count to the platform descriptor, add the pointer to
  runtime data, select the vote in the enable loop, copy the pointer at
  probe, reject a count mismatch through the existing detach path,
  define the Hawi descriptor, and register its OF match.
- **2.3 Record:** This is a hardware-specific power-vote correction. A
  field-by-field comparison with the local SM8550 CDSP descriptor found
  that the Hawi descriptor differs only in its state array and count.
  Firmware names, PAS IDs, domain names and order, and boot settings all
  match. [Local SM8550 descriptor](/home/sasha/linux-
  cve/drivers/remoteproc/qcom_q6v5_pas.c:1586)
- **2.4 Record:** The three entries match the three attached domains in
  order. Probe checks the count before registering the remote processor.
  Other descriptors take the existing `INT_MAX` path. The patch retains
  the existing handling of the performance setter’s return value and the
  runtime-PM unwind. Regression risk is low. [Upstream diff](https://git
  .kernel.org/linus/2eb7702db31d4b468bbb9380dddf1dd3443cac6b)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the `INT_MAX` vote to `17ee2fb4e856`,
  first present in v5.6. The Hawi-specific exposure began with
  `a9697e35887e`, first present in v7.2, which documented the SM8550
  fallback. Both are ancestors of local `HEAD`. The date of the firmware
  change is unverified.
- **3.2 Record:** There is no `Fixes:` target. Inspection of
  `a9697e35887e` independently confirmed the original compatibility
  assumption. [Original Hawi binding
  commit](https://git.kernel.org/linus/a9697e35887e)
- **3.3 Record:** Recent local driver history includes Nord and Eliza
  support, a handover IRQ correction, and `qcom_pas_stop()` error
  handling. The candidate is patch 2 of a two-patch series. Its
  companion, `bdcb3b5116c3`, corrects the binding.
- **3.4 Record:** Mukesh Ojha is a recurring PAS contributor. Local
  history includes his PAS context placement, memory mapping, and DTB
  metadata fixes. `MAINTAINERS` lists Bjorn Andersson and Mathieu
  Poirier for remoteproc. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:23081)
- **3.5 Record:** The local tree provides both RPMh level constants, the
  attachment helper, and the probe unwind label. The driver change works
  independently for an existing Hawi-first, SM8550-second device tree.
  The companion schema change also describes how Maili should select
  Hawi data.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v5 patch 2/2 by exact patch ID. `b4
  dig -a` surfaced v2, v4, and v5. The cover letter links v1 and v3 as
  well. Review added count validation, dropped a separate error-
  propagation change, and replaced a warning with `dev_err`. Bjorn
  acknowledged applying v5 upstream. I found no outstanding objection or
  stable nomination in that thread. [Series
  history](https://lists.openwall.net/linux-kernel/2026/09/14/935)
- **4.2 Record:** `b4 dig -w` confirmed both remoteproc maintainers, DT
  reviewers, and the remoteproc, ARM MSM, devicetree, and kernel lists
  received the patch. Abel Vesa reviewed the driver change. Yijie Yang
  supplied the test tag.
- **4.3 Record:** Ojha reported the firmware change and warned that
  running an older OS with newer firmware or DT could result in a crash.
  Yang independently confirmed the same issue and fix on Maili. The
  reports establish a hardware compatibility problem. The precise crash
  outcome and affected-device count remain unverified. [Author’s crash d
  iscussion](https://lore.kernel.org/r/20260831191621.ogqnsmvzv3o5mlbq@h
  u-mojha-hyd.qualcomm.com) · [Tester’s report](https://lore.kernel.org/
  r/ff7a5250-d026-45ba-866b-f92302e3c87d@oss.qualcomm.com)
- **4.4 Record:** Patch 1/2 makes Hawi standalone in the schema and
  changes Maili’s fallback to Hawi. An old **Hawi → SM8550** device tree
  benefits from the driver patch alone because its first compatible now
  matches. An old **Maili → SM8550** device tree still selects SM8550.
  Maili needs a device tree that names Hawi as its fallback. [Companion
  binding patch](https://lore.kernel.org/r/20260914084312.3812408-2-
  mukesh.ojha@oss.qualcomm.com)
- **4.5 Record:** Direct lore stable-list searches returned HTTP 403.
  The stable-list mirror returned no matches for `"Hawi CDSP"`. No
  stable-specific endorsement or objection was verified.

### Phase 5 — Code semantics

- **5.1 Record:** `qcom_pas_probe()` selects the descriptor and
  validates the counts. `qcom_pas_pds_enable()` consumes the per-domain
  values.
- **5.2 Record:** The platform driver registers `qcom_pas_probe()` as
  its probe callback. The sole caller of `qcom_pas_pds_enable()` is
  `qcom_pas_start()`, registered as `.start` in both PAS operations
  tables. [Driver registration](/home/sasha/linux-
  cve/drivers/remoteproc/qcom_q6v5_pas.c:1915) · [Start
  path](/home/sasha/linux-cve/drivers/remoteproc/qcom_q6v5_pas.c:280)
- **5.3 Record:** Probe obtains OF match data, attaches domains by name
  in descriptor order, and calls `rproc_add()`. The enable helper sets
  each performance state before `pm_runtime_get_sync()`. The local RPMh
  provider caps above-range requests at its highest corner. Static code
  therefore does **not** establish a particular `-EINVAL` or other errno
  for Hawi. [Domain attachment](/home/sasha/linux-
  cve/drivers/remoteproc/qcom_q6v5_pas.c:657) · [RPMh
  provider](/home/sasha/linux-cve/drivers/pmdomain/qcom/rpmhpd.c:1042)
- **5.4 Record:** Automatic boot and the writable remoteproc `state`
  attribute reach `rproc_boot()` → `rproc_fw_boot()` → `rproc_start()` →
  `qcom_pas_start()` → domain voting. The fallback descriptor enables
  automatic boot. The sysfs attribute defaults to `0644`; triggering the
  boot-time path requires no userspace write. [Remoteproc
  core](/home/sasha/linux-cve/drivers/remoteproc/remoteproc_core.c:1672)
  · [Sysfs start path](/home/sasha/linux-
  cve/drivers/remoteproc/remoteproc_sysfs.c:196)
- **5.5 Record:** The Q6V5 ADSP, Q6V5 MSS, and WCNSS drivers also use
  `INT_MAX` votes. The reports concern Hawi/Maili CDSP and provide no
  basis for changing those sibling drivers.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The local binding names Hawi first and SM8550 second.
  The driver matches SM8550 and votes `INT_MAX` for CX, MXC, and NSP.
  The local RPMh provider defines all three Hawi domains. No checked-in
  Qualcomm arm64 DTS names Hawi CDSP, so reachability depends on the
  device tree supplied to the kernel. [Existing vote](/home/sasha/linux-
  cve/drivers/remoteproc/qcom_q6v5_pas.c:170) · [Hawi power
  domains](/home/sasha/linux-cve/drivers/pmdomain/qcom/rpmhpd.c:685)
- **6.2 Record:** `git apply --check --verbose` passed for the exact
  driver patch, with only two-line offsets. The companion YAML patch
  failed its first context hunk because the local enum contains an
  additional `qcom,sdx75-mpss-pas` entry. A companion backport needs a
  context adjustment.
- **6.3 Record:** Inspection of the local match table, enable loop, and
  path-limited history found no equivalent correction. OF matching gives
  an earlier compatible string a higher score, confirming that an
  existing Hawi-first DT selects the new descriptor after backport. [OF
  match scoring](/home/sasha/linux-cve/drivers/of/base.c:355)

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, Qualcomm CDSP startup in the
  remoteproc PAS driver. `CONFIG_QCOM_Q6V5_PAS` depends on OF and
  `ARCH_QCOM`; the local arm64 defconfig builds it as a module.
  [Kconfig](/home/sasha/linux-cve/drivers/remoteproc/Kconfig:228) ·
  [arm64 defconfig](/home/sasha/linux-
  cve/arch/arm64/configs/defconfig:1629)
- **7.2 Record:** The local subsystem is active. Its last 20 commits
  include core recovery work and fixes across the Qualcomm, i.MX, and
  Xilinx drivers.

### Phase 8 — Impact and risk

- **8.1 Record:** The direct beneficiaries are Hawi CDSP systems
  supplying the Hawi compatible and running affected firmware. Maili
  coverage depends on its DT fallback as described in step 4.4.
- **8.2 Record:** The trigger is CDSP startup with the affected firmware
  and the old maximum NSP vote. The path runs during normal automatic
  boot. Device prevalence and failure frequency were not reported.
- **8.3 Record:** **HIGH for the affected device.** An incompatible vote
  is issued during firmware startup, and the author identified a
  possible crash. A host kernel panic, data loss, and a security impact
  are unverified and carry no weight in this verdict.
- **8.4 Record:** Benefit is high for the affected systems and
  regression risk is low. The strongest evidence is the descriptor
  comparison: every pre-existing SM8550 field is reproduced, and only
  the newly matched Hawi descriptor supplies different votes.

### Phase 9 — Stable rules and synthesis

- **9.1 Record:** In favor are the existing compatibility promise, the
  firmware bring-up finding, independent tester confirmation, and a
  clean driver-patch application. The limitations are platform-specific
  reach, absence of an in-tree board DTS, and the need for a corrected
  fallback to cover Maili. No local hardware run or local build was
  performed.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Domain order and array length
  agree. Independent `Tested-by` and Maili confirmation. |
  | Fixes a real user-affecting bug | PASS | The advertised fallback
  requests a level the affected firmware cannot use. |
  | Important issue | PASS | The incompatibility affects CDSP startup,
  with a possible crash reported by the author. |
  | Small and contained | PASS | One driver, +48/−1, 97 hunk-body lines
  including context. |
  | No new feature or public API | PASS | Corrects an existing supported
  hardware combination through private driver data. |
  | Applies to this checkout | PASS | Exact driver diff passed `git
  apply --check` on `v7.3.6`. |

- **9.3 Record:** The applicable stable exception is a **hardware-
  specific workaround**. The local stable rules explicitly include
  hardware quirks. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)
- **9.4 Record:** The driver commit is independently worthwhile on this
  checkout because it corrects existing Hawi DTs without requiring a DT
  update.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Verified repository root, Makefile version, `git describe`, commit
message, author, and trailers. The initial sandbox launch failed because
`/tmp` had exhausted its inodes. The read-only checks succeeded on
retry. |
| 2 | Inspected `git show`, `--numstat`, all eight hunks, and a field-
by-field comparison of the local SM8550 and proposed Hawi descriptors.
Confirmed +48/−1 and the six added initializer lines as the only
descriptor difference. |
| 3 | Ran narrow `git blame`, path-limited file and author histories,
commit inspection, and release/`HEAD` ancestry checks. These identified
the original vote, the Hawi fallback, the author’s prior work, and the
two-patch series. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Read the v5 thread and earlier
revision threads through lore mboxes and archive mirrors. Direct web
fetches and some lore query URLs failed; the mboxes supplied the review
evidence. The stable mirror search returned no match. |
| 5 | Traced platform registration, OF scoring, probe, domain
attachment, both PAS operations tables, remoteproc core, sysfs
permissions, and RPMh vote handling. Searched sibling drivers for the
same vote. |
| 6 | Checked the local binding, driver, power-domain provider, and
Qualcomm DTS directory. Ran separate dry-run applications for the driver
and companion schema. The driver passed; the schema needs the context
adjustment recorded above. |
| 7 | Read `MAINTAINERS`, Kconfig, Kbuild, arm64 defconfig, and the
latest 20 path-limited remoteproc commits. |
| 8 | Cross-checked the trigger against automatic boot, the firmware
report, and the tester’s reply. Exact hardware failure rate, crash
outcome, and installed population remain unverified. |
| 9 | Compared the verified findings with the checkout’s stable rules.
Local compilation and hardware testing remain unverified; the testing
evidence comes from the upstream review. |

**YES**

 drivers/remoteproc/qcom_q6v5_pas.c | 49 +++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index a005546c265d0..879c465c4a7a5 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -28,6 +28,7 @@
 #include <linux/soc/qcom/mdt_loader.h>
 #include <linux/soc/qcom/smem.h>
 #include <linux/soc/qcom/smem_state.h>
+#include <dt-bindings/power/qcom,rpmhpd.h>
 
 #include "qcom_common.h"
 #include "qcom_pil_info.h"
@@ -51,6 +52,8 @@ struct qcom_pas_data {
 	bool decrypt_shutdown;
 
 	char **proxy_pd_names;
+	const unsigned int *proxy_pd_performance_states;
+	unsigned int num_proxy_pd_performance_states;
 
 	const char *load_state;
 	const char *ssr_name;
@@ -79,6 +82,7 @@ struct qcom_pas {
 	struct regulator *px_supply;
 
 	struct device *proxy_pds[3];
+	const unsigned int *proxy_pd_performance_states;
 
 	int proxy_pd_count;
 
@@ -167,7 +171,12 @@ static int qcom_pas_pds_enable(struct qcom_pas *pas, struct device **pds,
 	int i;
 
 	for (i = 0; i < pd_count; i++) {
-		dev_pm_genpd_set_performance_state(pds[i], INT_MAX);
+		unsigned int state = INT_MAX;
+
+		if (pas->proxy_pd_performance_states)
+			state = pas->proxy_pd_performance_states[i];
+
+		dev_pm_genpd_set_performance_state(pds[i], state);
 		ret = pm_runtime_get_sync(pds[i]);
 		if (ret < 0) {
 			pm_runtime_put_noidle(pds[i]);
@@ -873,6 +882,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	pas->info_name = desc->sysmon_name;
 	pas->smem_host_id = desc->smem_host_id;
 	pas->decrypt_shutdown = desc->decrypt_shutdown;
+	pas->proxy_pd_performance_states = desc->proxy_pd_performance_states;
 	pas->region_assign_idx = desc->region_assign_idx;
 	pas->region_assign_count = min_t(int, MAX_ASSIGN_COUNT, desc->region_assign_count);
 	pas->region_assign_vmid = desc->region_assign_vmid;
@@ -908,6 +918,15 @@ static int qcom_pas_probe(struct platform_device *pdev)
 		goto unassign_mem;
 	pas->proxy_pd_count = ret;
 
+	if (desc->proxy_pd_performance_states &&
+	    desc->num_proxy_pd_performance_states != pas->proxy_pd_count) {
+		dev_err(&pdev->dev,
+			"proxy_pd_performance_states count %u != pd count %d\n",
+			desc->num_proxy_pd_performance_states, pas->proxy_pd_count);
+		ret = -EINVAL;
+		goto detach_proxy_pds;
+	}
+
 	ret = qcom_q6v5_init(&pas->q6v5, pdev, rproc, desc->crash_reason_smem,
 			     desc->load_state, qcom_pas_handover);
 	if (ret)
@@ -1798,6 +1817,33 @@ static const struct qcom_pas_data glymur_soccp_resource = {
 	.needs_tzmem = true,
 };
 
+static const struct qcom_pas_data hawi_cdsp_resource = {
+	.crash_reason_smem = 601,
+	.firmware_name = "cdsp.mdt",
+	.dtb_firmware_name = "cdsp_dtb.mdt",
+	.pas_id = 18,
+	.dtb_pas_id = 0x25,
+	.minidump_id = 7,
+	.auto_boot = true,
+	.proxy_pd_names = (char*[]){
+		"cx",
+		"mxc",
+		"nsp",
+		NULL
+	},
+	.proxy_pd_performance_states = (const unsigned int[]){
+		RPMH_REGULATOR_LEVEL_TURBO,
+		RPMH_REGULATOR_LEVEL_TURBO,
+		RPMH_REGULATOR_LEVEL_NOM,
+	},
+	.num_proxy_pd_performance_states = 3,
+	.load_state = "cdsp",
+	.ssr_name = "cdsp",
+	.sysmon_name = "cdsp",
+	.ssctl_id = 0x17,
+	.smem_host_id = 5,
+};
+
 static const struct qcom_pas_data eliza_cdsp_resource = {
 	.crash_reason_smem = 601,
 	.firmware_name = "cdsp.mbn",
@@ -1827,6 +1873,7 @@ static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,eliza-adsp-pas", .data = &sm8550_adsp_resource },
 	{ .compatible = "qcom,eliza-cdsp-pas", .data = &eliza_cdsp_resource },
 	{ .compatible = "qcom,glymur-soccp-pas", .data = &glymur_soccp_resource },
+	{ .compatible = "qcom,hawi-cdsp-pas", .data = &hawi_cdsp_resource },
 	{ .compatible = "qcom,kaanapali-soccp-pas", .data = &kaanapali_soccp_resource },
 	{ .compatible = "qcom,milos-adsp-pas", .data = &sm8550_adsp_resource },
 	{ .compatible = "qcom,milos-cdsp-pas", .data = &milos_cdsp_resource },
-- 
2.53.0

