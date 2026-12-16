Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443166;
	b=Q+0Eb3O+2VWe+WktZrNah/SzCr8VDmn10h2APX3MwioZmH2+dho7e+8QKWaX+UYvXxJ0
	 DskDpuNhYob4R3vnVjNc9J3o/jjhrc9CAfrzLsMPArWs0+oz1v0NIUEQKySA1gm+B8RQR
	 SB1z375/Ga7bt6kXrTxBk9x2FxHIe45WMdzOuGAbx1YfcB7kS1ppFhxDP4mb+VJCqRqOT
	 Zjbf2KgG58A/t5aQUy8aou23Pdt1HZmgypAUPRNAOnlJOH6ATrq0ysgffI/nq5ZcmE9ud
	 UsAiUh+kGjLD7MqQS4PHVDoiB4nB3ZuoPDAyOk9CZfxkkJNNEsLXusqffszhNNz/zkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQdSXF/+/bQbgjBK7b2o3FAnEU/eCDHZtv6JJ2hbhtM=;
	b=d7pS3klpIawS7w0F+aOxoQsdZthjlnjdM0IXm8+9/a4yhE7RKzZt5yDequgUfqcPoHSF
	 JvuryQQIbgUP8lSfqR1RfXBhVIDnWiFT8prBVn0h4ZL7zKKQSrONfS+vUW4QXzelFZR3u
	 +JxQQ0Pu0S212q9qk+nLnyLjLaMCAuE7WITjImNpqGwH5tfO4hecgIfwMD7t3Jx7RaWsS
	 DIjOSLoJ8zKEzwLQc91AVbJBIRuhc+GvE8/V8okBFlqe6f2B0oVusv48uQFbbfVB8xJc0
	 jshw+YD/5Hrc7TZ2rSyP0OP5QcJnlTo1bpZ+kXHw6m1KwFl1ie+SN0GGTp9ClFgnbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XDG3OLYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE63606A31D;
	Wed, 16 Dec 2026 17:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XDG3OLYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 176B91F00936;
	Wed, 16 Dec 2026 17:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443166;
	bh=XQdSXF/+/bQbgjBK7b2o3FAnEU/eCDHZtv6JJ2hbhtM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XDG3OLYLN9uVkZO2nxZ5H//dIemoe/9xL/poQwKJ0cbrzJBKaQZC6DWN20hxndGi8
	 I88/n3J8lzl5/yZo4NHGHBVkxJQpJLTaZlzDymg7Xdf851j4f+e7vKTKFBEirIgQAw
	 xchxkdcb7sbAYjgmctbzh25jP/L4I7rtDl6I8IRc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 291/631] jbd2: check return value of blkdev_issue_flush() when committing
Date: Wed, 16 Dec 2026 15:47:47 +0100
Message-ID: <20261216145301.818822722@linuxfoundation.org>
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
@@ -781,8 +781,12 @@ start_journal_io:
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


