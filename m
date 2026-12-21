Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875336;
	b=Psx9vmmopIcmD1DCN4QGJpfvUqWjXrPDbRJiCKoQxhjL/hScYtIIF1SVmvtcBFijzIjj
	 bPE+Az1UWRKRyH24lDuhqa3lU4IxU3ewRy9/KrUBgwFrwArYpG9cTUB6IJW3P1PcQUU8j
	 kXscDYFhwMX6b5teoZ8nUWhnG+zmaIRTz25GIB1CeGdX5jbQxojCo0wEKA60kYOmYn7kb
	 oQTBepT7/+s6d2CGB/l8izTzjDuNsDOWDTQyCfTkDFtqDy45FI7WWz73Z2FqmYJsMdG3B
	 g8t4KSSl5AjkCRIHlnsJ2uCyXlybyw5OUYXhrRoEeyqg/xgH/P1ObW1awZJvCNovnnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6WmzX5OqtNRcpC8Xng3lVJMhP0RF16MSxXyz4FQU620=;
	b=0ke+M/Rep3JC/nI4zQJjIdBBA31wWe/2MCO1pninKyQwJyud89R2pYw3jr94mSFanD/w
	 a4N/WHftkAfDJs+d6dkYLSXoD+ijFXF7fGPMGxy1qn/MKDGJjBvYZH9JokSv1iJiz0ei7
	 KZ1cgy0vpipGa51YfV9p+3pnwAygPfEznl7qctKAGB8tB9OXRSWJ4QXMiRKMSVCqB76OA
	 lInbYCBF0h2CXZeLPc67Ku0EBwW5NpApkSUmQubCIRXKBFruqplCoCAm8uvJ/x85i2Trp
	 DsWnARkD/tGsZiuK3Mg3RYyiarpQSh24+NDCc+EVu9CSB7Z6u2/YJA50QzM6eHdEoSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2ccQXKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE65A61A39EB;
	Mon, 21 Dec 2026 17:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2ccQXKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89B231F000DB;
	Mon, 21 Dec 2026 17:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875336;
	bh=6WmzX5OqtNRcpC8Xng3lVJMhP0RF16MSxXyz4FQU620=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a2ccQXKjBs7pMZn3+DVHv9ujBB+JzWjnKeYO246dUbtvqYeewVvYPgqEdMlQWb4Vi
	 QYmL3m3DOUzybD3f7Xki2f9oDYp1rnAl4pMewtyH/Ohi1+IgqyMHTn805T6FWgtd2G
	 EnqgXE6huwFWtx/r+Cctm89INE2gcjNVF3QhtT/PlOQ+jWtk0m+qoI7JEg27bUxWLS
	 OEV1bxuPDNqcevryzCvuiWRUywcRQdQ0mlKNbt6Z68gFcq8KWCScgvvT6mnTE66swl
	 /K3Z2Z0q/x7N4D9/Y85XMCLx2FuKIhfPmpXBz7IrdXR7Z+ulBaN06uahebsFyRLDYV
	 i1dIkfnH5729w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] soc: qcom: ubwc: Add Kalambo UBWC config
Date: Mon, 21 Dec 2026 12:07:59 -0500
Message-ID: <20261221171316.1184659-1164-sashal@kernel.org>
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

From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

[ Upstream commit 1337776a5388a0641c4ad12c30c8da7381971f37 ]

Qualcomm Kalambo is a derivative of the Mahua SoC and shares the same
Universal Bandwidth Compression (UBWC) configuration. Add the Kalambo
compatible to the UBWC configuration table to enable support.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Link: https://patch.msgid.link/20260909-b4-kalambo-crd-v7-5-f5685804478a@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `1337776a5388` to the checked-out v7.3.6 tree.** The Kalambo
reference board enables a display controller that this kernel
recognizes, but its device-tree root has no match in the local UBWC
table. The display probe propagates that lookup failure. One entry
selects the same configuration already used for Mahua. I verified the
lookup before and after the change, and the original commit applies
cleanly with a three-way merge.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `soc: qcom: ubwc`, action `Add`. Register Kalambo in the
Qualcomm Universal Bandwidth Compression configuration table. |
| 1.2 Tags | `Reviewed-by: Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com>` and `Reviewed-by: Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com>`. `Signed-off-by: Gopikrishna
Garmidi <gopikrishna.garmidi@oss.qualcomm.com>` and `Signed-off-by:
Bjorn Andersson <andersson@kernel.org>`. The sole `Link` points to the
[v7 submission](https://patch.msgid.link/20260909-b4-kalambo-
crd-v7-5-f5685804478a@oss.qualcomm.com). No other trailers appear. |
| 1.3 Body | The author identifies Kalambo as a Mahua derivative with
the same UBWC configuration. The message gives no affected release,
crash trace, reproducer, or observed user symptom. |
| 1.4 Hidden fix | The stated purpose is hardware enablement. The
concrete consequence of the missing ID is visible in the local code: a
consumer requesting the configuration can fail initialization. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/soc/qcom/ubwc_config.c`, **+1/−0**. The only
hunk changes the `qcom_ubwc_configs[]` initializer. It modifies no
function. |
| 2.2 Before and after | The submitted board advertises `qcom,kalambo-
crd` and `qcom,kalambo`. Both miss the original table. The added SoC ID
matches `glymur_data`, the exact object used by `qcom,mahua`. |
| 2.3 Mechanism | This is a missing Open Firmware device ID on the
normal initialization path. Once SMEM is available, an unmatched machine
causes `qcom_ubwc_config_get_data()` to return `ERR_PTR(-EINVAL)`. |
| 2.4 Quality | The change reuses the existing profile without copying
hardware settings. I checked all 60 previous compatible-to-profile
mappings against the patched table. Each retained its original value.
[Local UBWC table and lookup](/home/sasha/linux-
cve/drivers/soc/qcom/ubwc_config.c:108) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `1924272b9ce1` introduced the provider. `9b21c3bd2480`
introduced `glymur_data` for v6.19, and `85adc680c60b` added the Mahua
mapping for v7.1. Both prerequisites are ancestors of local `HEAD`. The
evidence identifies a previously unsupported ID rather than a commit
that broke Kalambo support. |
| 3.2 `Fixes` target | No `Fixes` trailer appears. There is no nominated
culprit to trace. |
| 3.3 File history | Local history includes table deduplication, other
SoC IDs, and `1b445022d1d0`, which reads the highest bank bit from SMEM.
Upstream also has nearby Hawi and Maili entries. Those entries account
for the textual patch conflict. |
| 3.4 Author | Gopikrishna Garmidi also authored the local Mahua UBWC
entry and a Qualcomm SMEM fix. Local `MAINTAINERS` lists Bjorn Andersson
and reviewer Konrad Dybcio for ARM/Qualcomm. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:3432) |
| 3.5 Dependencies | The C change needs only the table and
`glymur_data`. Both exist locally. A board must supply the Kalambo
compatible at boot to use the entry. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the commit by patch ID
to **v7 5/5**. It found v1 through v7. Konrad Dybcio and Dmitry
Baryshkov reviewed the same one-line mapping in v1. I found no objection
or stable nomination concerning that mapping in the retrieved
discussion. [Original review
thread](https://lore.kernel.org/all/20260718-b4-kalambo-
crd-v1-5-a1069b5a2757@oss.qualcomm.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed both Qualcomm maintainers and
the `linux-arm-msm`, `devicetree`, and `linux-kernel` lists were
included. The two `Reviewed-by` replies independently establish who
reviewed the change. |
| 4.3 Bug report | The message links to the submission. A targeted
archive search found no separate Kalambo UBWC failure report. An
affected-user count and an on-device test result remain unverified. |
| 4.4 Series | The other patches covered the binding, SoC DTS, board
DTS, and QSEECOM. Review raised a bandwidth-monitor question on the SoC
DTS. The later two-patch revision retained only the device trees and
omitted UBWC. The author clarified that its v9 label meant v8. [v7 cover
letter](https://lists.openwall.net/linux-kernel/2026/09/09/591) · [Later
series](https://lists.openwall.net/linux-kernel/2026/10/16/1313) ·
[Author’s correction](https://lists.openwall.net/linux-
kernel/2026/10/16/1377) |
| 4.5 Stable discussion | Two targeted stable-list searches returned no
results. I found no stable-specific technical objection or nomination. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The direct reader of the modified table
is `qcom_ubwc_config_get_data()`. |
| 5.2 Callers | The five local consumers are `msm_mdss_init()`,
`dpu_kms_hw_init()`, `a5xx_gpu_init()`, `a6xx_gpu_init()`, and
`iris_probe()`. Each checks the returned error during probe or hardware
initialization. |
| 5.3 Callees | The getter takes `cfg_mutex`, checks its cache and SMEM
availability, then calls `of_machine_get_match_data()`. That helper
matches the **root** DT node. After a successful match, the existing
SMEM logic can override the profile’s highest bank bit. [OF root
matching](/home/sasha/linux-cve/drivers/of/base.c:483) · [UBWC
getter](/home/sasha/linux-cve/drivers/soc/qcom/ubwc_config.c:180) |
| 5.4 Reachability | For the reference board, the verified path is
`mdss_probe()` → `msm_mdss_init()` → UBWC lookup. The board DT enables
`qcom,glymur-mdss`, which the local driver recognizes. A lookup error
returns from probe before `of_platform_populate()` creates the display
children. This is a device-probe trigger with no direct userspace call
required. [Display probe](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_mdss.c:469) |
| 5.5 Similar patterns | The local Glymur and Mahua IDs already point to
`glymur_data`. The candidate follows that exact pattern. [Existing
mappings](/home/sasha/linux-cve/drivers/soc/qcom/ubwc_config.c:114) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local state | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The provider, profile, and display driver exist. The
checkout lacks the Kalambo ID and board DTS. Arm64 accepts a DTB
supplied at boot, so a separately supplied board DT can exercise the
local driver. [Arm64 boot protocol](/home/sasha/linux-
cve/Documentation/arch/arm64/booting.rst:165) |
| 6.2 Apply test | Plain `git apply --check` failed on the surrounding
Hawi and Maili context. **`git apply --3way --index` succeeded** against
the exact local file in an isolated repository. The result differed from
`HEAD` by precisely the requested line. The v1 submission also passed
plain `git apply --check`. |
| 6.3 Equivalent fix | The local table contains neither compatible
advertised by the board. A path-limited history search found no
alternative Kalambo mapping, and the before-patch lookup confirmed the
miss. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Scope | **PERIPHERAL**, Qualcomm SoC configuration. The provider
serves multiple multimedia drivers, but the new match is specific to
machines advertising `qcom,kalambo`. |
| 7.2 Activity | The last 20 local `drivers/soc/qcom/` commits show
active maintenance, including November SMEM and probe fixes. The UBWC
file history also shows comparable single-SoC additions. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Kalambo systems using a matching DTB, a configured
UBWC provider, and a consumer such as MSM display. |
| 8.2 Trigger | With SMEM available, the first configuration lookup
during display probe deterministically misses on the submitted board DT.
The root compatible comes from the boot DTB. I found no unprivileged
operation that selects it. |
| 8.3 Severity | **MEDIUM** functional impact: the missing configuration
can prevent display-subsystem probe. The error propagation is verified
in source. An observed display outage on physical hardware is
unverified. |
| 8.4 Trade-off | The benefit is concrete for systems supplying the
board DTB and limited for users of only the DTBs shipped in v7.3.6.
Regression risk is very low: one new match selects a reviewed, existing
profile. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** existing provider and profile, a verified
board match and display-probe path, two reviews, and a successful three-
way application. **Against:** the checkout does not ship the board DTB.
**Unresolved:** physical-board operation and deployed-user count. |
| 9.2 Stable criteria | **1. Correct and tested — PASS** for the table
change: two reviews and a before/after lookup test using the published
board compatibles. **2. Real functional issue — PASS**: those
compatibles miss and the display probe propagates the error. **3.
Serious failure — FAIL**: the evidence establishes probe failure, with
no crash, corruption, or security impact shown. **4. Small and contained
— PASS**: one line in one table. **5. No new feature or API beyond the
ID — PASS**. **6. Applies locally — PASS** by verified three-way
application. |
| 9.3 Exception | **Device ID addition to an existing driver.** The
checked-out stable rules expressly allow a device ID addition
independently of the serious-bug criterion. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) |
| 9.4 Decision | Include the one-line OF match in v7.3.6. It removes a
verified obstacle to display probe for the published Kalambo DTB and
requires no additional driver backport. |

### Verification

- **Phase 1:** Located the exact subject on `origin/master`, read the
  full message and trailers, and checked the candidate’s blob IDs
  against the supplied diff.
- **Phase 2:** `git show --numstat --patch` confirmed one insertion.
  Reading the surrounding initializer and getter established the
  selected profile and missing-match error.
- **Phase 3:** Ran range-limited blame, file and author logs, path-
  limited subject searches, commit inspection, and `merge-base --is-
  ancestor` checks against release tags and `HEAD`. Read the local
  maintainer entry.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the v1 review
  replies, v7 mailbox, and follow-up cover letter. Direct web access to
  lore failed. The archive’s mailbox interface worked and returned
  explicit empty results for the stable and failure-report queries.
- **Phase 5:** Searched local caller references, read all five error
  paths, and traced OF root matching and MDSS probe through child
  population. Read the provider Kconfig and consumer selections.
- **Phase 6:** Verified the tag and Makefile version, local file
  contents, DT inventory, relevant history, and both patch-application
  methods. A temporary before/after table check changed the board result
  from no match to `glymur_data` and preserved all 60 existing mappings.
- **Phase 7:** Inspected the last 20 subsystem commits and the UBWC
  file’s recent history.
- **Phase 8:** Applied the published v7 board-source changes to
  temporary copies of local DTS files and compiled the DTB. The compiler
  emitted duplicate-unit-address warnings. Reading back the blob
  confirmed both Kalambo root compatibles and an enabled `qcom,glymur-
  mdss` node. **Unverified:** a physical-board boot and display output.
- **Phase 9:** Checked the decision against the local stable rules,
  including the explicit device-ID exception.

**YES**

 drivers/soc/qcom/ubwc_config.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ubwc_config.c b/drivers/soc/qcom/ubwc_config.c
index 0090ce2d4a7f4..9444cfc8f6611 100644
--- a/drivers/soc/qcom/ubwc_config.c
+++ b/drivers/soc/qcom/ubwc_config.c
@@ -113,6 +113,7 @@ static const struct of_device_id qcom_ubwc_configs[] __maybe_unused = {
 	{ .compatible = "qcom,eliza", .data = &ubwc_5_0_hbb15 },
 	{ .compatible = "qcom,glymur", .data = &glymur_data},
 	{ .compatible = "qcom,kaanapali", .data = &ubwc_6_0_hbb16 },
+	{ .compatible = "qcom,kalambo", .data = &glymur_data },
 	{ .compatible = "qcom,mahua", .data = &glymur_data },
 	{ .compatible = "qcom,milos", .data = &milos_data },
 	{ .compatible = "qcom,msm8226", .data = &no_ubwc_data },
-- 
2.53.0

