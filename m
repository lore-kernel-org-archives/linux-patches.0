Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387315;
	b=sk5hHBNU5KAaw6vz5XaeGtIt8mGVOWhciDNhOlFi2x0lC2KnYFDlz+VjuqcYIZ1HTIrD
	 yg7stVXd9+DYXkp//jCqkdvNJu9P2cZ2Mvd2U4iNjt6W/kXdPdGa9pINDqMWvQt4ncC3A
	 tdSpGRLkLB7HQRCUDkfYzTKdwkq6ZmliDEJp3T6wIqcL2IIXLbEeV1TS3V6kd+ZjBgkVg
	 u+PAYvqpQvDukHDKL3l2W5kzhrs166gy1FTHvbl2PsIulnIO2Fl7cHJ3ZjQxWyMAAJ08/
	 u5xqiU4qRP/miLuhjfyAG6z8VPMCCz08eJ1NJmUFypCHNY5dvPLwKD9w9vYdHKVE5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MxAvDZOC6RvHkmUdD8UBY4icdlClNSc+rx5TfIHXtbs=;
	b=JeVk0UVJ6yjM2WS9pLulgGdbK90tovJqSeAoOiGAnI6RGADjk7h1UCvAotdh3aNiVjL5
	 G6ks4xFD8lJ6lQ6hy3Ts77ELZAvloouX2O55KDFSqT3cI1Uu/vh64HFRm8qa3uSj98S8E
	 ElKPsxXj4GEqsUM0KeP/cZNLJUw+1W1cwixj7c8FUliNGtzHBwOywFVXvaxiNlkG+625Q
	 L0tWDS6XrJdfsUpVYrRWozyinhGhJzIPVxyvKJyDWHRuzdH99ZI9qVSe+Arsh/KiZ1WXH
	 xZQpncqEbFM1lofXjUn0FzSEoWxd/dz0lNkQ2HYFWLJyTgvlKDmNz98PupyG/8zBQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zlp120hG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAB7606A322;
	Fri,  4 Dec 2026 12:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zlp120hG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF0C1F0092C;
	Fri,  4 Dec 2026 12:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387315;
	bh=MxAvDZOC6RvHkmUdD8UBY4icdlClNSc+rx5TfIHXtbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zlp120hG+dhqYLEpLFGcrRzkBjBW7JUl4qEK42gggprFzYAIqufBBz94VpdoTCgvT
	 cSpeZdNSrv+PLxJ0tv3wLMF3KkaiKxJ06PtREUS9S3r46EiPlFm6RPC+v7vVn0ud2W
	 hvBmnRYd1pSmNSnkgBaOJKbZvPad+Fro1yhf1ZEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Martin KaFai Lau <martin.lau@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0187/1059] net: gro: no longer use skb_vlan_tag_present()
Date: Fri,  4 Dec 2026 18:55:18 +0900
Message-ID: <20261204100649.124545221@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

[ Upstream commit be3ed48683f0d7ed808783fd7d919459b58b5b6b ]

We can remove a conditional test in gro_list_prepare()
by comparing vlan_all fields of the two skbs.

Notes:

While comparing the vlan_proto is not strictly needed,
because part of the following compare_ether_header() call,
using 32bit word is actually faster than using 16bit values.

napi_reuse_skb() makes sure to clear skb->vlan_all,
as it already calls __vlan_hwaccel_clear_tag()

Signed-off-by: Eric Dumazet <edumazet@google.com>
Acked-by: Martin KaFai Lau <martin.lau@kernel.org>
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 511582022bfd ("net: gro: compare skb->protocol in gro_list_prepare()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gro.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index ae5bf8698b9e8..4c62828b45045 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -421,9 +421,7 @@ static void gro_list_prepare(const struct list_head *head,
 		}
 
 		diffs = (unsigned long)p->dev ^ (unsigned long)skb->dev;
-		diffs |= skb_vlan_tag_present(p) ^ skb_vlan_tag_present(skb);
-		if (skb_vlan_tag_present(p))
-			diffs |= skb_vlan_tag_get(p) ^ skb_vlan_tag_get(skb);
+		diffs |= p->vlan_all ^ skb->vlan_all;
 		diffs |= skb_metadata_differs(p, skb);
 		if (maclen == ETH_HLEN)
 			diffs |= compare_ether_header(skb_mac_header(p),
-- 
2.53.0



