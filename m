Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914755;
	b=C/Brgb4nYYh/bzgL/PL9CfP7EgNKwoXHTVgflOITh3LMsX4ufh1h/nX5Kbywaq8cDqHv
	 10SuRvwv7e12PD4WOclLnnkCBfiSAOMYudD90BDcRNZq+zhuYNFmnqVBwvapTB/oC/1bw
	 AJzTb9hQtFkZkUBWy96mRz4JFyPfFP5jiTWq2f7Dx+sFvTHySDrFQnHqtU1fdeFQPYhi1
	 4R1hdEkDmio/KeHy99hE39ECBpy98gFBfRSVnIvRwq91OFaoErbF7VSmS4usImL3I7srb
	 MGTS9/smIGhTX249/emYL7qR3tU29R1LhDNZpn+ECasb6Sd0SigfiiRTRfdJPxCRUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cAVo07qveoc5GNMj2bYJhVYpKP72SQsn2tr78LLNLsc=;
	b=J8jmTzxIDbPNISUG62Fc1FfbG9MEl9KVm3BhcojgiEhDEgXYOblcUCHj/SehGWh21fLa
	 P3Vs+jznUvr6qXZ+XNlfmLuy+U1KDDJWe/HCb2p7kei0Iwp6496J5gTSBsrlVdusVs8Ix
	 xME7e2VrEd7NG1KfyqcuU1X1CEJWMShcqWlCeLR0ArRaXVfJD621l0TKHPnzZAt+2hha4
	 He771Fpfp0i1rWqiR39xpOXfKyoQeE4KwZf993K8fEbQ3q9BVguT3o7c//TuJBB7lWJuF
	 Dx2Ds03xFtEbiGxLrgtKDfP+Qvebk1bFmhF4TKYuC2sfnGKzT17W+Ip50paoaQibzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PKIUxHei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90102606A697;
	Thu, 10 Dec 2026 14:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PKIUxHei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5BFB1F00A04;
	Thu, 10 Dec 2026 14:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914755;
	bh=cAVo07qveoc5GNMj2bYJhVYpKP72SQsn2tr78LLNLsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PKIUxHeicmMCxokpDA5/DDMGwvWD8IY5r7DJVyyZ3h6h4Ru9CPRTRmw5SOjXZJRXN
	 xwiLiNdmSiANPt2gyDyam1KHBdVfFa2Sd1ej0XIHfTovrzrTjaMZBu9vq08AgO/P+r
	 RQPasuxWHk15FwcMHWu+8UwLMqWzfATPtGkcb0RE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 380/592] ice: xsk: free stashed Rx frame when cleaning the ring
Date: Thu, 10 Dec 2026 14:37:31 +0100
Message-ID: <20261210134041.964922596@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

[ Upstream commit d5e7a86b7cd6c38a628635baace7eb2fdce14a43 ]

ice_clean_rx_irq_zc() stashes a partially received multi-buffer frame
in rx_ring->xsk, with its frags on pool->xskb_list. next_to_clean is
already past its buffers, so ice_xsk_clean_rx_ring(), which walks
next_to_clean..next_to_use, misses the frame, and ice_vsi_cfg_rxq()
later clears the pointer via ring->xdp.data.

The buffers are lost to user space and, as the pool outlives the ring
across ifdown/ifup or a reset, the stale frags are taken as frags of
the next frame. Before commit 93f53db9f9dc ("ice: switch to Page
Pool"), the frame was tracked by rx_ring->first_desc and leaked the
same way.

Free the stashed frame when cleaning the ring.

Fixes: 1bbc04de607b ("ice: xsk: add RX multi-buffer support")
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261102124950.958345-9-maciej.fijalkowski@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_xsk.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 35e1283954ea6..9f93b4c085939 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -1187,6 +1187,9 @@ void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring)
 	u16 ntc = rx_ring->next_to_clean;
 	u16 ntu = rx_ring->next_to_use;
 
+	if (ntc != rx_ring->first_desc)
+		xsk_buff_free(*ice_xdp_buf(rx_ring, rx_ring->first_desc));
+
 	while (ntc != ntu) {
 		struct xdp_buff *xdp = *ice_xdp_buf(rx_ring, ntc);
 
-- 
2.53.0



