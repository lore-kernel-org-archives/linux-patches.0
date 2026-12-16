Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442904;
	b=udT6bIyiNuYupGAUjStbOA0SGgAlHqBjXaJyfosMSXlTqeGIAMtpvtmhYZljtSkq//oE
	 kGMDXCM8WRAYijSa7EagL/G40hzTYG4qOEJP0r6RNlMsxU/iSLYTlSYyz5OtVvbrrQ0RU
	 KZEKjUs8LS2YtZIdByRndnOnPz7GoZCpm155woybueirof0aJ1oC1OFCIytL/9BucsnAo
	 IqOSwlxadfE6jkEyeeYCpG7n7JAtB99SCbnYBE4ZJw/AL+1beDri2TO44D0SdPWlnpFJ3
	 97UpzA9Gg9E9jwf2XWu0Vv4LfVi+WpaVws7QzNHzmjvpIzr6b8i8ZabrG+rJ5B2P+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SC1D7UblkZZIYKWcoeEgHEjcpi/+CCLXmdrQFnwI45g=;
	b=5RLPatiPJOCdW8bDvv1ROpsjPJ4xxoYRcQYws3OVwyPnE2C1iTl2JlSCaLe721Oer6pr
	 HXjxzuEq0X7rcxQG9jvRTtVHKSiy071a4negwEszK9KTEguaKGKUFY6SPcCvbp6VY+qTZ
	 o0iwpAmo7Xs65HJlPYxDtyd0miSnRf23XbW5DT1BCts1gUbXEkCx9rqEBLX1Xd0j+k8r7
	 lTsN8xZpVwKW6YHBl5kZv2CrVOtxzenXslvY0CxMlnuuRoB4vfQrMu0V/t+1S8l/LYTFo
	 4vlHMNNT4uN0LIe2SNiu9F3MisO6d6Tu8FJDnXynk9yIr16mq9icwsgSVt6fzV6lE0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mkpmrtgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAF9606A326;
	Wed, 16 Dec 2026 17:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mkpmrtgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616021F01565;
	Wed, 16 Dec 2026 17:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442903;
	bh=SC1D7UblkZZIYKWcoeEgHEjcpi/+CCLXmdrQFnwI45g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mkpmrtgZQ+oovvVzsm7Q5f3fxs7gNLcoXsfnDyNcyI1g/SpGpGq98X+eb/0HhXQvR
	 75zt93mENEXnB2FPRbDhbh66wKnc5s0aP+99vLlqHGH6H2b3J9msga0QIcudIgObcc
	 h+0D6ylSvxpdLPB9KKMmIt67ZLDZHx+ib/uqR2ms=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 164/631] RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command
Date: Wed, 16 Dec 2026 15:45:40 +0100
Message-ID: <20261216145258.500273711@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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



