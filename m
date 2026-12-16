Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438784;
	b=w8lp24YdFtBfsaXNUgZKKiV2Oq60DKNs0zH/Pdq9tZ31aswu/wnmdY8kH4LgkYX2y/Xb
	 yAEcYXhdt5iZXQHCPQhF7jb7HGXeLTlFRP9dMr5sZZLzWLEaMiLtv8YUifLopUnk9+HuW
	 bPn75HOiTnEGRuIJ8wniuBq92iah6cKV4V3ptb9rvBFzyAUde5hu/diyXoKXSlW2nnVEO
	 X1DhfyctI7aR0m7FHz+pdjnrc8DTRuJ5cxHpCweEZazBtu1wV+F0qTQB7OtcTj7ioOmwi
	 J5wBuk6mMnMO1q7oEGaOUoIjCOB/nBnKDqk6mqRKHh7TwOjnvV7pB47HTNOiGq2HTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438784;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P6dwZ/RtmK0HCcyFB2d5hkWACtyr9oYYNPoJ396JBxs=;
	b=GnZuvItUFK6XD9eN3iDHCPQ0iJEd/m8fNdEh5Lyo6jc/sl1/PNWFQG1kyIT1uR9VfmTA
	 +84kzKoypozn6NYXIMswQ3YliTiAxgZCUd+NsIzOrvbspXjP4EZTYQmoHdxqmT/GkC4Rl
	 /emWhZHW3lc6Bkmkn43b11/1sHQ7KJofY4aluwOE4Vpr365SlUokCVYLdj8LkwRJv75oQ
	 09Q0o3Nw4OvbXdg5mfpX6VLaNyfvBGHit1NLK01Yftq1vo+URWMNqEKMGBDXi4Igt0I+w
	 z7yXijj/BOP6Ryqg8Ixdxi3PcHhhHWyCf748KEH60rMTE+4Q1nJLYswT8eOAFp868CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fO6Yc/Og";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C53606A31D;
	Wed, 16 Dec 2026 16:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fO6Yc/Og
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79D61F01562;
	Wed, 16 Dec 2026 16:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438784;
	bh=P6dwZ/RtmK0HCcyFB2d5hkWACtyr9oYYNPoJ396JBxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fO6Yc/OgdmDwyQwDYGAsrYMN2ZGu9udkune1ZKqseZrXhllX2pI3dQaMa86IAJ3gG
	 dWTNzXVGSgsTsspCwjNueseHtqYwhOFIO7rRsAO0sIP95FzSI3hvIdUjc+FunFbI5u
	 f5wQS3n8ausovd7KHeCdah+e/3ZxRl7eK+ROZ1iw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 465/986] scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks
Date: Wed, 16 Dec 2026 15:45:24 +0100
Message-ID: <20261216145340.215052081@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -583,7 +583,7 @@ static int ufshcd_pci_suspend_prepare(st
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci"))
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci"))
 		return ufs_intel_suspend_prepare(dev);
 
 	return ufshcd_suspend_prepare(dev);
@@ -593,7 +593,7 @@ static void ufshcd_pci_resume_complete(s
 {
 	struct ufs_hba *hba = dev_get_drvdata(dev);
 
-	if (!strcmp(hba->vops->name, "intel-pci")) {
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci")) {
 		ufs_intel_resume_complete(dev);
 		return;
 	}


