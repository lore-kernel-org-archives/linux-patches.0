Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441252;
	b=Q0ZACm4sHoqhY8L4Dc5V1l/ZzOx32T7VYIWI2padVc7HYRJjmSk6UrANNrQN/e6sQF/m
	 nmpIvkEIUz/iIYfHPT4qhmdDcUAnP4Lcf8v8Nlt0LEzgM268s4FvivyaL1Dlu0OOi+73a
	 mL4DKtOdFVLMpz68QN1ZHJgIzrjPhQw5fWX0jQGSzPuflz7/uYmQRyF7gak8XYkWmd4Vm
	 XTVknIVh5eMaD8AiOvQ0piFT6l/iaJcxmUuuau1RwM8JkXlKm371sI/MBiNVh+YIRY1N7
	 /Sz7Jnz76T79QFEFPhkTixIoXtLEVwih1zwv1Ubp3H1eAcnZfVpPftX05UCZSZ0RoSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=icqI5Q3EeokXQPCsnpCvt4avETZ7NxXDkroM+C0eQJw=;
	b=4xet0CNyfaIC7KsPOrwfN9sNQYkZLf7m/fGJWt1Rzx6p0kmyQ1ESzHOJ8Atu+oh5KjSA
	 s6rcdt1Oc47mouKfFYhrOR8tt5bXeGmdsIg5v/1TN8eBedUjCVVWthD4A039lah7fvBYS
	 l78FzHOPQkcyxsnHdj02LBLQesonJvJJmGNHpCnjOpKTBENaPASygs+15O5J8PfoHfMeE
	 DD6jvSE6e8cTCsrLXy6yrlsyTH9odpw9JQ5BQlXkwOTZ+4hIWigozwAVQxQAO+4sLTeM7
	 mvypoKG2sgrwmeBiloD4HRoc0hvDohzTtT/1TPe9R/A4Qi/lmoXYKRa6ed49lsaOnTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aFBnLclK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBA3606A31D;
	Wed, 16 Dec 2026 17:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aFBnLclK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E49A1F00936;
	Wed, 16 Dec 2026 17:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441252;
	bh=icqI5Q3EeokXQPCsnpCvt4avETZ7NxXDkroM+C0eQJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aFBnLclKxlq5LhXW66jJ/G7iBknJQTdLLNb7UgoNJWxRbYLBpSivNteqI9cz9ns1n
	 66lODXGOTpMK4+5HV8mPB4RxX96Z7ZWwzb0LHyQnYh0lyFpEn6buLD22VPZC9xaXG1
	 OSDTtnGjkm2oKdRe1bbub8VCINDZaNePrq27hEC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 359/747] jbd2: check return value of blkdev_issue_flush() when committing
Date: Wed, 16 Dec 2026 15:47:09 +0100
Message-ID: <20261216145315.701759929@linuxfoundation.org>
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
@@ -780,8 +780,12 @@ start_journal_io:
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


