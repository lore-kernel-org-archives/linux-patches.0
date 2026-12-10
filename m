Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911931;
	b=EgSwf9oDWIH3zzNmQmXwxYcV6vEK+7LsThKy9vz0fB7ihKb02PKFsqzDQXAJPlpCglCp
	 iSi7PxidecSlDNOq4KLNc9b638pQZPNVRdGYy4JPkWlgq/pn5lGR3RQ8O3lMH9pTKXG0H
	 GVV5JhA4Kf46A+pXm9kr5b94kYnUczRWqKJQyI2TrYFahr53pkrjWKOpKvTgzEMpQqZm/
	 LFthR9zM2XYFWdWkCsjZTm5aIfXPmy7zY6JilP3EkIWX+AtiH2SswAVG3SQToqFZyGO/f
	 QQYoRtqG6fDhQBOfacc9/QfqkEbqNF6AWVxxr93MMViK3yYZLwbMd2sbjI2aPCNTZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUx0hI2TtElx2SfdMrc30+a4ECQ2yUlKc6qELNzeI/s=;
	b=0gTZsWmzJJPijMqIo7gRvZe4lHbCqsdx9AaSKkRQ+lRE7skOJKxQHiisWFqPLDf/MXJT
	 SofHWjkt/0zMFkxfd1x51kuIC9u+keTIJGYxsGJ+3A/9j0PZW1SbzamRk2C6neTpe+m8I
	 dm3zdGF750q6rh2IqyQM0vqqLNCcE0QnixeSOmSzHTNvaTxsB4ohq6TK1i0mQuil1Mtat
	 1zo9Y8a7u7SCFnhr08MTcYZHE+VAnQ4uPY7L+rzb32tHuLvclwn37/QSzxwcoL0fbbNxC
	 uMnqEhl+UGVEe3JwQnm5HJemb245+IGFUhKaOac6mtXCsfsuy7+9TgV+BQR5HxU9csg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bK6PDBFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA4E606A31D;
	Thu, 10 Dec 2026 14:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bK6PDBFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BE01F0092B;
	Thu, 10 Dec 2026 14:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911930;
	bh=NUx0hI2TtElx2SfdMrc30+a4ECQ2yUlKc6qELNzeI/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bK6PDBFlI6pQIGWizj4lETG61vq4BedQXvtWMCZ9Nhumt5zOlxg3Pz6FUXrHbf4AS
	 8XpaZX2H1VJ2Ke+GfW/iFgeIfMavGepzW1rFQdsZPuzQNxij5G9aFiOttej6S8l5vz
	 O8znkV9yU2vBW8cl8NYSeNOP65G/0LS2nrWFqoEY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>
Subject: [PATCH 6.18 133/588] futex: Dont check lock_ptr of an unqueued requeue-PI waiter
Date: Thu, 10 Dec 2026 14:33:25 +0100
Message-ID: <20261210134035.496484309@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Jiwoo Kim <arpe1618@gmail.com>

commit 8c85b034ff02a8fa6ec0111c68a049e992ca29ef upstream.

Since commit bc7304f3ae20 ("futex: Prevent lockup in requeue-PI during
signal/ timeout wakeup"), futex_proxy_trylock_atomic() unqueues a top
waiter in Q_REQUEUE_PI_IGNORE state from hb1 itself, and
handle_early_requeue_pi_wakeup() only unqueues the futex_q when it is still
queued.

A futex_q unqueued this way keeps q->lock_ptr pointing to the lock of
its hash bucket. futex_rehash_private() only moves futex_qs which are
on a hash bucket chain, so a resize of the private hash before the
waiter gets to handle_early_requeue_pi_wakeup() leaves q->lock_ptr
pointing into the old hash:

  Task A (waiter)                 Task B (requeue), Task C (resize)
  futex_wait_requeue_pi()
    times out, requeue_state
    = Q_REQUEUE_PI_IGNORE
                                  B: futex_proxy_trylock_atomic()
                                       unqueues A from hb1
                                  C: futex_rehash_private()
                                       does not move A
    locks its hash bucket in
    the new hash
    handle_early_requeue_pi_wakeup()
      WARN_ON_ONCE(&hb->lock != q->lock_ptr)

The warning triggers, although the futex_q is not queued anymore and
q->lock_ptr is not used. Besides PR_FUTEX_HASH_SET_SLOTS, the private
hash is also resized when threads are created, see
futex_hash_allocate_default().

This was observed as an unprivileged user in a QEMU guest, with threads
of one process doing FUTEX_WAIT_REQUEUE_PI with short timeouts,
FUTEX_CMP_REQUEUE_PI and PR_FUTEX_HASH_SET_SLOTS at the same time:

  WARNING: kernel/futex/requeue.c:734 at futex_wait_requeue_pi+0x67a/0x6f0

It did not trigger with the requeue or the resize left out.

Only check q->lock_ptr while the futex_q is queued.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. The problem was reproduced in a QEMU guest,
and the fix was tested there.

Fixes: bc7304f3ae20 ("futex: Prevent lockup in requeue-PI during signal/ timeout wakeup")
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261117152428.1477-1-arpe1618@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/futex/requeue.c |   11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

--- a/kernel/futex/requeue.c
+++ b/kernel/futex/requeue.c
@@ -730,14 +730,17 @@ int handle_early_requeue_pi_wakeup(struc
 	 * wakeup code can't change q.key from uaddr to uaddr2 if we hold hb.
 	 * It can't be requeued from uaddr2 to something else since we don't
 	 * support a PI aware source futex for requeue.
-	 */
-	WARN_ON_ONCE(&hb->lock != q->lock_ptr);
-
-	/*
+	 *
 	 * We were woken prior to requeue by a timeout or a signal.
 	 * Conditionally unqueue the futex_q and determine which it was.
+	 *
+	 * If futex_proxy_trylock_atomic() unqueued the futex_q already, a
+	 * resize of the private hash since then did not move it, so
+	 * q->lock_ptr can still point into the old hash, which may have
+	 * been freed.
 	 */
 	if (!plist_node_empty(&q->list)) {
+		WARN_ON_ONCE(&hb->lock != q->lock_ptr);
 		plist_del(&q->list, &hb->chain);
 		futex_hb_waiters_dec(hb);
 	}


