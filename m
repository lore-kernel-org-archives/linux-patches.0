Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435237;
	b=hmdCGkBg4sGDCo2YTQsEmgIhgMLL02MnAvRcWYOHVYw9Hup3+rfiS7N9jP/1hE8rKWpv
	 7Xpm3aUDfPwFEHKSZo1THjmKfs0RBo/+j/pAvaKcCZXt3U1MD7bK/5zsCyTbw3cDQdyCG
	 55tM+BDoizt6wC1CJZo7LenZJoDPJPVIkj05fkJQfdyMIOmp3H+ZqNzkOjiSbOM5FitG1
	 5MtG1+bjcgRm6U/H5KlkGseuWwHxx7W7Kci4LxOUnai/RSP0Diwe/66e0y5pHm+GQaGnm
	 HX9mEmIxzXcOWQKSidJmMAMKF1CBc6+fL0leceBEDL2G23cfVfqzsemeBhpd7mSZ/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WKY08Owm+7IX7IcG1GO13ru8qtKBsDzB3M9uFxxUrJI=;
	b=az+230w84Zvd3Vyk8o/upW34WW00S9SvM02C6B+m3tmfUL6bYyTghQU0G6KUPPVs2pFl
	 CEHTDdg/+rDIXpndUMhjky0lMpQpGlb3kTGZHMs3N4vbI1OuWJf29QFE7ra72N2Ghos0+
	 E4Lyg1hb4cJO+orNTox2x1O2dhmVP/3n8gHkN6JCCK0xWmZ5yNcxc2c+r373uKhv52hll
	 EZAnLOrPrDHZOsYHIb1s7U6VD94iV0q+kHrXVrVK+rLqL/1yIEZREzFfJ8V0NU80kj59o
	 n+I8Ug7jhIuDlzZD0iLVTesy0BfvEyQTgX5M7voSNVv+vE1X9/YojiOBMJohfAeDinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dTDMFgzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D24D606A31D;
	Wed, 16 Dec 2026 15:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dTDMFgzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E144B1F00936;
	Wed, 16 Dec 2026 15:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435237;
	bh=WKY08Owm+7IX7IcG1GO13ru8qtKBsDzB3M9uFxxUrJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dTDMFgzrn4cPnHOX0GLBjHvT3JGa2SABVWIWfsVv5nDLyWCNYM7YrXuMaUSeIRSMi
	 yNBdUDmv2Jfd0kIlKu1AG/OPG0hZGa49h4OMVlLlnrzYUmmU8upOuI7LLzWXCoZYBD
	 3/HKKTHUOs264KeNK6gqa2ZcE5dwv338H4FIKQOM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Reza Nikzad Chaleshori <rezanikzadch@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH 7.3 0629/1124] drm/amdgpu: Match VFCT using initial PCI bus number
Date: Wed, 16 Dec 2026 15:46:10 +0100
Message-ID: <20261216145358.386814574@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mario Limonciello <mario.limonciello@amd.com>

commit 678d0b30f930b4870a2a36eb358fab67f1f1bffc upstream.

VFCT records the PCI bus number from BIOS POST. The current bus number
can change after PCI core renumbers the bus, while accepting a mismatch
based only on device identity can select the wrong VFCT image when
matching devices are present.

Compare against the secondary bus number of the upstream bridge at
FW/OS handoff, which the PCI core caches before any renumbering. Fall
back to the current bus number for devices on a root bus, which is
never renumbered.

While here, return a bool from amdgpu_acpi_vfct_match() so callers
read naturally.

Acked-by: Alex Deucher <alexander.deucher@amd.com>
Reported-by: Reza Nikzad Chaleshori <rezanikzadch@gmail.com>
Closes: https://lore.kernel.org/amd-gfx/20261014080523.186533-1-rezanikzadch@gmail.com/
Fixes: 11c141672045f ("drm/amdgpu: Fix VFCT bus number matching with soft filter")
Link: https://patch.msgid.link/20261119-vfct-regression-v8-v8-2-12463194e457@amd.com
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 469fd4495bb721615d4b4c8993f015a9a273ab48)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c |   42 +++++++++++--------------------
 1 file changed, 15 insertions(+), 27 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
@@ -386,35 +386,23 @@ static bool amdgpu_read_disabled_bios(st
  * VFCT entries contain the PCI bus number as recorded during BIOS POST.
  * On systems where the kernel renumbers PCI buses (e.g. pci=realloc or
  * resource conflicts), the runtime bus number may differ from the POST
- * value.  Match by device identity (vendor + device + function) and use
- * the bus number as a preference: exact bus match is preferred, but when
- * the bus numbers disagree we accept the entry if the device identity
- * matches.
+ * value.  Match against the secondary bus number of the upstream bridge
+ * at FW/OS handoff, which the PCI core caches before any renumbering.
  *
- * Returns: 0 on match, -ENODEV on no match
+ * Returns: true if @vhdr describes this device, false otherwise
  */
-static int amdgpu_acpi_vfct_match(struct amdgpu_device *adev,
-				  VFCT_IMAGE_HEADER *vhdr)
+static bool amdgpu_acpi_vfct_match(struct amdgpu_device *adev,
+				   VFCT_IMAGE_HEADER *vhdr)
 {
-	/* Vendor and device IDs must always match */
-	if (vhdr->VendorID != adev->pdev->vendor ||
-	    vhdr->DeviceID != adev->pdev->device)
-		return -ENODEV;
-
-	if (vhdr->PCIDevice != PCI_SLOT(adev->pdev->devfn) ||
-	    vhdr->PCIFunction != PCI_FUNC(adev->pdev->devfn))
-		return -ENODEV;
-
-	/* Exact bus number match - preferred */
-	if (vhdr->PCIBus == adev->pdev->bus->number)
-		return 0;
-
-	/* Bus mismatch but device identity matches (PCI renumbering case) */
-	dev_notice(adev->dev,
-		   "VFCT bus number mismatch: table %u != runtime %u, matching by device identity (vendor 0x%04x device 0x%04x)\n",
-		   vhdr->PCIBus, adev->pdev->bus->number,
-		   adev->pdev->vendor, adev->pdev->device);
-	return 0;
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *bridge = pci_upstream_bridge(pdev);
+	u8 bus = bridge ? bridge->fw_sec_busnr : pdev->bus->number;
+
+	return vhdr->VendorID == pdev->vendor &&
+	       vhdr->DeviceID == pdev->device &&
+	       vhdr->PCIBus == bus &&
+	       vhdr->PCIDevice == PCI_SLOT(pdev->devfn) &&
+	       vhdr->PCIFunction == PCI_FUNC(pdev->devfn);
 }
 
 static bool amdgpu_acpi_vfct_bios(struct amdgpu_device *adev)
@@ -453,7 +441,7 @@ static bool amdgpu_acpi_vfct_bios(struct
 		}
 
 		if (vhdr->ImageLength &&
-		    !amdgpu_acpi_vfct_match(adev, vhdr)) {
+		    amdgpu_acpi_vfct_match(adev, vhdr)) {
 			adev->bios = kmemdup(&vbios->VbiosContent,
 					     vhdr->ImageLength,
 					     GFP_KERNEL);


