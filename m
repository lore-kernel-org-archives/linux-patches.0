Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910324;
	b=ArhFunhU5QUgXZ+FlkN6gFXTgGcn+1eD4lmM3gVxCySuEpUTiO+Q6RszyFdREKYSlkwU
	 XrWv3hmI1EBNtyx3DlCs3OqHcHoJsFtURXtGQ8wFtplAWIUat4mGud5X2cD0A1jidYJTA
	 QrjYlcbAZ0A62qKgaXUEumgQC/HCqswiGuro3D5WNlhV1tbD/U1k8SwIqS1BFfGrDISlB
	 JycOsHJFgS58dqYQOGLSbaiuAxPFUKRH9Wh3UllLP23d/NmY2xtbtHuiPBLOLmbnuP6le
	 6YFwPd0zXXlda3KiHS1TD3smQZ8SxzZult5qsfZzAruNKqQ8l3u9aDIn8HxZ5x2yNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SFWtHVGKU4G75Sw/5klUorAamYqbEplDD/Ac6jyk6Ak=;
	b=TYdVw6Q6bWGTBKGdt06yF1TSzToH8gEiEh8R2BpfA4Je2p8Trjx6K6Ada8HuF8JOO6t4
	 8kDcTMWE0X1xJ4d1wnnrYNvLJfWKFjOp41hS3KxvQL7C/Byco0vaLQTFkhf3lBv/6gNOT
	 6wtBTg508etDLsc3aPyYmGJTyV5n87mTuJLNkBBfpb8S1aXAIMgVZglRlZz9yzusNc4GW
	 Z8XuGtU70myYcG0p038SBdLUSETn233KthHfFCbcEzFPDmz9ia15AbMW9IO2ovhwfBWg2
	 G8z7yt5L+nLA1G4ldMP6jL7Y1CGuqWWcsS+Zn4O7XiR1Ip3qkph1mKocivhbgVyB5JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WqisaXg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0703606A329;
	Thu, 10 Dec 2026 13:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WqisaXg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 176FC1F0092B;
	Thu, 10 Dec 2026 13:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910324;
	bh=SFWtHVGKU4G75Sw/5klUorAamYqbEplDD/Ac6jyk6Ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WqisaXg58faNM4Tti/MEIR8cej6vKWxFOe3ej1STv9dcfEyV+IDFNeToaDnhLWuv8
	 651ut1O36bjgZRLBBP5DWnDb6JyDgcGMTejHAAh8MRKPyUJoChC7CT7qu/oaDWZImq
	 Y7VCxiuay/+lx8rfkJK+qiJ4570q3SaJ834QGnvs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Parri <parri.andrea@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 035/509] io_uring: close poll activation race when enabling rings
Date: Thu, 10 Dec 2026 14:33:02 +0100
Message-ID: <20261210134024.205759437@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/io_uring.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2370,13 +2370,14 @@ static __poll_t io_uring_poll(struct fil
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!(data_race(ctx->int_flags) & IO_RING_F_POLL_ACTIVATED)))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!(data_race(ctx->int_flags) & IO_RING_F_POLL_ACTIVATED)))
+		io_activate_pollwq(ctx);
 
 	rcu_read_lock();
 


