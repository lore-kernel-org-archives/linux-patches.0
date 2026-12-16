Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440438;
	b=TTKTC6D3lgI/jZuu8QWQRljrfyuKQohSPfFuu8j1jSsT6SQyjN/xbmVN/aY6dPhMk4oq
	 kK9acOJ6PJNhzLweFZQb5I4leW+e3AbcMELXRF8Y70KtnE267HU/YhMDyycPhVL5jogQK
	 amBdWq+54ywBIUbB7N3FiSoqYyXj2nF7FTKyegDbNarq6IMKviRRE+EYL4gc4lh8HUwqB
	 iC5QT5KzGfTCxumTfXw+ASnu7xCc9OsPl6Y5NlkIpsVNtcgrgn3gA/ysLn2fwpZCRTVHq
	 pXt6ql8e03jJQ60oPDKZ0j4tVHCSyANGkVpJEx/7lSq7U4f48wLByReKiCh5z9NDwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v9tB8anTFBnVpXkXuc6JJ6AGMdc9tKBtQQS7ujHzIFI=;
	b=AtEOIhXjOJiJaVehP3FBVpulwJhO79MpXtkziIoDy4jnL/VmrB6GkS1Cxph8I6k8KbPO
	 mfg4FhvWbM3KFlCHJFEMIPg3kOpCB74TO6iP2qS3JyvlrHVjvAOqLEyMCbDhbPYkG9j+U
	 gknWtQ4NKa8iGUsIAX9tLmtt6YbB07hulujkBe6acE2Uu9M80vris7nLvGwSVlGvqmsdk
	 hMZ1JL079V7d8HppZzFXYxvB0w2Y+KI6kcE7Q+XvkSEBv2urpy3fh7bpbZPggfldgE3o1
	 Ndik6lu3yy/WU6gGigDN8UAsWBQdMFbLgLFU8zdh8KPMrls4IO3WgfyM4MZWIniq1/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QzWoZBc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC51606A320;
	Wed, 16 Dec 2026 17:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QzWoZBc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736041F00936;
	Wed, 16 Dec 2026 17:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440438;
	bh=v9tB8anTFBnVpXkXuc6JJ6AGMdc9tKBtQQS7ujHzIFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QzWoZBc61Bz1E284MZ8qPYwn86lyVpLwjKL0gRoWYUv4brNjmrJSXh10wD6KxJ8YJ
	 8U4dQG+DSkFtLsWShQ9Yx1QK+FeY27j3I3TXChB04V2EI8NbD+tP+NHkkHHNk1kGjb
	 Qm3hPhi9V/oR6YzQrrVQZEa+zeool+uA8nAE7+rA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zihan Xi <zihanx@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 069/747] xfrm: espintcp: select receive path by skb protocol
Date: Wed, 16 Dec 2026 15:42:19 +0100
Message-ID: <20261216145307.529932083@linuxfoundation.org>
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
[ sashal: Adjusted context for the existing call to xfrm6_rcv_encap() through ipv6_stub. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 67254678180e8..f12c119a02f89 100644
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



