Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444366;
	b=3hBBSoUweZ59zmJH6SfMco1wqwWC3KgarqrjI4faPvG1+0IxNe6qj34iN5bZ7FRU4T4K
	 Sp/5mLUv6TY0BbJSFXgG75EHSXb1/JhiyUPgmUHN8Ie2iGmk2oLjsibu99v+KqqZaN54E
	 MSeMK358t/oR+P9xyWP1LwtnGCFeFcgUXpkw6YMvxu5pjweZeqK9HGcyFRoVSwxizYTfW
	 Tl6mWWxbI9dS0/dgTQ/tHhS1VTrRp9g8RYE/VURPc9O+4BYE5a2a4+TKyPprlTnm8ft+G
	 3lwSc6UUBhUC0oJAFOKY1zwsec1JYLGwTv/9zIwInmZ7/1w1juGQ1ZyvL+3u9PByIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DuuXUn49ejJSz9fAa1jyARKzupjliC/aw6B/7jhz1NM=;
	b=PglmN3VXPOD9bZinZPfeVFipWAoebQbpHO7R9uDImUx1yvu/zwj+ZQJOPGUStpdt89fl
	 YeXCUI1I8vr5wFtRXdtTutvcDa7oZT6Tl4S+BbM/crx/f8wuwE6o74MiudV4GQS8hud71
	 jWcX19jn9CaShXBCaxQgNWozaXmt32R7mTEinYNQjfWXCY3ZbloepQI9eSVu4fdjx3qTX
	 jYUozDKvYW/L7yE9vrF3NSHuMsczoIQaHajdr2z7sp1nApxl2X2c8rSwdmDYKXqWuhARf
	 oh7ma/pdlSaIHHYJX6yOSE/J0fgC95NqcsrNO6Cmhq6Pr+Feyfmjw5UysFhZcDxdQ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iYiDuMgd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6456606A69E;
	Wed, 16 Dec 2026 18:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iYiDuMgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7771F00936;
	Wed, 16 Dec 2026 18:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444365;
	bh=DuuXUn49ejJSz9fAa1jyARKzupjliC/aw6B/7jhz1NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iYiDuMgdg+RsGQRTMlLfzna4dKmzNL9K4rtZKUEeOsE/g/sVM2MiZQEtcQ8VdX8Ec
	 mRRL8ghA5uapkDxQu3yW7dR0aPvX5DfsV/uF7z7waIC56ZhNPMh+LTWOXTTMWkOZLv
	 fcAEQj00zC9LFe3VeeeNBDauxwCrMH1oXAx9rVtg=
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
Subject: [PATCH 6.1 078/540] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Wed, 16 Dec 2026 15:45:35 +0100
Message-ID: <20261216145248.257246069@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 4c3d4a25c6585..60d793810d344 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -454,6 +454,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -571,6 +572,8 @@ int ip6_forward(struct sk_buff *skb)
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



