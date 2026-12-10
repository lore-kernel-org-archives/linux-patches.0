Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915275;
	b=I4tVRDCaZOUIWyNAtRlpr9x6WeyUQXiy4Jscq9YV6E+tdywSJYx/t/n1j8UtLN5b4B9M
	 /OIGeSx3gXe+SeIDzYolnBqniYWLh3w11fN5t2Kus9qQUUSamsFSSqIWEcMlcNEDJ1qZj
	 sM9ehHB1T2aBAlos4ueguc4jDfQuKkIY9CGko3S5VnNwVOiCz0KBDhbZd1Qcy6UZtw/F7
	 znfFay2YanKDiJQJ0BoCJHUDaX2kSV3EVVXdnRLTl2IjU4AGBbO6nbU7XA1ZrJA4NU/ft
	 LcN+pRDR7L+7r39ix7GFZ4wVMHYeW4dAX7/B62tZmgZEu4eG3y43czmsOjQy50J4Uew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8h1uYm5m+qvYvRuxF5CuMWPv+c1tE1H/WDrIhNLYUZE=;
	b=R6dxmyOELTmqOZil7hJt4d8kJF1zMP7qUX8dh2hvGM4DPNKpHCJhPvoarUcSmmk94AMY
	 PW49SJuTsHkieE1hHG6ftaZw1Y7bd3iY2wOT5VoJUTh2ypqOJuLWNgMklzYhi6AY78x6X
	 oEoPXKBSPCt1aEd+XYB+32ofhfx/d0+AkrMZ/QxugSPeHIHcoxyf5lbxIjEL64qzXhYgY
	 z3YioCLE1dd8CobIn1Xzc+X04Yj+c8QDHexMSDfuxRq2t7EqWZAwu1+6SZK/A7ZB1VxTS
	 H/muSncjtpKrA9tLaVecGg4Yemzv6rpkgoXq9L5yCpk5KV3TxIhxHCXDI52dSeK770A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rS+ZNBn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036E6606A327;
	Thu, 10 Dec 2026 15:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rS+ZNBn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D4E1F00A04;
	Thu, 10 Dec 2026 15:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915274;
	bh=8h1uYm5m+qvYvRuxF5CuMWPv+c1tE1H/WDrIhNLYUZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rS+ZNBn+g/h/oQ4r6uZR3zLCqv688EAS/z8syE+3MXpTycJ8TNbzCtrMY2TH/3pkQ
	 mfCUymTnZ3X5VG1VysVwnU3OMFqLmuw9wFQ1dqeUcUwVtBGJEUls3T0OXJvwMv4pNI
	 mEfJgM8+V0f/gXLgffWeJL3U1jDZLDpgjzb1m0NQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yao Zi <me@ziyao.cc>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 566/592] pmdomain: rockchip: Only put clocks that have been successfully obtained
Date: Thu, 10 Dec 2026 14:40:37 +0100
Message-ID: <20261210134046.497961095@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -801,7 +801,7 @@ static int rockchip_pm_add_one_domain(st
 err_unprepare_clocks:
 	clk_bulk_unprepare(pd->num_clks, pd->clks);
 err_put_clocks:
-	clk_bulk_put(pd->num_clks, pd->clks);
+	clk_bulk_put(i, pd->clks);
 	return error;
 }
 


