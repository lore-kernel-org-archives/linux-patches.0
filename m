Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435000;
	b=zzJLV1hN+c9MK1Aoxqo6+htee0J26Aiq7fVi+rIrdwVozcP3CUowEEP7mG5wtxbaD1rc
	 2E5pSJPOAZwbY4gOBTGAIkdEMLh1yuSXeuAZi2N3tCAsZePUmDmxd27XSxhbs6tywwl7F
	 4JGiA0U2IWuZxfEUyO7G2VjNKZhpghe5smzJSnAFAtugaqoB1HkTcfuj0ZfqEWdQXK6Tk
	 AXiGGZEoBW2DDDXBqnEJI3VbI73Xoa40hLq/r0Nc7Enr1Cs0wPfJgp3w6h4CyGFMHBDUe
	 EdN7TdEjM0BLr3KfstyfC0Yd2YA7hLMi3/QCmF9FSIXpAqWJc9b3O7I9nKYGdSmyFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3FURqnIVr78VR8bfaMVCikIuE/jkgSrCVd8o2WI1eX0=;
	b=DRyaHYNlz4fksNnu+XDezS98jsS7uR6pjVVQTg1k+kcDxAE4+/kJ3cC5qEGGmxxRawtZ
	 EP2EO02Q7TVAfHHk2dQRDBaWkzRq++I3aZlI758/Td8uZhM8s1tEjzAnEddFyG+E+pyZh
	 Tu0aQh1Xch7kK0ykDG6Lo0hRu41q0ClQIIg4OkJvE2Qvk/Y8iluKFrnNUC5KLlq7VovhJ
	 Fdi3QqXNtZfZG/r3ohgqSmmcUeMpArBqA6BE5oqI7pUIgcnxfpq3OqGxWOyPa7Dx+rufJ
	 oSBS6cD5nR9tPO41VOLsDDov1Wi1+umQk7b9E19rFJw9r6/0zoPpjXoaSK2kCNyMMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUWJqMRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61619606A31D;
	Wed, 16 Dec 2026 15:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUWJqMRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E291F00936;
	Wed, 16 Dec 2026 15:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435000;
	bh=3FURqnIVr78VR8bfaMVCikIuE/jkgSrCVd8o2WI1eX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aUWJqMRjSsOawBUPdWlFSrCa8a8Ns1uUY6YLoEPdWFsuAHV4fIJeA6XNreIiwCNI1
	 3H+O3kvaHVSJMtFDgEY+XKJytn1smHUIQXZx4kLyIV+NbVhw10/IHQJzb3/o731LqY
	 VusfEV8Ul1WR696f9bK7wWRR5MRikm7hxIMUelio=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0545/1124] scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks
Date: Wed, 16 Dec 2026 15:44:46 +0100
Message-ID: <20261216145356.169263783@linuxfoundation.org>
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
@@ -644,7 +644,7 @@ static int ufshcd_pci_suspend_prepare(st
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci"))
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci"))
 		return ufs_intel_suspend_prepare(dev);
 
 	return ufshcd_suspend_prepare(dev);
@@ -654,7 +654,7 @@ static void ufshcd_pci_resume_complete(s
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci")) {
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci")) {
 		ufs_intel_resume_complete(dev);
 		return;
 	}


