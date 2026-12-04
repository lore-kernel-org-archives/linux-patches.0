Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389485;
	b=dFAiWlx6XJdY7hbA6Ra68IKcJmALOP9OvBpZpXxG6M3TdgjyX3F1neHHc9fmJ9DFrl6q
	 quq6wWgpjFN8nNJet7y2DGaU2wA7dV/LZGgWE/GHOG75R9K7kKZOwjXV0FqVkYHifwzgq
	 GHv6z5RfYCjeXfVH1UlFMVxrAeZO0SbIyhAtZtGKhVWDzqoFIwGMv9b4v0gfEAPqGJ7Uh
	 jSntIyuQv2fhO5ShVqkMErPBlyaGLsrqKdgks7b8EB0uCJvFt7lqwqPAyq1ArC4+Xsijp
	 Vf5sqhliCEYwfUoqeRxJAhijZFiST6Vyv2JeDLCQDdZHJ8JMlKvKmvAtKpugjOvgY3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GAQUT0lVKcSFOoTWbUPGksX0O7qP1Aong0G3R27QtWY=;
	b=g7oA9r9SyfckoJ5K8kjvR6+57C3UC1NeizOo9kJPDGwapPRNZvSNHD7OZdoZaQyG5iYO
	 YMhSOcC3q09l/8SctHvTXya226YKgpQSF6iaP0V6T7X8/+BynHI32NqCZvdfx5tR6r/da
	 4OyWH0s5jrqnOyPQ/+0zkZnp9VhtV79wW3FDrl7mqq0/S+iVS5y6KHpf34+Gx57aol7N0
	 X+4KQ7O95waIY68pDICUH4B7KeIi5poPTH1wX98VyGbLnCTP0g7cOvO/OD+Beq/ujLjAX
	 rA0MtupMWn4ljZuYMg7fQva1/u9zYjnRWcg0DaSaXyi7Lsm/O9ql5tUti0HcU+Qm/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JM+NYEFk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B7C606A332;
	Fri,  4 Dec 2026 13:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JM+NYEFk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822BF1F000C2;
	Fri,  4 Dec 2026 13:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389484;
	bh=GAQUT0lVKcSFOoTWbUPGksX0O7qP1Aong0G3R27QtWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JM+NYEFkp9AKMirHQ8hKtRNU4j8gzbHEgwaI9Mr2gJBwIxHEgsbf/gtAI3wEM2GsC
	 B1ptfTWPUm8sAI+sC9x6I7mfQQ7KRcUhzlUsiFqyqj8EtSACL2/biFEokVWSckNtSL
	 bCuebxIjR2ncF+X4JRPpsRt6eSUBcDNMbrBFKJs8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 1008/1059] nvmet-fc: reject duplicate queue IDs on Create Connection
Date: Fri,  4 Dec 2026 19:08:59 +0900
Message-ID: <20261204100710.094616740@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 153eac284ebf68be74993643e9b2fe2f9b2b1d88 upstream.

nvmet_fc_alloc_target_queue() stores the new queue with

	WARN_ON(assoc->queues[qid]);
	assoc->queues[qid] = queue;

The queue ID comes straight from the Create Connection LS and is only
checked against NVMET_NR_QUEUES.  A remote initiator can send a second
Create Connection for a queue ID that already exists, or send queue ID 0
which was already created as the admin queue by Create Association.  The
WARN fires and the old pointer is overwritten: the old queue's base
reference is never put, so its workqueue, nvmet_sq and nvmet_cq are
never released.  For the admin queue this also leaves the controller
reference unreachable from nvmet_fc_delete_target_assoc(), so the
controller and its subsystem reference leak permanently.

Publish the queue with cmpxchg() and destroy the newly created queue if
the slot is already taken, returning the normal queue allocation error
to the initiator.  This keeps the existing error path and makes both
duplicate and admin queue IDs fail cleanly.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fc.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -822,8 +822,17 @@ nvmet_fc_alloc_target_queue(struct nvmet
 	if (ret)
 		goto out_fail_iodlist;
 
-	WARN_ON(assoc->queues[qid]);
-	assoc->queues[qid] = queue;
+	/*
+	 * Publish the queue only if the slot is still free.  A Create
+	 * Connection may arrive twice for the same queue ID, or with the
+	 * admin queue ID that was created by Create Association; replacing
+	 * the old pointer would leak that queue and its controller
+	 * reference forever.
+	 */
+	if (cmpxchg(&assoc->queues[qid], NULL, queue)) {
+		nvmet_sq_destroy(&queue->nvme_sq);
+		goto out_fail_iodlist;
+	}
 
 	return queue;
 


