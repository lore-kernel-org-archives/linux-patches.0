Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444570;
	b=LViKEoiJm5v3a0oSnJu5V3K1Q2v5WvXioJpr1uangChkeSfFJE9uWkaTGsXi3IueJh5O
	 aU6L/swIumRa5oMhSwwtXRdennnsADEXIvFOr+KPUbJgCH1PP/kJfYM42WVCMj/9wdwzp
	 SG34I4XCZX57CiNHmQUnxbmjYmrNFReyww+ivVdD3WyFi5Q9oTL263BnHVaKLy5LRHFdH
	 yzOf0jFhNc33xkSQfaNO/Z02MSIARSO4QUVQNPKl7iumoROGKQMybQ7rC7NHReI2ZnQpi
	 ykRwHvGfwfMugkcN/leZckPs/olnXZ+ps/8FyoiydWuNtfn0BvOWg0GVRmqhcSGbu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rFr6ydExcmE/GLhXsI3XC2/0BSJhGRcBdlg4r+kyo+4=;
	b=j965HR75naExxnCszVRSNnpMrcBzhG7XpsovjxLlhCk+fW7OgIqpOWD6jovPkTz8WPXa
	 /SmyssnuuifLprlMeksGp++fFbd2XLRNnOIG6lbR4quYnxTJSEamg1g72acVnVrgug4X3
	 jWnrmIM3wjQ8Uy1Fa74bjg/UMobjgSrq/fSFGNEzsxdB61hMYh/Jthw/t2TzGjbG4eqRj
	 ZSUFrQLezPjVPBtB5CpVTAI5BKFb/D0IfmcTbMwy04x9W1tFqnByeM2E9pY0xkkkgm6cZ
	 VmorFMNI71ge3dYBFF3P/QVr+eC4Or34vArudSMngTDqIndO0CKYJyQ+3JNRJuuKGaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZgVZmiBL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB92606A692;
	Wed, 16 Dec 2026 18:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZgVZmiBL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58B3D1F01562;
	Wed, 16 Dec 2026 18:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444569;
	bh=rFr6ydExcmE/GLhXsI3XC2/0BSJhGRcBdlg4r+kyo+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZgVZmiBLVE4+ufSPOym9DXmnyP13pHNMqhIcsLyPnAANKLqiVY5UOChU4o+8SQDAB
	 nCIKgAkTKFg6fzXlBboJUFe8O5ns2O4LnTDS/SR7sUdZ6jv/2ej6Am9AkgzfDLazsV
	 0NVhEc1nJ0GjAF08/C7OULDhu25NVmy8OJJuS6fU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 154/540] RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command
Date: Wed, 16 Dec 2026 15:46:51 +0100
Message-ID: <20261216145250.429465869@linuxfoundation.org>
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

[ Upstream commit f3980f8abd2d111c7a9057130e7fa926ae908b0f ]

nldev_stat_del_doit() replies with RDMA_NLDEV_CMD_STAT_SET. Use
RDMA_NLDEV_CMD_STAT_DEL.

Fixes: b389327df905 ("RDMA/nldev: Allow counter manual mode configration through RDMA netlink")
Assisted-by: LLM
Signed-off-by: Nikolaos Gkarlis <nickgarlis@gmail.com>
Link: https://patch.msgid.link/20261101141521.2426198-3-nickgarlis@gmail.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/core/nldev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/nldev.c b/drivers/infiniband/core/nldev.c
index 2568fc8271845..3cc79584e312b 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -2194,7 +2194,7 @@ static int nldev_stat_del_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
 	}
 	nlh = nlmsg_put(msg, NETLINK_CB(skb).portid, nlh->nlmsg_seq,
 			RDMA_NL_GET_TYPE(RDMA_NL_NLDEV,
-					 RDMA_NLDEV_CMD_STAT_SET),
+					 RDMA_NLDEV_CMD_STAT_DEL),
 			0, 0);
 	if (!nlh) {
 		ret = -EMSGSIZE;
-- 
2.53.0



