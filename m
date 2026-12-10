Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915570;
	b=m/1tUdfmGtUKd8ITCWJhKU0hFeBVJxBV5veKSMVdgZsdluvKsl5nQS8FLZYM/Se4zmT8
	 XBGDkZHoVaY8f1fzROC16/kZ/dIeVPzsUnOGFLqTAZmcnUJFY6xZYLgpEGN7WLenEQFO1
	 y7Ym2cupu0COgqJ6CJ9BeQv/4Rxt0Ir2p8jubQDjE5wmTNDLYKdn47/hR+74XZEu9Xh7/
	 FAMGDNGeIqDEbaNcu0rb/k9EkT3hHK1um6TqvTQNGBZQO+hHcy9mcZ8/fUEUkkVNnewEP
	 zm4aho349sncZ45Wipd8duEdyXWLkHhLxX4jm6Of/JjbeSxb+VdRFsHMEabuNsPJebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1DFTVy3Mceq1ufFiKcz9YZoH31KMyTwQ8u9NEPHsQY4=;
	b=EY+TXcCGSeMPuiiu+B/OxlC2kkpAHMUuNfCSfAlgG2oIw1Cact8xDxweNT9yh1jeigDB
	 63vdx6XS50oc0QAcXy0j+Jv6cN0x0sFN1i4KTM/wQjjjLWWoHBWf+xsdRo5tYh7FCoq3f
	 EQK7RSeI8JpGdQii3kSjBe3Eib+TqiYPKuFJf8Xd7BLYxi4F4SJmqfJzRLhM7+ljJ+eV/
	 A7PvEws5rRoYHeDm4CCOjs2PTaSezouThs9mMf9B/nYZBIN7zNG1+SdOwBBR0P3R7Z23c
	 jciZ8Fj/VMXjyj4YjnHP5+iPHsNnzGUPq7JkqISM+y6UBL1aw4NZxbP3cYtv8qTgDOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjkTTPsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3329606A31D;
	Thu, 10 Dec 2026 15:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjkTTPsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555031F00936;
	Thu, 10 Dec 2026 15:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915569;
	bh=1DFTVy3Mceq1ufFiKcz9YZoH31KMyTwQ8u9NEPHsQY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WjkTTPsMgD8qoM3Tw1WJVK+vF7Q/ylFLuKqCzOjdm5XJNITGlWoQED2ssuHqfZ+di
	 Lck8TA/l/HGaQsY1ZkSDgmKwUDvYy/0UDj9Jfv+xI/ruq5sQgj89cUMhvXGe9ghQP+
	 +OL9tG/8cLk2b/XKJJ1yjJkCurZLVnC42HJ4VeNc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Parri <parri.andrea@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 080/502] io_uring: close poll activation race when enabling rings
Date: Thu, 10 Dec 2026 14:33:48 +0100
Message-ID: <20261210134025.306987943@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit e20a070b2a2ba35411251850c8969c1ac1838433 upstream.

An epoll waiter can hang with completions pending when polling a
disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:

        CPU0                            CPU1
        ----                            ----
        io_activate_pollwq()
          submitter_task == NULL
                                        submitter_task = current
                                        wq_has_sleeper() == false
        poll_wait()

Neither side retries the activation.  The activation flag remains
clear, so completion and deferred task work paths skip poll_wq wakeups.

Cure this by registering the poll waiter before trying to activate
poll_wq.  The full barrier in poll_wait() pairs with the barrier in
wq_has_sleeper(), which ensures that either the poller observes
submitter_task or the ring enable path observes the waiter.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that races
EPOLL_CTL_ADD on a disabled ring against IORING_REGISTER_ENABLE_RINGS.
v7.4-rc5 missed the wakeup in each of three runs, at iterations 177,
505 and 26826.  With this patch, three runs of 100000 iterations passed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: bca39f390585 ("io_uring: add lazy poll_wq activation")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204174710.131485-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has ctx->poll_activated rather than IO_RING_F_POLL_ACTIVATED
in ctx->int_flags]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 11f7679eba601..0f5b7ce5f6183 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3200,13 +3200,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!ctx->poll_activated))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!ctx->poll_activated))
+		io_activate_pollwq(ctx);
 
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
-- 
2.53.0



