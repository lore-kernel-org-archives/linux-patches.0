Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916583;
	b=HPjbqk6Ayqh4eiCbXLMz80r4WZ3DQ8vnF8nraot2PLLEoaltaSRucpYgCdG0asx5VOhc
	 eAXicgHcmIoeINZGeH19PYaQFPp2O2wwqbeSy246ZBnUd7bDpIPkfQWoFUmejEbF7Wndu
	 5Zbi8H9UdNrWThmtE59Au0dykOTaKRBUk3rBvpwaCisQRg1tprkfRlN9o6fI/EvwTBkn5
	 /A4V7TbEhGAGblabo/OOzk1Ax98MtPqChwnrg05scvJyOFrrjgd30fE5v8f/KolO+ap6K
	 xU4u04CVcmjCRYHUA9JiJiyx4rKX1XMKO7E/bfjwkM9hxMEOEuzV0mps6kXQzs+9D+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m6sKTO/yKicCe4AzCiWuLdlC/LVKbmROjhIwuB90A0=;
	b=Bg3O4cGm7jf73SxzRji6yPHChTIFmOr02wHDRaul+PHqvJs4ko3j8zrRHIfcGyM9yvP3
	 IASNvruuzOSbTghMkgLYb6HvcEzKXfZJiLWEAkO9gYuNrNYPnqlQzSY223gFP7Xp6qH55
	 1YCyI+AjsCDcoWl+O9XrD6kkdkSW0KY7CcIApeenAXhUut7Nagc8j2ECqA2nqm3WbeNSl
	 aaaFJTMs/FYJ4Z9PIV4IEpDBwF/UbRKZkprZcX7JcK4/mLLeTXHgkrkGlWlANzySLyML/
	 MlzQDtUxK/WQPZKxR/nJvz/sGCSYeSNiLLyqH521LXQbuPjZfIQIi3L6NI6CN7fGUXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Yer5cm/I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2AE606A31A;
	Thu, 10 Dec 2026 15:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yer5cm/I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710041F00936;
	Thu, 10 Dec 2026 15:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916583;
	bh=/m6sKTO/yKicCe4AzCiWuLdlC/LVKbmROjhIwuB90A0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yer5cm/It0Srm5ellesXkbUVtLqWltLRaMu6JG+rv6MoUyS03MMOMzguzOfAMT4xm
	 MlDZIUycSwHgll4tp+bHLvCWLm7gZg7rE8VNmFqTq6f3edzcLIN7XNr3v48j7YpWgx
	 LxHz+BurBlRcdegCE+H3Gd1UvFHXlSzbUfqbxPA8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 426/502] ice: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:34 +0100
Message-ID: <20261210134034.458567514@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

[ Upstream commit 8b76102c5e00d1f090e0c31d17b060c76d8fa859 ]

Now that the kernel doesn't insert HBH for BIG TCP IPv6 packets, remove
unnecessary steps from the ice TX path, that used to check and remove
HBH.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-8-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_txrx.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index 0139c393980aa..ff38da67fdcd3 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -2353,9 +2353,6 @@ ice_xmit_frame_ring(struct sk_buff *skb, struct ice_tx_ring *tx_ring)
 	/* record the location of the first descriptor for this packet */
 	first = &tx_ring->tx_buf[tx_ring->next_to_use];
 
-	if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-		goto out_drop;
-
 	count = ice_xmit_desc_count(skb);
 	if (ice_chk_linearize(skb, count)) {
 		if (__skb_linearize(skb))
-- 
2.53.0



