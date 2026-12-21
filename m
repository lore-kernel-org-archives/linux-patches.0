Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869540;
	b=JaRhuaucyY/040BQTnKzeTzip2RHdieg9Bz38BHau4r2xChHXZlfkdkZy6D6T+x/2buO
	 0Stw8Lky/GVhGZDIxHl6pc4pNCwWpPLx+Nm5nJRUxnM24hxOscZireBXsvF9j2+V9+M1J
	 tCY4hmfjvSokkGqivQPRfvD9if4ArGOsXhWi1WFBdaOS+69HyuFhw64inx1Y31oY+9AZe
	 Gov1l/XJGRdjdoMBbdtddGZYik5MYZ6Awm/RPQ0FnL6euc/g/FNFIeS/cZpMAv0BF99uw
	 d7QNU5HRanLGhAxUP3aMQQE2YD7lf7WosNqkFFXJfVS1Lcz9hQ2IZR1r/amluxlXJ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9EGy/X68dc1q9/HsEbPXs0fRWIxuORvfw5gg/S6E7QU=;
	b=J+82F+L/r5ovkF/xIjtf2/F2BuHUOPMBucv0ULhJsjDqSLvDUz+MuFhkZLi2Lqmlyuyu
	 LRMY+m5d2TBmHkvniezVvSyP9nD0+cXIeehTVOdNHqWz5xDimkM6Zffp2O5W5LfwI6Uvn
	 Y826c4sOHzVpdqEzWd5z9yt0vYF8Nhyz8gYT7JqiIkCkj+rgRe+FsFtAeCJAaWv+bfktM
	 fvku8EB8FAYo3W1G5ixuGmNrd/GDXli4+/NMuHjjaygd/5xbbFOQ2boYDJp1Z5GXIive1
	 RG0o3yCwPMr90lvWOdttOydGZ3nU04Et2d2e2SLw/IkCTIDzF3zklcttQqi04B7aisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FeqRJMNo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE263606A31A;
	Mon, 21 Dec 2026 16:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FeqRJMNo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DCFF1F000D9;
	Mon, 21 Dec 2026 16:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869540;
	bh=9EGy/X68dc1q9/HsEbPXs0fRWIxuORvfw5gg/S6E7QU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FeqRJMNoj70DfHWxgTZXptIoh/LOoQznl6p6CWsRegE5jVlTg43CCSlLrN8/3VFQB
	 NesYp/Fqg+AYxLxckdkHg4E+ilpjgAId1xDagjiIAO8/WnTLpFc5jsxwzo1QpZmYWR
	 amj8sOfD5wOc9x5b2Rfhh5YnMr6W7e6CA+UJSgfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sanman Pradhan <psanman@juniper.net>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 075/336] i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()
Date: Mon, 21 Dec 2026 16:50:16 +0100
Message-ID: <20261221155105.073147091@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Sanman Pradhan <psanman@juniper.net>

commit 95b79af127deacc0ab70a0993375bdce71e030fd upstream.

pca954x_cleanup() disabled the regulator supply before removing the
child mux adapters via i2c_mux_del_adapters().  Removing a child adapter
runs the teardown of the devices behind that channel, and such teardown
may issue I2C transfers through the mux.  For example, the lm75 driver
registers a devm action that restores the chip's original configuration
with regmap_write() on removal.  Those transfers require the mux to
still be powered.

Remove the child adapters first, then tear down the IRQ domain, and
disable the regulator supply last so the device stays powered while its
children are removed.

Fixes: 6c30ac917a46 ("i2c: muxes: pca954x: Add regulator support")
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Cc: <stable@vger.kernel.org> # v6.6+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20260903234410.1896930-2-sanman.pradhan@hpe.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/muxes/i2c-mux-pca954x.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -466,7 +466,7 @@ static void pca954x_cleanup(struct i2c_m
 	struct pca954x *data = i2c_mux_priv(muxc);
 	int c, irq;
 
-	regulator_disable(data->supply);
+	i2c_mux_del_adapters(muxc);
 
 	if (data->irq) {
 		for (c = 0; c < data->chip->nchans; c++) {
@@ -475,7 +475,8 @@ static void pca954x_cleanup(struct i2c_m
 		}
 		irq_domain_remove(data->irq);
 	}
-	i2c_mux_del_adapters(muxc);
+
+	regulator_disable(data->supply);
 }
 
 static int pca954x_init(struct i2c_client *client, struct pca954x *data)


