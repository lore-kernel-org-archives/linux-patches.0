Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441341;
	b=LLrd5bIsZ9n8lt2vyAtIQDTVHg3sj5ZGhqKExUBY3vBaXQcPUeGvxFfpCllzwyZBl5Qa
	 mQt9BjOkw1pO7RQMy6ZfYm1F82V3M9OP3VsOcbPhp2EMcC76Dh+SY8Be4441owcjWVNXf
	 aCoBQMiJGmv9tvsrJE31+Xj7m7Gefay2NARQGXnlvhbBkzgW2ddPAfVVhb3S1xqUY6hOa
	 kZ1BoX/JFtJr/wr9IIQuSK4EtcyhdQqlVe3p3Hn6AtU3jCQhNlRfFTr8J1GlyvRseWcz+
	 kuWmjWlBRdM0GO0hMcdYlCgeaFbpesXr10KNrqN4ANqzNlsbHH13P52LAKevgu1BQrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e0txPBmb9nTE6JQkrb5HeU7Z66m8ZCRP6yDICginC+8=;
	b=gAQWnAdKL3hMYu2X6Br52bCtJGcP8k/RseS5ydd8mP1+dgaoEKCPbfJqFEeN9GVeuKmg
	 fcYaNnu6ZPkmcDNdLzMMeh9DdSoStYq/2NMgOb/MlEnlG9do2q4HJicb7rE3T5j4wuM92
	 7OZq5DeosKwvJcZk3f5hDsH2rcKRdzWmytqhaloD077VU3nDSm49ayBOrOs17JfBhZBRH
	 DkEHK/JuqKPNyrPargYyk0yfgA2mfcID5jfKFleH29NRzieegt9DVvLp5rsr0jkFW5Gua
	 gDqm3grzvaKNt8peNjGG6U53UR8cqQPdk2oIxLEuMZ1tYq6GNwLJRh3SCBQhNDK8Jeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k8lM9VPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CAE606A31D;
	Wed, 16 Dec 2026 17:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k8lM9VPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06DD1F01565;
	Wed, 16 Dec 2026 17:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441340;
	bh=e0txPBmb9nTE6JQkrb5HeU7Z66m8ZCRP6yDICginC+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k8lM9VPARVuiBIDBpQpmtg5Ge3lS4x+uX5+mpp1AJffmVLvuIk190hawlea8vT+Ba
	 UAvQ4KlM+apswJAm77AuDuFlzV7X3d7r/wZOD98nq8JzSn+WFBPQPtJCd1nOTfbF8X
	 OfohGcRZH7toizevnfPbABfgeGJC/Bj1XGsjIS7E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 351/747] ext4: check return value of blkdev_issue_flush() when initializing inode tables
Date: Wed, 16 Dec 2026 15:47:01 +0100
Message-ID: <20261216145315.471491462@linuxfoundation.org>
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
@@ -1605,8 +1605,11 @@ int ext4_init_inode_table(struct super_b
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
@@ -3746,7 +3746,8 @@ static int ext4_run_li_request(struct ex
 	if (!ret) {
 		start_time = ktime_get_real_ns();
 		ret = ext4_init_inode_table(sb, group,
-					    elr->lr_timeout ? 0 : 1);
+					    !elr->lr_timeout &&
+					    test_opt(sb, BARRIER));
 		trace_ext4_lazy_itable_init(sb, group);
 		if (elr->lr_timeout == 0) {
 			elr->lr_timeout = nsecs_to_jiffies((ktime_get_real_ns() - start_time) *


