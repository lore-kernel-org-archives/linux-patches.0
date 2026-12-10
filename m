Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914399;
	b=2IQYmJMu6dvmbwFRIMC8x5IFLTQTgcOEQKlXb7T6iuw3Z/idHsl9SI6zsaKng2u2NlRH
	 rTecPOLqBLj6NRWDch6BPDOSnOZnAOtGP45fLyXUMKAT2LxAgTphR5lx11A9oqJTptH3+
	 j/FpI7Ta/MslItx4oqgvC1lF5D6H5thxOkKApeQUkxkS4E7Xv+vEfANe8K+9l9yUkDwAl
	 IClr3ejBQl8nmLaGoGJiMxOLlKVlsmueRCranllMRA38UO7pyaKWX1CHkD0GsIcRCgzLr
	 KEqT8G1ACa5PD7FSTAkV6yzq6PmMD3TH+rUtPoL820/DqY0NJOsPAlMZ5rZyNmgqbDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+gYpMXwykQqAX2AYmEDJm+NHxcbkZjjNt5SGqhbs4f0=;
	b=4pHbcsj70gR1va4VFPV049vGWyeknoL1ZwoIZRfaRkaxYDjenzOS30HJ0t/w4oY+qEXV
	 wdQSP+LF3FFUFg0ojEq06XQrkg7AxM88Q7L1bl3m8WDDetVoecSQsm3uFKutTGBt1M4DU
	 qV9X54jN6R24sYfKCff/K9ymS0clNgHHpq/5evbcrXJCpN5gXxPp1Y+rYh1Z+0Mv6doe/
	 7834/xnrzwJiupflhfWP5NlpDmUTtLhuzCLNYVUlZwnBiWz+esnf7da8nUzsVi/9fY5l+
	 B1LfI2c+TYYvqnvjsCxKUtPt7QSRGleNnlQlooKQzedEoncqKO6Ty0JqsreyqGh7zng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKRNXPL7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A632606A31D;
	Thu, 10 Dec 2026 14:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKRNXPL7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90871F00936;
	Thu, 10 Dec 2026 14:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914399;
	bh=+gYpMXwykQqAX2AYmEDJm+NHxcbkZjjNt5SGqhbs4f0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tKRNXPL7u58RTVXrcl5gRMtv9eVWoXU0SiUrdYbDyE8jcoMwGbS/0j8WNjPTYkxoF
	 UpIzvrQdNHRemytmOu4s94de2eEAgtu8CwQCPICj9R2bnJccfwhCPLsW3EWYFCg+iB
	 RORvKrj1YYALGjT1INeuRVo8HuoD7Swcp7GOOsc8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tuo Li <islituo@gmail.com>,
	Steven Price <steven.price@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 253/592] drm/panthor: Fix NULL pointer dereference in sync signal cleanup
Date: Thu, 10 Dec 2026 14:35:24 +0100
Message-ID: <20261210134038.917609454@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 46aa5ed815896..cd9a89c337a77 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -351,7 +351,9 @@ panthor_sync_signal_free(struct panthor_sync_signal *sig_sync)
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



