Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916753;
	b=HBU8gTz85CVA+1naB2Qxgj3BzQ5ZL+oW1o37jfMHXqD09qcHejQ1vUU5PdzofP4EwvFg
	 OA4fPAhmRCF78yxW1Pzp2vaERJreTOUyV7XrPEBlpuF1J6I5SAhLcSBCHLokHowTwfjzP
	 HFqYaogOdf9i1wRj70mXjUuuJwexyE8V4t0tovI9GmQUhyOTUfR8CxGyEaVJFIM+OOK0K
	 8IfMCslqmSmJKgZVIKOX5mcjDyptznOH7mLqOXb+gaRwSqGcZ4UHjMNHrq5h+ghYNgIvA
	 C1omC0gHtUQyuEOuR+Snp/z40un8uR48vDl9b4QpBR/9CZ4Rba7sShNLY9M3fVUfsjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iIp2OYLLZUdj0R09otXBFF1ftw/Ow3LMIQUT7fp5OGA=;
	b=WAsvHR9QJbGfygeqaDhq+mz+EddjHA4RquTprF/5LMzeAuWejHMeezONfj7boVs4dkJL
	 0nuQXaHDYFfzzK04ySzbODIxq+sbc0gma+vbVrV86slFYTkWBQGEF7soQBW4sxJHme7hf
	 lq93kWp9ugiAfEj1QHK8+RXpeLyKRHcSoIJTEy0WJoPljeuF2wmHHYRnriGtnZYcXNbps
	 C+HHClA1/Kg3UPjqPi97AstwClIg14hBSCofjCn2OSriUa5rPRtYDRegyy8/oShnOpLuo
	 kTukG1gdIQYdU0bSzVpPSqfrgZa6S2lEF7ETIBP9adUxJ2Ug/8X9oRV/82pkHRRODbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S8JL2HkG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B839F606A325;
	Thu, 10 Dec 2026 15:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S8JL2HkG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155021F00A10;
	Thu, 10 Dec 2026 15:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916753;
	bh=iIp2OYLLZUdj0R09otXBFF1ftw/Ow3LMIQUT7fp5OGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S8JL2HkGKuLNAl6rU+johUc1eq+MBTrm2dm8QCgHL5GYgk6NrUS4yHI+oiCwu6tAT
	 Q6rYk4v7C/y6KovKGDMfLqeKesLH5BmwraL2l4q06DT/yBV5tGPkidAhPayevIvcHS
	 yDELHiV+A3jamYzd0CDHrXY/54WSFjZwRCrJaevY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+4a5c87a01894ca37f25c@syzkaller.appspotmail.com,
	Rafael Alejandro Diaz Cruz <rafad900@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.6 488/502] USB: gadget: Fix UAF in gadgetfs_fill_super()
Date: Thu, 10 Dec 2026 14:40:36 +0100
Message-ID: <20261210134036.058235516@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -2059,6 +2059,7 @@ gadgetfs_fill_super (struct super_block
 	dev->dentry = gadgetfs_create_file(sb, CHIP, dev, &ep0_operations);
 	if (!dev->dentry) {
 		put_dev(dev);
+		the_device = NULL;
 		goto Enomem;
 	}
 


