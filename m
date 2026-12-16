Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436693;
	b=BDUT14v8RDHHZKe+rFMAbLkKuWp7ZoPGnl8cvhyvrvZMrRO9HA1ro58Mp0FcKWaFuPRj
	 XcIk5IHTswWewjqkOq9sZBGG6jkIlUjKMk0drL2C/ZizZJpQktW15duRZjKCdant3ICKO
	 /Ah6Y4smetK+j+BE5+2S0iTziXGSFuSfc2BBXsl2zA4S93hchfmzzIrMaFHGvvxwpNv/K
	 KsvJzPHr7kWOAwXacBpd2dp+5q4fml1QuwtZ0dj72r6czQOwzdJ2ncfyHjExtgJTMTcuG
	 Q3TstHzjO2IdUJenVrmkG6AZmSE3oDkBssU4wnOqAb6vu9Sx1K48mZUW4bjd59S1AqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XHh+a+GdPtj/ThjyQqeR5guTQCnCJdE9X2HxABStkvY=;
	b=L4f0ckEQY1nRoAZpsiaXTb7r9LqHnHgp3KDfwBx/VLEPQTqeQgGLWT0D8+ktXZjyrf1/
	 GAImi64w7g8pmWGzjpgum8RC7ZmYA3QuuEV/kUXpAQfbcB4yPxx2m8bjpKHRU8OwsCpzH
	 woQ/wJ5vPUixhgExldRTRauDhvB5yQTQipH0lx7eAi0LB+oO6Tj79QiJT1yD7nKutoQOD
	 eg+c135iwpSB7WTlL0cEmBLwDObs08Qpepx1wl6/AnZ33Bw+MHNE8Dytds5oNs/6Naqsn
	 /QHpjDPPzcvj84ix+7Wzs48W9MVxJ12ekCWNVj4KuTcMBqqZN8DbHp2+6L1LZITidLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lhzVXLap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCCE606A31D;
	Wed, 16 Dec 2026 15:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lhzVXLap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2E11F01562;
	Wed, 16 Dec 2026 15:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436693;
	bh=XHh+a+GdPtj/ThjyQqeR5guTQCnCJdE9X2HxABStkvY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lhzVXLapWsyni7wMyodLwjui8qs6SYWEJamdrv80/mOCkx6JGGna8Le7iGCEGADok
	 qY7PSfu9jUpvduPfsR2QqoJKciL+c61ZHRZ/a+Jk1z5G8mF9AA3TWvaGf3Pdvrt3yC
	 vKcWeQQ6vYwWpZZL/rPgpGJdl3NZ4a0JyN0KRIXM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yang Xiuwei <yangxiuwei@kylinos.cn>,
	David Sterba <dsterba@suse.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 018/986] btrfs: dont stash io_uring encoded data across -EAGAIN
Date: Wed, 16 Dec 2026 15:37:57 +0100
Message-ID: <20261216145329.848190059@linuxfoundation.org>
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

From: Yang Xiuwei <yangxiuwei@kylinos.cn>

commit 51562a8cb11628d3a5e105b4c347ec5473e5745f upstream.

Returning -EAGAIN while leaving btrfs_uring_encoded_data in the cmd PDU
leaks if the request is cancelled or the ring exits before reissue.
io_uring does not free driver PDU allocations on cleanup.

Write: io_queue_sqe() always issues with IO_URING_F_NONBLOCK first, so
return -EAGAIN before allocating and free data on every exit.

Read: free on nowait -EAGAIN too; only -EIOCBQUEUED keeps the allocation
for btrfs_uring_read_finished().

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Fixes: e32dcdb0af9f ("btrfs: add io_uring interface for encoded writes")
Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/ioctl.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 4484ac0e1de19..b12992a561fcb 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4904,7 +4904,7 @@ static int btrfs_uring_encoded_read(struct io_uring_cmd *cmd, unsigned int issue
 	ret = btrfs_encoded_read(&kiocb, &data->iter, &data->args, &cached_state,
 				 &disk_bytenr, &disk_io_size);
 	if (ret == -EAGAIN)
-		goto out_acct;
+		goto out_free;
 	if (ret < 0 && ret != -EIOCBQUEUED)
 		goto out_free;
 
@@ -4946,8 +4946,10 @@ static int btrfs_uring_encoded_read(struct io_uring_cmd *cmd, unsigned int issue
 		add_rchar(current, ret);
 	inc_syscr(current);
 
-	if (ret != -EIOCBQUEUED && ret != -EAGAIN)
+	if (ret != -EIOCBQUEUED) {
 		kfree(data);
+		bc->data = NULL;
+	}
 
 	return ret;
 }
@@ -4982,6 +4984,11 @@ static int btrfs_uring_encoded_write(struct io_uring_cmd *cmd, unsigned int issu
 		goto out_acct;
 	}
 
+	if (issue_flags & IO_URING_F_NONBLOCK) {
+		ret = -EAGAIN;
+		goto out_acct;
+	}
+
 	if (!data) {
 		data = kzalloc(sizeof(*data), GFP_NOFS);
 		if (!data) {
@@ -5050,11 +5057,6 @@ static int btrfs_uring_encoded_write(struct io_uring_cmd *cmd, unsigned int issu
 		}
 	}
 
-	if (issue_flags & IO_URING_F_NONBLOCK) {
-		ret = -EAGAIN;
-		goto out_acct;
-	}
-
 	pos = data->args.offset;
 	ret = rw_verify_area(WRITE, file, &pos, data->args.len);
 	if (ret < 0)
@@ -5080,8 +5082,8 @@ static int btrfs_uring_encoded_write(struct io_uring_cmd *cmd, unsigned int issu
 		add_wchar(current, ret);
 	inc_syscw(current);
 
-	if (ret != -EAGAIN)
-		kfree(data);
+	kfree(data);
+	bc->data = NULL;
 	return ret;
 }
 
-- 
2.53.0



