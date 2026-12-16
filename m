Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439523;
	b=QwZhfioCFA7sopfd5RVxDBFktGM8MxJ2r4yH0k0z19Ewux1+4f8drf4eE85mXZENIMlS
	 4ZG47odGvq3lrSx6eQLPxllMBIQBVXF390A4YjNjcB8FhGpKp64bR1hNMImfCncnkefP9
	 9AMdK4OGBASbg2prYNCae8kmt/xwy8T4gCIODL6G6doH20SGaj+/YTdUylV4EuHUhZjaF
	 qNav22yUmsewKciCxO71xN0Q35ZWsy10SezB6X8yo8JlT+wlkkovXyr/Hha30ajXi923p
	 tgpJ5/cNiTagAyutyYzwg0LoKBPTlilAHjfr6H0eROuxkvQkyTZfd/1pjIlxb4lWnEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRi+NYAeHxZz1hoqJuSpSwjsMRZ2bC5XLw6qnBYujPM=;
	b=gPBhd0OmgD5TipXMWVWtcWQkvQ+LpSa1pAuFehQldX9PhMB9Sq3h4HeW+0ElkghW/tUt
	 FXv/KQIuWfrtHgstjdVYsi6k/5glbP+F1lg1IpBfTjWMbQ1pfJ0vjzR2tbPStdhJos3GC
	 wwMsaTWDjn3RKcgVWMTkDsJM3pjQNLSFSCnnxgbAxHGu8B0e3LVx3vYi3WYKgIfTd7kI+
	 UFrFJSxbYoTJcHb30nYCpWRsGATU5PrU8XW6SsqEMfIZ1tDGtf6Fms55ElCm7KuLEQ3XJ
	 IKFKkqZA2TAiObGrDbP1iJKAsYkTUm+Jdjmb4VSwK0qR3O8vzLxVG2OVTOf25WR+NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDbJq3jt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8955A606A31D;
	Wed, 16 Dec 2026 16:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDbJq3jt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1921F01562;
	Wed, 16 Dec 2026 16:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439523;
	bh=SRi+NYAeHxZz1hoqJuSpSwjsMRZ2bC5XLw6qnBYujPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDbJq3jtMekUcTxB3T8bric8oWT42DzKni3DI/JNf3vqGE/0Uc+Bsv+lhzeUSy5zz
	 Nda82cF5usl5uGH9RJC45khCEbemxVx93gasr+vLEcqm3C910q1U+rRwxOZ1sSmQQN
	 K8ajebq2TuTHYLav0xnDn8Tox+kW0eHBDjBzCUyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 728/986] i2c: octeon: Fix infinite loop in clock divisor calculation
Date: Wed, 16 Dec 2026 15:49:47 +0100
Message-ID: <20261216145346.365099602@linuxfoundation.org>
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
@@ -823,14 +823,14 @@ out:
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


