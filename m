Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434910;
	b=ynq9+bYu8zi0hZ0xJaC4riskCBMTRfDq4RH2tSq9FP0bymuSaKInTLF8yyLWbWZtBIZM
	 addGXe226JInrz+ztYQyx81azMIkBFIS5X7OH3G4ZmrKrjvV/G97m8rkzY0A0kRGbzTKD
	 fB3fCt9MvuSP3haNqxaiW6R9Y7sJsZ2x0WWVvMakm6ExIM03SWKRKPSyOjGOfyQK3XONc
	 in7meHD7M6IkZvG7tZ4V6RHsqka99SXHzjGA3cPXO53p/Qdwc4gJ5naVpmyqbSwuonhnX
	 5+LaDDAuZU8Qj1ZbEord8tChva/db4/JYqkclK/p3Lsi+0G7eEJ+FgmsWrx6c9q8DXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MHz79fjL1IJLq2fQpkiUZYNlZwoqoZj1OgO/pnNxG4U=;
	b=ISjNpA1HgXz5woIRkZDC2XwhIuoyuOQclDujCss+AQiyoeSZa1LQ3Npl59gfIl8Uz6Kw
	 CJky03/g+nHUxoq4j214STF0gcwgFDzRzjaOv4aRdvwOrtzHnehJ+JJXuXl/sMW2t9khr
	 5NWpT0atnk6MP0IUJEHurNIuHdgHBzFB4Axnf1hTLBdZ1wDj6BhCStafYVAV433mQ4NG+
	 /SeO08FMu2JC3F/rtNP2hWf3bIunZ2OFivaN+72Jb7+N98Q4AvO7rhCB8sALZyKQ3q2p/
	 EUbKgnSAtjmhwLNmlS6jTggrwJ/cMtpkTt+rluSAHNGWPdxBxzmIgmqhbPJS0xLJibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="f5Gu/8li";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3271F606A31D;
	Wed, 16 Dec 2026 15:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f5Gu/8li
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801BC1F00936;
	Wed, 16 Dec 2026 15:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434910;
	bh=MHz79fjL1IJLq2fQpkiUZYNlZwoqoZj1OgO/pnNxG4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f5Gu/8liU8HJzk83OdqfcHxRZOLzBg7/iqIAg8eW3FFhfhiFh47tQ6tZqjcZbVxC5
	 9fuaiKEPi2nCwzKaNJFO84Dt9x3JcRD+ViwkKoKLSxA55CAbJo8ekDY8xxJ1UdagL/
	 0DwSMhZrGeMNHUHxR9SyQt7ToT3/2BUHwwSxQ8W4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 7.3 0512/1124] can: isotp: reject socket options while a transfer is active
Date: Wed, 16 Dec 2026 15:44:13 +0100
Message-ID: <20261216145355.302600855@linuxfoundation.org>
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
@@ -1128,8 +1128,8 @@ static int isotp_sendmsg(struct socket *
 	struct can_skb_ext *csx;
 	struct net_device *dev;
 	struct canfd_frame *cf;
-	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
-	int wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+	int ae;
+	int wait_tx_done;
 	s64 hrtimer_sec = ISOTP_ECHO_TIMEOUT;
 	struct hrtimer *tx_hrt = &so->echotimer;
 	u32 new_state = ISOTP_SENDING;
@@ -1188,6 +1188,10 @@ static int isotp_sendmsg(struct socket *
 		goto err_out_drop;
 	}
 
+	/* read the options after the claim of the transfer */
+	ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
+	wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+
 	/* PDU size > default => try max_pdu_size */
 	if (size > so->tx.buflen && so->tx.buflen < max_pdu_size) {
 		u8 *newbuf = kmalloc(max_pdu_size, GFP_KERNEL);
@@ -1726,6 +1730,14 @@ static int isotp_setsockopt_locked(struc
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


