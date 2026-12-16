Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434921;
	b=Vm8Q/+CBpoRRVfZDJ94/+cpBBQXFxmYC2sk8jT/E8tN4OzHgyNtIkCTeepyik6QG/IZA
	 /nfF9ScYJm4F1MNk8LqWipFBgcf670ABidwokfoUv8/fjpegDMvBgejxf3qUbWiQ8oqoh
	 Gw8wI5cF+zpJQU+DwndEl2CVbKcj8KvJI0MqushtCgRPha6VM7IwWZIbSFYk0AvTIZOHl
	 8NtnKd6RUtFK15ReT+Pk1PguHQVbCf6sLGUmK8u2Th72TRRBPth3Pb+i4BiU+AJ7TyPk5
	 nx2OiX5BWSRHMuydhKPE6VMQEgeLRjbf1aCYnWu132gIeoM7gC+L4+v6wLXsNBX1Y2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EgXQGK94kf+IuwWh3i9Z+udtXUrpoOyCy5Xt7eFNPiY=;
	b=P6MaRLox+lL/UfHas06RxfVDqqX3T+qLgOstz6TfRlFvFhDVwVuTXgu8ZmiHEMvnpJIr
	 S/4n5cXd66/nFlR9kYE6dlyQ5OX+Sxd9fqX5jUb4JnPE5FiyepRz3cAgKfe4Eom72fs4f
	 FrtL8R5YhLmQqyIDGi9mhYYoBuF/r+lGvOO8dL3dWysoMi99JDxp5yGWYliiZRKaDSvCT
	 RueYrIAQIJVK3NJOUZ0bzezhm1SVo4vizW8cKI4so43VzdM2cIUz4CI2ftGU/Wa9C9cau
	 vv8lUPgwku+ByIBr8e3uhnSTwcYRpysjHKOumkxA0CNh1LwEDNKb4AE0K18cIjpEFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QRrPxxXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D899606A31D;
	Wed, 16 Dec 2026 15:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QRrPxxXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADDC71F00936;
	Wed, 16 Dec 2026 15:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434921;
	bh=EgXQGK94kf+IuwWh3i9Z+udtXUrpoOyCy5Xt7eFNPiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QRrPxxXL4uE6JPMUrr0qDPJUAvpn1lhU/7yRH7n9SSIvBv5VjAch6y227J/wCrypU
	 6mqZ1VNQydif2xk/tUwqr+xhI4ZOVVBSKkEVCn5v+3d+DAvcUlE8Fa8kpFtRHBONev
	 t3QZ4mA8tpCPGcSjeqQVF6ZAlRJgJQwGBmj85un4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 7.3 0516/1124] can: j1939: do not pass a NULL skb to the socket layer
Date: Wed, 16 Dec 2026 15:44:17 +0100
Message-ID: <20261216145355.400092018@linuxfoundation.org>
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
@@ -1243,9 +1243,17 @@ static void j1939_session_completed(stru
 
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


