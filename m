Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379323;
	b=w7Yu80yjqXnkq9r6ivknOhPm0eJv4orSnnLIHm1szSEARLV5McNpl1kpiVCq/x7Um/Jc
	 lUD8M03BXVSeDUYOuNIBE1GvwzKQpTx2o89dQVPK2tq572DmL6L8djY/Buw0DlXghHa69
	 XZ8F7ZTxZTRlIo2xUwAjZFg7FLZDrH+p4j45spByCNGC21hJXBz1UW9iINyyf/Y7Cg+/Z
	 Pre2oPBgPDemkNlqDU27w3lNPZwELTeQpthCFbuHejRk9u6ssbSonIpSH07ZhqWtJkLut
	 gIKJ/tQyYTXLY9sTDG365FjZ3iTaTZ8rHNQbZnuZ0hy1xSB11HrWHNcWUKAAc6faUsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J9T+CbN8hJN4WZApB2FUdOtHru8ZuU50Dz7oxJchhEg=;
	b=Ul1B4YLB4wsdTGccT9+01BnHdwJlSob29gCVEIyPijrMFpypEQ+vzNQCVTXC+tyZlx2Y
	 xK1WZMsJxaGbn4KdB+Pj28cRySMYTRyv1PtshuO8T8DYSp3b3B0p7yrNmok16Z5cw8FOJ
	 xheCjAhP2h+9VAOIAFjNP4mS85xIwScF33EX9Hu5uPPcVbMmHeedE2LOfTCmeW0qHrDRe
	 d5ig150C8q+5nUuhFKEMSeTO5O3e7Lpmx2B1FG0PBSaSyZ89MfXaLlHTsAH0b6qdtsTJ+
	 Fy5wcUhW00R4wcUyUGhO4Ind0dE1zSap4cWppE7TVSLH/MNlYAv402gH7ylTqeEjHwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YU0nzAH2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9573606A322;
	Fri,  4 Dec 2026 10:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YU0nzAH2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7A71F000C2;
	Fri,  4 Dec 2026 10:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379323;
	bh=J9T+CbN8hJN4WZApB2FUdOtHru8ZuU50Dz7oxJchhEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YU0nzAH2QwpTSlDJKOEKuafltF1MUVnusCC5iYUom1+6qXw7Bn08PS2ulLjxIUTPq
	 cxgK9otIRZ1GWvzcPzf4l/SUFoQeWrTKANOAMlSrUBmawQe/8LzyYruKI4xZUmL5kr
	 dyzlnfhHzewaHOwDCOEXvYn/GMdWpynL/iGB4UAk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Artem Dinaburg <artem@trailofbits.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 004/703] net: init shinfo->gso_segs from qdisc_pkt_len_init()
Date: Fri,  4 Dec 2026 18:58:23 +0900
Message-ID: <20261204100627.651457559@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit be1b70ab21cbe8f8bb8ecf39eb34880882252773 ]

Qdisc use shinfo->gso_segs for their pkts stats in bstats_update(),
but this field needs to be initialized for SKB_GSO_DODGY users.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20251121083256.674562-3-edumazet@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 91da33c29aa18..4c907f483ca42 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4138,7 +4138,7 @@ EXPORT_SYMBOL_GPL(validate_xmit_skb_list);
 
 static void qdisc_pkt_len_init(struct sk_buff *skb)
 {
-	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+	struct skb_shared_info *shinfo = skb_shinfo(skb);
 
 	qdisc_skb_cb(skb)->pkt_len = skb->len;
 
@@ -4179,6 +4179,7 @@ static void qdisc_pkt_len_init(struct sk_buff *skb)
 			if (payload <= 0)
 				return;
 			gso_segs = DIV_ROUND_UP(payload, shinfo->gso_size);
+			shinfo->gso_segs = gso_segs;
 		}
 		qdisc_skb_cb(skb)->pkt_len += (gso_segs - 1) * hdr_len;
 	}
-- 
2.53.0



