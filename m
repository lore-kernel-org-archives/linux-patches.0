Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443935;
	b=diCLvDJMhENV1PQ2eyqlQjIsSkTmCoWDk+L892VBaiad3/DZ9At6NFWGEd++4OpAbWua
	 Ga3NsC2pvh4VtJtL04NrlSIr9yZGkM2NXTnxMrAaGzyIS5RSoectc+wfIsvbuOnoZVPVK
	 LsmqC3+lbHtdGm27FpoRSjNLuGBJj5mu+6/uDThWejxd92KHVg8sQEe+Ac4i7gG0r72Ro
	 Ow7ft/hFwmdgGf0NhVKOrlZZwJDjG8qyCX1yEMESwSRq1l8pwQvsfq529fX5tdSy73JuT
	 aABQg5AjiENRfE9BHrXu3gFmCbVv+JMuUoE+2FboAI9YwuYGP6mvrShf2cF+X0mtCSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6vrRTEDnpW33eHeZ0pfuNc0E7+ZarYLemquopWqmpk=;
	b=yqpddqIq+ExaHE9eZ22jjFYMtl3XYn/Hmt1U6I0l14aLEry+Ub8s2NWji4EA1yglUaOi
	 2bIL1LgKNxA4lFGAoO3r7B5bp2fHdCERXanJFQyTB+BttOCHX6SFB7X/rR3z4AmWOF4pG
	 xfuBQtBRNyfGYPlOQUgUBSuniGH/9tidgiDUvADv5lLxDw5zouTofDGIWA3xwjDciptQH
	 PJN4IqXwj3JxJwRmMEwHCf7LIqd5Wxj1Es8BTsVsIGmSvMiGntNXfpYX51WVy4ECt+rah
	 JinHVdK0o10pfuQNCt1UMAU3ge9HTdJe9wSkLcmxaOHgyTpf95N5m8FLJazzHaN00EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0DTUjrgB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894CE606A339;
	Wed, 16 Dec 2026 17:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0DTUjrgB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0241F00936;
	Wed, 16 Dec 2026 17:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443935;
	bh=a6vrRTEDnpW33eHeZ0pfuNc0E7+ZarYLemquopWqmpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0DTUjrgB3KnvejFiqZ0NCeohuzF3wFy8H1kQyCiHMMNV4qNCnVdBapoBDtpzu3nmA
	 XmAjE611TrsQjpUDGYDvERQqheQp133OxfjEB3CJMKWVy+6KkVmbadmmkD3fqLQXyd
	 O72cf5yK03fu3z1dHb6ajr7ZMVrNq5cpgMRKIw5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 562/631] memstick: mspro_block: wait for running dispatches in mspro_block_stop()
Date: Wed, 16 Dec 2026 15:52:18 +0100
Message-ID: <20261216145309.152200126@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


