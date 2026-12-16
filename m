Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436004;
	b=XPko25l7OTMVkEUOmAHWZ4E8Ag8CZ+b7on+D+FPhuiA091CJaNDzZCJpu+yljxISmUby
	 EOJ9Hq+DFYmQE7Gqj1uw5qrLF3bcR4Ng3Zjz2YJ+opdZM1rgotg9VzHLimCitmzIgl3Fz
	 3Vh/30+CJ5CBBsOP8vm/K6bwKT4epdJ/1KCwVGwyVlT78blgJm1V80pJjA02B13E7pZ6d
	 bmJCay0qax0pYsSUix/TK32uV+njM+T8kbfKWGUMe/ZSkXuJ8tI3j8IBMUenhY1PhyKKs
	 87qYp0gwzpNSnQ7/5/SWQa800NjTYzY6NhSzFhDmfKsg007iZ2xltv/UMYtYdGV6LtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T+QZcGV5vIT1Oi81PIDviw11k/gh0fKq2z4dYUa6N/4=;
	b=AGc+i9r4sGsebZi6Q+1yKIwu4lQc494Nc4vxHJpdY6ZNCuzbMP8ODHgR0eHov8XKjs+2
	 GMpogNzQRD3mqxguTiCuVvsbmw4qJI+aUf/b85/oyJwWjGAjoAB056p1IBpJiFTBRbJdK
	 zK/0iCOBl31KNbZcYh0LsEuEIgzdBW1B3VRRLl2shxBgMZS9ffHMz4WSnGKOqXD/hv8H9
	 wfrOpxRSCi0VayPeyJuDp7y5tv2g7AWPDpwnBO5U+bNeEmi3zSnap0FWLbGoHR1LI6ekY
	 kuAJP0SjNHvpLod9erRY0jWIlQluW08whih+j+2gl1RcXBSJWIlAo9bcKBo0GNJ6fbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ECxVuefA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432B7606A31D;
	Wed, 16 Dec 2026 15:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ECxVuefA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970AB1F00936;
	Wed, 16 Dec 2026 15:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436004;
	bh=T+QZcGV5vIT1Oi81PIDviw11k/gh0fKq2z4dYUa6N/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ECxVuefA3Lzeb2+N2Vq8+AzJGpExvL/ph3/UVcVCHa9G5Vs1qaBOKSajJXexCZPPL
	 1H8uGJe1IggwAWu92yZrMgLPPVKZZs+RFHfNICS27bKEjWFkbJJaSPcKQ507lNX2cY
	 rWPXT8gSVEYulG8cjRj8/twFtq81IdORWGH7OK1g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Howell <howels@allthatwemight.be>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 0863/1124] i2c: rtl9300: set sda_num before registering adapters
Date: Wed, 16 Dec 2026 15:50:04 +0100
Message-ID: <20261216145404.456781704@linuxfoundation.org>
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

From: Stephen Howell <howels@allthatwemight.be>

commit 956c5bf1c83eb222b603187cf5ded87215db7cf5 upstream.

rtl9300_i2c_probe() sets i2c->sda_num to 0xff after
devm_i2c_add_adapter(). Registering an adapter probes the client drivers
that are already registered, so their first transfers run before the
assignment. sda_num is still 0 from the zeroed allocation at that point.

For a client on SDA 0, rtl9300_i2c_config_chan() sees
i2c->sda_num == chan->sda_num and returns before it programs the clock,
the SDA and SCL selection and the SDA output selection. The controller
stays unconfigured and the transfer fails with -EIO.

Observed on an RTL9311 board with a built-in pca953x expander on SDA 0.
Its first transfer failed with -EIO, and the expander stayed unbound
until it was bound again from userspace.

Set sda_num to 0xff at allocation and drop the later assignment. No
other code relies on the value before the adapters are registered.

Fixes: c366be720235 ("i2c: Add driver for the RTL9300 I2C controller")
Signed-off-by: Stephen Howell <howels@allthatwemight.be>
Cc: <stable@vger.kernel.org> # v6.13+
Reviewed-by: Chris Packham <chris.packham@alliedtelesis.co.nz>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/CAFfD0u3qvKpSntMzhLqs-K9ppoUbFNkxG1gVUX8NBqYvpvpv8g@mail.gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-rtl9300.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -478,6 +478,12 @@ static int rtl9300_i2c_probe(struct plat
 	if (!i2c)
 		return -ENOMEM;
 
+	/*
+	 * No channel is configured yet. Adapter registration probes the client
+	 * drivers, and their first transfers must configure the controller.
+	 */
+	i2c->sda_num = 0xff;
+
 	i2c->regmap = syscon_node_to_regmap(dev->parent->of_node);
 	if (IS_ERR(i2c->regmap))
 		return PTR_ERR(i2c->regmap);
@@ -549,7 +555,6 @@ static int rtl9300_i2c_probe(struct plat
 		if (ret)
 			return ret;
 	}
-	i2c->sda_num = 0xff;
 
 	ret = drv_data->misc_init(i2c);
 	if (ret)


