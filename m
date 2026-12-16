Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445247;
	b=nbpv+qrvSfmIKi3tZZzJGnFx6nf7+qOKG01BwnMjavM9R41W8svM9YcVo/YlZSYug15t
	 ptGUrj5xz5/+OVcTLWWsuIdUKM8xhCUkWZHHyl/K+DbJA2vmZFcQt4xS8Ry2xAx2gdFt0
	 y72pR1KimXTRMlLz+GUj1ZzJIRVcs4yLoUmi9gofzDUOf2LlS29xZ7mEWlWiGHiUYPCBR
	 /NFdxo/JHCXJVoGzR1CfElHA97nQkNVO35JanoUtTqhmUwwcm/nqAq6T4N8+CTKLkSn2x
	 dtd41yhNll40f1oQefrhhokaFBTiRTGwH078nzFMzajNNys/GLXw9Pi0u/shOtCGmpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JPEqL8/KUUhm9PTjo3XPDKmvCFLXSEldHoeptH+gcpQ=;
	b=TeuOUPrugSTnbhxMUMeK+EuJATcJ7T2SgnqJfBFB5onIzUYRaCgGeqKnJ4clnqo4dm08
	 U6j6TxlWz7jamC8aXNlnw1K6ZvZkGpgRxqowVIHRebSiCJ78HtQEatx30jOVPXM5h49+E
	 UlHMHq6D1DY2BTsfujVVZiHU6ImuHw3DYua/E1UcyzRoipqzlssXO/SOcCfv9G0uC5cOG
	 hOSaymXOVdnmJHpfWq+jFe0Sm/KjO7FZCTuWlRocrsIIkpT2zwhKBBsRNJWNbro9tBdfK
	 Xm3bvUYk7g3o0yCHl+UU4RiLPexTMFoYUkp+VIMfjEsojEgAAMnYQLqBr5YsxTEOWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vFu5lcwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ACF606A31D;
	Wed, 16 Dec 2026 18:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vFu5lcwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E257C1F00936;
	Wed, 16 Dec 2026 18:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445247;
	bh=JPEqL8/KUUhm9PTjo3XPDKmvCFLXSEldHoeptH+gcpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vFu5lcwndmBA1Ux0J2XMrP0WRLyM+3pN81bLaYS7x18mWcXc4dU0L6FoUpq7AcOFk
	 qf+o+TG5I6tdRMtQMOkgI6TZtcGUd3Czzirdvn78QqTJfC33nz8J2cLbxVoYRQm8Vs
	 mbBkmzrWpHd4PCeEF3SPpdXqL4ocYE+CrpbXAIPU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beomseok Kim <dilddream31@gmail.com>,
	Marek Czernohous <marek@czernohous.de>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.1 392/540] drm/nouveau: Clear fence channel in no-signaling path
Date: Wed, 16 Dec 2026 15:50:49 +0100
Message-ID: <20261216145257.126399960@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -472,6 +472,7 @@ static bool nouveau_fence_no_signaling(s
 	 */
 	if (nouveau_fence_is_signaled(f)) {
 		list_del(&fence->head);
+		rcu_assign_pointer(fence->channel, NULL);
 
 		dma_fence_put(&fence->base);
 		return false;


