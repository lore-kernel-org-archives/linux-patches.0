Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443406;
	b=A6KDYDQBgqdt+388pT9ONAeVBy1uqYvFPKtu+bPKy79Rd+YcwpWXtsHnX/kwe9KefXtP
	 goSSJCKXJhB/U+jI571+jPuRL8MWuFey95kW4JDDc7Z0VKroRkfK12QUnhuXPBDj5shYg
	 8e6UlMAyckT/CVRe7zB9iFAovyaTpo/UdbYGgiCZ2Lk3o5ggkR29EjtU/wuIRpLmCwBvM
	 /u/b0CqMweIIe2ToNXfgrMFv8JWh3k8N+y83WM3lGAXpPAeJFWsj3PXViI419PXKQBLOt
	 a3medGteYZE33eb95NeVKbmxszmxR4pnb/ShAVOrJVcBOwMr1nri8aBfaSsVeUWu5Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfvEoskyFyg0zU4cRzPhEcsFPyxzthI1WZM5mBIxEvo=;
	b=AqHEJP+weZb4Ytx/NM2pg0tPPUkIoNd+blAKgat4ceSTZxmsjAqqcdHs3W+E+N47qecP
	 X1HmqDfW44ZOFYfke/FMMEbgrvZUKW0hSH63JIDRmhDdKSqzbMqJQFkROBmrO3tPxVOY2
	 h+JMfKI3Qj3f3jYAhI0TeNNGnbn++5k/n3yTRZ0HHTNKTMjb0Ltn7KwmAinZJaAatB2fz
	 2XOV1qHNKc9FLUnW66mwOlhnnSxTtaH/4Q3QbQiM0tG7sc++n5H/ZBi+p2xSpbuQo6cG8
	 VfZ1ULY5VUnCnykNRqQN/UG7E8fWMVOOTzi2J84upGTs2o+EJ2bxpOdjYFAgreNTM8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HN5FK+/w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51AE606A31D;
	Wed, 16 Dec 2026 17:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HN5FK+/w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7A31F00936;
	Wed, 16 Dec 2026 17:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443405;
	bh=QfvEoskyFyg0zU4cRzPhEcsFPyxzthI1WZM5mBIxEvo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HN5FK+/wBlIF33baSI++FmzmOJwlOK7ge0B8o/wzcSK5BYKZuSsSAjh7SmYuYPghS
	 U5eAR9dOv76JgDqGXdZyDs9Knr7r6WjZ3iZaD3pqBNt3He0Yo37nmHJmt/IolsmXm3
	 CQnZoG89jZersnL/1xj8qRji0N2TysIHXZA9LCQE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 375/631] drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
Date: Wed, 16 Dec 2026 15:49:11 +0100
Message-ID: <20261216145304.020463900@linuxfoundation.org>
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

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

[ Upstream commit 1685620b70ec7a25b16602ae75faa2f1cd6c1760 ]

Just like mt2701, MediaTek mt8167 does not require an ARM supervisor mode
call to toggle HDMI output.

Fixes: 511cf7d12331 ("drm/mediatek: hdmi: Add MT8167 configuration")
Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261010115539.9237-6-l.scorcia@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
[ sashal: Adjusted the context to match the existing MT8167 field order without .ver_conf. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index e55ffa418e933..fefa96cc34a9e 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1799,6 +1799,7 @@ static const struct mtk_hdmi_conf mtk_hdmi_conf_mt2701 = {
 };
 
 static const struct mtk_hdmi_conf mtk_hdmi_conf_mt8167 = {
+	.tz_disabled = true,
 	.max_mode_clock = 148500,
 	.cea_modes_only = true,
 };
-- 
2.53.0



