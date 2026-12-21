Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869588;
	b=0oZUrnGtSnDF4GIQ/JTMHsby7LZI6RUhIMLKt2KlVe7qALx/PBzaHVS33iFmn3Wnif4G
	 yNfo8Afk44qu4HVI5BVBauc/OqKTahA9NbcBVgTlXktX3MCnxXV8eGvMuDWbpAJ8nK3il
	 9rJjsKj/kN03FwmnyzHNnoV7ia85b4ghaFOpPhwkBhJ9jav7mL5tNoBTij/k23vysNOUy
	 n3xIEGL4WrS/o3gXdq+5OmjTweA1Jv0WgQpegiB4FeA+qVh19n92RdNaplmhyCo6pU5P5
	 1pJW9f0pvMNtWb4WgClKBRkC3GllaNBijgCHw9ua39RFTRCoDcYGqQQUV6cvdsW2hzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MbNUyfrBMMHwzrhiPDdj/FO60Qo6mOQdUa7woiAW4eI=;
	b=BsGDvlYEuQGYKMv3AmfnY++4m5rE6glviFxGivCWyyc8BEJXEBQDXJtTWBJQ+dmH8A+q
	 nhnKwtzj/tmid7y+2VuFYdl4SXluW1p/X10J2WtmsDNGT/3hY5t3mV1UyrYzwHo2ibmlI
	 pZ2TWG7qtjEovZwOklYqPP2V75qPkXputeMblJHTfS51N1fg3jmg6XHFjyqdNFr/W/dwE
	 oZ4m0nNOmUyQxzNUpzOgAdiHqWFWbXbZmZ2eIPk8ZXBYIbz84ZX610FiMSDLjiaUfgwFz
	 eLK6wsQBGik+rcvvcL3Yxqwr2AH62yxXnBC38h9wlutKB5S3ODQyfKFQhmhvLK/ljgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pp5XIA0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55680606A334;
	Mon, 21 Dec 2026 16:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pp5XIA0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B827E1F000D9;
	Mon, 21 Dec 2026 16:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869588;
	bh=MbNUyfrBMMHwzrhiPDdj/FO60Qo6mOQdUa7woiAW4eI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pp5XIA0rquzmy5HgJGTIGcSBfF3pY69PVguQeeNSW/8IEAdpAQbDwZnO5qqeObDLm
	 Iqu4K9Rh+TZqnzIGEQRA3+OktmEz0GVs/2Ncl9/Nt4/OkSmqYAQj4b+UCnaMlUtl3i
	 fWyNVxL/DqsEjXtiPNbF+VTuK/ArRy5H45wVzdyo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Austin Schuh <austin.linux@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 096/336] io_uring/futex: return a waits data to the cache when it fails to arm
Date: Mon, 21 Dec 2026 16:50:37 +0100
Message-ID: <20261221155105.565977816@linuxfoundation.org>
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

From: Austin Schuh <austin.linux@gmail.com>

Commit 02caa5922184e99da04b37fd3336066625ea8e2e upstream.

io_futex_wait() takes its io_futex_data from ctx->futex_cache, and a
completed wait gives it back in io_futex_complete().  A wait that fails
to arm kfree()s it instead.

The usual failure is -EAGAIN from futex_wait_setup(): the futex word no
longer holds the expected value.  That is routine for a waiter that
re-arms with the value it last read, since the word changes whenever
there is something to wake for.  Each such failure takes an object out
of the cache for good, so the cache drains and from then on waits
allocate.

The cache exists so that arming a wait doesn't have to go to the slab
allocator, and that matters most to the waiters that re-arm the most:
event loops, often real-time ones.  A kmalloc() or kfree() that misses
the per-CPU slab takes the node's list_lock, shared with every other
user of that kmalloc size on the system, and may go on to the page
allocator.

On PREEMPT_RT list_lock is a sleeping lock.  A real-time task that
finds it held waits for the holder, which may be any task on any CPU,
to get to run and release it.  Priority inheritance boosts the holder
only up to the waiter's priority, so the waiter still sits behind
whatever outranks that on the holder's CPU, such as threaded interrupt
handlers.  Re-arming a futex wait should not depend on any of that.

Put the data back in the cache on that path too, while the submit lock
still protects it.

In an event loop re-arming one IORING_OP_FUTEX_WAIT per message under
load, 0.39 arms per message failed with -EAGAIN, and io_futex_wait() did
0.39 kmalloc()s and kfree()s per message.  With this change, 100,000
waits that all fail with -EAGAIN do one kmalloc() in total.

Fixes: 194bb58c6090 ("io_uring: add support for futex wake and wait")
Assisted-by: LLM
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
Link: https://patch.msgid.link/20261019231243.802569-1-austin.linux@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/futex.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 5986ce2a121e0..25fa32ab10f1a 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -349,12 +349,16 @@ int io_futex_wait(struct io_kiocb *req, unsigned int issue_flags)
 	}
 
 done_unlock:
+	if (ifd) {
+		/* As in io_futex_complete(), or failed arms would drain it. */
+		io_cache_free(&ctx->futex_cache, ifd);
+		io_req_async_data_clear(req, 0);
+	}
 	io_ring_submit_unlock(ctx, issue_flags);
 done:
 	if (ret < 0)
 		req_set_fail(req);
 	io_req_set_res(req, ret, 0);
-	io_req_async_data_free(req);
 	return IOU_COMPLETE;
 }
 
-- 
2.53.0



