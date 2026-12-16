Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442901;
	b=FaDe0OT0LlvSws9eVMQYIagG9fljSIYjAtpvABeC8xVqF74N5LZqfe30Kpg6m+442veh
	 kdYCq/laAP9hbU+pD1l3ra7hLglGrKCObDs6eLCDF9h5qfLsgZdxceudjFbBCPrWzhe45
	 E7wfHdOf4vThXl6hvDDlwn88W+LDoxhLJmcGsklPh60e15QjXPR2Lmjj9lqNXwlMSRieV
	 F9J4AyvoPqdipfb0DYnGfQ1ILKNtYqibhugAp2dCF/R5sd/8ytPCy+uOUVX3OxRZZ2lEg
	 KRUIPW44l/+tI9cKu5AO6dpIH8HbWUtzQJ4/pi10Ndxrdf8ZVHyo8kz0i9JIYjaYB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3fz714AUrgGHsvswrSLGesuBGy/o9tdU2xznKUZT5H0=;
	b=P8NcdHnSb1LcHNY+j6cQlFIjZcho0HCaPHZAUHWEoX7YZ5khNx1wKO8n3q0XusRBUxm8
	 bN5FfpRv6qbHxyqUc43nzgcdxuAJtythEQCoJgqTxh6ZOlHJIVZlraKKdPaKffR4f5QBS
	 4GvU7ygT7SAgOFA9HVRKPYhkh+fnwGspkeBeFDuNZW8zbwxZ/Oef9f6Gj/i/d1VJORr6n
	 D4vHDxqWE31UvrAp9Ep4i/6vbAJOEijosf97H22WTRIFe4XFppf0/XnCTL35cLObYX0T1
	 8U4ckGCh5975M5ygEjHUX56wX+C9Adg7UCk/uVV9zJYkrai+5D/aB+DlFGxcqOSXndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jW5tgPg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E741606A32E;
	Wed, 16 Dec 2026 17:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jW5tgPg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FB91F00936;
	Wed, 16 Dec 2026 17:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442901;
	bh=3fz714AUrgGHsvswrSLGesuBGy/o9tdU2xznKUZT5H0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jW5tgPg8L+3tuLqwzP3tWnbvRuwC8tgMBnl+2dwjYjVX29DHwSa4jWtJjDK1XzAvd
	 A/WJY0jufgCkuvfq5g3VfkB0dYPuVW9q33IqASKSX6JnZzJmXPFNllL2c3w2lZgcdw
	 NtLF9Bs6kC37+jqhZSAk9PnLdgPf7shg+jFBM/zc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 163/631] RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
Date: Wed, 16 Dec 2026 15:45:39 +0100
Message-ID: <20261216145258.474546163@linuxfoundation.org>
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



