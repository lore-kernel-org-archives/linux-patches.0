Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916723;
	b=xcjDlkzLNFVoCIDW8ZD5sZRu57/eKy7u0lQVnaUfnJewGaWB8jzCxoksQ75kpB6cdcf8
	 rnpXFl/BuO9Tz7rzDORlqXhnDOeNtJLg62LdUqh+WU28xkXbN0L57rWNGdQutbghFX9qX
	 9isxDp+aQGXRHpipUGw3TNblEWFqGkQdRln0xIKU9y7RFhayRQkRmvuh33ie1/4yBJcei
	 X4TMSPSZNxdng0HatflUIZIhLwd8HMXMm+pRcBLoq3epKxNPpDt3s2pWrD3YTeB1MrHoj
	 5bcMPrHzevzW084lAVGKzowy/ibs75pRhGpHIoNA4U/iP6h06Z7t6CmaxyrFuQ7kV6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FGQ+9hnCSVuexsO2Vz6+p9b6f4GkmQ3trzPfwaigf+4=;
	b=u96nEdSLAVFy77GkeuewwBa2pbQe+7znG68f5vVTBYKfhxkBWTK8XwUUlzNOSR69rXdw
	 NcJDlcucSR5p/vDO7O7Kj7Dq91z67dyb5EuEmvq5KDbGfwFOgJ90DHlAh5vG8yR5qKlmy
	 KjDbV6s9wgmf9RjwQH1o9YJxQ+A//Cpsm2nVp1usr/fQfhE7OKQ4eaLXj/JFNeOUvVWQ3
	 xDTZ7OXV2iVbVGvM3m49ucUsuf1hJ8tDopoDayxk1MV4Fm+RbmKyzigjEgmiAug4fL4BA
	 W0ENTPl1VGuQ1HYh/uTEyzrXhnP3Zd89Pvpj5UCoeqEzQJr/yNUnPRPMqEmt8+MD2fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6HRkGZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE09606A32F;
	Thu, 10 Dec 2026 15:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6HRkGZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F9A1F00936;
	Thu, 10 Dec 2026 15:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916723;
	bh=FGQ+9hnCSVuexsO2Vz6+p9b6f4GkmQ3trzPfwaigf+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z6HRkGZgcQxQUej1kRJGzKBoVMiOmYWYkTU9MILCoVchfXJiNPzZa7CwVCeH5ip/T
	 SMSAiAIfPt6UOeRYeOmF+Cr+0xaBjhcnpYsSF0iltUMqqEWqk5Tba3Oigmy+/16AnS
	 7rSEMAtylcQEVxBlTL8hd/qGqIvX3eOA0BbSbQMQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivy Lopez <skunkolee@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 437/502] net: starfire: fix ioaddr sign-extension causing ioremap() failure
Date: Thu, 10 Dec 2026 14:39:45 +0100
Message-ID: <20261210134034.730437255@linuxfoundation.org>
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



