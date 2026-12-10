Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910818;
	b=nw01k7LrUiWSQubtFmUrhtMgmJdB8hxbHrI8ZDzPn7iCsJ5fIgDOOh3irwyHwA/YFjFc
	 d+Xmue1mX50jcjsuw+e+yML5JOGEz7XXTe6ZFblyJBhjlZK3K0k2cOUTuV2wG1dySKcpt
	 qgdXs2OFZQWJSGeNSlsqZFBs4Xy+ntMajPkPzSJmku45EcDW3sGQN2tdI00073KU73bnO
	 wHAbqpdNSY7erXa7gktrEZuTn7ojR7XX0Mlr+FZP+DY4cwNxlxHlhyc1woQT+Ted7qffU
	 7cBh4tcR+s/OIcv9vKSQ+RQ8XhJ0zoKQgiAalbfbnj7bPwVwRE7jyloB1rp99XwH7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910818;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AK9SkZi6d/Ig/668+ZJAof0DBSefVg3JpYJbpb4wGHs=;
	b=cl9XbNBoBayKQuXbCdRK8L/Ke1womWNJkmPmQEJYsTvk17PZ9PAQpA058F1B7bsp8Eda
	 NC9jIaP4EGlp6K06TNnQA0PywxfgmWWEo34Xv8B7B4gs6u7cUdOSm4x1nD/xHxYHLBpyT
	 wslU1OvJELKB54mJWK2JYvfMhGK9W7hVQR8q+of/rmEl72IQXoA4bBpLFfBWb8MPlclmX
	 60TOG8QmNFtNILqbVdWgH51OnbiKxYCsd75y90cCgLwM1AHzQW1R6H11JLYvPdUFeUdgW
	 dIY7+nxelPw4c5NhZArVQf3WOosJsNYwn9okB1lLDZucCeEzzpSb5tK695diP0+pENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mgLTe5FZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9200606A31A;
	Thu, 10 Dec 2026 13:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mgLTe5FZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0448B1F0092B;
	Thu, 10 Dec 2026 13:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910817;
	bh=AK9SkZi6d/Ig/668+ZJAof0DBSefVg3JpYJbpb4wGHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mgLTe5FZZF3x2hE9/+Qdh5zOL4VQKfKUZimcU/WxuF9FPDkAxUpoB25pkAnWxbHbf
	 t7ke3yiIkZi8IZ0OZ7gWQbNdgxlUZ2Wo7HNhijQSRnExa3/YQUGIxhyP/WcNbTNBML
	 /nqwIwPBzVCYBN8IpFWTBrU6Z6cE9cXD9RcrCxeU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 240/509] ice: dont unintentionally switch to symmetric RSS hash
Date: Thu, 10 Dec 2026 14:36:27 +0100
Message-ID: <20261210134029.734135136@linuxfoundation.org>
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
index bf9a821c543b7..b74e08edbb896 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -3684,10 +3684,10 @@ ice_set_rxfh(struct net_device *netdev, struct ethtool_rxfh_param *rxfh,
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
@@ -3706,9 +3706,12 @@ ice_set_rxfh(struct net_device *netdev, struct ethtool_rxfh_param *rxfh,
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



