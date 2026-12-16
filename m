Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444507;
	b=nC5DC5uqYpcZI2tL+xiEDuZfAL+k8bo2G5L0Kiaw3t+pe9hsbBcuztSC5d5VwUj5476A
	 xd0vpAk6eY5E1+vBkbQ1XUyZ4KbZt+zFna1KZTpGympCk7IMoWMSO+dLjuchQaHMy/Lcr
	 dpAd4IDDRYTdAjZN/5WO5Wd44mXJiVlp1emAWJ4RDrsIiNWUPUDbajaIRa6aJewV4W5e8
	 33/p1udUP/NepUt9lBcoDReMwUWxqfZJHB/38wwneXkIu0D7l4WAg/OCp9pumbhAAtnJg
	 xlQKTn6TxzlGhd6lTyZ+BLrYfmhBUoSxFUG3oV7Gj/SPCMNLk9/L/zLMKZE0E24RSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+EHrbmi1VGN4hQzlcOOwCeX2KoGUCUHZ84w+o7vIBtI=;
	b=xr+ob72AJ57hRVY4h+ahB69UjRk75hMiuLjz/eRKvhB2sJC50MxK5Zrphci6m+ql/rer
	 C6B6fejsdS+XfskWV4kKqNYejPqD+qnPPUDRgz/NANUIKysdyaKD3wrXugAyNlkL7jVmp
	 SRHLgV4iOBOf1gFHA5rARPoXRtkkTtTf1JvXtjzq4d4ZrEi8oSz4kJvArRwqF0S0BLJsp
	 bnXYSFsOmyFgt6AarGh+b9aw2bIFzCaB0Q3LTBUkDpSzJSQ3IGio5d+1eQ7FBfF6LQR3J
	 5JMClUJwVxTcDy0yf2uyCF2wwRuT1g67jmpK2Y0CVIPY+aSDybbkU9w4bgxTFwx9juA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j1AIMwEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CA3606A693;
	Wed, 16 Dec 2026 18:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j1AIMwEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FEA81F00936;
	Wed, 16 Dec 2026 18:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444507;
	bh=+EHrbmi1VGN4hQzlcOOwCeX2KoGUCUHZ84w+o7vIBtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j1AIMwEFLZUf3rMpwMaZzbRaCEBxTKRlxZhmFuUrF1jtIcKKRcIvVJUq2ltdt3W2l
	 JPFthBWkkra8YNNNbCN6KYv1tfPm6iQeLoAXpkNRex7iuqZEux42kJqKqKeWExPzhx
	 y7HGJQcIgM1XgOOABb8Mp6jwVHbAkzHaDQPqpZEU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 134/540] tipc: fix memory leak on error path in tipc_mcast_xmit()
Date: Wed, 16 Dec 2026 15:46:31 +0100
Message-ID: <20261216145249.905838056@linuxfoundation.org>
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

From: Tung Nguyen <tung.quang.nguyen@est.tech>

[ Upstream commit 79356be1f0a4eec8912e22472257381332328db5 ]

If tipc_mcast_send_sync() fails to send a SYN message,
tipc_mcast_xmit() returns without freeing the SKBs in the
local queue.

This issue was found through code inspection.

Fix this by freeing the local queue before returning from
tipc_mcast_xmit().

Fixes: dca4a17d24ee ("tipc: fix potential hanging after b/rcast changing")
Co-developed-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261207031024.18775-1-tung.quang.nguyen@est.tech
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/bcast.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c
index 4ae097cfcd2dc..74d92a77efad9 100644
--- a/net/tipc/bcast.c
+++ b/net/tipc/bcast.c
@@ -424,8 +424,9 @@ int tipc_mcast_xmit(struct net *net, struct sk_buff_head *pkts,
 		tipc_sk_mcast_rcv(net, &localq, &inputq);
 	}
 exit:
-	/* This queue should normally be empty by now */
+	/* These queues should normally be empty by now */
 	__skb_queue_purge(pkts);
+	__skb_queue_purge(&localq);
 	return rc;
 }
 
-- 
2.53.0



