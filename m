Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440577;
	b=tb7qMJZAvrhqsU5BQTcchSAjIs1fflf4vjeKJld2QXY8sbXOFw39WSeagsFM/v6WEsfO
	 8+FcTzCjX+371zm3zuit1hsSvM4Rs8CjtCiLmwLslv+VQ2roCE74gUnMsiRuwnd2/F+P6
	 OJj+HkfSHdIM5mH1gH94LYaHSUcMHUq/dtcjde6FLPJUBUTkqZt5SXFGz7cv53DvJ7TVR
	 vWhPBE/3QdFQ7SigrVkydJmnlgBrb3n38LSVDQLGZ7it6tJ4AOV6DYyLKdw/weOTQ30PQ
	 iewVaY+bqAU9TBH83KT2foQsuVvVF1GL7GnWvERWAKFS+a09e/BRfrYfzsirlOnhdyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J7RvANT/lsiAuiWXDfx9lFRHkSOXkWsZ6FFb0ut4pJE=;
	b=yrerlgZE8mlOygDI0WoM/lOoAK8nrKlHBLwWAAhGw/FruQGsiFsU29ZvlypqgjV9pfJE
	 NggRozZYOE6z7u6EqYUDypd8/r6ZoDb9/AQpPGomSm+tuEm7XkYD02VwYDRKi2EafYd6j
	 efUTfPx3YBp3iUzoAeMac+PR2C9VdiRYTZv06EB6F2U+arARum7ZsJx43ak9HumWrGKYY
	 jAxUPkxX44fUF1Y/3NzVdbAVA64cRRMcvwh1UEZMyJbDXggd0Pqlkz87wLDOAoEOP+Mz3
	 jtn26wgW91Cen5WANfKXo/hMC+dnp1kV+3H83yn7+mLnk5jPhdajbQ+Ae8ZkD0yoA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDYOwQ3P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A08606A321;
	Wed, 16 Dec 2026 17:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDYOwQ3P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C4FA1F00936;
	Wed, 16 Dec 2026 17:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440577;
	bh=J7RvANT/lsiAuiWXDfx9lFRHkSOXkWsZ6FFb0ut4pJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FDYOwQ3Pamabq6pVrDM0Uztd3xiR43R1nPPPdsCI45tPGN+UGJPRmn7fXu3Y9WmFs
	 mWHgD+lC7hX1x6w/S7jTxiZS73Ytj/f0jGgfgbgDL4IO5yS9OSdD0Npx6703aR7Dvs
	 lehJnZUlXrSa4XM/d1y9BqI5cwTqm/vJdCcW9Q6k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>,
	Yifan Feng <evanfengff@gmail.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 118/747] erofs: keep the current mount options on remount
Date: Wed, 16 Dec 2026 15:43:08 +0100
Message-ID: <20261216145308.844059408@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index e34bdaa48666d..a8212839b32cc 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -883,7 +883,10 @@ static int erofs_init_fs_context(struct fs_context *fc)
 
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



