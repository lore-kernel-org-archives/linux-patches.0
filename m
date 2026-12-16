Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441635;
	b=nK194RxeYnUtKpQkWG0Kyxpl0axzrXijaEsbVnVC50FKhX2qwKFwCsOlQBBQw5V38OKk
	 MoXyTs/Yuz1pZGuKIpu+c1DrBvGSsGsTEx/m/dR8EoXK1jSA004l9DgWR6kuGEKGpRl1H
	 LE9SZFyVLs7hkp1+EFmUKKeUM4e8u4kSTLcwRYEGXHIC8tkyun557lXsKkiPg91WJRwUv
	 gmWdfvYImH157lIZph1B/W1Fgy6JXCDgitTKQyRnyhOGIAZwKhAcgT8GEiEjHWOoRbqLl
	 VWej3lQIowiR8mvNkMfVI5UdwGN0Bxiic8DQ3s9CAdpWB1R2VpcHzFBj7m/xxLecALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7+UzVDEuYNP9PAvwUpW7TyJVvqaqTZyG8j1pUCg898g=;
	b=tCu2uOcchuhF8OQQhAr1fUvwwuMMzdPECRHlnB2W/XEIjbwCZPHiY56U6wrD8FplIlX6
	 kwjS2SFTriZCW9cM7K0p8GVnPZl3iHnc6XeDy0XBdt2rQ3zVSnsdswsoyn1Jx/tnzE8WE
	 YC1eJGEBfoB76ZaK7gMlMet+yjHfL17Pe1/54gYB6gmrP/CNzEH0nklWKU0jh4AFKjv7m
	 nSeuvbPI/+O1AVPuiiJn/orOfk/g8PG52Vk9cxL544CVdYxjTzVff9TV9Q4meusIPGF4g
	 CNQkWMjhktQnmjs3DvNy8IHwR5bfyUfeXSzsOdxyzGaKVYoLCqnMqmSsqad3P+I3sTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Z1wuFWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C23606A326;
	Wed, 16 Dec 2026 17:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Z1wuFWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5380F1F00936;
	Wed, 16 Dec 2026 17:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441634;
	bh=7+UzVDEuYNP9PAvwUpW7TyJVvqaqTZyG8j1pUCg898g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1Z1wuFWFnNfoT7SjsxtMGqkG1d56hZLxDOW9nMKTiPh7ONVuT8K2bNHggr2ypN0fx
	 1AUv38QDG+IUxIR8dGLyJK9r+rL8PMDmSvy2HspDw+XDEclaoaSlNH/+/oov7VrCew
	 CYYttwAfSg7sIVbA260ur0Cy65/MkUKEQeDJNE8o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 6.12 494/747] drm/amdgpu: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:49:24 +0100
Message-ID: <20261216145319.297920468@linuxfoundation.org>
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


