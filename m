Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916225;
	b=Zy2cHhaJYJK81275xwjTMJM4O617fx4DHg1etCc6R9fgZP+2DLU1gAeybk+3LPYvqnWU
	 ApYgAgLFKeB3dEnIY0VUdSVWQguKDprnJDsMUsRX2cJ0xX5wfnE1XQt49jA/nporoy08F
	 pvmZB2PvAMJeVG9WiuB8c6BJr8y4vgdQaFOCwJo8YWpoxzGfIcItZNOfg3HW8xYKobfpY
	 Lsbstk4X0j1lYzQFRve82NkhEm1Loqv/dy74TGZeC6D8L/gU717icyrsXyYEbbh/nG21T
	 vE5nRGucoV+GAdroeL5WTgOYu45cbO1o0zqQlPWILW0QCsZXJNNxDPGcUgKzc2Lm9oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Oa3IAsf+dyUqhFSWk+Ch7hkSSn6dyUgvDzB14brFt4A=;
	b=OhknFsXsAtgJgR3ZgfNzFjntQKviPqWdwIcTx3f3C2CWMEQT0aJ6eGdebB9Fqu+YiT3i
	 ThiwnR9P6jt/fMKOEbNnS3oFb64KAk/TmHR9kpL35mgrvh2HSNJ4Y0PBlh62iEUS6mhTR
	 9A4eFEfabxEZ/zwfPcfMrjUbm0J+8kglWc4Ce60ORk37ySuFanmGujjY7c1wHx1Rxh85x
	 H3PJLTxe2NS/RA4IVZzwcw+Qa7Ek1vUAuUIW7JcnR71SwcEeV8KqId3MXFdvaKWa33Tn8
	 o3LM598b8NOcoZhptpmige5EuvLKmGIO/9CaLzVnDP6VhHXPEiPT8/Pwfhj8mhlmN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="aZl4qXb/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1258D606A31D;
	Thu, 10 Dec 2026 15:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aZl4qXb/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66DFC1F00936;
	Thu, 10 Dec 2026 15:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916224;
	bh=Oa3IAsf+dyUqhFSWk+Ch7hkSSn6dyUgvDzB14brFt4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aZl4qXb/BaiTdBx0Cv1zkF9ARGAwSNanV9cHrkpDPYHkJs/sukoqPxl9U8XsozKBA
	 0W0OwQnRGT3UEiVunSoA4EBPViFc0PebV13TmYhvYnbGT3ClRNZUqb3B1lYjZgETYY
	 15ELJ8+vAT+DvCDQNWA1UvVwlySf3dOPGQQw0lkQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 302/502] ice: xsk: free stashed Rx frame when cleaning the ring
Date: Thu, 10 Dec 2026 14:37:30 +0100
Message-ID: <20261210134031.188735405@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Used the buffer at first_desc in place of rx_ring->xsk to locate the partial frame head. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_xsk.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 75f96d02cf2c3..f8c1ac9db0236 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -1178,6 +1178,9 @@ void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring)
 	u16 ntc = rx_ring->next_to_clean;
 	u16 ntu = rx_ring->next_to_use;
 
+	if (ntc != rx_ring->first_desc)
+		xsk_buff_free(*ice_xdp_buf(rx_ring, rx_ring->first_desc));
+
 	while (ntc != ntu) {
 		struct xdp_buff *xdp = *ice_xdp_buf(rx_ring, ntc);
 
-- 
2.53.0



