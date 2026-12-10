Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912176;
	b=bJ0FD1pMePOvtwDA+uZXRAIoR07fAyc9IATLahtBd5hTBQrYPPGoywKFAkOPvyPSsCIU
	 GHrs9R92Q6sbsQDQ86zzcVVKTS40QuhQiFno+O76EdnUnnUBaVYIeolcptDX3bhxHqtF8
	 qLePvSGArF8E2mqmRBcqJPM+qx8eis2cHahVqIWlypbS36rE262CUBYWy1Py6OFyZ0tFo
	 kmE2jYrh4rJ2G//C+k4PHpGn6unvvLoE7FrVtge0KNgZ/vX1Kmbpp9T8vO7aDqma9E5ep
	 vln1hAdhbgjC9MJQu4LqAZgvdKKQHFSf31v3Q71HTd/CT6Fz6HCU5w48FJ9wTBy/Z6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKkGZ/+DBso3MfWayqzbLj3A50zxU89zHnVz/PtJuiA=;
	b=uAvPUjiic/btPeOVZonYFkTEu9I3NOkClw93KPosX4fb44iWhOnpl8lUTUl5eZwTitA2
	 ivt1etf6u6SOEUXyrEI+rsEHIniBFu8NO5tK02YhztNM/uN48oNjQjCgn320EaSUCxbN2
	 YEBe5mIhfyvFHAfXdK0tqfPbCNLA0SjZboV97flT3P/hSn318PD+1H7rDnmzuwtraorhZ
	 7ijnH8BXWYB28Y5YA0aFPpkA79MaVqHWl4ZI0Au9MnQTamTgiVpUv4toKT33xUAnBelba
	 tvyn6EY4abJNdZ/VDNIYUa3vlrc4wkk8LIpobe5vGDxDIBTXuwAE9rHn9LTQuWftOYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2OI9hDBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1851606A31A;
	Thu, 10 Dec 2026 14:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2OI9hDBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1555A1F00A15;
	Thu, 10 Dec 2026 14:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912175;
	bh=XKkGZ/+DBso3MfWayqzbLj3A50zxU89zHnVz/PtJuiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2OI9hDBVXFXMgItGKHo0W/SXaxKv2JZnxCbAaSyrrVs2687FqWtOmqtUzGSWPlvYn
	 HiGMelIsLV3TsWmZERDq2Gd67QPwQBr/RCEz3beDfN5mVSBSrYY4ZoOLujrOBIM8W/
	 nLH8/XeN4lzvDJwZxVOF5zGmdbzk6ff1lTupB6Gc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 220/588] iavf: dont unintentionally switch to symmetric RSS hash
Date: Thu, 10 Dec 2026 14:34:52 +0100
Message-ID: <20261210134037.760893140@linuxfoundation.org>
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

[ Upstream commit 16ba42d2265d2f26ad0402009cd1a63969278fee ]

RXH_XFRM_NO_CHANGE is 0xff, iavf looks at this field to check if
RXH_XFRM_SYM_XOR bit is set, without first checking for the
special NO_CHANGE value.

This causes any ethtool -X invocation without explicitly
specifying input_xfrm to try to enable symmetric-hashing.
On VFs without input_xfrm support, NO_CHANGE would have
returned -EOPNOTSUPP.

NIPA HW tests would catch this but there's no runner testing iavf.
iavf was pointed out by an LLM, fix was compile-tested only.

Fixes: 0dd415d15505 ("net: ethtool: add a NO_CHANGE uAPI for new RXFH's input_xfrm")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261123205600.1794292-3-kuba@kernel.org
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
index 9ed1fb9432fc7..9c6b79f78dfe8 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
@@ -1723,7 +1723,8 @@ static int iavf_set_rxfh(struct net_device *netdev,
 	    rxfh->hfunc != ETH_RSS_HASH_TOP)
 		return -EOPNOTSUPP;
 
-	if ((rxfh->input_xfrm & RXH_XFRM_SYM_XOR) &&
+	if (rxfh->input_xfrm != RXH_XFRM_NO_CHANGE &&
+	    (rxfh->input_xfrm & RXH_XFRM_SYM_XOR) &&
 	    adapter->hfunc != VIRTCHNL_RSS_ALG_TOEPLITZ_SYMMETRIC) {
 		if (!ADV_RSS_SUPPORT(adapter))
 			return -EOPNOTSUPP;
-- 
2.53.0



