Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433471;
	b=FJ0anWyVXshM2d55x+Ymp4YDf+k4PCPevVe45S25uPnhAjUzfj0KpBtWRMECxth2QPpA
	 rE67nEobkvk25cBFA1sXW3Edydv4TeYNANxxUetYqn6jB7n5fdMi4mqOHxIog//2W/qp6
	 CeMbqb7Ek11m9BsMRZmI78zuWzfbxTVqH3LAbMIMnVVZCF0dgFGhIObOps0J4pOlXQGXR
	 06LGzFgNTb9t4iVR3sBn1mc6yJ85qbXxpU4r18HWST/lvNHsGmqzcK5HLpRHlgPX9G8Mm
	 sKEh735iIbgRlRj2Vljh3ecS9DfE/fB4ubGoQvmYVTxC7aWRl1t7ZbsT5+F1K+Mlc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7nT3NqDOHTfluNUg9qFO0cId2kUWcAEad4HENocrUE0=;
	b=k180lAM4MuMhfMRAwAAF92SlEGC38si24o5T09v4YUylO54epF3cFCnh+GcFi9kBbV42
	 Fvg4YcwBrTPHNlDdOR0B1kI2cVlLJ1LTiMzXRXiZbLmXXfQSceziTwnVUmohpGYy66pRv
	 PrLTdhrQ82PWgWyTP2wxVLIa30oSx8JkiZgdztN5ebEvalHjwcPvhV0IuVxRJnu9EfYEW
	 ZOuCnMAJrtX0mCUIy+rjMBmBepDbBVfz6G0X9JfaaZV9Hhqetrr2afiyQXND2ZmE7VpEH
	 8BkJ5DxRTT6TtiREOX9Xg9+C7Rn+hNgZlc4SJGgKryKRBEveia5vKaYPvR8IQgiTO/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yUXrWPW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7008E606A31D;
	Wed, 16 Dec 2026 15:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yUXrWPW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B9C1F00936;
	Wed, 16 Dec 2026 15:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433471;
	bh=7nT3NqDOHTfluNUg9qFO0cId2kUWcAEad4HENocrUE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yUXrWPW10l1RVp7sQWB5jp1JayzCko9S3W873U3IzfPOXRxMEh01ApmGht8Hqr4vb
	 5XVlosQz9sz9Kad4KYex09pAEv5DKIWbL92AwTO6I46guNN5otH+07hdjjWmIeFjXo
	 zgjipvp3K7F3qX/aCy8Gebo1pPPqakyA37r1pA6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0199/1124] RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command
Date: Wed, 16 Dec 2026 15:39:00 +0100
Message-ID: <20261216145347.515800465@linuxfoundation.org>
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
index 0602e4d38aa5a..953406531cd54 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -2316,7 +2316,7 @@ static int nldev_stat_del_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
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



