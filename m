Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433955;
	b=KrEQJpNMkgc6uEW7CGYcbvEEib0u7T5wXKysEo77AST7s7YxGy1wi9tQq5R1Zvi7i3jr
	 tOAHIftiIlF6h1V+3OSanm6nwLSR7egaubwt9TKG/VOsrFKOovNaruG5Xh6A2YU5l0+MB
	 vVEhsX9GUiJj8EzTkqdjmKm9gA8BKS4lgTqQ/ZAoRT/SrEECSZlUyWEBvCAYZTrpkblR2
	 19rup0y0ccdXCQl4/uJbRCt1muHtA83/pJeO9Wjn4C24cqfiv45AM+TKrBQIGBs3CORLr
	 1ECNpDmIIWEXxI9UDZUIIRCBhVWD2m2HZbFpjj3As13WE8h+bvk0NBwokGFvyYkt5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+yXTJPxBVdlnRJfRxjglRyI38x1/kjQTlFWn1Yyk5I=;
	b=36IDqRGVuc5PC0x+J0z0nICJX+tZjiv9cwB+4ihT3MG+8mws5Bgg4DRDEjDKAQE+Mc3h
	 g8B7VhkCaUcgJ1cuxnviWK5QhNxD6siegGlzJqCyXB/lyJAwnfOdc6tn6l7XOCXZG/Job
	 j6DuhJBfXimHqHtwh9y/bcCuSrd1ne7yp9UFJj9hUvaaHaagIhEBQ7G+TMEUX8ESDvbKZ
	 2z47N/th+pOFpAYlNq+8KWyKDa3qG8NxV4EAzH9Xa/Q2SkFCbX4qDrYXvuwqyUJuUfmUP
	 xFFyyF+XNekNz/9LYt+1A4xExLm2F8evMQgtQ6ZMXhN2Ch4+BG6M4RW3+uQt9z0Pgtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJHUqRQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD658606A321;
	Wed, 16 Dec 2026 15:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJHUqRQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BFD1F01562;
	Wed, 16 Dec 2026 15:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433955;
	bh=D+yXTJPxBVdlnRJfRxjglRyI38x1/kjQTlFWn1Yyk5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uJHUqRQAR2Ck3UoQYphoYjtJAEhL2IRRp+b41bHYsK2mtLU8sP/Wi1QhGFXBvDWBO
	 i00r9jWA0fb9zQJzCg9V9IHTrD6qvyDU3AG+ymXocYk5Nblgd2lZ5l6CTgn4TArPJh
	 ekhiIRy4cqq3zEjU1v0OBTqXYpYXJA+91YAlfleI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0388/1124] jbd2: dont start a fast commit while the journal is marked empty
Date: Wed, 16 Dec 2026 15:42:09 +0100
Message-ID: <20261216145352.120502044@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -696,7 +696,8 @@ int jbd2_log_wait_commit(journal_t *jour
  * it to complete. Returns 0 if a new fast commit was started. Returns -EALREADY
  * if a fast commit is not needed, either because there's an already a commit
  * going on or this tid has already been committed. Returns -EINVAL if no jbd2
- * commit has yet been performed.
+ * commit has yet been performed, or none since the journal was last marked
+ * empty.
  */
 int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 {
@@ -715,6 +716,16 @@ int jbd2_fc_begin_commit(journal_t *jour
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


