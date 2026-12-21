Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874414;
	b=LxFEnKaMS3rmxwvHXhk/DreYGjdYg7zs5JtlAGIiZkLUKEJweNzjEGG/BXsQ9k3BvbSf
	 7ZPisQDVibW33dhzodypACtCpT1hmMm3dCahd/DH7X+8KqH+ZV5hMgYOVXphysNH8yyj9
	 043MliOCEHwLxf1ugEt2aZMWKFtrNaFvNhEEXSUZ5RESTZHwDdwaz3ikDfc4zwWKnOrNB
	 tOfOrz0mSPHWLkv9nzXKANjvCQ14UgoG6r2C52RyxE2IJ1Y6MIgik2B0t+5JjjwrUSAZM
	 +xTwySXJLhAgu7+H8UMaOIar34r/pIJCzoFrKAHdpYw44qIrw8a0/i/CCvCZgoTi1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lDJyJOybP5s4jz2HvGAz1BojjLAZyMoRE24Cj6Ra/+s=;
	b=jfyszo1+A1FdjkYrSYvRhFxAcns9BR7d8Y956IRsQdQ2+qWQ6IG1n42to0F5aHuPHY8g
	 Qfz8K94vbX+C/q1n3/I2cNijbKDhFGeq2L6eH/Kws0saMRAYcY8rKB5QsKT+POfuWp+oE
	 ZxCQ1X7JmvrAu03Whj8dsVqQ7hpT/GxtayXl8r3dRksJScUZMGO36zy4mk2OEqah5MXt5
	 svkTid4QjphON8TmREPlgF2/rmkT2wo+aKJ4iBAGBkTa886wynmHPAW/URNMzhadOX6sh
	 ph+STqNX0M8iZLyo2S3G8/eBVAcS39bQSgC8Xmm6rQI2nA+UfnQxDn//5/Iykptq5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxrBydTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1115A611574C;
	Mon, 21 Dec 2026 17:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxrBydTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABD21F000D9;
	Mon, 21 Dec 2026 17:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874413;
	bh=lDJyJOybP5s4jz2HvGAz1BojjLAZyMoRE24Cj6Ra/+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WxrBydThrEPOuhTJrz0PnwvFRFMxq7lljhSI/dTHF3iCYfc3TB9UDXqjiPdBOoEdI
	 91k4FRQCdCyPCrDdvCzl3pynzK8iXQp9/VdaLSUE/a48BisI0LCCS6mZnGdO9HBnSO
	 5jKJRB2ky38m4N4vHzZnRCLf332lddH+/8DR8o7gSiMTZRN/LfOm4kxUuEbVicrOpK
	 UwRiWfAoSP3FnIwo8IDhLI6JhvmuqKq5iuntjow6Vv+P4q5v2dBxMWQO3LqSjrU02j
	 E9nJ7I+lUsGPaDXmBJ5O9ymxlUpoymckx27SYRbiitZoDk14vFZvNnIxyqt6QBxKfa
	 /5zzijtfUoawA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Gourav Kumar <gouravk@qti.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] soc: qcom: ubwcg: Add Nord UBWC config
Date: Mon, 21 Dec 2026 11:59:23 -0500
Message-ID: <20261221171316.1184659-648-sashal@kernel.org>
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

From: Gourav Kumar <gouravk@qti.qualcomm.com>

[ Upstream commit f9f690d2559df2b33f039e4de3bcd87952fb4a43 ]

Map qcom,nord to glymur_data in qcom_ubwc_configs[], since Nord shares
Glymur's UBWC capabilities.

Signed-off-by: Gourav Kumar <gouravk@qti.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://lore.kernel.org/r/20260903014309.314962-1-shengchao.guo@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `3ae4bd9cdcd2` to the checked-out **Linux
v7.3.6** tree under the stable rule for adding a device ID. I cross-
compiled the driver before and after the patch. The patched object maps
`qcom,nord` to `glymur_data` and preserves the configuration of all 60
existing IDs. The limitation is platform coverage. This checkout ships
no Nord board device tree, and I could not verify a running v7.3.6
system affected by the omission. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

### Phase 1 — Commit message

- **1.1 Record:** The subsystem prefix is `soc: qcom: ubwcg:` and the
  verb is `Add`. The stated intent is to recognize Qualcomm Nord in the
  Universal Bandwidth Compression (UBWC) configuration table.
- **1.2 Record:** The trailers, in order, are `Signed-off-by: Gourav
  Kumar <gouravk@qti.qualcomm.com>`, `Signed-off-by: Shawn Guo
  <shengchao.guo@oss.qualcomm.com>`, `Reviewed-by: Abel Vesa
  <abel.vesa@oss.qualcomm.com>`, `Reviewed-by: Konrad Dybcio
  <konrad.dybcio@oss.qualcomm.com>`, the `Link` below, and `Signed-off-
  by: Bjorn Andersson <andersson@kernel.org>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailers. [Original su
  bmission](https://lore.kernel.org/r/20260903014309.314962-1-
  shengchao.guo@oss.qualcomm.com)
- **1.3 Record:** The author states that Nord shares Glymur’s UBWC
  capabilities. The message identifies the missing mapping and gives no
  affected version, crash, reproducer, or observed user symptom.
- **1.4 Record:** The subject describes the change directly. Its
  functional consequence is visible in the getter, which returns
  `-EINVAL` when it cannot match the machine. [UBWC
  lookup](/home/sasha/linux-cve/drivers/soc/qcom/ubwc_config.c:192)

### Phase 2 — Diff

- **2.1 Record:** `drivers/soc/qcom/ubwc_config.c` gains one line and
  loses zero. The sole hunk changes the static `qcom_ubwc_configs[]`
  table. It modifies no function.
- **2.2 Record:** Before the patch, a root compatible list containing
  `qcom,nord` and no other recognized ID misses the table. Afterward,
  Nord selects the Glymur record and continues through the existing
  highest-bank-bit handling. [Getter and error paths](/home/sasha/linux-
  cve/drivers/soc/qcom/ubwc_config.c:180)
- **2.3 Record:** This is a missing hardware ID. The reused record
  specifies UBWC 5.0, disables level-2 and level-3 swizzling, and
  supplies a default highest bank bit of 16. [Glymur
  configuration](/home/sasha/linux-
  cve/drivers/soc/qcom/ubwc_config.c:92)
- **2.4 Record:** The change is surgical. Comparison of the compiled
  tables confirmed that Nord points to the intended record and every
  previous ID retains the same target and configuration bytes. Physical
  Nord testing remains unverified.

### Phase 3 — Git history

- **3.1 Record:** Blame traces `glymur_data` to `9b21c3bd24803`, present
  by v6.19-rc1 and ancestral to this checkout. `d39d5ff3e5503` accounts
  for the neighboring table lines. Neither commit establishes a Nord
  regression or a first affected release.
- **3.2 Record:** There is no `Fixes` target to investigate.
- **3.3 Record:** `85adc680c60bc` added Mahua using the same Glymur
  record. The candidate parent also has Hawi and Maili entries absent
  locally. Those entries reference a separate configuration and are
  independent of Nord.
- **3.4 Record:** Gourav Kumar authored the change and Shawn Guo
  submitted it. The path-limited author search through the candidate
  found this one commit under `drivers/soc/qcom`. The local Qualcomm
  maintainer entry names Bjorn Andersson and reviewer Konrad Dybcio.
  Reviewer Abel Vesa authored the original Glymur configuration.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:3432)
- **3.5 Record:** The table, data object, and lookup function all exist
  locally. The message identifies no prerequisite, and both the clean
  application and arm64 build confirm the entry can be backported on its
  own.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  It found one revision, v1. The four-message thread contains the patch,
  two positive reviews, and Bjorn Andersson’s acknowledgment of
  application. It contains no objection, requested revision, test
  result, or stable nomination. [Review thread](https://lore.kernel.org/
  r/20260903014309.314962-1-shengchao.guo@oss.qualcomm.com)
- **4.2 Record:** The original recipients included Andersson, Dybcio,
  Kumar, Guo, `linux-arm-msm`, and `linux-kernel`. Dybcio and Vesa
  supplied the two reviews.
- **4.3 Record:** The commit link leads to the patch submission. Neither
  the thread nor the targeted archive search identified a Nord UBWC
  failure report or an affected-user count.
- **4.4 Record:** The submission was a single patch. A separate Nord
  display series documents the additional device-tree and driver work
  needed for display output. Those are relevant to full board bring-up,
  while the UBWC table change builds independently. [Nord display series
  ](https://lore.kernel.org/r/20260920091930.2215803-1-
  shengchao.guo@oss.qualcomm.com)
- **4.5 Record:** Targeted stable-list searches found no matching
  request or objection in the accessible archive. Direct lore web
  requests failed, including an HTTP 403 on the stable search. I used
  `b4` and its archive backend to recover the original thread and search
  list history. Archive-wide absence remains unverified.

### Phase 5 — Code semantics

- **5.1 Record:** No function changes. `qcom_ubwc_config_get_data()` is
  the sole reader of the modified table.
- **5.2 Record:** Five callers use the getter during probe or
  initialization. They are `msm_mdss_init()`, `dpu_kms_hw_init()`,
  `a5xx_gpu_init()`, `a6xx_gpu_init()`, and `iris_probe()`. All five
  check for an error and stop that initialization path.
- **5.3 Record:** The getter checks Qualcomm shared memory availability,
  matches the device-tree root, and retrieves the DRAM highest bank bit.
  It returns the matched record if firmware supplies no bank-bit data,
  or copies the record and overrides that field when firmware supplies
  it. [Getter](/home/sasha/linux-cve/drivers/soc/qcom/ubwc_config.c:185)
  · [Root matching](/home/sasha/linux-cve/drivers/of/base.c:488)
- **5.4 Record:** One verified path is `mdss_probe()` →
  `msm_mdss_init()` → `qcom_ubwc_config_get_data()`. A lookup error
  propagates back from probe. The relevant input is the boot device
  tree. I found no direct unprivileged trigger.
  [Probe](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_mdss.c:469) ·
  [Error propagation](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_mdss.c:380)
- **5.5 Record:** The existing Glymur and Mahua entries both point to
  `glymur_data`. Nord follows that verified pattern. [Match
  table](/home/sasha/linux-cve/drivers/soc/qcom/ubwc_config.c:108)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, at
  `1a0388846138`. This tree contains the UBWC implementation, the Glymur
  record, and Nord-specific display and GPU clock drivers. Its UBWC
  table lacks the Nord ID, and its arm64 Qualcomm device trees contain
  no Nord board root. The separate Nord SoC and Ride DTS commits are
  outside this checkout’s ancestry. [Nord display clock
  driver](/home/sasha/linux-cve/drivers/clk/qcom/dispcc0-nord.c:1983) ·
  [Nord GPU clock driver](/home/sasha/linux-cve/drivers/clk/qcom/gpucc-
  nord.c:572)
- **6.2 Record:** `git apply --check --verbose` succeeded with a nine-
  line offset. No edit was needed. The patched object compiled with
  arm64 `defconfig` and `CONFIG_QCOM_UBWC_CONFIG=m`.
- **6.3 Record:** The local file and its scoped history show no
  equivalent Nord mapping. The compiled baseline independently confirms
  its absence.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, platform-specific.** The Qualcomm SoC
  driver supplies configuration shared by display, GPU, and video
  drivers. Kconfig makes it dependent on `QCOM_SMEM`.
  [Kconfig](/home/sasha/linux-cve/drivers/soc/qcom/Kconfig:322)
- **7.2 Record:** The last 20 local Qualcomm SoC changes show active
  maintenance, including SMEM fixes and `f24cfafd1e11f`, a UBWC link fix
  for `QCOM_SMEM=n`.

### Phase 8 — Impact and risk

- **8.1 Record:** The direct beneficiaries are Nord systems supplying a
  matching device tree and initializing a UBWC consumer. Arm64 accepts a
  bootloader-supplied DTB, so the absence of a bundled Nord DTS limits
  demonstrated coverage without preventing the entry from being used.
  [Arm64 boot protocol](/home/sasha/linux-
  cve/Documentation/arch/arm64/booting.rst:165)
- **8.2 Record:** On an uncached lookup with SMEM available, the missing
  match is deterministic. There is no timing window. The frequency of
  this configuration in deployed v7.3.6 systems is unknown.
- **8.3 Record:** **MEDIUM, conditional.** The verified failure is
  `-EINVAL` and loss of the affected consumer’s initialization. The
  reviewed evidence establishes no Nord crash, corruption, or security
  issue.
- **8.4 Record:** The benefit is narrow and specific. Regression risk is
  very low because the sole new ID reuses reviewed data and the compiled
  comparison confirms that every existing mapping is preserved.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the device-ID
  exception, existing local prerequisites, two relevant reviews, clean
  application, and compiled verification. The strongest counterweight is
  the absence of a shipped Nord board tree. Hardware validation and the
  number of affected stable users remain unknown.
- **9.2 Record:** The six requested checks are below.

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Two reviews, successful arm64
compilation, and before/after verification of every compiled mapping.
Hardware testing is unverified. |
| Fixes a real user bug | FAIL | A conditional lookup failure is
demonstrated. An affected v7.3.6 user is unverified. The rule separately
admits device IDs. |
| Fixes an important incident | FAIL | No verified crash, corruption,
deadlock, or security incident. |
| Small and contained | PASS | One added initializer in one file. |
| No new feature or API beyond the permitted ID | PASS | Uses the
existing table, getter, and configuration record. |
| Applies to this tree | PASS | Clean application and successful build
against v7.3.6. |

- **9.3 Record:** The applicable exception is **a new device ID in an
  existing driver**. The local stable rules explicitly allow that as an
  independent basis for inclusion. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:15)
- **9.4 Record:** Backport the one-line match to v7.3.6. Its standalone
  value is making the existing lookup return the reviewed configuration
  for a Nord root.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the exact subject in path-limited upstream history and
read `git show -s --format=fuller`. The author, subject, body, and
trailers match the supplied candidate. |
| 2 | Inspected the committed patch, its blob IDs, `--numstat`, and `git
diff --check`. Confirmed one initializer, `+1/−0`, and no whitespace
error. |
| 3 | Ran line-limited blame, scoped file and author logs, prerequisite
searches, release ancestry checks, and a candidate-parent-to-HEAD file
diff. Confirmed Glymur provenance, the Mahua precedent, and unrelated
Hawi/Maili differences. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read all four messages.
Direct web retrieval failed. After initializing the `b4` archive client,
exact-subject, stable-recipient, and failure-report searches returned no
relevant additional discussion. Read the separate Nord display cover
letter. |
| 5 | No semcode tool was available. Used scoped `git grep` and source
inspection to trace all five callers, their error branches, the SMEM
handling, and the OF root matcher. |
| 6 | Checked `HEAD`, the Makefile version, local DTS roots, Nord clock
drivers, DTS commit ancestry, and scoped Nord history. Ran `git apply
--check`. Built original and patched arm64 objects in temporary storage
and compared IDs, relocation targets, and data bytes. The sole addition
was `qcom,nord → glymur_data`. |
| 7 | Read `MAINTAINERS`, the SoC and consumer Kconfig entries, and the
last 20 local `drivers/soc/qcom` commits. Confirmed ownership,
configuration scope, and active maintenance. |
| 8 | Checked the arm64 DTB handoff, root-match failure, and propagation
through consumer initialization. Physical Nord behavior, deployment
prevalence, and an affected-user count remain **unverified**. |
| 9 | Checked the local stable rules and confirmed candidate ancestry in
`origin/master`. The recommendation rests on the device-ID exception and
verified local applicability. |

**YES**

 drivers/soc/qcom/ubwc_config.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ubwc_config.c b/drivers/soc/qcom/ubwc_config.c
index 23901a4c51f73..0090ce2d4a7f4 100644
--- a/drivers/soc/qcom/ubwc_config.c
+++ b/drivers/soc/qcom/ubwc_config.c
@@ -127,6 +127,7 @@ static const struct of_device_id qcom_ubwc_configs[] __maybe_unused = {
 	{ .compatible = "qcom,msm8976", .data = &no_ubwc_data },
 	{ .compatible = "qcom,msm8996", .data = &ubwc_1_0_hbb15 },
 	{ .compatible = "qcom,msm8998", .data = &ubwc_1_0_hbb15 },
+	{ .compatible = "qcom,nord", .data = &glymur_data },
 	{ .compatible = "qcom,qcm2290", .data = &ubwc_0_0_hbb15, },
 	{ .compatible = "qcom,qcm6490", .data = &ubwc_3_1_hbb14, },
 	{ .compatible = "qcom,qcs8300", .data = &ubwc_4_0_hbb16, },
-- 
2.53.0

