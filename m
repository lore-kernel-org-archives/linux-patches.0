Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435022;
	b=VAzg3XSPFtF+8nCW4nfmmEuAQEDCJsMQYoHq6EnKxTbnNH4h+n7on3J4w6FmtoQke/xS
	 R3RTqRAfDOS+zdLIfaot2ivPZKukk0vk0+kfEPIRDiUPG2B57W0uGBFu5dMYVNT9F9tGG
	 jrVvJojkarlpw1UFxBARU3x/RrF00q0IAa/aoRfFKr/0TmZW5EKPisjbn/v4h/n4fseHX
	 8GFBNMcIozkqsu55gQq929VqWcJLKcbvcdt3rOOpOiWjsLLvMm/tBktdppnRQidM5+YuQ
	 Vr4fnS+VJ81+7yFUpIp33bK2nE/nrhyfoBZJjvs3DKctsrTr+8r6nH0g/7EBQk/VEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+5tr2M5jPTAd7JQ3xFoxxeS0Gm5+QQ6BaEPXEUR+7eQ=;
	b=ZMeCWrbeHyOpqgctTW4wNF0YHW8EKD2LgpWjHwv/KMJje1LLYm2BmIKuOLBITA94gh2C
	 dfTT3GAn/T7zmRYki/lva3XfRTY2R+wBlO1AWGlXeiL45XEZjv1vmE93HJ32vSnNyUZMD
	 SA9TYtGbWCtUl/djHV4aYgAthGrgc2uwk+ugBXuO1rvQxhfb8nBRltm8zsOcvAfWYOPwZ
	 CyvaugXaXk2PY725pVmFrffhnoz186M+zcv9+RvvE/njgBQNVBu/ZxSH85MTv5rYA79ht
	 hgGLS4act090uMSHhy3YFyzD4PbQ7+bPIgBnxb1ea070nBwOlW7zp8ukWcDJUvmoQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jmzdFyLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97A1606A31D;
	Wed, 16 Dec 2026 15:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jmzdFyLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7841F01566;
	Wed, 16 Dec 2026 15:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435022;
	bh=+5tr2M5jPTAd7JQ3xFoxxeS0Gm5+QQ6BaEPXEUR+7eQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jmzdFyLRKVVzxW1rqXc0roZqUoaJqtTO8blViBx37axVe9frLRCfb2R69oTWWnTTU
	 GCLtlcWPKq9z9UedSipOmzaAjPGvr4MCdAzH3B+RIyzwQ+uOvMTQu4gQO6UPcwEMhy
	 70aCbcYpG9Ny5Rr5qlr55IZ9KJG+Di+SDD49b7ew=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	Bean Huo <beanhuo@micron.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0552/1124] scsi: ufs: core: Disable exception work before removing hwmon
Date: Wed, 16 Dec 2026 15:44:53 +0100
Message-ID: <20261216145356.352541503@linuxfoundation.org>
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

From: Yaohan Li <shunsheng1218@gmail.com>

commit f38b29f3e677050bd3ea6f23b270934cad181dd3 upstream.

ufshcd_remove() unregisters the hwmon device while hba->eeh_work can still
be running. A SCSI completion can also queue hba->eeh_work later during
scsi_remove_host(). When the worker runs ufs_hwmon_notify_event(), it can
access the freed hwmon device and trigger a use-after-free.

Disable and drain hba->eeh_work in ufshcd_remove() before removing
hwmon. This ensures any running handler finishes while hwmon is still
present and prevents later SCSI completions during removal from requeuing
the work.

Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Reviewed-by: Bean Huo <beanhuo@micron.com>
Fixes: 322c4b29ee1f ("scsi: ufs: core: Add temperature notification exception handling")
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Link: https://patch.msgid.link/20261127072503.3922964-1-shunsheng1218@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ufs/core/ufshcd.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10956,6 +10956,7 @@ void ufshcd_remove(struct ufs_hba *hba)
 {
 	if (hba->ufs_device_wlun)
 		ufshcd_rpm_get_sync(hba);
+	disable_work_sync(&hba->eeh_work);
 	ufs_hwmon_remove(hba);
 	ufs_bsg_remove(hba);
 	ufs_rpmb_remove(hba);


