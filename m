Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440844;
	b=PCo1DYCWQoKHAtmGDbSqusBFnLOFf0jqwyHJHP9apuUGlfrHdGFvK2186mzJUfltWna8
	 7TpZZ88EW7oGAge7pLgCzEcH0eIE3HWsoXIcAEFaGZEsPndV+jhBQzZiyz060RPW4C10G
	 8Ap4z6OCaUtWJQIb6NpFip2K8wCFaSKtNP//fD91pQJzJa9mcR8Lsple4sby73FxSRnzB
	 oer8CAUDCwqCLh85o8rlOpqNr5anwCHKIFqynWjxN3aRGYFL1FTbTIfnV0fLZYJ1sCXgj
	 zIZf9lsmx7wY0+E2sWhXwvSXrMGScHoBAc5zShD94Qb/YgU+HBG9YVoJCFCwJG5UJng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpgluGEXok7e4ysFHuJB4lAfdBGqHaKztcn0khuSLAU=;
	b=kbqPHGRAVrpn5vPy3NOApDmZoKOFtESU3E+EIqpWjTiUQgh4ihjb/ygeL8m9uhB54XJc
	 wWbBUp9BCEzTHciRgypew1tQmO/lGUXSP12kavi+nKeWx2WdYD0xhe9nSGaaGGHhtjCrm
	 pumYeeBPdyPHAR1pC+FY7uUbDmg/OuaTfdMCVnBAdsQ5WqaKL3DCwVOretDpHAXSY2U/D
	 ihoJkkEp4qyNKfg72R4d6PATPWs5Y2cNVxTjYwlEdcNtT7UVu7iB4VHs0GXRuXuiFnBLm
	 XCurXfCsaOILFOilkKm0ppM/hHG2Phr4/qzRWsjHS9U3r8GOdf0uEYWeKqXg6ITznYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AJpt86Cu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24F7606A320;
	Wed, 16 Dec 2026 17:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AJpt86Cu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CE51F00936;
	Wed, 16 Dec 2026 17:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440844;
	bh=TpgluGEXok7e4ysFHuJB4lAfdBGqHaKztcn0khuSLAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AJpt86CuKHJlFrEsc26axiyOYyCNIxAfZSrFzu4E9lc8DkUIq3whkYNnJQrfBX4EF
	 c8YTUrgN2mGr7j9I0LtOtTFpcdoqWdc9g/bCRGfolTe7odK3lKfEFt7bU9UoSGcvMZ
	 oP/0uJ46E81LZfBwxgSqoszh+PVo0BYBI+KvayBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolaos Gkarlis <nickgarlis@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 212/747] RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command
Date: Wed, 16 Dec 2026 15:44:42 +0100
Message-ID: <20261216145311.540968830@linuxfoundation.org>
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
index 929865560b66c..0e9e8f4529ec1 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -2235,7 +2235,7 @@ static int nldev_stat_del_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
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



