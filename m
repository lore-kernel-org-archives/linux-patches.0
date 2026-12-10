Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911183;
	b=BRtiysgxmqJE06F6nE9xJlF9mpb0xe5jjuGVkaLjfP14xLMmE8rAn8X451aabdj5jnNF
	 adTZiwYpUFgPUnCgqFkDRpSr27j9wnKuHyBkyNagdK2VWZOcrenMblk+1sAuGuuUjo5q7
	 ZaPVPMBiG6HYijjuxPNU+Jpj1bbp20d0HGXsznX5SQPNtWZQw4VbGjqlhSaRXdLZkC+fb
	 EginH8RiOY6O5ZEVUJiIELeBOB1BAVrXUKxNBR0Hqe3BrDYkhmcezF/Ee68dj8CDQoLrA
	 nornkmxNUItxxZUBr35uBDHpZMkJ/ZDhM9wy4Il0FgNKEsyNn1C4TP8hj/0NS1aKYUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5r31WrJvJ5irVhexKrVUfwGtaKftUKp+E0hSf5+C0K0=;
	b=r236IAVKsZw63BF5p1H8iGKzbvEL+vsBbH768NLQuH0dXe+pEm+YNjdq5jAgPwE59kIQ
	 p7qZagOQfDwM017UIRhUJbkBL0iXUfq2uNznU5dmDUHmdbxtq4gVKGm+AKfvEjj65uPk7
	 bSwllsnc8irIpAGH2b22JRUpdvGi3JU7AspnWf9MqnUXMm4bZ0dJvIH1lAmck6zISMmRT
	 a4aF278EZuZRMPaEmeF+65aI9DJP8kP6+QTyzL58xDB+Hd5xaW3aW45LJFisk29ThXqIR
	 ygnOhvubGXM2sHE8Cs7a5ajLjoKpcxypDGfl1X15Nylxw/JOX47O2m2iXHHPfe1El7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MzTb/Dij";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0489A606A31D;
	Thu, 10 Dec 2026 13:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MzTb/Dij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C551F0092B;
	Thu, 10 Dec 2026 13:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911182;
	bh=5r31WrJvJ5irVhexKrVUfwGtaKftUKp+E0hSf5+C0K0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MzTb/Dijic9u4t2fJk5+1VXoTxIrUcmZHLBuCI3juvnBqvtY5pAvfwCB2PDiItnwJ
	 7d9fCasVswWr0WVeo7+Q7Wmi1+jaKn1seZ0wWEWZjE8vQwK/J7mH7vkTr0lybl5KHw
	 gvqHHu10ElGmd9BAEh40vYZ9Y5raFXadg14cTnfA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivy Lopez <skunkolee@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 377/509] net: starfire: fix ioaddr sign-extension causing ioremap() failure
Date: Thu, 10 Dec 2026 14:38:44 +0100
Message-ID: <20261210134033.352586174@linuxfoundation.org>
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
index f1109d90e1fc1..b2f3998e128b4 100644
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



