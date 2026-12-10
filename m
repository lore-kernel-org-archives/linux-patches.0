Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913411;
	b=SSijm37HflMP5O5w9Sp7a9bp4+97FOzWMTGDX3Zz+4+n+VxvV5KBMTDv9gf2IpAi3iog
	 2ZH8Uz65HU6BIvzisqv1jAg+deLwO/vtJcohghWeCKbphiq+JiW1hRJJ9pebnTpzqsu5G
	 /DpAurTsGo+01zt83+/fK1RqfHriUWUu3t53NK2KaB1JlidntUBiW3L9HC4apSjXj6zLh
	 ktBr5yUjUptBzdMO8Uz08+XDoJuDxKtCXkr2fPw/O3/+hRHpSiEwS8Dm2+Y/VKDLShqJp
	 OXXukP/FomNtPC9wjjl3cKovxFrvFq/xymXKzWUYsXau4JDelMvNhy+tXAAGoeAU1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i0CaQdPOOC+NR3FGURgWnfvwr+AJOyl4wMzoyHCvNTs=;
	b=neIPJY/OQCtDQ4nXUN/BV69+RoxWavDpZIMqXCmN8lhju+zjb16eGZadcng1UrOZYjMY
	 sX8zo1VSj8ZIiXpQ1ujamkc5azOw34DANJJ7i9chie7FR0vQc0U0NHRMl4wBWnu0Hp+sv
	 b3wDwAQoAzrrYFpvTY+2xQ6RcH+wVOB6qnlt+46VcU/dsATy7o6vH8ihhRuA7BdFgp71V
	 lg0qfrZok1vjXHW1FNDP2N1w1TUTHVodXNYdvk63vjNWDAa22ONeS3cKxcfR4gadlZg0A
	 FfM96EvGbmqPpyb8LP+NgJh6t4+3VQIgzRQDC5aZfa4PsyCqhd2cZfbVJs3RwBCFecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IE2YB9dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFF5606A31D;
	Thu, 10 Dec 2026 14:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IE2YB9dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C183C1F0092B;
	Thu, 10 Dec 2026 14:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913411;
	bh=i0CaQdPOOC+NR3FGURgWnfvwr+AJOyl4wMzoyHCvNTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IE2YB9dcqRnyLR75QV1pf6MsGcNE0Ouv+vPgdCirtO6p9KAl2Ac3sNUPBWP+LDhkl
	 Ez6TtarHhLiI0YzAZj0gqLU0JLtvBpi3Oz44GPmsk2Vvgtn/D3QoP4mSoMGiBK+OQ1
	 uv+SipV/OUWmSVhmtHL4NBRR1zNxUMSTjq+vOu94=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lauri Gates <lauri.gates@gmail.com>,
	Carlos Maiolino <cmaiolino@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>
Subject: [PATCH 6.18 488/588] xfs: force all shared extent swap to use rmap shared path
Date: Thu, 10 Dec 2026 14:39:20 +0100
Message-ID: <20261210134044.330438050@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Carlos Maiolino <cem@kernel.org>

commit c4f79502c168f1694109ab91afa5e57a678787e1 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/xfs/xfs_bmap_util.c |   60 +++++++++++++++++++++++++++++++------------------
 1 file changed, 39 insertions(+), 21 deletions(-)

--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -1259,17 +1259,6 @@ xfs_swap_extent_rmap(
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
@@ -1356,12 +1345,10 @@ xfs_swap_extent_rmap(
 		offset_fsb += ilen;
 	}
 
-	tip->i_diflags2 = tip_flags2;
 	return 0;
 
 out:
 	trace_xfs_swap_extent_rmap_error(ip, error, _RET_IP_);
-	tip->i_diflags2 = tip_flags2;
 	return error;
 }
 
@@ -1504,6 +1491,41 @@ xfs_swap_change_owner(
 	return error;
 }
 
+/*
+ * If either file has shared blocks, both may own shared blocks once the extents
+ * are exchanged, so set reflink flag on both and init the CoW fork.
+ *
+ * rmap code chooses how to process each extent based on the reflink flag on the
+ * inode being remapped.  Both at runtime and when log recovery attempts to
+ * replay deferred bmap intents.
+ */
+static int
+xfs_extents_set_reflink(
+	struct xfs_trans	**tpp,
+	struct xfs_inode	*ip,
+	struct xfs_inode	*tip)
+{
+	int			error;
+
+	if (xfs_is_reflink_inode(ip) == xfs_is_reflink_inode(tip))
+		return 0;
+
+	ip->i_diflags2 |= XFS_DIFLAG2_REFLINK;
+	tip->i_diflags2 |= XFS_DIFLAG2_REFLINK;
+	xfs_ifork_init_cow(ip);
+	xfs_ifork_init_cow(tip);
+	xfs_trans_log_inode(*tpp, ip, XFS_ILOG_CORE);
+	xfs_trans_log_inode(*tpp, tip, XFS_ILOG_CORE);
+
+	error = xfs_trans_roll(tpp);
+	if (error)
+		return error;
+
+	xfs_trans_ijoin(*tpp, ip, 0);
+	xfs_trans_ijoin(*tpp, tip, 0);
+	return 0;
+}
+
 int
 xfs_swap_extents(
 	struct xfs_inode	*ip,	/* target inode */
@@ -1662,6 +1684,10 @@ xfs_swap_extents(
 	src_log_flags = XFS_ILOG_CORE;
 	target_log_flags = XFS_ILOG_CORE;
 
+	error = xfs_extents_set_reflink(&tp, ip, tip);
+	if (error)
+		goto out_trans_cancel;
+
 	if (xfs_has_rmapbt(mp))
 		error = xfs_swap_extent_rmap(&tp, ip, tip);
 	else
@@ -1670,14 +1696,6 @@ xfs_swap_extents(
 	if (error)
 		goto out_trans_cancel;
 
-	/* Either inode may now own shared blocks; flag both, with CoW forks. */
-	if ((ip->i_diflags2 | tip->i_diflags2) & XFS_DIFLAG2_REFLINK) {
-		ip->i_diflags2 |= XFS_DIFLAG2_REFLINK;
-		tip->i_diflags2 |= XFS_DIFLAG2_REFLINK;
-		xfs_ifork_init_cow(ip);
-		xfs_ifork_init_cow(tip);
-	}
-
 	/* Swap the cow forks. */
 	if (xfs_has_reflink(mp)) {
 		ASSERT(!ip->i_cowfp ||


