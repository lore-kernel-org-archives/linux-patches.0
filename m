Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442596;
	b=v4d8xJn3TmCZ3ogVW6G5tQPhhJXbVmN3bbb9PgqmwqgZP1yotF/GJprKeIK4f/z6ZJsF
	 eUP7WLTe2f27HEU9CMW3ewbQsPtQl5RjRl8v53IFzia+yJTHMJxpgs8m9TzGQAH+yw0LL
	 khG9gnXmE71dFqGWEBE3WYCcwCrGdpJcv7kAsjVXuQeTWTkM6tLlyK0EpIzbn+fZ43w+C
	 G1UkaqHdWroa5aUSA8Q7E0pk2DbkknK0B3asF/fsZbx57vHRKh5NIge10EET+HZdOi3PC
	 L5m6iODTFaXtuvSwb9qRo97whEkxWlf0LPwTmiFN1ja6P7Cnhvoh5+FBEskVwPRpBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QdNNH7Z8pA2ePV2+jQUvtbmsevDHFBywDVCn2r1FU+M=;
	b=ummFvIbQGTDxe8LOsQOaerVTHBTKdDhgYaoXQCJYgdSedSQ/wMdrYL0/TTWKE/nvdORW
	 NQvFsa/B7fQg89MjRMnHJgcQ2NAmEX3iaHIuttb16F5MXnDup2J+LWQQ0rzlkwUhkAguE
	 150pIXACCDjqb34bGCvKpn1WyvwS8BXKco/ezKwJ45JcjtnH8vd3nl9Jelgiaym6EelYI
	 1mDkClStbRT29KOU8owGpeSBRKAXsz408pU6V9Spv6SVfswmoWTHOH8llu4eGKvH4LQmh
	 Rjrp5hsVx1YcyPMqYFqPIO/zx9YeQEW+byTTQlTKkkHo9A4sUGonRnBSICmQAAtgUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qa3fa758;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFAF606A31D;
	Wed, 16 Dec 2026 17:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qa3fa758
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7AC1F01562;
	Wed, 16 Dec 2026 17:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442596;
	bh=QdNNH7Z8pA2ePV2+jQUvtbmsevDHFBywDVCn2r1FU+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qa3fa758W640mXQLZPv6BTmnGGJBS7Q2UVhoQ7RGPGjSvqLT7fBk0s/6dk9yg1lO8
	 Z2smJCqMKxPn0pm8fs42imuEf8YLgNAHPLv8JMwuhTnOwAD5AL9Gv4UKLAeQ2Hf8fm
	 asU3ZhnielFWV7HPXRrO0355BeBXD/AlbtrpZoZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>,
	Yifan Feng <evanfengff@gmail.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 093/631] erofs: keep the current mount options on remount
Date: Wed, 16 Dec 2026 15:44:29 +0100
Message-ID: <20261216145256.562305237@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 113414e6f35b9..356aac647583b 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -779,7 +779,10 @@ static int erofs_init_fs_context(struct fs_context *fc)
 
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



