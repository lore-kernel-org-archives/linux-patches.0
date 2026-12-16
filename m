Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441798;
	b=mubU/4I2USTw2Sj3MPoUeCukiP+B+e3tORX1rstLOIa9hTV2yDpX2nkw1A3DGQ1Vj0n3
	 9ntfXcN9t8IpjmkoaLAvuNL1pjMiduW4EjCXL8SdiXHS1m+LWZUJvHlaiOdhQRbP5PtoB
	 RGM5zvOSiI1l4DU9vvThzggPoZWK7FMCarKrFoS1BUDwmCOKbmrG7kIlRcwGWxxsh898i
	 YWLXz0mOXkSDX7Tj0sa5nwO50fEDDpIzN8E/zGlTuMHW7mb2NuY1A/1hQNge0MN0Iienw
	 I5S5RQz9SfeEPNKqMLNqr2HbYcixnpyP86tHCqveuxq9YYBBK/WZPJVoXMOG7li00ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xxoDOoLJ9nLZwxkTpSAWkzcQyh1fjk3cVfox1ZzQPWk=;
	b=48hr2CEuBnnotDcnzzvp5B5x/ffboaD3QOlF2VJZ/S9RsMEvNod/MS2HpfXnhKnf51S8
	 rF2AgcnEL4kdtqBRgoclwmztb3W//8oSGFwjgTKEeMbxKzLtFGUcz+T8YAQEsb3p28ECo
	 T/0S/7amIIjHTBUGWcKV4hWnR6GmefRUt0hgNga5lmiG2lmzs+hhJlTBDuWuIIuhr12J5
	 7OMSgrraySxGYBuKZPg4ji9WwErgRrDTq1CxtzpQVWNtA6EIX0jOoa66eLOHWDukrzEdp
	 iT2BumQK3M6NBPGkQ4hKeuiKlKh6ioua9mlUD5WNLuFbgYkiVl+1N9vG378XlNYyqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tvJbPWZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7095606A31D;
	Wed, 16 Dec 2026 17:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tvJbPWZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149C11F01562;
	Wed, 16 Dec 2026 17:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441798;
	bh=xxoDOoLJ9nLZwxkTpSAWkzcQyh1fjk3cVfox1ZzQPWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tvJbPWZj67z8ho313QyCYephHxS7t5Un4wp/fyIPYOADLzjLr04Ps0qLwKIu7dXTb
	 MxOuK1uXYFXle+Z8oJIlK1haX3CKhthu+yTkM7r5FJYXq0doDihd0+j9+0G5WLO+Sr
	 gm9EETv8Lo806NZ0Fm005fLpbyiSmjr7vSWXby9k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beomseok Kim <dilddream31@gmail.com>,
	Marek Czernohous <marek@czernohous.de>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.12 515/747] drm/nouveau: Clear fence channel in no-signaling path
Date: Wed, 16 Dec 2026 15:49:45 +0100
Message-ID: <20261216145319.788822124@linuxfoundation.org>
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
@@ -505,6 +505,7 @@ static bool nouveau_fence_no_signaling(s
 	 */
 	if (nouveau_fence_is_signaled(f)) {
 		list_del(&fence->head);
+		rcu_assign_pointer(fence->channel, NULL);
 
 		dma_fence_put(&fence->base);
 		return false;


