Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910204;
	b=cRpJggPynjvQEDwuI1Lkp145AfXsPb6DjqbnaXJlEvMM/MAVGBFi0ZgBg2KlmbXwyXCH
	 LnT13iPjsg4QGWTyOTOtGxBgkybMnjpUJzbwHEm9uLt/0ePDA3l2FKytJWcSQNcJeAkne
	 jkD9XeQMdZ8dmquZEDuBWRPmY7WwwXbholreiE1ny1jAnJ89KuYMQYZK8zbA6vZxpBq8R
	 InsvbFMR7iNdXefkrsDRfSx9vdLAn5vqxPE1axtZQ0hA2NSzzISxp39h1KQGIRkWYewkM
	 nEz3+H+5bmLg6f/0LStzgyQF2f6jpjvBEOS+M3LofsOL/l8BjncNIb0fhxOmAQPwciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZ3N2kmi4hQNxSya7KgPwZYBVR49kB33aD4zJ/lmxiY=;
	b=rbfeC7E3kdY4QdWazm4SSg3y7C4uSieMTQKtWV+TdkIwdTHsJEwnzjvMrzkVRwCL2KgX
	 cDFCsTaR3Ev9oYYnvFNZ3rnxSUfYqXscR0vTW1l08snqctXDGVOI2NUI52BDuhzY0A71/
	 3A87jwBZqSxjUVdXu5r35uBys26isuxBWhcdVaUqBS5jp/g7nEvWgmrHvu1J9j8k7S264
	 cw7AdITuBpq8Yh1qOx5KzVdp+IZclGAOMG1eccwkqq8QN80TXCN8UfWwutCp+oqCoF7pV
	 +Jv8fNLRczZnUKc+h/0+kSEXS89yaTO8lk9j53NKCf0IphMEnvsK88Hio3dDfT1GnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EY4BDtii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A90606A32D;
	Thu, 10 Dec 2026 13:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EY4BDtii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462301F00A06;
	Thu, 10 Dec 2026 13:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910203;
	bh=uZ3N2kmi4hQNxSya7KgPwZYBVR49kB33aD4zJ/lmxiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EY4BDtiiLQyjGR2YXESwwSwrCMOnvM/QX9ruotlJPp/w6YSUaNKD1vzYoHQ3gu3c1
	 1F4P0f5gL7Fn9fjqkdEueRYxo68BBapowUE5kw5C8JytVJQe3evXx1XhwXQX28BlcE
	 75t09z2WDbpvTMYlcA1quRqVSBiGaS/Bo6dVUu20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 029/509] io_uring/timeout: hold timeout_lock for the link splice
Date: Thu, 10 Dec 2026 14:32:56 +0100
Message-ID: <20261210134024.045489993@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

Commit 40162f8314a98948e0791b580024bbc899d2ee81 upstream.

The exit of a single thread that races with the close of its
IORING_SETUP_DEFER_TASKRUN ring can cause a use-after-free of a linked
timeout that has fired.

io-wq calls its match function under raw spinlocks, so there
io_match_task_safe() walks the link chain without ->uring_lock. It holds
->timeout_lock, which is enough only if a linked timeout leaves the
chain under that lock. But io_req_task_link_timeout() does the splice
under ->uring_lock alone. Once the ring is closed, the closing task runs
that task_work, and with a drain active the flush frees the request:

    io_match_task_safe()          io_cancel_local_task_work()
    ====================          ===========================
    lock ->timeout_lock
    io_match_linked()
      req = head->link
                                  lock ->uring_lock
                                  io_req_task_link_timeout()
                                    prev->link = req->link
                                    io_req_task_complete()
                                  io_submit_flush_completions()
                                    io_free_batch_list()
                                    io_queue_deferred()
                                      __io_req_caches_free()
      req = req->link

The fix used here is to hold ->timeout_lock as well for the splice,
which stays in task_work and under ->uring_lock.

Fixes: 49ae66eb8c27 ("io_uring: defer linked-timeout chain splice out of hrtimer context")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/timeout.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -392,11 +392,14 @@ static void io_req_task_link_timeout(str
 	if (prev) {
 		/*
 		 * splice the linked timeout out of prev's chain if the regular
-		 * completion path didn't already do it.
+		 * completion path didn't already do it. io-wq cancellation
+		 * walks the chain with only ->timeout_lock held.
 		 */
+		raw_spin_lock_irq(&req->ctx->timeout_lock);
 		if (prev->link == req)
 			prev->link = req->link;
 		req->link = NULL;
+		raw_spin_unlock_irq(&req->ctx->timeout_lock);
 
 		if (!tw.cancel) {
 			struct io_cancel_data cd = {


