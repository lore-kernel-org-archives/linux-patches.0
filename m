Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440841;
	b=GO1fyVtxMsIELIMn1+mqnGydQ10m64KXYp5oAsjAgWnbTjmUAlrH3Mcp1ld1HYyyGqys
	 tysUuYox2df9JVt7qDNwOgYa05fDBPpNrxNVOUhkYqYrkRH2vy8Rg/8uHYYd0xLphAgYE
	 MjWrDywOTcPgs0OLBvp5YixgeKaxKx2l27Tu7W0NeQjozzKCMVVNYHdu76NSPM4H2byXJ
	 JxM/KF4yQa0NmBpYfc3Q1pvyc8Gs9fy8F+S6TDv6VLuOCb789ee16A9pWQXAO44XCZuop
	 nd5CTJXIS46MVdZXxwGE6iGPujCkQZI9R37eZwYeTuhl/XbnbO4NCdsSMiIl5aOMQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qw7cVzWsa9Q+wPqqbn7ioczwnPRK9TaZfIE30fy1Dnk=;
	b=1Zvu4gvAeaCkdMLoTGlQMnejLFK3xkSez36PLFvLVRhthiIg9h8cVpGma+yhNCctD9e6
	 LG6Xs+JwsPeosQqc+7jzYyJVWqCdrHuWCqdqACarS2AWW7kg3bixNBSneG18cQ6z2JKyh
	 BWnNA03t5tfn+ZyzYp+2Jr8llNg6aaq61C0t4qznOwLCkOtd3znziAkf4mYoQyt6idT2+
	 z0ELy0RAeWYKUHf+07nj02IdUSt8AEpoCMUNsJrEous2+sP1OcXHrQhYrU+XiY9QJi0Za
	 mWKmvE3KL0ro19oOo2tocOaR7O33flW47KPPdavLPMeq4U7Lal1qN1jU/Fr+YT2KeUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eYRqqizS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CD2606A31D;
	Wed, 16 Dec 2026 17:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eYRqqizS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27BFA1F00936;
	Wed, 16 Dec 2026 17:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440841;
	bh=Qw7cVzWsa9Q+wPqqbn7ioczwnPRK9TaZfIE30fy1Dnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYRqqizSzYbdCA5PWJTaj0DeQ+jLE8UJ6XA/LR3q/MqO75x6BBRujnWgORly/w6sE
	 607rDvbSs+cCbdJPQS4DAVg940QNvIVwT85ruq5MzRokbdb7LGzHWTVnz/Ze7g5+Xt
	 A9vZdjal1Ua5j3OqTHcEoj/vG3lIqkfBuoItRmxw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 211/747] RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
Date: Wed, 16 Dec 2026 15:44:41 +0100
Message-ID: <20261216145311.513758234@linuxfoundation.org>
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
index b5892ab187e4e..929865560b66c 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -1245,7 +1245,8 @@ static int nldev_port_get_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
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



