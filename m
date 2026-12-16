Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443169;
	b=0w2resTIBDU8w6GyaiKNNiYIsUiheaxC/b5Y6LDzPO74t/j8JVaqA9pOuUqXglMiJrQb
	 gsJoON3PyJYMENCOtTDd65DVKv+qbTZymWaPeR+3wA4Xykg0obUQwHVxPHO9L7PcwTxcd
	 RxIaeaQxjHCGIzW8UjcFwNnzJnBXBAOwLsVH3A6ea7dJaocxqUTYp58/pGmDpQ4ajBcH5
	 DVvq9KHW/mI7CRveYnEn9uYKiuGBdmNhMW2J/4D4yrreQ1umqc4LImVx6JxBiowRexNbk
	 Olfy8GgrGXeCHcyq+hJRNgCUSylQkk2HqYLmnqMbeAdQT8Mo2w1500y/BryYbAzrCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mWhIKwvtH7o+ygYF8gKJyD1R5NMBWCH4oXth8FaGmD0=;
	b=J0a7V00jNLeRVXs88kAtWwKutCxS4z0ANe37EAovyao24tEcvqjkj49+sihvxIfOV01Z
	 LqmnbDvKtkuUxzDc/qx+maEJmL9KOXLmDNC3ZduOuSaNJ2POsz2jnPv2h16zA8Q/pSxOw
	 2RMim8IIZOtks7KawzoyqDyNsl5DYpsGiW/6vYDbvtGxKn8YzscAG2N5OTksHoXWjdstm
	 /p0s60uXkBw9ldB6hiZ5TiL0GXfuYiptW6Yt5zkTU/THPL9E/5dNyX+aZPelNVcmSE9kn
	 O2coAMTyLfNt5rAUvhv0IlwD/icBs8h4u7CQhRu5hAMdbIIiDztWBybd5MM1nOwLa+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PcKVxcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34E4606A31D;
	Wed, 16 Dec 2026 17:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PcKVxcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08B01F00936;
	Wed, 16 Dec 2026 17:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443169;
	bh=mWhIKwvtH7o+ygYF8gKJyD1R5NMBWCH4oXth8FaGmD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2PcKVxcqC2g3SKtLGVFGXTcL0VCEbdjTBo7i7sAzyzAaMJ2Bs2AYuqwa+tL3BELxu
	 tt08+AN5LM0PVEEfvvw7AupibXBIGbwrHgqH8r6/jYwWzz52NcoBOgpVD2UymKTfi0
	 EXFx5H1q278DeBl4j+Z29pu89fvc/EFCqjxRyKXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 292/631] jbd2: check return value of blkdev_issue_flush() for async commits
Date: Wed, 16 Dec 2026 15:47:48 +0100
Message-ID: <20261216145301.843925157@linuxfoundation.org>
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

commit 9e3cb03d39332370474222437660efb2ede3be6b upstream.

When asynchronous commits are enabled, jbd2_commit_transaction()
calls blkdev_issue_flush() on the journal device to make the commit
record permanent.  However the return value is ignored so if the
flush fails, the transaction is considered committed although the
commit record may have never reached the disk.  Abort the journal
when the flush fails, as we already do when waiting for the commit
record fails.

Fixes: f73bee49855f ("jbd2: Modify ASYNC_COMMIT code to not rely on queue draining on barrier")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261013014028.1152277-4-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/jbd2/commit.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/jbd2/commit.c
+++ b/fs/jbd2/commit.c
@@ -893,7 +893,10 @@ start_journal_io:
 	stats.run.rs_blocks_logged++;
 	if (jbd2_has_feature_async_commit(journal) &&
 	    journal->j_flags & JBD2_BARRIER) {
-		blkdev_issue_flush(journal->j_dev);
+		int flush_err = blkdev_issue_flush(journal->j_dev);
+
+		if (!err)
+			err = flush_err;
 	}
 
 	if (err)


