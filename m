Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914796;
	b=Q1bLa6A17vRl2gtqdXDb6hWTy21AsLKQ5fFLYkcMwm7K+npQRAd7UwGjklq75iEGzUND
	 8As3XsuqkVEsNddNKzXJ9GGM3GvYbSPTD/IwmkYeFsiuPWyZkg8uCH/TnC0A3CSQCNvpI
	 A2gSOfXZtxiTt4fiGOZ0rOtR4cUavJ8QcF4h7N021ry4tMIivxC1UHfI+0KV8mcc6cKTZ
	 OXAUBqmo3PyHRhQT0+RcM2x/23gsj2abI8qWKuaAO/3C0zieuL9aLgOlxldein+CICTBq
	 nzKyRuydyLbxLufvGzR3nyVpnPBg1pLS+Se9PA3//WDZWvPDPbNqg4rXalfmXlrr9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8DeIkjK5MESCtoESSCjOD763hRpAaGYfKJPKEjHYrVI=;
	b=iS+pkm5q1lD9DhXQ3ivPVkeVrQ1LDGYtefOPwg2vrOKFDpLWDWntQPNJJOpdO4hva5ha
	 cSM5h1xwFz+S4dlKoKt+7T5NLqiSkvsmmaV/b1qMNdISTrVM6BMBVzOdYUgjqGqN4Em+L
	 5Fy2hBKaoHcGTFAa8Pkdx3iQtxR3PRE51YKoOK7WZJwMIv0WAzg3Qepk4p5oecHoy7sGJ
	 OR1xfYN8iqINYkk8SeYZV17pNCSUsDTPqOQiQgjrUUfZWAOBnABkdwYKLsUyhpRYKQrGZ
	 bq2cHsN7i3t8Ybo7cDp5aOokjZVIRAEPFPjks2aD6P1QUOuGXrhMZMdpRJigU7J9qtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hvOLCN4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568BE606A689;
	Thu, 10 Dec 2026 14:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hvOLCN4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE141F0092B;
	Thu, 10 Dec 2026 14:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914796;
	bh=8DeIkjK5MESCtoESSCjOD763hRpAaGYfKJPKEjHYrVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hvOLCN4YvJ2M1rsWft0ghwusFZv7iQzqDjD0h6MV4y8F6/l11meMfF9zNG+EIUHQE
	 /F6hjxX2cM5szQt6r9/PVZACJ24DYPOvKVgdnvXgdnkfIL7Xt+AWp4/iEqiSHX3ijs
	 4kHtEaG/9+wbjU6w7yqGMDl+Lhan1oaMo3D+kyg4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 388/592] fbnic: Suspend phylink after taking the datapath down in ndo_stop
Date: Thu, 10 Dec 2026 14:37:39 +0100
Message-ID: <20261210134042.162311271@linuxfoundation.org>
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

From: Alexander Duyck <alexanderduyck@fb.com>

[ Upstream commit b45b9c6b83e7a5ac440d36b46ed9b466788b3e5c ]

The fbnic_stop function calls the phylink_suspend function before the
fbnic_down function. With no BMC present that stops phylink, and the
fbnic_phylink_mac_link_down function disables the MAC and holds its Tx
and Rx clocks and FIFOs in reset. Only then does the fbnic_down function
stop the queues and wait for the Tx path to go idle, so anything still in
flight has to drain into a MAC that is no longer passing traffic, and the
fbnic_wait_all_queues_idle function can be left to time out and force a
flush. With a BMC present phylink leaves the link up but turns the carrier
off, which the phylink_suspend function notes assumes all packets have
already been sent.

It is also the reverse of how the interface comes up: the __fbnic_open
function resumes phylink last, and the fbnic_up function then enables the
queues and installs the host Rx filters.

Call the fbnic_down function first. The Tx path then drains with the link
still up, and Rx is still stopped first, as the fbnic_clear_rx_mode and
fbnic_clear_rules functions remove the host as a destination for its MAC
addresses in the RPC before the queues are disabled. The MAC IRQ is still
freed before phylink is suspended, so no link interrupt runs while the
link is taken down. The PM suspend path goes through ndo_stop and picks
up the same order.

Fixes: 6ede14a2c636 ("fbnic: Move phylink resume out of service_task and into open/close")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
Fixes: 69684376eed5 ("eth: fbnic: Add link detection")
Link: https://patch.msgid.link/179381516644.9644.9042901965231900737.stgit@ahduyck-xeon-server.home.arpa
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Moved phylink_suspend() after fbnic_pcs_irq_disable() instead of moving fbnic_down() before fbnic_mac_free_irq(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
index a8c95b1732f4d..74214077a596d 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
@@ -81,10 +81,10 @@ static int fbnic_stop(struct net_device *netdev)
 {
 	struct fbnic_net *fbn = netdev_priv(netdev);
 
-	phylink_suspend(fbn->phylink, fbnic_bmc_present(fbn->fbd));
-
 	fbnic_down(fbn);
+
 	fbnic_pcs_irq_disable(fbn->fbd);
+	phylink_suspend(fbn->phylink, fbnic_bmc_present(fbn->fbd));
 
 	fbnic_fw_xmit_ownership_msg(fbn->fbd, false);
 
-- 
2.53.0



