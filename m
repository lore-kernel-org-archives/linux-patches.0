Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441146;
	b=UP5xt6Bl2QQbKdWhqO9k3M4+vQMO/yCcxmjI/HxvhssYAUTEzEiuXWYRO4/xRTtnUrAA
	 XxLs0zEup/JVKygHHEC6nUdkHLm26isJezZkORYtXD73+hYLgFmd2aWmIDS0PvwCiBeiw
	 k/wQkAKygcMq81LfYuepMndFUXz+4qGz9NS/BFrVkdG5MnsB8UT0zFw0I5yvD6RpfdA+W
	 9titmH35B74frFZkGgce4rJVjsoAEtsboOxu6b0rHNymPBCjyD7xH4IKeyCQXzIfxGYBD
	 ArzkvmqTS7CCciT3oavsWtuRyWH+8goU8+qTPRMoLrViw29pE6hbV2LZkYGMq0BAGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oiCbhaxNPdPEVXrE6WVUDLmRTnxm57UF9CjEqMp+zN4=;
	b=I7JcsvDU4XNgZkq3cjl4iJZB9cm9Y+ME3pYyYCyayczZ2pyt4e1jn3REFF+WFWYz04bF
	 K2Xkbw5IwntS/z1VwPD2NVLHZUkxpBLm96htsaipOaB9vhXQpRbl/bXBypnchqlzs7fx8
	 E4VmSodmRAqHU7mLDzsEwP91tJ/AZyM8GCDOOwMasifrOJsZEq0ikMzGp+lU3J9M126Do
	 dN6FD/8XirFNvUjgJyitr/qxmHvpdAKSSL1RB47A4kqNTiWCFlZho9XnSb+dRW8tumNB1
	 s/Yq+xMCyu1BZYHsI+Ix+bq5m8a+9+tWmLBjwIC/WJguDewJ0/vxGS2bW75uX6iFCUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XeGGhD2Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA04606A31D;
	Wed, 16 Dec 2026 17:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XeGGhD2Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13FA1F00936;
	Wed, 16 Dec 2026 17:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441146;
	bh=oiCbhaxNPdPEVXrE6WVUDLmRTnxm57UF9CjEqMp+zN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XeGGhD2Z3cSgUKM7qF6quW3SijQp4iO4cltDuFUuaO3R6TJqOGtjo4ZRPa229nlCg
	 ma0M0N0RNZVtjK9Qe9ZKI+ARQYPMVv3+orcQiVJDHS3BFGX4e918NP41DLcVtP3PKH
	 qd2XcHsSlOePelNFsv2mRnZjLsMZbpOFOhOIRGIs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Bjoern Doebel <doebel@amazon.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 321/747] fs/ntfs3: disable readahead for compressed files
Date: Wed, 16 Dec 2026 15:46:31 +0100
Message-ID: <20261216145314.625770957@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

[ Upstream commit 1ff28f36eb2f3b22b07c4f233f01b3a166108d1c ]

Reading large compressed files is extremely slow when readahead is enabled.
For example, reading a 4 GB XPRESS-4K compressed file (compression ratio
≈ 4:1) takes about 230 minutes with readahead enabled, but only around 3
minutes when readahead is disabled.

The issue was first observed in January 2025 and is reproducible with large
compressed NTFS files. Disabling readahead for compressed files avoids this
performance regression, although this may not be the ideal long-term fix.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
(cherry picked from commit 1ff28f36eb2f3b22b07c4f233f01b3a166108d1c)
[ Backport: the companion rework f35590ee26f5 ("fs/ntfs3: remove
  ntfs_bio_pages and use page cache for compressed I/O") was backported
  to 6.12.y in 6.12.119 (b4feb75e4c28) without this commit; reads of
  compressed ntfs3 files then deadlock in unkillable D state
  (read_pages() calls ->read_folio() with the readahead batch still
  locked while ni_read_folio_cmpr() waits for those folios), see
  https://github.com/amazonlinux/amazon-linux-2023/issues/1172.
  Runtime-verified on a 6.12.120 build. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs3/file.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index de10213ae070c..5b438b327391f 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -397,9 +397,14 @@ static int ntfs_file_mmap(struct file *file, struct vm_area_struct *vma)
 		return -EOPNOTSUPP;
 	}
 
-	if (is_compressed(ni) && rw) {
-		ntfs_inode_warn(inode, "mmap(write) compressed not supported");
-		return -EOPNOTSUPP;
+	if (is_compressed(ni)) {
+		if (rw) {
+			ntfs_inode_warn(inode,
+					"mmap(write) compressed not supported");
+			return -EOPNOTSUPP;
+		}
+		/* Turn off readahead for compressed files. */
+		file->f_ra.ra_pages = 0;
 	}
 
 	if (rw) {
@@ -947,9 +952,14 @@ static ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
 	if (err)
 		return err;
 
-	if (is_compressed(ni) && (iocb->ki_flags & IOCB_DIRECT)) {
-		ntfs_inode_warn(inode, "direct i/o + compressed not supported");
-		return -EOPNOTSUPP;
+	if (is_compressed(ni)) {
+		if (iocb->ki_flags & IOCB_DIRECT) {
+			ntfs_inode_warn(
+				inode, "direct i/o + compressed not supported");
+			return -EOPNOTSUPP;
+		}
+		/* Turn off readahead for compressed files. */
+		file->f_ra.ra_pages = 0;
 	}
 
 	return generic_file_read_iter(iocb, iter);
@@ -969,6 +979,11 @@ static ssize_t ntfs_file_splice_read(struct file *in, loff_t *ppos,
 	if (err)
 		return err;
 
+	if (is_compressed(ntfs_i(inode))) {
+		/* Turn off readahead for compressed files. */
+		in->f_ra.ra_pages = 0;
+	}
+
 	return filemap_splice_read(in, ppos, pipe, len, flags);
 }
 
-- 
2.53.0



