Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438285;
	b=27nbuGCrrMEzOwly8b+tojF0qt+LH+HBAjQ4JiLMR4THO3lp346q7R/3m7gaYNRA3b7t
	 BeglJ63MKUYZmL7T4pU2c4VcqU2n1Yv0Gc3Hwq04WBmquUYQw7ZgXCZHkAA63yDVjUdr7
	 MGKplbAPCVRZNx6QbWnIznniRTLh5mZE/RY5g9uKoBL/g7qLulNJgBcyNbg50N+2AI6PS
	 fZPeKxzXQHcWh5fIlUrTvC9GT3emkZbbZv9MFJtXifTs8WPGBHLlOLYZk5hJVF4OjSbsT
	 5Xc2WdSNdUxjOa0jck+xgZmmw0ktsZjllfO4ONzJQQKTWk4+HaxZhYQ+8kVZ0//wSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zDq0ceM7f+p3THhetx7h6ou8NDa3CzDEvmstlQCWtMA=;
	b=ekBO3jbgBf+4fETouXuQJACh/6ocIMVgj3slk+sN5v5DcTfKaMg0Uk8tOESARPW9dWhn
	 OshmbSiS4kFDmPRXXRwhtHmSDaj8tcDsJ6uezA+NgPcFKTkaRntH8ng4M0TjvQUR7gJO/
	 H18KIZTVYNAcT+8i8ORvE16Qyfv6he4SlmrbLghFHUAj8nfeVSP/x7lho27kOFDbqPwvV
	 KLtt+UnZup1zQ5kl0YZSbyBACsm2MOPxqUu+ylyTq2js/+P1JrcbKbU1JBSauuCbzlHqv
	 s+T1OOT/cJr0+lswC1im9QHbVFl3CUbA1KI3IuWo2J+gBUB5UFqDPKfXiOd8sJ4BruQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2tGRLNaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEAF606A31D;
	Wed, 16 Dec 2026 16:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2tGRLNaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F4B1F01562;
	Wed, 16 Dec 2026 16:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438285;
	bh=zDq0ceM7f+p3THhetx7h6ou8NDa3CzDEvmstlQCWtMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2tGRLNaDHpTPbBrcNsEvh8Z7nnCSpGjtzl7Z0MLUukDoy/f1aU+0ayD5q2G3M4sDt
	 XQ3upkfIJcB3MNjy+oM7Wznzjma3Henxmc8EPoRR13nzNH0I5CMzizw1TwzeLi9pFD
	 yKvL18ix4FhmLRJNInogEVQQt0ORk6FkzX89RX9Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 288/986] bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
Date: Wed, 16 Dec 2026 15:42:27 +0100
Message-ID: <20261216145336.241827310@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 3e6205316fc91..c5041fd35e4e8 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1896,9 +1896,12 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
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



