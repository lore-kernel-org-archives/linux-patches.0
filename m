Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914196;
	b=VkuvUNehE8o1xv1Jn4SQclJNDsGQ6oghImak/TN6mvXF5Cet7daISzs4EIsp7IrMB2OD
	 EdiONZl8o29vdFj+fyOt3jUi0Tr8XQugcNQhxg6Y/LWmFa/2Z0yFst/pzqnXUDNLJtGCZ
	 trcXs3V7oUFfXiuMRwcAlzTRxP1VrzwI7Vwkp2nmGOC1WMJyxTOqzmvFyh7X9kl/RhJ0Z
	 Yy+mdbudyhSirJsu0+WTSJ4Em62wuHaJIdkIkvbx2GF8KwzDScmH9SHN0avtwAXH8hq+v
	 j+tdtlg3jnWjdvjEaXTpDlFx/sCPumgYZwk8i+okrXn261d6G0hqlFuSTo9Zj5WYxdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WbaV0zlzQ5o35x01veiCCLHrHgOpL4j263EgbUy/KGE=;
	b=KUbeUC0c+JUcCI//uuPzy6w92VtvRMjBGqLycr90luFAsnpGXC73ZNmM61KBMI96yrtv
	 Bis5Cr76O2GHUt8qNbcP3TjM9SrPi0Yzgu1iLD35po49R6pP4QxWiZXnyhK99hLQHscpe
	 3oxVIjINdTxqlsZRmYGEOLtNjsZdP/RNQ44JpozudBabdJy1M6QFqo1Oo+ZHmFTRAAmNl
	 VjQaXwZbeHbC5QTkThdAIodM42ydHKByftfHKVltNUI591oOkPYuucnSwSsCHnL5Uhhma
	 eM6WmiXlrERo6YRdxAGOIxBbsENrgS1SYgMFV9MAcZyp/A6kpaKeMRovfvVQAT/mfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XEbw9+w7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB601606A33E;
	Thu, 10 Dec 2026 14:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XEbw9+w7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CFCF1F0092B;
	Thu, 10 Dec 2026 14:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914195;
	bh=WbaV0zlzQ5o35x01veiCCLHrHgOpL4j263EgbUy/KGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XEbw9+w70DUBbR0e5WdDwoedlExGBnCwpAE1CYMrjRz699/QBEoxalJxzeK0S4T8e
	 C5JXxVJ3hmaqNkEN6BLpU2rilsvcxs103Q2cbipceI1pxhmJxST/nM7sGZhwimzERD
	 qHPqxzhF78KdQz9i/LDCWxDipFRPM6gUnqKvF6e0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 143/592] net/tcp-ao: fix reset key lookup for IPv4 segments on IPv6 listeners
Date: Thu, 10 Dec 2026 14:33:34 +0100
Message-ID: <20261210134036.086650606@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -743,8 +743,8 @@ int tcp_ao_prepare_reset(const struct so
 		return -ENOTCONN;
 
 	if ((1 << sk->sk_state) & (TCPF_LISTEN | TCPF_NEW_SYN_RECV)) {
-		unsigned int family = READ_ONCE(sk->sk_family);
 		union tcp_ao_addr *addr;
+		unsigned int family;
 		__be32 disn, sisn;
 
 		if (sk->sk_state == TCP_NEW_SYN_RECV) {
@@ -757,14 +757,14 @@ int tcp_ao_prepare_reset(const struct so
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


