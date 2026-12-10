Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911083;
	b=TmO2cSnDIcfT2yF0HejIRInX0DrTfVSqOo0MH1SZ6MgUEjjDjqkw3Pz/i8UiiVmm9wdh
	 pwRwqxBzpcaA/3QrczBWyVr7J/UClaaG+YsxaO5ZapHlDzY6RvNlY2aKnNDCO+C7VDzDK
	 i9j4B8zSC1ayzZe/Fwo9AOKH8EjMheOVf0RyghI37P7+WbdKyJDYjzqnPqG9iNzNxzKlk
	 Tw90Q/Rcunn+//dtPmKfCpOM+nSj+oLPEKwdpilpmFFwZOzm7jKlER3KiVvvInytmXlWt
	 bxaSR/nqSk1bS09eHmsfU6Juwh05MHqNXy85aADcunbL25qBIR0J+RBwOtwi5rpKHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=apB6XuupCZuy/QV6gc1xtlljctCNGCgO3bjrjNOKevA=;
	b=E623FI47pD10IiNWma6mmxDeMBDDJ69CkMRVWL6iwcqKuEQFXmScfl9KXPNDcPpnXa1S
	 p+2VU9Ky+hLSJ16EO6VFFr331/qy7Mx3nvTWkPPgZoZInjXmuqyPo/Y1b/28EkecDZBkO
	 nm5t72MOUpFgBAL+DQlZ8ixyclXdWlC+A1nKkJVLQvSgPa0wEPVqT4ngZzTrIpcdjWC5W
	 JxzI6hLXRmXMhPn2o09fT6qiuqRNv8G56rLdmT4HhWI1tj4OL224bsq1sCNFOesWUmNLK
	 v8ec4RPhHWd0RJ4LyPrXnbYJ+yKO7c5CPZ0BsOI4xXaG9xpqaD00ZvvAGTx4jy1IptQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6kaYEaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3D4606A31D;
	Thu, 10 Dec 2026 13:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6kaYEaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8911F00936;
	Thu, 10 Dec 2026 13:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911082;
	bh=apB6XuupCZuy/QV6gc1xtlljctCNGCgO3bjrjNOKevA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6kaYEaUU9yspu78Mui+p8WimahVxqO3tWJ5A543tnE9t4Eo+46zVASw02WCiCbo5
	 xUHPgj9Gpqv4VKs9hwE9ZRi29Ipx18f9zJJrFv5jins6dsps9d/e7PK/dPdR2yqfTd
	 R6Z3h8LIgHp10l/adLvz8os+ZQYIZf9VE4Ge8HaQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 342/509] drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()
Date: Thu, 10 Dec 2026 14:38:09 +0100
Message-ID: <20261210134032.416395585@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 006c69fd0b6f7204da97aef8fc7ba05f2c597d80 ]

of_graph_is_present() returns true when a port or ports node exists in
Device Tree even if it has zero enabled endpoint children. In that
case, for_each_endpoint_of_node() in mtk_drm_of_ddp_path_build()
executes zero iterations and 'if (ret)' evaluates an uninitialized
stack variable, aborting probe with stack garbage.

Initialize ret to 0.

Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
build. Verified by building drivers/gpu/drm/mediatek/mtk_drm_drv.o
with LLVM=1 W=1 (-Werror) and -Wconditional-uninitialized; not
runtime-tested on MediaTek SoC hardware.

Fixes: 4c932840db1d ("drm/mediatek: Implement OF graphs support for display paths")
Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261119171053.1537233-1-irogers@google.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_drm_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_drm_drv.c b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
index dc8e3e917dd77..99cacbe34ee74 100644
--- a/drivers/gpu/drm/mediatek/mtk_drm_drv.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
@@ -1006,7 +1006,7 @@ static int mtk_drm_of_ddp_path_build(struct device *dev, struct device_node *nod
 	struct device_node *ep_node;
 	struct of_endpoint of_ep;
 	bool output_present[MAX_CRTC] = { false };
-	int ret;
+	int ret = 0;
 
 	for_each_endpoint_of_node(node, ep_node) {
 		ret = of_graph_parse_endpoint(ep_node, &of_ep);
-- 
2.53.0



