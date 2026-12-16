Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444122;
	b=mMngb3XxABqrnncVVg5r2zl5dUsYydpBKMLkV2/CYPPCC+j9dyF0ppot1cIPlRo9foND
	 PEvjWbPeBQlN3NaH4ULzxuxX9YaeuvK2ibI3r0SKjfYbzNGJ/BbDYXNO4Qtax5MZBYI7S
	 igjTtvcwMuQmE8UsL/xnAy2LYDbB6YCs3HWzRz+HZrPBECVYDNbzY+1Gvg+Llh8n/yO5S
	 f7CJfZKrDcdw5x6YtqWHzcM2Cvgnit22CD3cywSr4tTJeOGaFAOnkrfKIEVaic/zBwt4m
	 GOpRiWj+6COZb1FLvAlsAvFewawxjzJoKCfIT4GJyMCJFkinsyjsbT52g3GK5+a2nVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lisIjU9BTNCaJoCqmlZFUg3LfgKIDzkHRR+BQR0mqPU=;
	b=O+mnMq9rha+scftbfVtUy/n7P86YjTvXPYyX+mUzrnN6EvMquk7Pt8x552QoC7YSV7GL
	 RXGXNSXN6YdRE+BEN05UcbX9FzeS6lsVv+jYphw7mheBZvRv5BgS10qiOaHDbmpmd7BiH
	 LzJQ/C34CBJ1CGh8AQZ6cp7IraSE7TQC5Td7jiFfNAiimmq5NvCBqE9NUronoQoUP5ReO
	 teLbegsQe6utf9ZNGyWQVoRy0ErBR4340pGEdDN0ycPJYdtb8Db5DuWjxfXsaotcWnCJ1
	 oqWj+sW34QV3tyc5r2jztj2pvWvbgGYssHGHCn/PktyKMJ3hssQnBoPDGcDuh1RehGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nIbSQxoK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D825D606A31D;
	Wed, 16 Dec 2026 18:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nIbSQxoK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311481F00936;
	Wed, 16 Dec 2026 18:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444122;
	bh=lisIjU9BTNCaJoCqmlZFUg3LfgKIDzkHRR+BQR0mqPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nIbSQxoKj8TsVhlrjV1XWkXFvKAyie1QkehDw/zj/i8maIslmbutNXtu6ys3e+xqJ
	 ltge7FQN0dxrCxdztrZulZLdfvQu61N+f+C0zFlu5y4qynRc3VHZsHMq9n8pMwqCXP
	 QQAWdFcgSv9MMpL8zEE4eE6KVaTi1tO3t17JsXxw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.6 629/631] smb: client: use clear_and_wake_up_bit() for the inode flag bits
Date: Wed, 16 Dec 2026 15:53:25 +0100
Message-ID: <20261216145311.031036961@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit f5ed6b20ad03c3de05d90f998401041e5715372d upstream.

cifs_done_oplock_break() clears CIFS_INODE_PENDING_OPLOCK_BREAK with
clear_bit() and then calls wake_up_bit(). clear_bit() does not return a
value and is unordered, and wake_up_bit() checks for waiters with a
lockless waitqueue_active(). The comment on wake_up_bit() requires a full
barrier after the bit is cleared and before wake_up_bit() is called; the
comment on waitqueue_active() explains why: without it, the
waitqueue_active() load can be satisfied before the cleared bit is
visible. The waiter, wait_on_bit() in cifs_get_writer(), adds itself to
the wait queue, sets its task state (a full barrier) and then tests the
bit. The waker can therefore see an empty wait queue while the waiter
still sees the bit set, and the wakeup is lost. The writer then sleeps in
TASK_KILLABLE, with no timeout, until it gets a fatal signal or until
another oplock break completes on the inode.

cifs_get_writer() and cifs_put_writer() clear and wake
CIFS_INODE_PENDING_WRITERS in the same way, for the wait_on_bit() in
cifs_oplock_break(). Holding writers_lock does not help there, because
the waiter does not take it.

Use clear_and_wake_up_bit(), which is clear_bit_unlock(), then
smp_mb__after_atomic(), then wake_up_bit(). This also makes the clear a
release operation, which pairs with the acquire semantics of a
successful wait_on_bit().

A 2024 RFC series converted these three sites in "[PATCH 9/9] Use
clear_and_wake_up_bit() where appropriate." (link below), but that patch
was dropped from later versions of the series; this completes the change
from that RFC that was not merged.

The outcome is allowed by the Linux kernel memory model for a litmus test
derived from the code, and by the AArch64 and PPC models for a litmus
test of the same pattern. The fix was checked with herd7 on these litmus
tests with the barrier added (LKMM, AArch64, PPC models: forbidden).

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: c11f1df5003d ("cifs: Wait for writebacks to complete before attempting write.")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20240819053605.11706-10-neilb@suse.de/
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/misc.c |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -618,8 +618,8 @@ start:
 	if (test_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags)) {
 		cinode->writers--;
 		if (cinode->writers == 0) {
-			clear_bit(CIFS_INODE_PENDING_WRITERS, &cinode->flags);
-			wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_WRITERS);
+			clear_and_wake_up_bit(CIFS_INODE_PENDING_WRITERS,
+					      &cinode->flags);
 		}
 		spin_unlock(&cinode->writers_lock);
 		goto start;
@@ -633,8 +633,8 @@ void cifs_put_writer(struct cifsInodeInf
 	spin_lock(&cinode->writers_lock);
 	cinode->writers--;
 	if (cinode->writers == 0) {
-		clear_bit(CIFS_INODE_PENDING_WRITERS, &cinode->flags);
-		wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_WRITERS);
+		clear_and_wake_up_bit(CIFS_INODE_PENDING_WRITERS,
+				      &cinode->flags);
 	}
 	spin_unlock(&cinode->writers_lock);
 }
@@ -669,8 +669,7 @@ void cifs_queue_oplock_break(struct cifs
 
 void cifs_done_oplock_break(struct cifsInodeInfo *cinode)
 {
-	clear_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags);
-	wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_OPLOCK_BREAK);
+	clear_and_wake_up_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags);
 }
 
 bool


