Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917064;
	b=EPr9yqxL44rwePNjQo5WIt9IBljoaevChmbsx+j7bWcw5JYQY6Li4BFf36Vp3b7JvxvH
	 iN9n5KHVaVBAlqLnuTXlPec+iiDE1v+P1djgljjlPvblEHENZ+Fa31n8MHU6JlJxgkEPM
	 u+C4+O6y21W5Nj2sfWVxypWCQV2gj/gkN2tzw78tRnC1130wx+caUepCiQNGjabCjDcue
	 /vPgxE8uKAWE/Sd2COxdi3QcOGkuFr5AL9OOkM66CBPqiDV16GLYNF26aGo8fEnUm1soW
	 d772imMsO4kQUZ3s3o59mAtSAHH3UojmsF+4HDimqr6VoXTsb3e/crwQck8tWk7W9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zILo1OJl3fkLOyZVeAscUgo97aYr2UTzDNZc1K1xsrk=;
	b=dnE8vYt0VD47b0jX7YKLwltIjoH9M2iJb0T1MiCxOjbaqHNnTR5uOkaUhHLb5gPqxcBG
	 rlaFme9bpiihR7sZjsFBFIdqlx1GSupBEzUH+PllupfneKJEV32wVwlayWVf6xk2vPlxG
	 yYjN7ogEPb4KK0MC45yKf8NeXJJuJoWGVRhzTxpNloON2jnxPArpOPqW2Xno1rZaUM9JP
	 tDc2aP+bRLpERsvBlIeT/OwdLxKhZAJnTNv0jPg5J5TB7JMbq3IsZywrjWrugjKpIg9w8
	 ox7G3AyEuAa5d/qjrnpJEJYCEyUjp6cfq3JVyjZJXhcTncncF29V3b9A9IrOM/XKr6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJngomJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC306606A325;
	Thu, 10 Dec 2026 15:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJngomJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076AF1F0092B;
	Thu, 10 Dec 2026 15:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917063;
	bh=zILo1OJl3fkLOyZVeAscUgo97aYr2UTzDNZc1K1xsrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uJngomJXf4Z71p/dDTu+GQw5XNqNQ5HdBIHhlcfbpjN4/tcdIAsMdiBVwrDELj0y7
	 JHwp+7M6qLqCX4tgr/gbB1H1zfnYCTouSvgx1OWoK4Pa70+LM8pXfbLvXAt5R3uIlp
	 IXy/okJj5v5JKLzURI3UCtS7wsuExrP1uVuP567s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Blake Alexander <blake.alexander@airbus.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 096/443] net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO
Date: Thu, 10 Dec 2026 14:34:59 +0100
Message-ID: <20261210134022.523629712@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Blake Alexander <blake.alexander@airbus.com>

commit dd206ec7ed36be3883d08def9eca8faab7a38ee5 upstream.

Some variants of the Marvell 88E6xxx family (such as MV88E6390) support
an external MDIO bus (in addition to the internal MDIO bus for
configuring internal PHYs). A typical use-case for the external bus is
to configure PHYs that are external to the switch. On switches that do
not assign a PHYID for internal PHYs (i.e. the value is 0), the
mv88e6xxx_mdio_read() function traps read calls to the PHYID registers
and sets the PHYID equal to the family ID of the switch.

The mv88e6xxx_mdio_read() function is reused for both internal and mdio
bus operations. The PHYID overwrite trap does not check whether the MDIO
bus is internal or external and wrongly modifies the PHYID of devices on
the external bus when their PHYID2 register reports a value of 0. When a
C22 device reports a PHYID of 0, get_phy_device() will reprobe the
device as C45 and if successful create a C45 device. Overriding the
PHYID in this case will prevent a C45 device (such as Aquantia AQR115)
from being reprobed and their driver will fail to bind.

This was observed on a development board during the bring-up phase. The
board included an MV88E6393X with external AQR115 PHYs. The MDIO bus of
the PHYs was connected to the external MDIO bus of the Marvell switch.
Prior to applying this patch, the aquantia driver failed to detect the
AQR115 and instead detected a generic C22 device (as a PHYID of
0x00000393 does not match a known PHY). After applying this fix, the
external AQR115s were detected correctly and their respective driver
bound to them successfully.

Do not modify the returned PHYID in mv88e6xxx_mdio_read() when reading
from a device on the external MDIO bus.

Fixes: da9f33018e2c ("net: dsa: mv88e6xxx: Workaround missing PHY ID on mv88e6390")
Cc: stable@vger.kernel.org
Signed-off-by: Blake Alexander <blake.alexander@airbus.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20261119-mv88e6xxx-fix-v1-1-2db604f3516f@airbus.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/dsa/mv88e6xxx/chip.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -4002,7 +4002,7 @@ static int mv88e6xxx_mdio_read(struct mi
 	mv88e6xxx_reg_unlock(chip);
 
 	/* Some internal PHYs don't have a model number. */
-	if (reg == MII_PHYSID2 && !(val & 0x3f0) &&
+	if (!mdio_bus->external && reg == MII_PHYSID2 && !(val & 0x3f0) &&
 	    chip->info->family < ARRAY_SIZE(family_prod_id_table)) {
 		prod_id = family_prod_id_table[chip->info->family];
 		if (prod_id)


