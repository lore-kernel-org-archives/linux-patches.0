Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910831;
	b=F3vhBeatuyP/lCBxcvn13zhDeftXGp2M3iRgLGT0EoKLtqqr7Ch6zk8ibs3JxbxLStE/
	 a0GgiIbqM/Qf9YZhajsGKnNXtykRYuuazBiGPdg7rsHvmFGo3CQCwc1S2J7/+hQ7J2ml1
	 z/2fN4OiWXTj3f/0jgK/jKTfQWioFT8HsQr0PVvkgkH3QIAWdOHmmTfz7wLH8XN27HcGd
	 JKMbQ+n6lOITHZiq9YCTbWp2ukcYz/YulfeeEI6xQgp43VwBM777lajgIIF4/GrI/fCBM
	 vyUO8lopk4463CzaLUzkpvp3/NUDuaIWYUdNvCqkcq9FNHd06tjwVukYkbYahrP5qqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7quKS+A8OSymFsb4XBWYuJZDeTSwoZIrneWO/U7uWq8=;
	b=ua30GFjly4k+LUQrrq5KTp+KO2yN+fJso6ulFeaKQRoHDQaMzxoKGowWq28p2yB2IMYP
	 y4gKtQT7ZSCe3mQS76fvDxspyyPnNqLjfWPo4tPYSQZYg5zGNmzGP4PACYbqGpYCl2Lld
	 k/023+Yw2XcWUXZrbz2OOcvnGjn7HEOeL4Bw1f/BWO212imzWhXvoQQLyU+7MVPkwQIij
	 59UshIS1teKWHigmx2hJ/KRZ1QPcpkHLgBBCGKfHkkp65fV7+yYWyRQ9OlL+0T7lcMy/J
	 oN3g8dk/9QE/YyMtB2E1mnzfNNuCzLB1VH9Qvj/iigtFNjBHpvXRoJgm1yieAlKL0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=onDmeXMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F44A606A331;
	Thu, 10 Dec 2026 13:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=onDmeXMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034A91F00936;
	Thu, 10 Dec 2026 13:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910831;
	bh=7quKS+A8OSymFsb4XBWYuJZDeTSwoZIrneWO/U7uWq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=onDmeXMd48yG3i2Jqmg5413apI7xw8Lvp0VZOOkUdAWZ4fK6ELkNI8pFUIERzANQ4
	 24DV5kUrnHCceASfWKSgpgHnxZi+jWKB4oSCURJ5o3eBQmw7hX5wPQDiJG3ZTghDPT
	 gXsYTAED0HfShLn5EVfF9chSmLj+s0+YCr0km/BM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 253/509] xfrm: Wait for an RCU grace period before freeing device state
Date: Thu, 10 Dec 2026 14:36:40 +0100
Message-ID: <20261210134030.077331794@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit d4a171f1bcd67668f107ecf7ae169749c6155a29 ]

xfrm_dev_state_flush() can call xdo_dev_state_free() immediately after
xdo_dev_state_delete(), without waiting for pre-existing RCU readers
of the driver's SA state to complete.

The normal state GC path waits for an RCU grace period before
destroying the state, but the device flush path does not.

Remove the immediate xfrm_dev_state_free() following
xfrm_state_delete(). The delete path queues the state on
xfrm_state_dev_gc_list. The subsequent collection pass picks it up if
a reference is left. If the flush dropped the last one, the state GC
frees it after its own grace period and xfrm_flush_gc() waits for it.

Wait for one RCU grace period after collecting the states and before
freeing them. This establishes the required
xdo_dev_state_delete() -> synchronize_rcu() -> xdo_dev_state_free()
ordering while using a single grace period for the whole flush.

Fixes: 07b87f9eea0c ("xfrm: Fix unregister netdevice hang on hardware offload.")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_state.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index fea5cdd967ba2..35369983c5bde 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -1000,7 +1000,6 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
 				spin_unlock_bh(&net->xfrm.xfrm_state_lock);
 
 				err = xfrm_state_delete(x);
-				xfrm_dev_state_free(x);
 
 				xfrm_audit_state_delete(x, err ? 0 : 1,
 							task_valid);
@@ -1038,6 +1037,9 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
 	spin_unlock_bh(&xfrm_state_dev_gc_lock);
 	mutex_unlock(&xfrm_state_gc_mutex);
 
+	if (!hlist_empty(&flush_list))
+		synchronize_rcu();
+
 	hlist_for_each_entry_safe(x, tmp, &flush_list, gclist) {
 		hlist_del_init(&x->gclist);
 		xfrm_dev_state_free(x);
-- 
2.53.0



