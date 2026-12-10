Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911292;
	b=NWzfzWTPnjmh2dqvd+F6J4A73FGvGCnVTq7/KlOBgBJCzbEHbCZQOVLQJ2OsNzJiB5Dw
	 pIPe2uWv/WdXVvYpZjgKISZhv3RHXNKy1rCKzwJ6HQFC3zHyxrPp1Drr9b3Ue4MtqJg7q
	 +Eye85Ndbqz+kBXydZxn1q/J7a0IrqwKqlkZVbfj72XFbugQL1vzP/ROqu+LjmSefajea
	 ZmbEH5100WsXjynMGkmOZLF5BLQsUukNWoIEU5xdfYG8dL8nFV1XW2mVgzb/M92Gl43KA
	 +Iz0jeG3NV1Yblwy9AXxMs55eTp2j3eM8POkIDjgsr415mXxKHrp6exA5DOW6sT6cQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aWTa6Xu8UVBeaTZMG26q299cMpBYPIlH3YU8dCuhRNk=;
	b=h4ENVgVuASU2YT+OHd0eM0M3mK5ym7QlVNn9rhZ1D3q2zRsb/PVCSM2g3wa+O5VQoXhi
	 dZ7M66KPA87ys2680fKOHa3dmKRDLNuS38ev6O9NYy93UNqeVF+LGUSfM+3xDUWSSRKfY
	 IiYXoTUcP4wYERp7vUdryIaj7+jPctF6uhDbaT+26zw3kUmkm6UA8zrs6pfbtRRdHe0sV
	 z2lHtgxng4imlcV7UmRTIs0zcWfeSP56dzg5C0iQIb4qvVJ3KZgv5d1Fbbb2i51AKru0D
	 ErLDW4IzwJ39mAHI/viaKbfYxiBMoJ0vWIXMVMODmBKeRZ6gSlL5UWy0ASKUdds7EAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fG/jttAI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2985F606A32E;
	Thu, 10 Dec 2026 14:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fG/jttAI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA591F00A06;
	Thu, 10 Dec 2026 14:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911292;
	bh=aWTa6Xu8UVBeaTZMG26q299cMpBYPIlH3YU8dCuhRNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fG/jttAI3lJaeyZW9nNq0XQdbzw9DYBFmt95ULLp8fee82ZzBTgjnmH/Veakanfta
	 k7e8Jm4GWaNTLLKLz2Q7RBMHyyHe+jXRRFVefvcDUAv53+f9INkfuUlyYKdPpngb+n
	 sV/hEHUBuKp2+KtnJPP/BEJJU6DZTRLR6ZVLGhQE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lauri Gates <lauri.gates@gmail.com>,
	Carlos Maiolino <cmaiolino@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>
Subject: [PATCH 7.3 407/509] xfs: force all shared extent swap to use rmap shared path
Date: Thu, 10 Dec 2026 14:39:14 +0100
Message-ID: <20261210134034.180816318@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -1289,17 +1289,6 @@ xfs_swap_extent_rmap(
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
@@ -1386,12 +1375,10 @@ xfs_swap_extent_rmap(
 		offset_fsb += ilen;
 	}
 
-	tip->i_diflags2 = tip_flags2;
 	return 0;
 
 out:
 	trace_xfs_swap_extent_rmap_error(ip, error, _RET_IP_);
-	tip->i_diflags2 = tip_flags2;
 	return error;
 }
 
@@ -1534,6 +1521,41 @@ xfs_swap_change_owner(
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
@@ -1692,6 +1714,10 @@ xfs_swap_extents(
 	src_log_flags = XFS_ILOG_CORE;
 	target_log_flags = XFS_ILOG_CORE;
 
+	error = xfs_extents_set_reflink(&tp, ip, tip);
+	if (error)
+		goto out_trans_cancel;
+
 	if (xfs_has_rmapbt(mp))
 		error = xfs_swap_extent_rmap(&tp, ip, tip);
 	else
@@ -1700,14 +1726,6 @@ xfs_swap_extents(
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


