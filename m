Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445660;
	b=dR8dIvUzPC2oPSvIqQlJP8PHQbY9FDIE1lTQeMqpMQ2suRfd32JB/6CXTfBJEyB92WRn
	 p2K+MyZAs5O+NE+a5cR28XmHOjd2a7gtEnrjPZo6FxPkeH+FzB76c5jWE1kQsBlD31vj5
	 nVhyZr/0cHbek5bt22STwomCpsCFQr17wqNeEO2v/uYNk6RCy/C3itOsiXx8elJq0MjXN
	 KgQQg5jBb3aZmJtqTApHbkNdYYlBk++4yiHSagWWZoCjpOEeMYQHQ6hXlOQeSW2kpLq26
	 MVYHe8xVf+YTmwe+vhCz4ymGwu+YBwrWtOELOSHJ2EnH8Ni4R9IHu/sxZXBcZCui8sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnACPH3+185fPLw0u4OA6mJHoSYEzHf0M4pVeC+XJnY=;
	b=zl8bsVxcYomfDojQs/NeLYzO2fG9LTNVGAvlBC6Ml/PxrD8RBSwQGNmTVtAvYxpCZ3yI
	 HwF0CpaOCM3BMOi3DdLxuS9IO3r9EJIvJrzfVpMEh/4rm8X4A1eb9VN8vER3jOq8hLf9n
	 X3C6uyggn+QhT1Kcej7I1U8A9jOlGVqv/a872DeRqlG7VSlKmZQARcAPqZgmophCvyH2N
	 xp79wOzdv2inhcL8ZxDIV+1UDLd9oR4UuclAa6wQ6qA5CBZUxIW672FEuo+27X6Rsmfou
	 tvtkGOMLYAq27CGdufTfWYMJfu/Ituc11SieF5rxDayFO7DTC9DLer6Spb/WSPhU59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uAl5MEtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCEF606A31D;
	Wed, 16 Dec 2026 18:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uAl5MEtN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933381F00936;
	Wed, 16 Dec 2026 18:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445660;
	bh=GnACPH3+185fPLw0u4OA6mJHoSYEzHf0M4pVeC+XJnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uAl5MEtNu51VudON+LeXzBvh+5O8D64M4AWxjWdh41T44eaCoPWRBCci81MJ0GlRk
	 Tyj1JLqoonBWA7zyHs18fYzQfZU8zdexX4YZ98PgVXwU8v1T2thzXP43+3meLn6k+j
	 VxUwxydqVHFi9D5HDoBOqcYIwLBN+eTvRAz7iyaA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiaolei Wang <wangxiaolei01@kaihong.com>,
	Linus Walleij <linusw@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 500/540] mmc: core: use GFP_NOIO for SD cache flush buffers
Date: Wed, 16 Dec 2026 15:52:37 +0100
Message-ID: <20261216145300.025630831@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Xiaolei Wang <wangxiaolei01@kaihong.com>

commit c6e5942759482e446b67f3ee4fd20e9e271d0d31 upstream.

sd_flush_cache() is called from mmc_blk_mq_issue_rq()'s REQ_OP_FLUSH
branch, which runs in the block layer dispatch path with the queue usage
counter held.  Both it and sd_write_ext_reg(), which it calls, allocate
a 512-byte buffer with GFP_KERNEL.  Under memory pressure that
allocation enters filesystem reclaim, and reclaim may submit I/O back to
the same request queue, closing a cycle against queue freeze:

      CPU0                              CPU1
      ----                              ----
  lock(&q->q_usage_counter(io));
                              lock(fs_reclaim);
                              lock(&q->q_usage_counter(io));
  lock(&q->elevator_lock);

lockdep reports it on an arm64 Raspberry Pi 5 that boots from an SD
card, with the flush dispatched by blk_mq_requeue_work and the elevator
switch in another thread:

  -> #2 (fs_reclaim):
       fs_reclaim_acquire <- __kmalloc_cache_noprof <- sd_flush_cache
       <- mmc_blk_mq_issue_rq <- mmc_mq_queue_rq
       <- blk_mq_dispatch_rq_list

blk_alloc_queue() declares this ordering explicitly and teaches lockdep
about it:

  /* Teach lockdep about lock ordering (reclaim WRT queue freeze lock). */
  fs_reclaim_acquire(GFP_KERNEL);
  rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
  rwsem_release(&q->io_lockdep_map, _RET_IP_);
  fs_reclaim_release(GFP_KERNEL);

Taking q_usage_counter(io) and then entering reclaim is the reverse of
that contract.  GFP_NOIO drops __GFP_FS and __GFP_IO, so neither the
lockdep dependency nor the writeback that could resubmit to this queue
can happen any more.

sd_write_ext_reg() is also called from sd_enable_cache() (probe) and
sd_poweroff_notify() (suspend).  NOIO costs nothing on those paths: the
allocation is order-0 and 512 bytes, and reclaim without writeback is
still available.  Keeping a single gfp flavour in the helper makes its
semantics independent of the caller.

Fixes: 130206a615a9 ("mmc: core: Add support for cache ctrl for SD cards")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/sd.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/mmc/core/sd.c
+++ b/drivers/mmc/core/sd.c
@@ -1042,7 +1042,7 @@ static int sd_write_ext_reg(struct mmc_c
 	struct scatterlist sg;
 	u8 *reg_buf;
 
-	reg_buf = kzalloc(512, GFP_KERNEL);
+	reg_buf = kzalloc(512, GFP_NOIO);
 	if (!reg_buf)
 		return -ENOMEM;
 
@@ -1336,7 +1336,7 @@ static int sd_flush_cache(struct mmc_hos
 	if (!sd_cache_enabled(host))
 		return 0;
 
-	reg_buf = kzalloc(512, GFP_KERNEL);
+	reg_buf = kzalloc(512, GFP_NOIO);
 	if (!reg_buf)
 		return -ENOMEM;
 


