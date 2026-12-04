Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384443;
	b=UWOmNUKxm1tkYkmEei4AIxxDCEn19zr8+DkuZt0mD3my9BYkGJRB4N2Kz/Dj7jtEMlgQ
	 seLaItioRbFz/HQYrHBWhifZpN9L8mVLOtP4wOEXqSQOUmccQsGI++W+XCNcVTGs3BT6J
	 7hjJOTfPnHxdhzyrt9eiZ/9N4KE+8Y+vWLjVHVUPvJunYIeeZigiVaB4QbGEa6vQVN6EG
	 L5S/rh2nswZZ6a0M1d4oWpk7V+zif4LlgJMqLF6gNQ/boAN1fHUjL0Mo8g2zUR6k4auav
	 IY5prXrwrSBhFoyI64dY/LauKugersCAnJLrdddp4zJnRZkCIl8uTzUn5tZUX2b98AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FmmRaFpgnU/QC7hpZU1tGhs8/in1AXrW5nys9CO5SZE=;
	b=JXJK0CBM8J6wkOjR6P05LRo3a4+b9Q9FwQIjSc0PUs0MLBkvRmCym36Q3GIHaOvhW0UZ
	 vR6ZSs8a6fcxA/yxp7UG0eBJKOtgugFZKZ5074KNlMpH3phkfCzhok7jbDcw+r/sLtr+b
	 7Zij7gJQ+i34urXCIY87lIxNa2BBmjtqKZ9hzY5iRHm0/7+Ojy1op0EgG4thibdOdAneX
	 SGRxtuqw89wChdPmQkVrzIDN3tT+5wrq6x78QYvlJlx20zg81PZspTklF93BZ9W7EP4tp
	 utJSgKG2M9c3l6pj08O9uB97SVaLBr5Sx6HYHN/8Z/gI36IdEJFiXBAPtng+uSgzgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zd1JPtC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D1A606A322;
	Fri,  4 Dec 2026 11:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zd1JPtC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661FC1F000C2;
	Fri,  4 Dec 2026 11:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384442;
	bh=FmmRaFpgnU/QC7hpZU1tGhs8/in1AXrW5nys9CO5SZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zd1JPtC8wUbFV0wdBp/LxdEgTJ1ooxe3B93pN88wJmr6bIFpkCe1iOyJNQTGEr+bb
	 ItbcAz3d9Vuvl+u8dsU/pS7W8ZyFwElVxraUfB6gMqAzEMR8bcejDOm6J5QySbWiXb
	 Y+2iCHw2ZCaoFGIWueoKcmkaNbdkk6V8i1K2fNiI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0110/1167] net/iucv: take a private, writable frame before rewriting it in place
Date: Fri,  4 Dec 2026 18:52:17 +0900
Message-ID: <20261204100704.960144375@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Bryam Vargas <hexlabsecurity@proton.me>

[ Upstream commit f38bce9af9e2a3cced7d303a1476f21c1f42bcb7 ]

afiucv_hs_rcv() rewrites the frame in place -- EBCASC() on four name
fields, then afiucv_swap_src_dest() swaps them and pushes an Ethernet
header -- and can hand the same skb to dev_queue_xmit(), without making
it private first, so a packet socket that also gets the frame reads the
rewritten names. An ETH_P_ALL tap runs first and leaves af_iucv a
cloned skb; a socket opened for ETH_P_AF_IUCV sits on a ptype_specific
list, walked after ptype_base[], so deliver_skb() takes a reference and
af_iucv runs on an skb that is shared but not cloned.

Unshare, then cow, in that order: skb_cow() can reach
pskb_expand_head(), which has BUG_ON(skb_shared()). skb_cow() tests
skb_cloned(), which is what a rewrite of the data needs; skb_cow_head()
tests only the header. Asking for ETH_HLEN also covers the unchecked
push in afiucv_swap_src_dest(); on the ordinary path eth_type_trans()
has already pulled that much, so it only compares.

Fixes: 3881ac441f64 ("af_iucv: add HiperSockets transport")
Closes: https://sashiko.dev/#/patchset/20260813-b4-disp-60433a46-v1-1-509e1200533e@proton.me?part=1
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261028-b4-disp-1edbbc34-v3-1-13495411f5b9@proton.me
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/iucv/af_iucv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index c56bf6d96ac01..ae459478c1eca 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -2073,11 +2073,20 @@ static int afiucv_hs_rcv(struct sk_buff *skb, struct net_device *dev,
 	int err = NET_RX_SUCCESS;
 	char nullstring[8];
 
+	skb = skb_share_check(skb, GFP_ATOMIC);
+	if (!skb)
+		return NET_RX_SUCCESS;
+
 	if (!pskb_may_pull(skb, sizeof(*trans_hdr))) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}
 
+	if (skb_cow(skb, ETH_HLEN)) {
+		kfree_skb(skb);
+		return NET_RX_SUCCESS;
+	}
+
 	trans_hdr = iucv_trans_hdr(skb);
 	EBCASC(trans_hdr->destAppName, sizeof(trans_hdr->destAppName));
 	EBCASC(trans_hdr->destUserID, sizeof(trans_hdr->destUserID));
-- 
2.53.0



