Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873445;
	b=IABw2IR0euo2IpOTFKAC8H5kcyr658UF3c4pqTQQbP0sscGXWaUVQLKMK9ueQQ3pBgdJ
	 q+6QXByhFG6NfjsbeVgbfUNkzY5S4KLoqDYrsiE80fJN6Me7XnMMlGwKtw6rnYYwKmhxy
	 Tvayq9wpe6qakW71kNUpmtxslskiLnyPKTfVZuq/sk+J7FqioHaa2hlSbBy1U/6wxZ5zA
	 xYeUeZHix3POGOzzGdaj/HSi1CJE5XELUOg4e3kerQoqH2GTRGn8zJcq5zWN78HwNYoeI
	 BonlKzShOx04ArT0ljElcE0jIzcVssikTYrzhyeOEeU5mz7H7Th2vhswbs6VX7MxY3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xsvNBZmMqX2FWG8qOlhxESVGvZxdYxPRQ3qW1R2iebA=;
	b=jzDSmyaPVo9RMwDK/ChVrcdzlD5iHhoka+7mkMhY4Uu73vbboJBlvRQN+PUaO5rukfUT
	 oCIf958NFM4zgau1kOFAOE3y/Ki/tBVq9xdfGeAzvr26QNFxiPJgU9CDlXXtjSO6uTnAw
	 fHwd+q5hSrJfuUYsY0N/LAVVX7igoRgn+d/5ZQUrr0Od+s5JXDdIAZ7glBKNa51ZDVLo5
	 OASOdqJzqKyabX4XKbdXUEdGtGtq3ImweEhg7/i0kxtLv1U+2WVYLie/OIhaQF5a1V9vn
	 +W4j87rfdGIxQr9TW6/fI4z77/Et8srzzIDPSbjvyI94Kk1IGUmjo+MMu/y5LIRy4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4TXJPhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7BA606A69B;
	Mon, 21 Dec 2026 17:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4TXJPhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16D291F000D9;
	Mon, 21 Dec 2026 17:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873445;
	bh=xsvNBZmMqX2FWG8qOlhxESVGvZxdYxPRQ3qW1R2iebA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C4TXJPhKcOn+oIVsg1ptOcYICSI6MjM1sjaAzb3edtwT3sAUtlzegpntvxR92+L03
	 yrRCCaUqcxMkMYiZ+UCsYtsBtt+RU0PXfP+bqZ5RYupo/3jv2sjBqAd279GPJF+/Ye
	 /zIwNlp5oJ8F+PvTd0cn9hjTLgkUtuBQ9Y32swOhqvrgl1FElhR6VFLWFAcQQvPsFG
	 P2Aaen6WDmtFFDIR4I7lNj1Svm0ElwuYx8G8od+TbpdbErcUG5rkJ+bdaqoY/0ttcT
	 RnbPZKOk2QUi92WXv0eSjiY1aYEfn6kES3Ozk+AMvykCKW/RIhkTdRgcDSjIPAwih1
	 hgFPIpv1RCQ2w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Oleg Keri <okerixx@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] firmware: qcom: scm: Allow QSEECOM on Yoga Slim 7x Gen11
Date: Mon, 21 Dec 2026 11:50:47 -0500
Message-ID: <20261221171316.1184659-132-sashal@kernel.org>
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

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[ Upstream commit 068ce7396a2253a88e162393adf625d450b34080 ]

Allow the use of QSEECOM on the Glymur-based Lenovo Yoga Slim 7x Gen11,
as there seem to be no issues with the firmware that would mandate
disabling it.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Oleg Keri <okerixx@gmail.com>
Link: https://lore.kernel.org/r/20260731-topic-yoga_submission-v2-3-f1887031da4f@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `72961dcd01a2` to the checked-out Linux v7.3.6 tree.** Its
Qualcomm SCM driver already supports QSEECOM on Glymur, but neither
compatible string in the Yoga Slim 7x Gen11 device tree matches the
local allowlist. I compiled the upstream board description against this
checkout and verified that the candidate changes the result from zero
matches to exactly one. The patch applies cleanly and qualifies under
the stable rule for adding a device ID. [Local
allowlist](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_scm.c:2312)
· [Stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:15)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `firmware: qcom: scm`. Action **Allow**. The
intent is to enable the existing QSEECOM interface on the Glymur-based
Lenovo Yoga Slim 7x Gen11. |
| 1.2 Tags | `Reviewed-by` Abel Vesa `<abel.vesa@oss.qualcomm.com>` and
Dmitry Baryshkov `<dmitry.baryshkov@oss.qualcomm.com>`. `Signed-off-by`
Konrad Dybcio `<konrad.dybcio@oss.qualcomm.com>` and Bjorn Andersson
`<andersson@kernel.org>`. `Tested-by` Oleg Keri `<okerixx@gmail.com>`.
The `Link` points to [v2 patch
3/3](https://lore.kernel.org/r/20260731-topic-
yoga_submission-v2-3-f1887031da4f@oss.qualcomm.com). No `Fixes`,
`Reported-by`, `Acked-by`, or `Cc` trailer. |
| 1.3 Body | The author reports no known firmware issue requiring
QSEECOM to stay disabled on this model. The message gives no affected
kernel version, crash, or reproduction procedure. The observable symptom
comes from the local code: SCM can discover QSEECOM and still skip
registering it. |
| 1.4 Hidden fix | This is explicit hardware enablement. The diff
contains no separate memory, synchronization, or error-handling fix. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/firmware/qcom/qcom_scm.c`, **+1/−0**. One
initializer in `qcom_scm_qseecom_allowlist[]`. No function changes. |
| 2.2 Before and after | After a successful firmware version query,
v7.3.6 checks the machine allowlist. With the Gen11 DT, it logs
`qseecom: untested machine, skipping` and returns success without
creating the child device. The added ID lets that board proceed to
`platform_device_alloc()` and `platform_device_add()`. [Initialization
path](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_scm.c:2376) |
| 2.3 Mechanism | Missing machine ID. The Gen11 root advertises
`lenovo,yoga-slim7x-gen11` and `qcom,glymur`. The existing entries
`lenovo,yoga-slim7x` and `qcom,glymur-crd` name different machines. |
| 2.4 Quality and risk | The added string exactly matches the board
description. Risk is low and confined to this match. The driver
documents a limitation around reentrant firmware calls, which explains
why board-specific review and testing matter. [Driver
comment](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_scm.c:2308) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `00b1248606ba` introduced the QSEECOM machine gate, first
released in v6.7. `f83b42705782` later converted it to
`of_machine_device_match()`. `c6fa2834afc6` added the earlier Yoga Slim
7x. These commits explain the gate and its neighboring entry. The
candidate identifies no regression-introducing commit. |
| 3.2 Fixes target | No `Fixes` trailer to follow. |
| 3.3 Related history | Local history contains the same type of addition
for the Glymur CRD (`87a1698cb806`) and Asus Zenbook A16
(`ca8c96d3187a`). The Gen11 change was submitted in a board-support
series. |
| 3.4 Author | Local `MAINTAINERS` lists Konrad Dybcio and Bjorn
Andersson as Qualcomm maintainers. Dybcio also authored local QSEECOM
entries for the Zenbook A16, X1P42100 CRD, Surface Laptop 7, and
ThinkPad T14s. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:3432) |
| 3.5 Prerequisites | No prerequisite driver change. The series supplies
a binding and a board DTS. At runtime, the driver needs a matching DTB
supplied at boot. The binding and DTS commits need not be in the kernel
source used to build the driver. [Arm64 boot
protocol](/home/sasha/linux-
cve/Documentation/arch/arm64/booting.rst:165) |

### Phase 4 — Mailing list and external evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` identified v1 patch 4/4 on
June 4 and v2 patch 3/3 on July 31. V2 was the latest revision found.
Dmitry reviewed the SCM line in v1. V2 retained it while revising the
board description and dropping a merged panel patch. I found no
objection to the SCM entry in the retrieved discussion. [V1
review](https://lore.gitlab.freedesktop.org/drm-ai-reviews/review-
patch1-20260604-topic-
yoga_submission-v1-1-57c70c23d0d6%40oss.qualcomm.com/T/) · [V2 cover
letter](https://lists.openwall.net/linux-kernel/2026/07/31/2071) |
| 4.2 Recipients | `b4 dig -w` confirmed the Qualcomm maintainers, DT
maintainers Rob Herring, Krzysztof Kozlowski and Conor Dooley, reviewers
Abel Vesa and Dmitry Baryshkov, and the `linux-arm-msm`, `devicetree`
and `linux-kernel` lists. [Archived submission](https://lore-
kernel.gnuweeb.org/linux-devicetree/20260731-topic-
yoga_submission-v2-3-f1887031da4f%40oss.qualcomm.com/t/) |
| 4.3 Report and testing | The link is a patch thread. Oleg Keri
reported several weeks of daily use on a real Gen11 with the series on
`linux-next`. His report covers the features listed in the cover letter.
It does not document a specific EFI-variable read/write test or a v7.3.6
boot. [Tester’s reply](https://lore-kernel.gnuweeb.org/linux-
devicetree/20260731-topic-
yoga_submission-v2-3-f1887031da4f%40oss.qualcomm.com/t/) |
| 4.4 Series | `966975fd7b0d` documents the board compatible,
`a741ecde8949` adds the board DTS and build entry, and the candidate
adds the SCM ID. A distribution kernel team also published the board
description for downstream use. [Series
cover](https://lists.openwall.net/linux-kernel/2026/07/31/2071) ·
[Ubuntu kernel-team posting](https://lists.ubuntu.com/archives/kernel-
team/2026-September/172089.html) |
| 4.5 Stable discussion | Exact-subject and board-name searches of the
stable-list mirror returned no results. Direct archive access was
intermittent. I found no stable-specific nomination or objection to
weigh. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The sole behavioral consumer of the
changed table is `qcom_scm_qseecom_init()`. |
| 5.2 Callers | `qcom_scm_probe()` calls that initializer during SCM
platform-device probe. [Call site](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_scm.c:2945) |
| 5.3 Callees | The initializer queries the firmware version, matches
the root DT node, allocates and adds `qcom_qseecom`, then registers
managed cleanup. An unsuccessful version query still exits before the
machine check. [SCM initializer](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_scm.c:2359) · [Root-node
matching](/home/sasha/linux-cve/drivers/of/base.c:488) |
| 5.4 Reachability | The match runs during probe. If firmware exposes
`qcom.tz.uefisecapp`, the QSEECOM driver can create its auxiliary device
and the client can register EFI-variable operations used through
`efivarfs`. Unprivileged userspace does not trigger the allowlist
decision. [Client discovery](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_qseecom.c:87) · [EFI operations
registration](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_qseecom_uefisecapp.c:831) |
| 5.5 Similar patterns | The older Yoga, Glymur CRD and Zenbook A16 each
have a separate machine ID in this same table. The candidate follows
that pattern without enabling all Glymur machines. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code and board | `git describe HEAD` returned **v7.3.6**,
commit `1a0388846138e`. The SCM driver, Glymur SCM node, QSEECOM client
and EFI-variable client are present. This checkout ships an X1E80100
Yoga DTS and two other Glymur board DTS files. It lacks the Gen11 board
DTS and binding entry. [Glymur SCM node](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/glymur.dtsi:402) · [Earlier Yoga’s root
compatible](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/x1e80100-lenovo-yoga-slim7x.dts:17) |
| 6.2 Application | `git apply --check --index --verbose` succeeded with
a nine-line offset and no edits. I also compiled the upstream Gen11 DTS
using this checkout’s includes and `dtc`. Comparing the resulting DTB’s
root strings with the local table gave zero matches before the addition
and exactly `lenovo,yoga-slim7x-gen11` afterward. |
| 6.3 Equivalent fix | Local source and path-limited history showed
neither a Gen11 entry nor a generic `qcom,glymur` allowance. The QSEECOM
and EFI client source files match the candidate’s parent. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. The affected code is
Qualcomm firmware integration, and the new match is specific to one
laptop board. |
| 7.2 Activity | The latest 20 local Qualcomm firmware commits include
SCM probe and cleanup fixes, firmware-service work, and several model-
specific QSEECOM additions. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Glymur-based Yoga Slim 7x Gen11 systems booted with
the matching DTB and `CONFIG_QCOM_QSEECOM`. The local arm64 defconfig
enables both QSEECOM and its EFI client. [Arm64
defconfig](/home/sasha/linux-cve/arch/arm64/configs/defconfig:276) |
| 8.2 Trigger | Deterministic at SCM probe when firmware answers the
QSEECOM version query. The checkout’s own DTB build targets do not
supply the Gen11 board identity. A separately supplied Gen11 DTB does. |
| 8.3 Severity | **MEDIUM functional loss on the affected
configuration.** The driver skips the QSEECOM child, which also prevents
EFI-variable access through this provider. The evidence establishes no
crash, corruption, hang, or security failure. |
| 8.4 Balance | The benefit is narrow and concrete for systems supplied
with the board DTB. Regression risk is low because the additional ID is
board-specific and the existing firmware check still executes. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the verified match
failure, the existing local driver and clients, a clean one-line patch,
two reviews, and board-level testing. The limiting factors are the
absence of a bundled Gen11 DTB and the scope of the published test. A
physical v7.3.6 boot and a Gen11 EFI-variable transaction remain
unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — exact match verified with a
compiled DTB, plus upstream board testing. |
| Real user problem or device ID | **PASS** — the existing driver skips
the published machine identity. The local rule expressly accepts device-
ID additions. |
| Important crash, security or integrity issue | **FAIL** — the
demonstrated impact is loss of firmware functionality. The device-ID
exception applies independently. |
| Small and contained | **PASS** — one initializer, one file. |
| No new feature or API | **PASS** — the patch selects an existing
interface for one additional board. |
| Applies to this tree | **PASS** — the original hunk passed the local
apply check. |

**9.3 Record:** The applicable exception is **a new hardware ID in an
existing driver**. The companion board description is available
separately, and the checked-out kernel already implements the entire
driver path.

**9.4 Record:** Backport the SCM entry to v7.3.6. The missing in-tree
DTB limits who benefits, but the local driver can consume the tested
board identity supplied at boot.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied diff blob IDs and subject to upstream commit
`72961dcd01a2`. `git show` verified the author, body, trailers and
linked submission. The older local `master` search had no hit. |
| 2 | Compared the before/after blobs, diff statistics and complete
hunk. Read the local initializer and allowlist comment. Confirmed one
insertion, the skip path, the registration path and the stated firmware
limitation. |
| 3 | Ran line-limited `git blame`, commit inspection, release ancestry
checks, path-limited file and author history, and a `MAINTAINERS`
lookup. These established the gate’s origin, prior board IDs, series
commits and maintainer roles. |
| 4 | Ran `b4 dig -c`, `-a` and `-w`. Some initial lore requests
returned HTTP 503, but `b4` resolved the submission, revisions and
recipients. Read the archived v1 review, v2 cover, patch and tester
reply. Searched the stable list and downstream board-support postings.
Direct lore requests also encountered access errors, so the negative
stable-list finding is limited to the searches that returned results. |
| 5 | Semcode was unavailable. Used `git grep`, `rg` and source
inspection to trace the platform probe, root-node matcher, firmware
checks, child registration, application lookup and EFI-variable
registration. |
| 6 | Checked the exact tag, Makefile, local DTS inventory, root
compatibles, binding, DTB targets and companion-commit ancestry.
Compared client sources, ran the patch dry run, then compiled and
decoded the upstream Gen11 DTS using local includes. The compiled
identity matched only after the proposed addition. |
| 7 | Inspected the Qualcomm maintainer entry and the 20 most recent
path-limited firmware commits to establish ownership and activity. |
| 8 | Checked Kconfig, arm64 defconfig, probe return values and the
documented arm64 DTB handoff. These establish the trigger and
conditional impact. No physical boot or EFI-variable transaction was
performed. |
| 9 | Read the checked-out stable rules and applied the explicit device-
ID alternative to the verified diff and local driver behavior. |

**YES**

 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index db23e88155e8b..af8400e956c3d 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2329,6 +2329,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "lenovo,thinkpad-t14s" },
 	{ .compatible = "lenovo,thinkpad-x13s", },
 	{ .compatible = "lenovo,yoga-slim7x" },
+	{ .compatible = "lenovo,yoga-slim7x-gen11" },
 	{ .compatible = "medion,sprchrgd14s1" },
 	{ .compatible = "microsoft,arcata", },
 	{ .compatible = "microsoft,surface-pro-12in", },
-- 
2.53.0

