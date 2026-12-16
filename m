Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441357;
	b=0YCv8qymfsU/QB8yM+/WF7LsKvye7mzjD4rLK6DDF8AlmR+bs1tKUBEXhpFwaMWUgvpc
	 3bSImnHnn8gaDcQjJqSgC2MlfEv4uirAVV9d5+6PziueUwVBllscVX9LCJEa7Tek5EzGP
	 affVD0JgGX2RQCoIjcBAUEyE9/FzrvFg5InJwdF48GuopBoYTK+iBu9Km2ohYZZf6HEB6
	 WD0GCwlE27fsW+1SxnKuJrFcgzcOyh9jI5Xpjdp9pbmj8FzP4Z49Jy3qdH/+MzryL+GHC
	 PBN5PDdDcejBEzsoVGIgjDPbh0hTfAljukR6emHs476YxzLn0G8lCQTItrhvncblKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZTEPOC6/ua6lgdk11NHvdQuQWb+NfTTDbeVRzmOkbSc=;
	b=3cht8SsRJjoth5TdwtfPYaVmn8fXL54wC6ODka4JhT4JdHqv5j9h4OA7YGkjKGq1wyNc
	 pcX2HKXBNIF6cMJRTl8BXtqc/T4mFRTnyMAo1UBDw3MKQQ1qKcHoLoVJEIckigYhZYcRY
	 YelYGfLk6Pzvd4n9p8XiIpumcs43gjH6cohfXjx+a2W/Ha4HLgPqVM8G4lLa3r4urFL8K
	 9+A7AgouktXB7DUjZlHEDKm7eU27ZjXwSK/i9+beX9dRv7P+WWl4E6UFP+3DMhsDg8x8T
	 CmqlmyKTLXZ6EZskTFwLGn8ITZCbejTrU2cP4t6I9VGJ1/CE182i3Q7oTPHqpfHJD6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eA+IZUvd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB53606A31D;
	Wed, 16 Dec 2026 17:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eA+IZUvd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31141F00936;
	Wed, 16 Dec 2026 17:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441357;
	bh=ZTEPOC6/ua6lgdk11NHvdQuQWb+NfTTDbeVRzmOkbSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eA+IZUvdC1GtVrF4H5XQ5s9v82v1YO/mGtTd//DnF98GewAY2NLwKT13JMY6euAED
	 ndK9Fyg7GHSEqRTFNavC7ensMjjIBCBZ/TN3q/WvIaDHcf9BWkKbuBlHTFun3ME7r6
	 wJtt7QBqvgcvexa1ua26lIX3bcEvosFNvnIkao0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.12 396/747] can: j1939: do not pass a NULL skb to the socket layer
Date: Wed, 16 Dec 2026 15:47:46 +0100
Message-ID: <20261216145316.725954785@linuxfoundation.org>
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


