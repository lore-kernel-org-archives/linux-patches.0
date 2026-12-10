Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911496;
	b=XYuz81OLx7VMUSegHlhrCGIai/6k3HwVkpPtVAPKBA9TCwPB2pA8RPsZ5zFp4ZNphj5a
	 es2dWqIKrk0/EmkJZ/ZsEHmi2kcELeLOpaOh+v72fTVJCESNOKycdPF03g7xvDj7izODQ
	 Zm9Cqox1ZeTSxA1tvnhJsCZwef2e9HTN15bC5SR1t/mo2gud7w2Geam58s5qxLtYoHjyS
	 l8fsg9WMnM82Yjnin+CF/AwOZmFcERuv5P8PFT8ge53DanUmAcaggb8sMyCf8q47Hrth4
	 I2RPYL71cRSsdy53dRO0qCn6AQPN8vqJJvUxFzrAEgl5qBQeMsPrC8K+e16Mhnba3HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUYW4pHpRSEhW6MTKyKXc+bvnLMi9a1Avy3UNnjNxuI=;
	b=YAkK61Awfa+DIuaz3mMSHNbqdEOInawKvuCABluBqPQhRfzbcNcV/ijErI56p0TVs34I
	 D4KevrrwqW7SpdGlIXaEaWzhETPlSo6uRUIQyDcmWoTt+waSZWHuYXm+KWPeRnuPmrnDd
	 /r/raBInUSHtUCd9/f3o70WcJGcqHxJhXMAG+MuFH/yGoGjwV8m32g84FifxKqi7Cx904
	 7zuWxnl+lfsFyK3+TGR33qpXEd0XgcESLfjG9vZGWSKZ4p/oJz3XIvoHnK1jSUnfglBro
	 DMPvhd+Wpm8gWBmMt33Nx9uCD3Z3Ie/gWhpwy8jykrMzD3pFQRf956T59ZTCH9Bwulw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jmZyp3wl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE48606A32F;
	Thu, 10 Dec 2026 14:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jmZyp3wl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870CD1F00A11;
	Thu, 10 Dec 2026 14:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911496;
	bh=NUYW4pHpRSEhW6MTKyKXc+bvnLMi9a1Avy3UNnjNxuI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jmZyp3wlSySmRbN+cVeDvpwAmzMvwFAfWMnIVKpJupq4HUaYYDKpma3Jz0yYghVql
	 ORc/kKFuyamz/84VJFXvSxlCX/uG0GvY720zw9lwUr8XtTScGaSVLCxn50ptDubni4
	 fiIGgPfR7Lo5tFJ+LIg8dkVVS8UgiTDv/jZ3K6P8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+4a5c87a01894ca37f25c@syzkaller.appspotmail.com,
	Rafael Alejandro Diaz Cruz <rafad900@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 7.3 485/509] USB: gadget: Fix UAF in gadgetfs_fill_super()
Date: Thu, 10 Dec 2026 14:40:32 +0100
Message-ID: <20261210134036.219995403@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Rafael Alejandro Diaz Cruz <rafad900@gmail.com>

commit a784e99201af43d07fcd5cebd4ac00c1c7865443 upstream.

When gadgetfs_fill_super() fails, it's error path calls
put_dev() which drops refcount inside the_device to 0
and frees the objet. But the_device pointer is not
cleared, leading to point at freed memory.

VFS will then call gadgetfs_kill_sb() after mount
failure leading to put_dev() to be called on the
already freed pointer.

Fix by setting the_device = NULL during error path
before calling put_dev() inside gadgetfs_fill_super()
so that gadgetfs_kill_sb() skips put_dev().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable <stable@kernel.org>
Reported-by: syzbot+4a5c87a01894ca37f25c@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=4a5c87a01894ca37f25c
Signed-off-by: Rafael Alejandro Diaz Cruz <rafad900@gmail.com>
Reviewed-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20260905003558.1686039-1-rafad900@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/legacy/inode.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -2070,6 +2070,7 @@ gadgetfs_fill_super (struct super_block
 	rc = gadgetfs_create_file(sb, CHIP, dev, &ep0_operations);
 	if (rc) {
 		put_dev(dev);
+		the_device = NULL;
 		goto Enomem;
 	}
 


