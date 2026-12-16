Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435856;
	b=pBR9u9taQ3AbCOPD+HWH8eWqNcAUW5C8+rnEd6oQmHy2jWdNqGr7evP5eaIN+E0g28Nm
	 taTLHbPW5s/YQ5hhBXb7vFVsw5cgmgHldtEbKPUIBVVlGsFo7YDIKsB1d0feqj2As22iI
	 ctx7nXEosNKp115DBurtYe4awoCUK5O28Kt2TiIyTxUWlvXzcwmtlsRW7gv5yo58TkGnj
	 UkIj5OXCTOH+bT+IQ6Arc9G5PVFbGFmx5CZnoCRrgn5cTRfR4xdnDGtTJaQVqeef8aYa2
	 n+3gMTjN0MjqqlLI4TNQY4He6IS7Ot8yu0JQ9kPnyd1y7F4A9Edx2Azra2TPqnOV0gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LK9IHjkHTWKa74W32G41CR7pcphNXY6/ID1+ylHB/H0=;
	b=0d8xNCeTrwfiXwDqowVEhUPJaVdIBPC/VIrxfaI/vwFDvaeiUOhLFet8US7eB7SjZdTc
	 4Ti/kuVJxoGuvjS71phzzhAzGLUfSMpsXpLAueYafmCeOQr8/J6+BnewTybXvkXroOuV1
	 XYvIKKXFI4+iE1gyi0/BOCExRVjsJXgSF9c0dwGt/JSi7WPl+GfmeQvzIbgR11dV+a5DL
	 8dBxlbZ35shurHTlwRzNFiwBHegGMUwoGRDiVc81vX3iFF7fo8styk+rCpkmfwGCzRM/z
	 0usfc1u9zIO3WuJ2yG+HkMdvCgS7vz5BEJFP8bpPwCa9A26XJkHhcsYLAOcjlW7DyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F5DkeMdY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65217606A31D;
	Wed, 16 Dec 2026 15:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F5DkeMdY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9CD51F01567;
	Wed, 16 Dec 2026 15:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435856;
	bh=LK9IHjkHTWKa74W32G41CR7pcphNXY6/ID1+ylHB/H0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F5DkeMdYkolgAqU7c/77VK/Pwdqp1x6//+fnMwNiQ6qkK5YKn9I5scmaMpyn+pisA
	 6qMCVyDOU/N/KTItdSpkcBJSgS0/fceleE1/FwMBpKHMEabtb4zAQBHkawJTL9OgDW
	 y6aT7d2T6sJy9r2zY3z4aqNhv13Aqj0fs1PSMvxM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 7.3 0847/1124] clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
Date: Wed, 16 Dec 2026 15:49:48 +0100
Message-ID: <20261216145404.055013861@linuxfoundation.org>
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


