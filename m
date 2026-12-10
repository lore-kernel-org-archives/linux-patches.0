Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916815;
	b=a6nABgQRmr0AUjYX4jCkhSlOyvbXS5IAnlBUlLmZD9mWDQC3Kzwyk/r5HWEpIHMHO0Lx
	 xIo1v7e8tsRNjSEK7BprGCpKxT7CRtHk8b/5PH9ixIkFlL8BSQ7e+hlIp/lNIX7s8mDpI
	 K//kGxD54KXMDyWBhOgox1K1HvZe7qhFEJLcaOuVaSEfChGNrgRpKg7fOiYtkqYTYj7pJ
	 pqWWMOE0e8aDEt9jqrQ3W7AeNOErrUMDp1TmwMrUk/AkGOjY8Eh9uFkj+HkmcgaEtVqbl
	 PEUiU3pHCXpqp2+z6jjQOasjutPhYiMKvQS7owA7Qf37V4fDF7EZ9w2EmperrjS5oiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4tWA0CuhHE90VHz76WSXV4mjiAOXbQC+YUPPLAatVQA=;
	b=GQ6f7JVssXVEyG6uI6GLJxQnvvurEhsCQYtv08Bry7epw3O0Q6T9dO6Tu7amZ71blpQh
	 DIiaJSDvmQ2Sv5DWMpSyyQycNC1iBUS8lQwjm+yqB4/riFOWU3uKqjFe/GRORy3vdRqfo
	 VfoaWEpBqk29wSDpC+Xkb94sf84HkvkvaetQe0u4X+iKkygTY6jG4L1s5obNziE1/85qk
	 j8i2HCfQLS4MgB7XKCdQMoNmSN3piQ8CNKLvn6kGmhSGz8zMIBHN73WaUvmOu6ICLQK7X
	 TiccoLg+HYSTaPTeo1ZG/v+J83XMPhIBiVVurCqUWeE9e7t4JXpr2qAJPs2khhFqbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v7JuXLAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4417606A31D;
	Thu, 10 Dec 2026 15:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v7JuXLAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0317C1F00A04;
	Thu, 10 Dec 2026 15:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916815;
	bh=4tWA0CuhHE90VHz76WSXV4mjiAOXbQC+YUPPLAatVQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v7JuXLAJh/RXY60yOHEIyYYKx3EITYbZggBIGHbMJ/Li/aTdFHApT6Qax5kiFX1zY
	 qu/jjurd6/RK53zEWhZkny/vkx2OpBMpcLhYBkGByL6JS7mzhH8VNteuetreyl5O0t
	 dHEvSCc2lQZsjsiTeMAZeDtU7Z2au4HGgXHtmwXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yao Zi <me@ziyao.cc>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 483/502] pmdomain: rockchip: Only put clocks that have been successfully obtained
Date: Thu, 10 Dec 2026 14:40:31 +0100
Message-ID: <20261210134035.925058514@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Yao Zi <me@ziyao.cc>

commit c671660ea0afeada9b6694a5a25a276bbb81e2dc upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/rockchip/pm-domains.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -754,7 +754,7 @@ static int rockchip_pm_add_one_domain(st
 err_unprepare_clocks:
 	clk_bulk_unprepare(pd->num_clks, pd->clks);
 err_put_clocks:
-	clk_bulk_put(pd->num_clks, pd->clks);
+	clk_bulk_put(i, pd->clks);
 	return error;
 }
 


