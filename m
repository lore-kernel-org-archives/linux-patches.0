Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439056;
	b=0sPqbAnsl681s4lYliMo/pARWsAAAHdCJaSOH6Gtc6UO5Po0asWI1z1diOHwnZZ+XIro
	 ZevfFah44MPlgiUOWH35IcEnIpHEG3dBS3B2dFGwYi69yjeLyBO7Iu7vWCg+S8EoRNAOB
	 W3wFnHqSS01li5M2Tw8vcOK09rLLPxVvaIPQFf7RlcuiwKsHaYs1FaaKQLVpqkKZ3HMbz
	 vAjGuJDFihNZBaaKMv41ClsvjzHt4H4XbFXVPk2iToLeAPvFGU04Dt1BNry1YFaMYRO7D
	 O363LJrbYQRhEthUZox531RGaeq26mGIQtzM5R/RVxDVQqPtRQZb4O2N70xvGzZuQ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rc7xq4Bb2Xsd5VLYVvF6Fsfg+g7EC57Y1sfGbWIIiOU=;
	b=XSVPHEqTdR+7a8E1tMZv7KF/c1MUBs9oIH2EkWjcX7hsOMzSf0uuv4C6slSzdoPuPVQm
	 t1qZ8qkLyQTU2fwEwl1EkpQzZW/aUEl8RKzbn9njA2mfeDVF2Z+a9OUIGjuS0IJN180pK
	 Uu2xwLzEYTG1HNffF/AMKlQ2RapMyCtWxxA/AolBwKI8phuo0LFPbcq/1BzLRJ6nuJfz8
	 uAxf09I3Gq0Mn+Aysz84L9ikttQYZypbdrxcyE9O9t1hFrrh3JO+3cRt4ksRXexabPCuU
	 MXe/EFMgxyMT5ads8jc0rbOSyK2FttdKIjYGtaiyG7x+3FJZS8tPUzk7hRvMECdpFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MVwZR07/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC57C606A683;
	Wed, 16 Dec 2026 16:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MVwZR07/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2130D1F00936;
	Wed, 16 Dec 2026 16:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439056;
	bh=Rc7xq4Bb2Xsd5VLYVvF6Fsfg+g7EC57Y1sfGbWIIiOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MVwZR07/4Qnh3tWOQNvquWwrddEgsaz3AGKeU9ZCzi7Y/v9zoy+G8u/zyDhjyP3sV
	 dqnry0HF6fZEXc/VkZLOzlDtNwJStRurCpfoQy/EtGkzfRYfSMIQv14PflKRzZN1oB
	 +aAMTBW1qnge2L66o53loiKZwolSbkrHFoWfs1zM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	Christian Gmeiner <cgmeiner@igalia.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>
Subject: [PATCH 6.18 563/986] drm/etnaviv: Release context id on failure
Date: Wed, 16 Dec 2026 15:47:02 +0100
Message-ID: <20261216145342.416417338@linuxfoundation.org>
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

From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

commit f6764fb95e197944bdacfdc718a43d7fd6529ee0 upstream.

Cleanup on the etnaviv_open() failure path is incomplete in that the
context id is left allocated. Fix it by adding proper onion unwind.

Failure mode is that when more than ETNAVIV_PTA_ENTRIES files are opened,
subsequent open attempts leak kernel memory via dangling XArray entries.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: d306788b6e1b ("drm/etnaviv: allocate unique ID per drm_file")
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: etnaviv@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.3+
Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>
Signed-off-by: Tvrtko Ursulin <tursulin@ursulin.net>
Link: https://lore.kernel.org/r/20261203143607.7351-1-tvrtko.ursulin@igalia.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -78,7 +78,7 @@ static int etnaviv_open(struct drm_devic
 					      priv->cmdbuf_suballoc);
 	if (!ctx->mmu) {
 		ret = -ENOMEM;
-		goto out_free;
+		goto out_id;
 	}
 
 	for (i = 0; i < ETNA_MAX_PIPES; i++) {
@@ -97,6 +97,8 @@ static int etnaviv_open(struct drm_devic
 
 	return 0;
 
+out_id:
+	xa_erase(&priv->active_contexts, ctx->id);
 out_free:
 	kfree(ctx);
 	return ret;


