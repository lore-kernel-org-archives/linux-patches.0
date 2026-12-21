Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869892;
	b=pEPNmu4u4CqDJz/ktO0ujKnirJgrtclkfTozDcN41frgggVfps9aD/61BviMknEgqZf4
	 j2fKr68whDp9TwUsu77cdqLwxyTZUzCducCKh87PcwhZ5+x9QRJwmvAR2DUa+JAIyIT6f
	 TXSUlOsG2M4xDgdYRDTm/o9pWagCBartN2Y6xpBZOEBykHZqY5+0g3SBzDTcOIQYAhvPr
	 hwE6iuDjpPluaT0rFmgyE4+S2AFVxNKyCEBHC0GQYPoy92BusDfC2er9xYHh0ZxfroZu0
	 idx6YGzAKDS3khtHG0dHk7OL/73U0bjhYg//rmh+IBcSbc2B0Tv8qa0rLMrikUI6TIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cuP0r4E7O22hW6hwhAnfWh3FPlHBVH48m6rXq9zy3eE=;
	b=tuT/zviZNn1pJ1aYQwt9bvRG4WX54U92MRL87fAvzME6SiwR9Ph3NOO3ioLgkICiH37o
	 wNaoGc8V67cfi55h+s4nPYnqPvih8G6tqeiIlEH83HgiU6ji8VZR8POu29FaIKmrIAql1
	 SkFdV0qzjkKJFewcTmTYR+ehDQyOFPWLPYwdVHNp9FYjpJhOBI+PsMfdTDbTKC789r1Jb
	 u8WO4V0lmN4BkE5IklsoD5lNsua4nMJcprFaX0TFw6YmX+fut9g88TQk4FQsConELy/mb
	 DBJi/48+5AGM1jbeLj39ZgypYSIE8oev/mUhYbpTc6uwC7gDZIDBQifMEDgozCM5+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FL07tSqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC11606A31A;
	Mon, 21 Dec 2026 16:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FL07tSqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11C21F000D9;
	Mon, 21 Dec 2026 16:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869892;
	bh=cuP0r4E7O22hW6hwhAnfWh3FPlHBVH48m6rXq9zy3eE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FL07tSqC5Xb1yILpS5F4b4nq/z6Ni9Qz9dL/Nw1yQFFDjrqK0WhAsQlCSweJT7tZ7
	 colBcf0F3gZ1VX4sCaSdkAbyrqHV1f553Rj34rDFA5e50QYLdvgT9AzhFzDIRqtFkF
	 JAPrAcKuJeYNSk1HdPWaXbKQmci2WtLBE0lT/jGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 216/336] drm/exynos: fimd: handle runtime resume failure for DP clock
Date: Mon, 21 Dec 2026 16:52:37 +0100
Message-ID: <20261221155108.397073192@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index ba3ff13d7d02a..2ec3a40612d20 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1048,12 +1048,18 @@ static void fimd_dp_clock_enable(struct exynos_drm_clk *clk, bool enable)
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



