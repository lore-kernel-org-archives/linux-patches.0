Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912187;
	b=vbgtzfBD2ypX0GkBQ7SboHfPuhaxBJIFzJ2kNp0EBrJJOFSBCSuHqn+6hG0zGdm9i9bW
	 bhF0U9+obK+rKjyqcQXYAGLZjoK4jjMt9wIlXgCP+vo/mRE8iBaQJHwk6qYMupXh2L6ro
	 HvmeVWP4es4LoFqFNAQ8cIDLochpi6tO5ybQT6mPe+ZR5lvVFDb5E2T91sPqYNf+kEMS9
	 n08ruVhHdpOrTPic1wE6wrxKS8picfDoECuxLseU/9vx9CneCK6VYpg94J5ygPGG2qUQV
	 4EtvQHocm1WesBbTVtWkZ5YRAlsOTmEzRTKASNnYqYciLzDZuxR7Pp750jMape0yEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ItBj5zS3RoBFdHLYo+nqfv5jEygycR/mqmunkGhHUVc=;
	b=KxWDlE5xAqQBbFXTYAg7RjAqPiI7BZTfrafA2iE4xTajalDE4xtYGVPKZ+gBaZl2eLBX
	 6lAGjVlyxB2Q315rlAvgTuPGgUlSMHd/6GGvsXW/gXIPL5wrBMblPbfKjws5oQAgGogBu
	 RNwm5Rd1OqLLEF5cxUV/0t9TDzw7ZVkTh6nOUF+GcZoDDxykw5Z40T/G+h8bYC3YjxH1T
	 VxZVzn2bpZhNPshDGzensji/FnVY07PbfdXXbHlAqLZFIotTyq9uC2b1cQF2lyn0UjaFe
	 yBlRyRZn9AKJDXwj0UT+JgZDtBIF8TklN1a06L3iz6ia89DdE6XGG2aVGnh29OdEBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ao9flE+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F180D606A31A;
	Thu, 10 Dec 2026 14:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ao9flE+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DA8B1F0092B;
	Thu, 10 Dec 2026 14:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912186;
	bh=ItBj5zS3RoBFdHLYo+nqfv5jEygycR/mqmunkGhHUVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ao9flE+9hQfnlM3CZDZjC5i4dz663uOVW9pAk4g6LhBx8DwHIPQTYPy3F3+FGMgEl
	 nKpgZ7IzSCeljaFc7KaymIN3Z3uGbV5veNVkPwgquLCrEz4/Q5vl5nPDluy0yO5lW3
	 I6fyRLlp1adL1dWoTWfZNYKF2dbny5y5YV6MC2iA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 223/588] net: tn40xx: terminate the PHY software node property array
Date: Thu, 10 Dec 2026 14:34:55 +0100
Message-ID: <20261210134037.830408793@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

[ Upstream commit 274e154322b0c09a986a20f5932151be15c90702 ]

The PHY software node uses phy_props[] as its property array. The array
has three entries and no empty entry at the end. Property lookups walk
the array until they find an entry with a NULL name, so they read past
the end of phy_props[].

This happens on every probe of a TN9510 card. When the AQR105 PHY is
registered, mdio_device_register_reset() looks up "reset-gpios" and
"reset-assert-us", and the PHY node has neither of them.

On 32-bit kernels, the walk reads napi.weight in struct tn40_priv as a
name pointer. napi.weight is 64 at this point, so strcmp()
dereferences address 0x40 and the kernel crashes.

On 64-bit kernels, there is no crash only because of the struct
layout: the NULL entry at the end of group[] happens to be at the
offset of a name field, so the walk stops there.

All the properties are constant. Define them in a static const array
with an empty entry at the end, which is the usual way to define
software node properties.

Found by code inspection. The 32-bit crash was reproduced in QEMU with
a test module that sets up the software nodes in struct tn40_priv in
the same way as the driver. The fix was tested on a TN9510 card on
x86_64.

Fixes: 25b6a6d29d40 ("net: tn40xx: create swnode for mdio and aqr105 phy and add to mdiobus")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20261124072646.3438910-1-tomo@flapping.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/tehuti/tn40.h      |  1 -
 drivers/net/ethernet/tehuti/tn40_mdio.c | 14 ++++++++------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/tehuti/tn40.h b/drivers/net/ethernet/tehuti/tn40.h
index 25da8686d4691..73c81cb3e23e8 100644
--- a/drivers/net/ethernet/tehuti/tn40.h
+++ b/drivers/net/ethernet/tehuti/tn40.h
@@ -127,7 +127,6 @@ enum tn40_swnodes {
 struct tn40_nodes {
 	char phy_name[32];
 	char mdio_name[32];
-	struct property_entry phy_props[3];
 	struct software_node swnodes[SWNODE_MAX];
 	const struct software_node *group[SWNODE_MAX + 1];
 };
diff --git a/drivers/net/ethernet/tehuti/tn40_mdio.c b/drivers/net/ethernet/tehuti/tn40_mdio.c
index fb1a4a2e4dbc5..c6139f92c23e2 100644
--- a/drivers/net/ethernet/tehuti/tn40_mdio.c
+++ b/drivers/net/ethernet/tehuti/tn40_mdio.c
@@ -113,6 +113,13 @@ static int tn40_mdio_write_c45(struct mii_bus *mii_bus, int addr, int devnum,
 	return  tn40_mdio_write(mii_bus->priv, addr, devnum, regnum, val);
 }
 
+static const struct property_entry tn40_phy_props[] = {
+	PROPERTY_ENTRY_STRING("compatible", "ethernet-phy-id03a1.b4a3"),
+	PROPERTY_ENTRY_U32("reg", 1),
+	PROPERTY_ENTRY_STRING("firmware-name", AQR105_FIRMWARE),
+	{ }
+};
+
 /* registers an mdio node and an aqr105 PHY at address 1
  * tn40_mdio-%id {
  *	ethernet-phy@1 {
@@ -139,14 +146,9 @@ static int tn40_swnodes_register(struct tn40_priv *priv)
 
 	swnodes[SWNODE_MDIO] = NODE_PROP(nodes->mdio_name, NULL);
 
-	nodes->phy_props[0] = PROPERTY_ENTRY_STRING("compatible",
-						    "ethernet-phy-id03a1.b4a3");
-	nodes->phy_props[1] = PROPERTY_ENTRY_U32("reg", 1);
-	nodes->phy_props[2] = PROPERTY_ENTRY_STRING("firmware-name",
-						    AQR105_FIRMWARE);
 	swnodes[SWNODE_PHY] = NODE_PAR_PROP(nodes->phy_name,
 					    &swnodes[SWNODE_MDIO],
-					    nodes->phy_props);
+					    tn40_phy_props);
 
 	nodes->group[SWNODE_PHY] = &swnodes[SWNODE_PHY];
 	nodes->group[SWNODE_MDIO] = &swnodes[SWNODE_MDIO];
-- 
2.53.0



