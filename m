Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444296;
	b=Z6i0vittQK9vk/NWFc+ozAPvGcx3iRRiJp8Gb4CPcGcaAnDan7T4+OUQ9e+rQBjy7RjR
	 TgrAjen+DSCImP/I1ybKIj5XxVl3Pm+YjKMe0+IYo9WHutZ61YnybKURvwc5nViLovuxE
	 idRjlOpQDrFj2H/bwD/hqELMEUHW0Q9taIzZUfrLIFtlEQ3qh4ohwoZUSjEkK+mSNDktE
	 h9PPZPWRSIKSXH417ErcWWL6LGATOirECYchjxaM/ZkzpNtbFO4McN5PJbesvfdV9UIYE
	 TxTO9EVHbEcTKnYGtJH2mONN9KtWf24W7iNXQSukMUfnRGRnEX0IXvrkk2QwKhlguCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oah5AgVCfo8VTZgKMPQY8ngc6xAMOjvufn5r0lNwDSc=;
	b=0DyQtRycniqFRbjFTuziRtl+RQIq8JbTWi3Goz4WO0gzYokXEFLxQx0mv2MS/SQg2xpM
	 3+uEAyY9XcvPg9w12RVXvanEdxAqYR8UTAxMRsnbco52p7h65YLYNOJNf+fpj4w0Pl3eM
	 UjlsB6KlfHCEwO0xBzoDgnPWHfJ124hDks1IUUm8aVt4AQ9kxj5TlO0cFi0DwAdf1F+ic
	 Bnwptc2iaMiFOvusJ1jE4P4e8PpAmdlRrs2IGNgK5SG3sFvyrPq+x5nMenr2Dvxiyz5JT
	 fHIR+b27AumdoV6C0xg4rBlOR3WlojnxPf4Cxd0KZQdxKpkylTN7b00YI+rS/Lsx0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GyF8UsCY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45831606A6B3;
	Wed, 16 Dec 2026 18:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GyF8UsCY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52CB81F00936;
	Wed, 16 Dec 2026 18:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444295;
	bh=Oah5AgVCfo8VTZgKMPQY8ngc6xAMOjvufn5r0lNwDSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GyF8UsCYFjuSzf65q6Zs8PWRd43sh7uPiEfwgwBSQWBff8It8ARVIvZXmSq0Loi6i
	 sXvToXvaBzwbC9JpyiGZ30nqhzY4/y6w3l1Nx9Z1NGxMi6AR0n01q23tbeWDBX1BmZ
	 91M11v1b+5FRtiF4llLAIfSZvrJgooGw1r3pA5tk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yao Zi <me@ziyao.cc>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 062/540] pmdomain: rockchip: Only put clocks that have been successfully obtained
Date: Wed, 16 Dec 2026 15:45:19 +0100
Message-ID: <20261216145247.855052492@linuxfoundation.org>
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

From: Yao Zi <me@ziyao.cc>

[ Upstream commit c671660ea0afeada9b6694a5a25a276bbb81e2dc ]

Since pd->num_clks represents the number of clocks described in
devicetree, invoking clk_bulk_put() with it will put invalid pointers
when some clocks cannot be obtained, triggering a warning in CCF like,

  WARNING: drivers/clk/clk.c:4844 at __clk_put+0xf8/0x12c, CPU#0: swapper/0/1
  Call trace:
    __clk_put+0xf8/0x12c (P)
    clk_put+0x10/0x20
    clk_bulk_put+0x38/0x60
    rockchip_pm_add_one_domain+0x2b0/0x468
    rockchip_pm_domain_probe+0xd4/0x2f0
    platform_probe+0x80/0xac
    ...

Invoke clk_bulk_put() with the counter used in the loop of obtaining
clocks instead.

Fixes: d8b384777066 ("pmdomain: rockchip: fix clock leak on domain probe failure")
Cc: stable@vger.kernel.org
Signed-off-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/rockchip/pm_domains.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/rockchip/pm_domains.c b/drivers/soc/rockchip/pm_domains.c
index 2697977cf24c3..7f20fea08dacc 100644
--- a/drivers/soc/rockchip/pm_domains.c
+++ b/drivers/soc/rockchip/pm_domains.c
@@ -667,7 +667,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 err_unprepare_clocks:
 	clk_bulk_unprepare(pd->num_clks, pd->clks);
 err_put_clocks:
-	clk_bulk_put(pd->num_clks, pd->clks);
+	clk_bulk_put(i, pd->clks);
 	return error;
 }
 
-- 
2.53.0



