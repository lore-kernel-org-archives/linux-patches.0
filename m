Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438642;
	b=b88FQUZW3sQbuxHMucw6xCvG0FkSHjhsXmD8N5WVLdyfD6eNcWE8Uk3ly0YYruDDkf27
	 9+2JosaPoHMZD9RUoSu1xaPNiSx2AwRgxKC4PdthHzhCptpKNvzF44/KGZf+ZjkRVx3+W
	 beLhnu2CmVp17eiw4Frbkg31jArMV5bum4vZyWavoGPpo2pmp+C3WMv0Gzld8vYE3NuW3
	 6l3mz1KXvpwwj9nPXUneRjmf/8QcLlRNP74IFrKHBYN121eBxuyVKEk3Zj8rtBvo4llBM
	 av7AfN3AT9BIdhd85mblbYf1cB+mnsBsZutk+vh5lp0AzriI/2wKFC8C6X1eKJoCPxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3DXLlhpOgcVW7OhTcQdhSJrpaueTFT4pd5GqGIK89Fs=;
	b=dbPOlOLdnfnBhcq/4kCI575YfrI73q3t7+W7Qu+cHSX+YD/JCpehosy1jyh6aWB0TEhz
	 k0e1ttcn5emwUCciOZ5XHXj1UYVPUtuj9npJ+YA00J6dzb38Tusa1EFuNPQgqXK4nV7PZ
	 d7tOD1bPMOs/BKWccWXCDKlP62jtf9kbGrqQAfSvmOzdqqj+d0GOaVZC5AxysMo5MM1U1
	 X2AHiCu6vYZ9IMpkgUyHSwhp0pZfUHvFdBESLDyVYF6OXTCufIGUbpmmvKYWcIxf6gHsa
	 Ev35Vql/0n8xVAihOGGecRA6k9khQ9fUDbaJw0FiF6jZGzgiUYOsjFxw6mHPZYt04Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="dbK/MUC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC9E606A320;
	Wed, 16 Dec 2026 16:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dbK/MUC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875341F01562;
	Wed, 16 Dec 2026 16:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438641;
	bh=3DXLlhpOgcVW7OhTcQdhSJrpaueTFT4pd5GqGIK89Fs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dbK/MUC/vEam2YG4Q6yql76PT+pgX1PWf6of0oBFf7bUGEtkiwK1ARTVGX8j1soVJ
	 smCI/nR8em2LlTpltU5SbiPHb5m+FeIRmNgSm+4tsU9P952rZGn4HqxT7swZlrLlyH
	 LS2PzSI7nRe2lmPt8AvqRsTiIYdM5ufpxdzBQL2Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 415/986] ipv4: icmp: dont quote decrypted payload in icmp errors
Date: Wed, 16 Dec 2026 15:44:34 +0100
Message-ID: <20261216145339.096639068@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Todd Freed <toddfreed@meta.com>

commit 098c4ae912cd1e6fcb10d3df4cfd685272ffad6a upstream.

An ICMP error quotes as much of the invoking packet as fits in 576
bytes. If the device had decrypted the packet (as indicated by
skb->decrypted), then the ICMP error is sending part of it back out onto
the network in cleartext.

The two offloads encrypt different parts of the packet:

- kTLS encrypts the TCP payload. The TCP header is in the clear on the
  wire, so a quote of the IP header and the TCP header, without the
  payload, would be fine.

- PSP encryption also covers the TCP header. The quote could include
  just the IP header, but then that's not really useful. Linux receivers
  want to look at the L4 layer on the quoted packet to look up the
  related flow, so such a truncated ICMP error packet is just dropped
  (icmp_socket_deliver()).

A decrypted PSP skb carries SKB_EXT_PSP, so the two could be told apart,
and an error about a kTLS skb could still quote up to the TCP header.
But then whether the TCP header of a PSP packet goes out in cleartext
would depend on the extension not being lost anywhere between the
device and here, while skb->decrypted is what the device itself set. So
don't send an error about a received decrypted skb at all.

On Tx, skb->decrypted is also set. An error about a locally originated
skb (skb_iif is 0) is sent in full as before, if it is routed to a local
address (RTCF_LOCAL on the route to the packet's source address).

iptables REJECT, and nft reject in the ip and inet families, send their
ICMP error with icmp_send(), through nf_send_unreach(). So now, a
received packet which the device decrypted, and which hits such a reject
rule in the PREROUTING, INPUT or FORWARD chain, or in an inet ingress
chain, is dropped without a reply, like a drop rule. nft reject in the
netdev and bridge families builds its own error
(nf_reject_skb_v4_unreach()); a separate nf patch applies the same rule
there.

Packets which weren't decrypted are rejected as before, and so are
locally originated ones in the OUTPUT chain, if the error goes to a
local address as above.

The next patch does the same for ICMPv6.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261023234640.1459291-1-toddfreed%40meta.com
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Suggested-by: Björn Töpel <bjorn@kernel.org>
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-5-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/icmp.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/net/ipv4/icmp.c
+++ b/net/ipv4/icmp.c
@@ -787,6 +787,18 @@ void __icmp_send(struct sk_buff *skb_in,
 	if (IS_ERR(rt))
 		goto out_unlock;
 
+	/* Don't send parts of a decrypted skb onto the network. A received skb
+	 * was decrypted by the device, and the transport header may have been
+	 * encrypted. The different offloads can't be distinguished in all cases
+	 * so simply don't send the error.
+	 *
+	 * A locally originated skb to be encrypted may be quoted if its source
+	 * address (target of the error) is local.
+	 */
+	if (unlikely(skb_is_decrypted(skb_in)) &&
+	    (skb_in->skb_iif || !(rt->rt_flags & RTCF_LOCAL)))
+		goto ende;
+
 	/* peer icmp_ratelimit */
 	if (!icmpv4_xrlim_allow(net, rt, &fl4, type, code, apply_ratelimit))
 		goto ende;


