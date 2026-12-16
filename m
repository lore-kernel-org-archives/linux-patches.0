Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443245;
	b=cn2UK89Y9QjWOlViYLuEzLzbMRZmTaeW17ZWc54UJKGSW4V4SgD4KI/JOgyHOjxf6Fyi
	 oaHZ48kjg2vUTbnR0hKU3gg7Rd/0to6d64t44gPLJGLkEtWVbdjISoftTSLglCRhzlIqW
	 Qe8cIHAfE4toT9NQ7hL32O2rX2kEOkIdeI7ti0RspqTv0Urm11d6+IYTxWBTj6Una0Kc0
	 vgbX+LvBjTBlXP0XjDe6+k7KPdbBo08Ew54JG3DWsdOM27TIyG806mfiVYrAPgBcObvEh
	 O8UKYdlF+zc7sn3Kfrp5dzJPUY4U6ye69K++4rv15bzTl5qCxbrTXHhDu/dP06J91Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JfLi/lLvQ/HxWHKEPzNNAbuhM96SzzunE68Pb7iGWVI=;
	b=sUy2Ht3tmn17EEQLyrnmbM9wuORjMwQOI/JynR7LkbOZ6qtQWjpy1F70IHOgrGcCj85U
	 Hof/rWmWyo9dLQTiCy3JDDtBTs6M3uWD5a2TPhg6c8fq9bzYrTElhzuNCwP1qxMQL1vr3
	 K7xxKIc1BRjFG7zoRRfwlpNkJh3Wheoftxch4iFBJ2vYg+vYRfv0kuHwoMOHPK05+3YPu
	 t/jb6VEHRg1V/DdTzRpo8Dut2Tyb3y/XMP18QqW50xuQuqGYVcGXGPXIjKhurWrq/qK65
	 5YHD7EA4Gkw6bDCPwtocd+7gRaoQeCgY+ifUrH8Q9m2TAmB/CPlaCsi8sywQuCjqWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l5Hzsd8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59302606A320;
	Wed, 16 Dec 2026 17:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l5Hzsd8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72621F00936;
	Wed, 16 Dec 2026 17:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443245;
	bh=JfLi/lLvQ/HxWHKEPzNNAbuhM96SzzunE68Pb7iGWVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l5Hzsd8minVslWcBm8BULb0sio09nKjV29OcmyV79Go6EY4SOTIXB8pGGdbyJDHU4
	 skLJw2ZEvpBuTD2TcPE04sCmee9DeSCdhPIMXD04WeiVKM1+H3W6URw5iY5qtdvT18
	 PJSO7aJ7Qz0O9015/t46Uiac14TWWr3/bfKe//ow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.6 316/631] can: isotp: reject socket options while a transfer is active
Date: Wed, 16 Dec 2026 15:48:12 +0100
Message-ID: <20261216145302.445415116@linuxfoundation.org>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

commit da0eaf6fd9bba61000508a4f84127e7c63b92861 upstream.

isotp_setsockopt_locked() only checks so->bound before it changes the
CAN_ISOTP socket options. When the bound CAN device is unregistered,
isotp_notify() clears so->bound, but a transmission or reception that
is already in progress is not stopped and may still be draining.

isotp_sendmsg() claims so->tx.state and rechecks so->bound. After that
it can block in sock_alloc_send_skb(), while the device is unregistered
and so->bound is cleared. A concurrent setsockopt() can then change
so->opt, so->ll and so->tx.ll_dl, before isotp_sendmsg() reads so->ll.mtu
and so->tx.ll_dl again to build the CAN frame for the skb that has been
allocated with the former so->ll.mtu.

isotp_bind() already rejects a new binding while so->tx.state or
so->rx.state are not ISOTP_IDLE for the same reason. Add this check to
isotp_setsockopt_locked() and return -EAGAIN, so the socket options can
only be changed when no transfer is active. As the transmission and
the reception always end by their timeouts at the latest, this state
is only temporary.

isotp_sendmsg() reads the CAN_ISOTP_EXTEND_ADDR and
CAN_ISOTP_WAIT_TX_DONE flags at its beginning, before the transfer is
claimed. Read them after the claim and the so->bound recheck instead,
so that all socket options used by isotp_sendmsg() are covered by this
check.

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d1d3ef49-c24e-4f3a-91ce-20f8fb222684
Cc: stable@vger.kernel.org
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-7-f6b84f5257b1@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/can/isotp.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1106,8 +1106,8 @@ static int isotp_sendmsg(struct socket *
 	struct sk_buff *skb;
 	struct net_device *dev;
 	struct canfd_frame *cf;
-	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
-	int wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+	int ae;
+	int wait_tx_done;
 	s64 hrtimer_sec = ISOTP_ECHO_TIMEOUT;
 	struct hrtimer *tx_hrt = &so->echotimer;
 	u32 new_state = ISOTP_SENDING;
@@ -1166,6 +1166,10 @@ static int isotp_sendmsg(struct socket *
 		goto err_out_drop;
 	}
 
+	/* read the options after the claim of the transfer */
+	ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
+	wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+
 	/* PDU size > default => try max_pdu_size */
 	if (size > so->tx.buflen && so->tx.buflen < max_pdu_size) {
 		u8 *newbuf = kmalloc(max_pdu_size, GFP_KERNEL);
@@ -1696,6 +1700,14 @@ static int isotp_setsockopt_locked(struc
 	if (so->bound)
 		return -EISCONN;
 
+	/* A transmission or reception that outlived a previous binding
+	 * (unbound by NETDEV_UNREGISTER) may still be draining and uses the
+	 * socket options, see isotp_bind().
+	 */
+	if (READ_ONCE(so->tx.state) != ISOTP_IDLE ||
+	    READ_ONCE(so->rx.state) != ISOTP_IDLE)
+		return -EAGAIN;
+
 	switch (optname) {
 	case CAN_ISOTP_OPTS:
 		memcpy(&so->opt, val, sizeof(so->opt));


