Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914212;
	b=CXJkvDnjH8xxatZtroOuKPj3RLM8SQtK1P/TpNep+ErnE3NdBFCjMymuJI6jM61INRf1
	 7A3jOaXEr0gu3UxkIfeMe6xaRSEA0Y/p6NWBjdNMDPlKDwCptSYVuzmiwpngjPEQrcINZ
	 UQuD68HDUNTSAHBZhsnfEeqmvdSEQLxWGCu/E+L8hlORsYSVxFtnBceAs7pD7NEF2CsTV
	 dJkKaQD+Bg9foG62IgyIP4vAlhAnbmnI0WxGoVL1D3xcRUPhvOiFxi15jAT1eoGQUPwos
	 DsqEQFYDfLuY5aBK6AePegi111mfjIGfXIXpmPIdamqOIT2fBntVElV9F4mCopdseBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UAayn9L1fWb9XGh2M3DmnIvinLyx7QU4Z6ydMvG1rqY=;
	b=xjpSwfA1uXe3RfmIqB3WormXp4Y2nc3uoJ43p26v4nRjpSbg56see0HKx0s6PHNuHuEx
	 FenID88t+JO5V2FZpjx67nMfkwvMwEkMOTjdZoxOx2HYaW1LbXtML6plAgnkmpRFS4XhI
	 mh6sPhUw4vqCGBGCSUFRKYbbd5/stJ0ach9bgSxQ3H46hppG2qeqbeH9VVcMDKj0VYbZS
	 kiakN25+84fdNj1ByImuTE3/a8VAdn71Kk2xcJE2IWragGcQK5NiugRVrlkYbw9jmacER
	 WuZADMLhCpLnLCfh0S4fbQmdKr4mWPrulL6M7bu+Ivd715Oa2X/WpnD9RvmyxzQaQog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wWr2Ge8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6E1606A31A;
	Thu, 10 Dec 2026 14:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wWr2Ge8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26C11F0092B;
	Thu, 10 Dec 2026 14:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914212;
	bh=UAayn9L1fWb9XGh2M3DmnIvinLyx7QU4Z6ydMvG1rqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wWr2Ge8CPo1Eyj1OqGRJmQrenxDvpNqHhEcbHBfetCfAJhvNN8Jq+5fd0MLzUsiit
	 ccbS1v+xDZfEC87Yx6T/eadErP9WuZpqRhy80S6uSK4qbWyuLSeRV/Cw83MqlEW3yh
	 jZl3wRNlnSfT1G4legHkc6ddvd5/M7srcrjXoQdo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>
Subject: [PATCH 6.12 180/592] futex: Dont check lock_ptr of an unqueued requeue-PI waiter
Date: Thu, 10 Dec 2026 14:34:11 +0100
Message-ID: <20261210134037.057765209@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -717,14 +717,17 @@ int handle_early_requeue_pi_wakeup(struc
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


