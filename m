Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387161;
	b=SP/VJYkr0UKP1Bnw07Xm3m4V3HAFmHt04wmkOpjNh2bJ83GPbo/6P+0dkJgfRPqiIg1r
	 EW1gRNyyhxepdN4ruLzqUXsboc2MCWrFOiHyzPTjmQkMZu9WA4b0p9ZBiZtjR5d167Rej
	 1eILn/R20G2V/Fu/3oLfe2nT9GAu3WOyp3ZmpQc50rWBVZC2KkQjGKc+EBKP85MJNjFNy
	 grT67/wBAaxgIS7h+nvqDrACRekZlocHxgIUQDI3rq9wNhR+NDLRAYJqch2i2kSq9bH6J
	 uLfqEwuD9RRCTCh8Ua9eZQzGt2nHkVKm5XB0bniwYD5MMWAw80Yo0vUr7a615lyRiCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8vW2oVtMd0ZTBqe5m17ChOxteEhNv+bXl/2zSCL96nU=;
	b=DSPJ/81eFy+dYUaufMHMUxcIR0Qkglp50KU2G8evGJ73ArZpMsIu6dOp4xcQ+sTZdQ6C
	 WT+dDE/mNtKCpMAJyvxqUlCMM/p9TJnbLuFFHT/MDqZ5rAlWQOxUedIlD8uHrXP7jSNHm
	 Nb4BJXwOMY5doqX6cj2AXOOoELGbYGoZMQBDalGpjrZMzppJnMgEdFGr1ahp0F6leXoYq
	 VXn1S6lCUetp+ehDgCDBrhvSoT99Qj+QvMrFLhxTDEga0v0lfwhGqYJ8M/fZfkqNEE7z3
	 1durtlQhFl89qNqmFOr2qZfSE3x3REW7J1wjDz/U4y0ZbJ4HsUry0/CWBzmwjiTgeIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zzkMZc/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDC2606A322;
	Fri,  4 Dec 2026 12:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zzkMZc/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E631F000C2;
	Fri,  4 Dec 2026 12:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387161;
	bh=8vW2oVtMd0ZTBqe5m17ChOxteEhNv+bXl/2zSCL96nU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zzkMZc/dxUmhe/30815eJ+VJdmA8Zl0AqKBI6AZSsww+vCn3kvRkkTUQARoo/XBDG
	 mU5Ez8ff0/6FHa7XRTqYOFz/VdFwuulHeA8sr8twVWIHEDQgUOBzrfjJ9mtX47AKjs
	 VyFO8qDxqyJgWuzx/QuVMLtbaJwMUzyzNKMxxGjo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Colton Pawielski <colton.pawielski@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0128/1059] net: 8139cp: keep Rx masked while NAPI is scheduled
Date: Fri,  4 Dec 2026 18:54:19 +0900
Message-ID: <20261204100647.535662641@linuxfoundation.org>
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

From: Colton Pawielski <colton.pawielski@gmail.com>

[ Upstream commit 547b1ae5ec50b7d81b05b4219e0db7e56279d65f ]

cp_rx_poll() calls napi_complete_done() and only then takes cp->lock
with interrupts disabled to unmask the Rx interrupts. An interrupt
that is not masked while polling (TxOK, TxErr, ...) can arrive in
between. cp_interrupt() then sees the Rx status bits, which are still
set, finds NAPI no longer scheduled, masks Rx and schedules NAPI again.
cp_rx_poll() then carries on and unmasks Rx anyway.

>From that point Rx interrupts are enabled while NAPI is scheduled:
cp_interrupt() leaves the Rx bits for the poll routine, does not mask
them because napi_schedule_prep() fails, and the level-triggered
interrupt fires again as soon as it returns. On an SH7751 LANDISK
under combined Tx/Rx load this interrupt storm was captured with a RAM
trace right before the board locked up hard.

Mask Rx in cp_interrupt() whenever Rx status is pending, not only when
NAPI gets scheduled. If the race leaves Rx unmasked, the next interrupt
masks it again, and the pending poll unmasks it when it completes.

Fixes: ab1e7e1d2666 ("8139cp: use napi_complete_done()")
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261031-b4-8139cp-napi-v2-1-5824797c0fe6@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/realtek/8139cp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/realtek/8139cp.c b/drivers/net/ethernet/realtek/8139cp.c
index 4091762275d6a..4b70a95567e45 100644
--- a/drivers/net/ethernet/realtek/8139cp.c
+++ b/drivers/net/ethernet/realtek/8139cp.c
@@ -600,11 +600,11 @@ static irqreturn_t cp_interrupt (int irq, void *dev_instance)
 		goto out_unlock;
 	}
 
-	if (status & (RxOK | RxErr | RxEmpty | RxFIFOOvr))
-		if (napi_schedule_prep(&cp->napi)) {
-			cpw16_f(IntrMask, cp_norx_intr_mask);
+	if (status & (RxOK | RxErr | RxEmpty | RxFIFOOvr)) {
+		cpw16_f(IntrMask, cp_norx_intr_mask);
+		if (napi_schedule_prep(&cp->napi))
 			__napi_schedule(&cp->napi);
-		}
+	}
 
 	if (status & (TxOK | TxErr | TxEmpty | SWInt))
 		cp_tx(cp);
-- 
2.53.0



