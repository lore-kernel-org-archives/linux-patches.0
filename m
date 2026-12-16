Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433212;
	b=TJs9EvHnXqX6cOAR/tCwfYBShumo3MpJjiywVBtxgx+enrTXYGPhY1eAXEaZeWrMrg00
	 hZpnY42iisd6PY2mGRgvb+czIKniUVlb94J1OsH2e2pwbfrzk2xIPu3LpXlQYQGRJAQL4
	 gDMTGeoaSm9lGtHfj0yHF+tuH2R0P5SEIctSLJcbSvVPqTdps5zSUaeptgg3Kw8ZkNvfO
	 ja1NGIFqirF1TUcHWqoGWLjDnLBURQ/khJWafG79ugJj3wIQdlfu6VUYfuawCeNYOu9iH
	 6n9dwDhxWdDn42fNBsr5E2AX/oXF/SI7FoAJk4xOchatuaFvpmC+Vb0Q9WxPJq2YUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5lacO4XgaCT4a73imcg0ozrPAb5Y83Bi0Sgs9sE4QrM=;
	b=Y7gKe/GPf88pa1vpMMejG7W+bCyt/UHgtqR70kder3SWBZ6EOSsUcLSJRgM/DWoHMYco
	 nXcyPrw7Bnk7BnWcJhl4jjP98XPMa9hLN+Ul7yUQfggDb1ZyHarK8ehGL4hRCNFUjVt81
	 KSzRBrzLm4u7F4s/lt5aTqwZFEjEi01VENoKOUF9vsJBCWNh7XofDceLivZZFyxFqgWOQ
	 TQBPo4YsMDS64s0WaBMVIR93jy3D4KIgT42VI0SRjHlPadfYBQ4/1OvZByYGCAJa6+3t1
	 QkOCrVQQ52yV1hQFi8k6jDEorol2rhCmFpxDi2jWknvt8bxxwzwiRBWYOzEDyGxodSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hWiOLvGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63759606A33B;
	Wed, 16 Dec 2026 15:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hWiOLvGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B522F1F01572;
	Wed, 16 Dec 2026 15:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433212;
	bh=5lacO4XgaCT4a73imcg0ozrPAb5Y83Bi0Sgs9sE4QrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hWiOLvGojHzvOr4bKzbWt9F31FQMrL0/kUbyyD7KZGoLuE6RA5aJ7E7Pe0l4l9iDB
	 ZHZHORfYyx8gvJyBMlV2MX9xnr4FGnrCyIq8aLyWXMNXjwzJ52ueSBYecFTSjyFoOC
	 sTA1G7kcXA4YASNzHFapePfdreDQROSu+TrRXUSw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0125/1124] net: pse-pd: tps23881: Fix FOLDBACK register access width
Date: Wed, 16 Dec 2026 15:37:46 +0100
Message-ID: <20261216145345.735563712@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

[ Upstream commit 6112b393442dd7ed81e32050d4d7c7a4d0a0012d ]

The register map is configured for 16-bit accesses, but the FOLDBACK
register was read and written with 8-bit accesses. All other registers
use 16-bit accesses, except for the accesses done during firmware
loading and boot configuration.

Fix the FOLDBACK register access to use 16-bit reads and writes as
well.

Without this fix, setting power limit on ports 4 to 7 may not work
properly.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Fixes: 7f076ce3f1733 ("net: pse-pd: tps23881: Add support for power limit and measurement features")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-200958a2-c64a-48bf-b1f6-1584a6f2b35d
Link: https://patch.msgid.link/20261203144455.473477-1-kory.maincent@bootlin.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/pse-pd/tps23881.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index ac9a7687fa2cd..e2c74e6afb1af 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -167,7 +167,7 @@ static int tps23881_pi_enable_manual_pol(struct tps23881_priv *priv, int id)
 	u8 chan;
 	u16 val;
 
-	ret = i2c_smbus_read_byte_data(client, TPS23881_REG_FOLDBACK);
+	ret = i2c_smbus_read_word_data(client, TPS23881_REG_FOLDBACK);
 	if (ret < 0)
 		return ret;
 
@@ -177,7 +177,7 @@ static int tps23881_pi_enable_manual_pol(struct tps23881_priv *priv, int id)
 	 */
 	chan = priv->port[id].chan[0];
 	val = tps23881_set_val(ret, chan, 0, BIT(chan % 4), BIT(chan % 4));
-	return i2c_smbus_write_byte_data(client, TPS23881_REG_FOLDBACK, val);
+	return i2c_smbus_write_word_data(client, TPS23881_REG_FOLDBACK, val);
 }
 
 static int tps23881_pi_enable(struct pse_controller_dev *pcdev, int id)
-- 
2.53.0



