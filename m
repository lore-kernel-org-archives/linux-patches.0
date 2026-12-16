Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443733;
	b=PFF+y7wYLX6klMsjkn+4/DzgCaD8XeEhXhvR8BJI0Bun1gCr/lXAfxcRV5+X8VHxkogD
	 WwZyi9snZvcM1zdzKh3Eumrz1WpX+hy9egrMyoXMSoB1UmYRjPSAxQlFfSM4xDFvtGVW+
	 sdit+QNERGj1VmUzFqxHpnNT2OCfLrm7sWeSkMFCNberezeLzcmaGLS9J6f4nAYN8dORj
	 fEXw+jHp9JyHXSQ+DmecvnVXiqHTOlM/eTNR1HrPMJScL0J/iJlLC3hLo9lGxlXFsSVAS
	 ePVE/BILzzs3OxbJ0kMdIqLN28xjRvfAmZUMibbnbdARsIO2HMu+3YM9zNwFqxUzmMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=abaMRM8qqq0GOcCk8Qcl0xGfek42m9sVytsXyq9AhY8=;
	b=hWdohB0Ab6p/b5I5ui/KUsgKhU6X8WOjzLTfcfhZTRuMKIBnQW9s3ob+WmxwJHDhG4DT
	 iUjwAUrcSCMbxNLTN2Tp6cLGCglloD8Zq6jMCJ8daRLvHTx/p6WjqAaqjXvdBKPUgPwM/
	 RRCOsXqmSjm/a5zGh7FaUh1ZFMkqjkSBPtXmDHR2Zr4e/7/Z9Gjprv0+5ELl2AkZutro7
	 lxN9na7siyS/R76wnsxquWlu520C7rdmIXrOv2WUpw51PHSmdKo6x+E5wnLwS6cvDFWg5
	 aDL8D/KPsj/UereT19HT3Rd9BMFRo+QACK1yuG+LXogL1Rcy0yZ/3svvz1y7XhtHJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KFDmvvKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DE9606A322;
	Wed, 16 Dec 2026 17:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KFDmvvKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2941F01562;
	Wed, 16 Dec 2026 17:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443732;
	bh=abaMRM8qqq0GOcCk8Qcl0xGfek42m9sVytsXyq9AhY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KFDmvvKBOjHAd78Wlx5BjHC4B7IZT9zEmI8ZymaefSIzgT7a6c9/mMruC/ISCVsJB
	 0V3T8FU5fwNn6BRM23kzs18vkGzFSJ84Gz6XGmlBz30Yn4hpPhtEsBSZ42Jx4jQyMK
	 mdkQAIf3lh1t07zAWMsqgrc6t5oZfzKkxrLxPOXo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beomseok Kim <dilddream31@gmail.com>,
	Marek Czernohous <marek@czernohous.de>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.6 443/631] drm/nouveau: Clear fence channel in no-signaling path
Date: Wed, 16 Dec 2026 15:50:19 +0100
Message-ID: <20261216145305.771568701@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -511,6 +511,7 @@ static bool nouveau_fence_no_signaling(s
 	 */
 	if (nouveau_fence_is_signaled(f)) {
 		list_del(&fence->head);
+		rcu_assign_pointer(fence->channel, NULL);
 
 		dma_fence_put(&fence->base);
 		return false;


