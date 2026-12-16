Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442782;
	b=ltBC/UUKtFcUemcfAyRGbZcmgbKLsHvNdszlV17zEN47LpOPIOihMi1VPhu6dCELjuNx
	 tBIt6OKWbUWaVi8zdVcb3807AXfB7SkVLpe7XI4Sb19KfmLVdQCIEqQCqjmfq3rsC8cIF
	 j1EgPWIekvy6tYQQ+0C/BcPErb4BM/PcFyCvZ5kTCvncRbZNpR80UqdMb6VodbSUdKSID
	 kKbnMfEifzwytv1mO+bDFB9G2LCk7tJh6+yimpkfTEeqxrgF5zV1YJ0SBLDbvroIOIC+u
	 MM1JsnfbwKIcb6qs6zg2BXSoxbdo+SZpT6wf3bhCMY1p+8DHaO+ynPL7t/2hqJ3J/Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mz3/PsegaDYbmhS3NnwqwZxc0zI/pilcUndQ1CJMlP4=;
	b=2U2iKRslSaZw6VNESZ+MvAUHFfrLgbZRoEhug/MvAKM4eJXBXEt199cga++0jteRDc0q
	 jH9My9YxoT5sra4y8AEyKtDTx7KA3vNsdmfi9Ug3YK+/B6FGvy/saV3avqdbg8N/Pt40i
	 1BKMKjq8eNVunJQmIt2xPhRccxjmQk3vct3H2ERmMPgS/DKYP+cn3thZMMMzM7F4HI4wl
	 mvi5DVspMYowJCDQpWIowiU9FABMwAxWu8bysuWSxjjclkbyl7z+WMl70oSplh/p2tRrS
	 6xScwf3PU7f3onU7OJTIK2sE8uek0sGjGtsOxdHfGz0oHhQTIVkRIR1bhoNZQ6rO0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wi/8hNmL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CD6606A31D;
	Wed, 16 Dec 2026 17:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wi/8hNmL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8381F01562;
	Wed, 16 Dec 2026 17:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442782;
	bh=mz3/PsegaDYbmhS3NnwqwZxc0zI/pilcUndQ1CJMlP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wi/8hNmLL7xwfihgeDbdIc6uaa2RRvwoBGALnqBV0/EBxLpPjd27sq0vjyZST+8tn
	 IhWOsEdvivmwlzdURXMRIcTRPYtW2Fou7Uihh4ZSh5/tmdrcdeRARjPO9JkHccAvn5
	 gKQT3eGse3I6MTC9MBqFFupWnIQxFoyJaxn6BAmk=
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
Subject: [PATCH 6.6 121/631] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Wed, 16 Dec 2026 15:44:57 +0100
Message-ID: <20261216145257.287151805@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index dcd4148dff4b0..e19a801b4910e 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2071,7 +2071,6 @@ void ice_deinit_lag(struct ice_pf *pf)
  */
 void ice_lag_rebuild(struct ice_pf *pf)
 {
-	struct ice_lag_netdev_list ndlist;
 	struct ice_lag *lag, *prim_lag;
 	u8 act_port, loc_port;
 
@@ -2084,8 +2083,11 @@ void ice_lag_rebuild(struct ice_pf *pf)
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
@@ -2114,7 +2116,6 @@ void ice_lag_rebuild(struct ice_pf *pf)
 
 	ice_clear_rdma_cap(pf);
 lag_rebuild_out:
-	ice_lag_destroy_netdev_list(lag, &ndlist);
 	mutex_unlock(&pf->lag_mutex);
 }
 
-- 
2.53.0



