Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433881;
	b=pKLopC1xjv5AK8ev32EvJNx9hAAo47PAfEWq+QSe5gaglyzWFzoSsY7ZT7EqZ3/0fXLc
	 Lw2ISeBOIfA8RYkwpMgpF10z6VXJdfO6FhkPBGef9dyZJ9sGqRYe7HbGNYN3idQiv96VA
	 Wz9rl6WvIV2fYkqBOH1KvGM09mhX45RIx4YeIzI+lVdQdGTuhg3Jm05zJm8/LpnXMZlIh
	 usFrJU5zUEy5yxkTuqEoM7CPdJ3vEy22EfQa0TChwfK/TyXQVcTAxIbEkb+s82nG29dFk
	 5bz8hzjBZvTRMGvefl3HugtGmxs3GZq708E9kgyD5A7jwF6GyuZnJRfdR+xTWUB1IAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p/BZUKm702cMCSf6680kq8TXl7+55P13Dcfe9E4QYqA=;
	b=XXT6Q1NcLG43KXMXvSZzNbvbCDUyuUA0nEkMJ6KL4a+7MRuMEYcBIfhIzu5LNHgnekI7
	 b+7KOMbgOetV+hHsYT6DYvDnbwouIG1sNrQCsDWnSHt7KCqaRLouFK5c7X54jM4C2TV8D
	 9wTWgqMIz9lf5nHribaIXTzZLyvrA1UEmIfMY4/Til+zI/WW/+rdnlknECV0XlwUR8Xs8
	 MLzbpcPu93ZRQ53ZN07veZyporUxxE4l3802v/CdjMVAy0ETdcARhIZa/QFa46JxdsqWN
	 tWNA12Z5rAfwjc2czrWRxHrYQFOGaArW06InmJLrnXFSfsANEVycgXnUdKYsXBTi3Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNYjp3oi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DA0606A31D;
	Wed, 16 Dec 2026 15:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNYjp3oi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29071F00936;
	Wed, 16 Dec 2026 15:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433881;
	bh=p/BZUKm702cMCSf6680kq8TXl7+55P13Dcfe9E4QYqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hNYjp3oikQib/BDzvwLEVkX+4HdT1WXyxZ3EA/OqW2qZTHDYc4ByGArC6GDr4nTZP
	 FpdO3zwupJ566okPZp3pNv7w6WIWvvNVCcMRJehHQxJQM6bmFAWqTNLLVZRXLhpYQ9
	 6bVQMtJ2VpUgMUnfQawnH/244fhRiCgBHs+Coj6k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0354/1124] ALSA: memalloc: Fix DMA allocation retry cleanup
Date: Wed, 16 Dec 2026 15:41:35 +0100
Message-ID: <20261216145351.293999058@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 3118bb14231ce..c77880899904e 100644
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



