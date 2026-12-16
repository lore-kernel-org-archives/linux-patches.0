Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440463;
	b=qNL3zeFW6UaCx4/hquFQiTYDjCGXKSWYoSyBCKAGreI6rCcVrMq1Czk4y1gQsBj30Bpy
	 eZsNCHIs7a6KYRvQn7hQufKwkcJkyv07LOIdn5+g5a5c8c1Cmn1E8Qx7d6rFBoRS3+h/l
	 6keYz2ORQvqGCzt+9Uik3cRbnuxDOdtcfr7Ddl/EG5vftkRLHjqCuawtebyoGW6YcQ+Gu
	 1SnQthFlDOT851RL7gCO26pRXBGQ5DJ62ofTPHaQwnqRWVScJIhaJwQ54XbZZhN7jMXCv
	 U1zS5kK2sB99kkJUANdAggHz0255EljctGkKT1eyR8XUo1Xygj/6bfkTApICw+nSlHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GgH+vvPliREP+d7NcRVHRTEaqitOb+bY6qae1MJRiEU=;
	b=yem33PjDpYRp4hGlo/GTLHjHs5gCavJCHvYAcGMyGjZIRhCjXD+bL4FnmanABTY3QmQ1
	 SR5DBrHnHJIOQ7EOSxzdtev69RN8u5dx/FTfp/b19CJtp4to6i0OqwG0ccKGpM1yLYazG
	 WLTH/FQMcDQOKrtpj1td/Q5bB9XUy9nRx78/aEblU1rMOMWEg8g52VfLitLwSQuQzRCoV
	 n4HnmGP6nnpDYPs7RXQTKiy1tsi1lVOZGxKD3y3gvQsFbDh+c5SNMdC4qCnfz191U1lzM
	 oYT23TZZ4BhgIwn32Pu4Ket+we+/0NGunVIC9loF9O4YTn+GoS+61zegxyryy/Txfew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="RUDp8Y/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11442606A31D;
	Wed, 16 Dec 2026 17:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RUDp8Y/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 325501F00936;
	Wed, 16 Dec 2026 17:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440462;
	bh=GgH+vvPliREP+d7NcRVHRTEaqitOb+bY6qae1MJRiEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RUDp8Y/rU7VKC8EN50oF4ZJpF89RQBn/x+6EtTlhqvROMK/XKfc+k6YkJQYvirckX
	 hwVCHkMfYSWTyKEikEmvPh4++skiOzL4swt3WerU8HCDDBl1MW8bZGSJ+w58TCdOGN
	 zrR+YGMQTBbJy3VZmzubbSqe6Dz4/2HTmNJP4nZw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 077/747] drm/v3d: Fix return if scheduler initialization fails
Date: Wed, 16 Dec 2026 15:42:27 +0100
Message-ID: <20261216145307.750851920@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

commit 56cf76ed784fe5347c9305f7f0f3d0f9cb8d8a3b upstream.

If the scheduler initialization fails, GEM initialization must fail as
well. Therefore, if `v3d_sched_init()` fails, free the DMA memory
allocated and return the error value in `v3d_gem_init()`.

Signed-off-by: Maíra Canal <mcanal@igalia.com>
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20240923141348.2422499-4-mcanal@igalia.com
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/v3d/v3d_gem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/v3d/v3d_gem.c b/drivers/gpu/drm/v3d/v3d_gem.c
index 175304977daf3..a94faf42d9b3b 100644
--- a/drivers/gpu/drm/v3d/v3d_gem.c
+++ b/drivers/gpu/drm/v3d/v3d_gem.c
@@ -294,8 +294,9 @@ v3d_gem_init(struct drm_device *dev)
 	ret = v3d_sched_init(v3d);
 	if (ret) {
 		drm_mm_takedown(&v3d->mm);
-		dma_free_coherent(v3d->drm.dev, 4096 * 1024, (void *)v3d->pt,
+		dma_free_coherent(v3d->drm.dev, pt_size, (void *)v3d->pt,
 				  v3d->pt_paddr);
+		return ret;
 	}
 
 	return 0;
-- 
2.53.0



