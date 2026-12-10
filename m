Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912117;
	b=LHJcgTwXF4lrY/OeL4FyFOq2PqMegfKbOzHzE/LERe81PiBxYi5Ki+zv6gZu9Nwuodsl
	 AQaGdUnqKcYcHNWkKpRQ4zZFB/J7hjhV9invSiTZ5XVGdX/xDSLT5wkcrtix3Jjm/B7Jo
	 zygpJ6oqAW4LCx8LyY35PtXFzkryFCkdxO61Rz2exMOJsDn7lJodybLk4nfu6vj8qB32S
	 exwiOJIytK5+vf+lPmUdnsxS+bBGV2vEuqgFZesvG1VBCuz9tagOtYlVI6MZ/eCTCFPpq
	 Qy0DYiTaym8wG5NXwM8GPn01QL/vFMhd44s8dHtUZcDmChbsCOgN+LN7kSFiTrgFWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KaQnK6K4AZzu4AQym1lPOUcPl2rR/Zz2CVgka7x2xn4=;
	b=JqqwmmvjFXc4W3UlIXlcqJvJpTJmagh9RmGMCO5ELxAojztRz2aLtNlE60edyBBQn+IQ
	 rzvtPrP73+xKCkz0JDVjxBG1fWtIkTZiD0geztcrg895cfmqehODVZ6U1yA6ji63M1dPz
	 SB+WZ0kxDUC6feMyKUD7HOHfWubShlRWD7wwzXtKsDoOJTM8J9DKjw8pf8yL0cr/hJ78l
	 OCtPjqkTbqr+q6fNXTiWiD8+nLbfA06lIMzmGj4kHxNiaCw6m+MeHXzJlBHCqdKlKP+5H
	 l/b9ZmUE8CRJGjiGU0o+AVUJ6Lr2oEhKYDTtKAZTSB4XJIU2IlMt1pcus2gmLcX4u7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKdW8OPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195AA606A338;
	Thu, 10 Dec 2026 14:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKdW8OPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E96F1F0092B;
	Thu, 10 Dec 2026 14:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912117;
	bh=KaQnK6K4AZzu4AQym1lPOUcPl2rR/Zz2CVgka7x2xn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qKdW8OPus/8vLXpn+/VQw62GUnQ2gEENGuioN+FBDtRX7JUXrLPX3C1Ihd8wp9158
	 OBZJYZdNr+m96ap3uN6RXanqyGAva452Tv0LjhBesebfCHZ1hBXGzcYbmCqGmPW5Bl
	 7VurrRchjdUBh1o98r6I3N/eA8egphTh71tGSXwU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 201/588] btrfs: fix return value to report partial success for direct IO writes
Date: Thu, 10 Dec 2026 14:34:33 +0100
Message-ID: <20261210134037.299188132@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit d7e82cd9c99ecc0deedce8f90e2ecd558e3c3255 ]

When a direct IO write in btrfs_direct_write() is only partially
successful, the remaining data may trigger a page fault retry or a
fallback to buffered I/O. If this subsequent operation encounters an
error (for example -ENOSPC, -EFAULT, or -EAGAIN if we are in a NOWAIT
context), the  current error handling logic drops the count of already
successfully written bytes and returns the negative error code to
user space:

    return ret < 0 ? ret : written;

This goes against the write(2) semantics, which dictate that if some data
was successfully written before an error occurs, the system call should
return the number of bytes written.

By returning the error code instead of the short write count, user space
applications are misled into believing the entire write operation failed
and that no data was persisted to disk. For append-only workloads that
blindly retry the entire buffer upon receiving an error, this results in
a silent data duplication and corruption, as the initial partially
successful direct IO write is repeated.

Fix this by always returning the number of written bytes if we wrote
anything, otherwise return an error.

Fixes: 51bd9563b678 ("btrfs: fix deadlock due to page faults during direct IO reads and writes")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/direct-io.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index 52cfe07ed9d04..c4631103f537a 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -1071,20 +1071,36 @@ ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
 	/*
 	 * Ensure all data is persisted. We want the next direct IO read to be
 	 * able to read what was just written.
+	 * On success btrfs_buffered_write() incremented iocb->ki_pos already.
 	 */
 	endbyte = pos + written_buffered - 1;
 	ret = btrfs_fdatawrite_range(BTRFS_I(inode), pos, endbyte);
-	if (ret)
+	if (ret) {
+		iocb->ki_pos = pos;
 		goto out;
+	}
 	ret = filemap_fdatawait_range(inode->i_mapping, pos, endbyte);
-	if (ret)
+	if (ret) {
+		iocb->ki_pos = pos;
 		goto out;
+	}
 	written += written_buffered;
-	iocb->ki_pos = pos + written_buffered;
 	invalidate_mapping_pages(file->f_mapping, pos >> PAGE_SHIFT,
 				 endbyte >> PAGE_SHIFT);
 out:
-	return ret < 0 ? ret : written;
+	if (ret == -EIOCBQUEUED)
+		return ret;
+	/*
+	 * Always report partial writes if we wrote something, otherwise it
+	 * could lead to silent corruption for some applications: for example
+	 * if an application does writes to a file opened with append only mode,
+	 * in case we succeed doing a part of the write and then fallback to
+	 * buffered IO and that fails (or return -EAGAIN because we are in a
+	 * NOWAIT context), we mislead the application into trying to write the
+	 * whole buffer again, resulting in duplicating part of the data and
+	 * therefore a corruption at the application level.
+	 */
+	return written > 0 ? written : ret;
 }
 
 static int check_direct_read(struct btrfs_fs_info *fs_info,
-- 
2.53.0



