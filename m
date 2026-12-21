Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870030;
	b=EOOOVfMxD9i79+kXTla8DDI4dLIeas0nEMuRNko/NhlWOVlujY6Mm6B+5HfmM4sHGtms
	 nw2gfZUKv0z8hlBuyLhX7gwb3KYj1GVn8IamOiNOyqbAgSN5pGjB0xMZolim4U8RuI0nu
	 D0S4iVi4aLhEZg3Mc3hMZ5x76jUJ95+aq94wjl2+UPUi2FBddRuyP7j/0agYh2hxBNyuK
	 quBsXfYhPbtSFAijyOQMVNQ3zUUA9bq3g6huvTw7pChbHNfPq8IhKyjaEA/ixe5S+10lY
	 r/YmNLCk1xAvBWFX1HH6g+StNaavFF7RP3f7NQEALo6aFbT2d/CNeIKbzVOekhV9+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uwCAW7DwCZjmhVUdMsf63oB5Te3IZkPEAyz1pzSjM+A=;
	b=fsoap0gai78WyILCwSUJQQaecn2YgD9ZRcMVzw88Q3Po5B/c0nfLSRIXx4XQ44XkAvSk
	 5FDwAcuAYajlAUVmKecJNALpsCkm/DMZunCm9pUfTwiXKMDzRMsTHJ4dzzB6cOT5Bk+KH
	 aAl3hMKzKiA7RpKYKBXiOQ1KT7Yo453nipH7n2rlMkkYEMEza6+z8/yNXi3Ag3228suUE
	 uiKOkSPzXz7YFMAiR7pkTmFuDfa52MHqkl8BI/6eX3/YPu42eHsLUHolvmqTKimQPDhPe
	 e9080CqNnkcZVcmj8ITm5RGUPug1gd5ghhc9U1qt0G+YlVOHSRDzFmG3Q96X12omt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X3EOv7iX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFBC606A31A;
	Mon, 21 Dec 2026 16:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X3EOv7iX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5051F000D9;
	Mon, 21 Dec 2026 16:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870029;
	bh=uwCAW7DwCZjmhVUdMsf63oB5Te3IZkPEAyz1pzSjM+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X3EOv7iXQ6bk9XU7583Xo/6d/pb8ZEwO3NoN4DR7XNBY11wcPuHUmUeLoSkK03dTe
	 RhEIVeLppRAiAO5lmd72HJmk4E5LMdiFJLBgBNHJkHTJnlb5vNMuzLtsl6aBoDq90U
	 add4rkInL1MCICSYdcX4UuUZyhV6hyCM8RC86IWM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zijie Zhao <zzjas98@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 228/336] crypto: nx - Fix double of_node_put() in find_nx_device_tree()
Date: Mon, 21 Dec 2026 16:52:49 +0100
Message-ID: <20261221155108.676808718@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Zijie Zhao <zzjas98@gmail.com>

[ Upstream commit 703737c39ee5d84dd9ba67d3f617bed948be2d1f ]

nx_powernv_probe_vas() walks the children of an NX node with
for_each_child_of_node_scoped() and passes each child to
find_nx_device_tree(). When the child is a matching NX FIFO node and
vas_cfg_coproc_info() fails, find_nx_device_tree() drops the child
reference with of_node_put(). The caller then returns the error, and
the scoped iterator drops the same reference again when it goes out of
scope.

The helper never took a reference of its own, so the put there is
wrong. It was correct when the caller just returned, but
commit 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
added a second put in the caller's error path, which
commit f7738c07b5fe ("crypto: nx - Simplify with scoped for each OF
child loop") later turned into the scoped iterator cleanup.

With CONFIG_OF_DYNAMIC the node refcount is decremented once too often
when NX VAS configuration fails at init, which can make
of_node_release() complain about a bad of_node_put() on a node that is
still in the tree.

Remove the put from find_nx_device_tree() and leave the reference to
the iterator that owns it.

Jonathan Cameron pointed out this double put in 2024 while reviewing an
earlier conversion of this loop to the scoped iterator, but no fix
followed.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
Link: https://lore.kernel.org/all/20240204210804.0febf2fc@jic23-huawei/
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/crypto/nx/nx-common-powernv.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/crypto/nx/nx-common-powernv.c b/drivers/crypto/nx/nx-common-powernv.c
index 0493041ea0885..d9a2d3289fd9f 100644
--- a/drivers/crypto/nx/nx-common-powernv.c
+++ b/drivers/crypto/nx/nx-common-powernv.c
@@ -895,11 +895,8 @@ static int __init find_nx_device_tree(struct device_node *dn, int chip_id,
 {
 	int ret = 0;
 
-	if (of_device_is_compatible(dn, devname)) {
+	if (of_device_is_compatible(dn, devname))
 		ret  = vas_cfg_coproc_info(dn, chip_id, vasid, type, ct);
-		if (ret)
-			of_node_put(dn);
-	}
 
 	return ret;
 }
-- 
2.53.0



