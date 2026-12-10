Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910882;
	b=sefWAv5dTQ21JmvxcwQjUkAZkG/IyGS+N7Yoc37p9pmoj0bVYlQe3QT2PW4+FRfSFAKL
	 9QJYglWfOTx6lprQUiCymtY0Bf9saLlrYM8lGnAXbnL/rV7B2S+4uzmvoTsjaiQGs3IPX
	 oiSjcJ8EqXkiTSQQ689KxtZM6ownCSgZL2UYXioq86OikxyH3JBPxxpUk3J+WbyeyM0lH
	 Vkk5oxVldhWqdv0NdCLVB5zk8YiEvwwfGSbh3AUXTO+69nE8CbkxEBrr+teRJuhq5o0Im
	 KK1lVIg3YIOHAXi6e25EvK+/OiVaBUZuLe5NDqyFVwe+q8kpyVWOWgAGfjkZshrjI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P7+POloDLDPqIkXBl9H6p5nzzpZj7sJokp7r2YZrrrA=;
	b=EoCDACTdAPpiDYcKrK4CZNo7to34KRkY1ui+3tDufYEVTks5N5vj0YlkBE87goEGYf23
	 I44JtellIbL5dVH/if1Tdr5Dx9NwTS2srdmfj/km6dGky8ndbx2AhPTXtqD+qaSEhVCC4
	 TIJi6ndbxgBe39GZS+QagKhPajJGZPSn8rapdPv3zvtjoefUBhZdkkCpRra3F16uLt4rV
	 FM1aDLbeFs17WD4s7PCkJnn/AXQi8XdDaAJBX0nKTMKvSwhFQEniglS/rUp3f9QvicUI1
	 h3RrZb3nU422AKVvvcvzliymGbK0EsaD/SUf0yf54P99xTaUzGt3jlOMH+qCINWsBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NczfFCf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04021606A32F;
	Thu, 10 Dec 2026 13:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NczfFCf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589AE1F00936;
	Thu, 10 Dec 2026 13:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910881;
	bh=P7+POloDLDPqIkXBl9H6p5nzzpZj7sJokp7r2YZrrrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NczfFCf+EQfpO7/OD0OQd9dFzPpnY6rypqBBI+ZnD+3c05n8OyMODgkLxAbXNnBou
	 q6QHG/sQqhxDlruPm6OQboqGrk30KHRtY4hQL3mdWclfVONrTEjI8VM/vODPp9l5tc
	 VlbYJkuDyWX1gAgcKI2g/DnzPGE5D8EAjbOHsP+4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tuo Li <islituo@gmail.com>,
	Steven Price <steven.price@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 269/509] drm/panthor: Fix NULL pointer dereference in sync signal cleanup
Date: Thu, 10 Dec 2026 14:36:56 +0100
Message-ID: <20261210134030.490423357@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Tuo Li <islituo@gmail.com>

[ Upstream commit 9f333c38eac95cef6e1d54681b010c6531a7dcb2 ]

In panthor_submit_ctx_add_sync_signal(), drm_syncobj_find() may return
NULL. The function then jumps to err_free_sig_sync, where
panthor_sync_signal_free() unconditionally calls drm_syncobj_put() on
the NULL pointer, causing a NULL pointer dereference.

Check sig_sync->syncobj before calling drm_syncobj_put() to avoid the
NULL pointer dereference.

Fixes: 4bdca1150792 ("drm/panthor: Add the driver frontend block")
Signed-off-by: Tuo Li <islituo@gmail.com>
Reviewed-by: Steven Price <steven.price@arm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>
Link: https://patch.msgid.link/20261113094456.5000-1-islituo@gmail.com
Signed-off-by: Steven Price <steven.price@arm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 46a3080b0b206..efef10aeb8d57 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -365,7 +365,9 @@ panthor_sync_signal_free(struct panthor_sync_signal *sig_sync)
 	if (!sig_sync)
 		return;
 
-	drm_syncobj_put(sig_sync->syncobj);
+	if (sig_sync->syncobj)
+		drm_syncobj_put(sig_sync->syncobj);
+
 	dma_fence_chain_free(sig_sync->chain);
 	dma_fence_put(sig_sync->fence);
 	kfree(sig_sync);
-- 
2.53.0



