Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444867;
	b=oy1/65/e1I3P2AoXYgDxjoQBrxpxuFlKHyv3RrS1yRHfRDHJlPqSbfm6T9dDkph91bpi
	 0T9HZe+Qn0PZSozz1+sESKrPZLIJqFinNjV5o1FzKHG1eSES61BFscjmkB+SL+KezTlip
	 NHjR4dcbgnU1LCc5F38ycSMrVD1xev+lgvYK6jfrr82U0+m1cCxgw5b9P1b9EcRsxRT50
	 8OYnJVnT0x8BB/iN0cWF0zx1k9O0J0I8nftFHtoTKcKDOx3k1PGyE+HcKZoseetZSs2kn
	 0YCS/VPmuC4acT5pH1FP4/WWLhHgvdbitPPiIXm364f48t9J+/xf6jibzYFMnT8Jfeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SpadQn0+liEZynd8/ObvMuu53ov5DbN2Qrfd+I+l0D0=;
	b=Fl/ZRRK67QuK776HWxE0H/ESapiL100+NMA+G6yzoVz6GY3ZMG7i6hHTU9yXDeNCZFb3
	 whPfz0UAVFzX12cW4EADdDrtdwl+abyWxEu9LXwgorbEwPao+rANk93StoVhClfLjyysl
	 BZj0mcKMp2LGugRZasteEPTJgxszLlV43E4NzVLl4HSE5FIRgJsIzRf8vJJVwTM5Kp4SI
	 LbXjbXjsifixdrLjQBC+6XYKEP5uxQGd/Odu5dsfd8EO67XYQOIwI7G72/5lxzJg+wXMT
	 q6hxu6ptwJ8yu3sxx8a79lUowM0hE+pF/x8rhOVgeBQmyq9Uazadc6dVJbjK6VdJ5ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Btggxa4P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4A9606A338;
	Wed, 16 Dec 2026 18:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Btggxa4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D4331F01562;
	Wed, 16 Dec 2026 18:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444867;
	bh=SpadQn0+liEZynd8/ObvMuu53ov5DbN2Qrfd+I+l0D0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Btggxa4PFBacNCnFDksLW1e8O4LSaHkLk2RQ/eEzCXJwstEDZSx6/R6XrVZSP0+LP
	 WmOAZh5ABot3DvbODNDoluPJHeLm/gGNRXXZlhpaWKzCGfpfoy73FffJ7r/TvTgtAU
	 mR9kjM9qTsCf3F/62ijEjYG/UY9kz8HHYRiwoiYk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.1 260/540] ext4: check return value of blkdev_issue_flush() when initializing inode tables
Date: Wed, 16 Dec 2026 15:48:37 +0100
Message-ID: <20261216145253.396346056@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -1622,8 +1622,11 @@ int ext4_init_inode_table(struct super_b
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
@@ -3745,7 +3745,8 @@ static int ext4_run_li_request(struct ex
 	if (!ret) {
 		start_time = ktime_get_real_ns();
 		ret = ext4_init_inode_table(sb, group,
-					    elr->lr_timeout ? 0 : 1);
+					    !elr->lr_timeout &&
+					    test_opt(sb, BARRIER));
 		trace_ext4_lazy_itable_init(sb, group);
 		if (elr->lr_timeout == 0) {
 			elr->lr_timeout = nsecs_to_jiffies((ktime_get_real_ns() - start_time) *


