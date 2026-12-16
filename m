Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440696;
	b=vDttuNK70u7mdprICj72USSpYqZF9gR+3Llf2lEIHwSsr9V8TE5WiPzUGzvpE8UzkDyA
	 lGFHZMrxIbbFayWOKUGjpH/juqpmIx0p2m42ZEtr5WYx/RWe0m3XTf+i/GhWjybMeDIdZ
	 ebRX527C+/oqqdvyul2wp8VsDG6ViAXEa8s3VUVOTIIOFsGOVREqzobfAs8vW5m3hZh3b
	 L5xAPYqrYpf6BgQ2E9ARxmTv4/CnC74TO6KMSbycGadVSw/GINZTDlH/g+hKxDRnZFJDy
	 J8BQzfXmfD2uHxiKfsxovrEm7Nj19o9gLHLb3Tri2UcM24B9FToEPHVAoEBz7qm3n6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zfqE75SVTvYB/cVjdflLqZXoprzU+jSLRMbRlN9GIlY=;
	b=EviEDx0IvWTnxsYdDBLNy6jNqLFrrVRoe5OCxfs2DsZpmdAlaQyWIr8Ip8wIFEV+o5AT
	 34V8LHAZbC8wqu7AOmZ0NtBTPOxqTZirqlqn6TJKZFHcjgOypOyLycZcGR4nw5oPjtvDM
	 qKWekS6WfS2RPRb+u4RuodtGmDrM/UU37MFHSqNWNNoKZC5vbC6FXj3dFZyoFZpM2a9KG
	 /OmW2pO1NKSd0bk7AmL3psXmhlqbIRHxhYz9lhFYt/a3U6asgn6NBNrVaSMrhmg6bzUwZ
	 B+hWJYkCZevjSPP6Cve5imsDDQrI3OB0Al1rUVShZ4PbBCxvyYENknU8WJLvNMrrK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOEbUWlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0534606A31D;
	Wed, 16 Dec 2026 17:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOEbUWlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 202391F01562;
	Wed, 16 Dec 2026 17:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440696;
	bh=zfqE75SVTvYB/cVjdflLqZXoprzU+jSLRMbRlN9GIlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jOEbUWlSI6X64fubt/XPcZcLWI/L4ScHE+stZTye6rm0gACyKW8seU2xCBnULugUh
	 daPSPn9hLu47gyKa4aT+5nr6F6YAy4aDFl8fzqftpKZirDmdJ2rJehBEsXgCiEZhgy
	 szX0OWAFUs5tXjUy3+ADvUOp8m+hUvv11w1f/Src=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 160/747] net: sparx5/lan969x: dont report host FDB entries to the bridge
Date: Wed, 16 Dec 2026 15:43:50 +0100
Message-ID: <20261216145310.002298748@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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



