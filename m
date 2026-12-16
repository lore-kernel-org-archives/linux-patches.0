Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437859;
	b=zOSIiTsgyl59wMkO0rgxakxLbEinWFaKEP4VXGttzFKhc2D+sZ1lqeif6NsS7WUj5icz
	 SncrzkAv/v0cNsH+SdRQsxo3XmptPZDiDyekPQXUMhciWrpUcYnE8AJM0PttTNxawWupr
	 pMZc7EMikRnTiVHVzorThH0hpmXam7BwAjDghg16z4H7SOyv3hgdI0Os8pBayU2KM9uLo
	 TFXuwMIyNnwzsRQUwBu8GE1/OKKsWLIj7tnqGiaDkBmV+ALXtUswTla6PXy7K03NZOrvB
	 3m9jD7ZF9D252Br4imeZj3qOZ7+NOn3p6NeIqgzj6F8H26EsROiGpDuJW0ZPrang3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FaZF2qtGJnq2ltXutFqowoW0b41JyTGcSdW9r3lPE+g=;
	b=V0LTH4PioiCmVchgt6xcZeMWAuV5BF06lb/BxGPAiu5LWs6Bz7vwRPPSmK25AHdoi7nP
	 dQPBQkPR6t+UIFiImRdfAg5bJGdjSIh8lYJOWHeW3l9UsvvkWof+yyjWpLJOuCu+aql+Z
	 6TJQqYaP2iyd4MULwPpWxrrpi16OfRTuxspInzauXbFmMVHEYWKvkJrjJzz9dskrxBGyI
	 g09TTPXfIIpODNAOw+SIyCJY6vUa0Sz8bEKxXNLCbm7l6OVNFtlODC6sUXNeYUQYOK2jb
	 On2NI+3Z+cHF5+unZ4UZdsfSZ0titXdVXOomwuLXLMctBmrqS3LR+wwf4Y22VvwmRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBvqSsJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18452606A31D;
	Wed, 16 Dec 2026 16:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBvqSsJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D5DF1F00936;
	Wed, 16 Dec 2026 16:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437858;
	bh=FaZF2qtGJnq2ltXutFqowoW0b41JyTGcSdW9r3lPE+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LBvqSsJImObtQyQfWKceqK3chKXBXjRMY+V9/U5RUB7gbmTKoryen/8wGu0XzeCAS
	 sZlmvbGbfL+vXnNVbqT7CHgweuhh2iT0EUkV36OwOjRHu6HjS9NpFMds6HUXzy8jZH
	 2TA2I5MKpBXIBpIEPVcIKda0Tn0Bhz5C9jFwgNlM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 135/986] net: sparx5/lan969x: dont report host FDB entries to the bridge
Date: Wed, 16 Dec 2026 15:39:54 +0100
Message-ID: <20261216145332.827175420@linuxfoundation.org>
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
index 2bf9c5f64151c..64e954d5597d1 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
@@ -328,8 +328,10 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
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



