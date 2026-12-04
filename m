Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386758;
	b=HahA3lYSbujhsGz3vUGrP72extR6Noc2teQyPfZmXw2FOsfSHfUftkrlT0GHtbryC4Y3
	 MQKgguoPNU/v+rHGOuKGDTrBZjmyzDxK+Xy1Mu6sSmX5LIa9qZBAeXoSHewAjIKBLPvKl
	 Zmx0xY56ZSTGPUj83LEoTC/O4YvE7ldQk7j/KWM73eFS0Sxw5WUXdK9/Fs/pS25LRdA5y
	 8O58/gy1lhXpgpVbu0fbwiY0k077QcYPoOA+gpaCnFSAhAa2me9QlgTPgtoSCKheU96hq
	 uCYiTYi21lWodmcW1FYKisyJy0rMgcwF3Cw51zhFVtGvj34zD3BO6vmgOkBu/e7mdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aOERVzo9Q2jBDJwRpda0YPA6BkFE5gJg6/gunkCUqAE=;
	b=rQRnpMfFkVPDCOSgdtv4xyo5cZ+POByGfKQOysG3+50hxYGbYvkUVSzdxAFFhajhurrJ
	 kvO5irTLGrM/w5NOZhdbnnKBF/A4tvZcF8a6LMp0a71xZFoRxUqotqJvgIjV1LUtIdXvI
	 8jEl41IHhGdjdHK8MUodOXweQWqBFJVIrzwTFERRg4696KLYT87uB1xbSC2aNM/CykYUD
	 ukZBY1wndLWJ1tnoBd3Xj2qz8gFDzRXydgWbn9VOrvzHWWNnSfxew3Mid+Xb5v8H9dOzn
	 oTsKLcHQGAfriAJd4txj6arAhSqoalPgFanzSo2c75JD/80Kb3K34h+fI1a07D5vuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2NEO1gtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B7606A322;
	Fri,  4 Dec 2026 12:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2NEO1gtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE851F000C2;
	Fri,  4 Dec 2026 12:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386758;
	bh=aOERVzo9Q2jBDJwRpda0YPA6BkFE5gJg6/gunkCUqAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2NEO1gtThn1Ruvhhv3+MbcKei2GlnUTeoOAIVZgbJSmK2xpT1HBWR5lFiAtMM8Pjs
	 lfiGQtY5UjaoBtk//9tZx0bqXhYHWOBqqHHcoDuUbxvR5Mt0A5HzUeRT1uGvTdtSEF
	 3Jn6ccI74VFYR7RxeCw8dkxeUUSy9fV048L645hs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>
Subject: [PATCH 6.6 1100/1167] xfs: break layouts before swapping extents
Date: Fri,  4 Dec 2026 19:08:47 +0900
Message-ID: <20261204100730.846213445@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Daejun Park <daejun7.park@samsung.com>

commit 0d8026c7ac0c79a8ebe2942a3c3114c06aced734 upstream.

XFS_IOC_SWAPEXT does not break pNFS layouts. A client can keep writing
to blocks that the swap moved to the temporary file. xfs_fsr frees
those blocks when it closes that file. The writes then land in whatever
reuses them.

Lock with xfs_ilock2_io_mmap(), as the exchange-range ioctls do.

Fixes: 781355c6e5ae ("xfs: recall pNFS layouts on conflicting access")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/xfs/xfs_bmap_util.c |   10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -1673,9 +1673,9 @@ xfs_swap_extents(
 	 * page cache safely. Once we have done this we can take the ilocks and
 	 * do the rest of the checks.
 	 */
-	lock_two_nondirectories(VFS_I(ip), VFS_I(tip));
-	filemap_invalidate_lock_two(VFS_I(ip)->i_mapping,
-				    VFS_I(tip)->i_mapping);
+	error = xfs_ilock2_io_mmap(ip, tip);
+	if (error)
+		return error;
 
 	/* Verify that both files have the same format */
 	if ((VFS_I(ip)->i_mode & S_IFMT) != (VFS_I(tip)->i_mode & S_IFMT)) {
@@ -1870,9 +1870,7 @@ out_unlock_ilock:
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
 	xfs_iunlock(tip, XFS_ILOCK_EXCL);
 out_unlock:
-	filemap_invalidate_unlock_two(VFS_I(ip)->i_mapping,
-				      VFS_I(tip)->i_mapping);
-	unlock_two_nondirectories(VFS_I(ip), VFS_I(tip));
+	xfs_iunlock2_io_mmap(ip, tip);
 	return error;
 
 out_trans_cancel:


