Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917363;
	b=IKPRWtC5pg09JXDYWNiH9Ddacd9yFrtH4NBRzAC8JAvfwu6UjKyDI29MBCwwly1Qizgl
	 wYwBKA3SXEIFTchT0TddA7K7X+iAHHl3mUUT7wi1Wxr7AUe4dhYskyPqFhBFclVdP2DUQ
	 JWRvC4kr+lFpTFCWzqXnBM4iw2mwnrf+Ba2A5rf4mtsUe3Jxfkm2tMrhIoYJgXomaieh6
	 45dMFsqdsH7VGB+13x5k9mMt2/voX9+6KVeNGb8HDnQKpEY2ebd75m+hDu1PqMjDFj5rc
	 GA9NBUw0fyV8/crvqdnE88DT8PAJ/Fw4+is0ztI5NZnwqyDOzc5wWQVnrd2AIsKhqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CS1lFdE7YgWOWN+ogWOXYVKWvkZD/V2tC7Q3dB01TL4=;
	b=DLJZUZMYUNltPL3G0xOzJVgQREasqAT9xvKVq8nyw6GbBNkCLJEROQ6aF06q6TVt25kU
	 9bCw+7Dt7BVN9jy80soYTiBItBPYMyfND+Chaw4hczgilf6AyFeE4Cd30YhRfZtpTvyt8
	 s0qLSzR0YOp8JthK6nKa1Ae7Yx3jkUYJQczhTrGMpkpg9Abee710wSQ81GuZLQIHmTNLZ
	 PsYGYVR46v115REKdUn70EJgTMO7PdXAEwlYLBWSJEdMbpf0MEgqCuj9NOKHr7whhg+r+
	 SqFwtjehBjvdcn1/YYsvDPrPF7gJ5xE4qwZJyISw6/6cruhN1twnpSPoZAWimN/Nppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gaewv1GZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207B2606A33E;
	Thu, 10 Dec 2026 15:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gaewv1GZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0291F0092B;
	Thu, 10 Dec 2026 15:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917362;
	bh=CS1lFdE7YgWOWN+ogWOXYVKWvkZD/V2tC7Q3dB01TL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gaewv1GZZ7hJkxdFUenbsJav5gUqDYVtMR0giRudAua5qeqayZZx048sJ1XG5rrsL
	 Mkn1SVNOh/ICSZTunQuYzVQtHbIeEjEg3Ir8vLvju0Ims8MRpYAYqwghtzsWjER+zH
	 eg/1AacRA8pNLron/6CKudfxftASgEuX4HhGFrv0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ilia Snezhkov <iasnezhkov@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 186/443] drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
Date: Thu, 10 Dec 2026 14:36:29 +0100
Message-ID: <20261210134025.054768528@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index efb57457a054c..c030efc7d7359 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -1039,7 +1039,7 @@ static ssize_t mtk_dsi_host_transfer(struct mipi_dsi_host *host,
 		goto restore_dsi_mode;
 
 	if (!MTK_DSI_HOST_IS_READ(msg->type)) {
-		recv_cnt = 0;
+		recv_cnt = msg->tx_len;
 		goto restore_dsi_mode;
 	}
 
-- 
2.53.0



