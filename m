Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915291;
	b=m48lgtjfT+FeqUrgDENAzdIA4Uk8bt1O3zRzbAYhUREM6nbAkO65IkpPDL4MEEEWcW5g
	 zzXr0yhimyikfPeDP2q0nlMxbPWj0E/2iX3Qh1OOHfuXwwj9Ij8fsMgt1VcoE8MWZaEkA
	 AlkzdnCANFe2RPaBI4346RwufgZKZ5m56VCXBLDXGUCDJVX9nhUwFqNS2XEsyidbDen0S
	 MuzZMg/gpBJmmkshR4wsCtoNgWfm3ELe13WsEzD71X4QYdoVR9/URNYsVI+2yv0NX8UeM
	 QtyXh/L4qMCCotyxk7iLmSv+EqYc+LEeArZVhmwjTtWKW3QGRQhN4pwRWt4M9rSIXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TgREFjKMVJ6wiONCMIN7FS4BHs6gTMOpcEv/H2IZcUA=;
	b=VOwTh6tgDvJZkfH5MpVHjglnAhRYtv8/ksJ8KwwGoTrEXUk3BNhprNwd2JRCeSQgbcBI
	 ttjXNN4vkL2N+8BcOJuK1yJmtRrODF6nAf5jXEPjoTaI3a0zHoz5pofrS/HiiU5NslBuN
	 W+DDFd9Sbp4vtTuGVamZzrl7GTTb2TENxFFEeLFYL45Leh9YiOwR3uKpO4zne5WzXNXMv
	 iNIlCIMuSNBZo7JTKEBl7eahLWnW3A4wKG+E29wWtLuJYS3DApVMenbf4fr/RwrQchHY0
	 bnq/HSpobdassyQzQLPpkrIesIFb/lQF2Ti/JbkM9JG3HFuUuMQZkZgwCwXOnmblPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="w/OeTfpU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8319606A31A;
	Thu, 10 Dec 2026 15:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w/OeTfpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038441F00936;
	Thu, 10 Dec 2026 15:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915291;
	bh=TgREFjKMVJ6wiONCMIN7FS4BHs6gTMOpcEv/H2IZcUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w/OeTfpU5ro6sILPO2HWIBBY0xPYgyGZd+4EcuBT1ieCNK8RNnKnPeYQ0XwU8TcxW
	 yVZYGcBRjlAYNq0THh9L5jBDbwzfkMpkuuUQVREF8+mYwWgBCDqeVmP8/boS4OM/Ee
	 Ck9rHVlLiYWuZhyixnn7mhAkyJwa0JZiJRPd4t2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+4a5c87a01894ca37f25c@syzkaller.appspotmail.com,
	Rafael Alejandro Diaz Cruz <rafad900@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.12 572/592] USB: gadget: Fix UAF in gadgetfs_fill_super()
Date: Thu, 10 Dec 2026 14:40:43 +0100
Message-ID: <20261210134046.638156058@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -2078,6 +2078,7 @@ gadgetfs_fill_super (struct super_block
 	dev->dentry = gadgetfs_create_file(sb, CHIP, dev, &ep0_operations);
 	if (!dev->dentry) {
 		put_dev(dev);
+		the_device = NULL;
 		goto Enomem;
 	}
 


