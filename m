Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435435;
	b=VO5FV0BU3A6P00mEUD2YMXUpNjIVti2PSiLCa1nEkY+/O/qowHLs4/lNCpSeD58Nkg18
	 EKZbJX7qe8UuOo1hDoymzybQH2PCp4q8rkPGm7xu4a+AYI1rzFrpPBytgRZaoQ6B/JAgb
	 J1laaNfsUax7F2HelAZ67KxeOAN16hs8ha/SqlhbrubsiKq3wZUZ9AxAyc+XO23JDlLCT
	 N4OAsikjXTTcZ3irzyKzYdtC1DvtvkF5SVtCvi/a9EQeuwX+Fp2YYnVY9+MlGJxvnI/F7
	 lrNu4UrEwJqMrDnu6aDsvkxjfrSpcjJsJKWIkZTL28XsNd4MfBs+dE7v8fOc1U7yXow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r57UQJSphJO+2Fyf15otHCZ70J9ygJPFVRiaPsE/25o=;
	b=i48mZOBh+ElfPwvKqRIiDu9sx4EnqpDnu9MS/EHCVamih8i3mDwatV45HJnN3BQV1Y4v
	 ZzABBgLBDZJ6J6er9YIGY7EqRj2XOP6E52xac+5X+LjjWU6qTCZUi7Y4bbggpuHU8fCW5
	 I+YqBXbCAtY3OqKIVGBHZ32XweKQhf+OD4hjAhaBDpwzUedm/oIL7kMROouJytKpWXcat
	 XNPUGpM5dzp2HKNIY8XCTZIkXAack1oG0DixOWqw4xBiHtusErpRkiWc1uwM1XmWchM9M
	 gy03LUOAnEuP94P+sz5Z98MZD+sgwtI3ZYSLsmU+n16QnJi/rcgkQEN8xKZXVCCFavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cK42CrO7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB6E606A337;
	Wed, 16 Dec 2026 15:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cK42CrO7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749331F00936;
	Wed, 16 Dec 2026 15:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435435;
	bh=r57UQJSphJO+2Fyf15otHCZ70J9ygJPFVRiaPsE/25o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cK42CrO78JyN1F91T5BzDblbO8PhHnm3G2dr/fVzS0jX6MJD6bGCmjrEgITvswIw5
	 YHx1TJPsXOwgWOyYdB86bM2BAotuNtX0zE7pVakR2uxh4YkMwXcihuc/CkBIYd8LY3
	 +daEVyhm6JbiqQymc1Oiipunjs3r83VVpijRWU1g=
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
Subject: [PATCH 7.3 0661/1124] drm/etnaviv: Release context id on failure
Date: Wed, 16 Dec 2026 15:46:42 +0100
Message-ID: <20261216145359.232941641@linuxfoundation.org>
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
@@ -79,7 +79,7 @@ static int etnaviv_open(struct drm_devic
 					      priv->cmdbuf_suballoc);
 	if (!ctx->mmu) {
 		ret = -ENOMEM;
-		goto out_free;
+		goto out_id;
 	}
 
 	for (i = 0; i < ETNA_MAX_PIPES; i++) {
@@ -98,6 +98,8 @@ static int etnaviv_open(struct drm_devic
 
 	return 0;
 
+out_id:
+	xa_erase(&priv->active_contexts, ctx->id);
 out_free:
 	kfree(ctx);
 	return ret;


