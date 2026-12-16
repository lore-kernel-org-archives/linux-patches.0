Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443560;
	b=uoIwg5iP+lDqa+ncQv2JT31pJMDBDPOFZb7BVcwV8bYpN4RklbNye76lcX8kFidiFWr/
	 uPMzIBO7oLDZdI07ynXwZVXyXeLIQzooF8pUIIXWs2vzYG+5XUy5elGbH7Z6T6k1R9JMy
	 OYBO320l00ko9d/3/DaNxDZGy91kLfNIlHvzokVksbwr18ck34dF5Y1aQPPYUzsKX9Lnh
	 qdXBK0Ol2Ibi8GB3JBXBY4XZNpSMAZaVk8NkEInwMAztpFVQwCKuEQ/ptTvZbGfIoOwUg
	 iHlWxu6yfsc3m3gfY9hdegWhHAtXVOz87bjMHCSI2xrAp3UU4hf45VExusd2jKoW8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c9CYVr9lySQHaYIy+rWxLYSwyMRWpX7aoIIh5RwABX0=;
	b=GcVRh4sMmukUvP8WtcAcgDAj8x8gO8SPaDMkd934McvK/myRsjl1BTTFoHWkRTe+Gg/4
	 CvD7zGETupomzdAOzFTx40j3z4iiTT15+qF4JYGU7E1O9TU4e2WTXIUtYj73cm+/3r48/
	 L+INbCFn5z0ayCOx/TvpQAlQroKFrOIWsJHWczLgPxyeEs5VmpzClhMh0vDGbkBBAWKqI
	 BgZOvACmeRUfmXLTyULMUdDC9MkNLlNZzF7w3y6vg03ydFBgQkZjERPTGGyCdjpcVkygy
	 aUOHtVjjHbY+tTRwAMUV4r/W+lF5QfePc3pf8sWNQhjuKDL4zindTWuTYzpANZG7pIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P9lNMGxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902A8606A327;
	Wed, 16 Dec 2026 17:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P9lNMGxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E661F01562;
	Wed, 16 Dec 2026 17:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443560;
	bh=c9CYVr9lySQHaYIy+rWxLYSwyMRWpX7aoIIh5RwABX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P9lNMGxtn37X3xEmtcNuLbIyWBEHwNsZXIjAAVtRFoa2gMuk4zBNufYPVDbrlGfPm
	 IFhBjirau87INa64CoDUl46z5ZB0SeAzlH5XI80gQlx/wyeiObLP6tkoqMyHt94/1A
	 0RgyDBnN0X3v6mGHreejVCs2Fg4nxVYRmTQtcbkk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 6.6 429/631] drm/amdgpu: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:50:05 +0100
Message-ID: <20261216145305.403047281@linuxfoundation.org>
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
@@ -175,11 +175,11 @@ static ktime_t amdgpu_ctx_fence_time(str
 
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


