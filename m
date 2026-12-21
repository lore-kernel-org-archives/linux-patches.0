Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870000;
	b=a+AZjKLROPcOOeGn5zNkCYGP5DXiQvrwEHcCFTfDQlTg9XvVctCE0gZw3d4FuxzZnvvD
	 AZaIxLt3DITTzjXLgoSP6uLMYzJPgJCNKn9fPOXHgLR3PUIaXQ0RnCyQeSC57Q1O06tOE
	 2oOIqEeZVujrZPSYv4i5mtgzyF3dwKd9iqDcmclHKIxvx9ylNKEzPXKP94Nokii5ApB+l
	 GrZNt6D2l0JU8lq9X/wTYk3ykXoDOkpI/X33um+f+jV4qyDQ66hrzaLr8XbyFDBMeQizr
	 UU//d/Ki+3igmuYe8DWIx9Cb1r+gPnsect93qvtNqID4T1K0ubivTKMfwy6ArPN0C4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y7iFz9jNrgDyyhA13iQ1vDcQ5tPELGPhTpyZN6QJm34=;
	b=Cd6L6PdCy7EmHgHgfg/cddizACU6aecU9G1/rSgyiJhc3i8t3pWcWwNTNfhlBge5qTlY
	 qfBj9rIDOS3xy0TtqYJibitIXhQp5GbmW+5BLzAzV/T7bRyG7mOy7+uUq0QvFNU31imPt
	 ZaYDDpWJB7PEk1SxfBmig4mvkN4GHVlxIqRpELnoKXTpXJooFX2hoMyS1uZJIfvqmfrbH
	 JjhEpB4HPYQrub9MQmez9Nbd6ZmqBbFj/H3Wy7oL/0Ls7J6OBFtzEyf7EVdz1ar8reW5n
	 fzX/MfAFEjCE2Z5CzcYiVLcQVc7IMqfJ6w3pO73i8ZCA/9Y6zacjikhLG7OiKdc/uKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hQ9XN0DE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A281606A31A;
	Mon, 21 Dec 2026 16:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hQ9XN0DE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8723D1F000D9;
	Mon, 21 Dec 2026 16:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870000;
	bh=Y7iFz9jNrgDyyhA13iQ1vDcQ5tPELGPhTpyZN6QJm34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hQ9XN0DE7P29VS4KeKwoQ5bsM6eD4KC/Wxr3+wjhmdUpzryLGXD7pQ5Gqya1JvWAg
	 A7OcqbyhbrUZvd/YCA6A9Jg3QqtNE+OZq+JcsInR+RjguWRjvq/Sz4o4ujeYX9MHD4
	 II08Ll2PvTC6pN8+I+hF+WP+leHhhXVpzOtuFZhc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Kent <raven@themaw.net>,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 260/336] autofs: use a generation counter for expiry waiters
Date: Mon, 21 Dec 2026 16:53:21 +0100
Message-ID: <20261221155109.417947510@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

[ Upstream commit 59003c932d085dd20ad733a78e58190c3e1c3914 ]

autofs_expire_direct() and autofs_expire_indirect() call
init_completion() on the per-dentry expire_complete each time they
select the dentry for expiry.  The daemon may issue two consecutive
forced AUTOFS_IOC_EXPIRE_MULTI calls on the same dentry, the second as
soon as the first returns.  A path walker in ->d_manage() that waited
in autofs_wait() for the first expire may have been woken but not run
yet when the second expire calls init_completion() again.

If the walker reaches wait_for_completion() after that reset, done is
0 again and it sleeps until the second expire completes, although it
never waited for that expire:

  INFO: task test:117 blocked for more than 2 seconds.
  Call Trace:
   __schedule (kernel/sched/core.c:7437)
   schedule (kernel/sched/core.c:7529)
   schedule_timeout (kernel/time/sleep_timeout.c:75)
   wait_for_completion (kernel/sched/completion.c:153)
   autofs_expire_wait (fs/autofs/expire.c:521)
   do_expire_wait (fs/autofs/root.c:275)
   autofs_d_manage (fs/autofs/root.c:445)

If the walker is already inside wait_for_completion(), complete_all()
wakes it and it retakes x->wait.lock.  init_completion() runs under
fs_lock only, so the second expire can re-initialize x->wait.lock while
the woken walker holds it:

  BUG: spinlock already unlocked on CPU#1, test/135
  Call Trace:
   do_raw_spin_unlock.cold (kernel/locking/spinlock_debug.c:141)
   _raw_spin_unlock_irq (kernel/locking/spinlock.c:229)
   wait_for_completion (kernel/sched/completion.c:153)
   autofs_expire_wait (fs/autofs/expire.c:521)

Initialize a waitqueue once with the autofs inode info and track
completed expiries with a sequence number.  Waiters snapshot the
sequence while the expiry flag is protected by fs_lock and wait for it
to change.  Starting another expiry no longer resets shared waiter
state.

Fixes: 6e60a9ab5f5d ("autofs4: fix direct mount pending expire race")
Acked-by: Ian Kent <raven@themaw.net>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Link: https://patch.msgid.link/179682111576.1891884.11098169350984420946@skku.edu
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/autofs/autofs_i.h |  4 ++--
 fs/autofs/expire.c   | 13 ++++++++-----
 fs/autofs/inode.c    |  1 +
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
index 23cea74f9933b..2e72758ed1812 100644
--- a/fs/autofs/autofs_i.h
+++ b/fs/autofs/autofs_i.h
@@ -22,7 +22,6 @@
 #include <linux/mutex.h>
 #include <linux/spinlock.h>
 #include <linux/list.h>
-#include <linux/completion.h>
 #include <linux/file.h>
 #include <linux/magic.h>
 #include <linux/fs_context.h>
@@ -55,7 +54,8 @@ struct autofs_info {
 	struct dentry	*dentry;
 	int		flags;
 
-	struct completion expire_complete;
+	wait_queue_head_t expire_wait;
+	unsigned long expire_seq;
 
 	struct list_head active;
 
diff --git a/fs/autofs/expire.c b/fs/autofs/expire.c
index 5c2d459e1e484..de7d3dc7c137e 100644
--- a/fs/autofs/expire.c
+++ b/fs/autofs/expire.c
@@ -296,7 +296,6 @@ static struct dentry *autofs_expire_direct(struct super_block *sb,
 		if (!autofs_direct_busy(mnt, root, timeout, how)) {
 			spin_lock(&sbi->fs_lock);
 			ino->flags |= AUTOFS_INF_EXPIRING;
-			init_completion(&ino->expire_complete);
 			spin_unlock(&sbi->fs_lock);
 			return root;
 		}
@@ -481,7 +480,6 @@ static struct dentry *autofs_expire_indirect(struct super_block *sb,
 found:
 	pr_debug("returning %p %pd\n", expired, expired);
 	ino->flags |= AUTOFS_INF_EXPIRING;
-	init_completion(&ino->expire_complete);
 	spin_unlock(&sbi->fs_lock);
 	return expired;
 }
@@ -491,6 +489,7 @@ int autofs_expire_wait(const struct path *path, int rcu_walk)
 	struct dentry *dentry = path->dentry;
 	struct autofs_sb_info *sbi = autofs_sbi(dentry->d_sb);
 	struct autofs_info *ino = autofs_dentry_ino(dentry);
+	unsigned long expire_seq;
 	int status;
 	int state;
 
@@ -513,12 +512,14 @@ int autofs_expire_wait(const struct path *path, int rcu_walk)
 		goto retry;
 	}
 	if (state & AUTOFS_INF_EXPIRING) {
+		expire_seq = ino->expire_seq;
 		spin_unlock(&sbi->fs_lock);
 
 		pr_debug("waiting for expire %p name=%pd\n", dentry, dentry);
 
 		status = autofs_wait(sbi, path, NFY_NONE);
-		wait_for_completion(&ino->expire_complete);
+		wait_event(ino->expire_wait,
+			   READ_ONCE(ino->expire_seq) != expire_seq);
 
 		pr_debug("expire done status=%d\n", status);
 
@@ -564,7 +565,8 @@ int autofs_expire_run(struct super_block *sb,
 	/* avoid rapid-fire expire attempts if expiry fails */
 	ino->last_used = jiffies;
 	ino->flags &= ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
-	complete_all(&ino->expire_complete);
+	ino->expire_seq++;
+	wake_up_all(&ino->expire_wait);
 	spin_unlock(&sbi->fs_lock);
 
 	dput(dentry);
@@ -596,7 +598,8 @@ int autofs_do_expire_multi(struct super_block *sb, struct vfsmount *mnt,
 		/* avoid rapid-fire expire attempts if expiry fails */
 		ino->last_used = jiffies;
 		ino->flags &= ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
-		complete_all(&ino->expire_complete);
+		ino->expire_seq++;
+		wake_up_all(&ino->expire_wait);
 		spin_unlock(&sbi->fs_lock);
 		dput(dentry);
 	}
diff --git a/fs/autofs/inode.c b/fs/autofs/inode.c
index 54e5c3a9cba2a..fd48ea06800b6 100644
--- a/fs/autofs/inode.c
+++ b/fs/autofs/inode.c
@@ -17,6 +17,7 @@ struct autofs_info *autofs_new_ino(struct autofs_sb_info *sbi)
 	if (ino) {
 		INIT_LIST_HEAD(&ino->active);
 		INIT_LIST_HEAD(&ino->expiring);
+		init_waitqueue_head(&ino->expire_wait);
 		ino->last_used = jiffies;
 		ino->sbi = sbi;
 		ino->exp_timeout = -1;
-- 
2.53.0



