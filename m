Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436114;
	b=ylzGqMtPd+rxm2UfW3G1AOq3kAkY99AqTP3bPt2jDL2uoEIc9QEHTIdcWE9EdCpHZ3kO
	 1Z6QND+DMWP9XyBKJPZ4+1+8eRaJwvtahT57T7wINULxpwMKb6k8eaUMlNRJQFQgU7td+
	 mvwa9TgPobpBXs538qLjSACQShkBGRe6mUKAbIi0KJK4f7R7AHAb4dbsXZfDsSSdC1YWs
	 c3C75def9me2W2A/BE5lJNMXv52tF8//SJgL3433gvrbomy1OgqdlRHQ+hz7Z0a6jRDTD
	 Avmv6tcDbyZqypVUQj5WrjmOQLz6INOkcJj+r25Fvwy0iaC5965FPi45esRPNbD8tvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MSod9ENRqYDitDNVTQHtzC41J328UTysOdXq9kCdmH0=;
	b=klfb39BzM3db0Ngrk6En2QrtXqOu97Bi6ISwJQVXvsrebQzomFvRH6pbD6YNE7FnAEPj
	 lrE6U+Rgri8nal97tmQcefiN8GL/RvzJ2n3yH2XSe9av0+ZelGb1/uiTVhVYdt4h1O9pI
	 7GIcZw2EW1BSiDDRmyX2eCI0HiQ2Ow8C7lPR38Rp7IG2FKVrHqDMYBe0QV6iTzs7kSls6
	 gC6rs3YozDPPOlV4HcRo0InCYFz8BlrRZdW56rjHWlw2NaR0EsE2uw76ND5aK0ic85VX6
	 2NI2INBJ4ElNquwHQtTz5FC3407aoYhAOqdJe2hY+BNhv2eD52ny6/KqhnfDtv7+/FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XllHNlYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C89606A320;
	Wed, 16 Dec 2026 15:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XllHNlYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF701F00936;
	Wed, 16 Dec 2026 15:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436114;
	bh=MSod9ENRqYDitDNVTQHtzC41J328UTysOdXq9kCdmH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XllHNlYAbK0LHI38wSNz1D0qU+EJw0Tu/tFylrJ2X65ZvZh39K9SDztZDWKMI5W3U
	 pL4i1jeUmMf8/+2S7sZJ5Y2oegMVc8SrzZ/eegKQBb6mwz+gz0Xk6KlWtCdXMGMmMr
	 WAcbu2WfHG3OrpsB/qwcjtcvPU+sPW5qrKCkGCNo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0903/1124] memstick: mspro_block: wait for running dispatches in mspro_block_stop()
Date: Wed, 16 Dec 2026 15:50:44 +0100
Message-ID: <20261216145405.411957595@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -727,12 +727,13 @@ static void mspro_block_stop(struct mems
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


