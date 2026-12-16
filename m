Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443510;
	b=qBbTjbcwJ7hsl/rP7LKLWgQni9d+E+cNUMJJ7mfhlXcA52wtPwulgnzC9ycgEhhsjpNQ
	 Pm/y8h4AZBWVz3KSuZIXUCHVWSR4HOZlLIrbMmih/o+38AelI8s/kuc/fC1hj5RBxx3zW
	 rYAmBcmS1xbbNX4MIh1VZZazuzrtq+Oo275hmDmkfKTAPA4Qbkhnj/DBsvUqIFBLdt44t
	 aMF90aWD3bBCZ4uU3eAriS0LBANrc7SBIqu7GuDsPzR5nsAaSk23NJxZ2bqo0zUuDyq/k
	 UAW0+p3IW2fxVNnS8ZtcndkYUH9JV/AeaXnpsrdKV74ru6H00wXWCvCDvPw9fepsNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FtRtGAuUGIqXkHrjQXe2si/4F+zigo+h9ND39N9V1/o=;
	b=MX0W219pFgzOvjd3yh+6sfZyUXUTWQ2SCXX6GYK9zyArj42s8Vp5uFV3rUtgn2HfY6ew
	 8JBr9OI3rXCmIFLs5vmyRmvZ0/KUCYJ6d7j6g3qnxiMJHsZA7Ni2NWQP7j1/8o+/idC34
	 C50U1G0Prh1laT+DncJg4vsixnBWu77o3/TOeKn8v6gZOIZLoBF3KQF+oc/jT4w3wPNNq
	 jK1wkiaEOqRgHhovePbsGkdVuE9aNH3tdMdkMwZCKyeAWJWK0cvhO/SH/8Fgl+UlUIKPI
	 tY7Pj76wa7qpJ3IQ64sSWq5s0GbBMaF6EfIyL23h3LG65jzoJRqIMT9CZCnTX2CpW+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u0yaDehF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280DB60A380B;
	Wed, 16 Dec 2026 17:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u0yaDehF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795A21F0180B;
	Wed, 16 Dec 2026 17:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443510;
	bh=FtRtGAuUGIqXkHrjQXe2si/4F+zigo+h9ND39N9V1/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u0yaDehFvScTGnDcokzrlG5qmfmWYtkTdzTJurYI5NY/hy2P5awnvW75WwvOzVVjD
	 lpv+HInb2NyBTMFfaQIJAObPLuzbZ1ClI16qRU8n8bvvsIUAh5b45wB/kGGf039AvQ
	 /N4IHOdLx+plHoL69QRg6zoZsFhjDbAlmC+YnYKQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lauri Gates <lauri.gates@gmail.com>,
	Carlos Maiolino <cmaiolino@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 412/631] xfs: force all shared extent swap to use rmap shared path
Date: Wed, 16 Dec 2026 15:49:48 +0100
Message-ID: <20261216145304.975948729@linuxfoundation.org>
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
[ sashal: Inlined xfs_extents_set_reflink() in xfs_swap_extents() to replace the old reflink flag swap. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/xfs/xfs_bmap_util.c | 49 +++++++++++++++++++++---------------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 8e1ac40a9bb2c..49fadcc6b5603 100644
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
 	struct timespec64	ctime;
@@ -1798,6 +1784,31 @@ xfs_swap_extents(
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
@@ -1806,16 +1817,6 @@ xfs_swap_extents(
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



