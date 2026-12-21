Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874716;
	b=oFCxe8dRBargciqHWmb1fDnVlwNN9WMjF9qcJ29ra1yIKTm0y547G439ULY8u7FExscH
	 JdsCG1/PnRrA72E4L3ylft5Wjz63IvpT/MVOuI6BsfDADF3tdKCnhPKk0P1QfJzbEWpsv
	 wmuzLKxQqquym4maX5SxlK8k1F1qTCSeoWduHT6J1YwAluJ/sVEfeZkq0Cfn7dSG9jbY4
	 HKXR9NEQZ5uioYXgNJuMsrrvf7DlKz5rt7h0v9ciKvjKCd3NljdX+9ELv2KnVu62hmbRr
	 7Pxp5R9qN9fhO5T5osdYSUIhtvgjhD3zcm2ENGXrHXhiOupKYGgwJw78Yc+vr3cYsFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4M062C4BpuzC6CgyKt4XyBRRmjYsVNWvdHengN+kIa0=;
	b=EJHFeFH/imgpNzHA+EIrUhU2EnjRtyD9JVR8rDeR7xqXlcAH9HSWbMuq+9hABqoVDP0D
	 YRspHLMmjQ9EpNEjNNWAxJ5EIRb8KgkrdlydggS18nYG6AjgDs9PpPx+7Ogj2NXHdrirV
	 DvpZv4ux0a5b79S+byGHLtOhELhiwmDnCPORJdw58sOBm3uh14rNMYx2wkSnomw5zUZPQ
	 ljmb2vHblOKEzc/h/HNFoE7wlhk/fZDWZDAF1KA1G3dmKoURzQPOe//6CYMThUHn7zKye
	 tRmcoZbAqY59b7hUWFRhr6ZYj5urYjJVQ94WEraOGRNeEu0bsN12NLinGm4y/N/8GMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jdfjz6/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538FC6081BA2;
	Mon, 21 Dec 2026 17:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdfjz6/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5FB1F000D9;
	Mon, 21 Dec 2026 17:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874716;
	bh=4M062C4BpuzC6CgyKt4XyBRRmjYsVNWvdHengN+kIa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jdfjz6/8qESHFdkvRUVPzi1wKZjWl1dyk0Z9DpdMHUyOkCpXfetZYehrGeLIV7Jg3
	 yQ0q5euJNDSRZgH8lLDTBXWo7JBa2VNQEP6stB9gCwCLGZ798hFS5R+QyLDuW6CmwL
	 7OhNE0sWAoeVxKixkhrvQe1khVC5WR084XW2qkykxuSq074r69GtwHVKZDienxknNw
	 /emsBRUScLuy8yvGaa/dICX8CFh7UHEo3wTaai+FXXuuNdrVq1WpHNEIsOoHxHQ3cG
	 038qMOr7YldlgjjYO8OSCUQXFE5yHhS/5CxnCUg9wExxhF59vVKQ1zGP8ordBBdb9b
	 LDqjm8mHOqvEQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Steve Meek <stevemeek82@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] bus: mhi: host: pci_generic: Add Quectel RM500Q-AE support
Date: Mon, 21 Dec 2026 12:02:16 -0500
Message-ID: <20261221171316.1184659-821-sashal@kernel.org>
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

From: Steve Meek <stevemeek82@gmail.com>

[ Upstream commit f6985f512f82757f4aad13bad87039c9190b1466 ]

The Quectel RM500Q-AE (SDX55) enumerates with the Qualcomm SDX55 ID
17cb:0306 and subsystem ID 17cb:5002, so it binds to the generic
qcom-sdx55m entry. That configuration expects QMI on channels 14/15,
which this module's firmware does not answer: the modem probes, but
every QMI request over the control channel times out and no data
session can be set up. Users of this module have had to fall back to
Quectel's out-of-tree driver.

Like the other Quectel modules, the RM500Q-AE provides MBIM control on
channels 12/13 and data on IP_HW0_MBIM. Add an entry for its subsystem
ID, which no other entry in the table uses, that reuses the Quectel
em1xx channel configuration. The EDL image name is the one the generic
SDX55 entry already uses.

Tested on a Xunison Exigo D50 5G (IPQ5018) with modem firmware
RM500QAEAAR13A03M4G: the modem probes as quectel-rm500q and exposes
wwan0mbim0, wwan0at0 and an MBIM network device. A data session set up
with mbimcli and with OpenWrt's umbim reached 160-180 Mbps, the
limit of the cell.

Assisted-by: LLM
Signed-off-by: Steve Meek <stevemeek82@gmail.com>
Link: https://patch.msgid.link/20261011-mhi-next-v1-1-13a738637ff0@gmail.com
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Quectel RM500Q-AE MHI entry (f6985f512f82) for 7.3.6: backport

This is a device-ID entry for an existing driver. It makes an MBIM modem
work that today probes but can't open a data session. It applies cleanly
to this tree and doesn't depend on anything missing from it.

## Phase 1: Commit message
- **1.1 Record:** subsystem `bus: mhi: host: pci_generic`, verb "Add".
  It adds a PCI subsystem-ID match so an existing modem gets its correct
  channel configuration.
- **1.2 Record:**
  - Tags: author SoB (Steve Meek), maintainer SoB (Manivannan
    Sadhasivam), `Link:` to the v1 posting, `Assisted-by: LLM`.
  - No Reported-by, Tested-by or Reviewed-by. Testing is described in
    the body.
  - No Fixes: or Cc: stable, which is expected for this pipeline.
- **1.3 Record:**
  - The RM500Q-AE enumerates as 17cb:0306 with subsystem 17cb:5002, so
    it falls through to the generic `qcom-sdx55m` entry.
  - That entry expects QMI on channels 14/15. The module's firmware
    doesn't answer there, so every QMI request times out and no data
    session can be set up.
  - Users have had to fall back to Quectel's out-of-tree driver.
  - Tested on real hardware (IPQ5018 board, firmware
    RM500QAEAAR13A03M4G): MBIM control works and the data path ran at
    160-180 Mbps.
- **1.4 Record:** it isn't a hidden fix in the usual sense. It belongs
  to the device-ID/quirk exception class: the hardware is effectively
  unusable on the mainline driver without it.

## Phase 2: Diff analysis
- **2.1 Record:** one file, +13/-0.
  - A new `mhi_quectel_rm500q_info` struct.
  - A new `PCI_DEVICE_SUB(QCOM, 0x0306, QCOM, 0x5002)` entry in
    `mhi_pci_id_table`, placed before the catch-all `PCI_DEVICE(QCOM,
    0x0306)`.
- **2.2 Record:**
  - Before: this subsystem ID matched the generic sdx55 entry
    (`modem_qcom_v1_mhiv_config`, QMI/IPCR channels).
  - After: it matches the new entry, which reuses the existing
    `modem_quectel_em1xx_config` (MBIM on 12/13, IP_HW0_MBIM on
    100/101). The other fields are the same as the existing Quectel
    entries, and the EDL image name comes from the generic sdx55 entry.
- **2.3 Record:** category (h), hardware ID / device-specific
  configuration entry.
- **2.4 Record:** the change is trivially correct. Only devices with
  this exact subsystem ID are affected, and the reused config already
  serves several Quectel and Netprisma modules. Two side effects for
  this device:
  - It loses `.fw = sbl1.mbn`. That is irrelevant for a module that
    boots from flash.
  - It loses `edl_trigger`. That is a minor loss of a sysfs convenience.

## Phase 3: Git history
- **3.1 Record:** the generic sdx55 catch-all and the
  `modem_quectel_em1xx_config` reused here are both in this tree. I
  didn't blame individual lines, since this is a pure addition.
- **3.2 Record:** there is no Fixes: tag. Not applicable.
- **3.3 Record:** in mainline, the commit just before this one in the
  file is 710bf7329abf ("Add DUN channel configuration"), which is
  absent from 7.3.y. It only touches `modem_qcom_v1_mhi_channels`, not
  the Quectel config, so it isn't a prerequisite. 83c29a55b89e (Sierra
  IP_CTRL) is also absent and unrelated. The patch is standalone, a
  single v1 with no series.
- **3.4 Record:** the author is a first-time contributor. The patch was
  applied by the MHI maintainer (Manivannan).
- **3.5 Record:** no dependencies. `git apply --check` on v7.3.6
  succeeds, with only line offsets (-2 and -4).

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig` found a single revision, v1 at 20261011-mhi-
  next-v1-1-13a738637ff0@gmail.com. The only reply is the maintainer's
  "Applied, thanks!" on the same day. No NAKs or concerns.
- **4.2 Record:** sent to Manivannan, Cc mhi@lists.linux.dev and linux-
  arm-msm.
- **4.3 Record:** there is no external bug report. The problem described
  is the author's own hardware.
- **4.4 Record:** no related series.
- **4.5 Record:** a lore search on "RM500Q" turned up no stable
  discussion of this MHI entry. The earlier USB-side RM500Q IDs (option,
  qmi_wwan) were routinely taken into the 4.14 through 6.1 stable trees.

## Phase 5: Code semantics
- **5.1 Record:** no functions are modified. The change is data only (an
  ID table and an info struct).
- **5.2–5.4 Record:** the table is consumed by the `mhi_pci_driver`
  probe via PCI ID matching. The path is reached only when this exact
  device is present.
- **5.5 Record:** this follows the same pattern as the existing EM919x,
  FN980 v1 and Foxconn subsystem-ID overrides placed ahead of the 0x0306
  catch-all. `git grep 0x5002` finds no other use in `drivers/bus/mhi`
  or `drivers/net/wwan`.

## Phase 6: Local tree
- **6.1 Record:** the tree is v7.3.6. The ID table, the catch-all and
  `modem_quectel_em1xx_config` all exist here, so the device misbinds in
  this tree today.
- **6.2 Record:** it applies cleanly.
- **6.3 Record:** no other fix for this device is present.

## Phase 7: Subsystem
- **7.1 Record:** MHI PCI modem driver. Peripheral: it matters to users
  of 5G M.2 modems on routers and laptops.
- **7.2 Record:** the subsystem is active, with ID additions landing
  regularly.

## Phase 8: Impact and risk
- **8.1 Record:** affects only users of this module.
- **8.2 Record:** triggered every time the device probes.
- **8.3 Record:** the modem is non-functional for data on the in-tree
  driver. That is a hardware-enablement problem, not a crash.
- **8.4 Record:** high benefit for affected users at very low risk. The
  change is 13 lines of data and only matches one subsystem ID.

## Phase 9: Synthesis
- **9.1 Evidence:**
  - For: device-ID/config exception class, tested on real hardware,
    applied by the maintainer, clean apply, no dependencies.
  - Against: no external reporter, and the device loses the EDL sysfs
    trigger.
  - Unresolved: whether other RM500Q variants (such as -GL) share
    subsystem 17cb:5002. If they do, they would get the same MBIM
    config, which is likely also correct for them.
- **9.2 Stable rules checklist:**
  1. Obviously correct and tested: PASS (data-only entry, tested on
     hardware).
  2. Fixes a real bug: PASS (the modem is unusable for data today).
  3. Important issue: PASS under the device-ID/quirk exception, not a
     crash.
  4. Small and contained: PASS (+13 lines).
  5. No new features or APIs: PASS (an ID entry for an existing driver).
  6. Applies to the local tree: PASS.
- **9.3 Record:** exception category: new device ID / device-specific
  config for an existing driver.

## Verification
- [Phase 1] Read the upstream commit f6985f512f82 (`git show`): tags and
  body are as listed above.
- [Phase 2] Read the local `pci_generic.c`:
  - The generic `mhi_qcom_sdx55_info` has `.fw`, `.edl` and
    `edl_trigger` and uses `modem_qcom_v1_mhiv_config`.
  - `modem_quectel_em1xx_config` has MBIM 12/13 and IP_HW0_MBIM 100/101.
  - The catch-all `PCI_DEVICE(QCOM, 0x0306)` follows the subsystem-
    specific entries.
- [Phase 3] The `git log` of the file found the nearby commits.
  presence.sh shows 710bf7329abf and 83c29a55b89e absent from 7.3, while
  95601e9948b4, 5fe63c1bba57 and 0936a8780ec2 are present.
- [Phase 3] `git show 710bf7329abf`: it only adds DUN to
  `modem_qcom_v1_mhi_channels`, so it isn't a prerequisite.
- [Phase 3] `git apply --check` on v7.3.6: both hunks succeed with
  offsets.
- [Phase 4] `b4 dig -a`: single v1. `b4 dig -m`: the thread is the patch
  plus the maintainer's "Applied" reply, with no review comments.
- [Phase 4] `lei` search on "RM500Q": only the older USB option/qmi_wwan
  stable backports, no stable thread for this MHI entry.
- [Phase 5] `git grep 0x5002` in `drivers/bus/mhi` and
  `drivers/net/wwan`: no other matches.
- [Phase 6] `git describe HEAD` gives v7.3.6.
- UNVERIFIED: whether non-AE RM500Q variants or other vendors use
  subsystem 17cb:5002.
- UNVERIFIED: real-world reports beyond the author's.

**YES**

 drivers/bus/mhi/host/pci_generic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index eda00a2e242c4..2a0816dd85009 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -488,6 +488,16 @@ static const struct mhi_pci_dev_info mhi_quectel_rm5xx_info = {
 	.sideband_wake = true,
 };
 
+static const struct mhi_pci_dev_info mhi_quectel_rm500q_info = {
+	.name = "quectel-rm500q",
+	.edl = "qcom/sdx55m/edl.mbn",
+	.config = &modem_quectel_em1xx_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = true,
+};
+
 static const struct mhi_channel_config mhi_foxconn_sdx55_channels[] = {
 	MHI_CHANNEL_CONFIG_UL(0, "LOOPBACK", 32, 0),
 	MHI_CHANNEL_CONFIG_DL(1, "LOOPBACK", 32, 0),
@@ -976,6 +986,9 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 	/* Telit FN980 hardware revision v1 */
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, 0x1C5D, 0x2000),
 		.driver_data = (kernel_ulong_t) &mhi_telit_fn980_hw_v1_info },
+	/* Quectel RM500Q-AE (sdx55), uses the same vid:pid as qcom-sdx55m */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, PCI_VENDOR_ID_QCOM, 0x5002),
+		.driver_data = (kernel_ulong_t) &mhi_quectel_rm500q_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0306),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx55_info },
 	/* Telit FN990 */
-- 
2.53.0

