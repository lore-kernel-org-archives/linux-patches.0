Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869071;
	b=ynEhkLkM9OfPogMhSNG/RHy3Y3F6aDae1ztUSV5dt11/VbyN1BWYvnsN5Cqp8/PRtMcC
	 rLZIIqr2qzE7JaJ53tIlp2Br3JbKFXLDsJuR8hd1Lk68PC7vnw73QIGEau1F6cb7qv1g7
	 ygXlsvrMlLdTQnnYNdEt7aVMYDjRvRZ7b7p7mUARoiNhgcj/vSgyV8UmzdV2+5W6/5gX7
	 1N/u2gYQmvwkpuzdr0Hhq1QBmcnPSazl5kRzdIwwXLGJOkHxcNKVJK3K12enNrdccth79
	 kif50oFBGZQ8U6roKg7oG2zfTrV2bsGHFdjDInKyQSrabRaAzawv6wcN5IIf9ZG3X+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8/e8h+PAwvMmKAfMIqUBvsLF2ApqUY192Hf6nx+9aFU=;
	b=oIJdiYDT1VvDr8LfDfzksUGvZRM6w7tZVs0wYN6FhWBXRQjhUKNJpUslWQj5QSapovTw
	 W+FiyFXWaQJVltkg9fTOe4Al+xJGljbtVHiDsxV+f1MJgyIGdcerx1XN+GMfJD0zDevA7
	 bDt5cHIoUHaP3O9Tz4qrogrsfWLWyzkwax5YpvFCozFrKz8TzqG+KZlYBTorGpK8NjCuX
	 DOts8wg5iVr6ZmsJn8TKNI0vTcQIGD3tBsM5rLSHbmSJMm6rWkcD/FozPigEJWq+5Yj38
	 JVeuZfZIeuCpXIZy0XJySXfqi1KkXt3MP7iwMHaQQLxMouhXN806HfbEYGhR72QaU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lBXm6hyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D136B606A336;
	Mon, 21 Dec 2026 16:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lBXm6hyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058A61F000D9;
	Mon, 21 Dec 2026 16:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869071;
	bh=8/e8h+PAwvMmKAfMIqUBvsLF2ApqUY192Hf6nx+9aFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lBXm6hyBgH7+3C+39ViGZHh16Vb/0zEv4CmfPAkB64SMWa/w3/DxLiOntfe2Aur/k
	 Fn30cMhQWLHrk7MBJCV6lNxQVI7vUHJB/+xJTHc+reLvV4Nb2JX97I7z9BIKOAx8te
	 x6H66M7A3oiLv2KJnVpAiFtjVLkPX8KE9ZyAxDUk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 249/359] drm/exynos: fimd: handle runtime resume failure for DP clock
Date: Mon, 21 Dec 2026 16:52:29 +0100
Message-ID: <20261221155111.840850465@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

[ Upstream commit d98911757cba1977e0ac435ad5eeb4e0f6961708 ]

fimd_dp_clock_enable() ignores runtime resume failures and still writes
the DP clock register and updates dp_clk_enabled. This can access an
unavailable device, record a state that was not applied to hardware,
and later drop a runtime PM reference that was never acquired.

Return without changing the clock state when runtime resume fails.

Fixes: 5d91394f2361 ("drm/exynos: fimd: Guard display clock control with runtime PM calls")
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 695d3515d4218..fc784341f403d 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1049,12 +1049,18 @@ static void fimd_dp_clock_enable(struct exynos_drm_clk *clk, bool enable)
 	struct fimd_context *ctx = container_of(clk, struct fimd_context,
 						dp_clk);
 	u32 val = enable ? DP_MIE_CLK_DP_ENABLE : DP_MIE_CLK_DISABLE;
+	int ret;
 
 	if (enable == ctx->dp_clk_enabled)
 		return;
 
-	if (enable)
-		pm_runtime_resume_and_get(ctx->dev);
+	if (enable) {
+		ret = pm_runtime_resume_and_get(ctx->dev);
+		if (ret < 0) {
+			dev_warn(ctx->dev, "failed to enable FIMD device: %d\n", ret);
+			return;
+		}
+	}
 
 	ctx->dp_clk_enabled = enable;
 	writel(val, ctx->regs + DP_MIE_CLKCON);
-- 
2.53.0



