Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435890;
	b=qcGJe5sWvRO6KoB/4BVBjfKn3VYpqR81rkFwRosw0wk1PmQPsaqgvZEhmlU0E4+RVshN
	 xioJ1ykoMsE9GY9F/T1I8TBQzZmT86q70pEAPHm9yxTvkAgjz6FWuB3JsivWowf1VIuqx
	 kDNPQTkZPBcEUL0f9qnw3QHToL2O6hHW6pcNblw9HWOPmOczgpFyWhdsIU2cTj+//IM4Q
	 FftZLlf8fUga26PXBq2NesHOgRPZWghdCd0dZocPXC1Dd09p6S1eiXqrcL0GMXVgmoSpz
	 vWymaDTY4Ssepaf7kZADhFpc1oMGj6e1rSEhW/Ygnl1kgRsKpVFqrogP/UxgK35W39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QJs5W2+o27vs1Z1YoTN/41dTw0s0qYLok+kZ7YGGSWA=;
	b=W2svWt7YrJcXrhMSxp+87BcNhP6krKmgcKeMKg4o2dMKIPQiARjtLtpBVytZGOS1Vfbo
	 0htyJl/eP+aPENp650pLX8hH8+yDH1PIWbDVBvAU07qPLShd2AnnfXMw3BpYvLTj3Qwfo
	 up7w/TNsCySyqRt9aPV0s37hiC0kYnYGnHhWiBpznySucLbrIU0eKpN48CEp5Wpu3XH/B
	 mEWmXqvV8hDONZz8QGqUrFlKdVnyeXmomPaZstQNOVWRr51LhbuapOf6Hwp6YKKbhPB5w
	 dJ5J6xPbHMg6+sllV1Yhqyw7CCrXJEH/FkSf+B2T5x95Dfn8Ue9PMEmJdNxpINVRWsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OLmGHXaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E17606A31D;
	Wed, 16 Dec 2026 15:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OLmGHXaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDCB1F00936;
	Wed, 16 Dec 2026 15:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435890;
	bh=QJs5W2+o27vs1Z1YoTN/41dTw0s0qYLok+kZ7YGGSWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OLmGHXaRUu2+iy/e/jvz2fgaQR78z0Tz915EsDpheS55UiOL2o9pSxxjArjNNx4w9
	 IWZImQIY5flPzMAIleqFcNZtIc52G9qoKEc1pImNUSRdwErmC7WJvJQHpLq7C2/o8j
	 abxulJQ6RMCogKg1qfjQkJBlDhXP11Prxw/ogID4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?=C5=A0t=C4=9Bp=C3=A1n=20Daleck=C3=BD?= <daleckystepan@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 7.3 0822/1124] phy: marvell: a3700-comphy: Guard missing polarity argument
Date: Wed, 16 Dec 2026 15:49:23 +0100
Message-ID: <20261216145403.419567681@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1232,8 +1232,8 @@ static struct phy *mvebu_a3700_comphy_xl
 		return ERR_PTR(-EINVAL);
 	}
 
-	lane->invert_tx = args->args[1] & BIT(0);
-	lane->invert_rx = args->args[1] & BIT(1);
+	lane->invert_tx = args->args_count > 1 && (args->args[1] & BIT(0));
+	lane->invert_rx = args->args_count > 1 && (args->args[1] & BIT(1));
 
 	return phy;
 }


