Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874446;
	b=vhqDPRPIpRdL8CfI5SQ07Me9yCC6ZsKYGu1Hx5fIiOAHj9q0bKiDE3H1Wtp2iJL4cmKQ
	 8SPaZt9PJmz84ALwC8zhO0BdPWZ6PZDGvngwah2WwRznGNuENlypW2kvc6cHpVeGufjBo
	 702eLZYff3t7iLj1gijWnNThoS0p2oCxNCQyEnDtemZvx2xRDyAB6mIQRHO5zwC7LPvVO
	 q73DP5gI6MACY10XuIDD3IdvZeelZCzN+ydUJB1Vdkl++kwJAO3ZE5avffMaBG+ersItk
	 ymuFopAdS3GTv4oGcyWfeHM3I2c9tmJZ5p7dWHuL6GEnxPEH0BL4c5P2i5fy3h7xzHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gnDC04vDNG+APJVbXib1vVQFfLbZGw+NTmskrlA4e50=;
	b=rVYwpvYztN+VPjoqt1vKoI0lyWmqPVC1+DxEvIkHVfrcpWwd2On+WFurfi6jyqD0epIb
	 WfE9YHc3dDABtq02NbYv5XauYqh3G3qL/NBN4+2mFGND+2cAtWg13EBIalvevXTiOUa9G
	 azJnjllECAdcxNWZPKPEhOnlkJCjXOX2dcqdMr/moKTThq7Asykue/mzrPjXHWw27g8lW
	 yghRJrPAiClQBPfb433RiLeXRGJwiappFi8CxKT7IidYt8gFK5xiDg/x6Y6JZzrbp3pr+
	 UJE07JcVx1r3okhjmYD/BRqJhFTjTMkkAag+c/ke43RZZRXRPgClZP0Jd58HcaJl/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaAvyMa6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FB56118497;
	Mon, 21 Dec 2026 17:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaAvyMa6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85791F000DB;
	Mon, 21 Dec 2026 17:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874446;
	bh=gnDC04vDNG+APJVbXib1vVQFfLbZGw+NTmskrlA4e50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LaAvyMa60sfnmq7Zq1TOZfGq52NhX0cQGprSQhFrgQBS1PrCy13k7sAOgc+ThHGvX
	 XsyjrQQd6qNtesls8flEazIkzmKZNMvshKTDfXDfpPRaGtfdXdP1ppy4f21rYmP4pZ
	 BwKgN4njm1bl8swXBfAcLVXADfgiUrc998mhIPfokuE+ID0dNfNtRIOjH6YFZ0Ub5G
	 5MmbkK7NznTNGH/O8E4lTAVAmzJ8WB0kcuHrjHFprGdCRzC3B8ei3HN3G/zcGOX64d
	 Kbc70KErkdTkRWXFnHpCumSWWzKP3VAXXQrjvB/NDzbfTfgHYbehDNpb+/i6Y3dfTX
	 rQpsKgQreHyOA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] usb: typec: mux: ps883x: support TYPEC_DP_STATE_F
Date: Mon, 21 Dec 2026 11:59:43 -0500
Message-ID: <20261221171316.1184659-668-sashal@kernel.org>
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

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

[ Upstream commit 42411ff1a7bbd1da609cdc18c0f2c43cd39d2b31 ]

Several docks, including the Lenovo 40B0 and SSK SC220, still send the
legacy TYPEC_DP_STATE_F mode request (deprecated since DisplayPort Alt
Mode spec version 1.0b).

Group it with TYPEC_DP_STATE_D.

Assisted-by: Grok(xAI):4.6
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Link: https://patch.msgid.link/20260922-ps883x-disable-usb4-v5-1-02c0414978e6@oldschoolsolutions.biz
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I have all the evidence I need; writing up the analysis.

## Analysis: usb: typec: mux: ps883x: support TYPEC_DP_STATE_F (upstream
42411ff1a7bbd, in v7.4-rc1)

**Local tree:** v7.3.6 (`Makefile` 7.3.6).

### Phase 1: Commit message forensics
- **1.1** Subsystem: `usb: typec: mux: ps883x` (Parade PS8830/PS8833
  Type-C retimer). Verb: "support". The patch makes the retimer handle
  the DP pin assignment F request that some docks still send.
- **1.2** Tags: `Assisted-by: Grok(xAI):4.6`, `Acked-by: Heikki
  Krogerus` (Type-C subsystem maintainer), author SoB Jens Glathe,
  `Link:` to the v5 1/3 posting, SoB Greg Kroah-Hartman. The patch
  itself has no Fixes:, Reported-by: or Tested-by:. The v5 cover letter
  was Cc'd to `stable@vger.kernel.org`.
- **1.3** Body: several docks (Lenovo 40B0, SSK SC220) still request the
  legacy DP Alt Mode pin assignment F, which was deprecated after spec
  v1.0b. The cover letter gives the symptom: on X1E80100/X1P42100
  laptops with this retimer, these docks on a plain Type-C cable "often
  results in working USB but no DisplayPort output".
- **1.4** This is a hidden bug fix and a hardware-compatibility fix.
  Real hardware sends a valid request that the driver ignores.

### Phase 2: Diff analysis
- **2.1** One file, +1 line, in `ps883x_set()`. A surgical change.
- **2.2** Before: `TYPEC_DP_STATE_F` fell into `default: /* MODE_E */`.
  Only `DP_CONNECTED | HPD_LEVEL` got programmed: no
  `DP_SINK_REQUESTED`, no `PIN_ASSIGNMENT_C_D`, no `USB_3_1_CONNECTED`.
  After: F is handled like D (DP plus USB3), so it gets USB3 in cfg0 and
  the DP sink and pin-assignment bits in cfg1.
- **2.3** Category: hardware workaround / logic fix. In this tree
  `drivers/phy/qualcomm/phy-qcom-qmp-combo.c:4827-4828` already groups
  `TYPEC_DP_STATE_D` with `TYPEC_DP_STATE_F` (DP+USB). So for pin F the
  PHY was set up for DP+USB while the retimer in front of it was not set
  up for DP sink or USB3. That mismatch is why there is no display
  output.
- **2.4** The fix follows the same D+F grouping used by fsa4480,
  nb7vpq904m, ptn36502 and wcd939x in this tree. It only changes
  behaviour for `STATE_F`, which did not work before. The regression
  risk is very low.

### Phase 3: Git history
- **3.1** The driver was added in 257a087c8b520 (v6.15 cycle). The
  switch statement in its current form comes from 6bebd9b77726a ("Rework
  ps883x_set()") and from b229b22b0a945 ("Fix DP+USB3 configuration",
  v7.2-rc3, Cc stable). b229b22b0a945 is in this tree.
- **3.2** No Fixes: tag. STATE_F has never been handled since the driver
  was added.
- **3.3** This is 1/3 of a series. 2/3 (d9eadbba6663a, settle delay) and
  3/3 (647f31f34d401, reject USB4 on X1E) are separate changes. Patch 1
  does not need them: it only adds a case label.
- **3.4** The author is a regular contributor on X1E platforms and
  tested the earlier b229b22b0a945.
- **3.5** No dependencies. The pre-image blob in the patch
  (`64e0a61b776a1`) is identical to
  `HEAD:drivers/usb/typec/mux/ps883x.c`.

### Phase 4: Mailing list
- **4.1** v5 thread `20260922-ps883x-disable-
  usb4-v5-0-02c0414978e6@oldschoolsolutions.biz`; revisions v1 (5
  patches) through v5.
  - In v2, Konrad Dybcio objected to the broader version, which also
    grouped E with C. He noted that E must not set `PIN_ASSIGNMENT_C_D`,
    and was unsure whether F should ("possibly").
  - The author cut the patch down to the F→D line only and said he
    tested that on hardware.
  - Heikki acked v3, v4 and v5. No NAKs.
- **4.2** Recipients: Heikki, Greg, Abel Vesa, Bjorn Andersson, Konrad
  Dybcio, Sebastian Reichel, linux-usb, linux-arm-msm and stable.
- **4.3** User reports: the Lenovo 40B0 and SSK SC220 docks, plus David
  Gilbert's testing on a Zenbook A14 (his Tested-by is on other patches
  in the series).
- **4.4** The series patches are independent of each other.
- **4.5** The stable list has no discussion beyond the cover-letter Cc.

### Phase 5: Semantic analysis
- `ps883x_set()` is called through `typec_retimer_set()`. On X1E,
  `drivers/soc/qcom/pmic_glink_altmode.c:495` sets `mode =
  pin_assignment - DPAM_HPD_A`. `DPAM_HPD_F` therefore becomes
  `TYPEC_MODAL_STATE(5)` = `TYPEC_DP_STATE_F`, which is passed to the
  retimer at line 204. Plugging in a dock that requests pin F reaches
  this path directly.
- Sibling mux drivers all treat F like D.

### Phase 6: Local tree
- The buggy code is present, and 15 arm64 DTS files in this tree use
  ps8830/ps8833.
- The patch applies cleanly (`git apply --check` passed, and the blob
  matches).
- No other fix for STATE_F is in the tree.

### Phase 7: Subsystem
- USB Type-C retimer on Snapdragon X Elite/X Plus laptops. Peripheral,
  but these are widely sold consumer laptops. The driver is actively
  maintained.

### Phase 8: Impact and risk
- **Affected users:** X1E/X1P laptops with PS883x retimers that use
  docks requesting pin F.
- **Trigger:** plugging in such a dock. It is deterministic, not a race.
- **Failure mode:** no external display, and USB3 lanes not configured
  on the retimer. MEDIUM severity (functional hardware breakage, no
  crash).
- **Benefit:** medium, because it makes real docks work.
- **Risk:** very low. One case label, only reached for a state that was
  already broken, matching the PHY and sibling drivers.

### Phase 9: Synthesis
**For backporting:**
- Fixes real hardware (named docks) on shipping laptops.
- One line, matches how the QMP combo PHY and four sibling mux drivers
  handle F.
- Acked by the Type-C maintainer, and the series was Cc'd to stable.
- Applies cleanly here; the code is in 7.3.y.

**Against:**
- Not a crash or security issue.
- Konrad was unsure whether `PIN_ASSIGNMENT_C_D` is right for F. The
  author tested the final form on hardware, but the commit carries no
  formal Tested-by.

**Stable rules:**
1. Obviously correct and tested: PASS (author tested; the change mirrors
   existing drivers).
2. Fixes a real bug: PASS (named docks give no DP output).
3. Important issue: PASS (marginal; a hardware-enablement quirk class).
4. Small and contained: PASS (+1 line).
5. No new features or APIs: PASS (handles an existing enum value).
6. Applies to this tree: PASS.

**Exception category:** hardware quirk/workaround for non-compliant
(legacy) devices.

### Verification
- [Phase 1] Read the commit message and tags in `/home/sasha/linux`
  42411ff1a7bbd. The patch has only an Acked-by; the cover letter Cc'd
  stable.
- [Phase 2] Read `ps883x_set()` in the local tree: STATE_F hits
  `default`, which sets only DP_CONNECTED|HPD_LEVEL.
- [Phase 2] `phy-qcom-qmp-combo.c:4827-4828` treats D and F together.
  fsa4480.c:106, nb7vpq904m.c:208, ptn36502.c:151 and
  wcd939x-usbss.c:263 all group F with D.
- [Phase 3] `git describe --contains`: driver 257a087c8b520 (2025, v6.15
  cycle); b229b22b0a945 (v7.2-rc3) is in this tree; the upstream commit
  is in v7.4-rc1.
- [Phase 3] `git rev-parse HEAD:drivers/usb/typec/mux/ps883x.c` =
  64e0a61b776a1, which matches the patch's pre-image.
- [Phase 4] Read v1–v5 threads with `lei q`: Konrad's v2 review, the
  author's reduced and tested v3, and Heikki's acks on v3/v4/v5. No
  NAKs.
- [Phase 4] Stable list search found no specific discussion of this
  patch.
- [Phase 5] `pmic_glink_altmode.c:495,198-204`: firmware pin assignment
  F becomes TYPEC_DP_STATE_F, which is passed to `typec_retimer_set()`.
- [Phase 6] `git apply --check` succeeded. 15 DTS files in this tree
  reference ps8830/ps8833.
- UNVERIFIED: whether `CONN_STATUS_1_DP_PIN_ASSIGNMENT_C_D` is the exact
  register setting the PS883x datasheet wants for pin F. I relied on the
  author's hardware testing and the maintainer's ack.

This is a one-line fix for real docks that get no display output on X1E
laptops. It matches how the PHY and the sibling mux drivers already
handle pin F, it applies cleanly to this tree, and it can only change
behaviour for a state that was already broken.

**YES**

 drivers/usb/typec/mux/ps883x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 64e0a61b776a1..a5696aef054ee 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -207,6 +207,7 @@ static int ps883x_set(struct ps883x_retimer *retimer, struct typec_retimer_state
 
 			switch (state->mode)  {
 			case TYPEC_DP_STATE_D:
+			case TYPEC_DP_STATE_F:
 				cfg0 |= CONN_STATUS_0_USB_3_1_CONNECTED;
 				fallthrough;
 			case TYPEC_DP_STATE_C:
-- 
2.53.0

