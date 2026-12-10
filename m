Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910848;
	b=1+EFVaQth1WfcM0YQLesyP4k4cI3kYKH/Smsb9Q81dZlg6HZfCnBX7Wifj/0NJS8xJ11
	 8WTqIyakjPPtI/YFD7rd3aW7zIXBc7dRvD+4C5xkmAsMEK3qQfxpimeATvZWbBLLa2HkK
	 pqdrfr6FMBvXVxnqsj64CR+UL8shBptwrqFf4r6PRfmYxY63ohv4aXNKUY00DbX1+WAln
	 Ce6qK38xggp5sVelwbfOkB3l2+upEc7I3JICc/njVXit4wH5kGAMneM1CvWofo3PclArT
	 YLdLdgp27MJ0U9ztJlEiTwjVW2U9wZLeOUMljHTiTjW7Q55NcIcLD6yhdTnNpJOwUzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S1Bi+KxHUxSUAeMMJoeI32fFELMuzQMoR+NbXI97ido=;
	b=DJ63kNwraAiVcxSbUimiYCFyW0t3ZjG6R5S1x9KtByQI0X2I3QS+MRHyqqdPd3G5gikh
	 JJgtVwGcQE5DXepwVg4HutG8CWsepvoJO/nvlyNr2pNJpG7ZAwFdxq9R0PUAvXajwX0ob
	 TReyoKL0XEtjH9nsZRE7FMmmUSdOrKx2SKI8h+L732gEzd9s6OWez4lFhqV3Aq6Y6/Y0g
	 iyu9pdVQxU5yzwoNykOPTL0wDWmJvi1DEDr//v5HUX2x3a0Sl6cSRSksVEt/cooVCCkCB
	 g5xV6uek5/JdOwmpPYEKVPvpjDVpljV9alaAyqhC5IYcKBO0CYDc71dyGV52EV2TjSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0sZebjBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5914F606A687;
	Thu, 10 Dec 2026 13:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0sZebjBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01201F00936;
	Thu, 10 Dec 2026 13:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910848;
	bh=S1Bi+KxHUxSUAeMMJoeI32fFELMuzQMoR+NbXI97ido=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0sZebjBvCg5TxhWyuCEd9r8+Zl4daRUb3auFSBuswIj9cI+HhuZHtovUvv3Wi+/JE
	 wPljjb+K2B4qOD+ExXhr+BkWneztiVaa6Bt+4aJCr2FM5DFgUPi/HEEE7w9elCmXRX
	 DQ79yXBICF8BOgZOPWwTG4zsP9fVxSWGjLD37JZE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 241/509] iavf: dont unintentionally switch to symmetric RSS hash
Date: Thu, 10 Dec 2026 14:36:28 +0100
Message-ID: <20261210134029.759125608@linuxfoundation.org>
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
index e7cf12eaa2689..d81b2d6a68ac7 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
@@ -1824,7 +1824,8 @@ static int iavf_set_rxfh(struct net_device *netdev,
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



