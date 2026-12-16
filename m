Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436751;
	b=NyXtjzH6thTyzVvipjDGZuM+JGeQWk+0NLbS279mAw+RwuZvzaVDDUhuW4aDbEk3lJY3
	 YpAHs4l/pT9x62CgeC1WfN2fLR+pd27iTP860mrq4+L2fHkxdH/iFbVrLDQc1OsCQ8a6u
	 MLSSAjvwST6f7v2fN6OaDg+Fj1JxV841ixlCWcGXQV/3Gfvr5gg3Fq13XghpK+1U566EI
	 fXgHZ8q9k68PSFuVy16wB24GDmGmrDIylLuxuf7dQwxtl9Pl5qUIEJO7x5tGuqA3T/3Iz
	 Oh8FjCQtnlaKZoh2Rea0byHegkvPb8GM9E4xoSvzLqTdqM2MSEU9IS4XiwcDLD4CK4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z0yXuyhz8DAADIcDKqkQhNV33Xb6nxz3cihzU3h0k6c=;
	b=wp+ep+Y877cqpog8ajKUzp/9zN/6zKhfLkj7NWu4c5cvJiGJmViiMIr7BVNEecpK0uYh
	 CM4vGE/jt8qKOoHUkCvxvkt9slOEz6amYw4ypvpDzUCeK9yH9EZsJbujKh4E8WYoTRisd
	 VN7RbwUV8zsv4xLIR5x3zbbUNok5Xa8kUTZyGxsIcCoWWuufSTWxdryKp0Ewdl7i5w+i3
	 C2vwbHn47Vhbj+FisvHV4gcH0/eqtl6loTygRweqB7cVuxY0h8qVBuwgCTHVl7HF5sRtk
	 tLomWkZkf24ZEoNluZ2q5ZM1n8wTW95a82D0//2bkqnYVcCquWyueEYfzHcvY2n7jFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gEUqRZ9e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6F6606A32F;
	Wed, 16 Dec 2026 15:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gEUqRZ9e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D86A81F00936;
	Wed, 16 Dec 2026 15:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436751;
	bh=z0yXuyhz8DAADIcDKqkQhNV33Xb6nxz3cihzU3h0k6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gEUqRZ9ehfyRi/3kuXwZzW2r69+dbeylFn5EcVWCuztzXi4ITaoxeOHUO5yY25iGg
	 zp/ZXxBWmu8aTptZZxi4243DcHOh7qVj7V3/bmNu18xyfGk9dtZpmaz6iq3LddTCSg
	 So8HMJqe7g6JnODKXTxJvkZk7NJiyVTU3Y+4e6ZY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.18 045/986] fs/ntfs3: disable readahead for compressed files
Date: Wed, 16 Dec 2026 15:38:24 +0100
Message-ID: <20261216145330.640927809@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

commit 1ff28f36eb2f3b22b07c4f233f01b3a166108d1c upstream.

Reading large compressed files is extremely slow when readahead is enabled.
For example, reading a 4 GB XPRESS-4K compressed file (compression ratio
≈ 4:1) takes about 230 minutes with readahead enabled, but only around 3
minutes when readahead is disabled.

The issue was first observed in January 2025 and is reproducible with large
compressed NTFS files. Disabling readahead for compressed files avoids this
performance regression, although this may not be the ideal long-term fix.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
[ Backport: the companion rework f35590ee26f5 ("fs/ntfs3: remove
  ntfs_bio_pages and use page cache for compressed I/O") was backported
  to 6.18.y in 6.18.65 (587996f1a779) without this commit; reads of
  compressed ntfs3 files then deadlock in unkillable D state
  (read_pages() calls ->read_folio() with the readahead batch still
  locked while ni_read_folio_cmpr() waits for those folios), see
  https://github.com/amazonlinux/amazon-linux-2023/issues/1172.
  Runtime-verified on 6.18.65. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ntfs3/file.c |   27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -328,9 +328,14 @@ static int ntfs_file_mmap_prepare(struct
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
@@ -885,9 +890,14 @@ static ssize_t ntfs_file_read_iter(struc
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
@@ -907,6 +917,11 @@ static ssize_t ntfs_file_splice_read(str
 	if (err)
 		return err;
 
+	if (is_compressed(ntfs_i(inode))) {
+		/* Turn off readahead for compressed files. */
+		in->f_ra.ra_pages = 0;
+	}
+
 	return filemap_splice_read(in, ppos, pipe, len, flags);
 }
 


