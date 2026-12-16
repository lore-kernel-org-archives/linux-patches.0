Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436706;
	b=SvKg1dQ6h5oz4rt8XVvjwcX8sa2JUkvk1VfdPyovYPKYUluMTy/jAsjaiPj1DyM35DKk
	 M1w0r0H7BsOj1m6aeVIQ2nJ1qhFfNr6UG8dSvfzBT1AZdQc+eI7RZM3hegvRD0y/R4WfD
	 84p/tJyqaVz26Py8hpM/0W9nY6ZhmDu6aQSN+YUyiJgRgGLLRiUsC6LucyRlhc3Nrpxr0
	 Ywlk4JESN/NpJHKY8zNoPoEg6OW7KpreDHLfmhfzouTk/fxbvvuWWhgDK+4q/sbq8+WHz
	 /Hamf12pYncCgp1M52f3boT+Z7jATzpxyjASV/cj9qmMKonX0IiiZkUkTgqK3HGFRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QbxEbKqN+nvbzN/b/VsVAts3wgeFxc3yiy1WYK/Vtno=;
	b=bTo235lwQPW2ISvbt76cTeZ0cEllbOhJ0i/soqKPKHFmsK/0w1wJVoI+cJbnGH6e6mhg
	 +fd9phzVW1IijynOdECqL/gvctl+GtNvqUoW0PVOhgODWpSqx17dVNyLIAXgw/QW/fiT6
	 lbWxcqlZKCqTuOqbnieuIQwYg6ghw54OlJruno7FhoSjUuvX5UTKUg9QeOC3dFdrpay1z
	 jfoAjXEz5Q/JWpcwfcv28WcTI/qW/+o96ZicOeaxD2ZKJ8m/LE+5xg/TC01OAnCIQt3vk
	 7lUQAWYjKfwav487l356eJaR/YkIWT96WbEhfiAW3V3at2g+Om+c+y1Pb9Xk5gS009Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TUoiClgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F08606A320;
	Wed, 16 Dec 2026 15:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TUoiClgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04621F01562;
	Wed, 16 Dec 2026 15:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436706;
	bh=QbxEbKqN+nvbzN/b/VsVAts3wgeFxc3yiy1WYK/Vtno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TUoiClgy2GuQPiLDYdgZRh4ijme3qCzg3cPcKS4Kg7ZD8OsVECYqetr+T4kSEEw62
	 UDCW3IidOTBB0tfUGxrZfK97IBmKsin82mWDk7oMJC62A3MeiGaObL14Qy+Q2uDF4x
	 rSrP00eOVtY9FOqJMfhy8h/dMzdWwMSR1t6Me+eo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zihan Xi <zihanx@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 030/986] xfrm: espintcp: select receive path by skb protocol
Date: Wed, 16 Dec 2026 15:38:09 +0100
Message-ID: <20261216145330.235992555@linuxfoundation.org>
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

From: Zihan Xi <zihanx@nebusec.ai>

[ Upstream commit 2803867cf3defa294710088a4663b434e12b5e93 ]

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
[ sashal: Adjusted the context in handle_esp() to preserve the existing ipv6_stub->xfrm6_rcv_encap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 29bd555b0e5e4..e92f1467eeff7 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -51,7 +51,7 @@ static void handle_esp(struct sk_buff *skb, struct sock *sk)
 	}
 	local_bh_disable();
 #if IS_ENABLED(CONFIG_IPV6)
-	if (sk->sk_family == AF_INET6)
+	if (skb->protocol == htons(ETH_P_IPV6))
 		ipv6_stub->xfrm6_rcv_encap(skb, IPPROTO_ESP, 0, TCP_ENCAP_ESPINTCP);
 	else
 #endif
-- 
2.53.0



