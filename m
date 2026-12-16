Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441418;
	b=0dDD8G1z78TVyfl01NRqDVM8McU+h5VZUqMNh9ujq/Vcw1uNbvKiKzlrIEjvsGMxhvhD
	 4eO5DfDg06isRsODXSZ02F9BZxy4Gj5wu3UOqEYHqLZg2RiQnqsQcHhLBgD8lnRvTKAl5
	 fPqP45lcb6aT5VUUw3nThbROZE3g+Hni/VBfHPqltiUBR8vNyZWsd2+q4I5cksrJTu0t3
	 MzwcORHkaib3Td36ouBDIO5/g5/EKHMOSEDtwDw9mn45JaRi1QJyKIXAROOKESftbOwG1
	 yUXlKoYjI3lQTbGlidUbEwd5055goHXEw+aNH2U4wV7PFd4vVm53j7UW/0wyXeTfD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oSu+kXLM2hcmjJVwZrxeQNriP0jaGSnGF/bjI7E7TBw=;
	b=SVMIuhldvxbKN+CPxSqTlHGoP7AkqLlqHfyFhMA6vn0UZKoHFtrcyAMH6BUX7FevSiNG
	 7KXpQhw3L2ppFIYD2cdn8UW/sqEDdOVO0Dz+zw13BBnbrsINLL7MM3FHCMyHUiRiHlEd5
	 PeB5EEIs3NWZ7L5pBP1nT74wgjTTGxwRlaA6YHBM1LmDbr/eX9FBG60HPbcsQw8wXR9Zk
	 6Eeip5aIb82kvRtchNo0HKeC/YJKEGrR1tLOBoJd82UiyyufPsGBFi8lRuJmH4V+pm9up
	 J0m90WgdexplqTPAjRYWtIXe9VXXBM9X5QjqvPz8XoXEY4vwql7hzXlwIz8cyf0VqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IjfZ7omF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B9606A320;
	Wed, 16 Dec 2026 17:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IjfZ7omF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248871F00936;
	Wed, 16 Dec 2026 17:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441418;
	bh=oSu+kXLM2hcmjJVwZrxeQNriP0jaGSnGF/bjI7E7TBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IjfZ7omFnN34XLpvnKD4UxGBaO7f4EwTT31ABjdmchSrpfJmcsmPObRQn2eZ1MDaz
	 W0JsLsY9qnBkhv2jdz7Wj7/zcEfXZtcXE+HMNBakvcpOxvR/8oNyCLe3Sd1drFw13b
	 x8zNqUlLQ6ZElLYqYItmqzv0QjQBwkNndyf61nxM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 416/747] scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks
Date: Wed, 16 Dec 2026 15:48:06 +0100
Message-ID: <20261216145317.254210890@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -635,7 +635,7 @@ static int ufshcd_pci_suspend_prepare(st
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci"))
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci"))
 		return ufs_intel_suspend_prepare(dev);
 
 	return ufshcd_suspend_prepare(dev);
@@ -645,7 +645,7 @@ static void ufshcd_pci_resume_complete(s
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci")) {
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci")) {
 		ufs_intel_resume_complete(dev);
 		return;
 	}


