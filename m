Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438528;
	b=U76ggGeJqQt62sCxa42WBSb3ws8zDhhtIyvhMgOd30a3EJhKr43OYem7yNUrh6CAbt5w
	 TJMBNkLXqHDm5aLBsE2bxaGq4TkAeWBchf4Mtuj4nTFLD8zEEa1BFFKAgfKK+7/NzKIj/
	 8raXmCRT9TWjLxwEeeVXH9HBz2kFr/O2OIIsrt4JtfjmDBXy2xy5rQAZwKj0btLcO7KBR
	 iwr2at/H4zWQcw0jf276myLDaSmVbgAGsfNvRHgGy3J+Qgi/QhJGbzEnseUloivKadSqf
	 O3pV7tmQsFKVEs7Wug/vj7dwT+nYJmWO2XPTHCxP7tOUwMjy47eRQUIId4wRdG8lDKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vjzBNqS5lOpYr24F5PWjVDkaZLUkPZ7ZRDs1BtUf3aA=;
	b=Rt9Il9LDvmUi1TIDQZiUVIlst4vZM8lYkQ1NCX5Csnjxrq3SoacfsXNRXvu/9776051c
	 19IW0L9VgidgUrydqTH9kpFYZU+CdZl2SX2n0nIenpQ7cz2mwJEjw2wbPtlcyXoA587cu
	 7S+wsblODAzpjwqepO/ch3iXOvgp+8nZYAVrQ+ieO0vpSsNWEQJcxvQiSrJazbhembcPl
	 3sO6mO6M7K/XkU38bsJx+COjl75NSoRUaaRRmrqWH2LU7q1cawHbJBOV61PBoBO0KeMnh
	 RwUFE9ikD9Kz13SRiI1pyY1qd3YKGzQOUbDhTQxQcwm9yZgcfRGhnf2bNmtHmUYlWWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvlcnHkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E90606A31D;
	Wed, 16 Dec 2026 16:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvlcnHkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE0C1F00936;
	Wed, 16 Dec 2026 16:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438527;
	bh=vjzBNqS5lOpYr24F5PWjVDkaZLUkPZ7ZRDs1BtUf3aA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AvlcnHkXasjE4+XfKi5zlW0+pgM82Y6lwVlLY9nxDO3Bn4wT2gaQcuBTf/fOxUeoV
	 syG6b3gH7ZhyI5AimZcrvd44I+kwFYsVB6jMpIHB4HjxDbDITMEwErrSinde0H8yLk
	 cwJvo+Ecj3ZTuOaNIR+IwYQgmE4YpCWLyc5PkqBI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 375/986] ext4: check return value of blkdev_issue_flush() when initializing inode tables
Date: Wed, 16 Dec 2026 15:43:54 +0100
Message-ID: <20261216145338.204804598@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit 8a72b083d8bcdb37bff6d42da679df528b16b452 upstream.

When lazily zeroing an inode table, ext4_init_inode_table() issues a
cache flush to make sure the zeroed blocks have reached the disk
before setting the EXT4_BG_INODE_ZEROED flag, but the return value is
ignored.  If the cache flush fails, the inode table is still marked as
initialized, and a subsequent crash can leave the table containing
stale data from the previous use of the disk, which may then be
exposed to user space through newly allocated inodes.

Check the return value of blkdev_issue_flush() and leave
EXT4_BG_INODE_ZEROED unset if the cache flush fails, so that the inode
table zeroing is retried on the next mount.

Since a cache flush failure now aborts the lazy inode table
initialization, also pass the barrier mount option down to
ext4_init_inode_table(), consistent with the other cache flushes in
ext4 and jbd2 which are issued only when the barrier option is
enabled.  This keeps file systems mounted with nobarrier working on
devices with failing cache flushes.

Fixes: a107e5a3a473a ("Merge branch 'next' into upstream-merge")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Link: https://patch.msgid.link/20261013082331.2089623-2-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ialloc.c |    7 +++++--
 fs/ext4/super.c  |    3 ++-
 2 files changed, 7 insertions(+), 3 deletions(-)

--- a/fs/ext4/ialloc.c
+++ b/fs/ext4/ialloc.c
@@ -1608,8 +1608,11 @@ int ext4_init_inode_table(struct super_b
 	ret = sb_issue_zeroout(sb, blk, num, GFP_NOFS);
 	if (ret < 0)
 		goto err_out;
-	if (barrier)
-		blkdev_issue_flush(sb->s_bdev);
+	if (barrier) {
+		ret = blkdev_issue_flush(sb->s_bdev);
+		if (ret)
+			goto err_out;
+	}
 
 skip_zeroout:
 	ext4_lock_group(sb, group);
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -3748,7 +3748,8 @@ static int ext4_run_li_request(struct ex
 	if (!ret) {
 		start_time = ktime_get_ns();
 		ret = ext4_init_inode_table(sb, group,
-					    elr->lr_timeout ? 0 : 1);
+					    !elr->lr_timeout &&
+					    test_opt(sb, BARRIER));
 		trace_ext4_lazy_itable_init(sb, group);
 		if (elr->lr_timeout == 0) {
 			elr->lr_timeout = nsecs_to_jiffies((ktime_get_ns() - start_time) *


