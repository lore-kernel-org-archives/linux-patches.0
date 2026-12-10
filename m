Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917891;
	b=PLXvfvQjRbNugZIwBiYsUQ1hiRbYDa4Rm4sZk+jH/rnXo4wnWhiAEZd2rjKYAaYRUO//
	 00VOsWgiIjZyZeIzFqjeJUtqBngidagLQlrCtYqN3+oIK9VGltMorrRTSbleoaPOdqjfq
	 Po2bUX40C2yoST4ADIJQN3gpJViboz1FYT/0J+wo5chP1N32koxAWW/Je3QVTe400Jdbc
	 YKo1u4BaYFOTVNwSDcNDVchiyvhj0z2syTZ08oVH6v0MwsNPLSoz6tkAkyiNGlA9WXH9C
	 pY0IJIZVF/8xOrQChY2xKWPKGQVTZUzK1XKEWv0KKlk0Z+aQqAoFoZzf43ZO2fM63hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N3H2Thl48fAe8Zt1QVHzCCfR/3nqtm0akT9N4sU2jT8=;
	b=YKIhs6UWTZNYSh0xS4BkWjcxjwVkyF39PmaZjdONyWvyGyKeJGy4fa2WagRSsBHNGSMb
	 ncEDHyQWbomjzhU0+Ppbl+zuOIt0AIY4gcKmCKJy8zJq/fxfpth4IGriTsDZCitr6XMmG
	 AIDxQysOAf586LFl3y1LxlpxyCsjO3lvxcysZlDImiLCNqaSdtLUygrc+tM6RJVsHxvBC
	 rhQyRhQumQpp2aXh56/uwJDVQUa0i5f+JuQ3bYVqDOUtfpNWUn9nP9pgD03mDstF6mvdL
	 HhMQC80jfXNm9YAvPE7e9iCedVroXZqzEzT+l33WDg5SVW32O75Q1Fg+iCsEjV2URag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAQQSQWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E08E606A325;
	Thu, 10 Dec 2026 15:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAQQSQWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F801F0092B;
	Thu, 10 Dec 2026 15:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917891;
	bh=N3H2Thl48fAe8Zt1QVHzCCfR/3nqtm0akT9N4sU2jT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAQQSQWM2ws/AP3kc0OWEsEEAoNu1l+ohKIBLAq/Lk9lVQcPd3BVQWiRJM0JkUrQ1
	 zjfr2DPoZ6sVAGyYTqCMlqdOgW+Bv2ADMSg4xvHpz6U+lF6VoXn8wmL+layjZfayud
	 3suUUJnmVtwFWnSscRFvX2+XBTON3GEaYasK2HPM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivy Lopez <skunkolee@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 389/443] net: starfire: fix ioaddr sign-extension causing ioremap() failure
Date: Thu, 10 Dec 2026 14:39:52 +0100
Message-ID: <20261210134030.421347932@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 857361c74f5dd..623ec802c17c5 100644
--- a/drivers/net/ethernet/adaptec/starfire.c
+++ b/drivers/net/ethernet/adaptec/starfire.c
@@ -642,7 +642,7 @@ static int starfire_init_one(struct pci_dev *pdev,
 	int i, irq, chip_idx = ent->driver_data;
 	struct net_device *dev;
 	u8 addr[ETH_ALEN];
-	long ioaddr;
+	resource_size_t ioaddr;
 	void __iomem *base;
 	int drv_flags, io_size;
 	int boguscnt;
@@ -672,8 +672,8 @@ static int starfire_init_one(struct pci_dev *pdev,
 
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



