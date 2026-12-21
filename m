Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873829;
	b=vJHDdBjD1YxTm/E1QeD+aOlCFRdTDtWur4m0pNJyw8WziDHOILcRjyMJjxNVZEhl0pZG
	 38XhaGOup/lVpD95zEGM6epaH5T3I9G9KPvGZIcLoPKZqs7DISsLjKnp8FowAa1l41kjP
	 LpQyKv+Uj1han1FzXzwA+F5CUJ/gB8dRwWOCClC3YTjJmRHdKzeJzVyTBvOyXYjM7Lz4A
	 d41V6FfzgwUwRg1GIuHnmALjHgG1SsKjOCxvuAAAsjvB8N67YzLrY8MZ1IGiTE21DkdeX
	 rLqkoek8aIJpI0VQJbbScOowSpY/O09PGWBAjA9qZYVTb1izncZDNs4aZbqRk+x8QvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LCUDARBbcA34YY9YVNnprMUiFxNJU3twhj9p9PeiX0k=;
	b=bDsFv27znRfpyvZ+rWwh0eJsniuewUILl3+hWGDvI37isg/hN3v17If6VsyfAGw4Q4n8
	 XjFh/CpuKZYZ3JsRiyUHIh5eyIKVuQQA7RISrBDaVHtVysmylGdIdv0lkRw6ZkGBXGe9L
	 gCI1/wIymFjZKhA/+8ypfHzvk1LuQFXpqoz6FvK4w2gu58371ZlgVNOgj9Oh0AXKTzIaG
	 zprKaV/6LzONzSB0z1vWHgdCs9ARTUycW5StPOER2w6oPtbpw9ExHM/IGi5BGgc+NQO5c
	 Yap+A0GR8PpZ3NkFH0DrKcwynqD+xqyRsTnwe0nztJBbTNjH6PsQyVUssmZvUS/QITg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ImmCsEz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EAA60A2611;
	Mon, 21 Dec 2026 17:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImmCsEz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41ED1F000DA;
	Mon, 21 Dec 2026 17:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873828;
	bh=LCUDARBbcA34YY9YVNnprMUiFxNJU3twhj9p9PeiX0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ImmCsEz/TWSXdPe4B4i2cMyYfreCk4wXDQ8hEEJZyGjmVL3FPtlBZJVDL07QwMHYW
	 GUnFbXtEpZk/QZH/qeve68PV7gyI4uHDdOgQpMnbig2poLXRDikKX3ydEoEh2u7dfZ
	 OBS/wIGd45oeF+V8ii45ZqfFUE1TkmTKZ7DRUaACY8lF+u4PJnEJEFZMC0GaO5elsW
	 BiLdKwarwD1U9er/CN0K0VQ+YAbWhmoQ/gK+pGaELdUdi3JyLK9EoXkchyiSM1zZzx
	 OZpNdnBXUxahuz+0/2M4F4xyhNaV0dfxHeEi5U7fZv0YMkud3JbJF90fNR6vjNuGUx
	 Rja2d++zOSXpQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] soc: qcom: rpmh-rsc: Update CMD_MSGID_LEN to 4 bytes for read request
Date: Mon, 21 Dec 2026 11:54:19 -0500
Message-ID: <20261221171316.1184659-344-sashal@kernel.org>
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

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

[ Upstream commit 7990c024226030b7ecf424f8ed8bd0f1aca22e17 ]

Newer SoC like hawi with RSC version v4.5 support 4 byte message read
request instead of default 8 byte on older SoCs. The write request
continues to be 8 bytes.

The CMD_MSGID_LEN field is [3:0] bits. Describe the length bits as a
GENMASK() and use FIELD_PREP() when programming 4-byte or 8-byte message
length.

Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> #Hawi
Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Link: https://patch.msgid.link/20261007-rsc_read-v3-1-7501c014fb37@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out 7.3.6 tree. Hawi is
already supported here, and RPMH reads on its RSC v4.5 controller are
programmed with the wrong message length. The hardware tester reported
that the SoC does not boot without this change. Older RSC versions and
all writes keep the existing 8-byte length.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [soc: qcom: rpmh-rsc] [Update] [program a 4-byte
`CMD_MSGID_LEN` for read requests on RSC v4.5 and newer, while writes
and older controllers stay at 8 bytes].

**Step 1.2.** Record:
- Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> on Hawi
- Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
- Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
- Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
- Link: https://patch.msgid.link/20261007-rsc_read-v3-1-
  7501c014fb37@oss.qualcomm.com
- Signed-off-by: Bjorn Andersson <andersson@kernel.org> (Qualcomm
  maintainer)
- No Fixes:, Reported-by:, or Cc: stable tag. That absence is expected
  for this review.
- The pipeline trailer on the local object was ignored.

**Step 1.3.** Record: RSC v4.5, used by Hawi, expects a 4-byte read
message. The driver always programmed 8 bytes, which is correct for
older SoCs and for writes. `CMD_MSGID_LEN` is bits [3:0]; the patch
turns that into a `GENMASK()` and uses `FIELD_PREP()` for 4 or 8. The v3
note says patch 2 of the earlier series was dropped and this change is
unchanged and standalone. Mukesh Ojha replied on the v3 thread: without
this patch, Hawi does not boot.

**Step 1.4.** Record: This is a hardware protocol fix, not a disguised
cleanup. The `GENMASK()`/`FIELD_PREP()` change is how the length field
is written correctly.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/soc/qcom/rpmh-rsc.c` only. About +11/−3.
Functions touched: the `CMD_MSGID_LEN` macro and `__tcs_buffer_write()`.
Single-file surgical change. `CMD_MSGID_LEN` is not used anywhere else.

**Step 2.2.** Record:
- Before: `#define CMD_MSGID_LEN 8`, then `cmd_msgid = 8`, then OR in
  response-required and write bits. Every command, read or write, got
  length 8 in bits [3:0].
- After: `cmd_msgid` starts at 0 or `CMD_MSGID_RESP_REQ`. Reads on
  `major > 4` or `(major == 4 && minor >= 5)` get `FIELD_PREP(GENMASK(3,
  0), 4)`. Every other command gets `FIELD_PREP(..., 8)`. Writes still
  set `CMD_MSGID_WRITE`.
- `FIELD_PREP(GENMASK(3, 0), 8)` is 8. `CMD_MSGID_RESP_REQ` is bit 8 and
  `CMD_MSGID_WRITE` is bit 16, so they do not overlap the length field.
  Older controllers and all writes keep the previous msgid bits.

**Step 2.3.** Record: Hardware protocol / quirk. The length field was a
hardcoded value. On RSC v4.5+ reads it must be 4. The fix selects that
length from the version already read in `rpmh_rsc_probe()`.

**Step 2.4.** Record: Obviously correct for the stated hardware rule,
and limited to one field in one function. Regression risk on existing
SoCs is low because non-v4.5 traffic still encodes length 8. The version
check treats every future major version above 4 the same way; that
matches the author's description of the new format.

## Phase 3: Git history

**Step 3.1.** Record: In tag `v7.3.6`, `__tcs_buffer_write()` still does
`u32 cmd_msgid = CMD_MSGID_LEN` with `#define CMD_MSGID_LEN 8`. Read
support and the version registers are already there. `drv->ver.major`
and `drv->ver.minor` are filled from `RSC_DRV_ID` in probe. Minor-
version support came from `88704a0cd7190` (2023). RSC v4 register
support came from `84684c57c9cd4` (2025). Both are ancestors of
`v7.3.6`.

**Step 3.2.** Record: No Fixes: tag. The behavior dates from the
original length constant; it became wrong for Hawi once RSC v4.5 reads
were exercised. Read support itself is `edbafe65eef2b` (7 Aug 2026, “Add
support to read back resource settings”), which is an ancestor of
`v7.3.6`.

**Step 3.3.** Record: Recent rpmh-rsc history in this tree includes the
read-support commit, RSC v3/v4 work, and PM-notifier devres conversion.
None of those is a prerequisite missing from this tree. v3 of the series
dropped the companion “Skip read requests on unsupported platforms”
patch and a cover letter. That second patch is not in this tree and is
not required for this change.

**Step 3.4.** Record: Maulik Shah wrote both the read API and this
length fix. Konrad Dybcio and Abel Vesa reviewed it. Bjorn Andersson
applied it.

**Step 3.5.** Record: The patch uses `msg->is_read`, `drv->ver.major`,
`drv->ver.minor`, and `linux/bitfield.h`. All of those exist in
`v7.3.6`. It applies on its own. Upstream object
`7990c024226030b7ecf424f8ed8bd0f1aca22e17` is not an ancestor of
`v7.3.6` or of `HEAD`.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` matched upstream `7990c0242260` to https:
//patch.msgid.link/20261007-rsc_read-v3-1-7501c014fb37@oss.qualcomm.com.
Evolution: v1 → v2 (length expressed with `FIELD_PREP()`) → v3 (patch 2
dropped, patch 1 unchanged). v3 is what was applied. No NAKs. Konrad and
Abel sent Reviewed-by. Bjorn applied it as `[1/1]`. Mukesh Ojha, who
tested it on Hawi, wrote that without this patch Hawi does not boot.

**Step 4.2.** Record: Recipients included Bjorn Andersson, Konrad
Dybcio, Dmitry Baryshkov, Kamal Wadhwa, Mark Brown, `linux-arm-msm`, and
`linux-kernel`. The subsystem maintainer applied it.

**Step 4.3.** Record: No separate bugzilla or syzbot report. The failure
report is the on-hardware test: Hawi does not boot if reads use an
8-byte msgid length.

**Step 4.4.** Record: v2 also had “Skip read requests on unsupported
platforms”. The author deferred it. This commit does not depend on it.

**Step 4.5.** Record: The thread asks for the fix so Hawi can boot.
There is no discussion of a reason to keep it out of stable. It was
submitted 7 Oct 2026 and applied 13 Oct 2026, after the 7.3 release
branch, which is why `v7.3.6` (23 Nov 2026) does not contain it.

## Phase 5: Code paths

**Step 5.1.** Record: `__tcs_buffer_write()` is the only function
changed.

**Step 5.2.** Record: Callers in `rpmh-rsc.c` are `rpmh_rsc_send_data()`
(active transfers, including reads) and `rpmh_rsc_write_ctrl_data()`
(sleep/wake programming). `rpmh_rsc_send_data()` waits indefinitely for
a free TCS. The TCS is released from the completion IRQ in
`tcs_tx_done()`. A read that the hardware does not complete leaves that
TCS allocated.

**Step 5.3.** Record: The function writes `RSC_DRV_CMD_MSGID`,
`CMD_ADDR`, and, for writes only, `CMD_DATA`, then updates `CMD_ENABLE`.

**Step 5.4.** Record: `rpmh_read()` sets `is_read` and calls into
`rpmh_rsc_send_data()`. Callers on the boot path in this tree:
- `rpmh_regulator_determine_initial_mode()` from
  `rpmh_regulator_probe()`, plus voltage and mode readback
- `qcom_icc_bcm_get_bw()` from `qcom_icc_rpmh` probe, once per BCM

Both are reachable on a normal Hawi boot. `rpmh_read()` waits up to 10
seconds (`RPMH_TIMEOUT_MS`). If the completion IRQ never arrives, later
active RPMH traffic can block forever in `wait_event_lock_irq()` inside
`rpmh_rsc_send_data()`. That matches the reported boot failure. The
hardware’s refusal of an 8-byte read is the tester’s report; the
indefinite TCS wait is what the code does if completion never comes.

**Step 5.5.** Record: `CMD_MSGID_LEN` has no other users. Sleep/wake
writes go through the same function with `is_read` clear, so they stay
at length 8.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is Linux 7.3.6 (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`; `git describe` is
`v7.3.6-9106-gd1461b6bd0c5b`). The buggy assignment is in
`v7.3.6:drivers/soc/qcom/rpmh-rsc.c`. Hawi is already in that tag
(`qcom,hawi-rpmhpd` from `596ca99cf04f3`, plus clock, pinctrl,
interconnect, LLCC, and other Hawi drivers). Regulator readback
(`09d99ff7fc3c8`) is also in `v7.3.6`. The bug is in this tree; the fix
is not in the `v7.3.6` tag.

**Step 6.2.** Record: The `v7.3.6` function matches the patch context
(`cmd_msgid = CMD_MSGID_LEN`, the same surrounding write of
msgid/addr/data). It applies cleanly. `linux/bitfield.h` is a core
header.

**Step 6.3.** Record: No other fix for this length is in `v7.3.6`. `git
log --grep='Skip read requests' -- drivers/soc/qcom/rpmh-rsc.c` is
empty.

## Phase 7: Subsystem

**Step 7.1.** Record: `drivers/soc/qcom/` RPMH RSC. Important, not core:
every Qualcomm platform that uses RPMh for regulators, clocks, power
domains, and interconnect. The behavior change is only Hawi / RSC v4.5+.

**Step 7.2.** Record: The driver is mature (versioned register maps back
to v2.7) and still actively updated for new SoCs. Hawi support landed in
this series before 7.3.6; the read-length fix did not.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific. Hawi, and any other RSC with
major > 4 or major == 4 and minor >= 5. Other Qualcomm SoCs keep the
8-byte encoding.

**Step 8.2.** Record: Triggered on boot, when the regulator and
interconnect drivers issue `rpmh_read()`. Not a userspace-triggered
security bug. It happens on every boot of the affected hardware.

**Step 8.3.** Record: Failure mode is failure to boot the SoC, as
reported by the Hawi tester. Severity is critical for that platform. A
malformed read that never completes holds a TCS, and
`rpmh_rsc_send_data()` waits forever for a free one, so later RPMH votes
(power, clocks, bandwidth) can stall.

**Step 8.4.** Record: Benefit is high: Hawi is already enabled in this
tree and does not boot correctly. Risk is very low: one file, the old
length is preserved for every command that is not a v4.5+ read, and the
change was tested on that hardware.

## Phase 9: Synthesis

**Step 9.1.** For: real boot failure on hardware this tree already
supports; tested on Hawi; reviewed by Konrad Dybcio and Abel Vesa;
applied by the Qualcomm maintainer; tiny and behavior-preserving for
older RSC versions; all prerequisites (`is_read`,
`ver.major`/`ver.minor`, read API, Hawi drivers) are in `v7.3.6`.
Against: none that hold up. The deferred “skip reads” patch is a
separate change, not a dependency. Unresolved: no public programming
manual was checked; the length rule comes from the author and the Hawi
test.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Hardware test on Hawi, two
   reviewers, maintainer applied it. Old msgid bits are unchanged.
2. Fixes a real bug that affects users? PASS. Hawi does not boot with
   the 8-byte read length.
3. Important issue? PASS. Boot failure on a supported SoC.
4. Small and contained? PASS. One function, well under 100 lines.
5. No new features or APIs? PASS. Corrects an existing register field.
6. Can apply to this tree? PASS. `v7.3.6` context matches, and the
   symbols the patch uses are already present.

**Step 9.3.** Record: This is a hardware workaround for RSC v4.5+ read
commands, in a driver that already exists here. It is also a functional
boot fix, not a new driver or a new API.

**Step 9.4.** The 7.3.6 tree has Hawi and the RPMH read path, and it
still programs every read as 8 bytes. That is the bug this commit fixes,
and the fix is small enough to take.

Verification:
- [Phase 1] Parsed the message: Tested-by on Hawi, Reviewed-by Konrad
  Dybcio and Abel Vesa, Link to the v3 msgid, maintainer SOB. No Fixes:
  or Cc: stable.
- [Phase 2] Diff is only `drivers/soc/qcom/rpmh-rsc.c`: `CMD_MSGID_LEN`
  becomes `GENMASK(3, 0)`; reads on RSC >= 4.5 use length 4; everything
  else uses length 8. `FIELD_PREP` of 8 into bits [3:0] equals the old
  constant. Grep shows no other `CMD_MSGID_LEN` users.
- [Phase 3] `v7.3.6` still has `#define CMD_MSGID_LEN 8` and `cmd_msgid
  = CMD_MSGID_LEN`. `ver.major`/`ver.minor` are set in probe.
  `edbafe65eef2b`, `84684c57c9cd4`, and `88704a0cd7190` are ancestors of
  `v7.3.6`. Upstream `7990c0242260` is not an ancestor of `v7.3.6` or
  `HEAD`.
- [Phase 4] `b4 dig -c 7990c0242260` found the v3 thread. v2→v3 dropped
  the unrelated skip-read patch. Mukesh Ojha: without this, Hawi does
  not boot. Konrad and Abel Reviewed-by. Bjorn applied it as 1/1. `b4
  dig -w` shows Bjorn, Konrad, linux-arm-msm, and linux-kernel were on
  the patch.
- [Phase 5] `__tcs_buffer_write()` is called from `rpmh_rsc_send_data()`
  and `rpmh_rsc_write_ctrl_data()`. `rpmh_read()` callers are the RPMH
  regulator probe/readback path and `qcom_icc_bcm_get_bw()` during
  interconnect probe. `rpmh_rsc_send_data()` waits indefinitely for a
  free TCS; release happens only in `tcs_tx_done()`.
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  Makefile is 7.3.6. `git grep qcom,hawi v7.3.6` shows Hawi drivers,
  including `rpmhpd.c`. `596ca99cf04f3` and `09d99ff7fc3c8` are
  ancestors of `v7.3.6`. No earlier length fix in this file.
- [Phase 8] Failure mode from the Hawi tester is failure to boot. The
  kernel side of a non-completing read is a TCS held until the IRQ, then
  an indefinite wait. Severity is critical for that platform and
  unchanged for older ones.
- UNVERIFIED: The RSC v4.5 programming manual was not read. The 4-byte
  requirement and the boot failure rest on the author’s description and
  the on-hardware test, not on a datasheet check.

**YES**

 drivers/soc/qcom/rpmh-rsc.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/qcom/rpmh-rsc.c b/drivers/soc/qcom/rpmh-rsc.c
index f881af35ecfc5..1fb3a6d35eba7 100644
--- a/drivers/soc/qcom/rpmh-rsc.c
+++ b/drivers/soc/qcom/rpmh-rsc.c
@@ -7,6 +7,7 @@
 #define pr_fmt(fmt) "%s " fmt, KBUILD_MODNAME
 
 #include <linux/atomic.h>
+#include <linux/bitfield.h>
 #include <linux/cpu_pm.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
@@ -86,7 +87,7 @@ enum {
 #define TCS_AMC_MODE_TRIGGER		BIT(24)
 
 /* TCS CMD register bit mask */
-#define CMD_MSGID_LEN			8
+#define CMD_MSGID_LEN			GENMASK(3, 0)
 #define CMD_MSGID_RESP_REQ		BIT(8)
 #define CMD_MSGID_WRITE			BIT(16)
 #define CMD_STATUS_ISSUED		BIT(8)
@@ -499,13 +500,20 @@ static void __tcs_buffer_write(struct rsc_drv *drv, int tcs_id, int cmd_id,
 			       const struct tcs_request *msg)
 {
 	u32 msgid;
-	u32 cmd_msgid = CMD_MSGID_LEN;
+	u32 cmd_msgid;
 	u32 cmd_enable = 0;
 	struct tcs_cmd *cmd;
 	int i, j;
 
 	/* Convert all commands to RR when the request has wait_for_compl set */
-	cmd_msgid |= msg->wait_for_compl ? CMD_MSGID_RESP_REQ : 0;
+	cmd_msgid = msg->wait_for_compl ? CMD_MSGID_RESP_REQ : 0;
+
+	if (msg->is_read && (drv->ver.major > 4 ||
+			     (drv->ver.major == 4 && drv->ver.minor >= 5)))
+		cmd_msgid |= FIELD_PREP(CMD_MSGID_LEN, 4);
+	else
+		cmd_msgid |= FIELD_PREP(CMD_MSGID_LEN, 8);
+
 	if (!msg->is_read)
 		cmd_msgid |= CMD_MSGID_WRITE;
 
-- 
2.53.0

