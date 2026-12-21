Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869247;
	b=xhTLODdYEMKv2i9X/YTfc95QY01Gix8OdvkaVJzkwxxfCm11JDEXmkck5s0tNB+lFrcs
	 86vNBbeLr+vnwhb2dXVVrkDsL//Zpv88SUmK8SK8fcErf2CBprIAKvQcCP8ul4SJPX9H3
	 9G0aJlDLxmniEk0n3BNOd2qujNdQwlgFBtK4bYZppJRRmELpwKzB8It1YxRzwOdPXrn6h
	 ec7TVdk+AsY/BNSDqq9jdsW0nNlovvVq9afeh6u5hrV8OWC73EInMjUMQm6DhJqIXqun8
	 dEKCsVixPzVpbxLlunWKTfHJtGRRF/5YdQic61Lws/4MytdrpIDDEnggxETrOodTlpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NWs+eHph6SLt6ZSNOhwROiq6UJxA+tKLHxJVGkr2Yc0=;
	b=TZcrB78d35BsXetSdwnLGvEcUXaFQL1l3zgyp3OAzYF+KtFO+TRN65RQJSvYrUpq76L7
	 xmf7P4gRu0CMij5G9wLekmD7A8DFbdOirwX4uNwp/7JTn6vC6XHU0rD5qQGpy9yDN7S2p
	 qF3Vg0jOy+aTZUecyFArD4oUvfqfatk0T8V2vun15F1XI4KftCAP8hq3m35sgPtsYRGNL
	 T++JYjs28Q6aKvXAxZjL7h+JBgAiraPOvvcLuwOHkomMvycLuuqg+RqBm664fxML+ud2u
	 2lbeMW6A34sa7zcSA5krEnbRAsRUf+xByoLLn+yMqeO5J9jpq+yCMTOVoVJTbclGwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xee3yjHC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5156A606A31A;
	Mon, 21 Dec 2026 16:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xee3yjHC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B991F000D9;
	Mon, 21 Dec 2026 16:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869247;
	bh=NWs+eHph6SLt6ZSNOhwROiq6UJxA+tKLHxJVGkr2Yc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xee3yjHCpRQ6ykk6cygGh5r2m1dumEsHBuaH1pu6joJXW3tz68dq+lh9AiLP4XqcO
	 dtPSU+GydVJNJLkqaTATnpDYK/M4IKngp5rTF8iEhSBsVRe4tbHAohwVyw43hbmNlh
	 Ehxe6s9VtHkZiLK8Axkab9cbCnlyHlODgP3PsFT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 275/359] net: gso: count the SCTP header of encapsulated SCTP GSO packets
Date: Mon, 21 Dec 2026 16:52:55 +0100
Message-ID: <20261221155112.437359453@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Julius Bairaktaris <julius@bairaktaris.de>

[ Upstream commit e5058a30a2464eb3a06fb4a3623b373427058f69 ]

skb_gso_transport_seglen() adds the SCTP common header for an SCTP GSO
packet only in its unencapsulated branch. SCTP over UDP (RFC 6951)
sends its GSO packets encapsulated: sctp_v4_xmit() and sctp_v6_xmit()
add SKB_GSO_UDP_TUNNEL_CSUM and set skb->encapsulation and the inner
transport header at the SCTP header. The encapsulated branch then
counts only the outer UDP header, and skb_gso_size_check() adds the
length of each frag_list member, which holds the chunks of one segment:
every segment is counted 12 bytes short. The MTU checks of ip_forward(),
ip6_forward(), ip_finish_output_gso() and ip6_finish_output_gso() then
let segments that exceed the MTU by up to 12 bytes leave whole.

Add the SCTP header in the encapsulated branch as well.

An SCTP association over UDP with a 1500-byte path MTU, forwarded by a
router whose egress has a 1496-byte MTU (QEMU, network namespaces): on
net the router hands the egress 20 (IPv4) and 28 (IPv6) GSO packets
with segments of up to 1500 bytes, in each of 2 runs; with this change
none, and it counts the packets it refuses in FragFails and
Ip6InTooBigErrors (5 runs, one with KASAN).

The missing case was pointed out by the Sashiko review of the inner
UDP header fix.

Fixes: 600af7fd809a ("sctp: support for sending packet over udp4 sock")
Fixes: 259db53ba593 ("sctp: support for sending packet over udp6 sock")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/ff8be6c888c6a45940d53ea4cd241583abeefe60.1796548830.git.julius@bairaktaris.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index 1d573f2f73386..13c525f4b3b2f 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -154,6 +154,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 			thlen += inner_tcp_hdrlen(skb);
 		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
 			thlen += sizeof(struct udphdr);
+		else if (unlikely(skb_is_gso_sctp(skb)))
+			thlen += sizeof(struct sctphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0



