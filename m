Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916384;
	b=b3BCGllkt6QkyvsSkyYwgYh2Kb4ujF0zIGej7qPJ3f9z7d6ChN0+UqSCrU5ACo2lTJyL
	 7YhV2dF64QndS3AvRH9uJUGa2Sar5y13u9ZFiW3TTMIlLzPSJo6oeY4N2lR51ZUY0jqV/
	 KWKbCBhJku+RtIIIhcTH8hqvyqeDiUBh48AZ38dMGbgdKBNkaK8zQXEMswvaqKtCtcaVR
	 ZciqntPDu6RQw7Ttvq9mGN4vOhGczyPUMYpGara42ZAYB+dqs+I9C3aIUEFQ9XdKWgPgN
	 0g+l4t1qkf5viraE21pg0qHqXKujxP+cCkM3HUQfp8lNegy7Bc1JDkSyQeSfv1cONPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p262sJgn90y6K57qBFAsreqqlF0YZIu2weQAZ2UeNTM=;
	b=P6JuzFiDzcEFxVCFh0sYp+jLSNBdIXz1e9FDopD+MbPJ41tPaz4KCq+CQGT9gSQ3lAWJ
	 IsM9iP6O6a9cNRuzAwNT4CeOnCb0+Inj10s1O7AkKST7JFHppl1gCFSKoJ8waDostfUth
	 y16E/5PNb39xFZmFJK0eq1F+cHrMuWEUAH7EAKP6cgdebxZxtyJT4ko/nX/54GpQThnYA
	 ChH/5hYERyEmNzxL7Dvj+ODGPoWOcG5qX43yX8U2ZMVzOCCrOu8TNebwnnMAiho+T+cRi
	 EGWqxyRBOoEtcitPAyTMltpKnvziImTxGfJLFBZeAHmyIDAkrCQ/qen1zNMUmjLgi3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HkST2n5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA182606A31A;
	Thu, 10 Dec 2026 15:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HkST2n5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30EA41F00A04;
	Thu, 10 Dec 2026 15:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916384;
	bh=p262sJgn90y6K57qBFAsreqqlF0YZIu2weQAZ2UeNTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HkST2n5MO1g/A+0tfTS4Fe1OsR8Ur+dns48h+umjLbw4F3FzIYX8iAZflC2yUWVWq
	 2j2E1arl/vW+rs5bs+FHmkrijtU+TMYjHI6PXfBi66nRU7XBMBwU/mGPNxKZe59C3K
	 Qez8c4fOGx/XgS7nJQa4dCVCZ/0/IU1o9+wbLH20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jingxuan Xie <jingxuanxie@deeproute.ai>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 350/502] af_packet: avoid waiting for TPACKET_V3 copies at retirement
Date: Thu, 10 Dec 2026 14:38:18 +0100
Message-ID: <20261210134032.453703359@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Jingxuan Xie <jingxuanxie@deeproute.ai>

[ Upstream commit d7f2d9b6c7d0ff0af7d19d889810d35dfe07da90 ]

TPACKET_V3 retires a full or expired block while holding
sk_receive_queue.lock. prb_retire_current_block() takes
blk_fill_in_prog_lock for write to wait for in-flight skb_copy_bits()
before publishing the block.

On PREEMPT_RT a read lock can be held by a task that has been
preempted or is running on another CPU. The packet path or the
retirement timer then blocks on the write lock while holding
sk_receive_queue.lock, and the receive path resumes only after the
copy completes. This was observed as a receive stall of hundreds of
milliseconds in a PREEMPT_RT deployment; manual inspection found the
same unconditional write_lock() in both the full-block and the timer
retirement paths.

Try to take the write lock without blocking on PREEMPT_RT. If a copy
is still in progress, leave the current block and its metadata
untouched:

- the retirement timer re-arms itself and retries after the configured
  interval;

- packet allocation returns NULL, so tpacket_rcv() drops this capture
  record and accounts it in tp_drops, while the original packet remains
  in the network stack;

- a later packet can retire the block once the copier has finished.

Do not dispatch the next block while the current block is still open.
The existing lock order and completion ordering are preserved, and no
new state or worker is introduced. The trade-off is a higher capture
drop rate while a copy is in progress; original traffic is unaffected.

Non-PREEMPT_RT kernels keep the unconditional write_lock(): there
read_lock() disables preemption, so the writer only waits for the copy
to finish, not for a scheduled-out task to run again.

The stall was reproduced on QEMU arm64 SMP PREEMPT_RT by delaying a
copier after frame reservation: without this change the next sender
blocks until the copier is released, with this change only that
capture record is dropped.

Fixes: 632ca50f2cbd ("af_packet: TPACKET_V3: replace busy-wait loop")
Signed-off-by: Jingxuan Xie <jingxuanxie@deeproute.ai>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261118135443.24767-1-jingxuanxie@deeproute.ai
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adapted the hrtimer changes to timer_list by reusing the existing refresh_timer label and inlining the locking logic at both lock sites. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/packet/af_packet.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index bd09a8c414907..7eec00f413c17 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -199,7 +199,7 @@ static void packet_increment_head(struct packet_ring_buffer *buff);
 static int prb_curr_blk_in_use(struct tpacket_block_desc *);
 static void *prb_dispatch_next_block(struct tpacket_kbdq_core *,
 			struct packet_sock *);
-static void prb_retire_current_block(struct tpacket_kbdq_core *,
+static bool prb_retire_current_block(struct tpacket_kbdq_core *,
 		struct packet_sock *, unsigned int status);
 static int prb_queue_frozen(struct tpacket_kbdq_core *);
 static void prb_open_block(struct tpacket_kbdq_core *,
@@ -746,8 +746,13 @@ static void prb_retire_rx_blk_timer_expired(struct timer_list *t)
 	 *
 	 */
 	if (BLOCK_NUM_PKTS(pbd)) {
-		/* Waiting for skb_copy_bits to finish... */
-		write_lock(&pkc->blk_fill_in_prog_lock);
+		/* On PREEMPT_RT the task copying the packet may be preempted. */
+		if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
+			if (!write_trylock(&pkc->blk_fill_in_prog_lock))
+				goto refresh_timer;
+		} else {
+			write_lock(&pkc->blk_fill_in_prog_lock);
+		}
 		write_unlock(&pkc->blk_fill_in_prog_lock);
 	}
 
@@ -990,7 +995,7 @@ static void *prb_dispatch_next_block(struct tpacket_kbdq_core *pkc,
 	return (void *)pkc->nxt_offset;
 }
 
-static void prb_retire_current_block(struct tpacket_kbdq_core *pkc,
+static bool prb_retire_current_block(struct tpacket_kbdq_core *pkc,
 		struct packet_sock *po, unsigned int status)
 {
 	struct tpacket_block_desc *pbd = GET_CURR_PBLOCK_DESC_FROM_CORE(pkc);
@@ -1007,13 +1012,17 @@ static void prb_retire_current_block(struct tpacket_kbdq_core *pkc,
 		 * the timer-handler already handled this case.
 		 */
 		if (!(status & TP_STATUS_BLK_TMO)) {
-			/* Waiting for skb_copy_bits to finish... */
-			write_lock(&pkc->blk_fill_in_prog_lock);
+			if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
+				if (!write_trylock(&pkc->blk_fill_in_prog_lock))
+					return false;
+			} else {
+				write_lock(&pkc->blk_fill_in_prog_lock);
+			}
 			write_unlock(&pkc->blk_fill_in_prog_lock);
 		}
 		prb_close_block(pkc, pbd, po, status);
-		return;
 	}
+	return true;
 }
 
 static int prb_curr_blk_in_use(struct tpacket_block_desc *pbd)
@@ -1141,7 +1150,8 @@ static void *__packet_lookup_frame_in_block(struct packet_sock *po,
 	}
 
 	/* Ok, close the current block */
-	prb_retire_current_block(pkc, po, 0);
+	if (!prb_retire_current_block(pkc, po, 0))
+		return NULL;
 
 	/* Now, try to dispatch the next block */
 	curr = (char *)prb_dispatch_next_block(pkc, po);
-- 
2.53.0



