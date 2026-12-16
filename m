Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440580;
	b=FAu1jOQSwgHr6O+5NE50qfoO6CKBSj9kAoJu8IgOMcUj21DlRcI9k5/xWWyBCcziTvHT
	 ITHyF9ZW7zOpRV2XHvfRkjAs6ikkQW1pqZEjiqsxjvALLg7SUnSlTwPSDY1sfw064SXW9
	 ynYTCm5UVYMCo9RM8nm9XxMuiUqbeHEJTaccpYC2XJrY1y7IvVz8hkG79FHC+4xRVgfh/
	 zN7s1DgeQTtbyIm3CQHolfiYJTiRxf7JPbInpXnXOJeTP5daJscHNHC2hj8l+VCZHvT9a
	 QdmDimw450rzZrXb6VH0vUC5ifecR/JvJd45GPuZp+ZYwsDBXGv07IUjePhlcGIEavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r//fTIVGTI1XSC0VQs5DMTYFqs3aJVM59NEMJ8g2H1k=;
	b=kw68LMudJgwPZuBCb62n24beunHOpakKd0+d9oDfPeCYgUtzRuvTH17R1rZAhtWCB6Zm
	 kJP5itlHJh0A7igh3FgpuTUSPkUDKCXq5QXYoxYe3XwWoIafmJvU2wA+bJoUjoQsoWajb
	 PIrQ6Vur8KsbU0z7Zn6BZMaXmHqMw5vGXoJCIUDml484/6F3N+s2G3XCpAhQiqgawdjGC
	 2cA8OC7RpXwhpYjpSpcsESzvZt6mYGVAQx1nz1Epi+oKSrmmWKaY1Xu4UshYAWG7/PURQ
	 25lhhkoNbnsogyLFgSYDhAp51Rr+YXLiiLK3DQMX5+mICvORaGG85VlebrbN6jZfabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XPzLCftJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20699606A31D;
	Wed, 16 Dec 2026 17:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XPzLCftJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3831F00936;
	Wed, 16 Dec 2026 17:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440580;
	bh=r//fTIVGTI1XSC0VQs5DMTYFqs3aJVM59NEMJ8g2H1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XPzLCftJDMf3gF0lpRBIoMDbQMns2vEA3+4liEpNvgy3C/kuyAMjfvjfM1P10L93C
	 HL18JUeO4/s/96E02Qt0NPtH/+GYHE81SryZ2sxEJAAThv7V8jR2J8tdOVJ3BdCCv8
	 aFjS3l0SPLav0MT6cMPA+VGGrJX9cDx188sKWuH4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Westen <davidlwesten@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 119/747] net: wwan: iosm: return the callback result of synchronous tasks
Date: Wed, 16 Dec 2026 15:43:09 +0100
Message-ID: <20261216145308.869594696@linuxfoundation.org>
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
index 852a99166144f..bf894f32d2373 100644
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



