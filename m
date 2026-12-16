Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442790;
	b=G5IyJH0Zb+YCKijYJxU3xt+QP/d5FfjDrmFEokIF1ceFYGGHi2Mkyh6oOnqh7CcfUU81
	 6i2ecc2wKaPPvMZ6oaLWZST5YCnlMFZCA6tDZ1P29YL/gA9TaqxoM9MSQeOGus8MSlzhb
	 FtvpduuZhV/TY/0QwrzsoUXjpuMyiJqrnyCtzAI990uv0fzxETz/woXgOZCwWgpBOqlVT
	 UsiGxtLl9z6C2FeuQbV6k36WvCqnr9a0/D4AOXqT8x1y3KbOgiyKaabCkFSNbICibeSGC
	 qJG0G2QWXJwQwmAGl932QxI1YE/O1PzB5vxM4wm+UKwdA2ONNY5TyhT/QdnI7gxiKrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lHMhWaxYDInPMhnc7tGe+gmVf/ncnXZ5IQHEJukrCYQ=;
	b=vMyeBe6mKceMP+y2IRW1amuwzMSWiuxyCfDmL1VmyebVN1Wd/BB495t5JKDQQdfXJwKw
	 8fE6no10M0fJ6zLftrf9Tvk+sPWdymYydotGpDSrV2he53Davr8p7TDcTSNJPTtRLAiM/
	 yBF89R8ys08/TVKBGTg7xKBCnUtDP4DNFd3T9dTS/+uTAMTJcHZ1FEjLI2lK3jV8Yqwnz
	 7jMAIDZV9p+z5iGKfUXpS2t6HQXdU9rq/q6RM8VPQlzBo53achxNFN1kEHgzKDRbqW145
	 B74Jb8Ia7h+TVctdghpr4bEWZQqEV8K5YYOrbVJJtpruDB1OZFAHy3yYnT2GtI7ZufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SYN2KOpQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9544606A31D;
	Wed, 16 Dec 2026 17:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SYN2KOpQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177A61F00936;
	Wed, 16 Dec 2026 17:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442790;
	bh=lHMhWaxYDInPMhnc7tGe+gmVf/ncnXZ5IQHEJukrCYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SYN2KOpQhCPMqqd7IX0C9QKCSqNgblKVWxhmcVqhqVfcvADtmlnuO3X0oyOHBZXL7
	 7Vbo7YJYcG77Qb3Q+dSLQh4qOJsntnCoXH2iDvF92vBA0uJDf76RNVJG7PjUfU0TsS
	 J6T+r289IXIo1xq/Ab9F2jfajS/Aa5gJ3WoZfWCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 124/631] net: sparx5/lan969x: dont report host FDB entries to the bridge
Date: Wed, 16 Dec 2026 15:45:00 +0100
Message-ID: <20261216145257.387051393@linuxfoundation.org>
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



