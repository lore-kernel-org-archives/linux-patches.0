Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443963;
	b=mSGHRsUFQsGIh2ZcZcGJF02axK6h8t8IdvQdbhg9bRCoBj8aPtrOJWE4VfY5LEZkqMGW
	 MLYs/2o7VU6NsVOwpw1kuujvAb3mf8KzD9cn5Kd55LHeN5JRlsWh0dpGZSxK6xMA6M+d2
	 9eeTjnwrLjd1z0Ekm3nGqhMJHM/qJP7lfiW3KnExIrtPVkV2OH8dez1EPJJjkaSefV+gf
	 hcS4ipDl0y2mwtrivqyHRdCsw4MR4O91JK/qxcq2muJb1qHMKhBTghOOf0bqzKWs9jIqn
	 uZj48cJ5boIdAntouRY+G2YqH3TQMcXawp3JyewsWP2l+Mh3Dnte2bRBR082PRY7+dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e1SbyxokgcIUM4HTYVDJLOFDDfrABjI+H9eejgKhAPY=;
	b=Up2recBmlmax0rRNQUF7utjrPCMqB3JDaVmyevuf5a0vhkQdA9zPrjt6RTuDmzys361Y
	 7uSD9vTj8jzyfSOECLCr576g7z6LAUNuVgQQagRlfiAbdYooCw7VQMST1gEM8yQ1lnfEg
	 UU78c03DzWjAPi/sbCBlR6WmNdylPwgvIK1mrOniTefW5Wzx9qxYZhCGWoBYliy8W9G1O
	 iTfnEUCZ/fAVbz31v3Lo3aaJxvpNYkpsTTxpWSUsXw8Ds3EjGK4jJGAAT5GCEylD2PArU
	 XioYdv2IVbs0V6SVYQCfSaPHlxxNQdBSBG2gzS/ikrLqG2qQVwkAlWjhlzV6qzKHYIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZaXAPnOk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC75606A327;
	Wed, 16 Dec 2026 17:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZaXAPnOk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF691F01562;
	Wed, 16 Dec 2026 17:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443963;
	bh=e1SbyxokgcIUM4HTYVDJLOFDDfrABjI+H9eejgKhAPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZaXAPnOkpVyNHAGUhdSZlCd3I5Z2hAhMxyRxJHsLWGkO0CJQfS+573ERscaFbqgF6
	 JXZeiWB32If5+YIn+xUt6G1Wwq8EST9bjKLIKG39cHGh+cMsz94BpWtc+uxPLz93BJ
	 /WyDKLDuXZ1oKI4+M0b3bVFFd1xrvgZapZd12CNU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.6 534/631] clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
Date: Wed, 16 Dec 2026 15:51:50 +0100
Message-ID: <20261216145308.398101645@linuxfoundation.org>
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
@@ -104,7 +104,7 @@ static int __init exynos5_subcmu_probe(s
 
 	pm_runtime_set_suspended(dev);
 	pm_runtime_enable(dev);
-	pm_runtime_get(dev);
+	pm_runtime_get_sync(dev);
 
 	ctx->dev = dev;
 	samsung_clk_register_div(ctx, info->div_clks, info->nr_div_clks);


