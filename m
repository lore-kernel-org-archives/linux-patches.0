Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386760;
	b=HCFjkTOPDPR0t1e3Xw2vZVKGlt5MxiNrJFyZXAfDyYsW/PZ09+3fti5Cm05IM6e0TyOu
	 yWhMxHJ4o+3llPrApl0QvggNsfEYfwr42Q41Q+AcD2/QNJCedZ2onHVtL5f97xqt2NtuE
	 Vbxxq7jLubDl6RWjf3kqFVXczEidzDwq01vXrbD3zRTJMBW6TSoW0JHfC0qMZXSd0N8ER
	 8+DEnPjda1tfOpaMooHbUokhDXwyOaD8R7zAzu7XT98WKgC2Px3gyd5EbbQFwbx6oaoKQ
	 IKVmCCKpCx1yCld5vF4O5uufSRapXG2TyMSPbPu7dYsU6CFBTcgaCxzYLtxTCoht7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJhd/faez2K/ViT1x3Yih7225u4laYBH8GYI0oeJxqM=;
	b=QmUPGleOL4y4fbWXgvOIEubcmyeYem5AwgsVaxP/VdOP4pCRpBty/dT3ecVHINnWpoqq
	 7eQsgoHXzA5ZGIMbqFnbd5Z2h0byfAM2ncTZHMuHR5+XQXSldM6rjmTaL+k7pHfyhs41A
	 kyN2iIrH6wZ4lUsFNHM1Gkmb/Uw98UFYl1w/DFqnfPOWMaV58ucno2Rw7KsQq1KsNnhi2
	 KOfQmIq+Gzty981wPgL84HxFQtdfkPTC1fuG8h8HlOZB51MjzqTzgyjzXFnKJ3MVxLcDP
	 JGlBUi3KrgBb46cVaDQ6abfH4kLBlZkfdIueZ0359WuwoOmpjx09eyAoQwdtLkVFJUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YRDIViJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F255606A32C;
	Fri,  4 Dec 2026 12:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YRDIViJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB41F1F00897;
	Fri,  4 Dec 2026 12:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386760;
	bh=EJhd/faez2K/ViT1x3Yih7225u4laYBH8GYI0oeJxqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YRDIViJ7kC7F8DjKtzuEeDdChYUS0voa2n2J2YJWfmkX9SsGosZ7by+K5WdK1OM/S
	 nik/eeg2c2oIkZLmWChCeq01ZfluCXGUQacDVparRCbHke3ZE1lK6FaHyA7sMkbziE
	 1pRvFq5QDov2VFzOMzjBk4rEr7J87KZuFkkj2fT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>
Subject: [PATCH 6.6 1101/1167] xfs: wait for direct I/O before swapping extents
Date: Fri,  4 Dec 2026 19:08:48 +0900
Message-ID: <20261204100730.871397747@linuxfoundation.org>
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

commit 844bc1167f1b2d19d9495a556599af24dc4468bd upstream.

An AIO direct write drops the iolock before its bios complete.
XFS_IOC_SWAPEXT does not wait for it. The write can land in blocks that
the swap moved to the temporary file. Once xfs_fsr frees them, the
write corrupts whatever reuses them.

Wait for direct I/O first, as exchange-range does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/xfs/xfs_bmap_util.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -1369,6 +1369,7 @@ xfs_swap_extent_flush(
 {
 	int	error;
 
+	inode_dio_wait(VFS_I(ip));
 	error = filemap_write_and_wait(VFS_I(ip)->i_mapping);
 	if (error)
 		return error;


