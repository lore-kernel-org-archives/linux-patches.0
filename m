Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914438;
	b=3Xl4dg5JeEnlPvS0d/kiQi0l8CWW91c5K/kNZPoGEABlN+vFVKhFZHiTSWDcpAFKmnLo
	 e8WySDUOlyAGpqVdGZ0vriamMFJe3fUTBVZBlaypQxfhV8d/5+35Okmnb8NXNhymbFiCq
	 HdtQrglQwj+xLjRdQiwkJg9jFF12ClzNMaMOHPG1i3Vzm5jBd05F+khNNJbpoNfRQ3R+G
	 L+9PnvsgkwOb5dY1bH5S+lYs0cxdQv+FWe+v0FCMJIvjqE0lIH3dg8o3S8rYVtr03TtEE
	 JdN+O4apSORFY8zn7Nhm//2f9nt5B1+yeeXXEQ4pvIRWyJds2jUOhRHt0IrjE/aYUVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ApRXbinktIgzMK46A9JOwtK1yYeTvCWZC1TBphxqYe4=;
	b=t4NraFaKg4eq8+gNVdu66TW6S+QR6ecYi0KIcG9YeEwrOU2jjNtIibGNB6fKetGGR6ib
	 OMhwZWLOeUTrwGpxjhaAO1VaLKaciVGYk/9sLJ/znTqc2xaJfxZLQMZSyyugwdTlh/2Gm
	 7ZDylECM6q8jTBJsOsr/Sgo46MIvoR6CIWCmUDOGs2y+jzcNLhdevA6TLKsLKzIIUqan1
	 wQxYnpHr6Rjaq5PuH8kL0DaMfw05Oe075dHM3vBygzAvkaZbEXyXPPXEekpeM2uNlCyoo
	 i5dVBRUixIJaTFFcBaY45+PrqrioY5wmes/RyrEmKhcfXjXUUSMYx30wvISx/hteYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MXesTaq6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8CA606A31D;
	Thu, 10 Dec 2026 14:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MXesTaq6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF51E1F00936;
	Thu, 10 Dec 2026 14:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914438;
	bh=ApRXbinktIgzMK46A9JOwtK1yYeTvCWZC1TBphxqYe4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MXesTaq67HaweeCFR8RXKdJCcgtw00kFJhs4htkHX9wjlQ5YO/+Rk1aVkZKKV5joA
	 nL3vz6e4JLV849UOFwagnzsSEJTO9/27EOyoYd/8hOKL1lnm3h6mk9qoSEZz1iJRPo
	 eVv/9fJH/Fn9DxuCQ99fXCTmz0EOUB+AG6JgXn3Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 229/592] ice: dont unintentionally switch to symmetric RSS hash
Date: Thu, 10 Dec 2026 14:35:00 +0100
Message-ID: <20261210134038.279433828@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit c559bc39238aa13b0722faf22518da862918cc2d ]

RXH_XFRM_NO_CHANGE is 0xff, ice looks at this field to check if
RXH_XFRM_SYM_XOR bit is set, without first checking for the
special NO_CHANGE value.

This causes any ethtool -X invocation without explicitly
specifying input_xfrm to enable symmetric-hashing.
NIPA HW tests catch this, and we have been carrying
this fix in NIPA test branches for months.

Fixes: 0dd415d15505 ("net: ethtool: add a NO_CHANGE uAPI for new RXFH's input_xfrm")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261123205600.1794292-2-kuba@kernel.org
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_ethtool.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index 1c53b1db4a8e0..081d7d1de47df 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -3700,10 +3700,10 @@ ice_set_rxfh(struct net_device *netdev, struct ethtool_rxfh_param *rxfh,
 	     struct netlink_ext_ack *extack)
 {
 	struct ice_netdev_priv *np = netdev_priv(netdev);
-	u8 hfunc = ICE_AQ_VSI_Q_OPT_RSS_HASH_TPLZ;
 	struct ice_vsi *vsi = np->vsi;
 	struct ice_pf *pf = vsi->back;
 	struct device *dev;
+	u8 hfunc;
 	int err;
 
 	dev = ice_pf_to_dev(pf);
@@ -3725,9 +3725,12 @@ ice_set_rxfh(struct net_device *netdev, struct ethtool_rxfh_param *rxfh,
 		return -EOPNOTSUPP;
 	}
 
-	/* Update the VSI's hash function */
-	if (rxfh->input_xfrm & RXH_XFRM_SYM_XOR)
+	if (rxfh->input_xfrm == RXH_XFRM_NO_CHANGE)
+		hfunc = vsi->rss_hfunc;
+	else if (rxfh->input_xfrm & RXH_XFRM_SYM_XOR)
 		hfunc = ICE_AQ_VSI_Q_OPT_RSS_HASH_SYM_TPLZ;
+	else /* input_xfrm == 0; core rejects any other value */
+		hfunc = ICE_AQ_VSI_Q_OPT_RSS_HASH_TPLZ;
 
 	err = ice_set_rss_hfunc(vsi, hfunc);
 	if (err)
-- 
2.53.0



