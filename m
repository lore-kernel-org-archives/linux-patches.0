Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912239;
	b=U42D+ZVl0CnlqGvFLlwjAZyFpXIw9h12YIjBSoKVtsd0eoQNZAjwXx8IKYJMNwFIl8uK
	 r2FJKMzFZOi7gWTu77DuMl8cj1swksL3FgHFFaQCbGKsOi2OQ9RzD3+T323eKZhW+6hEy
	 VAVk0E6tSedcAIUlBDDuBotZhGM/ui6Nc6zhX502VTiC1Vbdd/TXFvZKTk4e+A6LPr512
	 WqC2RLQuQmjZCVxsd2xvwVcqPBAFj92mqsJGCJfpSCJIg18wYFRT0lCHf0NZ9NxVFPWD0
	 mX2YUduuyVtEJbfr8E2ZHIoSdj6+Fx03DKLfqzf6y2FIqQGNz03ZD/v3MQBe7adkWMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=34Ft3+KSiWmgh6gMAr9JekqRFEWQv6A270bI0gRzcL4=;
	b=q+uU/ekORbUbds7rO0diSqALivOSgXCXh1NpVwIQzLsjpUVmTKrEpqEj0oMnwnYpuPhd
	 UgE2w0FNtgMtb8sDVznvCW6rdcfqprdIGVggvTNFz5HUqnKslvDvars/GebBw6Q0Eyrby
	 yYy6MmHKrdCPNywJlUh5L1fu2HpjwYbn1FmNGbtJPE4SlsHPj5y6m/3TiGZ0MjMIDwCXx
	 fg7VQVph6ViavBgEhzbXp7dxaMk4lzHtmJdJoYf7EmgB78FkN+VYBh3KuhTCGjRFfnGCC
	 tn/sNqI3v9ZzTBeMpS1X/bm4990urNrUODA41fB5ZGYw9yT1USMJaB4rdiKkpI5wzVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cZr/gTtL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1E7606A31A;
	Thu, 10 Dec 2026 14:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cZr/gTtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2307C1F0092B;
	Thu, 10 Dec 2026 14:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912239;
	bh=34Ft3+KSiWmgh6gMAr9JekqRFEWQv6A270bI0gRzcL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cZr/gTtL7OiQZYJgloPJX08/e+hcg4I3v/p4v+kNDsrqLlBWEHPb8tQYEkQS03KuD
	 4ACK63lEkPIs4sUx6wJZgA95R9DJIUhjTbD7Jev55x3ysRiFmARlzttedNouFhvi4J
	 26q/P07o4Sb9tONqwqjH36v0W+Y9eduI8jtjruU4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tuo Li <islituo@gmail.com>,
	Steven Price <steven.price@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 244/588] drm/panthor: Fix NULL pointer dereference in sync signal cleanup
Date: Thu, 10 Dec 2026 14:35:16 +0100
Message-ID: <20261210134038.356378835@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 687fa282b093d..c22fee09e3e67 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -358,7 +358,9 @@ panthor_sync_signal_free(struct panthor_sync_signal *sig_sync)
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



