Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912390;
	b=Kq71ZdYgFUb4yIOoQXUMnfXyiA35EPFfnOlf1TK2rSfXzlK3NFxRmNU6UBxQYZFRxRac
	 eAWtoT3BcH2F4Tj/rwPqIm5acb3gHdhNkOJ8Vr6el9FiHUnIo8rTmh2TbbsmDRmAuccHn
	 9QjCDNQFmSn4cf+SKt81meAaEq1zoyGPir6kt8m6/sTHBqPCo84A+pZGpMT5yLYRVdImI
	 yNtshplBPUl/xUgs+Yiko4ixMi9h5Gvrjk6Iy3yWAQ6EvQYpwb9Gjk15sDS9+iAUcWZPC
	 i8Nz+0WXiWTpiq57ypCVDSp/xBQnaiQbDc2IPw9lXtwsz9sg4YKi3+zEi+il1E906Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UqoTvJkEwk2FS8DjWmfeybjkr1kljW+Zs06x5PoBN4E=;
	b=vnkYNP6PV9AJBFfbh7L70k+A34UtLn1YyltJ44YKeAVEPDhJTBdAhuDMzTeSyI1MCogO
	 9E+s0V4DUPBCKbzejc2wIogM9R5mcQVOfUgFIMJfgbX3Dq/IDnXF0Ev6CZh4Moh1UfDsF
	 5kj2r2JyVV+efJEbu02TP2IMmABAgMpdobEAFXOwy1m5MIYjY6MW1+uOUWBs+knw7hhMa
	 WxlcueM/pTabwqjaDcDU5s3FJWnHns7JWND8NN4r46xD0uSU0ilv0SzNYdXmxK0GO+cEd
	 4NuQ4b3C8X7S6OJn9oXiYFAh3EgGFwxGGpD6tmrN6Dpw4n3gukt55/Z1G2aX6NO9EFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rlin22Yv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80038606A31A;
	Thu, 10 Dec 2026 14:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rlin22Yv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36941F0092B;
	Thu, 10 Dec 2026 14:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912390;
	bh=UqoTvJkEwk2FS8DjWmfeybjkr1kljW+Zs06x5PoBN4E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rlin22Yv0of9Be1VKX3GG25KJgrrZiwHNClML87ky4KKia1kkQ1/R4cgnEB05qM0y
	 227O7neNhE1CDv+8Yd8XUF+c5XA+nd6vVCvyyaUSFW2Z0w1yUUYvPaoWE08eCEpeIa
	 95peD/HBTjjvvyYBu5smlmFPyPmS1bdb83exWciQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 296/588] drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()
Date: Thu, 10 Dec 2026 14:36:08 +0100
Message-ID: <20261210134039.658168561@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 32fe574745e29..a584c9da63839 100644
--- a/drivers/gpu/drm/mediatek/mtk_drm_drv.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
@@ -1016,7 +1016,7 @@ static int mtk_drm_of_ddp_path_build(struct device *dev, struct device_node *nod
 	struct device_node *ep_node;
 	struct of_endpoint of_ep;
 	bool output_present[MAX_CRTC] = { false };
-	int ret;
+	int ret = 0;
 
 	for_each_endpoint_of_node(node, ep_node) {
 		ret = of_graph_parse_endpoint(ep_node, &of_ep);
-- 
2.53.0



