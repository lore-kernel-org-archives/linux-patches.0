Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910597;
	b=En9RvN4cxY2mHQ+akEF1OCxPBjeo4no/S8F3CQBkoq8GqZUBgRYSnxkB3txE+K8+tyyq
	 Ammk3nnGhB5OP7oG0ZN30GWLbLePLRKmuhdqZX3Zw+uKRjE3LUXa/rX4Y4K9NvMksktaw
	 Bjwg21NqmT0fy7X0sODuZVJ1x0pqk0zwd974JyPReb2mlroGgAoFMVtHe+AnQYHC0FCOj
	 Eh9rMzAMOKj0LJfbNniAbKgLbrW5qPR7wAVOcdmBwzh5C4jLt0rEducfJBW5g5E761Lyr
	 EaOwYKQMG7nDdoSRSqV7k9SzrsUgxSX1+qb7iGKuNs3Eb+NX1WluwX0KjO3gTQ5Y5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HNi09GOm5Z6Bb+2wrnBvJaBnenb0ujYspZFYaIdl4l8=;
	b=FcfCuIOdp/Zp6HwLc7NVOFBOnsWqH9mJmDT7LRbny3YrTOrvimGsk0dEO+RpgkzSlsAj
	 SeV8Br5LS/krDQ0SLesrHwkhNnIA833HbkEF2lvDeOyzNePEEIxUh43p0CzGD6H/DJQQ6
	 tQ8EI8mSyRenkyrEBnQlHlbFjkdi+YLmInG0EgoqcHMfpz6CPzoKQZN1292iloUFGw9+3
	 o72d2Xgwc87mx6vvZuUBNyRHy0NV2PvpMsrA21QrQPQSCtP0Sr9s9bgXslEq4luQKnKkh
	 K2wXnUCZD+XDZxEQXWVuev5CbZbNhrtWKMd1sXz1j/JVI8hdEsFZKJU4fkQBmc+6D7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tZoQxxIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1332606A31A;
	Thu, 10 Dec 2026 13:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tZoQxxIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83B91F0092B;
	Thu, 10 Dec 2026 13:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910597;
	bh=HNi09GOm5Z6Bb+2wrnBvJaBnenb0ujYspZFYaIdl4l8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tZoQxxIxuX/aP90VQa1TpSB5yt9kO1Nkfg0qEa7QauHS2lxu8bvZPhh6S1QnDI4y9
	 7XRTjx1n3b3k91KNSnM6PaN4p1W2Fx6SE8QVSoCsazLF3+eMEPDuLVpxywfRimvp9l
	 WWEP3jH6W0iwCi+oQf2vlKAyW6Nh8ehnhm2+wuJw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 170/509] drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
Date: Thu, 10 Dec 2026 14:35:17 +0100
Message-ID: <20261210134027.868181551@linuxfoundation.org>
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

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

[ Upstream commit 1685620b70ec7a25b16602ae75faa2f1cd6c1760 ]

Just like mt2701, MediaTek mt8167 does not require an ARM supervisor mode
call to toggle HDMI output.

Fixes: 511cf7d12331 ("drm/mediatek: hdmi: Add MT8167 configuration")
Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261010115539.9237-6-l.scorcia@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 738090a47176a..9896eaf81e7eb 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1214,6 +1214,7 @@ static const struct mtk_hdmi_conf mtk_hdmi_conf_mt2701 = {
 };
 
 static const struct mtk_hdmi_conf mtk_hdmi_conf_mt8167 = {
+	.tz_disabled = true,
 	.cea_modes_only = true,
 	.max_mode_clock = 148500,
 	.ver_conf = &mtk_hdmi_v1_ver_conf
-- 
2.53.0



