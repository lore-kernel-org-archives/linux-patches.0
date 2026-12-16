Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436986;
	b=4mPfNkuRnUA6CFZFnHCXNLaeIZeHK4QWpEz8xelJXeBrDLf6KM5AeMjVx4syqGK6kqFF
	 PPCmdYUilQgOF7qDYyrM9jA/TYjAMs98qjY8FaKmRWpNoGcBE5wd+jIHxS4YlG5Jtp/+I
	 DMSYUmnnVBSLtQiCH0GCra/Rs+x2p5FLw8VlxJyE5Nj0XltiPFr3CBXIvNdtylk3JKRsk
	 6vTJGF4S2g/MT5zEvKRCPA3oCeF15P3LDgg1+J0KSgfUrhs7rO7SWwNc1XwfSArtFqpRI
	 vDchGL2xExGoskmeUr/SIx1Zp+5y7FKOMzhMPwJC7Otexcap++vFoPj2NVuoY/eX4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fxzjPu9nFfVi+1LDfhXOG9VRDIw1cKmQEDzO1Xwh8FA=;
	b=K3Zvuhum9t5N3nQv03ROe61VPxC3SG/5tGxvr9OGJIC9YkzMUkBMFCHTfx9EhLHhApKC
	 dzKEZRUaE6ExDsBFKyE0vdoGCwOXdx6BNypX0EFDdzWWDKlDOJ2wdOqRWZT5syF6yUsz7
	 x9eCpK8KrVEgX4MSMDoXSA3GZDwjwzYXvl/wszRytye9MLXbX1REkhy/bpOuMnNqXpHJH
	 kH0jnEY51xQ4ZOCzczdEd4cbWxjuGCQUc6p5BbWGCeEbix4wDDxWeJxGi4E4Bsl13F5hx
	 KDYL7S/G7gbaaMiwcnNSFdG8PNhCXhesPLLEtD1ugDS4xEgTYwOvZMnnGYuls+oVk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qmBxj9mP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98897606A33E;
	Wed, 16 Dec 2026 16:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qmBxj9mP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AAE1F01566;
	Wed, 16 Dec 2026 16:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436986;
	bh=fxzjPu9nFfVi+1LDfhXOG9VRDIw1cKmQEDzO1Xwh8FA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qmBxj9mP7PdqzGRVcIubWhlxPWqDPvR1vkySWJE2pChnvaSbATTvkdEVIg0naCg+x
	 Of1kMlWaFFCJCStTNdSYrHoS8lM+NdhpUcWYoScihG0pH/p/JR2nOkIDJeyVCcX0Nn
	 iggAAmXoCGnGOTsO1ljRuinZ9TFgta/Vo87bRkZc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Zxyan Zhu <zxyan0222@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 102/986] net: stmmac: remove STMMAC_DOWN
Date: Wed, 16 Dec 2026 15:39:21 +0100
Message-ID: <20261216145332.075576963@linuxfoundation.org>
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

From: Zxyan Zhu <zxyan0222@gmail.com>

[ Upstream commit 86639dd80105f75a6aa613fbbb5b4d2958a442b5 ]

STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework and fix
TX Timeout code") to mark the window where stmmac_reset_subtask() runs
dev_close()/dev_open().  However, the flag is only ever set and cleared
inside stmmac_reset_subtask(), yet most of its call sites treat it as if
it meant "interface is down".  That mismatch is not just misleading, it
is the source of an interrupt storm.

On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safety
error (src3 FSM RX parity) while traffic is running makes
stmmac_global_err() schedule stmmac_reset_subtask(), which does
dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
waiting for an RCU grace period, a pending level-triggered DMA interrupt
makes the handlers bail out early:

        /* Check if adapter is up */
        if (test_bit(STMMAC_DOWN, &priv->state))
                return IRQ_HANDLED;

without clearing any interrupt status.  The level IRQ stays asserted, the
interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s),
starving the rcuc kthread so the RCU grace period never completes:

        rcu: INFO: rcu_preempt self-detected stall on CPU
        rcu:     0-....: (7499 ticks this GP) ... rcuc=7499 jiffies(starved)

        __wait_rcu_gp
        synchronize_rcu_normal
        synchronize_rcu_expedited
        synchronize_net
        dev_deactivate_many
        __dev_close_many
        netif_close_many
        netif_close
        dev_close
        stmmac_service_task

The board then panics on panic_on_rcu_stall.

The STMMAC_DOWN early-returns do not actually protect anything: the
concurrent teardown is already serialized by free_irq(), which
synchronizes with in-flight handlers before freeing the DMA descriptors,
so the interrupt handlers can run normally during the reset window.
Remove the flag entirely and let the handlers clear the interrupt status
as they normally do.  This matches the direction suggested by the stmmac
maintainer: the flag only causes problems while the call sites already
work without it.

The remaining uses are covered by existing mechanisms instead of a
dedicated flag: stmmac_service_event_schedule() is already guarded by
STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now test
STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() and
clears after dev_open(), so the whole reset window (including the
ndo_open() half, where netif_running() is already true before the DMA
rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded by
STMMAC_RESET_REQUESTED plus STMMAC_RESETING.

With the fix, on a local board (dwxgmac2), injecting the same safety
error while traffic is running completes the reset cleanly and the main
IRQ counter no longer storms.

Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@unisoc.com/
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Link: https://patch.msgid.link/20261201091256.3000677-1-zxyan0222@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h  |  1 -
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 32 ++-----------------
 2 files changed, 3 insertions(+), 30 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index 7cb09679a0d97..2cda83a9cd675 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -373,7 +373,6 @@ struct stmmac_priv {
 };
 
 enum stmmac_state {
-	STMMAC_DOWN,
 	STMMAC_RESET_REQUESTED,
 	STMMAC_RESETING,
 	STMMAC_SERVICE_SCHED,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index cc57f3618681f..c440e10e1772c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -271,8 +271,7 @@ static void stmmac_enable_all_queues(struct stmmac_priv *priv)
 
 static void stmmac_service_event_schedule(struct stmmac_priv *priv)
 {
-	if (!test_bit(STMMAC_DOWN, &priv->state) &&
-	    !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
+	if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
 		queue_work(priv->wq, &priv->service_task);
 }
 
@@ -6175,10 +6174,6 @@ static irqreturn_t stmmac_interrupt(int irq, void *dev_id)
 	struct net_device *dev = (struct net_device *)dev_id;
 	struct stmmac_priv *priv = netdev_priv(dev);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	/* Check ASP error if it isn't delivered via an individual IRQ */
 	if (priv->sfty_irq <= 0 && stmmac_safety_feat_interrupt(priv))
 		return IRQ_HANDLED;
@@ -6197,10 +6192,6 @@ static irqreturn_t stmmac_mac_interrupt(int irq, void *dev_id)
 	struct net_device *dev = (struct net_device *)dev_id;
 	struct stmmac_priv *priv = netdev_priv(dev);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	/* To handle Common interrupts */
 	stmmac_common_interrupt(priv);
 
@@ -6212,10 +6203,6 @@ static irqreturn_t stmmac_safety_interrupt(int irq, void *dev_id)
 	struct net_device *dev = (struct net_device *)dev_id;
 	struct stmmac_priv *priv = netdev_priv(dev);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	/* Check if a fatal error happened */
 	stmmac_safety_feat_interrupt(priv);
 
@@ -6233,10 +6220,6 @@ static irqreturn_t stmmac_msi_intr_tx(int irq, void *data)
 	dma_conf = container_of(tx_q, struct stmmac_dma_conf, tx_queue[chan]);
 	priv = container_of(dma_conf, struct stmmac_priv, dma_conf);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	status = stmmac_napi_check(priv, chan, DMA_DIR_TX);
 
 	if (unlikely(status & tx_hard_error_bump_tc)) {
@@ -6259,10 +6242,6 @@ static irqreturn_t stmmac_msi_intr_rx(int irq, void *data)
 	dma_conf = container_of(rx_q, struct stmmac_dma_conf, rx_queue[chan]);
 	priv = container_of(dma_conf, struct stmmac_priv, dma_conf);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	stmmac_napi_check(priv, chan, DMA_DIR_RX);
 
 	return IRQ_HANDLED;
@@ -6863,7 +6842,7 @@ static int stmmac_xdp_xmit(struct net_device *dev, int num_frames,
 	int i, nxmit = 0;
 	int queue;
 
-	if (unlikely(test_bit(STMMAC_DOWN, &priv->state)))
+	if (unlikely(test_bit(STMMAC_RESETING, &priv->state)))
 		return -ENETDOWN;
 
 	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))
@@ -7159,7 +7138,7 @@ int stmmac_xsk_wakeup(struct net_device *dev, u32 queue, u32 flags)
 	struct stmmac_tx_queue *tx_q;
 	struct stmmac_channel *ch;
 
-	if (test_bit(STMMAC_DOWN, &priv->state) ||
+	if (test_bit(STMMAC_RESETING, &priv->state) ||
 	    !netif_carrier_ok(priv->dev))
 		return -ENETDOWN;
 
@@ -7269,9 +7248,6 @@ static void stmmac_reset_subtask(struct stmmac_priv *priv)
 {
 	if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
 		return;
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return;
-
 	netdev_err(priv->dev, "Reset adapter.\n");
 
 	rtnl_lock();
@@ -7279,10 +7255,8 @@ static void stmmac_reset_subtask(struct stmmac_priv *priv)
 	while (test_and_set_bit(STMMAC_RESETING, &priv->state))
 		usleep_range(1000, 2000);
 
-	set_bit(STMMAC_DOWN, &priv->state);
 	dev_close(priv->dev);
 	dev_open(priv->dev, NULL);
-	clear_bit(STMMAC_DOWN, &priv->state);
 	clear_bit(STMMAC_RESETING, &priv->state);
 	rtnl_unlock();
 }
-- 
2.53.0



