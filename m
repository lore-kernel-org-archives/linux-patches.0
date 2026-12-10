Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911811;
	b=355/0UsBRyPLDvHMCZ1NSaimTjx/xBP14lvvVuMhzc8E9qH8zm9fjx3/l/7tkTlmAv0G
	 qWGfUNJb4Jjf76ujJcAS8p8ko5vB6nr03A/WYMLR/fIooKD4yQIZGYUAM25z5CISWs3Jd
	 Jby3DPic8k/hiVyK44qDBTYPDVFW3OG36zCi/2LU9qNYOHVTTI2he4GGLGfM63w9+Du2B
	 iSctVgErC//MvBqqEr+w36+wCDsm2CX77gl6kEIzHQrmI40TI20DcWmRgq9XG9W3XRQgb
	 adW8Qw13MB0aOx+5P9YOIKUS6z1K1h67nzAdb47SoIaWSzMlMww5tJcqNaVhgE7GKEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s5JHjzdkcP7wp8WFAd+fxiXap14EANV4WfQmxtRTzBU=;
	b=RIHKScid21npvLw3URLIi2WR7sXmkvpy9HT1u0kiBRty6c+QnY+j8SMQ1VxcFw914yr4
	 JJcQZMEh7PPFfypd22B1HdrJq/Y6Oy7c8roV5Iy5IM6r/4DchP6CKhfHb9NNdjhFgyWUd
	 +p4I2n5GXR+/WQHjGB1YdGl5opBDeyCHUXZ7ScSbOWD4t9wXMH11aFd2HlsTgDe2xZpQA
	 YAOWMv/Qb99JS7eVPjN5zm7kD3mrRijgxZSfMwuUglxI3Qpy5MZxsswQUoYYB8f6pteuS
	 qK+TgyB0b0nd+KmoxMmf9A2QyFJ+I2+lwwUeE2vb2Gt4+fmNmt0mDiCOCmWZ6tWDjIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FFGIJOeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3333D606A31D;
	Thu, 10 Dec 2026 14:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FFGIJOeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF3F1F0092B;
	Thu, 10 Dec 2026 14:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911811;
	bh=s5JHjzdkcP7wp8WFAd+fxiXap14EANV4WfQmxtRTzBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FFGIJOeJcELHz0w56H5AOd4oR/qI1wEqKuePvRE+GH8+YfKZ6kL7bGzehBaQ4FRT6
	 6HFjxP58ydLxPEWUKEtThMrKTiSHZ2Ga5LM8KMw99+iMDUSgiTVysH0DUsM0fFFTLb
	 wREm887Z7nxzyiSBYEHdHSwVstDDTUaniwuMG+V8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Blake Alexander <blake.alexander@airbus.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 090/588] net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO
Date: Thu, 10 Dec 2026 14:32:42 +0100
Message-ID: <20261210134034.392999011@linuxfoundation.org>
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
@@ -3760,7 +3760,7 @@ static int mv88e6xxx_mdio_read(struct mi
 	mv88e6xxx_reg_unlock(chip);
 
 	/* Some internal PHYs don't have a model number. */
-	if (reg == MII_PHYSID2 && !(val & 0x3f0) &&
+	if (!mdio_bus->external && reg == MII_PHYSID2 && !(val & 0x3f0) &&
 	    chip->info->family < ARRAY_SIZE(family_prod_id_table)) {
 		prod_id = family_prod_id_table[chip->info->family];
 		if (prod_id)


