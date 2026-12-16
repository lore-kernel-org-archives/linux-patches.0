Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445541;
	b=x+Hi+vQS+fVp7l2c9zzLJ7AXxK/QfgD8qu/eK+lgzc3PkuV0YYG4a4lyXFpK0EePmcWh
	 87pWhLdfG26DvA69pnJQQtNfAZNjr16WP/DYNtD0RSTlHsYM7couGKVQ2Qwlo/nZcVPpA
	 vBq7kSl8piAi7NxILvPc09ohHMmTgL5gd6fE3c4RGeKQZZ18AJbSX4fs/+RuY+khaq0cS
	 EtTj4rlnwZjCkce28exRy1miAfi/dJTQo6Q3HdWgIevEFnEX/SbIj+jnTS8Qzdt8h6bbD
	 0mBgDU81aU552PO/ViwqvyP7OYLb4TPB5fCB4Ook77P12ctghZO13SmIyb9bVDkG5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qo6bvNY/RWuhuhz5bmIMWpywfHBtYu6ReTQYYs8KKFs=;
	b=H2uvPH2IK6VGAssVwMKN7tI2KOHLgkxgsoCaecfHJujVB4gg0dFu+gj+1mzhlFjJaDKt
	 UnibDyQFFPHfBECXdmVElD2OrO14wnJwbtZlNAiczPKd+ThdZfLBWQMhx04CFev3Z7jrY
	 1x8sARRztE9DPtxrsXPpCSksyXz7nl1or3uV0lbnuXk0w8cT8IIJQMRyMnsnG1U3wroC/
	 bCZ/LbzLj0oNjpBqPHSrfOsSihmVeTAGNx4mFfJwdcNmyTJXJfQE635jspqEKvQ067qa3
	 dO4ccCNvI++YH2aQ8bnbJ4Ob1ozI2TpiOKSR5Dy9TwGp7fA+xA/O//xGiWIMRZ72GJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R44SyIkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0707E606A336;
	Wed, 16 Dec 2026 18:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R44SyIkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56EB41F01568;
	Wed, 16 Dec 2026 18:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445540;
	bh=Qo6bvNY/RWuhuhz5bmIMWpywfHBtYu6ReTQYYs8KKFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R44SyIkDnY1bg+ksVhmobu0T6tQ+3TeqsMXBb7X74GzuJX8oIFNMfO4XsvlsF+a1z
	 aGuygfPIcrRkOd864NVXBkLeFZyBZVsTCYNGnucHBlwy+FotZcmojSIl0mrfrahMZC
	 q0Gatc2JV+5FbFz05l+Wg3rWXa8RXqpOQ1spjUdI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?=C5=A0t=C4=9Bp=C3=A1n=20Daleck=C3=BD?= <daleckystepan@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.1 458/540] phy: marvell: a3700-comphy: Guard missing polarity argument
Date: Wed, 16 Dec 2026 15:51:55 +0100
Message-ID: <20261216145258.935879219@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Štěpán Dalecký <daleckystepan@gmail.com>

commit 24314440a82bd2bb66049af4de8f89939a1fd77f upstream.

The Armada 3700 COMPHY binding specifies #phy-cells = <1>, so PHY
references supply only the port argument. However,
mvebu_a3700_comphy_xlate() unconditionally reads args[1] to select TX
and RX polarity inversion. The PHY core does not initialize its
of_phandle_args structure, and the phandle parser fills only the
supplied cells, leaving args[1] uninitialized.

Using the unused cell can program unintended SerDes polarity. On a
Turris MOX with a Peridot switch running OpenWrt with Linux 6.18.54,
the CPU link reports RX CRC errors and fails to pass traffic. The
switch PCS does not record a partner advertisement despite link-up.

Check args_count before reading args[1], leaving polarity inversion
disabled when the second argument was not supplied. This does not
change the binding or introduce a supported two-cell interface.

The same change restores 2500BASE-X communication on the affected
MOX with no CRC errors. Cold boots, reboots and interface down/up
cycles were also tested successfully on Linux 6.18.54.

Fixes: 934337080c6c ("phy: marvell: phy-mvebu-a3700-comphy: Add native kernel implementation")
Cc: stable@vger.kernel.org
Closes: https://github.com/openwrt/openwrt/issues/24069
Assisted-by: LLM
Signed-off-by: Štěpán Dalecký <daleckystepan@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://patch.msgid.link/20261001151939.23658-1-daleckystepan@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
+++ b/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
@@ -1231,8 +1231,8 @@ static struct phy *mvebu_a3700_comphy_xl
 		return ERR_PTR(-EINVAL);
 	}
 
-	lane->invert_tx = args->args[1] & BIT(0);
-	lane->invert_rx = args->args[1] & BIT(1);
+	lane->invert_tx = args->args_count > 1 && (args->args[1] & BIT(0));
+	lane->invert_rx = args->args_count > 1 && (args->args[1] & BIT(1));
 
 	return phy;
 }


