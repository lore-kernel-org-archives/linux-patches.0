Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434693;
	b=Ofe8EJeJ7ZQmAETPBW1TI5bLWWbcsTu4Kq3ktv1wh9CV6rht0zzncsxPo6AnQqs1acsQ
	 YizZKSr5eAdjkOGWL9dutiEzrZd4dZ4cgKCAuHLoQQPqEnFx5JKTx3WfYFuTXtb+0RxY4
	 Y5SnH9WJF7LxngbSk9LxBdM1zj7mWSIqiNriWatvI+mEpK8ZP/YHskmPFnK0WN5iBCGaE
	 l4OTMZ5nv9QLZCsYOFHHAw4wBSjxTRQaL+DKqbW/4aMUgzEkfwvpVtI+Tze2P5qIp/hDK
	 g1OAsChfhcU6SjB139dyNapVnqIRxyhsNlA7K1TTOY8iAhXDsKjaq+2fHRituv7UQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iatywYNQChfB8g24X7DnYLBh3jt+4V48Q7bnJrkRt7w=;
	b=ruj+jCAhcT/5k6rgVYNOMsfuJr/6Vep9jf7+PJnYwB9Un8ruTBnfdp1mQSsFsqw5XhtM
	 Ol9un3ob0LrFh+p1+362TRVgeWB0oAUQRLCy/Has6QNMmena/p30nzrZvFuRC+SyXR5cs
	 Sf3EzCVUoFkTrCXzDVvSHNvnPqobeTLFUyaaRifI5G8FhAx3mteh/QkNSUY3Uy3szE8eQ
	 ZrruvS2RckIEh1dARwsd8Yq6+PcYA35a1RJFxHYbNy/EpxRT5xM1ip8RGn5Hv74JpibdU
	 ANoDgSRLjWUCAn60lYCi6Y8O2x0PF1NDl9WpvFSUDhwZ11akpqjJ710nqZATTPPuRSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5+LJ7J7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332B1606A31D;
	Wed, 16 Dec 2026 15:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5+LJ7J7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8597B1F00936;
	Wed, 16 Dec 2026 15:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434693;
	bh=iatywYNQChfB8g24X7DnYLBh3jt+4V48Q7bnJrkRt7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5+LJ7J73UbNmsIrmz8Bq7FXMhfGqQic1JScQFcYV7GOIshGUgxIxHK029MLvAJZZ
	 w5CI6D3Y6pxS9dESF4NJet8WQr9nvomVGokbNY0jFMV84BZcsaFSUoCOpx0PMXMqRV
	 yKIJmh3KDVPgbx4GUa2ewOrv+AgZCK2YrRdl2+x0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0435/1124] jbd2: check return value of blkdev_issue_flush() when committing
Date: Wed, 16 Dec 2026 15:42:56 +0100
Message-ID: <20261216145353.328039199@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit b8e62a68c59fc6171c51e919beff5dff6e473f4e upstream.

For journals on a separate device, jbd2_commit_transaction() must
flush the file system device before submitting the commit record,
otherwise the transaction may get committed while the ordered data
are still in the device cache.  However the return value of
blkdev_issue_flush() is ignored so if the flush fails, the commit
record is still submitted and fsync() reports success although the
ordered data may have never reached the disk.  After a crash the
journal recovery will consider such transactions committed and data
written by fsync() may be lost.

Abort the journal when the flush fails.  The commit record is then
not submitted anymore since journal_submit_commit_record() checks
for an aborted journal.

Fixes: cc3e1bea5d87 ("ext4, jbd2: Add barriers for file systems with exernal journals")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Link: https://patch.msgid.link/20261013014028.1152277-3-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/jbd2/commit.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/fs/jbd2/commit.c
+++ b/fs/jbd2/commit.c
@@ -800,8 +800,12 @@ start_journal_io:
 	 */
 	if ((commit_transaction->t_need_data_flush || update_tail) &&
 	    (journal->j_fs_dev != journal->j_dev) &&
-	    (journal->j_flags & JBD2_BARRIER))
-		blkdev_issue_flush(journal->j_fs_dev);
+	    (journal->j_flags & JBD2_BARRIER)) {
+		err = blkdev_issue_flush(journal->j_fs_dev);
+
+		if (err)
+			jbd2_journal_abort(journal, err);
+	}
 
 	/* Done it all: now write the commit record asynchronously. */
 	if (jbd2_has_feature_async_commit(journal)) {


