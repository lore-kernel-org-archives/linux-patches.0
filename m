Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445464;
	b=AEUp4r2KwJyn6BFpD6jm32s+exvF6PX/AQo0vJxUxUOX52lshvFxJKgbQ42lQY6pb2vJ
	 c9yPjOQHLJWrGFGQ3tylSwtum91OZhGa+BdlN4zaGAQX0CR7nDA7Zs+1Plr1tFwxi6U5J
	 924bI5gF0TheyV99/5TrelHgMzLJ9GShLLpSU5J4tBYlg2ylwlaAZwFYJxjUWhjwuWL8u
	 qvFUKyNm5xVnyyTlSIM5HrS1A/CnPCQ7DBF2wqRiQ3ifS5L5NEV3QBG9nSNNJY88wiPPr
	 2EDotLOkkElaaW/jiDTbuUwAtEs2sNa46juWz5VvB/l8HzTkvnx8juBX0BHkVynOoSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5R7htNn34xms1fUSZKeE1V0LWIHukzZoNYSmzowTZj0=;
	b=vdv6vBHCDtPImyN9DIt24VHiX5qZUAszcDoK86abg1p0LI/n+9FfH4TkGooFAPFAlDZE
	 GQv2B4NJvFmCaIe8CGxO1COPSxIuklSBoijVZvYpusG/+sC0m0mMLIFnjS03eu4zgNfx4
	 ZOcVeyjl4FRuiCWvrsRX4VdzbiOZGWRq5ak50wuFxlLrF0OX5F+Pc+38CPTCBHzSDp1xO
	 0QdbiBfOEJgmX/aNyWQ5ndsEIyn9EHP/tBjfvXIhp15UXRU4AfGE9MtKQH8yFQikyec69
	 hUbzETp0otMKxjUI/PqsT3i/r4YqNlFuaMl864rArhAHQd24YNfUOFziRrr7w0GsTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZR9F1omN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F64C606A31D;
	Wed, 16 Dec 2026 18:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZR9F1omN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2AE51F00936;
	Wed, 16 Dec 2026 18:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445464;
	bh=5R7htNn34xms1fUSZKeE1V0LWIHukzZoNYSmzowTZj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZR9F1omNUsj2jAS9JiyegIlES1DJopZVbKNZorxbH11XIBDkFxAFjnl05TXMnLMua
	 50qFAkhRk8L/0VyM6WvT9kNwNEM1VBigOzZHQboUq4FPsAXzYdGFs20VYkv1g4sQGz
	 ezgLdTfU0u94bBOscrfJTbumcxVzYxn4NZD/s9LY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.1 470/540] clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
Date: Wed, 16 Dec 2026 15:52:07 +0100
Message-ID: <20261216145259.247080168@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -103,7 +103,7 @@ static int __init exynos5_subcmu_probe(s
 
 	pm_runtime_set_suspended(dev);
 	pm_runtime_enable(dev);
-	pm_runtime_get(dev);
+	pm_runtime_get_sync(dev);
 
 	ctx->dev = dev;
 	samsung_clk_register_div(ctx, info->div_clks, info->nr_div_clks);


