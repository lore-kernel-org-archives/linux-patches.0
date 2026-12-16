Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438563;
	b=rHEmu+RXukQLe8B0/WTTZ+Y3rRhv8lflcjFd15PDL3NMJ9B2giy5aUm2hgx/uQO5CmQI
	 9kOFGVVqzuiDoQgH4UXc9yfAiGvQ3UMc6vCpu8kehN0ERWwQLv9cIKBe1uWOle6r/vLyY
	 GbjQNZMzoIzIi+uOhNiwdTd5zcJPVn3aVmpwSmvAeydClPHluXrjp5tk5XKJvH3F0pNL/
	 A+lMIcwhgZhAmWGsUGqZSeBazvlbYSlCeqw0VBJFz8AzGtMDaslrMSpVZZf32Udr3o3cR
	 uixO14/+pPzOI+hoW/E+CtFjL4DIX82pfjQrqrK5WLtQWjH4C5qE8EgRHDMhLfL/Usg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XH9wHxLrey4VlLIiME9rwFUY715xHEzTNqV94XvTcC4=;
	b=qoQKqQ2uGlkHxUTh4eCTbUSUaPq1QCqNzP26HaH+WLdJ2Ufd8aEF4tNZ9km6BDuotysx
	 gWkwohAsjwiMIIqCY8nesbF5RX4P4JoQlol4bqUM/xCKesIG2FOIpQgL2GmJcXs/5OFcH
	 ZSpA+eJoFqXQ2LpQg+3tQKXb1URMpV3TRjBW1OvaEiIC4i/Z2k9nWdzdiErKdAqkI8LlI
	 h0qZTnbYGBMByQ2gkqMLKjUHQ9pNCJjdHVfC8kX90XjErdcTScsoPWNmpzxALUcoaPokq
	 FdwA03kMHk0V5v3PX6HrpCi0mUXW/6DsTzyu8uSbc3lOAvff6fegJEYfqaE9aMzHLzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CJxoCCYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C934606A320;
	Wed, 16 Dec 2026 16:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CJxoCCYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 906161F00936;
	Wed, 16 Dec 2026 16:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438563;
	bh=XH9wHxLrey4VlLIiME9rwFUY715xHEzTNqV94XvTcC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CJxoCCYU6sNpaGR92RrAdvlEvB7q/IbsrDhw2li1Gxq15nUfikqEtLy2qjc8TuBxe
	 R9SlKPvWn0fZafQcYYgsnQRJpCUfqC3gDiTffpQDQ1IeZDqAC3C41BlVnl7a3IMeDV
	 ECnV52u/4Xr755tor5QNgB5SaWNGLq8gM6QQFreA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 386/986] jbd2: check return value of blkdev_issue_flush() for async commits
Date: Wed, 16 Dec 2026 15:44:05 +0100
Message-ID: <20261216145338.449864923@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -886,7 +886,10 @@ start_journal_io:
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


