Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444153;
	b=GdKZqOLoMdokrtu3OrX/3O83IB2FzrInHlS7nHorYWoHgsup5sOcH0/739RPzmvdFvhD
	 56iCy2oe5H6gXfre7dc1vzBZEywuepjMI3XAVzJIHvmRuILLPo5BK51v34UdF3YGUhZdF
	 1vS+xEwi6JzWZ5jERknIi8LrKN/KiWKRQ5fYdb0XuE3VyCO2wutidjUNh7Gvr6AvIpS2G
	 lV8kVoGw6O1jWWW71UK8pYZuyK32c3d5+WYD0ehMdnhkIWKwOp7xPUdUPMNcLGgv7A8xX
	 wVb4QA94TPKsGNju6sYvd8Bh0PcXClI1zzZojrxIFUQNgUpOXsHWdLmkc66Fok0Ucsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uwXkNZjqVuMKIpf3jpnZt77uU+PNPG5eYqDV512lfAY=;
	b=ToUhwleL9ZKVkPrLg54zs/J7SAbB16hfKj9RiihNOGqNo7nr0e7q3Bd553PD8P/p6Onv
	 AtfcUdEbLYDHmYMZH8BSUBF9g0tmWMZK22jAtU1vy3CiRL+B7rfTkh0xODvVQqtkB35wW
	 Tiu9+aFJ+50xmy4y12BnDmM5sokz+fMQe3+SukdKuNLtV3RKxDuQMyvo/2As1AHykdR4c
	 +mRxK9k8cLiweueTIDLjRBqmUI5bgFTudoBnYTuSDX5m3bXYFyjPKciLcEe83HgPlh88o
	 g4T62b24qYq8ykaaUIFYXrLyH/krwJswW8161NYVEAsDNm5rowea3XVlxLU6phnvGIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GHlrV7Ey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C5A606A321;
	Wed, 16 Dec 2026 18:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GHlrV7Ey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF0191F00936;
	Wed, 16 Dec 2026 18:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444153;
	bh=uwXkNZjqVuMKIpf3jpnZt77uU+PNPG5eYqDV512lfAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GHlrV7Ey5CxpXMn8ndgDKKqBFv91gU1T3dBb8jYZrwC4vYjX5fhy2rW+M4MOd4WKB
	 DcP8WHQVmQBUrZz1ncjdr0wMI8CxLR3mN3MpjdR4tp2zpcFBwbmX5Sh9AgXaMPgfGh
	 iMH8BC07ClmIIMlx2xvs1JWkF+f2Q/ZVBH1KvEXc=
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
Subject: [PATCH 6.1 004/540] ocfs2: unregister the JBD2 shrinker before journal shutdown
Date: Wed, 16 Dec 2026 15:44:21 +0100
Message-ID: <20261216145246.322758982@linuxfoundation.org>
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
[ sashal: Replaced jbd2_journal_unregister_shrinker() calls with direct unregister_shrinker() calls on the embedded j_shrinker. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/jbd2/journal.c  | 6 ++----
 fs/ocfs2/journal.c | 1 +
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 36c940001249e..e71bb12a15dbe 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -2199,10 +2199,8 @@ int jbd2_journal_destroy(journal_t *journal)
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
index 880ef27e6d2b7..b9f4ad2069aac 100644
--- a/fs/ocfs2/journal.c
+++ b/fs/ocfs2/journal.c
@@ -1086,6 +1086,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 			mlog_errno(status);
 	}
 
+	unregister_shrinker(&journal->j_journal->j_shrinker);
 	/*
 	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
 	 * the journal is destroyed and freed.
-- 
2.53.0



