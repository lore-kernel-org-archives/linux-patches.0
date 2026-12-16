Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443077;
	b=r4h2YONZYkJ3H3+Iyc8S62qYOUQ+g+jWibNaIKfztT1DLSxM8hLSQMdybaecXTh0RVUW
	 2m9R6f4LWazEO29lRHgVyeU4CSWrzrAmPBI/cex/61e6ia/opQ9aHSzDq4GjflarpiejG
	 EWZX/bZgUMhtH5MCIEJ//73X+0+q02Wc1NHfdxaabq9xNScdi0pxnEtgZ6MnmijdCt2Bm
	 WcwRX9oNgAMGbV5qvdSL8K7phc8nXe2AbUQBHlEtsDchkCbYkHVgZNfotlVkeHAMaGPkc
	 GN1rzJ9xOo4asH1BGtAN2uWnb/mqdqA61wtawg9X00Th3LEHuRB0jbB+kf1uFIRfIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BrxeprNTdkOa3LWXlibw0CpPsUoEugfnYZJQhoN/HNQ=;
	b=4xQ2UYIHV8wDhlYL+3+EK0nbOUYhuLmn55wLbDile09vW5XLS+RpTzHbV/5yWcbfxtsG
	 s4b9nFSp7+vvuhMpEEJ3lgvw5p9tjnD8d5FU/Wgs8gw790i8Ggme62hySy3+S5bIKX+s9
	 GVWuEAJRFJNwP9n1dRSbI7NxJo3gP+/xUSWdau+ZToBgMFQBf8rUlCPGB3TxUBMwtu8Sp
	 Y0tmsS+5b5hH00cpsyIiGqZODHZjMJpU7n1E4mESmbYcA27Pil5Zn+aTU5oVa5lowx7kC
	 k0h5eScuThlKKctJOPEQcDC9/02PyfX4wNDU/u05Qvw6kFBTM4OzfrKDoSoUKFFTczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XlXoxnaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6086A606A31D;
	Wed, 16 Dec 2026 17:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XlXoxnaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC6031F00936;
	Wed, 16 Dec 2026 17:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443077;
	bh=BrxeprNTdkOa3LWXlibw0CpPsUoEugfnYZJQhoN/HNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XlXoxnaCJw+pVyxboJ3dAM37NV1FzDHUokN03bS1uRO90aSrs4hIwOZ4QD99NL2Mj
	 rXwsSwqkJbaLmrp3TK5duGNBZ5VyziPAeKGZv6eWUslTXP+Hp4tWFSzCVYmrCKDmeJ
	 E9co5JlMfm/j0kOA9wMioUjcUWEyP+GI8Ao4ccfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	guolingxing <guolingxing@tju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 264/631] jbd2: check return value of blkdev_issue_flush() when checkpointing
Date: Wed, 16 Dec 2026 15:47:20 +0100
Message-ID: <20261216145301.126451223@linuxfoundation.org>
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

commit 40b2a37f9a7e2264e7f62949ea5b27020a0eacb3 upstream.

jbd2_cleanup_journal_tail() calls blkdev_issue_flush() on the file
system device to make sure all checkpointed data are on permanent
storage before it updates the log tail in the superblock.  However
the return value of blkdev_issue_flush() is ignored so if the flush
fails, we still advance the log tail.  After a crash the journal
recovery will consider the checkpointed transactions as committed
and skip the replay while their data may have never reached the
disk, which may lead to a filesystem corruption.

Abort the journal when the flush fails, similar to how we abort
when detecting writeback errors of the file system device.

Fixes: 79feb521a447 ("jbd2: issue cache flush after checkpointing even with internal journal")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Link: https://patch.msgid.link/20261013014028.1152277-2-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/jbd2/checkpoint.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/fs/jbd2/checkpoint.c
+++ b/fs/jbd2/checkpoint.c
@@ -346,8 +346,14 @@ int jbd2_cleanup_journal_tail(journal_t
 	 * need this to guarantee correctness.  Fortunately
 	 * jbd2_cleanup_journal_tail() doesn't get called all that often.
 	 */
-	if (journal->j_flags & JBD2_BARRIER)
-		blkdev_issue_flush(journal->j_fs_dev);
+	if (journal->j_flags & JBD2_BARRIER) {
+		int err = blkdev_issue_flush(journal->j_fs_dev);
+
+		if (err) {
+			jbd2_journal_abort(journal, err);
+			return err;
+		}
+	}
 
 	return __jbd2_update_log_tail(journal, first_tid, blocknr);
 }


