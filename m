Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445189;
	b=5s0libG3GpWcMB8nZzzqfrYuhukxU+iFpBQz/ZzyUGgGNoS44lwnEJx2x8pdLQy6BqNR
	 auBFuc7OM7E1GRLMpqGp+KyrhbHiuGuKenafUiYoaZOgaX3PbVGDuPgD9ZTUHi8yZB3mw
	 hwgvc/ijmtwBktL9V41OdrwBHHMFURPt/lWDa2pWl/YdRqSfLQi6Og7g7YC3wD/7MbYXs
	 LWX1jG38DqPu8myrtEZG7fG2bQBqiW57EKIlEi0Pg+hWHgnZJRFHwq+RezpgMSR5ehpXi
	 rRbD0K/qRubmVLlBt1LkjEk0Y/AnR+cbZRajCTrOGABf0FVWLUuh3IXVufh0+CXlksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dx1SmsTds6I6Pa3idUm5ZhIKeSDG+1RPz+HaJ91P3eA=;
	b=gQfcnvms9zWz9/becVtbbhvblMgdbBlT7WyZMyYdfxV1xuquhv7GEgFycCAZdZMt/bel
	 5ETMZHs+WVGMXASQ5mRrErhO0ImlvgtxWHIK0XwlAC0NEqt5o1rYIRWge54/kzPaYzkCD
	 stQavsrmw6UVKOB2OCIVvy8XbZ/+swSXvXQp0t1G8NssW+H9973EZA79WEEpnln558KAk
	 2NOAme7PKgVGlUi3th9chnAZttLyYdCiVHUhl9l7Pd8qdvyaqBkR7yQe9t/VhF+5EfWtj
	 VN8PrYtJ8PtMLsxVgvkyjZOsMOaDOdEZ2OKtGob5uH8HpL1+HC4vXtKxPtA7rUvncog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="q5yBOM/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0438C606A321;
	Wed, 16 Dec 2026 18:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q5yBOM/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558AB1F00936;
	Wed, 16 Dec 2026 18:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445188;
	bh=Dx1SmsTds6I6Pa3idUm5ZhIKeSDG+1RPz+HaJ91P3eA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q5yBOM/HKxh0vHKj88JhIbmf+WOhrE+JrF+XkjYnO5+WLt7tVWHYcqIDFXvO8UgXP
	 9P+Z8E2qZX70QpSfQQJ4nRzzTCBCjtfT+wd/YuwmsUdak/tCKqdOWjMPTAP3g5Jh5c
	 FThYUN71tmiiX5lSQHTujR+sXy5X37h939PFpbj4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 355/540] btrfs: fix return value to report partial success for direct IO writes
Date: Wed, 16 Dec 2026 15:50:12 +0100
Message-ID: <20261216145256.128256245@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the changes to the existing btrfs_direct_write() implementation using err. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index c57103986952c..2433ea97fb850 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1589,20 +1589,36 @@ static ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
 	/*
 	 * Ensure all data is persisted. We want the next direct IO read to be
 	 * able to read what was just written.
+	 * On success btrfs_buffered_write() incremented iocb->ki_pos already.
 	 */
 	endbyte = pos + written_buffered - 1;
 	err = btrfs_fdatawrite_range(inode, pos, endbyte);
-	if (err)
+	if (err) {
+		iocb->ki_pos = pos;
 		goto out;
+	}
 	err = filemap_fdatawait_range(inode->i_mapping, pos, endbyte);
-	if (err)
+	if (err) {
+		iocb->ki_pos = pos;
 		goto out;
+	}
 	written += written_buffered;
-	iocb->ki_pos = pos + written_buffered;
 	invalidate_mapping_pages(file->f_mapping, pos >> PAGE_SHIFT,
 				 endbyte >> PAGE_SHIFT);
 out:
-	return err < 0 ? err : written;
+	if (err == -EIOCBQUEUED)
+		return err;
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
+	return written > 0 ? written : err;
 }
 
 static ssize_t btrfs_encoded_write(struct kiocb *iocb, struct iov_iter *from,
-- 
2.53.0



