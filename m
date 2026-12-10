Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917509;
	b=mt1n009fSWT9JSJVy4if2tZNgKfvqx4OQS1rcRQkUiwEubgTqojYGm2v0PUaApeM958t
	 oD+zCT4GSF3NG/yYc6+dBE1C8sIQmRl0uAXWIczz3gnWWT5pL9guRiACwsBzkcdVN8TNQ
	 cg2Zy6HhbhCuSiEpeZXJr9ujSdH5uOkteJ4H1SN0NijUPf33igJX69gWniHEehtMaGCu1
	 k7PY/5ypdC6pa/kffgV8bOOiRs/8T44f7KXNDwnisZq437toI7x0619gTkPUCPJb7OEsC
	 W3zx1IrwreWxE4a+zuXhnYZtHgoOYCsrCBKa2iw14UcGRdZLeWJ890PwMTQ30zFsqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pXCFiOzl3Gv4UW1xhKTvLQdZBajGgH1i8iCbj2YBNcc=;
	b=X3ChMo/ORGVGHoqesw8dqaqZz47uh2qQ/ivUXvsB4N9o33Dj3OgXYr1K6aL4MPdMUldo
	 ObNNfgGHyZVKtiYRpzlqICD51AWObct+c5ow/XsbIUOqbzmJ0K5G4u2fTVab+deksX2ni
	 nZoWMotCjZG35KmquyIEHU/S+OeFTi7IpE1oRKKW7kzpVpfPEIt4O440UtswSCcqCjnaO
	 Vfk7ZcBJjkANf44D3pxh/wLMmAQ53i3CyAlu4mSu5u2p3WJIpE+dzjSp5208ZDS1addr5
	 8pu/xOUBT6i8enTR0RhX0B8SU2Oen9v7+iN3GOqWPbciRqUgXyqJe+nlHKqxuAvuC7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=On9f3A3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C4B606A32D;
	Thu, 10 Dec 2026 15:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=On9f3A3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5931F0092B;
	Thu, 10 Dec 2026 15:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917509;
	bh=pXCFiOzl3Gv4UW1xhKTvLQdZBajGgH1i8iCbj2YBNcc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=On9f3A3HA8XuFnP7BGFFfrmuCPjQqiugVPtS7DlLzXIb/SZvkWSVeFFmDuQKLZ5EJ
	 dh5lGS4AGbaIm73V+8KgrET8+LLtonFtqfOeQzDuHjoxEy/XNJKerGceSgk6OdItxE
	 YOHj4idZ56iuzxYhdCNV/OY+1dvn3Gf8QlPKxyjs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 255/443] net: skbuff: preserve fclone lifetime when freeing stolen heads
Date: Thu, 10 Dec 2026 14:37:38 +0100
Message-ID: <20261210134026.897258840@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 86706ffa990ecd46a4326f8eecbccbbd60a6cb8d ]

skb_morph() can give an skb from skbuff_fclone_cache a page-fragment
head without changing its fclone tag. IPv4 reassembly can produce such
an skb, which can subsequently reach the GRO stolen-head path.

napi_skb_free_stolen_head() puts the shell into the ordinary NAPI skb
cache without dropping its fclone_ref. If the embedded companion is
still live, KASAN poisons it along with the original, and later cache
reuse or eviction can overwrite or free the allocation underneath it.
A mirrored batman-adv DAT packet retained in a plug qdisc reproduces a
KASAN use-after-free in plug_dequeue().

Use kfree_skbmem() for fclones in napi_skb_free_stolen_head(), retaining
NAPI caching for ordinary skb heads. Also use kfree_skbmem() in
kfree_skb_partial(), whose stolen-head branch has the same assumption
about the allocation cache. This releases the shell according to its
allocation kind and preserves any live companion without freeing the
data that has been transferred to the receiving skb.

Fixes: f450d539c05a ("skbuff: introduce {,__}napi_build_skb() which reuses NAPI cache heads")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Link: https://patch.msgid.link/20261030042329.74461-1-kylebot@openai.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Replaced the context line's net_hotdata.skbuff_cache with this tree's skbuff_head_cache, so kfree_skb_partial() now calls kfree_skbmem(skb) as upstream does. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 7a1dd29e80b8e..f082a390e7320 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1088,6 +1088,10 @@ void napi_skb_free_stolen_head(struct sk_buff *skb)
 		skb_orphan(skb);
 		skb->slow_gro = 0;
 	}
+	if (skb->fclone != SKB_FCLONE_UNAVAILABLE) {
+		kfree_skbmem(skb);
+		return;
+	}
 	napi_skb_cache_put(skb);
 }
 
@@ -5467,7 +5471,7 @@ void kfree_skb_partial(struct sk_buff *skb, bool head_stolen)
 {
 	if (head_stolen) {
 		skb_release_head_state(skb);
-		kmem_cache_free(skbuff_head_cache, skb);
+		kfree_skbmem(skb);
 	} else {
 		__kfree_skb(skb);
 	}
-- 
2.53.0



