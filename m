Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910321;
	b=YwlTyaigyI1zs1GgLJFKV5MSPcaAvEh2wQO8Srt9ADEYnHuDQ9msX9rz8EYpH26UCRvw
	 lfHFc7m3kzOJAiGQoKkERNVbqS/Tch00u4t4IF/GXY4zui2oqWKhZZX8jWDIBfOZIW8n0
	 C/EMBdEz5aTGNPy7qjQnyzowaAAmnvjbTNo0ue5VLh/DxmJGSk3jWETz7XW5leAv2A0+6
	 OvXFLunHAHL9yrUDnzqTNZaG46+J6tFzqyUNxHi9g6GDY9bJb38IXwOF7t4bv/kwaO4HT
	 F8w0+YvGkL3YYVbNfyyIJUsH3JG+1czjUy1OIpUgQWV3SK8zQmi7qkxzGcJnEdbqEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mo19TmjRAiTnvN3sTTxrBPfug7H3JkHC1dHl/iGKRF8=;
	b=VlrSQfr/ttj+5iOD2MnFE4vobhE7Q5UBaTpoiu8WgMwRqXU/8hDH3lgl8aLznLqU0XKX
	 UgUe1MlN0AM9ai03rA08P7/D/vG1+/vM2Y9vWLFmohGA40MlbVWdompVhbjV0RIKSYjOl
	 0i5jYvngQ85T8sli87K69mataoIQgYY1nP6hRAIuBPmldFjK2xDDyq9HQkG0CThLlJ3jh
	 vXXk9hUvpOTwNRCUVR8SnHNvJHU7n1sTmnEuei+yVzZFKqCuPo0Uvz8WcTGm+gh3wbb0t
	 yRxIO5USZbABkjTfnS1ptfBXspzEoha34N5BfrzS3RJsyUCf4ws40PY/NINMoe3GPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vX6DfBFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC1B606A325;
	Thu, 10 Dec 2026 13:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vX6DfBFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1401F0092B;
	Thu, 10 Dec 2026 13:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910321;
	bh=mo19TmjRAiTnvN3sTTxrBPfug7H3JkHC1dHl/iGKRF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vX6DfBFaayoAwkhJ1y3ArQgM/l2eJnhC1My8FYx1vgL6B/bj9SP1PITXWLw+09124
	 xcR2rWC6YPcSFV1tNnAxoFmNzHOIfHxg0g74rOqRkWy7Kk8yPj7rn4iX8orAWWl0AO
	 Bh2SjgvgntWS5JsSJ7V5usEQxBGHGzlQMxSEr4CI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 070/509] net/tcp-ao: fix reset key lookup for IPv4 segments on IPv6 listeners
Date: Thu, 10 Dec 2026 14:33:37 +0100
Message-ID: <20261210134025.194531067@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit ef3e21c61baa74e39a49b75318bd4541562ec43f upstream.

tcp_ao_prepare_reset() looks up the key for a reset that is sent on
behalf of a listener by the address of the peer. It takes that address
from the IPv6 header whenever the listener is an AF_INET6 socket, also
when the segment is an IPv4 one that arrived on a dual-stack listener.
The address is then read from the middle of the IPv4 header, the key of
the peer is not found and the reset is not sent.

The v4-mapped check that follows does not help: it looks at
sk->sk_v6_daddr, which is the unspecified address for a listener, and
it runs after the address has been picked.

Take the family and the address from the protocol of the segment
instead of the family of the socket.

Fixes: 06b22ef29591 ("net/tcp: Wire TCP-AO to request sockets")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Acked-by: Dmitry Safonov <0x7f454c46@gmail.com>
Link: https://patch.msgid.link/20261123034047.56745-1-dennylin0707@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_ao.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/net/ipv4/tcp_ao.c
+++ b/net/ipv4/tcp_ao.c
@@ -799,8 +799,8 @@ int tcp_ao_prepare_reset(const struct so
 		return -ENOTCONN;
 
 	if ((1 << sk->sk_state) & (TCPF_LISTEN | TCPF_NEW_SYN_RECV)) {
-		unsigned int family = READ_ONCE(sk->sk_family);
 		union tcp_ao_addr *addr;
+		unsigned int family;
 		__be32 disn, sisn;
 
 		if (sk->sk_state == TCP_NEW_SYN_RECV) {
@@ -813,14 +813,14 @@ int tcp_ao_prepare_reset(const struct so
 			sisn = th->seq;
 			disn = 0;
 		}
-		if (IS_ENABLED(CONFIG_IPV6) && family == AF_INET6)
+		if (IS_ENABLED(CONFIG_IPV6) &&
+		    skb->protocol == htons(ETH_P_IPV6)) {
+			family = AF_INET6;
 			addr = (union tcp_md5_addr *)&ipv6_hdr(skb)->saddr;
-		else
-			addr = (union tcp_md5_addr *)&ip_hdr(skb)->saddr;
-#if IS_ENABLED(CONFIG_IPV6)
-		if (family == AF_INET6 && ipv6_addr_v4mapped(&sk->sk_v6_daddr))
+		} else {
 			family = AF_INET;
-#endif
+			addr = (union tcp_md5_addr *)&ip_hdr(skb)->saddr;
+		}
 
 		sk = sk_const_to_full_sk(sk);
 		ao_info = rcu_dereference(tcp_sk(sk)->ao_info);


