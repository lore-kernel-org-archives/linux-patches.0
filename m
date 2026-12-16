Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444885;
	b=t0kHdGhTNh8Ctf2kroc3diuVa7qU1XNzRhF4zpect5I9yv29GVPa3kmM3yL2xJUDveJZ
	 bhfZGPax/amOVjHx7KBRGddJGfm8XwBM279pOOSf761uURjCtITH6RpfcbPGQ1efPrdCa
	 Z8m27htFeV6xCfi7k+0ywT3KGSRXLOChmcIxlxe+8Igz+cOcKux9+Ybjvvwb2BsUgE666
	 M0yDZNP4yjZz/M7gh54mZXvQpOX+RqRxRGSUaSXPTFtIkqjJDrtjUhtdgZAUqAxxnn1Hl
	 4QigGUS3aIg95guVCx9EBGYW5iLPWUu9qgWBpZ0jjKP7NzYP3nTpgq0eOwvZ3/VY4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z1zDNxZ3Z1CmABRjJDQUvj/ItMaSPKjMdWZwbq4NrJk=;
	b=QAfVGHytLeYoBxU7CGwik5rpLlEy57blkh4ckMOKEX0/9X2nviMCYUAFewPYv4EtmUuB
	 BY3fBxWtRnIJ0rxRra6Pdwm/De5omCB7gVYj2TtZoTN/K+QEtpL6LTFGO81crJJJhTv+e
	 4Kd0ts8jCu6QPTcAnzt0HH1q07xlj5E1WcZUxSgFq+RImR3srrDEXxbltiaKXohWQyZYs
	 ZlArbr4fOR6feMye1vn6ceIs6mcgDOB5mPI/HqBhTVsca0bxGlDpPevJr11GpkYRXcWeK
	 AbpcDVbT6r0hNOv5aB4Qepmxka2nZPzcU/6hOydiicRU7IBwRksD/d3S/eet9+aa3wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVEKR7ls;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346C1606A682;
	Wed, 16 Dec 2026 18:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVEKR7ls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FB961F00936;
	Wed, 16 Dec 2026 18:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444885;
	bh=z1zDNxZ3Z1CmABRjJDQUvj/ItMaSPKjMdWZwbq4NrJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WVEKR7ls0wLb4MB/LeUjRxu+D2CWzZfMU8KTiqCcu43wfvoIdbj8tXDDldNkwsgKe
	 OfxSqVa44PpfbKO8nxpYbqIX7mm0h44uWnsnAbCQ+c87VvbSOf2fqWGSAsr/wIdHgZ
	 aEgH8TfCLmDaeD75BtOr1ArzeATbg/samzzxnQVs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.1 266/540] jbd2: check return value of blkdev_issue_flush() for async commits
Date: Wed, 16 Dec 2026 15:48:43 +0100
Message-ID: <20261216145253.550173408@linuxfoundation.org>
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
@@ -927,7 +927,10 @@ start_journal_io:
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


