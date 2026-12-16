Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442110;
	b=12K1XR3T9V3iHOnsfS+Ye311qi05318oz/YD0I/wslRxyurDU5scW1yPNwrcG50vYDRD
	 mtKEzKvtFIxqggJVKMPg3kd2Lmwfd5NH6idQGlnSiTIHQHrRJfDw7hC0uVCUNc7xvAa1J
	 ion4b+yfMftn8br++IHSGpbAg775RD4NbicJ+C2eDmNbHkoYiU6FAmabEUgCNeXn07zGS
	 cmVwe7BF7q4RCQjagg7VU7MaLqjJVYI8FOpPivLCC/tvqUR0g7Knh00UY3OnxLApR39ry
	 x+vAXQc3WzLim1gMm/rgt3Vqj0YXqNozbR1bQvL6+q6kW8aZucHPxw1cMQjXbKO/mbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=slDtaeBXQBbNaAuKR6WnWW5jGwC3JkoeP3ftoJorDs4=;
	b=LojoBfYBHdmVDB8jEItda0cPhiCalOffS8l0jIdzqYqLU17hL4nx+u5Op9qKIDm2+q13
	 pxVfUMkaUTZ2FDbbbl3Zum0f4ybIv1+X6N2lztxzk09sgUvQpU3MjXIIpODVYxliuPFhz
	 6ElvXZLxsJXrSmC9TetN6TLDIROewi95g5msYsl0W3rFqIrCzxOM8EAxwLpVw5FKRXLQz
	 BsLfsTkdtX0rYQTa6WfBD0KykIXOpiqqAGTVCvQfNsvgXIRiKOyqUaD8EQMEcBd10eRiI
	 vLjCifj7cC+01UDaSC40A5Bt0jxRLITE9kcdpmBSOyK9Prcr8NVEo3/9RYrhcRLhGKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=niGQxK28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E9E606A31D;
	Wed, 16 Dec 2026 17:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=niGQxK28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080A31F00936;
	Wed, 16 Dec 2026 17:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442110;
	bh=slDtaeBXQBbNaAuKR6WnWW5jGwC3JkoeP3ftoJorDs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=niGQxK281WdoqDc9tuiwgQG/4wYhNKL6+Z3zxvy6hZh2QTSZn/kbIcfIBcmvMuniA
	 UdofqlliNvLVz888u6cK0Ghby34McBChp/1k41guexnTKUs0YlRuvVcd3KCc1+B3qb
	 XBfoBLqke6On12bmmsro/amD2hk2Em6Rd60elPR0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 663/747] memstick: mspro_block: wait for running dispatches in mspro_block_stop()
Date: Wed, 16 Dec 2026 15:52:13 +0100
Message-ID: <20261216145323.291915680@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Ho Jie Feng <hjf3108@gmail.com>

commit b2500658fed1be1b79bee3a819164e5f05ae3e26 upstream.

mspro_block_stop() only calls blk_mq_stop_hw_queues() once it sees that
msb->block_req is NULL. That marks the queues stopped so that no new
dispatch starts, but does not wait for dispatches that are already
running. In this case, a request can start just after
mspro_block_stop() has returned, causing a race condition.

Stop the queues before checking msb->block_req, and use
blk_mq_wait_quiesce_done() to wait for running ->queue_rq() calls to
return. The existing loop then waits for the current request to finish
before mspro_block_stop() returns.

Fixes: d0be12274dad ("mspro_block: convert to blk-mq")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/mspro_block.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -730,12 +730,13 @@ static void mspro_block_stop(struct mems
 	int rc = 0;
 	unsigned long flags;
 
+	blk_mq_stop_hw_queues(msb->queue);
+	blk_mq_wait_quiesce_done(&msb->tag_set);
+
 	while (1) {
 		spin_lock_irqsave(&msb->q_lock, flags);
-		if (!msb->block_req) {
-			blk_mq_stop_hw_queues(msb->queue);
+		if (!msb->block_req)
 			rc = 1;
-		}
 		spin_unlock_irqrestore(&msb->q_lock, flags);
 
 		if (rc)


