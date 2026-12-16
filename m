Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444385;
	b=VgMoWU5y3Le53lcUhMIjxKNBJLU2vOIaKxLNpiy/jpY3A4JNEbfvC2rnrm+fkwT1L9eu
	 PfGeAZpBdCg0V7fQ9h072fpuVJqnL+Xa4uoAEL+2nUI6jIa93DebbUPsSa9AYnX9S7aMi
	 ADL5xBGTmX3CRJ2JgbG7gjjI14Nfvb6yZjsIpiUSWOiadosqvuaBWasmD61Sk6eP6jYcR
	 o9tIjNa87A3OiT796yuaZEjA2Vcg9+8XxHJpuzFxB+Ao6Pr5y7ivX8nfECII5GhXA49pV
	 8FEn3ft2xYnyNjZTMqxgCjn9NNDHYPLvT/gfOPvyZ9kGlvQpc+WfjqXM39t863ePHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1daqlqMb5TdDkt7/hjMcdFXJLU2iVld2C3H/VBlEfyU=;
	b=GCh2ef+eeW9yQYMm9VrYH3srpS50vhC9ZClLeOc+bs7ardCzGO3zd7+o9v2CemhyxcL/
	 m0ZcY7Ub1Wjfs1VA8s0Z+Mln2IByJAu7i/DEiYLOfFQ68kSe5zQztVrcDL1yCWUZrWZwn
	 hmcAQwlvlYiDEzi4GuD5bIzxDacGCcPXtNK/TnlPsqCaeAqxnsF5osQ4BD1RVWxEnBqLW
	 2/0rhf4KY1BnCPaMCvlrxDHJv8sL5fRKqJg25dZ7DbY0mi/VR57Fh2YQKqc39mqXFwNai
	 O0ihS9zxjDwoO1ipq1MAfnAq7/U/op7dgFlqGV5vfsxpcFQ8Q1KmzTRqCLoGflYobHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j5ydZUrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7DA606A337;
	Wed, 16 Dec 2026 18:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j5ydZUrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8309D1F00936;
	Wed, 16 Dec 2026 18:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444385;
	bh=1daqlqMb5TdDkt7/hjMcdFXJLU2iVld2C3H/VBlEfyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5ydZUrgRxxdaGysEp098mm1J7F3bOJsU0jyo0JPmw/n+yLEc4baegDFuZ+VJXJdP
	 rxSVoS84LF80R6WpIeHyaaXgBm41ezxymwQZS8f/DwNhtqAubsubuX7wqVq8Uskzm0
	 KFsDiarn1uPoRAMSnVjnkuajKHmF84y5iFrdjHLU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Westen <davidlwesten@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 092/540] net: wwan: iosm: return the callback result of synchronous tasks
Date: Wed, 16 Dec 2026 15:45:49 +0100
Message-ID: <20261216145248.624145179@linuxfoundation.org>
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



