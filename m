Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918005;
	b=ZUQIxJYuh1mcSbEDImEkAHDqKiWi1ksZ6rikx5Ei9yofXZlBQv3Bq7135GjPqApi3Hvb
	 giKGzuvwzvoSsFJGrwhg6sVek0JYinJ5fKqw3XIz5qHGX92zi/KFD32ZeRMMH4dWtj7LT
	 wZyq+2fivmDOiVKBIq5JnO0aUn4VuTKSdC3/MuGD/bgXFM492DPy2fUiB206rNbSi+eST
	 KHVIqYXG6SnV5L2t/LEEpY1aaVbNZSqkwVnD1l6JncvKAyjX4Mchx1V/uy/x7bkI0dsZ+
	 peHh2xs0DWsU/m5WD90FTCifZ4aEO/YDffE7GuAZUfOanFGm/4Wy9KjgnSu5v7h3OCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQCTkGsN8YYYi36DMyMSccnGCnnN1JNv2zGdZMJwCgM=;
	b=bz2q2sAJWLNVBZrbksWGKUB3OyfyzeZeEsaQfhKymDknlafcJtAfWU7wVOKhkBIri1mC
	 Zwf3291dg9yjpoqunQ9NphfdHk9yXCsUg1dnLHsy57ymH1QOoGS1jaKSxFz1kND1efuoR
	 f0RC+znmivz8XMfw46Wen8QDFZBSluKHx3r/rEYrZaD65N7zeI1EGU6127Qg+V/FUa494
	 97iETk573kjt2Mc0/X7RaXwzUS+b88nczLagNYPkgRCKvxaUJgWJgU5qhXo3LhZJh2l39
	 +3yEbQr0qO2RrjnTVS49vPjuCKR5hH0qn6B38EJMSoRIznuB+Q0TSHpZoZBmI/DFsAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jSGNAkW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA91606A31A;
	Thu, 10 Dec 2026 15:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jSGNAkW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3821F0092B;
	Thu, 10 Dec 2026 15:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918005;
	bh=AQCTkGsN8YYYi36DMyMSccnGCnnN1JNv2zGdZMJwCgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jSGNAkW6sw8cuYXBABRIei6av/Cp+2/YMscv9/HlNsyIZTeVz3QL5NSX7YiEXJf1J
	 AOsMKytG16yF3TIW7QksYMShAcajP7OxEdPBUb7n1r69GHGLnoeFb4aeN5H/ywbpuq
	 3nfpAMOWVbzGQxZzw+duyjWdTzT8dmSXhlYwWRJM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+4a5c87a01894ca37f25c@syzkaller.appspotmail.com,
	Rafael Alejandro Diaz Cruz <rafad900@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.1 430/443] USB: gadget: Fix UAF in gadgetfs_fill_super()
Date: Thu, 10 Dec 2026 14:40:33 +0100
Message-ID: <20261210134031.499854940@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -2060,6 +2060,7 @@ gadgetfs_fill_super (struct super_block
 	dev->dentry = gadgetfs_create_file(sb, CHIP, dev, &ep0_operations);
 	if (!dev->dentry) {
 		put_dev(dev);
+		the_device = NULL;
 		goto Enomem;
 	}
 


