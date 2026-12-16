Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441662;
	b=15pNqNy1pQRAmA8zQbfJHniqEXdofWuUPYcw5fBQECIj8CZPDqqtp+XLbdqCQFSs49Z6
	 hq7HJV9jxEsnuNcDxZ6EK/V9upaFo8usy+d3FxVvrCEBL1fZAiyr3b4aZNRbNrQGQweUp
	 coMkiwZxfSXfAVzRgIpmbmqOOZ+/EQwOwaFNY5geijQSh8D0QozqIWZKmLMezdAFvHy55
	 zrP7veO3DvAqtrunx4Dmf2DWKUeKUgtGIFNy0U93/LyZX46VBMpc8giZ1Vo4XeFM0NWuX
	 O4ilagV53rq9i+JpKkC+Ed2piZRn2Kji3Aeb+eMGVZK84LqRp9pZNMGEG5jLuPlv56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fJJudB+LVMNRXoMDH6p7VxNZ9OELNIan+UKqvOuxmcw=;
	b=JIfSjmsLpwsOj5pDSAqACzjR5ql1jS7z5PkeMA6IekwutEYYAHELoxEusutr17PCHO2t
	 v3yoTgbvE0eH0pN/MwM+2nvkSgigwsXZjgDQCpFkzXpM26IGDJMDjBnStF0cNjqc1b9V8
	 u1M/JiPpupGx63eeQD7tidO1tVEkp7KJhJcV07dAqFkjydmgOUf5+/EWsc2p4FnxQydvH
	 SwIh2GI/gmTptBrrDCxU8oQ9aY0qgB7+aRWe4PYbhf6AS0E3YYuIjln8HVBdT98k1QseZ
	 u8pwd0AxbQrkjyxeNj9ziGoNjWTrbTH2Wlz33431tSxSE6XMgt8+aCCVykwZcRr2Big==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KzUna3No;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AD4606A31D;
	Wed, 16 Dec 2026 17:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KzUna3No
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6F61F00936;
	Wed, 16 Dec 2026 17:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441662;
	bh=fJJudB+LVMNRXoMDH6p7VxNZ9OELNIan+UKqvOuxmcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KzUna3NoX7QttD/DdKLFR3IuzfV5HbFANSivlXVYZXZTIcc1veUbTarYbXdkqE7zR
	 v76bU60Z72aXEMEFU8OJfbQQ9LmjiO0BBg4T4atCFrWxVPn8e4gltc+OvBFr7daqYW
	 q+NisRt+d1ZEzkrbnN10OB2jbg0miHXT1WM/6NZ4=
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
Subject: [PATCH 6.12 503/747] drm/etnaviv: Release context id on failure
Date: Wed, 16 Dec 2026 15:49:33 +0100
Message-ID: <20261216145319.507065538@linuxfoundation.org>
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


