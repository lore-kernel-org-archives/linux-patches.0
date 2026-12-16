Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440833;
	b=nKDvMDX+FS5+XUQzykoRGjTJHsSiloQTzcTCJ+HR3VdMcccfQkno6W3WU0VfUQNhBO3Z
	 L3P3z5yyhmTKp3J5+6Sd195LMcN/ZS+pYxTbePArF4mPgW/mZMPG+4DkQEfz73Pd3iCDU
	 xhhDGgTIRSbFheNiqrVBRJTVnhzlPTS5l0xwZ/SFHMrpGF5pDmzSMhoXnBhF8BrU1Rhww
	 1KNuMGktrOuCqux4frCYwVi3nC0XuiEyFDhK27riKvKgRs/e7U7xjVa4w05xaOHN8b98T
	 V/cfDIfSl78gtGfvY+/e0cjNOrUDYChPydreHySbJPXADM3aghXVQ+7/cDIbT6SWH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T3zjECZ+I3cXxUtSQDLZVKtVYD0vNimnMQC7SyQxodE=;
	b=kDpfYjZBVXGe1bdttFp4bMfqDakcGi6Pu/hCLVh69WM3Hd+TxGqKpCAcNbsbh9rRgiDM
	 c7UiuTv6bUOvFcgHxsJW/HQm3UFfMazeEnQL8H+Hy3kFGt2ldtvYwT8BfdAZ9bulcYyS1
	 Mb4MDWiXQ38goiYJZsZCZFOVB0KCEF5qW+nz06IA3cRBXbdsWahkU41xNT3fycqTxcukj
	 awDW3k1/trcjjGup72id/tFTQUxlnk/5pj4efzGIKzIZhsyXulrYrGlEInRWvQ8tyYu7S
	 MoOGxk6oEdc4gawTe23jFAOBux1UCbO5vDueHNs9dkiBBHNEAAm80+ZBBPwcvjYQWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PAJDiV20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864FC606A31D;
	Wed, 16 Dec 2026 17:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PAJDiV20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69B21F00936;
	Wed, 16 Dec 2026 17:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440833;
	bh=T3zjECZ+I3cXxUtSQDLZVKtVYD0vNimnMQC7SyQxodE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PAJDiV20ZPjsEKhzPj69NZjttMKrNT8vbdwaV6I8ebebERjUGnGQG8rokbYxEZxZO
	 /o/+dlHKD93Ts+bUehdnLvwUBO3YBfzAm/Dzjxkzdn/9Z8vAmOgl1JNf33tKuyG/sw
	 VjgIfF4DjG3hxSE4h5ZZF/TL8Kbswk8d8VAD2plo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 182/747] tipc: fix memory leak on error path in tipc_mcast_xmit()
Date: Wed, 16 Dec 2026 15:44:12 +0100
Message-ID: <20261216145310.622679739@linuxfoundation.org>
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



