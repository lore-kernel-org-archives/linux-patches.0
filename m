Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911473;
	b=mK1AqfFXQoA1xiyJ0UW2esGU0yu9XKTNmx3hCBTYpzEjaxH4Cr4q1FKDoVa3Lt8kPgPO
	 DO7kt0O+doLkqLs5OHclQjhHo/LlahIF0zCemwHCurDh95FtZBwL1ffG+ou0cgeKA/ZMh
	 v/Mo0SZlJM4RrY0/gs5fO5I8t5KmTivEH25aOoDxZhk1OvTf2L376s111LT2VBsTDMv/e
	 5mUnqeros06r7amZyV7cCZHMl6UiTebI8AuoUWuFHBMKm8WCJOrOphgjiMRzH4YGFD1Xu
	 cPoxkzuFmL9p73c0G0iFMoHODdRLuvZtIF9vEl74TQhgYGhfDFhnfKLIFXf8hcNeWCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/t8Bu3zeQee5eV5jfHn5Euz/wfJJdeDg/6n4ZZmd5xI=;
	b=q6B1AryzBAGvWfhD8G1x/lRMNGR/N4KJlJeuZV1yiB5QcS8WHbUb9n7U0dbFCLjLO48h
	 AwSHBDlOPjt5PUwhoi+rhICXcOjHje++VNnXfZeeUZ6Da2xqZlr86Qi8hd6xcK7i6zyx9
	 AHXm+bORuf0+q2n5WhwSgFJJMBSH81mo8coFNG9yLnte/MGxBmEMfTS0DQMCGzB78ATLX
	 utX+jfRk5NZcZ+CU7B0+DohFgLiE7Plfr8uM7H9k+N6jysxiSreN+c4ZRBWx44j5YO49k
	 25x42axKEvdD4RHY0W8mJQPR/ZliiFeOSTLK+vJQ9S5HefMkj9yuukQt5AoLw8TvpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cpjxTsXd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9BD606A31A;
	Thu, 10 Dec 2026 14:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cpjxTsXd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6251F0092B;
	Thu, 10 Dec 2026 14:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911473;
	bh=/t8Bu3zeQee5eV5jfHn5Euz/wfJJdeDg/6n4ZZmd5xI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cpjxTsXdTym/fdF3yG12pONOezX62qLGd/qS9nNTjQW76lHlLLQe5/aPOmW4df07v
	 cTHfGx6ldqxmzUdjW3oU49FXKddeHrvva+S80oCjXG7BKcdxja8mAQdNqZoe18zOG8
	 Hjteo/uEkN6r+Hfd5DAXgl3VAn9knBuEuGje+pkA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yao Zi <me@ziyao.cc>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 477/509] pmdomain: rockchip: Only put clocks that have been successfully obtained
Date: Thu, 10 Dec 2026 14:40:24 +0100
Message-ID: <20261210134036.010378023@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -931,7 +931,7 @@ static int rockchip_pm_add_one_domain(st
 err_unprepare_clocks:
 	clk_bulk_unprepare(pd->num_clks, pd->clks);
 err_put_clocks:
-	clk_bulk_put(pd->num_clks, pd->clks);
+	clk_bulk_put(i, pd->clks);
 	return error;
 }
 


