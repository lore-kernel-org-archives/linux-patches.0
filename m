Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445197;
	b=VuIvDlHYpyM91BW53dI35q8S8F2jUvW0nEybcPzqfC7WjzI775RdArThiQiPwbAtcJYA
	 lIEu5mdXd6pkHL9zn7z/9JOt06HadMBocb7V7c63vbMqRZgyn02kcJIHN1SjGdpw1kPn1
	 S6dewhST/R166BzEfjcU5Yd6/PLWlLMYeKXvemjTHpfxQP0SJAjfDRMJ+gtTiimTjnOGQ
	 aJCzVbdf3NaagPGrRcb5nxxAP0QdwPCPmfy4WIYZiO65Uqf35SuexCZbbFsJ4M3dTG+y6
	 RF8E9dX0L+GD41LTNwG6Nw2V2SfC3CP2Xw1KzNmC+S/OI3NxamVBTlhUf6qk9cBeJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LJJzddQr05DPRIfoMgyDmDU0THW0bSYGYO7DsO/uetY=;
	b=a5+B4kR6ctSKmPa74SXkVRnVyTAoViJQxS1coqtWrGP5WAhOR5CgV+7DAU3PaJidagDX
	 pXxWejkOHItC6ZsQb3nz+EeFn5t4bV8wJf5Vr0+gN7iUPFtpwyXqq9auHrF8eqlpK6EOT
	 FztcyxAio8ITVQkNgRdo6nceK76kdk5ZCYtg/39AOQ00ZvB7HgT6LKLJD1VUQnX79YJJJ
	 e80tnOfFfDOWisJ3yg3/5BbvPam+N5LYFXu+Pp/ShPbRS07DTrB8uMKQwqwv9RMTBIHAN
	 TWsjjzcbJQWcmygz3RAf/hHGR2cCvO+aZqkyGKXMsYKJvkHa5oGPjmGYtFuQ+svh+bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vEGMhorH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6B5606A320;
	Wed, 16 Dec 2026 18:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vEGMhorH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB1A1F00936;
	Wed, 16 Dec 2026 18:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445197;
	bh=LJJzddQr05DPRIfoMgyDmDU0THW0bSYGYO7DsO/uetY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vEGMhorHiATIksnO1BUs6aghTiYHR2mcFU+k/0fTkHKouCsYF9CfhjqDC5efwWY1q
	 VCxE7umemFrPx0ptvtcVTTdZ1JWpsFtqrHe5SATX7NdrvZLk9cONQiCRyLwP5ymGr5
	 sQAMzM8OcifA5tXG1ABZ38E/v8/TzXYA+bnPkGko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lauri Gates <lauri.gates@gmail.com>,
	Carlos Maiolino <cmaiolino@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 375/540] xfs: force all shared extent swap to use rmap shared path
Date: Wed, 16 Dec 2026 15:50:32 +0100
Message-ID: <20261216145256.684473734@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Carlos Maiolino <cem@kernel.org>

[ Upstream commit c4f79502c168f1694109ab91afa5e57a678787e1 ]

Currently when swapping inodes with shared extents in a rmap enabled FS,
we enforce the rmap updates to use the rmap_shared path only when the
target inode has shared extents, but we should also be using the
rmap_shared path for the case when only the source inode's extent is
shared.

Reported-by: Lauri Gates <lauri.gates@gmail.com>
Fixes: 1f08af52e7c9 ("xfs: implement swapext for rmap filesystems")
Cc: stable@vger.kernel.org
Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
[ sashal: Inlined the upstream reflink flag helper’s logic into xfs_swap_extents() because the helper was missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/xfs/xfs_bmap_util.c | 49 +++++++++++++++++++++---------------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index fc72957ae4af3..dabcba2068730 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -1401,17 +1401,6 @@ xfs_swap_extent_rmap(
 	xfs_filblks_t			ilen;
 	xfs_filblks_t			rlen;
 	int				nimaps;
-	uint64_t			tip_flags2;
-
-	/*
-	 * If the source file has shared blocks, we must flag the donor
-	 * file as having shared blocks so that we get the shared-block
-	 * rmap functions when we go to fix up the rmaps.  The flags
-	 * will be switch for reals later.
-	 */
-	tip_flags2 = tip->i_diflags2;
-	if (ip->i_diflags2 & XFS_DIFLAG2_REFLINK)
-		tip->i_diflags2 |= XFS_DIFLAG2_REFLINK;
 
 	offset_fsb = 0;
 	end_fsb = XFS_B_TO_FSB(ip->i_mount, i_size_read(VFS_I(ip)));
@@ -1504,12 +1493,10 @@ xfs_swap_extent_rmap(
 		offset_fsb += ilen;
 	}
 
-	tip->i_diflags2 = tip_flags2;
 	return 0;
 
 out:
 	trace_xfs_swap_extent_rmap_error(ip, error, _RET_IP_);
-	tip->i_diflags2 = tip_flags2;
 	return error;
 }
 
@@ -1663,7 +1650,6 @@ xfs_swap_extents(
 	struct xfs_bstat	*sbp = &sxp->sx_stat;
 	int			src_log_flags, target_log_flags;
 	int			error = 0;
-	uint64_t		f;
 	int			resblks = 0;
 	unsigned int		flags = 0;
 
@@ -1796,6 +1782,31 @@ xfs_swap_extents(
 	src_log_flags = XFS_ILOG_CORE;
 	target_log_flags = XFS_ILOG_CORE;
 
+	/*
+	 * If either file has shared blocks, both may own shared blocks
+	 * once the extents are exchanged, so set the reflink flag on
+	 * both and init the CoW fork.
+	 *
+	 * rmap code chooses how to process each extent based on the
+	 * reflink flag on the inode being remapped, both at runtime
+	 * and when log recovery attempts to replay deferred bmap intents.
+	 */
+	if (xfs_is_reflink_inode(ip) != xfs_is_reflink_inode(tip)) {
+		ip->i_diflags2 |= XFS_DIFLAG2_REFLINK;
+		tip->i_diflags2 |= XFS_DIFLAG2_REFLINK;
+		xfs_ifork_init_cow(ip);
+		xfs_ifork_init_cow(tip);
+		xfs_trans_log_inode(tp, ip, XFS_ILOG_CORE);
+		xfs_trans_log_inode(tp, tip, XFS_ILOG_CORE);
+
+		error = xfs_trans_roll(&tp);
+		if (error)
+			goto out_trans_cancel;
+
+		xfs_trans_ijoin(tp, ip, 0);
+		xfs_trans_ijoin(tp, tip, 0);
+	}
+
 	if (xfs_has_rmapbt(mp))
 		error = xfs_swap_extent_rmap(&tp, ip, tip);
 	else
@@ -1804,16 +1815,6 @@ xfs_swap_extents(
 	if (error)
 		goto out_trans_cancel;
 
-	/* Do we have to swap reflink flags? */
-	if ((ip->i_diflags2 & XFS_DIFLAG2_REFLINK) ^
-	    (tip->i_diflags2 & XFS_DIFLAG2_REFLINK)) {
-		f = ip->i_diflags2 & XFS_DIFLAG2_REFLINK;
-		ip->i_diflags2 &= ~XFS_DIFLAG2_REFLINK;
-		ip->i_diflags2 |= tip->i_diflags2 & XFS_DIFLAG2_REFLINK;
-		tip->i_diflags2 &= ~XFS_DIFLAG2_REFLINK;
-		tip->i_diflags2 |= f & XFS_DIFLAG2_REFLINK;
-	}
-
 	/* Swap the cow forks. */
 	if (xfs_has_reflink(mp)) {
 		ASSERT(!ip->i_cowfp ||
-- 
2.53.0



