Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433316;
	b=e+iUJJsLdFoo5U5lsvY3/y41Thr+VXWulg9ipUtLVkMDadkCG/4xe68H2urwaRyUVia6
	 JiGuZAz5NVEjRR/93/f5PafaccAQwe3tBAqJjPnXjfTLzVNVNPFOq6GwK+1Q2QMrEGYes
	 Smm2AGOgaWurBDXLPwR7X7js9h5Ia2zv7DFY5aKS9tas/nwmjj+sPzRr5BACsVs0njih6
	 lzfXWPH8dtoIhy1d1C70R+tWx9XvRc6ZGJm7n8494eVj3PgfaE7fnIZEiz72WYPg19/Wb
	 eoBWMNl4yW+XXEAoq8+Mukupp6fjSl82Zpt+22oB4DtHB49AsQ+5XEvzcvFVQQhPOZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oJ4vf69OZGAvEx4tPJ5zab3n9biG/taZQxtFH6cbtgs=;
	b=5D8eKMtioAFPa3huQ6mf0Knq2863Z4se6D+tWfj7wgX/D84cu/9ZkMLML7DPTEbbFjNM
	 3whIsGqv1Y4ZUhAz7URdkIR64AlV9wINIs3vXUUX5/pvel504EPOnp/s4kaL7UG5RvsjK
	 s6YS76EVFSMz2/8J1URQ8Vjf6rv6dD3K4LMOTW1vs8f6TLFwigeKthWWgt7cT0A4SEkeG
	 IlvFkCkbOexbB4vjhrvTw91ZNq09GBNENTUJCcCqF2m3VVai8BGnu9RGqY8FL64iJsQRl
	 W97+MGqmDtz35GfVqqOMlCA/glndqFFrxPG8KPwVYhztqPGYasDS9IDGY7Hzg7N9MlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQXXYZe0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC012606A320;
	Wed, 16 Dec 2026 15:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQXXYZe0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4992D1F00936;
	Wed, 16 Dec 2026 15:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433315;
	bh=oJ4vf69OZGAvEx4tPJ5zab3n9biG/taZQxtFH6cbtgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qQXXYZe0VtZbIaBGnYuRemZalcme+na3Tnbx5byb1dUHQe+9tQgWGQK/5HLXBxT7t
	 spNLAaqOeYaNYjN4i0pNGDg7DK6NtumEx9i9Fra8oRXXOC5BVjboZgl59NXCzrf6xe
	 pnLFA8zvbt7mXGZ+VRmfPrvatONO5sf7XjO1wz28=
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
Subject: [PATCH 7.3 0122/1124] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Wed, 16 Dec 2026 15:37:43 +0100
Message-ID: <20261216145345.665686824@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 08a17ded0ad55..8f7838007dcb4 100644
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



