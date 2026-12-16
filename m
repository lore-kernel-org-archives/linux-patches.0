Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441255;
	b=GBjLKb9srjPFvs2lqF3TErQcls1IHUKOjObRZJAatCqSQcydCrGN3wjsITp2HEk4aDCC
	 hQtEFGpYrxNvB5fNZkRhUPs0nmGKaFMmmdkHvWGXTIpAKqtv/YVeEZYAdqj47YcRtU9tu
	 txe2LyClGpdQRLO2rCZr3Wn1dC+jrUnF1veYqe1CeA1mhisNPCX6+gJC7h8bhfluNv3uC
	 LlAOzrUG2gr53hHDLB5DtQz1y4QD6CX4U9eZ4eFOWBNgmsntd2wKmgjZ9W/AUbH87VDFE
	 XMnQlQeQ4N7ypEGAqflvP7YMrs1jcCDdRDFzWt52ey/41eMmUXEvFQtQizYnOxVlF7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PEviz6FX1IYBodj8Cd5syY8sieMqNgBpfXsIFPGsc/Q=;
	b=HdtA4DsQdf390PYigFF8qhEsOAnmRZW9oFoaMJQ3xAbj79BW8rSMNlyCYzBF4xYO8GcF
	 IgWJqnSLA23uQM2p9nk5hLEF/NQ8ll9ChUqMYm3myffR+XtcENy1d0btwVErgLpV8knX4
	 hfSLrJQN6UFvigmJxs7dGdupR4UV17fE7As71mtyZa8JNtf9Y7RMD8pkdC63rUWMNRASP
	 BkhLL0TypUqPbDi7ty6jUwVocfMdblOoSVSHeU6koJqC2N4rVqNjJbp3C9cKOppryX9a8
	 ZSEmCgs6U0zGXYh8LRbJ9Xt6eWktqcCleTU0dHUh3fG6dstrnOgM4xlnvMNbGAlrh/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qAmxxhIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D29606A332;
	Wed, 16 Dec 2026 17:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qAmxxhIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AAF51F00936;
	Wed, 16 Dec 2026 17:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441254;
	bh=PEviz6FX1IYBodj8Cd5syY8sieMqNgBpfXsIFPGsc/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qAmxxhIxIdmpPVkeTwMD5dZNvvB+RxClqVmpfRQnd1J+5tsZM/UoXvqQxORRtBBan
	 y75K77LPr7igSr+BA66CJ1CiNa8ekcL9eGSHXPn/rGUK+8/Yexq/D1Xu4EfC0aSNQs
	 7VSwNZ7pgOKqK0mFigbOc9L9+1uAShv3jj/cl7JY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 360/747] jbd2: check return value of blkdev_issue_flush() for async commits
Date: Wed, 16 Dec 2026 15:47:10 +0100
Message-ID: <20261216145315.727093737@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -892,7 +892,10 @@ start_journal_io:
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


