Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915353;
	b=jZ6t4mRnYdYaPGn/3EW6noc/TT/0F7v+/k+IyB/46wDFcTCG9E8+LlsUTGGus1D72OBS
	 FOBal8bvq9X2XOeUAnrMFOsaNOvbDaHZtszMMX9jbKJMERh2WE5fCTBhkaJ8uNc/Ftxaz
	 ym5Ac79fZL6vGagWrbwuidVGLTmCiBuD6Wn5ju4drINlZOuFk+deYwJ8v/6Jy5ewK5NQp
	 qZeG+fQnzysKxRIVutR149sl3cgFp55vdCbXq57LdgpS6+ejG7Kf+J4Lx7SAXKmORIw+C
	 0d7/MRczdXNHmtGieX/v1GO8V8L245ahZb6ACam9q3HOITs/r3+hAoFF3B9BHrFSxmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU2MASoVyc0Bs7cMtofkporvxq8CG8ZyFUA+hTCK2Dk=;
	b=MEoENgwF/hkft55vjzvtB6UsxwrIeMvq662NM1Q6evw9ohSpRve2CbcJMvxtKgTFv+jG
	 N4v/0KgbXEcVuCDzo2iw+Da1/o3f+rUu2ncVd3YNRlomoTo/opAnaz5MuI7jNcUgmgolg
	 Ya2XWMGIklXpwxYPOmCgMJsPOy3GlY0QXihBNifNpECeliEXecz6eUDvzTTredX/Bdeq2
	 yWzwIc2/flVqwYqDHU/Ut78m82g5l75vVfewckRY20HdatmorIovoaVjo1mIJzJGfbJ4M
	 a00ms+HMukQKlH2Rb/SKsii0x0O56qG3qYdhkPU3ydU5UxI/gSZNMeWxLXlgHrOLgrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8I8zdF2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DF0606A31D;
	Thu, 10 Dec 2026 15:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8I8zdF2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90061F0092B;
	Thu, 10 Dec 2026 15:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915353;
	bh=VU2MASoVyc0Bs7cMtofkporvxq8CG8ZyFUA+hTCK2Dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q8I8zdF2e5S9C9npt7316EujVgH4Fn3EOqlLcL0w9RnwK0QhxcnD8/BJWXxNcWZOI
	 G1C3SS+XPJdYsVoj7l4itMu9rURDTMTu6v/jG/M0ltCIodTU8tllgAeHooCgH3TrUE
	 QfQASvg7W1oD24Xb/8fGPDyCb12R2uFKQR5A2914=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 592/592] net: stmmac: clear stale buf->page after recycling on skb build failure
Date: Thu, 10 Dec 2026 14:41:03 +0100
Message-ID: <20261210134047.153323697@linuxfoundation.org>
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

From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

commit 0a7822e34a0bfde31b194ac3da3253e5032b44cc upstream.

In stmmac_rx(), when napi_build_skb() fails the descriptor page is
recycled back to the page pool with page_pool_recycle_direct(), but
buf->page is left pointing at the recycled page, unlike every other
consumption site in the function which clears the pointer after handing
the page away.

With the stale pointer stmmac_rx_refill() skips the replacement
allocation and programs the already-recycled page back into the RX
descriptor.

Clear buf->page on the napi_build_skb() failure path to keep the buffer
lifecycle consistent with the other consumption sites.

Fixes: df542f669307 ("net: stmmac: Switch to zero-copy in non-XDP RX path")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20260921-stmmac-fix-napi-build-skb-error-v1-1-3d54bf6d9bb6@oss.qualcomm.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5728,6 +5728,7 @@ read_again:
 			if (!skb) {
 				page_pool_recycle_direct(rx_q->page_pool,
 							 buf->page);
+				buf->page = NULL;
 				rx_dropped++;
 				error = 1;
 				goto drain_data;


