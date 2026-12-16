Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444882;
	b=e/y3VLBI7++jUOlTpyIMlVq7YuMzX6RhGgsq0Y7ZxKIywHdI8LIy+3blNJI3o6Vcb0hk
	 1JMzFpB3V0h0pot1q67Bn4T5eu2reaTMaR8LbVQLjw7TVU97WxSRaFmJy/aelJxaUD4NK
	 L2PmwXRZqf/7TuMM/4MfgtR55J9jA6N6s0INdPXHSJWAfbGI2ZaP2b3RoHzAg4eaDPra6
	 iq2P2iQytmBdz7Dq/17TTYRyK5yPJn8obpAQHRLuYeXICMdWLzXRePRcRD+72EwPEUali
	 NwnXXcD1pqkPfIQBIU0yfpUk1Sf59qHh1LEum9gopFQopYcVEtrFsN/odX4op3sOJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lpVCg8zl6dRkJFZJHGziqUEEjRowGno29MLjpOm+iJE=;
	b=k3cLn+yTGxaIk0yWuP9898KE3QAcFKC2xSdW/ajav83qMaOU4Y2mj9/VxpRppT5/mWXn
	 fq/9Akg2oU2oVGrCvD1lpNdXfweDS5KhAIP4Lq6d0sjFZY+MxTSztVotEJfqRK+XnZdzD
	 oaANEWqA0V6VJheuC9rggaClQrGxeLwd/8gXY2cEp/ixsNrqjfPshj9MH1oYlXios6t1y
	 T662OIKBeUPa6a3y22aYC7Wuo884Ra/cuduNse32vz4BphGqT6Oxb/74TBsGTZVf3hIpE
	 mGGls2l0vHszhbutWVidawkPYlHcGGgByESBGL3XaMAS/6JG59DQ2eemDSHUljXkbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UhdEAgHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEED606A332;
	Wed, 16 Dec 2026 18:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UhdEAgHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891321F00936;
	Wed, 16 Dec 2026 18:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444882;
	bh=lpVCg8zl6dRkJFZJHGziqUEEjRowGno29MLjpOm+iJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UhdEAgHUuY+mEGRUvCJsDHHGyfw+tFGuEM3jckODELFCgVqp6qKvTsSAFh/dyFKb8
	 ZF2kf7FgJ+ywOYRtLTaUHE/ekV23Vj4rol9cbukyg31xRbHtqyeVQ5Y+FrU2W5amNj
	 cAczW1WjJ8/Zyqf1MBf34t9sD/HkULDMziEtKp8c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.1 265/540] jbd2: check return value of blkdev_issue_flush() when committing
Date: Wed, 16 Dec 2026 15:48:42 +0100
Message-ID: <20261216145253.523693896@linuxfoundation.org>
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
@@ -815,8 +815,12 @@ start_journal_io:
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


