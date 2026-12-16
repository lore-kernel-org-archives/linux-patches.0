Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436870;
	b=NBMpQLMLE2lfXq4jQ9tWflDsPdnbJhsNvd7WkIT/OqooemyHDgGh3qZH50MD57zf18u3
	 7+H+9x/vwkoPzM/YOZuFjBbAsZ8N6lVnqy1WTnjVkF3KglpJ38StBrfs5TadvihRa069q
	 L0UAztoHPJi1PcY5ScQeEXONd/FZWfBUiY7sNFQ98B6eXVE/DMpjDV+wn3rw38msc9aar
	 WZcqYpP0w9yjBAX3KhRcaNR5/f+IrIx68tiWEIuRJ03Td3mYLgdnzcMza7DAVwymheyHB
	 T/iGPw7b2Wc+cm06gXFjYYhAcv+ZMHmybhR3O0vRyK4kft3KI3Xbr3D0XZd3hKvfvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D3XSPqZl6SNMx2uLnWFkvicbYmifckZ82MvP2oOcUVo=;
	b=ZjYjyJOzZWPxSphuRQNcG4jMFRxgb3VmEMbYnwXwymFhpYLGyXeCOh8+CwiZVAJC7bd3
	 iiL8uko4CCYq+9+xh8yKXiK9FTzLBaVnYV4u3xPfKZztbCHmT1FYvAnfUacKyLb1AGom4
	 XWEnF3tjqkFRTpnFaW4SukWrPOik8fYORFkjCH7d0eEZaHXxlxlL2puat2K7h1Uw5pRV5
	 m94pJFLcSCKKi2NIxH3SJTr8t95qTGkkG7L3+HIHc/OTNsrZvhVL+DJJi9W01/uZijV74
	 vbq2d7/QDpFbuUvElKKSd+/WdEsZLxkx6seMdvuGe54KSlMOH21ZFG1eoE2o2cuIPHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXmybnRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B48606A33B;
	Wed, 16 Dec 2026 16:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXmybnRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6D041F01562;
	Wed, 16 Dec 2026 16:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436870;
	bh=D3XSPqZl6SNMx2uLnWFkvicbYmifckZ82MvP2oOcUVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XXmybnRgxCLqoT8NEUZu/HDJ30yqaUGj5rqZejPc72mp6mTB2rxkVuNqKfVhHUTtt
	 XXH1LKShZmoAzBvmAkbBoLartRybq0pEbfnLbwE6HSKCpJoH0FMEFxub+crRb0czhl
	 j+O9+JwfPo294fLJA1wnbKa5gS1P/NgK+ztutEPc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>,
	Yifan Feng <evanfengff@gmail.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 087/986] erofs: keep the current mount options on remount
Date: Wed, 16 Dec 2026 15:39:06 +0100
Message-ID: <20261216145331.747201918@linuxfoundation.org>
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

From: Yifan Feng <evanfengff@gmail.com>

[ Upstream commit 6a23c95c701cb51f2a0d31636ba0751aa05e4b70 ]

erofs_init_fs_context() fills every new context with the default
options, and erofs_fc_reconfigure() installs them as they are.  So a
remount that does not repeat nouser_xattr, noacl, cache_strategy= and
the other options kept in struct erofs_mount_opts resets them, and the
user xattrs that nouser_xattr hid can be read again:

  # mount -t erofs -o nouser_xattr,cache_strategy=disabled /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  ro,relatime,nouser_xattr,acl,cache_strategy=disabled
  # mount -o remount,noatime /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  ro,noatime,user_xattr,acl,cache_strategy=readaround

mount(8) hides this when it is given the mount point only, because it
then passes the current options again.  Before the conversion to the
mount API a remount changed only the options that it named.

For a remount, start from the options in use.

Fixes: f57a3fe44995 ("erofs: convert to use the new mount fs_context api")
Reported-by: Ping Li <leeonion.muyu@gmail.com>
Closes: https://lore.kernel.org/r/20261118112523.3824782-1-leeonion.muyu@gmail.com
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Reviewed-by: Gao Xiang <xiang@kernel.org>
Signed-off-by: Gao Xiang (Docker) <xiang@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index b48aadd8ccb54..eaaf80c40bc20 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -904,7 +904,10 @@ static int erofs_init_fs_context(struct fs_context *fc)
 
 	idr_init(&sbi->devs->tree);
 	init_rwsem(&sbi->devs->rwsem);
-	erofs_default_options(sbi);
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		sbi->opt = EROFS_SB(fc->root->d_sb)->opt;
+	else
+		erofs_default_options(sbi);
 	fc->ops = &erofs_context_ops;
 	return 0;
 }
-- 
2.53.0



