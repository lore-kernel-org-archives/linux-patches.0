Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386693;
	b=u/us0P6Hh+15FAeiFiXL/akSAtjQ5PMFtVveDBEhc/fNd95/22aPaoXSTQoTXMF9Xhzy
	 sTfNUdBXu27t9uqmgdNiXtrjTG25F6pEF932ZM2k0V5Z4xpU1JeB1OZY5X8P1Mq4XHmo5
	 EUnBsADzo8nRgcuQ3yzUV95lulSZZ1PFBIEu13V3N+sS3lWkx+xB2Y7ZAGsEu/eT+4vUk
	 xMIYfWADvfivxLdevyT8aE/SZYRMSPte4K7SiLiHiMOAS+cDx06M4NJb8xj7b9wHp/t4v
	 YvdxJ2eO9Iv60V/PXxKRhESc819ZpiwVir8fMFUHC2f8mHT/nAEqkrybImBmBG62VGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0bC7fGALaT3XvtNyTx+DbtMoLZ9r/f15q7DQtSxdcZI=;
	b=oA5r4vtX4KHMegIwo0SP0+WAmxgs9T5Kc9pB+xFL0L98ccXrrSUyA2Rv74UghMjmwbUf
	 ECZCcWOZ4HdZ5FhsTQovrmcp/JsdCXJIx/rnCCx/9mW3rMtWjpPO0SOHifAgS9CaFW9yW
	 KOt37PACD49aFfFVcs2F/YLyuOP9+0JcNAfN4kaWH1GFfrNVoKtoDfdfnc7uPcepVQHDE
	 ziPvcBvVJn8oGhpmeQygBGmARBJoSdiSXt5sMmmTZYL2HNp26LcMdfPs1/TzTqYChjD43
	 h987os63ho+jpeZwkSN9wMal9JciJ+cVW9+Mr770EvT/N5WN1bVXIPDdMK+6jocI+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUd2qHph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA39606A32C;
	Fri,  4 Dec 2026 12:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUd2qHph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C89C1F000C2;
	Fri,  4 Dec 2026 12:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386693;
	bh=0bC7fGALaT3XvtNyTx+DbtMoLZ9r/f15q7DQtSxdcZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VUd2qHphQCxfVBxWzuQiLhIpD8/39Sld1gyb7RnUH8XQtDHAeE7kouodi3ERMe5Wk
	 64TdO1QyvGVMu1zANuziwOKUQW2t5raIE2nOMh4sYqWuWtkhu2//BQJjniB0XbYJSW
	 /RdPKfSQipMOqu3o42P5E+KxPX7WHTrj0KilFEGc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xue Haolin <xuehaolin@uniontech.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1031/1167] fbdev: sstfb: Error out if pixclock equals zero
Date: Fri,  4 Dec 2026 19:07:38 +0900
Message-ID: <20261204100729.056060524@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Xue Haolin <xuehaolin@uniontech.com>

commit f37d206e145d25607c6a8e920d7bb643d203a1f7 upstream.

The userspace program could pass any values to the driver through
ioctl() interface. If the driver doesn't check the value of pixclock,
it may cause divide-by-zero error.

sstfb_check_var() calls PICOS2KHZ(var->pixclock) which expands to
1000000000UL / var->pixclock. If var->pixclock is zero, this causes
a divide-by-zero exception.

Fix this by checking whether pixclock is zero at the beginning of
sstfb_check_var(), before it is used as a divisor.

This is similar to CVE-2022-3061 in i740fb which was fixed by
commit 15cf0b82271b ("video: fbdev: i740fb: Error out if
'pixclock' equals zero"), and the fix in savagefb by
commit 04e5eac8f3ab ("fbdev: savage: Error out if pixclock equals zero").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Xue Haolin <xuehaolin@uniontech.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/sstfb.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/video/fbdev/sstfb.c
+++ b/drivers/video/fbdev/sstfb.c
@@ -359,6 +359,9 @@ static int sstfb_check_var(struct fb_var
 	int tiles_in_X, real_length;
 	unsigned int freq;
 
+	if (!var->pixclock)
+		return -EINVAL;
+
 	if (sst_calc_pll(PICOS2KHZ(var->pixclock), &freq, &par->pll)) {
 		printk(KERN_ERR "sstfb: Pixclock at %ld KHZ out of range\n",
 				PICOS2KHZ(var->pixclock));


