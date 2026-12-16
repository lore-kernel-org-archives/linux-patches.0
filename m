Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441782;
	b=RTjoiWJGCWdv1WYgKzQWoo17GUdjd8JZ1rOYXzJQhXh8FgQXJNl2L5GIALULnUVH5ATB
	 eSujRRYBSviEjLOopoSQ4AvuiLjC77S0IviJeP/WAgCb7VsEVtJY0yp/9zozLpofMzf89
	 fHIvW/s0qyC4Oth2VBfMukuQGLVojcZ5pkJcjzFkuujge4ApdDKbsMujReL9S/I68t0nn
	 ZyZ4QmJsRhyJP7rMAnpHO/loFtGbqllZeay8f7egQHO4+XoABLYcO7doSfSel1gyMAhz4
	 9RDejAAvqpaHvp+qT94KJMKgs30cynun3S5BEeRtPVIDqZ8kyx9TajNyQxVIbWi6Fqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lUMos1hAs9gtf/v0vg42w/LLFpevA2pxOq1w6mrudWk=;
	b=MiXTxWnyODHaKaGXNjnjfK1mWikT70WuynmPLuYKd+mMfcdrh85AJpGH8hJU31UJm1CW
	 ZDmlox6VT0igUlkc6lvup4XoeEXzZRmLcxyYIX0jHyPRLDv/HUQ13cSsC5tr1AqSymhlX
	 LYeWNDjWWhh0rWv3/Cqtz8TyY9oj7NpFjGbz2NHVqA4VKQUlCM6ldrvvvZWalxUPfMoW8
	 h69hrLuVA3I0nlZQEtPvjOY23bhu4VQqZoEsfNPwhElGUZUBThQWcQbp+pqb+ZC9JO2we
	 A13fQqEYhnpH+aWjZ3mcyB52DFFRh+b6mf+HukM8oUkWJUTFNFB5luvpeOoSCOdnebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tkahn9DX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1337B606A31D;
	Wed, 16 Dec 2026 17:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tkahn9DX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66A8B1F00936;
	Wed, 16 Dec 2026 17:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441781;
	bh=lUMos1hAs9gtf/v0vg42w/LLFpevA2pxOq1w6mrudWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tkahn9DXHnbBBWfkiQ+Ncl1zzffoTLmL/iGZr/0zEmguUFv3TIen43KJ3sAhfRmCp
	 AI+c6spRZ3JzFMoz3sD9tSzuRMEYxq3lGTAjeIIlDA0zReFzdNCOSjw8Q2f8H0FDR0
	 aAUhDepiRgYlLeEe/4k+6yM7eoGQwCsGNn42nRwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.12 510/747] drm/mediatek: Keep the mutex node reference across deferred binds
Date: Wed, 16 Dec 2026 15:49:40 +0100
Message-ID: <20261216145319.671753761@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

commit 1b1dbdb20548d5f100b00ac14eed793196a9d2ff upstream.

mtk_drm_probe() acquires private->mutex_node and releases that reference
on probe failure or in mtk_drm_remove(). The component bind callback does
not acquire another reference, so it must not put the node when the mutex
platform device is not available.

If this bind failure propagates through component_master_add_with_match(),
the probe error path puts the same reference again. A bind attempted after
probe has returned can also leave the stored node without its reference
for a later bind or remove.

Remove the bind-time put and leave the node reference with its probe/remove
owner.

Fixes: 119f5173628a ("drm/mediatek: Add DRM Driver for Mediatek SoC MT8173.")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/confirmed-20261105-38-2e09963f1b23@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/mediatek/mtk_drm_drv.c |    1 -
 1 file changed, 1 deletion(-)

--- a/drivers/gpu/drm/mediatek/mtk_drm_drv.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
@@ -642,7 +642,6 @@ static int mtk_drm_bind(struct device *d
 	if (!pdev) {
 		dev_err(dev, "Waiting for disp-mutex device %pOF\n",
 			private->mutex_node);
-		of_node_put(private->mutex_node);
 		return -EPROBE_DEFER;
 	}
 


