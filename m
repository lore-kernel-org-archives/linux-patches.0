Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874361;
	b=bfrhts/UHo5ABAJBh3GyUf14b9If03Le8PKEhpz31clzTdZPPmJlBYT7onf0Jw7iwBG7
	 UtSQ5XAWSnVNHotnnZc1XTKBWTWH7ibWlVLYx2RQVEHjpx3bsi45wfX2W9LeXZjwn4pNG
	 dodf7et421PA7eM7QwXsey5EE0Sm18Hz+PANMRGJugDrN2ENVyUOG6rYWy5Yfb/u+/Tzq
	 XJFe7S9asbaBH2OQ+k2fHv4WcaymVvq7lJa2F4u9WNXNfBK+5ns3f28hTanmO9Ew+oTJ4
	 y21jNWmvxCLGnZsVoBCrR7cxRGRla2pvvU1B4TBZLxFS2JJDg+v69DtRwH4RIX3u12A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NVyjx2DpSSBGzBARfPewUch6jYRr9MLmq6j9q0uQG3E=;
	b=wMGnAFhg9JPrBOR96PJ+1Xpkg7TJGhjPfHmHOaSGqxh0Ck/mPJ8bmu8OVA+TL/OEHAej
	 yxGtVlr0uCkksioN7W75A0HVGodsGTxnBDUCcDPcrbvqqpsf1J3ZpPdRhSXsxNmPjiU2u
	 ZG1g6HFFBZssLbfjNp4qOcaW1I60HRVFLR6S4qrAZT1saM+hUtiUJEPLdsHp25CLAQrp7
	 1KLj5DoPrEtz8g467GL41Nqt5Wpr8GHMrUBCynANcUkAEqXNdbhQ+SB1HJo7vWxzedhyO
	 zehDfBJFGJU35dL0fNHOf64Rkd9ViR/bCwxf2a3ZopqpjvvgwuedVj0Qqra/rXrLlEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8pmNl5p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43814607BAA1;
	Mon, 21 Dec 2026 17:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8pmNl5p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B190D1F000D9;
	Mon, 21 Dec 2026 17:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874360;
	bh=NVyjx2DpSSBGzBARfPewUch6jYRr9MLmq6j9q0uQG3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G8pmNl5pDgqWG/bgcd912oMqqupIE8QhRp5EWyIBmbGtbY/UKFJ17jT6vQuyo60NA
	 RkHltly1Q5iOFuOtz+V8eDjDOSM0VDtAcbceUoqcG3C4pARPrLwc4Sr13FIYK5cvfH
	 v4yC5FHxiEhyGNAuXbT9Ulz3T6t/EEL1q/tSHNgeNNnCzChMZKOnGsMW4L4UJ6+L3A
	 MI6KW8IYTkZBUmi4TLKlBYwxPofHZmdnQijPbWL85ELu2IrnFQ6lC0VgU1bFWmqw/N
	 wsSrPuZBaYwd68wSDpJTtmK4ME9YTQkiKAlWZUGFB6JLLNXJ6yoNB4gEvkDY6kjry6
	 oV4UH5XjuAMKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vitalii Skorkin <nikroksm@mail.ru>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Erikas Bitovtas <xerikasxx@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] firmware: qcom: tzmem: disable SHM bridge for SM7125 platform
Date: Mon, 21 Dec 2026 11:58:55 -0500
Message-ID: <20261221171316.1184659-620-sashal@kernel.org>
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

From: Vitalii Skorkin <nikroksm@mail.ru>

[ Upstream commit e2467151dcab02a7b134eac32b74fb8267bc2a24 ]

Currently SHM bridge causes RCU stalls when booting. Disable it for
SM7125 until a fix is available.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
Link: https://patch.msgid.link/20260910-sm7125-samsung-v3-2-c467bea0fb9c@gmail.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e2467151dcab` to the checked-out v7.3.6 tree.** It addresses
a reported boot hang with one entry in an existing hardware quirk table.
This tree already ships two SM7125 device trees and enables SHM Bridge
in the arm64 defconfig. I verified that the patch applies cleanly and
that, with either board’s compiled device tree, the patched initializer
skips bridge enablement and returns success. That test verifies the
kernel’s decision path. I did not boot physical SM7125 hardware. [Boot-
hang report](https://lore.kernel.org/linux-arm-
msm/20260910-sm7125-samsung-v3-0-c467bea0fb9c@gmail.com/) · [Local quirk
table and initializer](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_tzmem.c:79)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `firmware: qcom: tzmem`. Action `disable`. The
intent is to disable SHM Bridge specifically for SM7125. |
| 1.2 Tags | In commit order‎ — `Signed-off-by: Vitalii Skorkin
<nikroksm@mail.ru>`, `Reviewed-by: Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com>`, `Acked-by: Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com>`, `Signed-off-by: Erikas Bitovtas
<xerikasxx@gmail.com>`, `Link: https://patch.msgid.link/20260910-sm7125-
samsung-v3-2-c467bea0fb9c@gmail.com`, `Signed-off-by: Bjorn Andersson
<andersson@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-
by`, or stable `Cc` trailer. |
| 1.3 Body | The author reports RCU stalls during boot with SHM Bridge
enabled. The added comment identifies RMTFS memory assignment as the
operation that hangs. The author proposes disabling the bridge until a
fix is available. The message gives no affected release, stack trace, or
explanation of the underlying firmware defect. |
| 1.4 Hidden fix | The fix is explicit. The cover letter describes a
boot hang observed during Samsung Galaxy A52/A72 bring-up. [Original
series](https://lore.kernel.org/linux-arm-
msm/20260910-sm7125-samsung-v3-0-c467bea0fb9c@gmail.com/) |

### Phase 2 — Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/firmware/qcom/qcom_tzmem.c`,
**+1/−0**. The only hunk adds `"qcom,sm7125"` to
`qcom_tzmem_blacklist[]`. No function body changes. |
| 2.2 Execution change | Previously the two local SM7125 board
compatibles fell through the list to `qcom_scm_shm_bridge_enable()`.
With the entry, `qcom_tzmem_init()` takes `notsupp`, returns zero, and
leaves `qcom_tzmem_using_shm_bridge` false. SCM probe can continue to
create its memory pool. [Initializer](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_tzmem.c:90) · [SCM
probe](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_scm.c:2862) |
| 2.3 Mechanism | Hardware/firmware workaround. The machine match
bypasses bridge enablement before the later RMTFS assignment. It uses
the same fallback as firmware reporting `-EOPNOTSUPP`. |
| 2.4 Quality and risk | The change is confined to one SoC compatible.
The trade-off is that all matching SM7125 systems forgo bridge-enforced
buffer registration, including any firmware revision on which it might
work. The local allocator already supports operating without that
registration. [Allocator modes](/home/sasha/linux-
cve/drivers/firmware/qcom/Kconfig:40) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `git blame` attributes the table, machine
check, and fallback to `f86c61498a573` (`firmware: qcom: tzmem: enable
SHM Bridge support`). Ancestry places it in the v6.11 merge window and
in local `HEAD`. Both local SM7125 board descriptions predate it. This
dates the kernel path that permits the failure. The first observed
failing boot is unknown. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. I verified the
bridge-introduction commit directly. |
| 3.3 File history | `3cc9a8cadaf66` added an SC7180 exception for an
RMTFS hang. `db3de3ff2611f` added an SM7150 exception for an RMTFS
reset. More recent changes address probe retry and one-time
initialization. The SM7125 change was patch 2/3 in a board series and is
independently applicable. |
| 3.4 Author | Vitalii Skorkin authored the quirk. The scoped author
history returned this candidate on its upstream lineage and no earlier
Qualcomm firmware commit by that author on local `HEAD`. The listed TZ
memory allocator maintainer is Bartosz Golaszewski, who acknowledged it.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:22634) |
| 3.5 Prerequisites | The table, lookup, fallback, and SM7125 compatible
all exist locally. The patch references no prerequisite commit or new
symbol. Neither Samsung device-tree patch is required. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the August v3
submission by patch ID. The commit links to its September resend. I
compared v1 on July 3, v2 on July 5, v3 on August 7, and the September
10 resend. All four quirk diffs have the upstream patch ID
`afd8f6947cbc`. The v1 replies contain the review and acknowledgment. I
found no objection, requested change, or stable nomination for this hunk
in the retrieved discussion. [August
submission](https://lore.kernel.org/linux-arm-
msm/20260807-sm7125-samsung-v3-2-ac0139e5c612@gmail.com/) · [September
resend](https://lore.kernel.org/linux-arm-
msm/20260910-sm7125-samsung-v3-2-c467bea0fb9c@gmail.com/) |
| 4.2 Reviewers | `b4 dig -w` showed allocator maintainer Bartosz
Golaszewski, Qualcomm maintainers Bjorn Andersson and Konrad Dybcio, and
the `linux-arm-msm`, `devicetree`, and `linux-kernel` lists among the
recipients. Dmitry Baryshkov supplied the review and Bartosz supplied
the acknowledgment. [Review reply](https://lore.kernel.org/all/mv66rmk4c
kke62zpz7wjbbzrxfumsjmvf5bpfr4al6zy35tg4f@45iknynh6rcd/) · [Maintainer a
cknowledgment](https://lore.kernel.org/all/CAMRc=MdgFa52SLZwmaNNfAvQqfAd
J_6y3k62FoMZ7z8qdzjydw@mail.gmail.com/) |
| 4.3 Bug report | The patch and cover letter are the direct SM7125
report. They describe boot stalls and a hang. The cover letter’s linked
SC7180 report is an analogous failure on another SoC. I found no SM7125
boot trace, measured failure rate, or independent affected-user count.
[SM7125 cover letter](https://lore.kernel.org/linux-arm-
msm/20260910-sm7125-samsung-v3-0-c467bea0fb9c@gmail.com/) |
| 4.4 Series | Patch 1 documents the Samsung board compatibles. Patch 3
adds the Samsung device trees. Patch 2 matches the existing SoC-level
compatible, which both local Xiaomi boards already supply. [Series and
changelog](https://lore-kernel.gnuweeb.org/linux-arm-
msm/20260910-sm7125-samsung-v3-0-c467bea0fb9c%40gmail.com/T/) |
| 4.5 Stable discussion | A stable-archive subject search for SM7125
returned no subject matching this quirk or the RMTFS hang. I found no
stable-specific technical objection. Some archive queries failed, so
this is a bounded search result. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Affected function | The table’s consumer is the SHM Bridge
implementation of `qcom_tzmem_init()`. The generic-mode implementation
is outside the changed conditional branch. |
| 5.2 Callers | The SCM platform driver’s `qcom_scm_probe()` calls
`qcom_tzmem_enable()`. Its `DO_ONCE_SLEEPABLE` callback,
`qcom_tzmem_do_init()`, calls `qcom_tzmem_init()`. This is device-probe
initialization. [Enable path](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_tzmem.c:509) |
| 5.3 Callees | `of_machine_is_compatible()` checks the root device-tree
compatible list. On a miss, the initializer reaches
`qcom_scm_shm_bridge_enable()`, which checks firmware call availability
and issues the SCM call. On a table match, initialization succeeds
without issuing that call. [Root matching](/home/sasha/linux-
cve/drivers/of/base.c:439) · [Firmware call](/home/sasha/linux-
cve/drivers/firmware/qcom/qcom_scm.c:1908) |
| 5.4 Reachability | The local Xiaomi common DTS defines a `qcom,rmtfs-
mem` region with `qcom,vmid`. When its platform driver probes and SCM is
available, `qcom_rmtfs_mem_probe()` calls `qcom_scm_assign_mem()`. That
function allocates a TZ buffer and invokes the secure assignment
operation. The reported path requires no userspace syscall. [Board
memory region](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi:102) · [RMTFS
probe](/home/sasha/linux-cve/drivers/soc/qcom/rmtfs_mem.c:254) · [SCM
assignment](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_scm.c:1355)
|
| 5.5 Similar cases | The local table explicitly records an RMTFS
assignment hang on SC7180 and resets on SDM845, SM7150, and SM8150. Each
uses the same machine-level fallback. [Local quirk
entries](/home/sasha/linux-cve/drivers/firmware/qcom/qcom_tzmem.c:80) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local exposure | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. Both `curtana` and `joyeuse` have root compatible
`qcom,sm7125`. Neither matches an existing quirk. Although `sm7125.dtsi`
includes `sc7180.dtsi`, the existing `qcom,sc7180` entry does not match
either compiled board root. [Curtana DTS](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/sm7125-xiaomi-curtana.dts:12) · [Joyeuse
DTS](/home/sasha/linux-cve/arch/arm64/boot/dts/qcom/sm7125-xiaomi-
joyeuse.dts:12) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check --index`
succeeded against the checkout. I also applied the original diff to a
temporary copy for testing. No adjustment is needed. |
| 6.3 Equivalent fix | The local history search found the neighboring
platform fixes. Inspection and the pre-patch test confirmed that both
SM7125 boards still reach bridge enablement. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, platform-specific.** The Qualcomm
TrustZone memory allocator supplies buffers for SCM firmware calls,
including memory ownership assignment. |
| 7.2 Activity | The latest 20 local Qualcomm firmware commits include
SCM probe, cleanup, retry, and allocator fixes. The machine-matching
fallback has persisted since `f86c61498a573`. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | SM7125 systems using SHM Bridge mode. The local arm64
defconfig selects `CONFIG_QCOM_TZMEM_MODE_SHMBRIDGE=y` and builds the
RMTFS memory driver as a module. [Bridge config](/home/sasha/linux-
cve/arch/arm64/configs/defconfig:275) · [RMTFS
config](/home/sasha/linux-cve/arch/arm64/configs/defconfig:1659) |
| 8.2 Trigger | Boot-time driver initialization with the bridge enabled
and RMTFS memory assignment reached. The trace through the local code
establishes reachability. The report gives no frequency, and I found no
direct unprivileged trigger. |
| 8.3 Severity | **CRITICAL on affected systems.** The series reports a
boot hang accompanied by RCU stalls. The user-visible failure is loss of
boot progress. [Boot
report](https://lkml.iu.edu/hypermail/linux/kernel/2608.0/13380.html) |
| 8.4 Benefit versus risk | **High benefit, low backport risk.**
Avoiding a boot hang warrants disabling bridge registration on the
affected SoC. The test confirmed that an existing quirk, an unlisted
machine, and firmware returning `-EOPNOTSUPP` retain their respective
behavior. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** documented boot hang, reachable local path,
matching boards already shipped, existing fallback, maintainer
acknowledgment, clean application, and a passing before/after logic
test. **Against or unresolved:** the workaround covers the entire SoC.
Firmware-revision coverage, failure frequency, and physical boot results
on the local Xiaomi boards are unverified. |
| 9.2 Stable criteria | **1. Correct and tested — PASS** for the
decision logic, with hardware verification outstanding. **2. Real user-
affecting bug — PASS** on the bring-up report. **3. Important issue —
PASS** for a boot hang. **4. Small and contained — PASS** at +1/−0 in
one table. **5. No new feature or API — PASS. 6. Applies locally —
PASS** by indexed apply check. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | Hardware/firmware quirk for an existing platform. |
| 9.4 Decision basis | The local tree exposes the affected path. The
one-line change selects its existing fallback and can be backported
independently. |

### Verification

- **Phase 1.** Located the upstream non-merge commit by exact subject
  and path. `git show` confirmed the author, body, six trailers, and
  absence of a hardware test trailer.
- **Phase 2.** `git show --numstat --patch` confirmed one addition and
  no deletions. Read the local initializer, bridge create/delete guards,
  pool allocation, and allocator Kconfig to verify fallback behavior and
  its trade-off.
- **Phase 3.** Ran line-limited `git blame`, path-limited file and
  author histories, and `git merge-base --is-ancestor`. Verified that
  `f86c61498a573` is absent from v6.10 ancestry and present at v6.11-rc1
  and local `HEAD`. Read the SC7180 and SM7150 quirk commits and checked
  maintainer roles.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Examined the
  archived series and replies and compared all four posted diffs with
  `git patch-id --stable`. Direct web fetches failed, including HTTP 403
  responses, but `b4` retrieved the mail. Some narrow stable queries
  returned HTTP 404. The broader stable subject search succeeded and
  found no matching quirk subject.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  source inspection to trace SCM probe, the one-time initializer, root
  matching, RMTFS probe, and secure memory assignment. Followed the DTS
  include chain to verify the SCM and RMTFS nodes.
- **Phase 6.** `git describe HEAD`, the Makefile, and `make -s
  kernelversion` agreed on v7.3.6. The indexed apply check passed.
  Compiled both local Xiaomi DTBs and exercised the original and patched
  initializer against their root compatibles using libfdt and a stubbed
  firmware call. For **each board**, bridge-enable calls went from **one
  to zero**, the active flag went from **true to false**, and
  initialization returned **zero both times**.
- **Phase 7.** Checked `MAINTAINERS` and the latest 20 path-limited
  commits under `drivers/firmware/qcom/` for ownership and recent
  subsystem changes.
- **Phase 8.** Checked arm64 defconfig, the board VMID property, and
  RMTFS probe conditions. The logic test also passed for the existing
  SM7150 quirk, an unlisted compatible, and an unsupported firmware
  response. **Unverified:** physical boot outcome on v7.3.6, exact
  secure-firmware fault, affected firmware revisions, and incidence.
- **Phase 9.** Compared the verified upstream diff, reported hang, local
  applicability, and test results against the checkout’s stable rules.
  The recommendation rests on the reported hardware failure and verified
  local behavior.

**YES**

 drivers/firmware/qcom/qcom_tzmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_tzmem.c b/drivers/firmware/qcom/qcom_tzmem.c
index 4ba798fe01af1..e1d944d0eb63f 100644
--- a/drivers/firmware/qcom/qcom_tzmem.c
+++ b/drivers/firmware/qcom/qcom_tzmem.c
@@ -82,6 +82,7 @@ static const char *const qcom_tzmem_blacklist[] = {
 	"qcom,sc8180x",
 	"qcom,sdm670", /* failure in GPU firmware loading */
 	"qcom,sdm845", /* reset in rmtfs memory assignment */
+	"qcom,sm7125", /* hang in rmtfs memory assignment */
 	"qcom,sm7150", /* reset in rmtfs memory assignment */
 	"qcom,sm8150", /* reset in rmtfs memory assignment */
 	NULL
-- 
2.53.0

