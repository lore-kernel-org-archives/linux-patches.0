Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915210;
	b=e3XsF82KsdTFXgiaJtlvfoxUKa0rsMNrkOXkgmB0XIpTUIpXw4wfivHdjbh4s4ptQk2r
	 kQTfl8UmDMwepNGgjy4ajCO4KMwAuEXWn2UJXOKEJHFEzeuQ8GVeR3vhpFMDH46/3k3tE
	 2xomc0OgFb60BSY57HAOPjstb/tiLm77XJ5zolQrIbh/50moWp9zagdrPMmroKQkPIVda
	 4zOzYy5740aa8d6xh8Qdd7eAkxN/kIoNrlMB6wDKOTaL5EhjAJ9h/1Mn4pIo8EODmLMcK
	 yZgQ6Fz4ysKJfiPBaMX6OE5cPKmjnAAuWGc3FrRvKyVvYsdZJ9zB4E7jU8pWzKawFMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oW7u+A6mtzSmwnsZBQkZnzFgbMy6+6a6fWJ1FCWe7iM=;
	b=MbBtqZziVlnw5kCEVRFLOWwR8Xhgxam4JiFPCILc4I7+VbpT0pcD2znwtklbH5K7xYlD
	 sAN8+XntUbCJATYNys7sHZ+BwA6wTujwt7+YGUn2l8wZNjliKP2W1srWXSUV5VgTNm62I
	 KYMiTpBZVn6KY38JxoHMWu4zdDZORRB8fcrxm610OVxpbxbdSMELugFxnP1sZ3Eaug42F
	 VMGSpwtH1iOGGV6o1iYw/VPKRNbReFztOKC+gsWDyDfQFMiUM1DbVpJDdYXsq7uieTDrZ
	 5jn9pMM4MDzPo5o+TaG3UuMV6+ZgZa4QQQE7X/D+55czJS4wFPacpGU908wPDHX1D9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nsj++kbW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B00606A31D;
	Thu, 10 Dec 2026 15:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nsj++kbW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069991F00A04;
	Thu, 10 Dec 2026 15:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915210;
	bh=oW7u+A6mtzSmwnsZBQkZnzFgbMy6+6a6fWJ1FCWe7iM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nsj++kbWGqgH1ApWOPZf8y5jirtfvFFt+Pq2kOrvV2cdG9d06aOlBNW0jK1WwzpkY
	 alYDvDRqBsRNxRpRTLqEZX2tVc1tecgQ1dVfsDSoMwXORdimv5Xlwp0jKLNAEMh7Wg
	 SO5x5k6t4ONpUSNYr9b4OLU5/Bh6fewiTgUEOLsg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivy Lopez <skunkolee@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 515/592] net: starfire: fix ioaddr sign-extension causing ioremap() failure
Date: Thu, 10 Dec 2026 14:39:46 +0100
Message-ID: <20261210134045.285132281@linuxfoundation.org>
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



