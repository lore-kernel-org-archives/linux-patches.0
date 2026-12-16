Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432844;
	b=OMYXok8/lGJH4Ch++NbXlDodBzAhcfSVHGjNwWW0zMGYrXSEJNc/rpQ+3Rsu3VVfsrtL
	 Ks5kuMIMGEMHwCa+aF1/hNDH8/ftNGE6TBCf2wUs3nOMVmFTFet2dpfSIu8lpMJ7+dU78
	 /Sj/8TWf8HJe8ds01e1UOkP4cyEYVEXB1ktXeq1Bi9VAMhwYNOLI+vZa7jg2NHSSgKtlX
	 t3YDttpr3TZuRueM4C3rJ4gBjMQdxc6k9C7qxfJS3hgWfARPU1Z3PlVy1/nPlVQX76QXV
	 3M/BC5A+DVnVPX36VhMQHA6xFme0ry8JCDJ5cKVtnGq4UMf/Bt7f5PRtEnownOiIz8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GAJfmcYcRUfDijCMaiOMyNji2XC8WoW2QyzKNooQWl8=;
	b=OJxtzbvwMhXJgKl3E/LMqMYscvOlhiBpUp369Rmk7wIQYDoqgKSaBu+X1q6cEByj4Isn
	 UJt62xeYSBBbxCl0XiFWI7RvL3OErnv8jFtg9zFs0iHX8fwz/oQKm/P8jPKKJsBfyQ1T0
	 PbpegkiDqHN1HAGgrc+a6/1Mf/xh4GwnDjnoCKjT5QmJgdBOBTZn9pa9LsOEJOEaQ4wNl
	 b9a9LzFC/sQQ8NmeWRLCkecqt59P72fiepfdBU9laOVh58+Onpqkp7gvjsORb3TIGWQ6q
	 KOJ3AiGzYk14tyHwuL57rvrGuKz43eWJ2fZZYN5S07ct1z6m9y+JWl/QkCT6ZpUBgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eAwZL+6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF5B606A327;
	Wed, 16 Dec 2026 14:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eAwZL+6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339CB1F01565;
	Wed, 16 Dec 2026 14:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432843;
	bh=GAJfmcYcRUfDijCMaiOMyNji2XC8WoW2QyzKNooQWl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eAwZL+6LG7CmzVf4WMplXD8wqFlV9ovlJu6a+QyZwx6YjoKQ4w8hUBFvh9XSMSE7s
	 ZErxhlz/GHSYw3CnY+KG6EY/rFcFttSUPhfTSD2YKLZx3qd962XuJ37Ed+t3/+MjXz
	 iYr14dHwVQ/Jq60vluS/F97ywCMw/u3tPcdkVQXk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	syzbot+38fdbb551940270021f1@syzkaller.appspotmail.com,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Theodore Tso <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 001/631] ocfs2: unregister the JBD2 shrinker before journal shutdown
Date: Wed, 16 Dec 2026 15:42:57 +0100
Message-ID: <20261216145253.874975076@linuxfoundation.org>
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

From: Andrew Morton <akpm@linux-foundation.org>

[ Upstream commit 3ed969df4756067a7bf633b48a173a2bb3d9b683 ]

sysbot reports a lockdep cycle through shrinker_mutex, filesystem reclaim
and osb->journal_shutdown_sem.  Unmount holds the superblock's s_umount
exclusively, while the OCFS2 reclaim path must first get its read side
with super_trylock_shared().  That excludes the two paths for the same
superblock; the report does not establish a runtime deadlock.  Still, the
lock ordering is visible to lockdep and produces the warning.

The write side of journal_shutdown_sem must cover all of
jbd2_journal_destroy(): ocfs2_clear_inode() can otherwise release a JBD2
inode through a journal that is being destroyed.  Move only the JBD2
shrinker unregister operation before taking the semaphore.
shrinker_free() waits for active shrinker users, so the journal and its
checkpoint counter remain alive while they finish.  A successfully
initialized JBD2 journal always has a checkpoint counter.  Destroy it
after unregistering the shrinker, whether unregistering happened here or
before taking the OCFS2 semaphore.  The semaphore continues to protect
JBD2 destruction, removal of osb->journal and freeing the OCFS2 journal.

The userspace-visible result is removal of this lockdep warning during
OCFS2 unmount; the report does not demonstrate a hung unmount.

Link: https://lore.kernel.org/6b0257ca.6ccd1e40.868ea.001a.GAE@google.com
Fixes: f277230d002d ("ocfs2: serialize inode journal access with shutdown")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+38fdbb551940270021f1@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=38fdbb551940270021f1
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261122093400.b726ecddf154f493dec1c892@linux-foundation.org
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Cen Zhang <zzzccc427@gmail.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Theodore Ts'o <tytso@mit.edu>
Cc: Jan Kara <jack@suse.cz>
Cc: <stable@vger.kernel.org>
[ sashal: Adapted pointer-based shrinker teardown to the embedded shrinker by relying on unregister_shrinker() to clear SHRINKER_REGISTERED. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/jbd2/journal.c  | 6 ++----
 fs/ocfs2/journal.c | 1 +
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index d94d272c0092a..64209cc572d93 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -2220,10 +2220,8 @@ int jbd2_journal_destroy(journal_t *journal)
 		brelse(journal->j_sb_buffer);
 	}
 
-	if (journal->j_shrinker.flags & SHRINKER_REGISTERED) {
-		percpu_counter_destroy(&journal->j_checkpoint_jh_count);
-		unregister_shrinker(&journal->j_shrinker);
-	}
+	unregister_shrinker(&journal->j_shrinker);
+	percpu_counter_destroy(&journal->j_checkpoint_jh_count);
 	if (journal->j_proc_entry)
 		jbd2_stats_proc_exit(journal);
 	iput(journal->j_inode);
diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
index c6a53c987fa99..aa356035e4c19 100644
--- a/fs/ocfs2/journal.c
+++ b/fs/ocfs2/journal.c
@@ -1119,6 +1119,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 			mlog_errno(status);
 	}
 
+	unregister_shrinker(&journal->j_journal->j_shrinker);
 	/*
 	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
 	 * the journal is destroyed and freed.
-- 
2.53.0



