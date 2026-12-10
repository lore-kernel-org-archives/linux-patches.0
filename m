Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915348;
	b=oaVRUCrkUjSyWfIZth1+7PmS/5KiaL6h0TY5sEIhb5rZ3AMT40t59ToeXrU9Ej2npGPx
	 Dyb+FT7XMtb5NDlLJEcdVzKeAO1HgHXus+LEQwa2qTxkoUtntIe3c74aH5DnxkJwcYxIT
	 k9kQYkljFR7O6T/g0p4ixg+nF/P+y+FGqQSmmzRyYUHWSq5rlYEqJM++oPv3CMY312THj
	 ti40zfnjTP8nppI0Ls/3SGARx2KK/qBIM4UKMm2gviyuRmLHCrZ7TqXvaK61bxnaVsBER
	 eRpT+VyZBk3CJ9ivvJc0oM7vLaLBHwqQiZ3hT96Rw0fobSDkVn/ZfNVmb2sbpmrx+kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+0DuOPun1SAldrr2OrFbA6NItnasVfJ4n8guELIKOkY=;
	b=IREz8jjdWm0MlqOudkf5xD0aM6Cb97VGICdqpSHdvrNrNirj9ByODNELIS8Flt3d1E6B
	 v+L2+B+9Dbw2tR/PxYZFVlDyuIhrlUEUJ8TeOc7ec/1TC5JFer3ogMnVs7LP8s0/Pglm+
	 pPixILjL0JJ348HTbdoIZFxfJE1LpRgr+OfF6RyYww0GOuZ8SkQ//gEUNvw4PpWT7Q30B
	 EKjZtqBCSynn0W14BiweVvzbow/Ynit1h7hY5rLBfl4I4jzw+u3wfUDC41yprKHFHjJ3R
	 FzYoYc1L/fZeXPWbYlZKykJOetCn+O3uJq8Y2LlpXS00iu48e9XFizlE3pXmLJN8nNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgYnWH24;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B3A606A32F;
	Thu, 10 Dec 2026 15:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgYnWH24
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389E61F00936;
	Thu, 10 Dec 2026 15:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915347;
	bh=+0DuOPun1SAldrr2OrFbA6NItnasVfJ4n8guELIKOkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kgYnWH24nu6t3Dtjnt3LVnxDSJgfRrw+L37EiVPp+euSbqEg/6tWSmsKlASEwpIsq
	 ndXf9Tuu+aTPAVdLOJF25z60EyeWEg9lCHvFPm6xHAPrxhpBNVvVChjqYWgtiGbJOH
	 h6WHoWeiVSwY4XHxhAXAfEn+t4lYtWE3a5ibp2Po=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jon Hunter <jonathanh@nvidia.com>,
	Brad Griffis <bgriffis@nvidia.com>,
	Ido Schimmel <idosch@idosch.org>,
	Furong Xu <0x1207@gmail.com>,
	Thierry Reding <treding@nvidia.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 590/592] net: stmmac: Apply new page pool parameters when SPH is enabled
Date: Thu, 10 Dec 2026 14:41:01 +0100
Message-ID: <20261210134047.104119301@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Furong Xu <0x1207@gmail.com>

commit cb6cc8ed77177c7553c2f8ac8605d32de58f43ac upstream.

Commit df542f669307 ("net: stmmac: Switch to zero-copy in
non-XDP RX path") makes DMA write received frame into buffer at offset
of NET_SKB_PAD and sets page pool parameters to sync from offset of
NET_SKB_PAD. But when Header Payload Split is enabled, the header is
written at offset of NET_SKB_PAD, while the payload is written at
offset of zero. Uncorrect offset parameter for the payload breaks dma
coherence [1] since both CPU and DMA touch the page buffer from offset
of zero which is not handled by the page pool sync parameter.

And in case the DMA cannot split the received frame, for example,
a large L2 frame, pp_params.max_len should grow to match the tail
of entire frame.

[1] https://lore.kernel.org/netdev/d465f277-bac7-439f-be1d-9a47dfe2d951@nvidia.com/

Reported-by: Jon Hunter <jonathanh@nvidia.com>
Reported-by: Brad Griffis <bgriffis@nvidia.com>
Suggested-by: Ido Schimmel <idosch@idosch.org>
Fixes: df542f669307 ("net: stmmac: Switch to zero-copy in non-XDP RX path")
Signed-off-by: Furong Xu <0x1207@gmail.com>
Tested-by: Jon Hunter <jonathanh@nvidia.com>
Tested-by: Thierry Reding <treding@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20250207085639.13580-1-0x1207@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -2054,6 +2054,11 @@ static int __alloc_dma_rx_desc_resources
 	pp_params.offset = stmmac_rx_offset(priv);
 	pp_params.max_len = STMMAC_MAX_RX_BUF_SIZE(num_pages);
 
+	if (priv->sph) {
+		pp_params.offset = 0;
+		pp_params.max_len += stmmac_rx_offset(priv);
+	}
+
 	rx_q->page_pool = page_pool_create(&pp_params);
 	if (IS_ERR(rx_q->page_pool)) {
 		ret = PTR_ERR(rx_q->page_pool);


