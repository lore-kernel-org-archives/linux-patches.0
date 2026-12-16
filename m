Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439733;
	b=cJ82UQmdy82tOAJ9G6Vu5pPdOWlY26+z6jKUT3/l1usRKoNUoqnL2WP3a/lEXKhizvSu
	 ajcnX3sQDeLi63jxc44h90OicQRWznULOqI+QnrjTUod/RYkrErbubyDIUlhfDj5PdWTX
	 H/J34zPW0wZh0IgaZsOuf74MbMauTXyT9nXmAw1JTBpub+rUlVzW8VVa2mu60siqQnx6X
	 U0Zo2DWVw6BkhuXhPl0J6iWed+InC/MKQVr8ZPLwk0irKfOF6Ru/CL4t5ahvJHnzipHWh
	 uICYFcc0rx+EKmBsNIW7nxN38uC7cfoJ5Q0fYarxCC8AARp6S5U3qVuBVxP5N3lEZ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BmAR0Y5roEowI+G11rO9SbCzcKaO+F7eC1yHtfaCpvY=;
	b=QRjqxCKxxP31oIGz2Nm//5PRmacsEf4c0JTNob3Y0Q0pUtgqS5gx2mM6Y3wR0YhrKkva
	 1MK5ZDEzvXnTC8alH+3phn0zwBpYsoPVl4dt2vXCmnGRwU/AjKoeT83bVZMs3ldvcy364
	 twkizJ0JxD4+T4YM/rqVUj5XXnugRggWAMeBdCgt+a6An2oZjDfcFyQMQtmLZBqe+vuuO
	 hEw0zEs4fOaupdpfaotq1xmHiCWSziee6Z4vC3/Sst66n6HG2N2+EzVCffaZV2CKYAXmO
	 od2NJhXrNbFXyfedNDT//ecnCKfnEq26VmmVh7Wzlwic2I/lujpd/Hoyruaih5sllxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wRweeFrd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CF0606A31D;
	Wed, 16 Dec 2026 16:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wRweeFrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02971F00936;
	Wed, 16 Dec 2026 16:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439733;
	bh=BmAR0Y5roEowI+G11rO9SbCzcKaO+F7eC1yHtfaCpvY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wRweeFrdYzMnA8tAGSmxZbO/syChUp9MXSTK49mepavQyDfVlsWnnrB66FFcYbnXm
	 54J+703tkEE60gTlsHYY2/5LLBsAIkjGi4XPfd6JI5An4zBpZQJA+FXT5tCoaKOW6N
	 1Htgo31Sb3ELvzVpq9pc3gQVxROTkofY7LH25yqU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 764/986] memstick: mspro_block: wait for running dispatches in mspro_block_stop()
Date: Wed, 16 Dec 2026 15:50:23 +0100
Message-ID: <20261216145347.233620832@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


