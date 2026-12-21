Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874743;
	b=czN4HdOYueqlFNs80dtDXPSHQrRN1NwGvXiW0MPX65qC0yIpvonOtfvk5GWa3knNoEFJ
	 y+U3XvsK6bMXNmnHQV3a/6QO/66fY8G94wiy0IaRms5mxbOUDKMfXkzuXrPWrEJlZ6zfi
	 J7PlEnXdOIzN2/2XdYJYxJ85gfSuAwwt6uzenbtoYDjFjsESDx7VhHUf9WyqZzPA02zME
	 22RrWdPGSXbs49jaxXwgWKSFOhC09qqvkIgCvaaewRznNcxPjPk191S1YG/+J5/p5Lmo2
	 0ax3PxF/sGDcqBls+sKTUmwBNtNNOzjTex97yN82UC5+yiWD2E1+X1woZRqSHuiZu5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=B/F07xAgk+aozuK6D5xaHxnAlKBNAPE2rAqazvcotDU=;
	b=cjIvQ6OILZKG9P/14KJXf6U42oAdPq0OFXc5fjoTwAV+YKA9K5xuYzjsAk3sXZ7Q+K11
	 IbYvHTreEpe8L8nCPlyPG1rSLyrZGZRinCMjiJYfmhzcjQttmROEsEkpIgZQvUCHnAicD
	 ZpvaC605+NOYFRbEJvr6A+w5qtx9fjz3n3Ia4QbkJHVwG+EZStC5Ka9Cq7ip1xVjzY8Dw
	 f8TdwtYRlFHV4be6UAfIngB72KsNfDjdirPzQ+AFSgXwOypUGx5Zs4YnxEYpdIq0Nb8Eh
	 yBXgDZA2w+GK65RRgEvpiH+2kwPE/32+IgkarEr9ygZVssdESFGTX+31pU3XLhYPOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqNUiM8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E38760B83FA;
	Mon, 21 Dec 2026 17:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqNUiM8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD24C1F000DA;
	Mon, 21 Dec 2026 17:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874743;
	bh=B/F07xAgk+aozuK6D5xaHxnAlKBNAPE2rAqazvcotDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JqNUiM8aaLpXnl1cgIXBEBLkOaQKuPzNh4wGKpsusKP/nXiz9wbKLBftwdJGWIh2p
	 BCrZnPtcftUpGjMJ0xKJl9TuN9YOopszYWXOnYdA7mxmhGTO1Aank7xCfy9mMI2p01
	 hAUCkxAdWX03X12mpLvynaypclx98zSPSPUXYabMDilBZmEK1mRoRHfIOlpCz8CHqt
	 3X7d+PHG0q7aZtwmcV58KbPcfAiKArq5bhwOBbFtmeQ9DZ5mNKnENrhara7ZW5QmrX
	 sM78mlqJpgjetCddqnirenQYuB0uFZjeoDOVm3VxpM077KpGEhalHs0maFte0s53oO
	 P9nYf+08RqRgA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	heiko@sntech.de,
	linux-scsi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] scsi: ufs: rockchip: Improve RX noise immunity
Date: Mon, 21 Dec 2026 12:02:31 -0500
Message-ID: <20261221171316.1184659-836-sashal@kernel.org>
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

From: Shawn Lin <shawn.lin@rock-chips.com>

[ Upstream commit c84374cf4d2cb0c6efff91f7a37e85656cbbd593 ]

Program VND_RX_SAVE_DET_CTRL for each RX lane to raise the receiver's
tolerance against short transients on the incoming signal, as recommended
by the Rockchip PHY team.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
Link: https://patch.msgid.link/20261029151030.1.I61cd43e660b146e49d4380a754e936270e5fb6a1@changeid
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c84374cf4d2c` to the checked-out Linux v7.3.6 tree.** Its
RK3576 UFS driver omits a per-lane receiver setting recommended by
Rockchip’s PHY team. The exact register, lane selectors, and value also
appear in the RK3576 U-Boot driver. The Linux patch applies unchanged,
and I cross-compiled the patched driver for arm64. The evidence supports
a hardware reliability workaround. Its effect on field failure rates
remains unmeasured. [Original submission](https://patch.msgid.link/20261
029151030.1.I61cd43e660b146e49d4380a754e936270e5fb6a1@changeid) ·
[U-Boot driver](https://raw.githubusercontent.com/u-boot/u-
boot/v2026.01/drivers/ufs/ufs-rockchip.c)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `scsi: ufs: rockchip`. Action `Improve`. The
  stated intent is to increase the receiver’s tolerance to short
  transients on the incoming UFS signal.
- **1.2 Record:** All three trailers are `Signed-off-by: Shawn Lin
  <shawn.lin@rock-chips.com>`, the `Link:` to the original submission,
  and `Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>`.
  There are no reporter, tester, reviewer, acknowledgement, `Fixes:`, or
  stable trailers.
  [Commit](https://git.kernel.org/mkp/scsi/c/c84374cf4d2c) · [Link trail
  er](https://patch.msgid.link/20261029151030.1.I61cd43e660b146e49d4380a
  754e936270e5fb6a1@changeid)
- **1.3 Record:** Lin identifies the electrical condition and attributes
  the remedy to the Rockchip PHY team. The message gives no affected
  kernel version, error log, reproduction procedure, or observed I/O
  failure.
- **1.4 Record:** “Improve” describes a hardware workaround here. The
  patch programs a specific receiver attribute that the existing PHY
  initialization omits. It makes no throughput claim.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/ufs/host/ufs-rockchip.c`, one
  insertion, zero deletions. The sole hunk changes
  `ufs_rockchip_rk3576_phy_init()`. [Local initialization
  code](/home/sasha/linux-cve/drivers/ufs/host/ufs-rockchip.c:60)
- **2.2 Record:** Previously, each lane’s RX setup ended after
  programming `VND_RX_POWER_SAVING_CTRL`. The patch then writes `0x18`
  to `VND_RX_SAVE_DET_CTRL`, while vendor PHY configuration is enabled.
  The existing two-iteration loop selects RX lanes `0x4` and `0x5`.
  [Lane and register definitions](/home/sasha/linux-
  cve/drivers/ufs/host/ufs-rockchip.h:15)
- **2.3 Record:** The mechanism is RK3576 receiver configuration. The
  driver leaves vendor attribute `0x1e` unprogrammed in this sequence.
  The added local DME command supplies the vendor-recommended value on
  both lanes.
- **2.4 Record:** The placement, lane addressing, and value agree with
  the existing loop and the U-Boot implementation. The added call
  follows its neighbors in ignoring the return value. A failed write is
  logged by the DME helper, and this initializer continues. That limits
  assurance that the setting took effect on a particular device. [DME
  error handling](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:4342)
  · [U-Boot implementation](https://www.mail-
  archive.com/u-boot@lists.denx.de/msg556758.html)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the loop and adjacent RX writes to
  `d3cbe455d6eb`, Shawn Lin’s initial Rockchip UFS driver. Ancestry
  checks place its first mainline release at **v6.15** and confirm it is
  an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. The original driver and
  its omission are independently identifiable from blame and file
  history.
- **3.3 Record:** Local file history includes controller-reset
  sequencing (`b0ee72db9132`), a GPIOLIB build fix (`cda5f23eed84`), and
  an include cleanup (`8ad1ddc50d15`). The RX loop still blames to the
  initial driver. The candidate is standalone.
- **3.4 Record:** Lin authored the initial driver and subsequent reset,
  clock-return-value, and GPIOLIB fixes. That establishes direct
  experience with this driver. Petersen is listed as a SCSI maintainer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:24586)
- **3.5 Record:** The register definition, lane selectors, DME helper,
  and configuration sequence are all present. The local driver source
  and header match the candidate’s parent byte-for-byte. No prerequisite
  backport is needed.

### Phase 4 — Mailing lists and hardware evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found one
  revision, submitted October 29, 2026. The three-message thread
  contains Lin’s patch and two replies from Petersen confirming
  application to the SCSI fixes tree. It contains no requested change,
  objection, stable nomination, or hardware test result. [Original
  thread](https://lore.kernel.org/linux-scsi/20261029151030.1.I61cd43e66
  0b146e49d4380a754e936270e5fb6a1@changeid/T/)
- **4.2 Record:** The submission went to SCSI maintainers James
  Bottomley and Martin Petersen. Rockchip maintainer Heiko Stuebner,
  `linux-rockchip`, and `linux-scsi` were copied. Petersen replied. The
  other recipients supplied no review in the retrieved thread. [Archived
  correspondence](/tmp/rockchip-ufs-review-Tw9w84LJ/thread.mbox)
- **4.3 Record:** The `Link:` leads to the patch. Searches found no
  separate incident report establishing an affected-user count or a
  particular failure. There is hardware precedent: the published base of
  a U-Boot series contains the exact write, and Alexey Charkov reported
  testing UFS boot on a NanoPi M5 with a Biwin UFS module. That
  establishes compatibility evidence for this setting on RK3576. The
  report gives no before-and-after noise measurement. [U-Boot test-base
  source](https://raw.githubusercontent.com/u-boot/u-
  boot/6cdd7597a2fbfc1572c1b0af23d3daf1cefa2de7/drivers/ufs/ufs-
  rockchip.c) · [Board test report](https://lists.denx.de/pipermail/u-
  boot/2026-January/607134.html)
- **4.4 Record:** `b4 dig -a` found a single v1 patch. The maintainer’s
  final reply identifies it as `[1/1]`. No companion Linux patch is
  required.
- **4.5 Record:** Stable-archive queries for the exact subject and
  register returned no matches. Broader Rockchip/UFS/noise terms
  returned release and review traffic. I found no stable-specific
  technical objection or nomination.

### Phase 5 — Code semantics

- **5.1 Record:** `ufs_rockchip_rk3576_phy_init()` is the only modified
  function.
- **5.2 Record:** The RK3576 variant registers it as
  `.phy_initialization`. `ufs_rockchip_hce_enable_notify()` invokes that
  callback on `POST_CHANGE` after DME reset and enable succeed.
  [Callback invocation](/home/sasha/linux-cve/drivers/ufs/host/ufs-
  rockchip.c:36) · [Variant registration](/home/sasha/linux-
  cve/drivers/ufs/host/ufs-rockchip.c:232)
- **5.3 Record:** `ufshcd_dme_set()` selects a normal, local attribute
  write. `ufshcd_dme_set_attr()` constructs `UIC_CMD_DME_SET` and sends
  it through `ufshcd_send_uic_cmd()`. The initializer subsequently
  performs its existing PHY MMIO writes, delays, and link setup. [DME
  wrapper](/home/sasha/linux-cve/include/ufs/ufshcd.h:1584) · [Command
  implementation](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:4342)
- **5.4 Record:** The verified path runs from Rockchip platform probe
  through `ufshcd_pltfrm_init()`, `ufshcd_init()`, host-controller
  enable, and the `POST_CHANGE` callback. Host reset-and-restore also
  re-enables the controller. The write therefore runs during bring-up
  and reinitialization. I found no direct unprivileged entry point to
  this initializer. [Platform initialization](/home/sasha/linux-
  cve/drivers/ufs/host/ufshcd-pltfrm.c:695) · [Controller enable during
  probe](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:11350) · [Reset
  and restore](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:8262)
- **5.5 Record:** Neighboring RX attributes use the same per-lane
  pattern. Searching the local UFS code found `VND_RX_SAVE_DET_CTRL`
  only in the Rockchip header. The exact programming precedent is in
  U-Boot.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned `v7.3.6`,
  commit `1a0388846138`. The local initializer has the original two-lane
  configuration and omits the candidate write. [Local RX
  loop](/home/sasha/linux-cve/drivers/ufs/host/ufs-rockchip.c:77)
- **6.2 Record:** `git apply --check --verbose` passed unchanged. I
  applied the patch to a temporary copy of this revision and cross-
  compiled `drivers/ufs/host/ufs-rockchip.o` with arm64 defconfig and
  `CONFIG_SCSI_UFS_ROCKCHIP=y`. The patched source hash matches the
  upstream postimage. [Compiled arm64 object](/tmp/rockchip-ufs-review-
  Tw9w84LJ/build/drivers/ufs/host/ufs-rockchip.o)
- **6.3 Record:** The register-name history contains only its original
  definition on this tree. The local source, file history, and parent-
  blob comparison show no equivalent fix in the driver.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by platform reach. The change is
  confined to the host driver matched by `rockchip,rk3576-ufshc`. It
  configures the storage link on that hardware. [Device
  match](/home/sasha/linux-cve/drivers/ufs/host/ufs-rockchip.c:240)
- **7.2 Record:** UFS is actively maintained. The last 20 local UFS
  changes include November 2026 core and host fixes. The Rockchip source
  has seven commits in local history, and its RX loop still dates to the
  initial driver.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are those running the Rockchip UFS
  driver on a matching RK3576 controller. The local ROCK 4D and NanoPi
  M5 device trees both enable that controller. [Driver
  Kconfig](/home/sasha/linux-cve/drivers/ufs/host/Kconfig:147) · [ROCK
  4D](/home/sasha/linux-
  cve/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts:840) · [NanoPi
  M5](/home/sasha/linux-
  cve/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts:946)
- **8.2 Record:** The setting is programmed on successful PHY
  initialization. Its intended benefit arises when the incoming signal
  has a short transient. The frequency of those transients and any
  ability of unprivileged software to induce them are unverified.
- **8.3 Record:** **MEDIUM** as a maintenance assessment for reduced
  noise tolerance on a storage receiver. Field severity is unknown. The
  sources establish no attributable I/O error, outage, crash, or data
  corruption.
- **8.4 Record:** **Moderate, platform-specific benefit; low regression
  risk.** The PHY team identifies the condition and remedy, the matching
  hardware has prior use of the value, and the backport adds two local
  commands during initialization. The principal uncertainty is the size
  of the improvement in service.

### Phase 9 — Stable rules and decision

- **9.1 Record:** In favor are the vendor’s specific recommendation,
  prior RK3576 use of the exact setting, correct placement in the local
  driver, clean application, and a successful arm64 build. The
  limitations are the unchecked DME return and the absence of Linux
  hardware measurements quantifying the benefit.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Register, selectors,
  placement, and value agree with RK3576 precedent. The patched Linux
  object builds. Hardware compatibility evidence comes from U-Boot. |
  | Fixes a real hardware issue | PASS | Rockchip identifies short-
  transient susceptibility and specifies the receiver setting for it. |
  | Important enough for stable | PASS | The local rules explicitly
  include hardware quirks. This one addresses storage-link reliability
  on supported boards. |
  | Small and contained | PASS | One inserted statement in one SoC-
  specific initializer. |
  | No new feature or API | PASS | Uses the existing driver, attribute
  definition, and command interface. |
  | Applies to this checkout | PASS | Identical preimage, clean apply,
  matching postimage, and successful target-object build. |

- **9.3 Record:** The applicable exception is a **hardware-specific PHY
  workaround** for an existing controller.
- **9.4 Record:** The technical case supports applying the patch
  unchanged to v7.3.6. The vendor recommendation and prior use of the
  exact setting justify the narrow change without relying on an
  unverified claim of data loss.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact non-merge commit with a path-limited subject
search. `git show` verified the author, body, and three trailers. |
| 2 | `git show --numstat --patch`, parent-source inspection, and header
lookup verified the single insertion, configuration window, two
selectors, and register address. |
| 3 | `git blame -L 58,89`, path-limited file and author logs,
`MAINTAINERS`, and `git merge-base --is-ancestor` established authorship
and history. The introducing commit is absent from v6.14 and present in
v6.15-rc1, v6.15, and local `HEAD`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read all three
messages. This b4 version rejected combining `-w` and `-m`, so I reran
them separately. Direct archive-page fetches failed, but b4 retrieved
the thread and the lore mailbox searches succeeded. Checked the U-Boot
release source, the board test’s stated base, and the test report. |
| 5 | Semcode was unavailable. `git grep` and source inspection traced
the variant callback, probe and reset callers, DME command, error
handling, and neighboring writes. |
| 6 | Checked the release tag, Makefile, source blobs, register history,
and clean application. The first isolated build lacked an x86 syscall
table used by kernel build preparation. After restoring that file from
the same `HEAD`, the arm64 object built. `file`, `objdump`, and the
source hash verified the architecture, compiled attribute/value, and
upstream postimage. |
| 7 | Read the device match, Kconfig, and the last 20 path-limited UFS
commits to establish scope and activity. |
| 8 | Checked board DT enablement and the initialization path against
the vendor explanation and U-Boot evidence. **Unverified:** transient
frequency, before-and-after Linux error rates, and field failure
severity. |
| 9 | Read the checked-out stable rules and checked mainline ancestry,
scope, applicability, and test evidence against all six criteria. |

**YES**

 drivers/ufs/host/ufs-rockchip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ufs/host/ufs-rockchip.c b/drivers/ufs/host/ufs-rockchip.c
index bac68f238e1c4..87308c9b1070c 100644
--- a/drivers/ufs/host/ufs-rockchip.c
+++ b/drivers/ufs/host/ufs-rockchip.c
@@ -82,6 +82,7 @@ static int ufs_rockchip_rk3576_phy_init(struct ufs_hba *hba)
 		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_PVALUE2, SEL_RX_LANE0 + i), 0x02);
 		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_OPTION, SEL_RX_LANE0 + i), 0xf6);
 		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_POWER_SAVING_CTRL, SEL_RX_LANE0 + i), 0x69);
+		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_SAVE_DET_CTRL, SEL_RX_LANE0 + i), 0x18);
 	}
 
 	/* disable the mphy DME_SET cfg */
-- 
2.53.0

