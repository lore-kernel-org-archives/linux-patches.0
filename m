Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917119;
	b=Wkpr07dOCQdh/Zz0CnGAI26Nee94ghaNJx2urJCNfdNta7Xv8sjqJ/ylPn4dxEvhaHkn
	 szByN2FM/K3i24UZz4GuL9KMP3G4R3syyn3GpOZqlP5vulasmD83IYLgNeCIEoGmnWXgs
	 uxli2WiHX9nsOpFpKv0cKJKF45rcJsseNhMItTvMaJH7JALfJYmB2JueyAIkG2m32AqIz
	 upjB0X+sO/wX+9loAIb2TFH7UAMPs/JLltFwYDC/G/8YEklgRruD4AjIsQOVHW3H4aWO2
	 Noj9nKghriBLxw2qLjmb43zutPWeiggR+/Xz41rRSFrAkOlDbP3fxWg3EAU8Bu9jy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1ULSlZlepNV13O5M7h1Y9kJWLX7tDdY8yCWazV7oHzo=;
	b=2SFxhT9nr0bF1lTa1ofbvIMDGnzaeu5uK/li+ePJSNHOfErKow15PUdkr/JDLZXM2O/M
	 syouJp4lHFc2pSb9GqQM6E8nY9OV/38hH9YhQrC0XBU4CNWUP7wKZ1z+mWmLTjX9wjczD
	 92gBqfACQ5Yj4GphPk+XiJbm+cO3Zq8Z4b1U2+wo9FmbGAWXL+V2yYPWe5ccnlmOf1YTo
	 EJgs6jCwhhDG84KHL5XU8XrKT2HHsJZXpiOu0pYpKLIhv6qUKjYvOj1WjQehq/JHLqA14
	 WCZs36SuQMLs3S5PpU0cnXr341Lk+Sa/MYobB/0uB7kWv0MB9dEG+7z2X5tNFkIUkiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BkkwObdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44C6606A339;
	Thu, 10 Dec 2026 15:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BkkwObdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4531F00936;
	Thu, 10 Dec 2026 15:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917119;
	bh=1ULSlZlepNV13O5M7h1Y9kJWLX7tDdY8yCWazV7oHzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BkkwObdBBdSUJzHzlL6MdluqTmRHEIyjH4lc3tKvSaw+oH+nf1vklxEvKDrMgKuEW
	 3RSLS0C+few0kJwfljADwJgJ9SFq7+ah1XysH+lXqVe3566ndtIQFjg+LybpmQioIH
	 sqSbVJLNczaHVekBdsCZXQj3McP8hcD7L4I+rhro=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>
Subject: [PATCH 6.1 118/443] futex: Dont check lock_ptr of an unqueued requeue-PI waiter
Date: Thu, 10 Dec 2026 14:35:21 +0100
Message-ID: <20261210134023.163539485@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -713,14 +713,17 @@ int handle_early_requeue_pi_wakeup(struc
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


