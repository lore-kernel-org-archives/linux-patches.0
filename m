Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439104;
	b=zNqQ9B0JS56+w5cuH3Rxmo92u5IEZ+LgtShA7Sn/M9Ff5UwVAJcGKueB+fsiL8UQoQpu
	 1qC0kWqhwuIafwNs00Oc/LtNm12hr8n0uN4tm5VRxhvSO/3Y0EK3NON56M8L8Zov+T1/8
	 wO5gCrzT72G/DLZ8R5QYsgTPT5N5zPKDSCS5rjcqtjckYozsGz/U/AJnWQmWLSqL+SpTG
	 9Tyh86oyaP4ei0wRxaCjyU2uaWdimrdyiE756U0IpnAkhXozIh1vTyS8CgJwJ47kZtl45
	 LIBfqO6MZCy+T4IpSzNasCIoQ05+ML04/aZiYbNkB8hEePsUwX6of3B9b7E5Gia2ReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kf5scRFwUbVrLRLdH4yKyW40Ura1whJ/4wmGKAYGPeA=;
	b=1F6EymhSGNP9FKWqsiAmG+9Iq6FzsdiZEbFDeACF89uvr5G7kGAZXvMI+P1zbJYnuDwt
	 nElPLB57z8xOZRberN4Q8fKw+POVFM3Dnr04LhgsTor5BchVveWjjxyNf6XT6CfJlKAgN
	 fGxCFeeZRdJIPNKSNwiFvYAxNzBTN2IUIjFm7tXqjdlsMWfFtQ7aFXssFh5Op8cFz5D6c
	 KIqElRh7KDOHiwbDsCwp//Y/+oJmguxVNV32nbmQmO61xhWKzic/BgZd16OrlICTD4DyW
	 mFn4TP14VHSrImYmY4+MDNEZFeAhVK8j/mU6FNU3nbAgNFrZiyxEj+o5WoFy4Wp1qdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aHm50NN4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4AB606A322;
	Wed, 16 Dec 2026 16:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aHm50NN4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9A41F00936;
	Wed, 16 Dec 2026 16:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439104;
	bh=kf5scRFwUbVrLRLdH4yKyW40Ura1whJ/4wmGKAYGPeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aHm50NN4DiEzNJ00hMp0rvV241ohTXr3wR1AmyC+UPNFP2zX+sVEbOfGWNlUno7XZ
	 yX3HZStycu01wE/gL1HsjJvz0h8e+vjqBrO8IzkR0jUGOzTHItvbbKLIVFkCbT0QHP
	 6UF5slPDAqOFZrhNnvtA4soMp40NGgwfnP6W/XpQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beomseok Kim <dilddream31@gmail.com>,
	Marek Czernohous <marek@czernohous.de>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.18 579/986] drm/nouveau: Clear fence channel in no-signaling path
Date: Wed, 16 Dec 2026 15:47:18 +0100
Message-ID: <20261216145342.778930118@linuxfoundation.org>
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

From: Beomseok Kim <dilddream31@gmail.com>

commit 91b0c2dc7d3b958e954ce0cc6479545c91290670 upstream.

nouveau_fence_signal() clears fence->channel before dropping its
reference.  nouveau_fence_no_signaling(), however, removes an already
signaled fence from fctx->pending without clearing the pointer.

The fence can remain attached to a BO reservation object and be used
later in nouveau_fence_sync() after channel teardown has freed the
channel.  This leaves a stale channel pointer that the sync path can
dereference.

A diagnostic build with concurrent short-lived Wayland GL clients
observed nouveau_fence_no_signaling() with a fence pointing to channel
C, nouveau_channel_del(C) returning, and then nouveau_fence_sync()
attempting to read C->cli.  A no-fault read failed after teardown.

Clear the pointer in nouveau_fence_no_signaling() to match
nouveau_fence_signal(), so the sync path uses the fence wait fallback.

Fixes: 29ba89b2371d ("drm/nouveau: rework to new fence interface")
Cc: stable@vger.kernel.org
Signed-off-by: Beomseok Kim <dilddream31@gmail.com>
Reviewed-by: Marek Czernohous <marek@czernohous.de>
Link: https://patch.msgid.link/20260928081450.19340-1-dilddream31@gmail.com
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/nouveau_fence.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpu/drm/nouveau/nouveau_fence.c
+++ b/drivers/gpu/drm/nouveau/nouveau_fence.c
@@ -487,6 +487,7 @@ static bool nouveau_fence_no_signaling(s
 	 */
 	if (nouveau_fence_is_signaled(f)) {
 		list_del(&fence->head);
+		rcu_assign_pointer(fence->channel, NULL);
 
 		dma_fence_put(&fence->base);
 		return false;


