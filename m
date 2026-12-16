Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443425;
	b=uSIdRPFDzp/gYB7STWa4Yhnc5j0yWMvuOln0fb6m6R7EYb7YkQu5xJN+FKKTcz3l3m9S
	 VEIApBZrwLd/IqUgZbNzCIdq76C7sGZ6C7snLoMRd1/uGKXhb6rc9SHFZhsqSZhRrzgsv
	 z8twoi/fj7pnXDyrHTSarWbZlkxIn1IfrgXosMztrPfJhbSyt1TwvKR+iY08qjoB8etPH
	 j5ynuC1Ub+X4weQyBUrRXtCs1Tzn/mfsmpYe2tO5lPHWQzYGWxrWygxPU4X2fgqfVkH16
	 6YLe38boaZDN0cmiSWM7O/FKrn/5M17pacFp//m0cof2OtmPQEPKV75A126zD65YDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rGjNiDJDGbhZ8K+Afy1HGFR3tub2/9rc1Bqzo6IzMMg=;
	b=ihWHDc/JQmjpwDPIcqghuZaEiBLao76LuKH9za2lQ1cjMGWfUOL2eORGdAPuWClIc6Yg
	 A7cCNePOMJm+wJjDdEfnXV8+IB/Tq6HMZpxSdvPpHskg3EM4NS8HLb1y8m+ZxpjBnMFIX
	 Ef8jEX5bbM/yTs3BcDwsPjcBMNWIgk/Onn9tWWeTDy1eqdLSWNwUpUSJj5pnCG6+WNdY8
	 u5wHCAXeat23hDP/0WZFA6eRESs3WSUXRxfRVZb0d8TI/GWMUuIaWzoqvF+zK+69V0i/l
	 7xAIoqCurVYEBIaABK/pgLF8SkDxSjhZkHOhq1K2sc2teAYZfNy9gw42ayNdGgk2CRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0zNul9q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888B5606A31D;
	Wed, 16 Dec 2026 17:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0zNul9q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64001F00936;
	Wed, 16 Dec 2026 17:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443425;
	bh=rGjNiDJDGbhZ8K+Afy1HGFR3tub2/9rc1Bqzo6IzMMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0zNul9qTs64r70tK3ETStwIlW+BQISpthKKYjOuWUrNKbFdxccL53TbT82Qksfe7
	 tYz+H6EHgbDv23qWJRH4vmXgDhUpg+r6z1+9J0ao4V2tymDCPBMoG9DCEwP89WDmXU
	 d2J65aGdltpVgxBlbo81AU++w9wae6TYZXiIit1A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 381/631] btrfs: fix return value to report partial success for direct IO writes
Date: Wed, 16 Dec 2026 15:49:17 +0100
Message-ID: <20261216145304.167135975@linuxfoundation.org>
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
[ sashal: Applied the change to btrfs_direct_write() in its original location, retaining the existing err variable and btrfs_fdatawrite_range() argument. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 729df45bc5e47..7cb539a63e4a1 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1616,20 +1616,36 @@ static ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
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



