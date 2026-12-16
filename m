Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436989;
	b=gwZFAKc0W5B6ko5/DhCiiPdIKb0z9lkyHAli+SnrvUFlmLxdiBLzAO/ll8jw214iyb2E
	 8eGsk4+DXVtTpGk/lIo8wl/Drydm3LSpOcO2MzSq1lxlmuDnPCYEUjKQpOuV6M/TRDrJ2
	 UPeDpdvvOuhNx0EOYUoTw3euIQhkjrDVDCiym3bngCposoBFarqw131X2gL/0gOwOQ+aI
	 1wSJYdObzHy8ywy3e0O5ZbeLz18rf7EDB3ZI3fTQ9rVqfN9LBsRKPJJ2WwIJbpvShudYp
	 RjIkvevGUn2a5qhB/qMf5mpFyVr6xBNMqFSLPflEzbvrpnZh4k3AcTe9o0MX9FwVMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DLtKCKhFq3CRvliNlb83lYmWiKCX8fLnqCFz1t9wofM=;
	b=Ntf0krS1xXK4/JaOWc6bbR0x4i+CVl+LcUbSJlsbEpfK1tW3lF6wQpdwq8LMUIVojWzU
	 uVdTfAnT/0koEpjnP2BAJCigSjt3sDxogPVIL6TWqqQ3Gud7Y9vSngzisVCGLnIq2K3Hq
	 OckSIpla7IA++Xy5T847xcJhFKhti+g5hz3QtO+ADx+tqMjD5ZPZgGuZzhIzM5jXWGcm4
	 MYWP+uuw5hNkICphhYWj5/NfkiVq7jh68xmM3oUE5ez7ucWa/dNxWuMXrcSDLQetWKRKQ
	 fAWvBNieAEpiFyEuhHJpStSZMpUkprsyzlgcGcksxh0PgypG2H8fYOJkyje3g8uKFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lwsUXSS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483AF606A32D;
	Wed, 16 Dec 2026 16:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lwsUXSS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C151F01562;
	Wed, 16 Dec 2026 16:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436989;
	bh=DLtKCKhFq3CRvliNlb83lYmWiKCX8fLnqCFz1t9wofM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lwsUXSS+q6BPtWRFfPI4NPIvaNRCuema3RXDAHj5QAMgMjqaVvd5Sm2PI3Q/Ttqc9
	 0LaAAOlO99uMYPQldBFIXy55pV6RlMV08zFZ+ZZf5K7fCE3scgixcVwh2yWO0l+8li
	 a6+3xpSXOk/zH9cHO9j3rSTPLw0IdybCypa3jn2c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li RongQing <lirongqing@baidu.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 129/986] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Wed, 16 Dec 2026 15:39:48 +0100
Message-ID: <20261216145332.689750993@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit 4cb319e4c63cc393532eb33d4560b700e2fb7f14 ]

ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
When rebuilding on a primary interface, ndlist.node is never initialized
and the cleanup path walks uninitialized stack memory, passing bogus
pointers to kfree().

Keep ndlist local to the block that actually needs it and build, use and
destroy it there. This removes the need to initialize a list head that
the primary path never touches.

Found by code review and compile-tested only

Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Link: https://patch.msgid.link/20261203081338.2175-1-lirongqing@baidu.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_lag.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index b2ea0532f07b2..1d6069d87b909 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2699,7 +2699,6 @@ void ice_deinit_lag(struct ice_pf *pf)
  */
 void ice_lag_rebuild(struct ice_pf *pf)
 {
-	struct ice_lag_netdev_list ndlist;
 	struct ice_lag *lag, *prim_lag;
 	u8 act_port, loc_port;
 
@@ -2712,8 +2711,11 @@ void ice_lag_rebuild(struct ice_pf *pf)
 	if (lag->primary) {
 		prim_lag = lag;
 	} else {
+		struct ice_lag_netdev_list ndlist;
+
 		ice_lag_build_netdev_list(lag, &ndlist);
 		prim_lag = ice_lag_find_primary(lag);
+		ice_lag_destroy_netdev_list(lag, &ndlist);
 	}
 
 	if (!prim_lag) {
@@ -2746,7 +2748,6 @@ void ice_lag_rebuild(struct ice_pf *pf)
 
 	ice_clear_rdma_cap(pf);
 lag_rebuild_out:
-	ice_lag_destroy_netdev_list(lag, &ndlist);
 	mutex_unlock(&pf->lag_mutex);
 }
 
-- 
2.53.0



