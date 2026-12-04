Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384468;
	b=OtPXlKtLahnSAnJ3Ja+2KVNASu1Rv93yhuyvX0zEvwPo3CfKtwcKjdJpR5kdWo000ULL
	 27icSsXNKW/sO3PUSYZqrjES7mMeKOhB4TNR69cR7lOnbji7/TbjljjAeNgWxMWG4+0hD
	 gwiCMEA23X6dcMTTAl1KFBZ0bm5pQ0W1GbzOtvMZIBEyWjSMPoV81zFFeLxYKx/FQKf4K
	 dlnefmYNPkSxknYyD+Cie/02yuN/lFil3Vb9p4JRUqdwyCnEuHLvuZJZQRywAaxRXWorW
	 efLWRrGlIySIRGoR2ZW6TA6CrSvKKHbxUbaFYsbbUClqLxrzOdp5dlUhfqddoR4QsOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DdkXbdui1RZFxuWMbIb3L5g3mK3xQ3l7c7lMFwXvmU=;
	b=n1G40bhvEAJC2XTnAdHtLl8YiA6f/U9CnyOgi5ffhraS9v4aZPsO09ijEkSlGFs/Mcda
	 gMDlOBww5Nyrl+/6Wvp+GgKQJvAxOx1ExPESrUexkV0cc+ai1xnB9B7/4os7LV/q+Fvwn
	 wyt+BMw7RjzsrYc0cjBLylNa9zdSTgWpxZIxFF3yD1IedlZYiclJ2dzCXhJ260Ao3YGGw
	 AnNVZZdUWhSEXd/rpHRMaQkB3pznwhSpcgGyFrZfrDV/aVYFlidAleWXspq6+/2lvbPEf
	 yd1g9X2t9bGf3VosRKKtB2ioFafKSKPvhuVZka+G+WzEid29Kn7S6/hztsTeYx96TxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iEiDGhB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAC1606A32C;
	Fri,  4 Dec 2026 11:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iEiDGhB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D720C1F000C2;
	Fri,  4 Dec 2026 11:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384468;
	bh=9DdkXbdui1RZFxuWMbIb3L5g3mK3xQ3l7c7lMFwXvmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iEiDGhB0LPiGGrrKrlL8WcziHCAhSsmk1jDG1BoyEkIU8L4JzsoDXX9YAl4wgF5er
	 21HI+JgHRCKPn6FIE0n9rMRgJVySBQsPdFu+wgSdlsu8TrsqzHpSCW9nhqcM7esd5o
	 rPAn1Yj9QZLBorJcqrAJn1B1f0AfXXPAV3pv0Blc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0164/1167] net: dsa: b53: restore the NSP IMP port 2 Gbps mode
Date: Fri,  4 Dec 2026 18:53:11 +0900
Message-ID: <20261204100706.351465040@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit 41af38324341df9d769641d6485abb67fd5209ed ]

The Northstar Plus IMP port uses the switch's proprietary 2 Gbps mode for
its internal link to the AMAC.  Its fixed-link description reports 1 Gbps,
so applying that speed clears PORT_OVERRIDE_SPEED_2000M and leaves the two
ends of the internal link configured at different speeds.

Force the 2 Gbps mode and flow control for BCM5301x and NSP CPU ports.  The
mismatch caused switch output queue discards on both copper and SerDes
ports, with one discard for every TCP retransmission.  With both ends
restored to their high-speed modes, iperf3 reports no retransmissions.

Fixes: b6a8a5477fe9 ("net: dsa: b53: fix resetting speed and pause on forced link")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261029211540.4123250-3-florian.fainelli@broadcom.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 3d98b1e892c78..6cb080712df80 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1544,9 +1544,15 @@ void b53_phylink_mac_link_up(struct dsa_switch *ds, int port,
 		return;
 
 	if (mode == MLO_AN_FIXED) {
-		/* Force flow control on BCM5301x's CPU port */
-		if (is5301x(dev) && dsa_is_cpu_port(ds, port))
-			tx_pause = rx_pause = true;
+		/* Force flow control and 2Gbits/sec on BCM5301x and NSP CPU
+		 * ports
+		 */
+		if ((is5301x(dev) || dev->chip_id == BCM58XX_DEVICE_ID) &&
+		    dsa_is_cpu_port(ds, port)) {
+			tx_pause = true;
+			rx_pause = true;
+			speed = 2000;
+		}
 
 		b53_force_port_config(dev, port, speed, duplex,
 				      tx_pause, rx_pause);
-- 
2.53.0



