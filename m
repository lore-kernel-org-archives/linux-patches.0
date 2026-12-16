Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438026;
	b=Jzqvek9FM+AQZtClC3mOm2qPEDKwDNdSD+Q2DDv9o4dHSShCtQBZ4ni4PgO6mBMRCaoq
	 Ur2qnKjUd3EdQ4f6P0qKTVaY+SesQimyTn5SUlmbOZyUcZszVqrUM+etS2dYSKBn9fe13
	 ANKiNyZd1ttnRY1BZOARIpWO3oMxypYXb1oHT8aOvxqO3nSWi++qE56uie/x8r0d2/M1x
	 ibGK+tyeAvTBdtahRYQeSOyMS0ogyxT8kNtxcVIRpeLFCGPxTdJdVl9Y3qRF4MQzO5MLU
	 BzzXJgaBOINj3eIyC2KciOl6FeuwO/CSkjLdsav/HICufN4iWR7HR4zEKVBtbTOdWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=boZO5vPzSrWl8HzjWck+NfjO9hpq7lVSWQ+ss59vyGc=;
	b=SMu+eWlrs4gkul73SqNqRZhtFuJFlUatj3Qv9GKI0xGF1kCJTSBDsvJJewQ0d9gsFk8u
	 wICIK3nsr3ezoxEGzU2RIaQK3dZj4BeAq6SC4kVyXWSiGXw/s65aVwquptW3AEJl+VWKZ
	 a3TNX89vlyRAwE60HF1XmFwNZGkXZKnGKhkF0CNsdK6lK86Lpg7FqIFQMfYEg0gg1h++R
	 +GVqZze/SyyYWcJCSBAuNuSB5jrZZEtZEFjxUaPr7ofaUa5XWv2n1sL7eYChGFxbUfcIH
	 J0HlVbwcr9WpR6L7XO0cKWizCkyom6Fb9yYsdwhI33ihjamBx+gOsFo6YgqO9xw7fJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S2bbHoDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AB4606A329;
	Wed, 16 Dec 2026 16:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S2bbHoDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5415F1F00936;
	Wed, 16 Dec 2026 16:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438025;
	bh=boZO5vPzSrWl8HzjWck+NfjO9hpq7lVSWQ+ss59vyGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S2bbHoDH8nERpr5Lr9MLKIxn7XnM159cIycYvCUu/J36NIWJHNH/7YUfCJgIKimXt
	 G+rHEdMX76YVusIssGIvceKiBnKQVna7VBIeMcwIfefEKENlEo078gjMDxWMhV6mpG
	 HlTYir+4Go2XMmYFn70UgsnsN32tcjje+LwQA3WM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 196/986] RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command
Date: Wed, 16 Dec 2026 15:40:55 +0100
Message-ID: <20261216145334.184499541@linuxfoundation.org>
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
index b1a6a61490a13..7fcad8b9b05eb 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -2242,7 +2242,7 @@ static int nldev_stat_del_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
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



