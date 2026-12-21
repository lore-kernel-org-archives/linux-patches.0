Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869907;
	b=ie8jGxtdhb/DAQzcChLzWZxgmI3loJWWJEGNxWEwNvasClfbU/tzC84BsNNtbQuVeYDY
	 MexxnYK1TmOxt+DzNTMp0pgMxDNXdtVzK83d1RpQvU5j4KqqY2lExT5Js3dwaVFaGWudU
	 Vxgjr2n9HGWYdSpKUYebmUMDiJNjaAykmvkRHucWCvLPsGuDEYE1g24rGsyCGfprzfMLJ
	 K58hZTiP5nFrlVb4nh+rVkaO4NGOXcDiDcIynB5ix1Ze33rwFJbo9D/wyHBy9vJUHkoyj
	 Ubt1ekPm5E3MBLAC1Ho+uOFmaF/3OEMiCz7Yh7aoqg8wJ0fZKjlShrZyQ3qaJa8WCSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PE+ynGlcBeioBeaeda33cQvQtmmskQy7F0J1cSXv4Xk=;
	b=xMvx9ABwf8FwfEiIOWNm4p9T2d4cbhIJT37fzXKXLJ1cErRzisXYSqzAxgObIeuHsfvO
	 TriScQWGdlWjasAoEAgaEnF6yl6WeGSrrublyZDboIYnaBq5rUyHsJ6wMoDoRgJA1fN+G
	 t8ZyXJAJHQu2HrNqsaeUnUkURBuY7y87PzYDMcula49DWxXL2cVeeJuR6WU9bqB7LhEDW
	 tRBtp23qno2stxq5dlX8sZnV8p/g7SnPzV9DhUXBCZUloZZ/FE9I9qXc5nKbwJzbXF74n
	 mBmcNHrfgkYQMNufq0f1EE4k3J2J2dZ+g4VaS+hy9UetF7VA75K3jI+giTEzEiS3DpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bw3Xa4n7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B7B606A33A;
	Mon, 21 Dec 2026 16:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bw3Xa4n7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70641F000D9;
	Mon, 21 Dec 2026 16:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869907;
	bh=PE+ynGlcBeioBeaeda33cQvQtmmskQy7F0J1cSXv4Xk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bw3Xa4n70s8E0ZaO467Hpd40S6+Xgvv3/8vgepx+x+37B8YTyg9UFR8m749OPDkZG
	 aJv8RqHz7aNr845ENmS2vHBaj09XBXUmX1S9fq0HG6buthH9urUFG2udujLrNnwRSD
	 4Lc05A2/F38jbQ9F6r2fvQvIOSZtD2PKUNlEQxNA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Andre Eikmeyer <dev@deq.rocks>,
	Ricardo Pardini <ricardo@pardini.net>
Subject: [PATCH 6.18 178/336] drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1
Date: Mon, 21 Dec 2026 16:51:59 +0100
Message-ID: <20261221155107.473285026@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andre Eikmeyer <dev@deq.rocks>

commit ecdd53ec501161de43c7628f6e94368b5b37045a upstream.

The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
as soon as UCLK switches into its third level. This happens at boot or
at the latest under dGPU load and ends in a CPU CATERR that resets the
machine.

Apple's VBIOS trains the UMC p-state sets at 95, 496, 598 and 736 MHz
(umc_info v3.3), but its pptable lists 95, 496, 736 and 750 MHz. Level 2
then runs 736 MHz on a set trained at 598 MHz.

Take the UCLK levels of these boards from umc_info.

Tested on three MacBookPro16,1, two with the 5500M and one with the 5300M.

Tested-by: Ricardo Pardini <ricardo@pardini.net> # MacBookPro16,1, Pro 5500M (106b:020f)
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4326bc366ed2b79341c41bc9139865188ae52247)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c |   56 ++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

--- a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
@@ -468,6 +468,60 @@ static int navi10_store_powerplay_table(
 	return 0;
 }
 
+static bool navi14_needs_trained_uclk(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+
+	return pdev->vendor == PCI_VENDOR_ID_ATI &&
+		pdev->device == 0x7340 &&
+		pdev->subsystem_vendor == PCI_VENDOR_ID_APPLE &&
+		(pdev->subsystem_device == 0x020f ||
+		 pdev->subsystem_device == 0x0210);
+}
+
+/*
+ * The pptable of these boards lists other UCLK levels than the VBIOS trained
+ * the UMC p-state sets at, and the SMU hangs switching into such a level.
+ */
+static void navi14_use_trained_uclk_levels(struct smu_context *smu)
+{
+	struct amdgpu_device *adev = smu->adev;
+	PPTable_t *pptable = smu->smu_table.driver_pptable;
+	struct atom_umc_info_v3_3 *umc_info;
+	uint16_t trained[NUM_UCLK_DPM_LEVELS];
+	uint16_t size;
+	uint8_t frev, crev;
+	int index, i;
+
+	if (!navi14_needs_trained_uclk(adev) ||
+	    pptable->DpmDescriptor[PPCLK_UCLK].NumDiscreteLevels != NUM_UCLK_DPM_LEVELS)
+		return;
+
+	index = get_index_into_master_table(atom_master_list_of_data_tables_v2_1,
+					    umc_info);
+	if (amdgpu_atombios_get_data_table(adev, index, &size, &frev, &crev,
+					   (uint8_t **)&umc_info) ||
+	    frev != 3 || crev != 3 || size < sizeof(*umc_info))
+		return;
+
+	for (i = 0; i < NUM_UCLK_DPM_LEVELS; i++) {
+		trained[i] = le32_to_cpu(umc_info->pstate_uclk_10khz[MAX_UCLK_DPM_LEVEL - i]) / 100;
+		if (!trained[i] || (i && trained[i] <= trained[i - 1]))
+			return;
+	}
+
+	for (i = 0; i < NUM_UCLK_DPM_LEVELS; i++) {
+		if (pptable->FreqTableUclk[i] == trained[i])
+			continue;
+		dev_info(adev->dev, "UCLK level %d: %u MHz -> %u MHz, as trained by the VBIOS\n",
+			 i, pptable->FreqTableUclk[i], trained[i]);
+		pptable->FreqTableUclk[i] = trained[i];
+	}
+
+	pptable->DcModeMaxFreq[PPCLK_UCLK] = min(pptable->DcModeMaxFreq[PPCLK_UCLK],
+						 trained[MAX_UCLK_DPM_LEVEL]);
+}
+
 static int navi10_setup_pptable(struct smu_context *smu)
 {
 	int ret = 0;
@@ -480,6 +534,8 @@ static int navi10_setup_pptable(struct s
 	if (ret)
 		return ret;
 
+	navi14_use_trained_uclk_levels(smu);
+
 	ret = navi10_append_powerplay_table(smu);
 	if (ret)
 		return ret;


