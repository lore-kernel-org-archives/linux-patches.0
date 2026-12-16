Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439933;
	b=QrAS/G7snKBjPi9Qh/S1ZxDwEVmxQgLsB0Nz5AITh3Rim1J/T+QufXrXTBkrEXEK5UXr
	 AqYdLfka994MUZUFszneXatWmcUbKVKB1WhPm2cNL2My0G8MgSSPnS8PLSXe0WuK2CxJs
	 1BSQLe4aQyCJ4CciQOlcOFyec7bWflVfrXXfKmUQo7NUACVtBMQCT5dYdo1PzPsFqG8j3
	 5ZD8o7Eo+wJNAhcsxGFWlqMkQWvfjfaKdTp9HSYC1U2bHfKWOl91+BVXSpHB89TfVNq1F
	 EDGKOFkn4371HyCKUVuyv2ae043nqkcYWeXJw6Rw8Zyy84XBXn0E3QWEnM5ChVK21RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RhZLbDizfKRzksm+jfWKftCfa/puSFDxZs6zpqVISd4=;
	b=0JYpOI4yjvDky+rP4UQ73is1cJw4Znv2khbi8FvieFMixZzvkukFClm6iy4MkdGUYV3n
	 5jDUuKeDmTG+s4/KLjOGBt5x19PVrN0FcfOBZRhsNQKh8h2twOnGAqggHluSHK0XMd8H+
	 UN1zuouhMtry6QkDPSL3OT2HTFmGU47BghCviLdtFhNeoqAQ3YWCgJZZgnMUFgvtahe30
	 IeEOGsswNeQJcbmI1on4q2UGUzljPlXufTJeGPFzpTXCn4qacm9lEPf4bKa6374biuqGV
	 lBKkf7B7975PGSSbuYuwrO4JF+iV60dmiwzd63+xrhbZi8Vi0xS0wT5MSq8SRGlTILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1LmArBY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29571606A31D;
	Wed, 16 Dec 2026 16:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1LmArBY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DECF1F00936;
	Wed, 16 Dec 2026 16:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439933;
	bh=RhZLbDizfKRzksm+jfWKftCfa/puSFDxZs6zpqVISd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q1LmArBY+ZpxC1SmH4tkhzv4diY0bTPLe1iIKfuohotYSZ4gNdIp+yEof7F6osHpQ
	 zrakhlpZ/o006hQAfZY7spqvocCQEMyRxAONMOCZSbqUdMz6D2tH+zE7S6iOM7ZAPF
	 wYlK7/GD80p1M+jLeb/X8yJkWoFo6DL+uJSRJqD4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wengang Wang <wen.gang.wang@oracle.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 872/986] jbd2: store more accurate errno in superblock when possible
Date: Wed, 16 Dec 2026 15:52:11 +0100
Message-ID: <20261216145349.831599056@linuxfoundation.org>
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

From: Wengang Wang <wen.gang.wang@oracle.com>

[ Upstream commit 80d05f640a51f94b88640db7f1551f8e8fee44b9 ]

When jbd2_journal_abort() is called, the provided error code is stored
in the journal superblock. Some existing calls hard-code -EIO even when
the actual failure is not I/O related.

This patch updates those calls to pass more accurate error codes,
allowing the superblock to record the true cause of failure. This helps
improve diagnostics and debugging clarity when analyzing journal aborts.

Signed-off-by: Wengang Wang <wen.gang.wang@oracle.com>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Message-ID: <20251031210501.7337-1-wen.gang.wang@oracle.com>
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/super.c       |    4 ++--
 fs/jbd2/checkpoint.c  |    2 +-
 fs/jbd2/journal.c     |   15 +++++++++------
 fs/jbd2/transaction.c |    5 +++--
 4 files changed, 15 insertions(+), 11 deletions(-)

--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -698,7 +698,7 @@ static void ext4_handle_error(struct sup
 		WARN_ON_ONCE(1);
 
 	if (!continue_fs && !ext4_emergency_ro(sb) && journal)
-		jbd2_journal_abort(journal, -EIO);
+		jbd2_journal_abort(journal, -error);
 
 	if (!bdev_read_only(sb->s_bdev)) {
 		save_error_info(sb, error, ino, block, func, line);
@@ -5874,7 +5874,7 @@ static int ext4_journal_bmap(journal_t *
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EIO);
+		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 		return ret;
 	}
 	*block = map.m_pblk;
--- a/fs/jbd2/checkpoint.c
+++ b/fs/jbd2/checkpoint.c
@@ -113,7 +113,7 @@ __releases(&journal->j_state_lock)
 				       "journal space in %s\n", __func__,
 				       journal->j_devname);
 				WARN_ON(1);
-				jbd2_journal_abort(journal, -EIO);
+				jbd2_journal_abort(journal, -ENOSPC);
 			}
 			write_lock(&journal->j_state_lock);
 		} else {
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -949,8 +949,8 @@ int jbd2_journal_bmap(journal_t *journal
 			printk(KERN_ALERT "%s: journal block not found "
 					"at offset %lu on %s\n",
 			       __func__, blocknr, journal->j_devname);
+			jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 			err = -EIO;
-			jbd2_journal_abort(journal, err);
 		} else {
 			*retp = block;
 		}
@@ -1883,8 +1883,9 @@ int jbd2_journal_update_sb_log_tail(jour
 
 	if (is_journal_aborted(journal))
 		return -EIO;
-	if (jbd2_check_fs_dev_write_error(journal)) {
-		jbd2_journal_abort(journal, -EIO);
+	ret = jbd2_check_fs_dev_write_error(journal);
+	if (ret) {
+		jbd2_journal_abort(journal, ret);
 		return -EIO;
 	}
 
@@ -2194,9 +2195,11 @@ int jbd2_journal_destroy(journal_t *jour
 	 * failed to write back to the original location, otherwise the
 	 * filesystem may become inconsistent.
 	 */
-	if (!is_journal_aborted(journal) &&
-	    jbd2_check_fs_dev_write_error(journal))
-		jbd2_journal_abort(journal, -EIO);
+	if (!is_journal_aborted(journal)) {
+		int ret = jbd2_check_fs_dev_write_error(journal);
+		if (ret)
+			jbd2_journal_abort(journal, ret);
+	}
 
 	if (journal->j_sb_buffer) {
 		if (!is_journal_aborted(journal)) {
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -1219,7 +1219,8 @@ int jbd2_journal_get_write_access(handle
 		return -EROFS;
 
 	journal = handle->h_transaction->t_journal;
-	if (jbd2_check_fs_dev_write_error(journal)) {
+	rc = jbd2_check_fs_dev_write_error(journal);
+	if (rc) {
 		/*
 		 * If the fs dev has writeback errors, it may have failed
 		 * to async write out metadata buffers in the background.
@@ -1227,7 +1228,7 @@ int jbd2_journal_get_write_access(handle
 		 * it out again, which may lead to on-disk filesystem
 		 * inconsistency. Aborting journal can avoid it happen.
 		 */
-		jbd2_journal_abort(journal, -EIO);
+		jbd2_journal_abort(journal, rc);
 		return -EIO;
 	}
 


