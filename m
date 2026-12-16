Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433046;
	b=2iHpjvsBJTYGKJ5oivT18EPkOfTj+LNoicSwBK7fDavjUxaCM/+axfR8iRhuEhXwfcDs
	 oYkbOuk4ZmUyt331D9oFxbRNDpltn7WcKziJZVuARU63P+dTfY8Jp724PNzo8ZAvHeQRY
	 6OkXEgXGKCe2UjUWoyNlqEt9N7uflQs2SRT/PX13YPBVHpqqdkfJcdNHxnLyov7MG2qts
	 52P9bz3rbR0+GkwqnjSS6eiNteVfXNfTxes4JqUONOPgvOjUV5VNPhfak5CCvhszpnHpx
	 uyz2+Co5mi/T8WMJw+pxC4/tqUWO5XXTvYhiIBksYFIYzluivpLcHnigb5LiY4Ussiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MlQPaL5LdX95GbW4jNG1kzlNeCxPeP81siWhmuBQadI=;
	b=urbnkAeLMIgj6DAx4YtQ+LxOWm/g8H4kUAemoo90aL9pDOBwc9FxITPr2i/xmDYCcj63
	 Ppp4PlEfod+rK1CYniIy/hwsYTcISS+HaDTXOnslPZtfUsrzME1APbRp1Oyayu2/z5EAS
	 lfNWmMnTphP7EgpyGbXyU0AVgjXW0KRouph4enOskGHhmdEaeBp1Dzlwy7l54QaHoSO5y
	 G2HYFb55lp3xwg3u0IyqUZ5isBzLe2yybO04aYPD08UfDW/K+H8mtLP8E0rvPEjqhPHGF
	 df0ljYfR2Fzin8ENmG+lr7l11crEVjo5b4jL6fMMeEJlzWJ7idI1mxfHn4UOL32cZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fjFtiwhz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71836606A327;
	Wed, 16 Dec 2026 14:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fjFtiwhz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B621F00936;
	Wed, 16 Dec 2026 14:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433046;
	bh=MlQPaL5LdX95GbW4jNG1kzlNeCxPeP81siWhmuBQadI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fjFtiwhzeSv9RgrsX3tJTHfIHHUIB7UYkUqSVe3Kp6xvb7l3Tq7tu645DiC3rwPjR
	 sAbBb5su2eGJkcO/b82bFhDu01XMP59JpZEYlrAjj5Z/GDmEC/sWj4I6LsFsSw5hH6
	 npnICnP0jQeCcnmed/Zwt4GtsXFAuVmIz+rj0nRY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>,
	Yifan Feng <evanfengff@gmail.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0064/1124] erofs: keep the current mount options on remount
Date: Wed, 16 Dec 2026 15:36:45 +0100
Message-ID: <20261216145344.261742428@linuxfoundation.org>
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
index c2c652522fade..9052c254b6d06 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -999,7 +999,10 @@ static int erofs_init_fs_context(struct fs_context *fc)
 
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



