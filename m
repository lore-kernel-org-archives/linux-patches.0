Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913352;
	b=ib6Iy5xX0UsXycGLqmqbBsmJ+3uFoeIBGrK9HKTz+KTMkmZqfQ8UCdGo3bkoNmzLME7z
	 kSPg6M0+hMtYv7zPru76/0VAxpsSjpjNczuJRFLQIEtCyRbwF747nFT71AuVkCUApmhbf
	 3OecwO/NjEacerKoYfJ8BWl9RyZYeKe4tVnUxp3+KlpEQoEAcquM7FG9UmVx8iUCjmRrR
	 T6/VnzAFankTd4MFugRTHcTCehSPBZ6sPaMdFscoFM3dM4TNG+oWE/pUgXN7i3bLDOTzT
	 BtPYPW3jj37FM96awULP0DI9GJLridoeE1Hiel22bOIlmbIZos4VoGO3LIltkk7zOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aKrE/OY25ZaV27oW5wS1lcOCd+Xb1MF9RfcmV2nlWkc=;
	b=ntZOut5cn7ZS7xsXawEyG62eMAGC9xddqcBU3Oz7Y4W2zZNpwJhbdmy643Vb/p+DRBzb
	 7yRBVu6wIDeeNWU+wwwevqVdZPBdVgFCSI52f45RIi+1nwocRpAS5bGyv/+DghnMowz8O
	 RBtN+6dOYSJfgAbOSHOS8zKi7gtqgrsp7hoi3DbQIk/D1WsoEGUtK3kS3PzC9P4VFWdMy
	 z3r/STK7JzFqKJ87GPAyTBe9rLI/K6kyCKL9NlaCzQR7RZ0m/ADH5haPAqO5XDIH3Mswn
	 MxQkOXWDf4Vy3uvvPCJB+Qfg1TV0n36zM1QUjZFc7YI7moocUAhfK+5SDl2S9/lEYWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=np001SL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD032606A329;
	Thu, 10 Dec 2026 14:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=np001SL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2B61F0092B;
	Thu, 10 Dec 2026 14:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913352;
	bh=aKrE/OY25ZaV27oW5wS1lcOCd+Xb1MF9RfcmV2nlWkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=np001SL0NnARjhgv6oprJ3imOhh3yW8vpP2rSoKnYl+2o9OyHR/LMDtslsMxN3sdR
	 O21L6dQYnSp3Padno4Y1/EsL5G2S6eMVm7dr1LLT38WsS0jG+/7TopFt1CDNdXE1ju
	 ffNnZiOHa2BIpYfxaS+FaPCnLBijm+qYW7C3SVJ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivy Lopez <skunkolee@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 465/588] net: starfire: fix ioaddr sign-extension causing ioremap() failure
Date: Thu, 10 Dec 2026 14:38:57 +0100
Message-ID: <20261210134043.747425249@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ivy Lopez <skunkolee@gmail.com>

[ Upstream commit f5f0fcfcb30c677c1069c131f8e00e728e0a4fc5 ]

ioaddr is declared as a signed long, but is assigned the result of
pci_resource_start(), which returns an unsigned resource_size_t.
On configurations where the BAR address has its high bit set, the
value sign-extends when passed to ioremap(), producing a bogus
64-bit address and causing device probe to fail:

  ioremap: invalid physical address fffffffffe480000
  starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting

Change ioaddr to resource_size_t, matching both the return type of
pci_resource_start() and the type ioremap() expects for its physical
address argument, rather than unsigned long, which is not guaranteed
to be wide enough on all configurations. Switch the associated error
print to %pa accordingly.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=198035
Signed-off-by: Ivy Lopez <skunkolee@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20260909002829.224639-1-skunkolee@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/adaptec/starfire.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/adaptec/starfire.c b/drivers/net/ethernet/adaptec/starfire.c
index e1b8794b14c90..80a3eda9402ae 100644
--- a/drivers/net/ethernet/adaptec/starfire.c
+++ b/drivers/net/ethernet/adaptec/starfire.c
@@ -634,7 +634,7 @@ static int starfire_init_one(struct pci_dev *pdev,
 	int i, irq, chip_idx = ent->driver_data;
 	struct net_device *dev;
 	u8 addr[ETH_ALEN];
-	long ioaddr;
+	resource_size_t ioaddr;
 	void __iomem *base;
 	int drv_flags, io_size;
 	int boguscnt;
@@ -664,8 +664,8 @@ static int starfire_init_one(struct pci_dev *pdev,
 
 	base = ioremap(ioaddr, io_size);
 	if (!base) {
-		dev_err(d, "cannot remap %#x @ %#lx, aborting\n",
-			io_size, ioaddr);
+		dev_err(d, "cannot remap %#x @ %pa, aborting\n",
+			io_size, &ioaddr);
 		goto err_out_free_res;
 	}
 
-- 
2.53.0



