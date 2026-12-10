Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910533;
	b=UH4p+51hlHnYSh6xkO6AV1nxFtvtlEUug3t1LnP7g9+bh7Nq5j6yMvutEPFFggWwQpHd
	 5980S1+i6KIg4GG82wSdA3cs4c5Zzycj3+T8nT49icsnYDtFkPtKAyb+OvrOV98bV1+Qr
	 xDWHGgu/eOnf4RypRucMhJcmMnjVHPaF+wgkatHq+1Ch3/G3mZ3jlEYG36FzKzkq0PjaW
	 6RGyGq9bdSjUxRqA2E9C8/7Y+L1458Pec+TDoYDhsZcUGPi9N6Eazvhyo3qo4wgd/G05O
	 uXpEQ5px9gA4a0yWBwUv7ujIywW/XQ/JKmLvN24e1FKsMRct0swLkXwQ9QcCYuoyzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CA8YJcHtpM7FLSKL4/nICPgyaa5QXnQ+NVK0RoKy0ks=;
	b=QG/54c2811B3TUU3ySEKuN5vDEiYzF3Y8NqV8yR8ZrEVzmzk9KP0YgrNsh/NjnzImIDK
	 1vpMST++/G4dPpPGeOkubQdcNB5kGPTWHPPHu8QG1uKYxyI3PclSedOSqCJ02X7r0Vczg
	 sIoVv5OIsFfn0FgP9d49k8KPlYn7ItbAU3cAVzpZFU9ZwigVVboSTokmW4DKBVP5asSQO
	 a+rvu2CzOV/GsawEIrMWc07sLxSghiq99z/xE9/X6NyCv5xXGIhnM+3JdIMZ6iQbkBMHQ
	 CgCxYCHRpbFGtmdmGAI1+xre1UU9xDVZPVZURgECBF7QuVHB0HiQEH4YDgKI8WQ1tBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RdGXf93t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2F6606A681;
	Thu, 10 Dec 2026 13:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RdGXf93t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492391F00A10;
	Thu, 10 Dec 2026 13:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910532;
	bh=CA8YJcHtpM7FLSKL4/nICPgyaa5QXnQ+NVK0RoKy0ks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RdGXf93tl+CfGfja7uLk/s/T4q2YY1h1t8vOOwRMsWaw3zcToPSYYMBC8lbg54nAB
	 Xy7AlKrnnDMrecxJOSg6BmzcKt+7wBPJkPWOyptbx2cQbYYy9oQs5Od566Aa/+1jqY
	 cUp9Rurloxx9+XMUHNO0GNs4GLzmZvIkfdf+oL/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>
Subject: [PATCH 7.3 145/509] futex: Dont check lock_ptr of an unqueued requeue-PI waiter
Date: Thu, 10 Dec 2026 14:34:52 +0100
Message-ID: <20261210134027.211726267@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


