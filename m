Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387481;
	b=dx23edYzFSGtQGYAAtXgF7mR/C8zfkke38KlV6WIX52Bfi8VhJ6PgDH0wObfKEaUy+AL
	 gaW3zqTCxakhd3jGxo3mj42Ray7RZSnEVnIbdgCIUOrtZ6w3i2RJQtTLYwuK4obxRsjwf
	 9NUZtRugppmnBCxEY0j22qnDn1DmnbzmN0/Fkxb0I/gc8XHoRKmI8VPQh7KVnSglB7w+k
	 p53+l1v0Fdo4RZasxk9sjobMOIj6NUzzPrFMVqgtOryoODDUQeNcMk4mBhSLhDBIMlJZy
	 Hkwgf73zlP3bRemYUJBfvjC9R6msSGEiyUTt4Q/SemWO6hzMjGUzr/OmP+LrFtbrSYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZforqdXX+mtATWNnjhd4vQzzhublB9ZFmnPxE8AumeE=;
	b=CE3hvfv/BwXW1+VlKXI6IdTk6i2rOn+cQAROoC2HB0tAGWw0sob69EqJlDwV62ozz/Hg
	 DHW7j542w/PdbZZ2egY2HTW3MI8QEZFRLBBEx8J6t7xL0W0skGcAjwo5LF797pgp2D1gR
	 rzyXPZtgcMjAdFqQXP3IMAYve6MuSLHXHMdMFE9Cwh/QSLKaJC4Wa98zfaNS1RGg4FGQH
	 mznSl/K5WwIjFVD++ItlqIteGV1zZwQG1m5nwi9B0L+wPlr7hcssfJrWvoIYB9FAH3XHS
	 iPTsdH72bkAjxBOE3CwI3Rw6j92jwwg75uTAvTNhAjrzoJVAsa3sotsjO7F0US02+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EFN9Ybqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A96C606A322;
	Fri,  4 Dec 2026 12:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EFN9Ybqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A471F00931;
	Fri,  4 Dec 2026 12:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387481;
	bh=ZforqdXX+mtATWNnjhd4vQzzhublB9ZFmnPxE8AumeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EFN9YbqwtWEUQdXZ/JcsW17xxB81RkR/F7EAKH2rZyCOvQMezawYQBaga7mQ39/+2
	 TwmTU+3tO7ke9IAD6AZCwiMMOkGOYAKEBXmpf+0WZndt6/OMdY9Q/QdxO7pdTkmvcF
	 jjSDI/3ZDOthPigEpbHc09D64oyfRIGwZGW1vjvw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Golla Nagendra <nagendra.golla@amd.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0261/1059] dmaengine: zynqmp_dma: Free sw_desc_pool on desc_pool_v alloc failure
Date: Fri,  4 Dec 2026 18:56:32 +0900
Message-ID: <20261204100651.031532826@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Golla Nagendra <nagendra.golla@amd.com>

[ Upstream commit 4ea99b14b3bd955d768666941e2e03ba186b52f5 ]

In zynqmp_dma_alloc_chan_resources(), sw_desc_pool is allocated before
desc_pool_v. If dma_alloc_coherent() for desc_pool_v fails, the function
currently exits through the runtime PM rollback path but leaves the
already allocated sw_desc_pool behind.

Add a dedicated err_free_sw_desc_pool label for the desc_pool_v failure
path, free sw_desc_pool there, then fall through to err_pm for
pm_runtime_put_autosuspend().

This keeps the error unwind symmetric and avoids leaking the software
descriptor pool on coherent descriptor allocation failure.

Fixes: b0cc417c1637 ("dmaengine: Add Xilinx zynqmp dma engine driver support")
Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260814045616.1661199-3-nagendra.golla@amd.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma/xilinx/zynqmp_dma.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 217f33f12aa82..e5f0eb8489ade 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -504,8 +504,10 @@ static int zynqmp_dma_alloc_chan_resources(struct dma_chan *dchan)
 					       (2 * ZYNQMP_DMA_DESC_SIZE(chan) *
 					       ZYNQMP_DMA_NUM_DESCS),
 					       &chan->desc_pool_p, GFP_KERNEL);
-	if (!chan->desc_pool_v)
-		return -ENOMEM;
+	if (!chan->desc_pool_v) {
+		ret = -ENOMEM;
+		goto err_free_sw_desc_pool;
+	}
 
 	for (i = 0; i < ZYNQMP_DMA_NUM_DESCS; i++) {
 		desc = chan->sw_desc_pool + i;
@@ -519,6 +521,9 @@ static int zynqmp_dma_alloc_chan_resources(struct dma_chan *dchan)
 
 	return ZYNQMP_DMA_NUM_DESCS;
 
+err_free_sw_desc_pool:
+	kfree(chan->sw_desc_pool);
+	chan->sw_desc_pool = NULL;
 err_pm:
 	pm_runtime_put_autosuspend(chan->dev);
 	return ret;
-- 
2.53.0



