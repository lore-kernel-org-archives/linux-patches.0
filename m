Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433721;
	b=MQXhBUTsmV+8xkq1/iT1WoWyQunrh9puf0Z5uFLoSdlPM2+BYqGKjbggxUXlwO2TtVvz
	 suV5ygpt13+Bu6IA/dmG1p5LCH6ItsHnZKQ9R/xl20bjxpANgioGdcgafzRK+1jnUanY8
	 NXuvBJJxUI5BDQcV9Uf9e5xHTKQROY6lgDc1N8lQc4TsYD28BvGysM7JFYWyRa+D3ewFu
	 AFcEkR2XSR/ftCzjV3ZfLbk7SjI1YCXmDfCuTR0QWcwS0w8RCsBxY+0LLqqVfEeWHvf4v
	 v//TgT3U6/vZcKbS53qeowDQWDZFLUmiMUwMyguoQNEjon4tbCr3038+i1QrYH3igjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C/IS0U17ND/VxnKJmM8SSi2cVzul1+DO1THc0JKyNms=;
	b=PTERgLsXkid+cO+o5L0/cw234LW3anFUiN3IV/pez2YYK3veFVjY9/yh+tIQ5+lz8vrZ
	 Ve+BkwcY2CODqnVhoxfhBJcqz1UWL9/3wuV7x2UyszDN1lpBLmnAuEg8OIHM6pw+W0i5W
	 bEwScd80Phkdz803sDC2W8Wy1Ltvsn8A8ogeodhWHbNtBJstp3ZoCrFaMGx7BYpjQHrvA
	 Bs01cqwemPO90VQGK4TUCMoitNWLtJKWX16wCEWVOch/CHqlb+gF3uDUHfBoE0kWNfkkh
	 rBaoPviNXOLNyP+HbVNzfNH+8gJWfa3FZe/oxm3rjz4FhYuIyG4WwNWaDQs/X1zr6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="kKGAmo/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25843606A31D;
	Wed, 16 Dec 2026 15:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kKGAmo/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CC11F00936;
	Wed, 16 Dec 2026 15:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433720;
	bh=C/IS0U17ND/VxnKJmM8SSi2cVzul1+DO1THc0JKyNms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kKGAmo/iXnX4l1pjbDbbGvHY6AL15zOd84YHAKcHWMGyE4EqYbCvnRlF0AXUMs0rC
	 nJYGLm6xq486kh8mGmAZuoY74pQg1S0w73QBGPHKQABb0iX5kNiJ1YWM3l8bzqV71J
	 ms9KCaM0VvlzQwOLMOpN1lrklmUX86fFNm/g8p0Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0305/1124] bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
Date: Wed, 16 Dec 2026 15:40:46 +0100
Message-ID: <20261216145350.099254394@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Kalpesh Solanki <skalpesh942@gmail.com>

[ Upstream commit 297ae15901733df7562a6781613fb49f3d270401 ]

When the first non-Ethernet slave is enslaved to a bond,
bond_setup_by_slave() copies slave_dev->type to the bond device.
However, the bonding driver does not set up subsystem-specific
mid-layer contexts or private structures:

1. IEEE 802.15.4 routines (such as ieee802154_llsec_dump_table(),
   nl-phy.c, and socket callbacks) identify WPAN devices by dev->type
   alone and unconditionally dereference dev->ieee802154_ptr and
   dev->ml_priv (ieee802154_mlme_ops). Because bonding never allocates
   these, this results in a NULL pointer dereference.

2. The 6LoWPAN netdevice notifier (lowpan_event()) identifies devices
   by dev->type == ARPHRD_6LOWPAN and treats netdev_priv(dev) as
   struct lowpan_dev. On a bond master, netdev_priv() is struct bonding,
   so writes to lowpan_dev(dev)->ctx.table flags on events like
   NETDEV_DOWN corrupt the bonding driver's private state.

The team driver closed an identical gap in commit 9043be310c6a ("team:
reject CAN, IEEE 802.15.4 and 6LoWPAN devices in team_port_add"). Bonding
previously only blocked CAN devices in commit 8ba68464e478 ("bonding:
refuse to enslave CAN devices").

Reject ARPHRD_IEEE802154, ARPHRD_IEEE802154_MONITOR, and ARPHRD_6LOWPAN
devices in bond_enslave().

Fixes: 872254dd6b1f ("net/bonding: Enable bonding to enslave non ARPHRD_ETHER")
Signed-off-by: Kalpesh Solanki <skalpesh942@gmail.com>
Reviewed-by: Oliver Hartkopp <socketcan@hartkopp.net>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261112130833.233208-1-skalpesh942@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index e9f5e753f6770..042d7c75548fa 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1894,9 +1894,12 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	struct sockaddr_storage ss;
 	int res = 0, i;
 
-	if (slave_dev->type == ARPHRD_CAN) {
+	if (slave_dev->type == ARPHRD_CAN ||
+	    slave_dev->type == ARPHRD_IEEE802154 ||
+	    slave_dev->type == ARPHRD_IEEE802154_MONITOR ||
+	    slave_dev->type == ARPHRD_6LOWPAN) {
 		BOND_NL_ERR(bond_dev, extack,
-			    "CAN devices cannot be enslaved");
+			    "CAN, IEEE 802.15.4 and 6LoWPAN devices cannot be enslaved");
 		return -EPERM;
 	}
 
-- 
2.53.0



