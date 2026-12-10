Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912309;
	b=fYb1yEV++qMhVucms3OpGR9Bwbxw+eDtHQwXLmlSyytk3zW9+21nc+rglwT/K1qZg3KV
	 ffblN+izc6+3jGMkEvgsDj2arEtQd63hwSRcvAuxpnTgCkbTq6xrfWZ/bSmAFonZa5RXv
	 XdQuORP1OTRBeMLIIypF2jCpIqHBP8dvqu5icbxG2cuVCdE6LgNu0ezqwNOceyLw0qsqE
	 I6E7ifY6tU2tjypflEhGxXvSHIwID9bxTE5UVr6dIVXHRo9kUeYD8x3YV8R1rvcODCMSK
	 +Fkgrdej5D9BWVzkHWoRIETk+fKddU4uvx1qM6YqYRZz8gjNf55p7nJga9KZMr5xGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V0Z8iUq0y293qv/pBsXLRLlYx1lyF50hwbMpeCYzmbg=;
	b=zNhSJfh7URZGhgIEUsd5gNH9rrI1mYXH7wXe3BmOIYzUV5P/Epp3EI2+SCPyqLYrbb+T
	 PjgNyO/ZkyWcHwZVpZNcspQlS2konlsDg6x7Vl054ip1Yv7EMFk5n8doLglol29Rb3LWn
	 LcSBcsdYFy6V6pM9zr/Ci0gbVaCrCULKYcc+/VhLhR+F4wYENLiy0kfLCIYMNSVcTs/xP
	 J+z3lsCmESi/NLwwfVOW2huLfyzh4cPQ7qX089NcJEv0Be+nTznQcfgKtHDYITn2cMZe/
	 1jve7KMUi3oU1Gthf6jl4xqOOkBI9VCh8D5E/EMnMUMywqT8uNSYL2vj1hdXlxThaPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMb+4kg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF156606A31D;
	Thu, 10 Dec 2026 14:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMb+4kg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A54A1F0092B;
	Thu, 10 Dec 2026 14:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912309;
	bh=V0Z8iUq0y293qv/pBsXLRLlYx1lyF50hwbMpeCYzmbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hMb+4kg0sAgyo/UlcjO93EabDw6BX6DdF/1RmcO9tixZKHWQ2gvj3RAQErt07ewCV
	 m20jFjoAIkAe0lEfXgDRzX/TpbG/A/6i7PHlC+eNCg/qJrfbtlJcPWDypFWkS/BMzz
	 BJRrMomE7f+geZSWu+Gq2BZVpuQhetUoYttqK3LI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 230/588] xfrm: Wait for an RCU grace period before freeing device state
Date: Thu, 10 Dec 2026 14:35:02 +0100
Message-ID: <20261210134037.996588908@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 74474df2835aa..0e80906227dda 100644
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



