Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442954;
	b=bvtWObuU8TzNrWN7mqLrCXyUofMtn0UBYadlCLNaaAIba0vxhlioiIC3Kq5xQf7M6FHo
	 eTczlbOf4VFJqLXkosH18bD+HaZA8Nw+97U8VfetBiWibaxw5LEOfYfVfMZ11Ep3g3TBj
	 h+oNZUJBaU05d0DwQit8mYLKczdSvJVKBrP4Kj9TsUsrtY8ECtbmaSEfry05ylB1ztvag
	 Fatdzl9vj54q8Y9w645FD41EjgkoXkdb9D9EAXL19LnCcUTwBXyYdHdSTuYGw8GBuJpkH
	 e6dAyf0I+mVkboZd3EbwePyrOYJKHxGoSTXLGrB5XwKEbbeyh35RrIly7A85CQfuCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FV+fulOLWZz/bBWf6xhnumeWNOwz7dvnZosfWSbxJNc=;
	b=Bxw2GzemKVyMYHFYCXYwoDgV0njPo/9Iihfb5hwa5uhOPTX88jLt36gjPZ/pEWQQGtCL
	 8WbgajgjhU6GUdS7MjWCERDxjfEABwWHTDHWidmv5N01E2gp5G4zjM5flO2bn7ULRwuHw
	 4UnNMVgyttr1cqsAs9VOMGGshBfE9rz2atnBfdgF+Vs9Q7pErcP8uSAkFYH12KmeLJh5d
	 EsNQEYDaKdC72hFg1Ab60J0tMS07XG5HLPl1H1PCCSbdPbaKOrkP8zTWwKX/GSREAR/xp
	 5bSFCqlSLaOBL9CwDI0BuJf1iWCaFH9YWOzfIc2/s3FuSTkf7B2/OlkiqWYzls/sxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bHFDflOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998F6606A31D;
	Wed, 16 Dec 2026 17:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bHFDflOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76D31F00936;
	Wed, 16 Dec 2026 17:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442954;
	bh=FV+fulOLWZz/bBWf6xhnumeWNOwz7dvnZosfWSbxJNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bHFDflOqDOCXgAX+4IWuSyi1hXpwsJbZVM5S/WtXF81fkkKeqs6KiOyWFij34OSpx
	 Oq1gSQSNL6cB4PcNpWb9jJwbctZ3p3D+0L22zNFYEqZu0tpD//xqLg6XPR2MpUn68t
	 Ehesjl2eka92famKqsM7mwl53DBxt56REtbVpeeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 220/631] bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
Date: Wed, 16 Dec 2026 15:46:36 +0100
Message-ID: <20261216145259.972125630@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index b428c59e885f7..4334b56609344 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1853,9 +1853,12 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	int link_reporting;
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



