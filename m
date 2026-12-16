Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443293;
	b=lWb7AgPhbpsQtZgHNJtokhZdqRAuzGmKQ2OJkiHEtkNjsuaUvIK7+Z0mWx+9E36LoU9j
	 MDUO9F1lNJ+2pzOxLEKl0SKeor4MGp04MkSTXp04UzcUh0+FdhOmriPSNASMcgh9yp/rq
	 sGY/mYpyBmyWjk3J1Zi256gMGNcE4aUFkLTfG5fa/uVWzgEgQvRwiDR5KC5Cit5peFKTs
	 Sqsr8atW0YIxkJYxUyZUcM9IId8+dMUP58yFaoScV/UWjDI3jzLzTNmFR7gG59nUNnYI3
	 0xQ3bESDTJi21GXmIddkaTCv+w6rs4h9UCG9YzFlTzH0PpmRN73reg+BmN/nXhsfzYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ofa++GVoJvYYsfE2ODVj/LXyxJM1vsa/SNEYPxpcqJg=;
	b=Fz9SV9EyQbv9i5aT4Qy/+4VlafYeORuN2S3uHo5Cgu5YfynxOqOs9LTjIQ9ofRDAuWpk
	 PUfoXpWYphphhrtLAa6gbQ6uceyVGDx/LrHj84noyTPAk4vpONYEbeRG4ED3Si2fHwgDb
	 x5Vk6ClfVe+5juVx8sL550e9D9X3aNy6P+lQG1k7Q+/E5RPwkt+3a0UHwQ0e1Devf0prS
	 HGhqMK48hOec8C39gKFrYjSLhfKzgr+DK2SzDxGsMC2/+KdqYtlFGZZLmH+ETDZ8w8H7a
	 8WQrNQaXiK2YHED5Qz2Ub2BbCg96DWd5KS2Tlpxr0Vhb87J5Zvdlyold0RryGSXm0Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QL1HBOsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4A2606A31D;
	Wed, 16 Dec 2026 17:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QL1HBOsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 886161F00936;
	Wed, 16 Dec 2026 17:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443293;
	bh=Ofa++GVoJvYYsfE2ODVj/LXyxJM1vsa/SNEYPxpcqJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QL1HBOsWMCDczHRAdmRXW18yyWnMiYcYYcKUtRMDo/VmQEwHhPtjjaTq/JEhcYY/Z
	 HUZ17RzmkYPsVYQrYN53oNAEHD97B2IHyFMQOLsRjXmtIUL8T0ItYtLbszcmiYea2p
	 76PBbQLjjn+jMjKUnh+sow+v6XGZ9CujjKAVLFkY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 335/631] scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks
Date: Wed, 16 Dec 2026 15:48:31 +0100
Message-ID: <20261216145303.010923095@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stanley Jhu <stanleyjhu@google.com>

commit 947d8e9a4d1ea6cc71427e7f701e5c2cf35391c9 upstream.

ufshcd_pci_tbl[] defines the Samsung 0xC00C and AMD 0x1B29 PCI IDs with
.driver_data set to 0, so ufshcd_pci_probe() leaves hba->vops NULL. Both
ufshcd_pci_suspend_prepare() and ufshcd_pci_resume_complete() dereference
hba->vops->name without checking hba->vops:

 1. System suspend on an AMD 0x1B29 or Samsung 0xC00C host enters the PM
    prepare phase and calls ufshcd_pci_suspend_prepare().

 2. ufshcd_pci_suspend_prepare() evaluates strcmp(hba->vops->name,
    "intel-pci"), dereferences NULL, and triggers a kernel oops in the
    suspending task.

Check that hba->vops is non-NULL before reading hba->vops->name in both
callbacks so hosts without variant operations use the generic
ufshcd_suspend_prepare() and ufshcd_resume_complete() paths.

Fixes: bb44826c3bdb ("scsi: ufs: ufs-pci: Fix S0ix/S3 for Intel controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Link: https://patch.msgid.link/20261111084853.3530107-1-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ufs/host/ufshcd-pci.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/ufs/host/ufshcd-pci.c
+++ b/drivers/ufs/host/ufshcd-pci.c
@@ -589,7 +589,7 @@ static int ufshcd_pci_suspend_prepare(st
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci"))
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci"))
 		return ufs_intel_suspend_prepare(dev);
 
 	return ufshcd_suspend_prepare(dev);
@@ -599,7 +599,7 @@ static void ufshcd_pci_resume_complete(s
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci")) {
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci")) {
 		ufs_intel_resume_complete(dev);
 		return;
 	}


