Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911362;
	b=EcW1Z/6BsItGU55cGkJQUOlIqMhA/N3m36i+te0jBQ/8jfoRnioanK+3OUjMfuMGvr5+
	 OBoaKPfLfA5SnPVBu9YAeYBDg7CG09tnXP0so+ew5fecsbM7o3Ch1MJpjn5/5Fup0G5Ho
	 itdl3Y59eNLWwpM4jRqjTcoXWpEFboKfmqG/Urh5WIln07A1LLiiN8RA3OHD3Ufrpjqbd
	 NF5N9RL/gU72JaiEb6choPxWj3bxgDJVu0Jva5566RxZzpJEAlfIlB4VXyZxhZmQSEla2
	 LLLqUzPNIl3IPOw2CNCVTeYCEdNVloky29ZzVXvApGLyEAyfjyFtzplDKvaA9yH2r7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TTfKpfHmyKHHlEWKa2+1qHooIPKG3//QaaDRSwV5or0=;
	b=VJamiVNMcGG2ZSdOoD7Qo+Y5KxsgEE2Gdy67hkjafMOI83BkuqQwzirWIfYNY239RxqX
	 wwLHxXY4BfKIT5F/i6YWu0pNSJrMSWgdcISFqD1tNnfRqTIP883KcNBumEsFV2zL4+K5H
	 BcCPaVVfMOKP9wusgeBeCeMQgdjbSIopDidMVHK2ILVohGHPuJeu+SKWEJg4siQEsm/6y
	 7Z6txstaqjMcWMBrwbFEdKMfus49phX+fTXy3NIiRIhz5L0Zq18PI+sw5Gh9JogTSCrp5
	 0s30MPTfp4gM/18w5/b9Veup2UGfzEwVApG6Q8+/8qtJZJ1Vmk4tYMyPLH3VjDbDJnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xxWHeEdf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CFD606A32D;
	Thu, 10 Dec 2026 14:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xxWHeEdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADC61F00A12;
	Thu, 10 Dec 2026 14:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911362;
	bh=TTfKpfHmyKHHlEWKa2+1qHooIPKG3//QaaDRSwV5or0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xxWHeEdfleKkoM5BZXq3cwugovHl3KH/KrqlrLLJ4DwevIT3haC6qFMMon7FTqiRe
	 vOJGmo2LIm7XFl0gnms4x60ehby6K6yoYOp6KX/28OFbi3fFoXLPDyJjg5D/3JKKs7
	 MOzLx3/2N9Igp74Qyi4cghWQYUM/z1mh3jRiKml8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zihan Xi <zihanx@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 7.3 438/509] xfrm: espintcp: select receive path by skb protocol
Date: Thu, 10 Dec 2026 14:39:45 +0100
Message-ID: <20261210134034.962184711@linuxfoundation.org>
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

From: Zihan Xi <zihanx@nebusec.ai>

commit 2803867cf3defa294710088a4663b434e12b5e93 upstream.

An IPv6 socket can accept an IPv4 connection through a v4-mapped
address. Such a socket still receives IPv4 skbs, but espintcp selected
the XFRM receive path from the socket family.

Use the skb protocol when selecting the receive path so IPv4 packets are
not passed to the IPv6 XFRM parser.

Fixes: 26333c37fc28 ("xfrm: add IPv6 support for espintcp")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/espintcp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -48,7 +48,7 @@ static void handle_esp(struct sk_buff *s
 	}
 	local_bh_disable();
 #if IS_ENABLED(CONFIG_IPV6)
-	if (sk->sk_family == AF_INET6)
+	if (skb->protocol == htons(ETH_P_IPV6))
 		xfrm6_rcv_encap(skb, IPPROTO_ESP, 0, TCP_ENCAP_ESPINTCP);
 	else
 #endif


