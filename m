Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383580;
	b=et/NxI8UAAM0cf9IGdWbawiQQiuEe9Yg/etZB1zKyzbwyrxcgd2LO45oONiG/8KcWWHx
	 wAgupsE6cv2vR+M/VmAJjVVJI2CF33SlPF9Z65qt48IaByOwKxSQP42cFPKPtR7mTYN2a
	 XoBQZBEiDjMIB9dL4IpU/PZeHujK8kTsa2drC1qPohnEhfa/0RF9xmj+R75B/s1mDfk1e
	 EVdGv2aq5rtgkRn7em2gYcJ6OZDtW2zbLLvma7d3qTj7xpaNYn9mNh+q/l2pHN2npFTek
	 VeNBQJj5vlUTEn9Q1gnPHbo0qcIfTrsTglG5t4euODrczB4zSyO8uA+YBg81AFmrt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uO1ckGQTVA2+yH/6KQ3xzCwZnd1iL+OaBKWeAKy8xsA=;
	b=KYcTK35oxXf3Zd0ClIgkJQgGOOuSihoPLVOI4QI/7eKjrQKcmxJpobxccRiVxZxKHJxb
	 xVrYrJxTTkJK6LCzcQ/TkhymfW/Iliq8Et6lxN7x7ergKEpcuZ1gpxBQgdDy2YxjGlcER
	 SFMajJHCBOVy77u67J+xhHrsCCUtN/NjRMt9c6orOguOHTRP60hN11hNab1KKCeZqj2Lt
	 wbDzC+5c3GrEGRlnLUqCBa0loZ8GztTUNHGw2xy2b5jATKpBP2QcK8C0wEFGOUnIN81tr
	 A7Z9ylNpN/OtpklOwJ0xMtOeKGD9ca3DCSZGxHKq04lhv/8GXPesTlzknNKjg8pmShA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Al9dwLXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76709606A32C;
	Fri,  4 Dec 2026 11:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Al9dwLXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE151F000C2;
	Fri,  4 Dec 2026 11:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383580;
	bh=uO1ckGQTVA2+yH/6KQ3xzCwZnd1iL+OaBKWeAKy8xsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Al9dwLXrGtIB93A/X7kJXsX8Ey3N4Oo1E384FSMu1Xs1ficRJNeoKn3s0i+nLVqlM
	 iQoNFc5ayeeWkFye+2HPVzHQ5roganZFJqry+lsK81HZHARCRd4qe4M0uT/Nq5ixft
	 mO5JInsGVmax0shztvFzsLS6Z+pZyLKhk7Ao/o4A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 279/555] net: bcmasp: avoid refcount drain on probe
Date: Fri,  4 Dec 2026 19:05:22 +0900
Message-ID: <20261204100619.763181394@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 35a35aa0ad69b..3c9c7d1d2ca77 100644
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



