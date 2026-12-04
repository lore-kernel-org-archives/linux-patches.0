Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383515;
	b=qz+bw6PW+w1CaKHfSZMNBPQ6p4jWV87clNV3mLK9+kEVEIebtEdjbESNzGT6yk/ufIEl
	 qqKafRs4q1hAGK9FGaJcmFirtSJfSmYx6ipERfD0SLVFB35Edy/Sq8jeLzDmTYgL9dvnb
	 CzQFwxrYKdymCvIx1uBW16bAYeyMujZrclRLBWKFPly9vQiwH2oTbEOtJdac7CdfLKoas
	 FSd4hXnlWp8Ij+KeTeTsXqZ3w8ddTDeomZZVRtzoK6KaLR7wwT5apbwFHWL16mW83Ocj5
	 SU45h3wbe6TFfOsvpq2bomLVVCicfZ2ZAH1JqpRDp06vqvP0ILmUYeSxmzUuIKG7ARg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aKyzd3Ny2pbBcLiPnaBJXQcnCz8ENoyhp08/V9XZST8=;
	b=CR167vRRO1cS12W68A4/JTooTR8zHaUTJvTST2tfB5ZmhJwfjRXqGuCgrN+fgdnc0yDt
	 3JrxYF+z5qOgb1naRZU5Ij2xZ3dVzYG+8soXq2yXkLBt5/dbYGzHgX4HvpKl8SZepWQez
	 IGOh9h+gklxPKQIjsemzXYVv+j+Qbcp0AYv+lPyQynQLEc5tk8psBT7lyKYiZIb8tE11C
	 YUi66wRC43WS7eikojeXw8PfhZ1rZXGvyEcYPZWQ9foo7bPcKUqs4Cka93WAqe3Gre/ED
	 5X6ChgoQRWHI99LWyG7hvijhgsPeLis21CBDgUzfTSpWV+ctNgtYvb6AkQdI2KPJkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vuV0IxP1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE0C606A322;
	Fri,  4 Dec 2026 11:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vuV0IxP1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5721F000C2;
	Fri,  4 Dec 2026 11:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383515;
	bh=aKyzd3Ny2pbBcLiPnaBJXQcnCz8ENoyhp08/V9XZST8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vuV0IxP1o3pslxeD48l2oKEkMSim9FyidZEr/EpgKUG/D/KYRNchsqZagM8mt+3b2
	 Tf4ckSPRAHAT0k4ejNUrcsN05ed1yxkGCNk453Dmu9JyGcPgVEGO6Ja5Mu/cxzPp6s
	 1nJHR8oo6qZ1JaRmNtlXTdUqBfSRBK1PICKLtfLQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 255/555] btrfs: pass struct btrfs_inode to btrfs_double_mmap_unlock()
Date: Fri,  4 Dec 2026 19:04:58 +0900
Message-ID: <20261204100618.852677375@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: David Sterba <dsterba@suse.com>

[ Upstream commit 651cef46116f33c0897dc814b4c0ff5df43470c7 ]

Pass a struct btrfs_inode to btrfs_double_mmap_unlock() as it's an
internal interface, allowing to remove some use of BTRFS_I.

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: ad4bb983915d ("btrfs: fix race between concurrent sync direct IO writes")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/reflink.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 233a5df967a40..9033fa5e1dd00 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -680,10 +680,10 @@ static void btrfs_double_mmap_lock(struct btrfs_inode *inode1, struct btrfs_inod
 	down_write_nested(&inode2->i_mmap_lock, SINGLE_DEPTH_NESTING);
 }
 
-static void btrfs_double_mmap_unlock(struct inode *inode1, struct inode *inode2)
+static void btrfs_double_mmap_unlock(struct btrfs_inode *inode1, struct btrfs_inode *inode2)
 {
-	up_write(&BTRFS_I(inode1)->i_mmap_lock);
-	up_write(&BTRFS_I(inode2)->i_mmap_lock);
+	up_write(&inode1->i_mmap_lock);
+	up_write(&inode2->i_mmap_lock);
 }
 
 static int btrfs_extent_same_range(struct inode *src, u64 loff, u64 len,
@@ -947,7 +947,7 @@ loff_t btrfs_remap_file_range(struct file *src_file, loff_t off,
 	if (same_inode) {
 		btrfs_inode_unlock(BTRFS_I(src_inode), BTRFS_ILOCK_MMAP);
 	} else {
-		btrfs_double_mmap_unlock(src_inode, dst_inode);
+		btrfs_double_mmap_unlock(BTRFS_I(src_inode), BTRFS_I(dst_inode));
 		unlock_two_nondirectories(src_inode, dst_inode);
 	}
 
-- 
2.53.0



