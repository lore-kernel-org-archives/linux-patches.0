Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873333;
	b=1XCnU3KemBN2k/pHaYCMW5sJTF/QhlxTjkt2WgfdZvUvAD8DCZs5/XkiI4eIUjvZ5nEW
	 oUKKDxCd7ehcFQ1C0KwFGrtblSET/lkJswkLzsbzgc6hTQr8Im0Kl98gt0paJuuGDxP4r
	 7eAtmwWAPmgkvauI4nUiyED5ZVotWtzgPKoIagMN6Wg7mfv4Xoa/yzNySNvG65i0Nu8pX
	 vSDt/naEzLTHORzR4YSD8ACeNZHL77Hb8xNcVYdHNUMRGcBsrGjb8HD916jPOk6wdHOVn
	 q3KsL7X/CaSOLZkeAybVgsYy5otnIkP0hJQD/lg+9mf+NWmUMhAnv9CAYWpfmC4lfLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Dyid7uw4AXK52p/GGBubdU6W9xI1M3/CcZhbYfN7ijE=;
	b=d5FY+WxlfEKzgVkMfGvd9nbvmBCtune4/SLA3ovvK0QwM0RPTqh4HIBAVTCi11COvX4E
	 dHkP+tApaNckavL6OCHkHg6KirgPW8Onul5SiTLmuLj/i3HYJtBpSTQ11KeZTIVI+C1il
	 fsRcOHWcXxSJnn6sWv7IdGF+DvIVf5/234H+VBHk+HqlmIw/KV/lu6XiW7ozHm6wEkjwA
	 50/joufrA2Hs3GHrg9qw4LvvFTiqjvrFOQWTgEDQ7aEaManQd3wAyvkouQVxNP4K0hMEf
	 Ak4rZKnaWD/EI86V9oP59rXd+LWJopquBf4bvB/qSUG3lFR9/8KquqxDnVosqPZuG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UZCGCn/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733B9606F9E3;
	Mon, 21 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZCGCn/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF5D1F00AC4;
	Mon, 21 Dec 2026 17:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873333;
	bh=Dyid7uw4AXK52p/GGBubdU6W9xI1M3/CcZhbYfN7ijE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UZCGCn/AbS222ABV9sRBbwfW787h2PLduQGbfnNm/b5HEU4Ew/Blk7BPD18RB01ay
	 tGhyxbtVATID93c0LLYwz2O0LoJa/T45P26xlJHcQsRGi7LmRs3R5OfE0i74ShSL2j
	 rddUFGx8oC2CP1fR3/QwpDqWPVP3P04YaGZnfKOfTSjk0KU5QY1mnTE+MKne8lYWD9
	 Z4tNwgriTEvk1U3dkaWzUM86LY+NeG26TgCM5Cmw9LxazcMOua2YHkFfDQEhomqAwL
	 txOgbxq8q7Zw8ru++pqu5lSFavbsXb2HdrGf5pGagCA33hIgNKEF0YWOJq/3g5/Qfj
	 21iNcWqXjZjfg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] firmware: qcom: scm: Allow QSEECOM on the Glymur QCB
Date: Mon, 21 Dec 2026 11:49:49 -0500
Message-ID: <20261221171316.1184659-74-sashal@kernel.org>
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

[ Upstream commit d745bbeb0f780d7e2dbe9a5ba08db3ee89eec8c0 ]

Add Glymur QCB board to the QSEECOM allowlist for enabling access to
efivars and uefi bootloader.

Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Link: https://patch.msgid.link/20260908-glymur-qcb-v3-3-c194c0219218@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d745bbeb0f78` to the checked-out Linux v7.3.6 tree.** It
adds one board ID to an existing driver. The main applicability question
is that v7.3.6 does not ship a Glymur QCB device tree. I compiled the
upstream QCB board description against this checkout’s own device-tree
includes and checked its root identifiers against the local allowlist.
The QCB went from no match to a match with the candidate applied. Both
Glymur boards already shipped by v7.3.6 continued to match. This
verifies the ID change. End-to-end EFI-variable access on physical QCB
hardware remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `firmware: qcom: scm`. The verb is
  “Allow.” The stated intent is to enable QSEECOM on the Glymur Qualcomm
  Compute Board.
- **1.2 Record:** The complete trailers are `Reviewed-by: Mukesh Ojha
  <mukesh.ojha@oss.qualcomm.com>`, `Reviewed-by: Dmitry Baryshkov
  <dmitry.baryshkov@oss.qualcomm.com>`, `Signed-off-by: Gopikrishna
  Garmidi <gopikrishna.garmidi@oss.qualcomm.com>`, the `Link:` below,
  and `Signed-off-by: Bjorn Andersson <andersson@kernel.org>`. There is
  no `Reported-by`, `Tested-by`, `Acked-by`, `Fixes`, or stable `Cc`
  trailer. [Commit’s Link
  trailer](https://patch.msgid.link/20260908-glymur-
  qcb-v3-3-c194c0219218@oss.qualcomm.com)
- **1.3 Record:** The author identifies EFI-variable and UEFI bootloader
  access as the purpose. The message gives no affected kernel version,
  crash, reproducer, or failed boot. The series cover reports that the
  board boots to a shell with its root filesystem on NVMe. [Series cover
  letter](https://patch.msgid.link/20260908-glymur-
  qcb-v3-0-c194c0219218@oss.qualcomm.com)
- **1.4 Record:** This is explicit hardware enablement. The concrete
  limitation is that the SCM driver skips QSEECOM registration when the
  QCB’s root identifiers do not match its allowlist.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/firmware/qcom/qcom_scm.c`, changes
  by **+1/−0**. The sole hunk adds an initializer to
  `qcom_scm_qseecom_allowlist[]`. No function changes.
- **2.2 Record:** Before the change, a QCB that passes the QSEECOM
  firmware-version query reaches the unmatched-machine branch, logs
  `qseecom: untested machine, skipping`, and returns success without
  registering the child device. With the new ID, the same board proceeds
  to `platform_device_alloc()` and `platform_device_add()` on the normal
  probe path. [Local QSEECOM initialization]( /home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_scm.c:2359)
- **2.3 Record:** The mechanism is a missing board-specific match. The
  QCB advertises `qcom,glymur-qcb` and `qcom,glymur`. Neither matches
  the existing CRD-specific entry, `qcom,glymur-crd`.
- **2.4 Record:** The string agrees exactly with the upstream board
  description. Regression risk is low and confined to machines
  advertising the new ID. The driver explains why board validation
  matters here: its QSEECOM implementation has limited support for re-
  entrant calls. [Allowlist and rationale](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_scm.c:2308)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the version query and skip behavior to
  `00b1248606ba`, first present in v6.7. Commit `f83b42705782` converted
  the root match to the current helper. Commit `87a1698cb806` added the
  distinct Glymur CRD. These establish the history of the gate; there is
  no identified QCB regression-introducing commit.
- **3.2 Record:** No `Fixes:` target was supplied. I inspected the
  original QSEECOM implementation and neighboring CRD addition instead.
- **3.3 Record:** Recent local SCM history includes comparable allowlist
  additions for the Asus Zenbook A16 (`ca8c96d3187a`) and Honor
  Magicbook Art 14 (`cfe9b47ef18b`). The candidate was patch 3 of a
  four-patch QCB bring-up series.
- **3.4 Record:** Gopikrishna Garmidi previously contributed the local
  Mahua CRD allowlist entry, `0ff62b7f1b35`. The checkout identifies
  Bjorn Andersson and Konrad Dybcio as maintainers for this file.
  Andersson signed the candidate.
- **3.5 Record:** The C change has no missing driver prerequisite. Its
  runtime input is a DT advertising the QCB ID. Companion commits
  `4368f1e36171` and `fab66eeb06b3` document that ID and supply the
  board DTS, respectively. An arm64 bootloader can supply the DTB
  independently of the kernel build. [arm64 boot
  protocol](/home/sasha/linux-
  cve/Documentation/arch/arm64/booting.rst:165)

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the upstream commit by patch ID. It
  found v1, v2, and v3, with v3 the latest revision found. The one-line
  SCM addition is identical across all three. Mukesh Ojha and Dmitry
  Baryshkov reviewed v1. I found no objection or stable nomination for
  the SCM change in the retrieved threads. [Original review
  thread](https://lore.kernel.org/linux-arm-msm/20260717-glymur-
  qcb-v1-3-aaf1cff84aab@oss.qualcomm.com/) · [v2
  posting](https://lkml.iu.edu/hypermail/linux/kernel/2608.1/02748.html)
  · [v3 posting](https://patch.msgid.link/20260908-glymur-
  qcb-v3-3-c194c0219218@oss.qualcomm.com)
- **4.2 Record:** `b4 dig -w` confirmed both local maintainers were
  recipients, together with the `linux-arm-msm`, `devicetree`, and
  `linux-kernel` lists. The two `Reviewed-by` trailers are supported by
  review replies.
- **4.3 Record:** The commit links to the submission. The archive search
  for the board and `efivars` returned series and pull-request
  correspondence. I found no separate user incident, affected-user
  count, or QCB EFI-variable test result.
- **4.4 Record:** The other patches document the board ID, document its
  embedded controller, and add its DTS. The v3 cover records a rebase
  and removal of an earlier series prerequisite after it landed in
  linux-next. The QSEECOM hunk itself references no symbol from those
  patches. [Series and change
  history](https://patch.msgid.link/20260908-glymur-
  qcb-v3-0-c194c0219218@oss.qualcomm.com)
- **4.5 Record:** I found no stable-specific technical discussion. The
  stable archive returned HTTP 404 for the exact subject, while a
  release-subject control query succeeded. That search cannot establish
  that no discussion exists.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The direct consumer
  of the changed table is `qcom_scm_qseecom_init()`.
- **5.2 Record:** Its caller is `qcom_scm_probe()`, the SCM platform-
  driver probe. The match occurs during device initialization. [Probe
  call site](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_scm.c:2945)
- **5.3 Record:** The initializer queries the firmware version, matches
  the live DT root, and registers the `qcom_qseecom` platform device.
  Its driver looks up `qcom.tz.uefisecapp` and registers an auxiliary
  client if the app is available. [Root matching](/home/sasha/linux-
  cve/drivers/of/base.c:488) · [Client registration](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_qseecom.c:36)
- **5.4 Record:** The auxiliary driver calls `efivars_register()` with
  the Qualcomm variable operations. Userspace can then access those
  operations through `efivarfs` when configured. The board match itself
  has no direct unprivileged syscall entry point in the traced path.
  [EFI registration](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_qseecom_uefisecapp.c:831) · [Kconfig
  description](/home/sasha/linux-cve/drivers/firmware/qcom/Kconfig:81)
- **5.5 Record:** The existing CRD and Zenbook entries use the same
  board-specific pattern. Both retained their positive matches in the
  before-and-after comparison.

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is `1a0388846138`, tagged **v7.3.6**. The SCM
  driver, QSEECOM allowlist, UEFI client, and Glymur SCM node exist
  here. The QCB entry, binding, DTS, and DTB Makefile target are absent.
  Both companion commits are outside `HEAD` ancestry. [Local Glymur SCM
  node](/home/sasha/linux-cve/arch/arm64/boot/dts/qcom/glymur.dtsi:402)
  · [Local DTB targets](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/Makefile:19)
- **6.2 Record:** `git apply --check --verbose` succeeded with a three-
  line offset and no edits required. As a separate compatibility check,
  I compiled the upstream QCB DTS against v7.3.6’s includes. The
  resulting DTB contains both the expected QCB root ID and the
  `qcom,scm` driver match. Compilation emitted duplicate-unit-address
  warnings in the shared Glymur DTSI.
- **6.3 Record:** A targeted local history search and inspection of the
  actual allowlist found no equivalent QCB entry or generic Glymur
  fallback. A static comparison using the compiled QCB root confirmed
  that only the candidate table matches it.

### Phase 7 — Subsystem

- **7.1 Record:** **Peripheral, platform-specific.** The affected
  component is Qualcomm SCM firmware support. The added entry selects
  one board.
- **7.2 Record:** The local Qualcomm firmware history is active. Its
  most recent 20 changes include PAS fixes, probe cleanup, and board-
  specific QSEECOM additions.

### Phase 8 — Impact and risk

- **8.1 Record:** The beneficiaries are Glymur QCB users booting with
  its identifying DTB and QSEECOM enabled. The arm64 defconfig enables
  both QSEECOM and its UEFI client. [arm64 defconfig](/home/sasha/linux-
  cve/arch/arm64/configs/defconfig:276)
- **8.2 Record:** The omission affects each applicable SCM probe after a
  successful version query. EFI-variable service also requires the
  secure application to be available. The trigger is deterministic and
  platform-specific.
- **8.3 Record:** **Medium functional severity on the QCB.** The
  omission suppresses this EFI-variable provider. The evidence supports
  a loss of firmware functionality. It establishes neither a kernel
  crash nor an inability to boot.
- **8.4 Record:** **Meaningful board-specific benefit, low regression
  risk.** The missing in-tree DTS limits who immediately benefits. The
  externally supplied DTB test shows why the entry is still usable by
  this kernel, and the firmware-version and application-presence checks
  continue to apply.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for inclusion is the exact board-ID match,
  existing local driver stack, clean application, two reviews, and
  verified match behavior. The limitations are the absent bundled QCB
  DTB and lack of an end-to-end hardware test. Deployment prevalence and
  the number of affected users are unknown.
- **9.2 Record:** The requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS for the ID change | The compiled
  board description matches the patched table. Both existing Glymur
  controls retain their matches. Hardware operation is unverified. |
  | Fixes a real user-facing limitation | PASS | The local code
  demonstrably skips registration for the QCB identifiers. |
  | Important crash, security, corruption, or deadlock fix | FAIL | The
  verified impact is missing board functionality. |
  | Small and contained | PASS | One initializer, one file, +1/−0. |
  | No new feature implementation or API | PASS | Reuses the existing
  QSEECOM and EFI-variable interfaces. |
  | Applies to this tree | PASS | The upstream hunk passes the local
  apply check. |

- **9.3 Record:** The applicable stable exception is **adding a device
  ID to an existing driver**. The local rules explicitly allow that
  category independently of the serious-bug criterion.
- **9.4 Record:** Include the single SCM entry in v7.3.6. A QCB DTB is
  required at boot, but the companion board-DTS commit is not a
  prerequisite for applying or using the driver change with a supplied
  DTB.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe HEAD`, the Makefile version, and `git rev-
parse HEAD`. A path-limited lookup on the older local `master` found no
candidate. An exact-subject, non-merge lookup located `d745bbeb0f78`;
its message and trailers match the supplied commit. |
| 2 | Read the upstream patch, numstat, parent table, and local
consumer. Confirmed one added initializer and the early-success path on
a machine mismatch. |
| 3 | Blamed the gate and adjacent entries, inspected the originating
commits, checked release ancestry, and read path-limited file, author,
and function histories. Ran `get_maintainer.pl` for the changed file. |
| 4 | Ran `b4 dig` by commit, then its revision, recipient, and mailbox
modes separately after the combined invocation was rejected. Read the
three revision threads. Direct archive web fetches failed, but `b4`
retrieved the correspondence and the v2 web archive was readable. The
general archive search returned 38 series or pull-request messages. The
stable-specific searches and control query are described in 4.5. |
| 5 | Semcode was unavailable. Used source searches and function bodies
to trace SCM probe, OF root matching, application discovery, auxiliary
probe, and EFI registration. A search including a nonexistent EFI
filename glob was repeated against the located Qualcomm source files. |
| 6 | Checked local bindings, DTS files, DTB targets, relevant history,
and companion-commit ancestry. Dry-ran the patch, applied it to a
scratch copy, compiled and decoded the QCB DTB, and compared root
identifiers against the before-and-after tables. The QCB changed from
unmatched to matched. CRD and Zenbook remained matched. |
| 7 | Read the most recent 20 path-limited Qualcomm firmware commits and
checked the local maintainer mapping. |
| 8 | Checked Kconfig dependencies, arm64 defaults, the SCM compatible,
probe return paths, and the secure-app lookup. The workspace’s current
`.config` has SCM disabled. No kernel or physical-board runtime test was
performed. |
| 9 | Compared the verified scope and behavior with the checked-out
stable rules. The recommendation relies on the device-ID exception and
demonstrated local applicability. |

**YES**

 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index 120b525ad82be..704d9034061bc 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2339,6 +2339,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "microsoft,romulus13", },
 	{ .compatible = "microsoft,romulus15", },
 	{ .compatible = "qcom,glymur-crd" },
+	{ .compatible = "qcom,glymur-qcb" },
 	{ .compatible = "qcom,hamoa-iot-evk" },
 	{ .compatible = "qcom,mahua-crd" },
 	{ .compatible = "qcom,purwa-iot-evk" },
-- 
2.53.0

