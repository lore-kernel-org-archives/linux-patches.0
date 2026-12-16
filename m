Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444991;
	b=DVzUoPtHJYHhSjzGKhN+SuouwRyl3/ouM6K2B1RuRTOtQTiwCak+vfTKf/xnaJRVnp6b
	 H3thrJPPQep9V5OwfIfVJqsY2ChH3qIcdl8WBl7WbNoYDty47LYAejHhkvAjsopTW5Bna
	 u2LXlw8hVHbInFQUxo8P6NorW5oPu9gVMVBfBrdF33Wv0wvEk+O7MD05n3f0XOFxUHH9h
	 K7hzC6oftpF8t9XZ68qgaziBlDpBAOkLVYRxcD8VHSFcLDiiN2hSe7MchBQWJGVCqC+FX
	 S6pHDouD6z7h51hwqovWzLm8QXMBl2ZDkAiR0c4V3XokIKsobtdSneYAVCJ1nXb5IFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bab3P6s04KpDAIG60kUkLPjHo2STVtKfBwv4ABhqtdc=;
	b=krJ5DU5hmqC/G/DwglEIrtcD925+Ncp6Q6pse8MaXm5NqKNLT2ZwrrsSe5DLP1wiv68x
	 NgLpjMpIlfSwxu5ME0I/7k786LF4IQIOuv23MbpeUBBq21c47JMQT3ohq6Yk2WPi2VGDY
	 2MphN2A2dbcpuQQln1z/dI0NzGU3KhEY+4NysY2rHk+VNN9kgjw/XKTQyZgZi0uIJ48dx
	 DC6I45ITrcOAdhOtO8ExGO1vL1wakDbcsaTpdmdP6QjYYYVm8OxZhkNB3rdFItCnoiVoj
	 8o/158+XmU7SrRPy9lCZ2ZEdE+Y/f9eE+PYf4MnHgQoNFo5xBd/4jdas+5ls3cqJtoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N+SnUwUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DDF606A31D;
	Wed, 16 Dec 2026 18:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N+SnUwUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9579A1F00936;
	Wed, 16 Dec 2026 18:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444991;
	bh=Bab3P6s04KpDAIG60kUkLPjHo2STVtKfBwv4ABhqtdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N+SnUwUOAS852yqG/RgCuLZcJvfyglYR7of0yRnVGx2cRIN5gkDCueBY62P5rFiPM
	 dnuOMto9uWAX1Aj63HUreQFGMIcJmG2+X33hm7x+dHvlLmd3BoHxJr9q6DHj3on0eT
	 y/MQtNPtbacUJPEiXnOLJShOpXjPdm8BExFviRbA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 299/540] scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks
Date: Wed, 16 Dec 2026 15:49:16 +0100
Message-ID: <20261216145254.460845972@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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


