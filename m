Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435257;
	b=vTNGco1JqDVyaHRCrltD9F6TANeoGO8HW1skuLfRL5FCE80s3xST4aPn0Utv4omMqn9D
	 iiCzHMHuoVxB0yuc9FRq1eov1uA/0FEZF0hp9d55Hv54YSINFpcn1K7Tf+19hUZApfXsb
	 sY883PPDrlJ03fkF2AGi/9knzUxsVnfGEoA7kpGBy7c9Twv6PJrEYVBcQW/JVc3XKAMSO
	 uTRMZx46Yu5ocnlZmXDCbqGHH+WkcpX0Vud7/mo3tiC/4rgx10iUvZnndFYGkubtBmDkF
	 rCaLWttl+IwtzqUQRFMT4fKDbjJHBbPu3dVg9jfW+zjpW8Vq3CMd+L41x6mZ9lRfptQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ub3st7cBvC6Jv9H+Ccn2D8rTdyuRXhnBlNrssnxDLuE=;
	b=wAU7ru8rirB4mkN3IpHxewOfx2wfZ1mIURjd/7L/as16+yGRjRluFUDYZFWtAFrbTvwu
	 GU2CMhtYLegL90UnescU49fV2jSPV8fMi6FWYFvP02FLaHZ7P9oGtJ+B5MIyJ9voM7M7Q
	 KqjtRbOl7J7YbGO3tgaEfurjHsoZgTFiaopoFgKOSIqBxWjpPWJfegQ8WzhMb/J0V1Lmx
	 hXIiMYFi3c8eEVj/N4rTHMJ56Xq2URoCLRAhIwwtSjU5Vr7tZCzjEL55537UQNFuUGRC2
	 0LnMMzB0ny9iPUT6++UulwYRKWOyoi0EgxXeC4NTEuEztCPuneMQiKT2brdh1gBklyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ERUSvZ50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E02606A31D;
	Wed, 16 Dec 2026 15:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ERUSvZ50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F6C1F00936;
	Wed, 16 Dec 2026 15:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435256;
	bh=ub3st7cBvC6Jv9H+Ccn2D8rTdyuRXhnBlNrssnxDLuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ERUSvZ506Ine339RLPPCOCAGyhhNp9t34tzkJ6dnmZd1Ck/5NE0P/D8+kruBI0KzW
	 /VZMoIzMuf+nm++56twxsyAzHCayG4bDy22X3RNAWUUHlaW2eBofB6UY+goRjsnbFk
	 SzapG/11N5H/hf/wg+vE6bFmMEto9m1ZhFbb9kfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 7.3 0635/1124] drm/amdgpu: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:46:16 +0100
Message-ID: <20261216145358.538950309@linuxfoundation.org>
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

From: Philipp Stanner <phasta@kernel.org>

commit 676839977bdf84243392fe4b5439952e03e9bc32 upstream.

dma_fence timestamps could so far be written and read without any memory
ordering, a bug that presumably got overlooked because x86 is strongly
ordered.

The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
to be read as true before the union containing the timestamp actually
gets the timestamp set. Thus, amdgpu could interpret the list-head
pointer in the union as a timestamp value by accident.

Fix amdgpu's manual timestamp evaluation with test_bit_acquire().

Cc: stable@vger.kernel.org
Fixes: af0b54167009 ("drm/amdgpu: Convert to common fdinfo format v5")
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261201091712.716354-5-phasta@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -176,11 +176,11 @@ static ktime_t amdgpu_ctx_fence_time(str
 
 	/* When the fence is not even scheduled it can't have spend time */
 	s_fence = to_drm_sched_fence(fence);
-	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
 		return ns_to_ktime(0);
 
 	/* When it is still running account how much already spend */
-	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
 		return ktime_sub(ktime_get(), s_fence->scheduled.timestamp);
 
 	return ktime_sub(s_fence->finished.timestamp,


