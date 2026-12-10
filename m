Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916420;
	b=PL5VEnJyqTKO5alSE5zYFqFuRuKwb7oFAWiHK3JvbyrKt6xC5Fy5xYYwbxeaKBurjmZS
	 qh0nCNW6zSvC1Vs/5CaUF4EmkBGm0O9hCwNi/uhoQfMLCZmfjvSSFGhWOdpoehLNj+QN2
	 aIrN9onLpjHXvVH5U2QIn+2O4OtLbzdV6yoxLdD1bKD+by3dDQH7XMBBg9zK5xVq86xR1
	 deOU57Ohdk1OsNibMdpH3zBZRjKARx5u7Zph+gQeO3GLWlZfLtVS098bj4n7XPnLAbisq
	 yswY719qQxY6FbImczKCexjdlvDXcY+dsEUIl+7qCDHTD1Xfh1/ICHov+LcdAmoQhYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UQNpdKpKLhE2CXzd9pucvZLXcHnjBhgFItdbL3qBuaI=;
	b=w+pGsDCgzR6k1kerLNgWIOClRqBsSj+upL+1T5ccrItTbjdRMc/Qg1LdGqslETcAd6jD
	 pm7Wqbg134DZcCc/RO91Bb7tvu+m+j5MOhDJURfxPuDMCbAUY1a3IlIiDPmTTMkNM1VRI
	 YznXYlSxym4t2E8mk2VXULMhXrLRkbyoaw2qE/KVO3JIl6QTttoqOVL7khf3l7KSTIHDG
	 x21mCnjF4WXgCpF0vJy0xj6NKbzp0OqlRCwP68otX4bdOGD3m4DxWE8B1xOBxL02I4nvF
	 IijQVORm8vo0AEzSP7ibxnBlKYobkzFuATy47wDvfuoc8ceY7BklNqVU/bh3en3gCXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BMx0NqE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C59606A31A;
	Thu, 10 Dec 2026 15:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BMx0NqE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FECC1F0092B;
	Thu, 10 Dec 2026 15:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916420;
	bh=UQNpdKpKLhE2CXzd9pucvZLXcHnjBhgFItdbL3qBuaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BMx0NqE218xWUIw0Ob3sJtE+qtIarJXhpl0cmPkrOTqMSh8FzLYWRF3GpPtARfzpg
	 CcvkVushjyjfPWqni0nlFeECuxVj+1hybmKTEwO6n+7OvOP3TbQmdY7+q+BVpgaaXe
	 Y/zy3UGQiZMexcu8AQMLlSpDLTaUYEvtoeTT82tY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 369/502] net: bcmasp: avoid refcount drain on probe
Date: Thu, 10 Dec 2026 14:38:37 +0100
Message-ID: <20261210134032.942626788@linuxfoundation.org>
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
[ sashal: Adjusted the lookup context in bcmasp_probe() to match the existing filter initialization and direct -EINVAL return. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/asp2/bcmasp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/asp2/bcmasp.c b/drivers/net/ethernet/broadcom/asp2/bcmasp.c
index d18e46b9d32d3..d426202b58e26 100644
--- a/drivers/net/ethernet/broadcom/asp2/bcmasp.c
+++ b/drivers/net/ethernet/broadcom/asp2/bcmasp.c
@@ -1291,7 +1291,7 @@ static int bcmasp_probe(struct platform_device *pdev)
 	bcmasp_core_init(priv);
 	bcmasp_core_init_filters(priv);
 
-	ports_node = of_find_node_by_name(dev->of_node, "ethernet-ports");
+	ports_node = of_get_child_by_name(dev->of_node, "ethernet-ports");
 	if (!ports_node) {
 		dev_warn(dev, "No ports found\n");
 		return -EINVAL;
-- 
2.53.0



