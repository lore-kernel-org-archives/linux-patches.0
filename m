Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435398;
	b=aVmj0iVzAsuVzj+9E4TtXJEdmeeF/OtxuaOVPEpGpj/eIbf3DnmdqgHHP8zB3DKt/efa
	 I8KxVaqAXrqYdzpXq2IpxQvTwSSiqySmqR5uKiabmak0iD/xJR087Oace1mccWyV/tIPs
	 7mgwlYHo+f3nR/BeZdmuwiZLnywMyyfeDu2HsyIXaIFSTzl6C6Mo6Fs5r/t0tkNAgtERD
	 5PMt2aLF96eXJVbJ6HAXxhPa24VUEgh7CBbJ6uLb9f9r4Y1QnmpIfsx+KLAdM0D9O7sAb
	 dhIItWcOi0CsF4rX8q6joFdlovPCeJVWUQi3zX2sbrJJ8WzcDvxMsis6nzC2AbAjxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vjhup2BZmO+dD6E60Zaa79Lb5klWeUeOxwzuYWW29IU=;
	b=Ij9MEEVxAoR21dTMsWpjVLQOOg5v8nI56DZXUs4x6DYYrvD6l7iZUJLL4HWp9itgy+z6
	 X5DstT/oYJfBwoXzMgnKhbHYCKnwY/CsqZpsPgWNOyYlG2PznTVefC9K29+iwD4dH8gVj
	 D1hyPCtSYWB13D9IZAk9STGvWwNXFS9qUr69OvQZd15oA0RioC7k69hBj6LKoAnVNuYGN
	 Y6W3FXaPxYNjqSoejarMnWGeaNV4GVI+221/mThOGiQMCOdd45uUcTNCbTIvhqAYtafW+
	 VMEf1beH2EPPBzFLIMT48N7FA3ePNfsIFXtm7wPpLebUbFI61QuhSS46Vy7Nv4ukS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYxquue5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C07B606A321;
	Wed, 16 Dec 2026 15:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYxquue5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEAE81F00936;
	Wed, 16 Dec 2026 15:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435398;
	bh=vjhup2BZmO+dD6E60Zaa79Lb5klWeUeOxwzuYWW29IU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oYxquue5XOJGohMlag806nSpC98Wk2NT2HHqxRaUDjReZh+e67NR9d0VjHpCiFKLj
	 D0LjvLwmYX9VW8mrGkposRAiVCIILriUXwTukr/FPU/GTcgfgEfrOjTiE9fwQQQ0xz
	 ChPUFH8jMci76dPkvWIXn8MCgbznnxF1lOXKFXYQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beomseok Kim <dilddream31@gmail.com>,
	Marek Czernohous <marek@czernohous.de>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 7.3 0685/1124] drm/nouveau: Clear fence channel in no-signaling path
Date: Wed, 16 Dec 2026 15:47:06 +0100
Message-ID: <20261216145359.893047823@linuxfoundation.org>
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
@@ -488,6 +488,7 @@ static bool nouveau_fence_no_signaling(s
 	 */
 	if (nouveau_fence_is_signaled(f)) {
 		list_del(&fence->head);
+		rcu_assign_pointer(fence->channel, NULL);
 
 		dma_fence_put(&fence->base);
 		return false;


