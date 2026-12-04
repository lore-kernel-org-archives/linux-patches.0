Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384830;
	b=Hz9nyhSmm5BBJtJ4Z3LWDVlNdR6NO6AW+eqh0GxzyDsqAuGXUrpDxOv0BcVwpKfr1KXH
	 FPKojlgjRrPZnc1AGTvqTY9cR94Zq1fVEeF3UO8nIhAH2OwzYSykvXEpKzBYva/Y/i3k4
	 Rb1BCKXFPTjOBrguL+xrWpF85t8H545nEz3/TtJ4OtHjZhM6Z3JgLAnmdvDWPP1bgVkjp
	 /MMnqTaNFnEgJyPqRAXGRC8yNCD/woUuXY5PF2tPS37A5Muk7CMMKhEq910hmcfN0Jl/d
	 pAEaFuDrpCzMsVXnACFjzoLqsCrTyZTAGv8duErri7T0aelBdU2ga85dKFkEJ/CpPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yavqrEs4+oPUcYQjhscY+ZRCH4xZ4ywFOHGGDOCPlrA=;
	b=eOYKMSk7npwUVd1ubWgda9R8KqV2UHflWE6i0YM9pATbx0Jy061VPXZFMB0iRCfLziIp
	 ejrkN550W0KUnmAD1UcBhiNVRlZ26JC4+WwsDhg7ul1Ko3JhEyfD+cxQ57o3DSw2XcOJy
	 DYb1ZS7+YxFPkHmraHIdlIc23lCiXzDR7hdVzYp3CIecIj+FtQ7jfmbobiFJWD2yZAIfd
	 HGcTbbo4r7HxZYObdfz0MB+cvCk7z360vjs3FIhvQ1jCtCcEeCALBQaMTLQHxWoQ5ZLho
	 I1zAPUziz+paEBAk5HP6o+3e4KPpwKfcxm8Z3iLot/j5y9AzWkpGmqbstab27F3NR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IkDXGmNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371B5606A322;
	Fri,  4 Dec 2026 11:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IkDXGmNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AC31F00897;
	Fri,  4 Dec 2026 11:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384830;
	bh=yavqrEs4+oPUcYQjhscY+ZRCH4xZ4ywFOHGGDOCPlrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IkDXGmNj9+Lda1gp7MJAbKSjkZ9hQD5l8JcA9R4JBTPAf205Wknb6iHvPZ/AxANew
	 m0Y6BsIDZQ6JFfK4SGTpwwLVtbDNK1OVW2DFGAedB2nBo/9ZR/jnx9UPxsu1XNVfkW
	 8J3IvQi23qMifrkNxU+wO/N5DdQmctefinT4OF0o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0311/1167] wifi: ath12k: fix truncated TX buffer DMA address in MSDU ext descriptor
Date: Fri,  4 Dec 2026 18:55:38 +0900
Message-ID: <20261204100710.119460198@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

[ Upstream commit 979ecb88ed3528e08dd7f87b90b029374226ca84 ]

ath12k_wifi7_hal_tx_cmd_ext_desc_setup() programs the low 32 bits of the
TX buffer physical address into HAL_TX_MSDU_EXT_INFO0_BUF_PTR_LO but
hardcodes the high bits field HAL_TX_MSDU_EXT_INFO1_BUF_PTR_HI to 0x0.

dma_addr_t is 64-bit on platforms with CONFIG_ARCH_DMA_ADDR_T_64BIT, so
whenever a TX buffer is mapped above the 4 GB boundary the upper bits of
paddr are dropped and the firmware is handed a truncated address,
leading to potential TX failures.

Write the upper bits of paddr into BUF_PTR_HI to fix this issue.

Issue found during code review, compile tested only.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Link: https://patch.msgid.link/20260818-ath12k-truncated-tx-dma-addr-v1-1-ead978969371@oss.qualcomm.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[ sashal: Applied the one-line upstream change to dp_tx.c at the pre-rename location, with the function named ath12k_hal_tx_cmd_ext_desc_setup(), since the wifi7 subdirectory and its function prefix don't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath12k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_tx.c b/drivers/net/wireless/ath/ath12k/dp_tx.c
index cd5cc64ed541a..ccf78073decd7 100644
--- a/drivers/net/wireless/ath/ath12k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_tx.c
@@ -111,7 +111,7 @@ static void ath12k_hal_tx_cmd_ext_desc_setup(struct ath12k_base *ab,
 {
 	tcl_ext_cmd->info0 = le32_encode_bits(ti->paddr,
 					      HAL_TX_MSDU_EXT_INFO0_BUF_PTR_LO);
-	tcl_ext_cmd->info1 = le32_encode_bits(0x0,
+	tcl_ext_cmd->info1 = le32_encode_bits((u64)ti->paddr >> HAL_ADDR_MSB_REG_SHIFT,
 					      HAL_TX_MSDU_EXT_INFO1_BUF_PTR_HI) |
 			       le32_encode_bits(ti->data_len,
 						HAL_TX_MSDU_EXT_INFO1_BUF_LEN);
-- 
2.53.0



