Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443389;
	b=QJsguW7n9I5qm0DpbNeAx0YfkmdUubYyG71qQ4Rm2rPYlD9/xb/H6IUt4gTzUFuCceoV
	 wYx8vsnCmlR2vO/IEqug0rdoTn4MOrIvlnLts92UKIgJLQmYurXOEGmp4v4Yv3gwoR04/
	 4THucm/9dtD/OQ8C2xZ7sexmnKKXDtPEcBW8rtQjAImwdqZCsSWwJfb46mwct/UILd9H2
	 dNvxXzatKdmLDZXZ1ge0DY7Ihiyuagm4s5KEyYdc3fFMi3Oj782Us+ZkKWXB3u5EmjsOG
	 M7HAZAHr6Vf6rTnPAH76BRvAFZmQCBhaxChe8SNoEf+/ESHxtJHSmthqi1Yjmks6NkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IpFAomPfGlFoRdOaSekv81PGxBUfhzhW+qmKwwEuJTY=;
	b=BQUz6olqE9LsR5/bsPzDmgtdc0FpHzsieFrkD1aPPIB2Lx5UTrYmjgoXUpaHUHdii0Vn
	 98lhlRkYNoCgWBijV0Q+VRajTfEtXY0LuLBiZ6qIymnW0hJtNkw4aXv+2mbgp4wG13Zu7
	 pVKz6C4j7XngAYu08x6+pWWjL8oXOyZDViqbUgz8jsML5Y2PFWvl/YAReFjiOaLJqDZkZ
	 bX7IOLVN89TlwSRdNMKmValygqqnr1nOBHJ8L3uArdmgKsy+N09zfx5pvGKBs8KVQzeyA
	 w9/enSsGwnBoAqbJL3ds0Y54iaLTXzmtQAPGWLMw0+K+tjSS9Q84JuXGgqMj6dAXCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TWP0vnZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B40606A31D;
	Wed, 16 Dec 2026 17:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TWP0vnZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA831F00936;
	Wed, 16 Dec 2026 17:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443388;
	bh=IpFAomPfGlFoRdOaSekv81PGxBUfhzhW+qmKwwEuJTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TWP0vnZ7vUyIan6RAoRotz7fM2VLziXckq67QPT4ncN43eUs3lBBVEA+61VSo4U9c
	 UjdR+JIkV6yYDesAjOL3tRjesRSaTmyb5qWx0XJbkDAYB3uXC6hVZd6dge+VbyeyG6
	 4N1GQ6mtbYwAUKN+8PowAf2HreLFlZhvozoHLuzI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.6 319/631] can: j1939: do not pass a NULL skb to the socket layer
Date: Wed, 16 Dec 2026 15:48:15 +0100
Message-ID: <20261216145302.580212726@linuxfoundation.org>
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

From: Piyus Kedia <piyus@iiitd.ac.in>

commit 0495e9b28d47d73bc8db82f646eb1b4c4ce1f890 upstream.

Check for a NULL skb in j1939_session_completed() and end the session
with EPROTO, so that sockets reading the error queue get an RX abort.
Print a rate-limited warning, because a peer can cause the missing skb.

A peer can send an ETP DPO at or beyond the end of the message.  When
the session completes after that, j1939_session_completed() finds no
skb and passes NULL to j1939_sk_recv(), which dereferences it.  The
dereference happens in the receive softirq, so it is fatal:

  BUG: KASAN: null-ptr-deref in j1939_sk_recv+0xd4/0x3c0
  Read of size 8 at addr 0000000000000018 by task repro/9528
   <IRQ>
   j1939_sk_recv+0xd4/0x3c0
   j1939_xtp_rx_eoma+0x207/0x300
   j1939_tp_recv+0x64c/0xa10
   j1939_can_recv+0x51a/0x640
   can_receive+0x19e/0x2a0
   __netif_receive_skb+0x120/0x270
   process_backlog+0x427/0xd50
   net_rx_action+0x3f7/0x870
   handle_softirqs+0x1e5/0x6a0
   </IRQ>
   netif_rx+0x89/0xa0
   can_send+0x71f/0x7e0
   raw_sendmsg+0x9ed/0xab0
  Kernel panic - not syncing: Fatal exception in interrupt

This is only a mitigation, and it leaves the transport protocol alone
on purpose.  The DPO is still not checked when it arrives, and no abort
frame is sent to the peer.  Those checks need further changes in the
session code, so they follow as their own patch once this one is in.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.  Measured on current net.git main
with KASAN and kasan_multi_shot=1, over one vcan pair, with the same
reproducer each time: without this patch the report above and the panic;
with it no report and no panic, and the new warning fires once per round
of the reproducer, so the path is still being reached and is now handled.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Suggested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: stable@vger.kernel.org
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Link: https://patch.msgid.link/20261201-ore-j1939-fixes-2026-11-30-v1-1-a40cb7bf9569@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/can/j1939/transport.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1227,9 +1227,17 @@ static void j1939_session_completed(stru
 
 	if (!session->transmission) {
 		se_skb = j1939_session_skb_get(session);
-		/* distribute among j1939 receivers */
-		j1939_sk_recv(session->priv, se_skb);
-		consume_skb(se_skb);
+		if (!se_skb) {
+			if (net_ratelimit())
+				netdev_warn(session->priv->ndev,
+					    "%s: 0x%p: no skb found for completed session\n",
+					    __func__, session);
+			session->err = EPROTO;
+		} else {
+			/* distribute among j1939 receivers */
+			j1939_sk_recv(session->priv, se_skb);
+			consume_skb(se_skb);
+		}
 	}
 
 	j1939_session_deactivate_activate_next(session);


