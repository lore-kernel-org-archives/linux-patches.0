Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441351;
	b=lWLvW89azdPhNWfs7V3FTNtKYCzHSuhJc8qG0TA4xaRaHyA9RGMytsQfsCvtYS4v1pTa
	 atg25wd07BsV1tiuAib8DRrV9mAvJniVwsf52OghvdU8cILGEVcOSSWB/DJA8s1yOGjr7
	 SJdjdqRFa5y1nairE8GDQEd1Bhmfh5Mfbfkxnugkween+Uzwg/i0zOIcHCDYG5c4/RRMr
	 0iewbmcC0CcTVd2NXzptBKtmVKrodC6BiT0PCmr3ZWelCYxLyEBzKqlahk+TaEP3LwenZ
	 0yMSPKkh8lRBmve8YbpbSjkCK0sLbrdxPATHOX8MhbbCGc42TezpGdW6FUWSF4e+Z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BFknfFNda/FZVx74fEcwLu1qAU5MGFpg0uvOEvz1gK4=;
	b=n7VszftYq0TF0wGPiaCiCKRH2edxxZ4N8SWBtyJ4Ps6XQVpjpYEjm1c9XTX3QqTd8bzH
	 /L+tqm5CAWv5u/2dYd3Mu5Szo8fyd/+t9+BTNZccrNpE//rOSQeXPvm/jtogHGz//AEKM
	 +nK9LvYR/N5MkQpCwAqNu9vLaq9jUZ9xB3pYHD60BJDHdZoZXdS+bgRDsnMA9Sp/ZLaYU
	 KZ0gK6dxnVelJjoB1Hlql1sA6kKiGAJ5eUy/KodA3O0ITvEeUnYGFkY0AyrgDiJ9zx0qd
	 3G7+ofsH+V05La/Zdad/fbgX2Uaj1Fl8FpLUR16XcLVf7h4wy8bvR8ESpUOFcSNTIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBqopIOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0F6606A31D;
	Wed, 16 Dec 2026 17:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBqopIOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310AE1F01562;
	Wed, 16 Dec 2026 17:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441351;
	bh=BFknfFNda/FZVx74fEcwLu1qAU5MGFpg0uvOEvz1gK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tBqopIOwUbtIiQyZKerjzNGDtTHGqDOTIwZ1MYKCfvAa/8gQzE7G/fBUQvqQK8wt4
	 DakdEPCmXKFI5TmtZelqkv9IcyGbRgaZI6oxrxlMtO6iwQTHmupRif2rw1nR46KMxu
	 ItE/bIEnZwfSbCD/+4mwlbDtBMYuDKGtzIvvzpIM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.12 394/747] can: mcp251x: deliver the TX echo before RX frames of the same pass
Date: Wed, 16 Dec 2026 15:47:44 +0100
Message-ID: <20261216145316.670940589@linuxfoundation.org>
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

From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

commit 73d308830c6f624695c4a69991e01605d8ce4205 upstream.

mcp251x_can_ist() hands the frames of both receive buffers to the stack
first and returns the echo of a completed transmission only at the end
of the pass. When our frame has completed and the peer's reply is
already in a receive buffer, the reply reaches the stack before the echo
of the frame it answers. The handler returned the echo first until
commit bf66f3736a94 ("can: mcp251x: Move to threaded interrupts instead
of workqueues.") moved the receive buffers to the front of the loop.

Since commit 4b7fe92c0690 ("can: isotp: add local echo tx processing for
consecutive frames") can-isotp enters ISOTP_WAIT_FC only on the echo of
the last consecutive frame of a block, and isotp_rcv_fc() ignores a flow
control frame that arrives while the sender is still in ISOTP_SENDING.
With a non-zero block size and a peer that answers quickly, the transfer
stalls:

  bus                  mcp251x_can_ist()         can-isotp
  CF 8 sent (TXIF)
  FC in RXB0 (RX0IF)
                       read CANINTF
                       RX0: FC to the stack  ->  SENDING, FC ignored
                       TX: echo to the stack ->  WAIT_FC
                                                 FC timeout after 1 s

Seen with an MCP2515 (SPI at 1 MHz, CAN at 500 kbit/s) on an RK3566
board talking to an STM32 bootloader that answers each block of
consecutive frames with a flow control frame (BS 8, STmin 5 ms). In
candump on the gateway the flow control frame came 0.27 ms before the
echo and the UDS download timed out. With this change, in the gateway's
candump captures of 25 downloads, all 5225 flow control frames sent
after a full block came after the echo of the frame they answer.

Return the echo whenever TXIF has been seen, before the receive buffers
that follow: at the start of the pass, and again after the CANINTF
re-read that follows RXB0, before RXB1. In the second case the frame in
RXB0 was there before our frame completed and still goes first, while a
reply that rolled over into RXB1 now comes after the echo. The MCP251x
has no RX timestamps, so the bus order of a completed transmission and
a frame received around the same time is unknown either way. A reply
can only come after our frame; the cost is that an unrelated frame
received just before it may now be delivered after the echo. The TX
block at the end of the pass only wakes the queue.

As a side effect, the echo of a completed frame is now also returned
when the pass ends in bus-off with restart-ms 0, where the loop used to
break out before the TX block.

Fixes: bf66f3736a94 ("can: mcp251x: Move to threaded interrupts instead of workqueues.")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
Link: https://patch.msgid.link/20261128054815.1586-1-congthanh.ml.2509@gmail.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/spi/mcp251x.c |   36 ++++++++++++++++++++++++++++--------
 1 file changed, 28 insertions(+), 8 deletions(-)

--- a/drivers/net/can/spi/mcp251x.c
+++ b/drivers/net/can/spi/mcp251x.c
@@ -1054,6 +1054,18 @@ static void mcp251x_restart_work_handler
 	mutex_unlock(&priv->mcp_lock);
 }
 
+static void mcp251x_tx_echo(struct mcp251x_priv *priv)
+{
+	struct net_device *net = priv->net;
+
+	if (!priv->tx_busy)
+		return;
+
+	net->stats.tx_packets++;
+	net->stats.tx_bytes += can_get_echo_skb(net, 0, NULL);
+	priv->tx_busy = false;
+}
+
 static irqreturn_t mcp251x_can_ist(int irq, void *dev_id)
 {
 	struct mcp251x_priv *priv = dev_id;
@@ -1069,6 +1081,14 @@ static irqreturn_t mcp251x_can_ist(int i
 
 		mcp251x_read_2regs(spi, CANINTF, &intf, &eflag);
 
+		/* Return the echo of a completed transmission before the
+		 * frames received in this pass. Without RX timestamps their
+		 * bus order is unknown, but a reply to our frame, such as an
+		 * ISO-TP flow control frame, can only follow it.
+		 */
+		if (intf & CANINTF_TX)
+			mcp251x_tx_echo(priv);
+
 		/* receive buffer 0 */
 		if (intf & CANINTF_RX0IF) {
 			mcp251x_hw_rx(spi, 0);
@@ -1092,6 +1112,12 @@ static irqreturn_t mcp251x_can_ist(int i
 			}
 		}
 
+		/* Our frame may have completed while RXB0 was read, with the
+		 * reply rolled over into RXB1.
+		 */
+		if (intf & CANINTF_TX)
+			mcp251x_tx_echo(priv);
+
 		/* receive buffer 1 */
 		if (intf & CANINTF_RX1IF) {
 			mcp251x_hw_rx(spi, 1);
@@ -1183,15 +1209,9 @@ static irqreturn_t mcp251x_can_ist(int i
 		if (intf == 0)
 			break;
 
-		if (intf & CANINTF_TX) {
-			if (priv->tx_busy) {
-				net->stats.tx_packets++;
-				net->stats.tx_bytes += can_get_echo_skb(net, 0,
-									NULL);
-				priv->tx_busy = false;
-			}
+		/* the echo has already been returned above */
+		if (intf & CANINTF_TX)
 			netif_wake_queue(net);
-		}
 	}
 	mutex_unlock(&priv->mcp_lock);
 	return IRQ_HANDLED;


