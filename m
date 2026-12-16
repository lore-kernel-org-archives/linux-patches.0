Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442549;
	b=yoYnwWTg81/iiwYhu146IPmYkxfU27VTy1GbS12VdZOMb9YffmSGLzD04qIE85kXSw/N
	 Z/qu1mlZdCbQ2lCGzCgydCyGRSuwekztU9EJi06gmWXfCXM0SZHpYgoMRizxpY7giG4gb
	 x2kJ5zuRqow3rbZYVfsANGBViGxGPKyDl7J9rIeCL05NVDuwIrGc/qmOtHG10Zt/nLTY8
	 /QfNKGwoA6ipsLwYq/f/5kfh+yMr8j28XfN1NinCaFKmVH+isTxfJCr88ZWmD1aCczp29
	 E7BD3ACJ5x6/7YpOOHr14H7gFouEBewRYL/y/1TZnA8vKs0n77uWS54qGm7L+gC9jwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/i3R3eUHzwe6HxMPXHBT+8V12sptJWgvOtgiY+5L5f0=;
	b=jVj4y2Ah/iS4cXWE6rQ7ZJCP7PoZodnBF2TuynJ+CWnizK/rh2v8XqoIwgYiVVXue4BJ
	 DZXu/qZrRFVRCizMGcW3alErtoJrJ5v/eekE1PXVnrgghnPBPyMilISkX/sbCkshgPckA
	 0UgJtVsa2pS48/Va7hbkl67FZwqMc47OcqCvUVcwCKWJMqKPd7j4Jgo0lU1wJeGByjnmS
	 QYCEOn9UL2LZ8Lfs0cagfNbd9ETT5aDtAxxWtbFDdJlgg83whKFqxpfJkWazpU1zggjxu
	 aKljk5cQGC1N22AqHKBKm/69lcQwaYuIK+hrSrGltG5fJXR4X60bd7VisYZOKhMh0Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uRsOqqIQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3F7606A31D;
	Wed, 16 Dec 2026 17:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uRsOqqIQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480F31F01567;
	Wed, 16 Dec 2026 17:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442548;
	bh=/i3R3eUHzwe6HxMPXHBT+8V12sptJWgvOtgiY+5L5f0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uRsOqqIQONy00aEtOWco55f016g7Gv1HRsew/BC5W3B55x4gv5kchqb11ztZb8LTn
	 IwWoxVQxXxBA5HaBox/yBSE8ieEjrxUJM+Yu3TkFpkkjlY7U37c34Eqo/Rkif+g51k
	 TQCil2fM0XQQFPsK9V1vZkqBc6BTf67ezHqJqiQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damiano Melotti <melotti@google.com>,
	Eric Dumazet <edumazet@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 073/631] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Wed, 16 Dec 2026 15:44:09 +0100
Message-ID: <20261216145255.993151888@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eric Dumazet <edumazet@google.com>

commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

ip6_forward_proxy_check() calls pskb_may_pull() which might re-allocate
skb->head.

Reload ipv6_hdr() after the pskb_may_pull() call to avoid using
the freed memory.

Fixes: e21e0b5f19ac ("[IPV6] NDISC: Handle NDP messages to proxied addresses.")
Reported-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260505130056.2927197-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index ec1ca26677de5..de1829a00ed84 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -443,6 +443,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -559,6 +560,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (net->ipv6.devconf_all->proxy_ndp &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev, 0)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0



