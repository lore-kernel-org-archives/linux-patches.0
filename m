Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442124;
	b=v5ejx7BuCfhJCiAM5mo1nhZc5Cr0gD8qTdrkjbYReEqvk8U0f11RwUqGTY2hu9kjwHYq
	 nM4nBU3sdYQ0G2DVk2Ubt1QZhvTzbtztkW/Fqsm2fEhBxN3tYN0aiUKaCTxEzkmVZaciM
	 V0NuM7DU5w80viW9bb/kupMra/twdcSqyQY1lq8JjaZeOAlH72XAPwPiuX2yidQfZUYHo
	 tkKxlgpn2JxykDiYAl7vvtOsRx4gCEAHo8Apw11kNb2+fv75dAgqfY90gvyAmkieQus7E
	 nyN836zFmpQDSUw79S9PQx0hS5JJ7NlJT7mEmUZkDprueEdO/yGLk5CLw3rCWo0uvjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wpeEHKU8x6ykl4NpnXU1lg9LqICzLI2B2NGaoVtqfdw=;
	b=QSCyCEeG9BfkWdwwAMaqjMZlIy8WJkLCwYeJjaCkkP4dLelWGE+cfRKYYdC95kYpKLAY
	 aZ2Tlfo0x2lY0TlvH1wzE9lp3E28i2ZuVHzSQaWUeQzhsQ0T4J9ovAjjaJOt0t0XCvbJS
	 qOv0r3iJc6YibeCj3JtdSSumrFJ/cVIdq92Gi0Oh3/raLeOnWmHQUK+k7d/GnuU5FObuJ
	 0HrEG37AXhsJXI085cT/pe67AZQuTRaTkgE4nL+bb3+rWcPwj9xNDcApuVcMtEWg7aO5x
	 VrspUhoo+bhQOFPWRt7vN4SPu4qHyp+y1IYI4Lnjc7728Xci/sgAeBSBSS0fbktBrqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gCB1/hH1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AF4606A31D;
	Wed, 16 Dec 2026 17:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gCB1/hH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B872D1F00936;
	Wed, 16 Dec 2026 17:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442124;
	bh=wpeEHKU8x6ykl4NpnXU1lg9LqICzLI2B2NGaoVtqfdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gCB1/hH16eQsCJ774X59+1QATnpT30dLWzfkqOwXKEKczrnHxpz+kO/WIBV9S07CI
	 hU4DxmOhFMzaOEhfVg8/y9axrjZ19IDGHlCwuB0MmE127qLZJ4IcBVawAbEOMJ2kuN
	 e5G0Od4AL7//zqwXN+mfreXkmUELag9Qm9LX9OwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.12 632/747] i2c: octeon: Fix infinite loop in clock divisor calculation
Date: Wed, 16 Dec 2026 15:51:42 +0100
Message-ID: <20261216145322.555638296@linuxfoundation.org>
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

From: Tanmay Jagdale <tanmay@marvell.com>

commit 7d6a4116629018cc42ea12f337236129cce5c54d upstream.

When mdiv_min is unsigned, the signed mdiv_idx variable is cast to
unsigned as well in the inner loop condition comparison, leading to an
infinite loop.

Fixes: 114c69f4be3f ("i2c: thunderx: Clock divisor logic changes")
Cc: <stable@vger.kernel.org> # v6.10+
Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261113134128.58826-2-paul.cercueil@bootlin.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-octeon-core.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -672,14 +672,14 @@ out:
 /* calculate and set clock divisors */
 void octeon_i2c_set_clock(struct octeon_i2c *i2c)
 {
-	int tclk, thp_base, inc, thp_idx, mdiv_idx, ndiv_idx, foscl, diff;
+	int tclk, thp_base, inc, thp_idx, mdiv_idx, mdiv_min, ndiv_idx, foscl, diff;
 	bool is_plat_otx2;
 	/*
 	 * Find divisors to produce target frequency, start with large delta
 	 * to cover wider range of divisors, note thp = TCLK half period and
 	 * ds is OSCL output frequency divisor.
 	 */
-	unsigned int thp, mdiv_min, mdiv = 2, ndiv = 0, ds = 10;
+	unsigned int thp, mdiv = 2, ndiv = 0, ds = 10;
 	unsigned int delta_hz = INITIAL_DELTA_HZ;
 
 	is_plat_otx2 = octeon_i2c_is_otx2(to_pci_dev(i2c->dev));


