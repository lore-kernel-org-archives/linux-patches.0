Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433440;
	b=AWmG8XRj2GCUviqm0YDyMbiWc8C6Dl27T80Xt5EKL8SqaGGt/NeZsfQtIdYv7gjupEot
	 kuP+nLlPVh/tj1Ie1NJjdg2101a+teVvSo+z6qbzBq/FfEYJLVZMNwUPCoDJes+FaIrsP
	 9WPBHU+tFwL7aDgqeg8TofJLBMzAYasyxLVkxPPiIJAfLhnRPnp1qx6io2rePiFNsdFbT
	 cIYdEmXGWPSj14n6CO7PN6G3He848PKwNzuDZ7KnXHUgQOMN/rJBDseIPJzbN6rCsx/5B
	 cXM/hYG/Zwc3sUQBrzqGumGnRWa1S3dPgQeIMTDhKq7+JembclABpM+RFVSof0vhqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CpCFvRmYrEs+ME0YL8etphW54fhQOCKZ5jHqNiwTd6s=;
	b=Ci+auW+sFLfMNZnX7wbQumZS3Sk4iem0tyAdEvRq1+1OCxrEKTB1OingQa6mcZ9rBkAL
	 wTSPV+/jqkG/fUecn2uA3MiE2DlLmCltYJMw4HJOmeakiOjixQ6OHkBV/7+I+juOaMNPR
	 uMc1v7/4G0EyWYIslI8fTNKWpHHsJvvV+mppz9ShP/jqpy8QBD6V0Ezkn+TouwX0GbbWx
	 D8D/s1xKgiam1LsL2IqezOA1s08KjqxrPCmpw80URfIRQnvJv/YH1KTQ4K7VE3LHs560k
	 ky1lG7wY4mn7b/SCih4/MqY57bbHicrr06Lf4VAe7W9SInc1UR3ZLYfdu7M320CF2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Om40Sjl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B141606A320;
	Wed, 16 Dec 2026 15:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Om40Sjl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5831F00936;
	Wed, 16 Dec 2026 15:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433440;
	bh=CpCFvRmYrEs+ME0YL8etphW54fhQOCKZ5jHqNiwTd6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Om40Sjl0MG6BIqpBgua9H1rZJf5kC7thvrZOBQN63yMpqQANBj2UQbtjddwO4oK2v
	 qi46an8vh2HnNhvvJ86LST+dmda5y08MYxO2LexMa2C6zQmzAXGX9IvfwQPKboiXY7
	 9slkdBZwJV3SlTMH7u65PefqyqkmBUGbAlWhV/r0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0198/1124] RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
Date: Wed, 16 Dec 2026 15:38:59 +0100
Message-ID: <20261216145347.493273049@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 849a5db54e1cb..0602e4d38aa5a 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -1304,7 +1304,8 @@ static int nldev_port_get_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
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



