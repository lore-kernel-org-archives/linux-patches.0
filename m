Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438717;
	b=2mlS++APz9fMtfoHXRCrHONYXnzUikT9UVvRwZxPhrVisZ0y6Tsvj3RVZvGff1+lgMhD
	 b7idkgezRSnRlcthKXxU8PVXS/J/ZrVsaFDvl44sU6PFXZbdSoEB7REQJ7zY5mh+Nh1vg
	 42XlCUFe9eFrW7XhEltZkOWUuHHq9hjExRu/JyDx+ps2zf9wjTzHB0DU5ebc69YdHvNUv
	 hJCB1cZwy6W52z7q3Yyc7mfviY9T77mtr054A+uvWj4zOwA4JgeHzuqsYG/qstJ8Rjuo4
	 v87QpPOqiyx+dyeeVWgPBddfGaSHRr1SCvSNaJ5LvkRrjBNYtxutuC8ofuqmfrAD+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3jO2+KoLIze5wf+AzKy12C5LFRlSMr3FaUqeJaG12I=;
	b=Qd+2ZT+6xogGb92+ON17r31P2251KxFyb2CaPSMluvyfteD6XmrbO/e1nn0nAJaAzPsG
	 UUxRDrYtSXPgEJ7hHcxJjiR7Jivov6YjOH1aHyLUq7J0+99gx8UWchzqKrmKHzWGxl0fS
	 0LvpHd8w0vonERhu6J5Eob6MWwkvt3dozINkm/uyZbK64fNkPuYb9JgVaywdu/8kNU+sf
	 hiXG7IuE0Pl2aXy4ZKvSW1xy6/pZ+w3s60oW6tjwYXUWEwHA11IilamV1XjFrrdGBoOag
	 eopfDsG9dh/+dCl7ayY/EamFG7xINmcIXhTlvtrEyktw0+VQVSIGNkyx96sfGZvhlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pUp4SLvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AB7606A31D;
	Wed, 16 Dec 2026 16:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pUp4SLvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8AA71F01570;
	Wed, 16 Dec 2026 16:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438717;
	bh=I3jO2+KoLIze5wf+AzKy12C5LFRlSMr3FaUqeJaG12I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pUp4SLvfZMpRuMbQt0QqI+bHIxOo2EYc737OleIbx67dHRwdraJ/E3MNA2f6iCDSs
	 BF6fSY+xqb45r2lOQPwKPBsarn5NCmx9N0WDFVozKJ8jMiUtDAc3WYTU6+63U2Y+Bi
	 ve6R73sfQaJSPT+IR/eKvdUuIBrdvCwayjWEGNZo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.18 443/986] can: j1939: do not pass a NULL skb to the socket layer
Date: Wed, 16 Dec 2026 15:45:02 +0100
Message-ID: <20261216145339.719355743@linuxfoundation.org>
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


