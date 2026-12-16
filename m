Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438505;
	b=ol+kE0fNOpOzh2SHXgt4fY2oLfo++LSDG+34hxBN5B8ouc4zT9FelcHtiMtXrZUZ/sdI
	 2gzHOqLopSI940QX9LRD2uDIp2HLyHdBYhgMjoIj6DWVkeUEPctBXmEBxqI+yl6AIfknf
	 5Bpm9JqnW2FU9H/s4v7e2QFmWa41jxS8GXvzDQWIDzqG0gqeFoXrBYdTXgBeVND1Sirly
	 s3S6MD2DSqoddT9+p7lXP0yoGKMo8Bs7ZTM3Btqw7j/Qj0ovIxvCKCsufi/zFNF5X9zM/
	 7yxSl08LDSBoobqSEQ9M+2BnP5Hiu4kRbN2vGuqEkVzi9HCC9936NdiuVcLdhIB8A+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jpYDyT3KoatMhO7+JKHA4gsAzGJlbk4FFtZXS6dOGqo=;
	b=Hnh6Bk2wWCMB0E8HJhST10Y/UqNLlOwoBlueUy/rS6j1U0iwmgNBZssGfeZc2wgt2y8C
	 BKrsS8nzA+xv2+P/Z3EjeNJD1kHL4+M+wBeUmNRDWo6gQZD3Cvbm72kT4JMv+VEapnQ9I
	 axXrtUtD8ByjZW8fxb8kW7FBSpTDVtt16MzvIeWKuDRAUf+sXQh+qbwmnBcVgL5IV3gYk
	 z6d1oXksB0JeJZQ1XWkP+AnoPwqkdaB4cV+PkHtL+ZvTbpZkWsj30L5jlEG1EVGW3FV9L
	 aSwVS32zPTq33hzVLeJ/hXslNoD5rZ0tLY3meGtamFJPFFrbNsdn+fhh06yVZ3IowRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cNZt7SU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63F6606A31D;
	Wed, 16 Dec 2026 16:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cNZt7SU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF6AE1F00936;
	Wed, 16 Dec 2026 16:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438505;
	bh=jpYDyT3KoatMhO7+JKHA4gsAzGJlbk4FFtZXS6dOGqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cNZt7SU7e/YoL1No5jNgMwFilYqcbaHvKDRw07oZ3xp8u7lpg49xS/meqTx4e9+Z6
	 y4dNMfKUyTj/iWAUpFioQN7RhrLRGQK+KBw9O+b037lv1fc0l/zj+r3e2aCO+PfIQT
	 SoPmrIBiiu0Y5hh/+OZHMQP5hhT0j2ZxVLR10VzY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 350/986] jbd2: dont start a fast commit while the journal is marked empty
Date: Wed, 16 Dec 2026 15:43:29 +0100
Message-ID: <20261216145337.665103212@linuxfoundation.org>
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

From: Daejun Park <daejun7.park@samsung.com>

commit 543341eba8f4f2c6de0aa7b74b3c50dd2c5825b4 upstream.

jbd2_journal_flush() checkpoints everything, and
jbd2_mark_journal_empty() then writes the journal superblock with
s_start == 0 and the fast commit feature cleared. It sets JBD2_FLUSHED
so that the next commit writes the log tail and the feature back, but
only jbd2_journal_commit_transaction() looks at that flag. A fast commit
started before the next full commit writes its blocks while the
superblock on disk still says the log is empty: jbd2_journal_recover()
returns at once and the fast commit is never replayed.

On ext4 with -O fast_commit this happens after ext4_freeze(), and after
a remount to read-only, which flushes the journal in
ext4_mark_recovery_complete(), once the file system is read-write again.
EXT4_IOC_CHECKPOINT and online resize flush it as well. An fsync that a
fast commit handles after one of them is lost if the system crashes
before the next full commit, which can be up to the commit interval
later:

  mount -o commit=60 (-O fast_commit file system)
  echo first > a; sync
  fsfreeze -f; fsfreeze -u      # or: remount ro, then rw
  write b; fsync b              # one fast commit, s_start still 0
  crash (kill the VM), mount
  b is missing

Refuse to start a fast commit while JBD2_FLUSHED is set, as is already
done before the first full commit. ext4 then falls back to a full
commit, which writes the log tail, and the fast commits after it are
recovered again. fc_info counts the refused fast commit as ineligible,
as it does for the existing check.

Fixes: ff780b91efe9 ("jbd2: add fast commit machinery")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261007-jbd2-fc-after-flush-v1-1-548bd91cd959@samsung.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/jbd2/journal.c |   13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -697,7 +697,8 @@ int jbd2_log_wait_commit(journal_t *jour
  * it to complete. Returns 0 if a new fast commit was started. Returns -EALREADY
  * if a fast commit is not needed, either because there's an already a commit
  * going on or this tid has already been committed. Returns -EINVAL if no jbd2
- * commit has yet been performed.
+ * commit has yet been performed, or none since the journal was last marked
+ * empty.
  */
 int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 {
@@ -716,6 +717,16 @@ int jbd2_fc_begin_commit(journal_t *jour
 		return -EALREADY;
 	}
 
+	/*
+	 * The log was emptied and the superblock on disk says so, which makes
+	 * recovery skip the fast commit area as well. Only a full commit
+	 * records the log tail again.
+	 */
+	if (journal->j_flags & JBD2_FLUSHED) {
+		write_unlock(&journal->j_state_lock);
+		return -EINVAL;
+	}
+
 	if (journal->j_flags & JBD2_FULL_COMMIT_ONGOING ||
 	    (journal->j_flags & JBD2_FAST_COMMIT_ONGOING)) {
 		DEFINE_WAIT(wait);


