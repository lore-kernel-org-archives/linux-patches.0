Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444550;
	b=X/xuX8oHF6CQXnm1J2JSJCBrsINqAT1JRI3htyrBtkDILUnAU/yNP9pFKZOMkdTi5MBr
	 tq5wqn8hoHA9GGXZ6JDlfVkvYUvLMbeev/dmOjI5lbJluzXwo4vvdb4T5wKGz9Tk+XdZB
	 q5m3td3nfww8r/mH8Fn720cT8brtAuYJnlC97prGxTCdwbJteNpmaXywTCm5yeYAx+rFm
	 dM/JZtGjDHurg31DFbr9L/J7JmmmasY71+rs5T1zHyXXC+bVO4Lcs6P2/E35c95x2uC5c
	 SD9CddnyOGBCPenMltVS+xNEnbpWPiFOOvrkG2dCjPtGNh1efrqbQ9sarJk0scuqKjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2aPU3bsyEPlEbb/fuWBJH6GEitidtNi1Rv5vGjFChWE=;
	b=JegjEBpBN4qQtycapHnS1KlZ6pnAFJJDKZRNLVfuua3tzOFbC5kSYpu7urPbtpea/ioy
	 MUi6hLZRgE9ckDOUlmjuNEIr//ERt/aQIPPD7F0jF0zM1bFCz4qvy7qrtChai4e71j38k
	 uoOaEygGgnfCqbyaiMYEIvSA9VD+QSnW1tCJWaMMHkVbBzJtwRfSIvEPkWiKYGPbkMi0D
	 1N2JX4ye8tWDBed+JlWYChmOTCOHH6yyS/ne31isL6URToDjQnPs6cEoHo4nPfQZBB9ON
	 nvCb00xGgiuw8PAFET0byBmPDG/dQW+mpLBFqHZRpoAKmoA2asKRHmgz7HzGNP4IFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yLRjIsyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504A8606A684;
	Wed, 16 Dec 2026 18:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yLRjIsyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CD21F01562;
	Wed, 16 Dec 2026 18:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444549;
	bh=2aPU3bsyEPlEbb/fuWBJH6GEitidtNi1Rv5vGjFChWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yLRjIsyVbTjWFgGs26XRUmI6gTG+D6xPLdq2VOWKFxJ5c/HXKpWhnkgL3HwjoDgoX
	 LZU8VhTq8BuQGcqR0VsZNgucrIkLg5G5r3pePINgbaWZ7sBg0OrmTwkepRnwxsmZvh
	 MiQea3Vm8Cvf+y19ckXizkgSXVFO0BbaBQ53rlAw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 121/540] net: sparx5/lan969x: dont report host FDB entries to the bridge
Date: Wed, 16 Dec 2026 15:46:18 +0100
Message-ID: <20261216145249.362800966@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Daniel Machon <daniel.machon@microchip.com>

[ Upstream commit 8a1263432522e04e3e56b2af6925cae8ab271566 ]

Since commit 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for
managing fdb entries"), the driver handles the FDB events of every
netdev in the system. The entries of a netdev that is not a sparx5 port
are trapped to the CPU as host entries, and, like port entries,
reported back to the bridge with SWITCHDEV_FDB_ADD_TO_BRIDGE on that
netdev.

For a foreign bridge port, such as a veth or tap in the offloaded
bridge, or a port of an unrelated software bridge, the report makes the
bridge entry extern_learn. On a VLAN-unaware bridge, where the driver
maps VID 0 to VID 1, it adds a second, extern_learn entry in VLAN 1
instead. The bridge does not age extern_learn entries, and the driver
never deletes them, so the learned entries of software bridges
accumulate, and `bridge fdb show` lists them as offloaded, although they
are bridged in software.

Only report the entries of sparx5 ports. Host entries are trapped to
the CPU and forwarded by the software bridge, so they are not
offloaded.

The issue was found by Sashiko while preparing LAG support for sparx5
and lan969x. It was reproduced on a lan9698 EV board with a static entry
on a veth in a software bridge, which `bridge fdb show` then lists as
"vlan 1 extern_learn offload":

  ip link add br1 type bridge
  ip link add veth0 type veth peer name veth1
  ip link set veth0 master br1
  ip link set br1 up
  ip link set veth0 up
  bridge fdb add 00:11:22:33:44:55 dev veth0 master static
  bridge fdb show dev veth0

An entry the bridge learns on the veth is listed the same way.

Fixes: 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for managing fdb entries")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261204-sparx5-host-fdb-report-v1-1-6fb6ec0f9b5f@microchip.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
index 75868b3f548ec..fadb4fc09aad3 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
@@ -326,8 +326,10 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 	/* New entry? */
 	if (mact_entry->flags == 0) {
 		mact_entry->flags |= MAC_ENT_LOCK; /* Don't age this */
-		sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE, addr, vid,
-					  dev, true);
+		/* Host entries are bridged in software, don't report them */
+		if (sparx5_netdevice_check(dev))
+			sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE,
+						  addr, vid, dev, true);
 	}
 
 	return ret;
-- 
2.53.0



