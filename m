Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382047;
	b=SR8nU+QGfX4OSQk4iVj5ZkDRSPfwS8U3uGOfzyvbZeOmabjx9DpCybNF0TK7H50pvzjI
	 z9GC+yZU0dGHFm8kx8L4Ey+0Vl2qdKZ1FZJT9MzC9vagYfgZE5tLLGLyWByJ2/UHmdXDT
	 r/ohrS/4K708tzY3/EkXgGbMd/Bg0g250fWUJlYc+Fh2Pv9FSYNrVoYhS+EZBDegE381h
	 neng/MgCknOnAaZuDLVK38xKvXSJoJ/+4yMsiIO9Xb2i4YEyjUI+l8oWUwdnajaLbStoC
	 Z7TTAzRinRp0qnRkVD7Kfh61N+/qx4Q4mZMllWdnFhtwSRy0Jz3WrhjOOzfGSNIdxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wlY/PIQs1dJc53xf7VWyKlT2ryos0A5DLpDECC7HA5A=;
	b=hY1gg2ubdBvEh2+X0AJOuWctMqe4ER7T1TcpdYxGX9Nf0pqUT2tVRNQzuh6UQ/7mtg4d
	 HZ4+QidA7C0ROMP+IMN4BwZjgVD+CaB6AH9FuU+ObxFWdT20z3gEngj/ytd43w5sBY9nS
	 6m14Y4sDZK9CjdeUg8Ri5rNsPIHtO0IA/tO3aVPX1G1ZIDmEPjA98cgJZTdXuofSCDMRG
	 YkIgMXDY5crC7oNhkol+Gm8D6LPVKIvHcd6vF/0y5WIONNEMZikEF9maWP5I4Muish5ra
	 sfeNivS5g+Ctx3qsGGPkstdsO0Uos5GVNqjI6vy7MFM7CGw0AU2AvHBkcppvvewGj9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N5gH3ra8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4751F606A322;
	Fri,  4 Dec 2026 11:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N5gH3ra8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E901F000CE;
	Fri,  4 Dec 2026 11:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382047;
	bh=wlY/PIQs1dJc53xf7VWyKlT2ryos0A5DLpDECC7HA5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N5gH3ra8K48ITqcMhUAmV1otmfnAgC9kVOvJjxWxm8DtHLefPlaWovHcNpQfDzCW7
	 bAsVKlbuEFZLNCF39/aO0oG2aVWLs6H7YUikN3q2jFl1SvHqt9vP07KHtgQzhgW+Xm
	 F8HDI9LSkH0L+2HH6KcwsFdRaAQbJrle27N9Q3eI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 286/703] net: bcmasp: avoid refcount drain on probe
Date: Fri,  4 Dec 2026 19:03:05 +0900
Message-ID: <20261204100635.389960046@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>

[ Upstream commit 846a6d0982be30aaba5268aac14a0c557d70cc23 ]

bcmasp_probe() calls of_find_node_by_name(dev->of_node, "ethernet-ports"),
which unconditionally drops the from-node reference the caller never held.
Every probe or bind cycle that reaches the port scan, including ones that
later fail with "No ports found", drains the asp node refcount by one. Once
it hits zero, of_node_release() deadlocks in its error printk (%pOF on the
parent while holding devtree_lock with IRQs off), so the machine freezes
silently with nothing on the console.

Use of_get_child_by_name() which leaves the parent reference alone.

Fixes: 490cb412007d ("net: bcmasp: Add support for ASP2.0 Ethernet controller")
Signed-off-by: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
Link: https://patch.msgid.link/1795076102979-9-385853cc@mail.zgclab.edu.cn
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/asp2/bcmasp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/asp2/bcmasp.c b/drivers/net/ethernet/broadcom/asp2/bcmasp.c
index 42f35a47bfa06..8bc929e065618 100644
--- a/drivers/net/ethernet/broadcom/asp2/bcmasp.c
+++ b/drivers/net/ethernet/broadcom/asp2/bcmasp.c
@@ -1347,7 +1347,7 @@ static int bcmasp_probe(struct platform_device *pdev)
 
 	bcmasp_init_wol(priv);
 
-	ports_node = of_find_node_by_name(dev->of_node, "ethernet-ports");
+	ports_node = of_get_child_by_name(dev->of_node, "ethernet-ports");
 	if (!ports_node) {
 		dev_warn(dev, "No ports found\n");
 		ret = -EINVAL;
-- 
2.53.0



