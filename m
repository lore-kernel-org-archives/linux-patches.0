Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380397;
	b=UitunjlBRX7Sk5/5Nz/BLZDt2HoZ1EUI0iIFx9/oH+JHJ760KBdLXAe8krTZ9/gEg22C
	 zFrOBCLGgiH/RxX0xLR/bfJzsDezGJKAilshesguQGxcFShC8JhfFZndCq/s5rDOoBkcS
	 7JeApH97opqeC9KNhS70bm/Yxaw0GRp6f0iyH2X4a41flJan1MO3Sf2poMgMC8XqG8sj3
	 riSDBVn52lduBrtRh1RfS9hEJ0x2PW6HsSSSCmhwMNyx2dOSAejCqb9BOtzYJR5rIqdQ5
	 Uyt8s2XE5u6Z+CKADPP+VHzFouCU1nXwXR9zOhOOIGiySHODrj+RuUamimhRHIAlIzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hEGo5jwLvdl/CV9Xk/036EDCQxoa/1dN44jRvZe2VcI=;
	b=P11fbaAtXbnRhLud9deLPLIMniXD0POH3yzSItJsTZnlAURpbaQMjbmffO8TVHATImoB
	 sKs1qpDmWaUmS645iZ0oQgSGhXbzOzelyXHZ/9KwBk7YsqhyLTjf712vpHNbPWovdOcs6
	 rPwG2KhiMNVMa0ygaWHI1VD1pYYz+QvG6XadaLhmbhTqRTDAXLksebullcKKdSB8LtJp8
	 Sf8q+ddnwQO7n1p3HN7OZk1slf2vOgFaXRz3hj0uYUi/Tx+1A1WIKZaaAiHGSUEeTDogm
	 pFxc4kstNlftGWaVxNzwUnwJO2wzsH/Y9F/aiMh1aON5+QGbOSeya7bNsp9Ph14koAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lT+pvv4T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B828606A32C;
	Fri,  4 Dec 2026 10:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lT+pvv4T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F021F000C2;
	Fri,  4 Dec 2026 10:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380397;
	bh=hEGo5jwLvdl/CV9Xk/036EDCQxoa/1dN44jRvZe2VcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lT+pvv4TfiCBVvrOGgZ3T0syhqcY6Mc66bVGO/X/8U2lKxgtvlHDDXAjysbaLDB6h
	 eYH8SMafuZ+ZeMJUvYARcVPvqlaTjd4JUAAiIu6MAWvE70duNMlZoazsSVSttBEF0u
	 jfwavppZeHGAhjxlx4xlPKDWv+t6tz6M3WfCWjT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 254/742] net: bcmasp: avoid refcount drain on probe
Date: Fri,  4 Dec 2026 19:01:58 +0900
Message-ID: <20261204100641.807707571@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index f41a79529f100..eb3efbf8e35c5 100644
--- a/drivers/net/ethernet/broadcom/asp2/bcmasp.c
+++ b/drivers/net/ethernet/broadcom/asp2/bcmasp.c
@@ -1342,7 +1342,7 @@ static int bcmasp_probe(struct platform_device *pdev)
 
 	bcmasp_init_wol(priv);
 
-	ports_node = of_find_node_by_name(dev->of_node, "ethernet-ports");
+	ports_node = of_get_child_by_name(dev->of_node, "ethernet-ports");
 	if (!ports_node) {
 		dev_warn(dev, "No ports found\n");
 		ret = -EINVAL;
-- 
2.53.0



