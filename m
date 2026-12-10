Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912173;
	b=JQqdO0e5yfeqjh0GOPQzC+TUQNhESFoYLpeXXcJCtRlqpOTRVwIJyNH/hpny37xkiwPi
	 frNSvesoRqMD7Yjg4CmC+/JgNV3dpfJFnvml+UUI9yemzui/ZaCwZ9Qu5bmt8MvYfYehX
	 zWphfiL9paK59nJzrR/Ae2nw1hK5Eo4hFmW/RbyFpvHYwGZcBt5gym6rFL5i3mxPX9hd0
	 b7jkxRkkKZJE/2neu745b2JZS1tN0Gjv5h4bqn/6aquwLVSmgZz4iVoP5Iu9f+NzEVJT/
	 C/UfJTfsqIuOilKFKSYnY5tcd84fOzZxj1IhgXcTIn9UqcR044eVMWoCQZaguDXShxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GkJx748bwQdrnxj5+X8mfId15JgdlieXBoQ1D1eweNc=;
	b=nKBB/gs5/Y5SXOmeOXe6/YX6IaidNk74N1RR2BZaKDNN+3xxt+aiojFCLjkwsXuOU8Yh
	 Aj9UG7oHmff22WLvJct7iz3rG60yKR2TMYwvtKyhSfzXXAZsSABXvCR07Lo42VNjoGjhk
	 V8ckHfU9IZIPlwxeAWyWnArNJiZT4QMV/DObUVohsYwuTmEMm0Fr03B3/VoLoSAO/uH11
	 OcZ/H3fleVe1SxFhg5BtZdzaQvLf61c0MRImTa6/+d20IN4e0Ia//loHcAag0ZzExcyxk
	 mL4ZTtHDe8CI17WjQgYMbZ7ljVZKAA76RXC5DhHPbzCxRn1gfJ2X3UBFtxREa2rEi+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UFCipFwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7E3606A32D;
	Thu, 10 Dec 2026 14:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UFCipFwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E9241F0092B;
	Thu, 10 Dec 2026 14:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912172;
	bh=GkJx748bwQdrnxj5+X8mfId15JgdlieXBoQ1D1eweNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UFCipFwNk/pUNMjWP3bnsR5B8TAg7H432L2+MEBIt5jyLYe6C7n40V4q4Jv9l9WF/
	 /SbWz+5kUaQaSo7vovPqB7KD/jieOeLM8BfDU06Y2iMi+XGdHFd/x8OwO1yjoRIXVe
	 E7+SmU6YRUyLJiOelFW2xjkUTRskY4QGlRxzZGOI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 219/588] ice: dont unintentionally switch to symmetric RSS hash
Date: Thu, 10 Dec 2026 14:34:51 +0100
Message-ID: <20261210134037.737042680@linuxfoundation.org>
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
index 53284959eda01..7a1ea19c15e4e 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -3653,10 +3653,10 @@ ice_set_rxfh(struct net_device *netdev, struct ethtool_rxfh_param *rxfh,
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
@@ -3675,9 +3675,12 @@ ice_set_rxfh(struct net_device *netdev, struct ethtool_rxfh_param *rxfh,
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



