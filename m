Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440683;
	b=jl9Vgi7HXkSQsj08f8JUFZfNrsDzGm061u1Pq6eYubtDo/OXsGaxK1oZUW5OmLcvv0Ab
	 6wRqrlQjUochhKUplJQqnkY0CQKvFq/yFGS6ngiz+TSCZDAdjNrTmSVvmr41TqpsLJ8TD
	 m+89kSGw9ZjjChnIKuCw/3cWjg1iuJQrbes9go50zVYKNILnBi03XIW31QiBDATHlrkjl
	 lgGkmmnppUOpgQjhpnMaxso6vN5atUrc8a7HsIdW1doS6km3TDsrPlg4r45X1kAYROBib
	 CDDDoOIL5ugUdvDEWjH1yWfsHI/0CRpUTEKsQ7QrPjGXZSi5YeztJRIMciMjpQP64NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RoVkaCz+9QzDE2EXi3F8DIgtvHPmpjH+TE87nCI00Qk=;
	b=xKzDbaJVsfR1e9MUN3RmN9cyJVoKl/1YyQtRTmzTVuwRjRPHo1qlWvUiB8imdhc2BcAG
	 mu3/Q4WpsNXl4SaRtuBMZUNA18bo2JofHBd/SDEGtFG2eJJq7NeJSqtj0gmAV/fmbXaFO
	 6EzyyXxEht30Rl0kwzdpPT3qgx3G8AI51LHo6BepevXk30d4nku4ipGvPDZZoGaJ8Vtte
	 5CV5kH2JQxXzPpe5+5jpjoYFDGjgRO0jw2Wb+Udpqk0zZgo2o0In77+19nLqfgXkBwm9b
	 +/hm0U8lq10jLgbJwBBCq/rGYtFByfMqvmJ+efzWdhwCmnu/mw/xMiKk3yX6vMwsSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VCCgeR8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1ABC606A320;
	Wed, 16 Dec 2026 17:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VCCgeR8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1875C1F01562;
	Wed, 16 Dec 2026 17:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440683;
	bh=RoVkaCz+9QzDE2EXi3F8DIgtvHPmpjH+TE87nCI00Qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCCgeR8J3bUDU0HBnyWwKy5TQ1VuPnlgeJ+qBhUOt0s0RKDC9I9hbYotGiNffyQHV
	 TID5DOF7720QBGqRTv0jMNj/WleTrJc6yd/WAtPEQdj1lmSxx2ElaZkO19/INIvtIP
	 RwVn7Xqzs9pF0IgTKMnugLkDI9mTWW+unmyFc2Ao=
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
Subject: [PATCH 6.12 157/747] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Wed, 16 Dec 2026 15:43:47 +0100
Message-ID: <20261216145309.917433754@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index da1cd103a4d90..fd881e4cbba3a 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2168,7 +2168,6 @@ void ice_deinit_lag(struct ice_pf *pf)
  */
 void ice_lag_rebuild(struct ice_pf *pf)
 {
-	struct ice_lag_netdev_list ndlist;
 	struct ice_lag *lag, *prim_lag;
 	u8 act_port, loc_port;
 
@@ -2181,8 +2180,11 @@ void ice_lag_rebuild(struct ice_pf *pf)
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
@@ -2211,7 +2213,6 @@ void ice_lag_rebuild(struct ice_pf *pf)
 
 	ice_clear_rdma_cap(pf);
 lag_rebuild_out:
-	ice_lag_destroy_netdev_list(lag, &ndlist);
 	mutex_unlock(&pf->lag_mutex);
 }
 
-- 
2.53.0



