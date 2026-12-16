Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442001;
	b=Iahbp0ZzLaHsJW8WZc7ORST+jJUB8LLxI55DOXbAMToyH90ZP37wRDNiqQsMruRu7er/
	 XF8F7GzqoXUVztDgRRYXZugpwbV0CTp7UrDruwdEzoaZXMoYDY/Iui/A80xf0mZ+rd3Fd
	 N1Csqi7uwgJxKl3mAYk7BH+pCBgmC+4bq5f2vL73EkAiWtD7FDLKRzhcr6A3w1SEzb1pB
	 p0tI0ZdwOXkAfiujH1pzuKC3IxhMPvGh8kr96OH1/fW9qMQglvL18ne89at6bnAxYEkrb
	 a9TzkPBAZsaQp1kJE0dlcjbEVmYqCI4qoMIz4+jEyoovz0MkFT05+dl7xQCgUXvmGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R+GYin/poH8PATU07YbCmaArdMpiyQH+aCwACdcfwtQ=;
	b=g9gUvgIKMe/2K3c/1FQd1bZNUnFAPIBW2d+I3+UpGYR/lQJZapYiq/ZBKOG+mlbT7m9o
	 jmYNrNZu8O13nm5vApHXbDIy7bONWYq3p022mV4DntZrLgOfKMZjXCketJm0BDyITddIy
	 kcOsfscItNgGmW05mF2KN6d2UtDVwx62K+DudRuPfefy9Br1t3pbCnaI1UOwh2uD/ble4
	 iIws3H8rsZfB+hVtYJC2o4lTkQ6HsNR+fmthgNzza035jy1gCaIe4vumHM59u0xN3xgOQ
	 FxVSB4U0WF+bBzcQ8lyOH1pLskz/Kc1IAm9KGldjNkuahz6w+mbT96uVewBfPMDCv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bidiWOq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15E6606A31D;
	Wed, 16 Dec 2026 17:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bidiWOq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038351F00936;
	Wed, 16 Dec 2026 17:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442001;
	bh=R+GYin/poH8PATU07YbCmaArdMpiyQH+aCwACdcfwtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bidiWOq1F09n3REVEIABqyyfCZSw5TIueHaevwWxVyoDHBDnuVJcFtW/nrCUfkcem
	 7gXfkitYJEnRXK9hn8MAeaISxXCxUsZVXm5vCe+pAE5dLsbX5cigZhIic+TxqW0ax5
	 K7sDGkV/NkWRgRibGZCfv7ZT+MjR2Wl+iLZqyHa4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.12 624/747] clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
Date: Wed, 16 Dec 2026 15:51:34 +0100
Message-ID: <20261216145322.371555765@linuxfoundation.org>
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


