Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433052;
	b=4hR4tJ7m2GBYLMMwYj0wEpSN/D7Wa7VYRIMCddCWmSARNlQWmKdGTv8gJruGZ9473bWc
	 DUhnj9gfkoY7rtM6X0bqVkpwM1unCE68sei9c1o+ujs0KvcpTmX8kc9XvuJKtmgOwL2zC
	 yQkz0rIX2q0QQNWW+OMrMUVAj5kwofAZ42bJpm41rvdgRj9/lGv8ROp/N3mZj67mIuUgb
	 MQhFy+1lbW9uOkAoRXfHvkvxCJdtT8N91Qp95RFjqVPlGrFTSThsgPjGo3BVS9bSgwiw2
	 KTYO/kdsSfgMJalKoVG2kM4G36BoTd/bLx1PHOg07PbRv86Yf21OLAu/44ATphqk2bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iMwZ/NCutZizCrQUkoSrvOYhj3ySbd35LEAVz48b+Ec=;
	b=iW1RtwtVORYKY87cg8yaxZDRIOz8P5jHZjV0gMyT4S+XO38GmT3aiehqjGrfZHGfqzgv
	 vRIDqmREii9AWFbaIouYHFuaESDQrCxTL4yGBIJ6YIqC2j9T08Tisjq8dlIauJemkakr+
	 B6dB8jdfD5Rfud/Y7e1qm/xVd8GozYF8JQjNQLIznRr3b2JD9Sh6eK0dM4VT2N6KWYJyc
	 W/1AOTDhMQRdwAMY5XFzNWEcXcMpseDhMiZVfVymQmDZ8iMO2fT4BtKjbQODUVDwnDsfQ
	 6h863hZBn3QwkmGTBfvhsEwgjPSSAB5sHO2fh4QizPRaNZswxl3of16FmpGeOhN23Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nrkj4XLt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9F2606A324;
	Wed, 16 Dec 2026 14:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nrkj4XLt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB4B1F01565;
	Wed, 16 Dec 2026 14:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433051;
	bh=iMwZ/NCutZizCrQUkoSrvOYhj3ySbd35LEAVz48b+Ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nrkj4XLtNddzqId/WEA1MyCSAmugEtqelIeKfQ3Fw8HYhad9Uziw8dl1qT0z3Uxpq
	 oeH+npuzbocMgumCteOlR/uk+WApBMVBjTbsHS+lHOUB5Wu+XW656T6QxQdXwgtZLL
	 oA3Lm3lFSf1oH0f08LzZyASLFg/QlYXLMw3GBcuo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Westen <davidlwesten@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0066/1124] net: wwan: iosm: return the callback result of synchronous tasks
Date: Wed, 16 Dec 2026 15:36:47 +0100
Message-ID: <20261216145344.309350416@linuxfoundation.org>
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

From: David Westen <davidlwesten@gmail.com>

[ Upstream commit 0bb7528278b631f6aecc80eb526d862ffa89cf87 ]

ipc_task_queue_send_task() is documented to return the callback's
result, but returns 0 whenever the callback succeeds.
ipc_protocol_msg_send() uses that result as the message ring slot that
points to its on-stack response, so a timeout clears slot 0 and leaves
the real slot pointing to the returned stack frame. A late reply then
calls complete() on it:

  BUG: unable to handle page fault for address: fffffffffffffff8
  RIP: 0010:complete+0x9c/0x2b0
  Call Trace:
   <IRQ>
   ipc_protocol_msg_process
   ipc_imem_tq_irq_cb
   ipc_task_queue_handler

Return the callback result. The other callers see the same values as
before.

Reproduced on an XMM7360 by forcing pipe open and close timeouts.

Fixes: 3b575260cb86 ("net: iosm: bottom half")
Signed-off-by: David Westen <davidlwesten@gmail.com>
Link: https://patch.msgid.link/20261127034849.11770-1-davidlwesten@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
index 7cb2f6a506d9f..069075481825e 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
@@ -162,10 +162,8 @@ int ipc_task_queue_send_task(struct iosm_imem *imem,
 			copy, size, is_copy);
 		if (is_copy)
 			kfree(copy);
-		goto out;
 	}
 
-	ret = 0;
 out:
 	return ret;
 }
-- 
2.53.0



