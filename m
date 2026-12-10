Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917802;
	b=aC/EtgL4Wg7yvnNcoXjbuadLrjvmr7+EzPToFx0UZqBKoVlDf4PmaGZq7jOQQKdGTrCZ
	 asvNsxen38e5uKeiV9F376ZFuNqv3WWhY20+Ij32lMCjbaH8J6MnA1LcEzgePMXlfGQx6
	 YoPSKyaJLBlQe6qgk/vT3Mga87dU906ytlu/ObGlXWRL6MzPDjtBxPDCAqR15v5H+p+zY
	 dybyY64DjoP3K2Jk3/o9lrg7JtSdXJxdebuJHwGw9uMgo/HmMSno4bRzkAQIXP0/ED/jc
	 gqBvyU3jY8D2GK96hrI6FThZCmcobvXWlaJTtDnd5kwTswj7ycUUnPuXnKasznTJ7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkRoNIG4qaSgD9pSoNNQCPbIQD2NVTzRv6oM2SvYdqI=;
	b=Nw+DFDn0X77KyG90BAXDbfz3rXXwRG8sV2sH/3vPB4quOlpxfH2jHAn46PusfmS1gpfb
	 EREW6A2XVP4yqOnNROQdDLAdpEmkyKbogGo/IaMv9S9Gd8GIeOBzgDa9dRoGu8oG84qkM
	 S2/rxSkUSmrZqr1L3xfd7VQ0yLvSHWytEre/ef0zpMJHtvscv91kNGQbbWSM9O5QRCzlH
	 CH5nAvioCMatjtRX5CZBnICAjOcevEIthMj8JjXSNBtbwxF7+ipL/C8Q4FCNhLzrd4BwI
	 Jib/t/xZuWJf6VvyFQnjDJpSVMtn4ZpwnH862/PPAPSHOXcGgKiXllFmIqQKUBhZlRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U9puYIyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B635D606A31D;
	Thu, 10 Dec 2026 15:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U9puYIyo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA131F0092B;
	Thu, 10 Dec 2026 15:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917802;
	bh=VkRoNIG4qaSgD9pSoNNQCPbIQD2NVTzRv6oM2SvYdqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9puYIyosJPi8h0jFNTufpnGnzMPUtmNmYudRxNFQCgwVuYANRjmAYdbqEeCmtY1K
	 E5wmGmueE7yFi1eOeOjvE4BYdXv/bVIP5319lYkNADFtOqyY4CLGbiFg0bDerDXAd7
	 Hkrnf3d4iBzRTVrv9lCISlZRxfoFzKwGcTOdcCZU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 310/443] btrfs: abort transaction on failure to update inode after hole punching
Date: Thu, 10 Dec 2026 14:38:33 +0100
Message-ID: <20261210134028.350024400@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 6cd72166183bfc290fd853470232020c4b807aa2 ]

If we fail to update the inode we simply release the transaction and don't
abort the transaction. This means the transaction can get committed and we
will not persist important updates to the inode item such as nbytes (which
gets reduced after punching holes) and the timestamps. Fix this by adding
the missing abort.

Link: https://sashiko.dev/#/bug/linux-d8b4cb7a-8dfe-454f-9b19-a67af28b81bd
Fixes: 2aaa66558172 ("Btrfs: add hole punching")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: adjusted btrfs_update_inode() calls to pass the explicit root argument, matching the older API; the older i_mtime/i_ctime context lines were left as-is. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 147d45528c645..c57103986952c 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2732,7 +2732,10 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 	inode->i_mtime = current_time(inode);
 	inode->i_ctime = inode->i_mtime;
 	ret = btrfs_update_inode(trans, root, BTRFS_I(inode));
-	updated_inode = true;
+	if (ret)
+		btrfs_abort_transaction(trans, ret);
+	else
+		updated_inode = true;
 	btrfs_end_transaction(trans);
 	btrfs_btree_balance_dirty(fs_info);
 out:
@@ -2759,6 +2762,8 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 			int ret2;
 
 			ret = btrfs_update_inode(trans, root, BTRFS_I(inode));
+			if (ret)
+				btrfs_abort_transaction(trans, ret);
 			ret2 = btrfs_end_transaction(trans);
 			if (!ret)
 				ret = ret2;
-- 
2.53.0



