Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916081;
	b=V908FOqZ1/4/zUCp0vBJa6TjOaT8xTMWg8YHZjPYmsOevX4r/nDZEC+Rpllzx5UED9Is
	 wvwqjgVpZuhNB7CXLmjnjsCl4NzLoaBJv8OAmrrIlQVqddIMx8kbLy56sVSStPn8cMp7F
	 h/TqbO/cOTKn6toYpmbg/9MHkhqtPZoAeW+kbbRiOJIMgXO8+ltTEyvioM1gAUmKno7CD
	 kHq5pDX1PA/dAA4CrEqqmyqTyPRa9c28lWpwPFkEP51lprPBx3DhgFzssIiHZL/FwLVeR
	 0gZ2iOszy8QSHasWJy5bWLftf94WTlfUCz0ixiAKG206jXiYaY6xrLth5wmypZmMaCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Li05JNk0Y5j9iPwIXY4BwHRDzpak6aDd4swcGJLGMA4=;
	b=weiOaOO2bVvFG+azGRcNRvItMGvQNRgXZdFsH8xerVucVfcB0N67Iwmp0yUO49dPQoZG
	 McyBdQd6EU1y2/e2Y/1SDvs8PpdxDkKJkZBochB2rm5klMND7mpcFOVehhPA9wfpR01J5
	 /oEPfa/tNPW0r0kuLrVrB6GX/05Vx5M/qT33LoZBIX4DXcqp+mgxbueY1RRqhV24UqXzB
	 ci3iLFAZ74UHlavAZa9rEPbxsnZ6SO++TJhUlDFqKwarzhlnsiRYCxPb0CW9tttny0cPm
	 OQ4NOKKpwSkahBsEGi0OacV6T58MK6K5UZhB/P6JB/rmU7i/t6PuqNxKUuVL4hjVHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pTEMD2FG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C68606A31A;
	Thu, 10 Dec 2026 15:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pTEMD2FG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9544E1F00936;
	Thu, 10 Dec 2026 15:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916081;
	bh=Li05JNk0Y5j9iPwIXY4BwHRDzpak6aDd4swcGJLGMA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pTEMD2FG8JFuv9JQsYspWQzlWft/RPcWc8CTmiSbKIlwZEV5pwnj0ZfgOlk87r5le
	 6jT0HuAlBxo+ufnkW8XPPDXEpXPfSbeyByP4r7O22QsvW6zlbE+xeXTmzdg1bH22rI
	 anO5ZAYzlf0IB18RnBcBKfYfqHZ1vbjimZYPAyTU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ilia Snezhkov <iasnezhkov@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 227/502] drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
Date: Thu, 10 Dec 2026 14:36:15 +0100
Message-ID: <20261210134029.236010383@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Ilia Snezhkov <iasnezhkov@gmail.com>

[ Upstream commit 9f2c6b69cb73d3317f89b53a62dd0a9d7414be4f ]

Per struct mipi_dsi_host_ops .transfer() documentation in
include/drm/drm_mipi_dsi.h, on success .transfer() must return the
number of bytes transmitted for write packets or the number of bytes
received for read packets.

mtk_dsi_host_transfer() currently sets recv_cnt = 0 for non-read
messages, returning 0 instead of msg->tx_len. Callers checking for short
writes against msg->tx_len observe a spurious 0-byte transfer.

Return msg->tx_len on successful write transfers.

Found and drafted with an AI coding assistant.

Fixes: 21898816831f ("drm/mediatek: add dsi transfer function")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261126003311.49008-1-iasnezhkov@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_dsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dsi.c b/drivers/gpu/drm/mediatek/mtk_dsi.c
index 3d4b16191fd94..8fe06e830f996 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -1040,7 +1040,7 @@ static ssize_t mtk_dsi_host_transfer(struct mipi_dsi_host *host,
 		goto restore_dsi_mode;
 
 	if (!MTK_DSI_HOST_IS_READ(msg->type)) {
-		recv_cnt = 0;
+		recv_cnt = msg->tx_len;
 		goto restore_dsi_mode;
 	}
 
-- 
2.53.0



