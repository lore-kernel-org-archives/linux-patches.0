Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438560;
	b=Q38+5PoPrtjZhMTLIAyG6xiuxuwWkYV+PDUkppuKOsCt7Hi0iqMHEY5NtD2KCi58R8HQ
	 HLEAhtBxPGf9fN/fNKNnBZy4xPIvlI0uRgNzP+t0arbGRB1PW7KbAUNYaRJjHC9fzCemA
	 ZxcJ17pufIAen8BueVJUQCGavlFbErMBGG7TAtcm+k2n0ylQ+OONFWbGZYWkY12v+dgqN
	 tFjpt8fltqcsuYwBeW0Ipv82P2CtLkDRs6f5sCfdBDwU6aym7Aou5hTRSgAgFsIeIQYsW
	 7/L1ZBP3FbtN4lu75emJoxEJxM/1tLI3Zdw3lmPt8Kb4C4EEQBy8WhU1XLHdM8NOCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hi2hf5nXPrFXUv4PFE7nJ9aJZC7HWUGErZC98kzYHJY=;
	b=ZDyy+dzNUw90+6RLkn6h63Zrwbov5dvnTu9F1ma+8JnecuddDIYcVuUOM4kvALiTywVz
	 sIK9Uf0MdBUPUbVt8eCxzGfkG6tFynnQX8AYkvuRVLfffh8zK2DsoUB8r6ZKbnCjHzJL0
	 uz9posEWMiIMMrFgEzkOVfonuqrAbPZ205IuXKlSxCS0TOvq3emF40y1uwTh+wpf6+hrm
	 UhcAAHmBcV+c9nNSQn3z1BVk7c9Vrlf8PkXh58yT+u9qtRPTbUfZW6GC5Ia5+MmZuQLYb
	 eg2R/y28cjt52+04YUfqy/QlGjtSHIxCWQVWPcaLDWME0W44VNJpZZ15XtPhKaAYUSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LavC0+Qs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A84C606A320;
	Wed, 16 Dec 2026 16:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LavC0+Qs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC21B1F00936;
	Wed, 16 Dec 2026 16:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438560;
	bh=Hi2hf5nXPrFXUv4PFE7nJ9aJZC7HWUGErZC98kzYHJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LavC0+QsIZkYWGs6x1bHNY70kFMwaig+37kX4+fxA0xb1pDhVxo4QW+F3Ibt5ZbFF
	 +D8NUFvNxla/9MNzQ6yuraGWutmky9f6AAQECtrKrcb1UAn22DStroX63k9NaQ+zwK
	 KD04iwJGCOHUZirkHVyqtEqlEq74UnY2wJ8chgKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 385/986] jbd2: check return value of blkdev_issue_flush() when committing
Date: Wed, 16 Dec 2026 15:44:04 +0100
Message-ID: <20261216145338.426610041@linuxfoundation.org>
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
@@ -774,8 +774,12 @@ start_journal_io:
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


