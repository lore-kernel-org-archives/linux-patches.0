Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874866;
	b=icExmm8SvBS/iYBIFjR8vLuGGG3lFIUYkuZ7Miwe5LGnQ62bir23oD0o17FtS8tD8ceo
	 siZLXp8CTOAb8FZFOaNX3Ra9V5F8XOflgLqxmSZHmjAasVhrg1cnszlsBbW86vUFM8dvn
	 B+e/0VoUNK4E/Bi0zVsoKkanEMZ78vTNd+dyJ82mIwfesqHRFghLqzU8GcrBm8DdusmLg
	 /3FAuAU46DPRw/XcYwnbas9GoMepKna6SFnVOJz8JsExRJK7qAZEmD4oqvvMAei/NbsAQ
	 Xk/eXTVuLMAxZ9FZim+nYu5s350IIQX3DmqxHBxqO1jBkWCQHQGWN4Q+ER1XP2w7qxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OFcXYzzUyox32GPxW9JneXX0C5Fa/tquoV/UhTmZxI4=;
	b=yb5o3J8NBZxFFcas3k4g/5DJv+38ont2T47MuSuOhYzsa6YQ4FfTJWlv9/wdLTWAOIwp
	 q6K8bgO62uoULObQaj14rl20YUiS3y1ix47whxyVtVv9geZLeWFDeqIbKlLP+jPsbO55j
	 cv3P8K0MjEom9yVTPHC6Hz6fkSbLFvju7p3pHUbERYti4w6E1yzl76wdG0hXxQd2uQlPN
	 4lJvDuaMmzl31NPUJqHJT1z1cbDMnOltbr+TTonVLbBwWPML5TQD/rGBNgixlQTt+OJnn
	 a63fkvmtuoA8IzWj4OoybuuXv0Gj/oz+WaQrgagn/+xSP92FP8LnJEWPhb8S/TmbRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjFPNNe5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025B06157C30;
	Mon, 21 Dec 2026 17:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjFPNNe5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5481F000DA;
	Mon, 21 Dec 2026 17:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874865;
	bh=OFcXYzzUyox32GPxW9JneXX0C5Fa/tquoV/UhTmZxI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CjFPNNe5C4Pw/8qkBxE1RZgOEu/J4g25z1afVOSTkoLuTZqb8CkD8YlIslrvUOVn7
	 yVKXbp8OoZ1jqTNvb7KLhniU3ZxsCJLz9z0KQVUqhktsBSLfy5FmWoJ+pVngtWrJcV
	 mhrRio27LAftvXBCmK4CFyTi1sU3GkUf3zLAeq2w3H1JNyFPxAG9tbSnjqBeQ9kL8+
	 Qst8YTxzVlXd7wI/phkQhPMYtpcEJWuY4TPRatfZxpCtuVFOU/VT0VqldXBBHD+XiT
	 osHdkW3Modisn3ClRu9Hxd5WO+n6tukTGDZkaabytLT/PIYCLH2l7o9v4cOD72OSqx
	 Fr64nYegO94sA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] firmware: qcom: scm: Allow QSEECOM on Asus Zenbook A14 (UX3407NA)
Date: Mon, 21 Dec 2026 12:03:41 -0500
Message-ID: <20261221171316.1184659-906-sashal@kernel.org>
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

From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

[ Upstream commit d3bacfccd82c974a541398a5ce310de7546b525f ]

In line with other Glymur-based machines, the Asus Zenbook A14
(UX3407NA) exposes EFI variables through the "uefisecapp". Add it to the
QSEECOM allowlist to enable this access.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Link: https://lore.kernel.org/r/20260915-zenbook-dts-v2-3-41de8669a7a8@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `87802d4dc485` to the checked-out Linux v7.3.6 tree.** Its
Qualcomm firmware driver already supports EFI variable access through
QSEECOM. The missing piece is one machine ID. I checked the UX3407NA’s
two device-tree compatible strings against the local allowlist. Neither
matches today. With the patch, exactly the board-specific string
matches. A retail UX3407NA owner independently confirmed that this
firmware path provided EFI variables on a 7.3-rc3-based kernel. [Local
allowlist](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_scm.c:2312)
· [Hardware report](https://lore.kernel.org/all/20261001055029.1960743-
1-zeroknots@protonmail.com/)

The qualification is that v7.3.6 does **not** ship the UX3407NA board
DTB. This backport benefits systems that supply a matching DTB at boot.
That is a supported arm64 boot arrangement, and the driver checks the
live device-tree root. The separate upstream board-description commit is
therefore not a prerequisite for the driver change. [arm64 boot
protocol](/home/sasha/linux-
cve/Documentation/arch/arm64/booting.rst:165) · [Root-node
matching](/home/sasha/linux-cve/drivers/of/base.c:488)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `firmware: qcom: scm`. Action `Allow`. The
  stated intent is to enable the existing QSEECOM interface on the Asus
  Zenbook A14 UX3407NA.
- **1.2 Record:** The complete trailers, in order, are `Reviewed-by:
  Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>`, `Signed-off-by:
  Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>`, `Reviewed-by:
  Abel Vesa <abel.vesa@oss.qualcomm.com>`, the `Link:` to v2 patch 3,
  and `Signed-off-by: Bjorn Andersson <andersson@kernel.org>`. There are
  no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailers.
  [Submission](https://lore.kernel.org/r/20260915-zenbook-
  dts-v2-3-41de8669a7a8@oss.qualcomm.com)
- **1.3 Record:** The author says the machine exposes EFI variables
  through `uefisecapp` and needs an allowlist entry to access them. The
  message gives no affected kernel version, crash trace, or reproduction
  procedure.
- **1.4 Record:** This is explicit hardware enablement. The concrete
  omission is a board ID in an existing driver.

## Phase 2 — Diff

- **2.1 Record:** One file, `drivers/firmware/qcom/qcom_scm.c`, with **1
  insertion and 0 deletions**. The only changed object is
  `qcom_scm_qseecom_allowlist[]`. No function body changes.
- **2.2 Record:** There is one hunk. On the normal SCM probe path, a
  successful QSEECOM version query is followed by the machine check.
  Before the change, the UX3407NA root matches neither entry and
  initialization returns success after logging `qseecom: untested
  machine, skipping`. With the new ID, initialization can proceed to
  register the QSEECOM device. [Probe logic](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_scm.c:2376)
- **2.3 Record:** The mechanism is an omitted device match. The existing
  QA and RA entries identify different Zenbook A14 variants. The Glymur
  reference-board entry is also board-specific and does not match the
  generic `qcom,glymur` string.
- **2.4 Record:** The new string agrees exactly with the upstream
  UX3407NA board description. Regression risk is low. The version check
  and secure-application lookup still run, and the patch adds no SoC-
  wide match. The driver’s documented limitation on re-entrant QSEECOM
  calls is the reason to keep the match this narrow. [Allowlist
  rationale](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_scm.c:2308)

## Phase 3 — Git history

- **3.1 Record:** Blame traced the two-stage validation to
  `00b1248606ba3`, first present in v6.7. Commit `56c8edc6eeaa1` added
  the adjacent QA and RA entries. The UX3407NA omission has no
  identifiable regression commit. Upstream introduced its board
  description separately in `7e38885d78f7b`.
- **3.2 Record:** There is no `Fixes:` target to investigate.
- **3.3 Record:** Local file history includes equivalent additions for
  the Glymur CRD (`87a1698cb8065`) and Zenbook A16 (`ca8c96d3187a1`).
  The candidate was patch 3 of a three-patch board series.
- **3.4 Record:** Local `MAINTAINERS` lists author Bjorn Andersson as a
  Qualcomm maintainer covering `drivers/firmware/qcom/`. His path-
  limited history includes another QSEECOM board-ID addition,
  `a31ad9339eff4`, and earlier `uefisecapp` support. [Maintainers
  entry](/home/sasha/linux-cve/MAINTAINERS:3432)
- **3.5 Record:** All driver-side dependencies exist locally. Series
  patches 1 and 2 document the compatible and build the board DTB.
  Neither introduces a symbol or interface used by patch 3. A matching
  DTB is a **runtime** requirement.

## Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` found an exact patch-ID match. It identified
  v1 from June 23 and v2 from September 15, 2026. The committed patch
  matches v2, the latest revision found. Dmitry reviewed v1 and Abel
  reviewed v2. I found no objection or stable nomination for the
  allowlist entry in either thread. [v1
  thread](https://lore.kernel.org/all/20260623-zenbook-
  dts-v1-3-3f80f680381d@oss.qualcomm.com/) · [v2
  thread](https://lore.kernel.org/all/20260915-zenbook-
  dts-v2-3-41de8669a7a8@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Qualcomm maintainers Bjorn
  Andersson and Konrad Dybcio were included, along with Abel Vesa,
  Dmitry Baryshkov, DT maintainers, `linux-arm-msm`, `devicetree`, and
  `linux-kernel`. The two reviewers recorded on this patch are Dmitry
  and Abel.
- **4.3 Record:** An independent owner measured a retail UX3407NA
  running BIOS `UX3407NA.315`. On a 7.3-rc3-based kernel,
  `qcom.tz.uefisecapp` was found as app ID 7 and provided EFI variables.
  The alternative QTEE UEFI service was absent on that firmware. This
  verifies the user-visible function on one machine. The report does not
  identify the exact patch hash or establish a broader affected-user
  count. [Hardware report](https://lore.kernel.org/all/20261001055029.19
  60743-1-zeroknots@protonmail.com/)
- **4.4 Record:** Patch 1 added the binding. Patch 2 added the board DTS
  and DTB build entry. Patch 3 added the SCM match. The cover letter
  identifies an eDP dependency for board bring-up. The SCM diff has no
  display dependency. [Series cover
  letter](https://lore.kernel.org/all/20260915-zenbook-
  dts-v2-0-41de8669a7a8@oss.qualcomm.com/)
- **4.5 Record:** Stable-list searches for `UX3407NA` and the QSEECOM
  subject found no matching discussion. A control search found the
  v7.3.6 announcement in the same archive.

## Phase 5 — Code semantics

- **5.1 Record:** No function changes. `qcom_scm_qseecom_init()`
  consumes the modified table.
- **5.2 Record:** The table has one executable use, in
  `qcom_scm_qseecom_init()`. Its caller is `qcom_scm_probe()`, the
  platform driver’s probe callback. The machine check runs during device
  initialization. [SCM probe call site](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_scm.c:2945)
- **5.3 Record:** Initialization calls `qcom_scm_qseecom_get_version()`
  and `of_machine_device_match()` before allocating and adding the
  `qcom_qseecom` platform device. Its driver looks up
  `qcom.tz.uefisecapp` and registers an auxiliary device when the
  application is present. [Client registration](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_qseecom.c:38)
- **5.4 Record:** The auxiliary driver’s `qcom_uefisecapp_probe()`
  registers EFI variable operations for reading, writing, and
  enumeration. Userspace can then use the existing `efivarfs` interface.
  An ordinary userspace request does not initiate the board match. [EFI
  operations](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_qseecom_uefisecapp.c:794) · [efivarfs
  operations](/home/sasha/linux-cve/fs/efivarfs/file.c:151)
- **5.5 Record:** The local Glymur CRD and Asus Zenbook A16 use the same
  per-machine pattern. Neither entry admits the UX3407NA.

## Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The local driver, allowlist, secure-app client, and
  Glymur SCM description are present. The local arm64 defconfig enables
  both QSEECOM options. The checkout lacks the UX3407NA entry, DTS, and
  DTB build target. [Configuration](/home/sasha/linux-
  cve/arch/arm64/configs/defconfig:276) · [Local Glymur DTB
  targets](/home/sasha/linux-cve/arch/arm64/boot/dts/qcom/Makefile:19)
- **6.2 Record:** `git apply --check --verbose` succeeded against the
  local file at a ten-line offset. No backport adjustment is needed.
- **6.3 Record:** Path-limited history and direct table inspection found
  no equivalent fix. Against the upstream board root, the current table
  produced zero matches and the proposed table produced exactly one,
  `asus,zenbook-a14-ux3407na`.

## Phase 7 — Subsystem context

- **7.1 Record:** Qualcomm platform firmware, **PERIPHERAL** in scope
  for this change. Only the identified machine gains a match.
- **7.2 Record:** The latest 20 local Qualcomm firmware commits show
  active maintenance, including SCM probe fixes, firmware memory-
  management work, and other machine-ID additions.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is UX3407NA users booting with
  a matching DTB and the QSEECOM EFI client enabled.
- **8.2 Record:** The trigger is deterministic at SCM probe after a
  successful QSEECOM version query. No timing window or unprivileged
  action is required.
- **8.3 Record:** **MEDIUM** severity. The user loses EFI variable
  access through the firmware interface verified on this model. Neither
  the patch nor the hardware report describes a crash, corruption, or
  security failure.
- **8.4 Record:** The benefit is concrete for affected machines, and the
  regression risk is low. A boot using only the DTBs shipped by this
  checkout cannot exercise the new entry. A boot supplying the UX3407NA
  DTB can use the existing driver without further SCM changes.

## Phase 9 — Stable decision

**9.1 Record:** The exact compatible match, independent hardware
evidence, two reviews, existing local driver, and clean application
favor backporting. The missing in-tree DTB limits coverage. I did not
verify a boot of this exact patched v7.3.6 checkout or establish which
DTB the hardware reporter used.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Exact board string, two
reviews, independent on-device confirmation of the EFI path, and a
build-success report for the exact upstream commit. [Build
report](https://lore.kernel.org/all/202610150930.M2ZkLsPE-
lkp@intel.com/) |
| 2. Fixes a real user issue | PASS | Local probe logic skips the model.
Retail hardware uses this interface for EFI variables. |
| 3. Severe crash, security, corruption, or deadlock | FAIL | The
established impact is loss of firmware functionality. The device-ID
exception applies independently. |
| 4. Small and contained | PASS | One added table entry in one file. |
| 5. No new feature or API | PASS | Reuses the existing firmware client
and EFI variable operations. |
| 6. Applies to this checkout | PASS | The unmodified patch passed `git
apply --check`. |

- **9.3 Record:** The applicable exception is **adding a device ID to an
  existing driver**. The local stable rules explicitly accept this
  category. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:16)
- **9.4 Record:** Backport the single SCM entry to v7.3.6. It enables a
  verified firmware service whenever the boot-supplied device tree
  identifies this model.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the Makefile version, `git describe HEAD`, and HEAD SHA. A
search of the local `master` ref found no candidate. A path-limited
search of `v7.4-rc1` located `87802d4dc485`. `git show` verified its
subject, body, author, and all five trailers. |
| 2 | Compared the supplied before/after Git blobs, then checked the
commit diff and numstat. Both showed the same single insertion. |
| 3 | Blamed the table and initialization code, checked release
ancestry, searched the file and author histories, read `MAINTAINERS`,
and inspected the binding and DTS commits. `git merge-base --is-
ancestor` confirmed that neither companion commit is in HEAD. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. The combined `-a -w` invocation was
rejected, so I ran each separately. Direct web access and some raw-
message requests failed, and `lei` could not allocate a temporary file.
Lore thread mboxes and public-inbox queries recovered the discussions,
hardware measurements, build report, and stable-list search results. |
| 5 | Semcode was unavailable. Used source searches and function bodies
to trace the SCM probe, live-root match, platform and auxiliary
registration, EFI operations, and `efivarfs` access. |
| 6 | Checked local DTS files, bindings, Makefile targets, config, and
path-limited history. Compared the actual board root with the local
table before and after the change. Verified the target file matched HEAD
and ran the read-only patch application check. |
| 7 | Read the local Qualcomm maintainer entry and the last 20 commits
under `drivers/firmware/qcom/`. |
| 8 | Cross-checked probe conditions against the driver, arm64 boot
documentation, and retail hardware report. Severity and risk are
assessments based on those findings. |
| 9 | Read the checked-out stable rules and verified upstream ancestry.
Initial sandbox startup failed because `/tmp` had exhausted its inodes.
The read-only repository checks succeeded on retry. Exact-checkout
hardware testing remains unverified. |

**YES**

 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index af8400e956c3d..120b525ad82be 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2312,6 +2312,7 @@ EXPORT_SYMBOL_GPL(qcom_scm_qseecom_app_send);
 static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "asus,vivobook-s15" },
 	{ .compatible = "asus,vivobook-s15-x1p4" },
+	{ .compatible = "asus,zenbook-a14-ux3407na" },
 	{ .compatible = "asus,zenbook-a14-ux3407qa" },
 	{ .compatible = "asus,zenbook-a14-ux3407ra" },
 	{ .compatible = "asus,zenbook-a16-ux3607oa" },
-- 
2.53.0

