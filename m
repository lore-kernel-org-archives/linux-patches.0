Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438385;
	b=wIGvFpmyQYfxtI+W33nHK1MOXo1hL05xaBqAqIVGaXWahNzLEwTOSMuF0fmrNRVoBfM0
	 E0+JgLkP3NRIkjHeTa/COoZiHLVwMbfFF/hz+1miu7PgvwP/OY8WpQi9D2VWPKhQBETsM
	 95MheE9RGr0atJs6LwV36iOx2A3Mnrt6LVtsgwD7IiwPQZyqEJen9qmqxLjgGxv7GJCYb
	 U0rEP26y0ZBeLp9PCLCm8r/WZ6FAtqUTnFzkJilULxxpOyCn4UWdzsIprgk+o+3u6Zy0P
	 QWvorezDNlF5NTzBf0jaRD6L2yVZZSQQfeWi3Q4mASli7vXCn4jSph86+ER6qzLanUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/1UClIX70SxowM9e7u/Rso6y65Ub5ELrP/Re3FBcUNY=;
	b=xSytAuhPyzTe/pDz4cUJuAyTdnvi2HR9zto2HLgyRkwYwq01yVwjSp/Ap4Xi75GuezR/
	 Ch9cIbkyFUeyc51+TJRJmxbAOObOTxLbl2FPqP6AIGuHwNTTtPeoVYU4sGjJDqsvMs7yv
	 5Q3F4QCjlZ5j7fDlGxd0VlVzunY77KYS/imj+oB+nMthgv/DTNKOAuk7055CuuBV24iTF
	 Qju6DabttPsUhlfOzbnu6euaiGr+jz+XMGsTQsKodtKDltO6zgZE165X3w+3///MM/zr3
	 +UXqGOnOto+cMk/I5v45rERInXxHH7k5Zsp1EraiPkcLMyHFVhjx+HAgckAk1SI0aWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H0d2EmsF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE113606A31D;
	Wed, 16 Dec 2026 16:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H0d2EmsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2439B1F00936;
	Wed, 16 Dec 2026 16:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438385;
	bh=/1UClIX70SxowM9e7u/Rso6y65Ub5ELrP/Re3FBcUNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H0d2EmsFHak4bCMSxX26KCCVE8VGtvhT2u7/jNl47VXTlN2EsHf/tdfoUEAuUxw+8
	 r4rjW0EJXK3NA4tKYsuSIbVRKuaWb8J8x/TvFv/bb3Px7bogzVq9kgkuJDo5/eYe5M
	 eRNDYRacySAAqdwrNo8ON7jgeXISxbq90ZVCg/8M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 325/986] ALSA: memalloc: Fix DMA allocation retry cleanup
Date: Wed, 16 Dec 2026 15:43:04 +0100
Message-ID: <20261216145337.112330041@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 9a4a81718b057eb8768ea87aceacafdfaf3a8b38 ]

do_alloc_pages() retries allocation with lower DMA zones when the
allocated address exceeds the device's coherent DMA mask.

However, the previous allocation is not freed before retrying,
leaking the allocated pages.

Also, if no suitable DMA zone is available, the function can return
an allocation outside the device's DMA mask.

Avoid retrying GFP_DMA32 after GFP_DMA has been selected, and skip
the DMA mask check when the coherent DMA mask is unset.

Free the allocated pages before retrying and return NULL when no
suitable allocation can be obtained.

Fixes: dd164fbfdc20 ("ALSA: memalloc: Drop special handling of GFP for CONTINUOUS allocation")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Link: https://patch.msgid.link/20261119104859.2807-1-sreekuttan2156239@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/memalloc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/core/memalloc.c b/sound/core/memalloc.c
index e2887c9a24631..df42015715b86 100644
--- a/sound/core/memalloc.c
+++ b/sound/core/memalloc.c
@@ -294,17 +294,21 @@ static void *do_alloc_pages(struct device *dev, size_t size, dma_addr_t *addr,
 	if (!p)
 		return NULL;
 	*addr = page_to_phys(virt_to_page(p));
-	if (!dev)
+	if (!dev || !dev->coherent_dma_mask)
 		return p;
 	if ((*addr + size - 1) & ~dev->coherent_dma_mask) {
-		if (IS_ENABLED(CONFIG_ZONE_DMA32) && !(gfp & GFP_DMA32)) {
+		if (IS_ENABLED(CONFIG_ZONE_DMA32) && !(gfp & (GFP_DMA32 | GFP_DMA))) {
+			free_pages_exact(p, size);
 			gfp |= GFP_DMA32;
 			goto again;
 		}
 		if (IS_ENABLED(CONFIG_ZONE_DMA) && !(gfp & GFP_DMA)) {
+			free_pages_exact(p, size);
 			gfp = (gfp & ~GFP_DMA32) | GFP_DMA;
 			goto again;
 		}
+		free_pages_exact(p, size);
+		return NULL;
 	}
 #ifdef CONFIG_X86
 	if (wc)
-- 
2.53.0



