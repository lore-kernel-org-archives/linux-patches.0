Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869905;
	b=5BpYBOIQfLpoALBa7e+6AAZdXT3nqJPHqanYlxeeENm8me5wmdMwqvYMC9KqdcyjB7OP
	 8IJK21SLclhcg/ffpxZ2BwCBpgA4wrvZ7cP8PTwF8NPxJPmczJzC6+cuLz6A9WSC9XHtP
	 vwUFqcVFs7cdoXuk8/tdbRX4gLB7LvQaXAQ+sJArkkmcP4b3IKPl4wO+yaNnGq4Ti9GJR
	 aSdTxa5ZKz2qBrAzW3chUHMembLIvF97SRGg34DM0c5/cyjkFCSH6d46QohEwAEpuLCZw
	 dLHHhmaQrVV54kFgINlzqYqIpDiYOpty/8so3SqBznXB3z9qoul7FHc+Q1GwnM7M8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ySMI3jomR63O9OED87/MMAUWUI4s1ZiX7jYDKQM/HQE=;
	b=1C+mqE2HApXHiZlpEArS+vG2FR7Tqw9tcevcksL/IfdxNjsSIXO/UuW4XGkInhZ0c7Kf
	 ZpM/y6ekyXDK7my6pv6ZP+dECcxdfVlh0ktm1fbEegRAKyedjwSRZeOHT83JbXrQsFfU3
	 wS31yMETclsRimVI/AYtvl7kU49wI1L4+YUYFUJjmgtwep2PcNhpB8PaarJQhY0koTYS9
	 3d5xwz1gLvZg2BBbPzmqRcb2dk3IU2leueErXOihLZM9j11w6y6/OW3EJ3uQqfeVkRj9s
	 Jv9A5HyZs/66r8t3Bg31W+JrfWa/WW1snkpxncTBwowrroHBFUJ15YqQsuQNeJQgsbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0pieXREO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A17606A31A;
	Mon, 21 Dec 2026 16:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0pieXREO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319C51F000D9;
	Mon, 21 Dec 2026 16:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869904;
	bh=ySMI3jomR63O9OED87/MMAUWUI4s1ZiX7jYDKQM/HQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0pieXREOR5Z15SAOqAI4WxozfUiyEy7CQ4ceyv1mAP6t+0VKS5i15Xy/QBPw6qBYt
	 sjCi22x6b043pysatxsKb7HvNpN6p9EC2Vi6KNHU+ubBlR52plS0gKbnmYDanZiaEw
	 B0GD9iSXMStM1eWG3z25YAlty5XVLW/VEWLs0NLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Inki Dae <inki.dae@samsung.com>
Subject: [PATCH 6.18 177/336] drm/exynos: dpi: fix panel node reference leak
Date: Mon, 21 Dec 2026 16:51:58 +0100
Message-ID: <20261221155107.449395940@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Wentao Liang <vulab@iscas.ac.cn>

commit 869fdc8ba846ee6fec452cc34cf104f9f7142113 upstream.

exynos_dpi_parse_dt() stores a reference to the remote panel node
obtained with of_graph_get_remote_node(). Nothing ever drops it:
exynos_dpi_probe() only needs it to look the panel up with
of_drm_find_panel(), and the two parse error paths return without
releasing it either.

Release the reference once the panel has been looked up, and on the
error paths before returning.

DeepSeek-V4.1-Flash and OpenAI Codex were used for analysis and patch
preparation.

Fixes: 86418f90a4c1 ("drm: convert drivers to use of_graph_get_remote_node")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -170,12 +170,15 @@ static int exynos_dpi_parse_dt(struct ex
 		of_node_put(np);
 
 		vm = devm_kzalloc(dev, sizeof(*ctx->vm), GFP_KERNEL);
-		if (!vm)
+		if (!vm) {
+			of_node_put(ctx->panel_node);
 			return -ENOMEM;
+		}
 
 		ret = of_get_videomode(dn, vm, 0);
 		if (ret < 0) {
 			devm_kfree(dev, vm);
+			of_node_put(ctx->panel_node);
 			return ret;
 		}
 
@@ -232,6 +235,8 @@ struct drm_encoder *exynos_dpi_probe(str
 
 	if (ctx->panel_node) {
 		ctx->panel = of_drm_find_panel(ctx->panel_node);
+		of_node_put(ctx->panel_node);
+		ctx->panel_node = NULL;
 		if (IS_ERR(ctx->panel))
 			return ERR_CAST(ctx->panel);
 	}


