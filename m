Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444567;
	b=BSf5wcZkVNTkkt3Vca9purqAUaRAuzvK7EdFTj22JE+5oUKlSnzzOTrvk3Z2obUob6Ng
	 XO0phmVGcTSNJ7Bfh+3pctrLb+NsUJKs6pl+//bXmBePeNiq92rmYjeFWfnndA9LweJBz
	 pgsjpE9jR5TuppKEtztRcHZow5erOPRLN/Tqxs+FPwSKmpDx2Nzey4Jh+iEY4zF0DRLkm
	 ExzAobq5wKLLCgrb9ST2l+GjZSsfzTATRL83xijxNvmcqSihPXZyrmqCB6QqtC5ZFsCCW
	 0u6Dyb0A2+ahVqF7AsJhq3JcAjx6Pmw/ePchaV7Vi73v/SaErzLYRTy3foqPuwC74yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UqN25S2RvybcOMv3tkHHV+vIF/oqNwAceGITvxDx9sw=;
	b=IwSP3zrLPNIAd+L8gOlngs+xGlmEQBbzKAAc5e9xH3/KEHF5IOm32l7CH7uUurZACLtS
	 DXkvoC2HA+frHa1OYWSzVPtLpAZWTccoHVuZ+hm70V4Jm0awMwQ+GgKqvULSuo4fX4cWk
	 eFDt/dpEwKj+BM2Kf2wx2kzsnWGHBbseitSIZbu046dDo2B+XNeZ0OMKuiAHpsnjovtn2
	 UUC+QbFvKFJNgBt8z/2Z+1wdDNW+++yQPjByjkZgA2h1dw1zPCz6dHYacSMMuS/cs3oAb
	 l9RHECtoNVCHAHnsBwhsXcw6xXBvha2FdOsXufdApANXLF5bQQV8Jy3FI61EgVD3I8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbmW5DnJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE74606A680;
	Wed, 16 Dec 2026 18:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbmW5DnJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ED511F00936;
	Wed, 16 Dec 2026 18:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444567;
	bh=UqN25S2RvybcOMv3tkHHV+vIF/oqNwAceGITvxDx9sw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rbmW5DnJYaUiw6RZZV4CFGojRLum4iHs9KEvGc34cwszv1m1TSck/Y6ecdUhI5+4Z
	 aNVxiRn2l9GoGz6rMouPsVmogQiBLP3r1TXmGha/1V6mcj6qVBNM6776C7Q15uDukS
	 UkRFtU6HEvD7L4nnozSw2nZA4zgCjFsT3wupppic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 153/540] RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
Date: Wed, 16 Dec 2026 15:46:50 +0100
Message-ID: <20261216145250.404069273@linuxfoundation.org>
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

From: Nikolaos Gkarlis <nickgarlis@gmail.com>

[ Upstream commit 8cf5406b86249af4c95956cc9ea0805375fa2033 ]

nldev_port_get_doit() replies with RDMA_NLDEV_CMD_GET, while the dump
replies with RDMA_NLDEV_CMD_PORT_GET. Use RDMA_NLDEV_CMD_PORT_GET for
both.

Fixes: c3f66f7b0052 ("RDMA/netlink: Implement nldev port doit callback")
Assisted-by: LLM
Signed-off-by: Nikolaos Gkarlis <nickgarlis@gmail.com>
Link: https://patch.msgid.link/20261101141521.2426198-2-nickgarlis@gmail.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/core/nldev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/nldev.c b/drivers/infiniband/core/nldev.c
index 60727e5a3c749..2568fc8271845 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -1211,7 +1211,8 @@ static int nldev_port_get_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
 	}
 
 	nlh = nlmsg_put(msg, NETLINK_CB(skb).portid, nlh->nlmsg_seq,
-			RDMA_NL_GET_TYPE(RDMA_NL_NLDEV, RDMA_NLDEV_CMD_GET),
+			RDMA_NL_GET_TYPE(RDMA_NL_NLDEV,
+					 RDMA_NLDEV_CMD_PORT_GET),
 			0, 0);
 	if (!nlh) {
 		err = -EMSGSIZE;
-- 
2.53.0



