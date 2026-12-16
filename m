Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438023;
	b=SyrZIYrFceCBYTpJxZJj5buh7EbYfLp7PeALEjxmv+nmnk0CjdJY8Baf5H659AmDpf2+
	 S+JILIzX+IYZpDNAqta+6fJpGK0XniYP+dKucy8UqtwK5d2XkZLlHvp8nIpgukpKUqGjI
	 y9+HQnV0SB+/utU7CNLH053Xi8wTAzkBa/mx23Jo43uXziPmIFETJgobYKgy5ioEVCgsK
	 OXsqh7KQILZLib4Qlr1Tprkl6lhuyltPuqTXsGU4ryEMN0hHGUeOGxMtdJrsu00MLbH+p
	 BEOG6znK1NSTD7tZhr24oGoYMrqXX2Wz63jS//zSn55yhqr6Risf4lTXvCIphd0KZVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b9vsjnhn92WHeWBTPLWDiN4bfBELwaeKBCpUNO8WWwA=;
	b=hlRvOvH33HHDwuwka8ImgslRQtRm3a1x0iuQpDa8HBajDyRgLNvzgucmLpHi++QRX0Ut
	 bNrkU1BocChEeijFzjfVqzu5AHZJGXVnp1191r3qbjJKJQr/vTWcCgF3qDQsTi/jVIUVF
	 Qm2YLBg2OJ5lInxGRYCwmz4222QbnDWjBxCZIemw7nUlji1I+C2UT8dVREY+8/nkPT5fM
	 fKtGEhkczdn4CPDtmgv6W08SsvmV+lFtz/HfYA3T72P/lwtJQFlgx3i96iO8ptino4HxL
	 kkE0Cm0lwcTcpeNKSTB0YCpTaX+NsnC/1PZFfq1jUGhenln+py8dECBdb2vVglil++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="FucFd/IR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADF6606A321;
	Wed, 16 Dec 2026 16:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FucFd/IR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C5751F00936;
	Wed, 16 Dec 2026 16:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438023;
	bh=b9vsjnhn92WHeWBTPLWDiN4bfBELwaeKBCpUNO8WWwA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FucFd/IRpvEDR83w9EcI6xY0tLmVaKjpdOLDW+XAgl9id8qP1QA9ZxbsYMeJFIOgJ
	 oQF97YAxC9Cz1GX/b7w6oIrm8/ZuuVyxWomqz3I8OJIY7B0WrHaglqI1QpdxE97Wjm
	 ZuYNj596BHJXbeyiVlTd1PQii7RGAU9wHfPWEG/M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 195/986] RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
Date: Wed, 16 Dec 2026 15:40:54 +0100
Message-ID: <20261216145334.162178363@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index b3b1d5c9f6f60..b1a6a61490a13 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -1246,7 +1246,8 @@ static int nldev_port_get_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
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



