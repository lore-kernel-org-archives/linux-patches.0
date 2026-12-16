Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439490;
	b=mRMY2aRIQnf7qZIUeqr8c9AD03yDtDTIYdeb3kp0YrPAm4N6G7NtE44BnebLxbhuXFSy
	 wn5IPij1v3HK5fcAgdv1x8vIJNax1k/bHuoS9fhAM2Dc3cBynoY66fS7gHTbK56ZoNxFq
	 mB7oLgmtomgwA2l9iROrOTdmkcsk0fRgK9yZ4dNP9bsNe7LGWKVPFFtJWQkmhiPecfUlB
	 TDiYiZzCCmsNOBQdDjFqbfYgHMzI87UaVVERfL0jpWzrIZl5ECf4N+vxETBH2i1aGhojY
	 dMiNPRmHvrNzcZTp1bZxZOmCDyj6Q4EWLt5YKMobnEnCITT9sBYWiJECaoIY10TzXUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jiz/s5VAy+WR8sk1b+5goia4L6Ulm2BQbStIFlvUIcY=;
	b=xMhpgB0459PVTym6BJf+lFzTDqDtWVVNBGxA24iD1Tzsi7IKxEFAasK2ktsHpvSetzY/
	 T1afx90u7edqUlJsV/A6HTLk7E/C2KvY/Bz3GY6cmexJcebf+MhneV/nlSnf9hfpab47N
	 W+1bGKb6xCxJfKbGRffpmlhkf9M7jFQfy9izNpzFTYGMe6ze4bWJWCtq9Los82D90I0Q/
	 X0n3vQXIi1y5xjpd5NoxkyPouRAwX98NKdCD0AXM6ouIpIi257GB3LwM0zBqB9kqgk6Wj
	 pIAuGZLVcmvyBSlq2PKIrX0q/eTTrEq/Zy0YVB5GpyIUyAj2d0NwsfkCF/WCAta+cng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X15LeKD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8DF606A31D;
	Wed, 16 Dec 2026 16:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X15LeKD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62AAD1F00936;
	Wed, 16 Dec 2026 16:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439489;
	bh=Jiz/s5VAy+WR8sk1b+5goia4L6Ulm2BQbStIFlvUIcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X15LeKD9mF/nSD9d4LLxYZiX54K321F1F3mo4bHk6+L8uMMOHJL1VllfPPQBQjJgf
	 3wZgIkm9aP08TMXHJxBfiQY165Zwc71O0fl8Fuq/VUT+MW83wypOXBnBUImKcfXHlG
	 56wqtjjzLD3+Zu5pf2mWqSt23uOp1e/pJY+2khHA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.18 714/986] clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
Date: Wed, 16 Dec 2026 15:49:33 +0100
Message-ID: <20261216145346.021928320@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

commit 73cb3b59548acce1d9fcf6d5a8c3468391dc4580 upstream.

The clocks are registered right after pm_runtime_get(), which only
schedules a resume asynchronously and doesn't guarantee the device (and
its power domain) is active yet. Use pm_runtime_get_sync() to ensure the
power domain is really on while the clock registers are accessed during
the registration.

Fixes: b06a532bf1fa ("clk: samsung: Add Exynos5 sub-CMU clock driver")
Cc: stable@vger.kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/20261030075325.517182-3-m.szyprowski@samsung.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/clk/samsung/clk-exynos5-subcmu.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/clk/samsung/clk-exynos5-subcmu.c
+++ b/drivers/clk/samsung/clk-exynos5-subcmu.c
@@ -105,7 +105,7 @@ static int __init exynos5_subcmu_probe(s
 
 	pm_runtime_set_suspended(dev);
 	pm_runtime_enable(dev);
-	pm_runtime_get(dev);
+	pm_runtime_get_sync(dev);
 
 	ctx->dev = dev;
 	samsung_clk_register_div(ctx, info->div_clks, info->nr_div_clks);


