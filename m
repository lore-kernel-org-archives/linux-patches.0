Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439534;
	b=Ya4yQyeZKCnOAZRAhDdG/hedOMLDB1IKmhZZSWHLlI15/yUBFcOwopwnCawo1bMVB78u
	 26eGIqgWJh/Sql4ZhL3ziVcqqM0wNMubLbaxg+6PLWbfDxRdCdymklkqC/Q15bvrDEiJ0
	 2qR2lRpwGbFeI+ceXASDbak0BLbgEwwGwyqi1gQz8dtNgfsmyygUmIPxScDNLULKxRDa7
	 L+EVAvUH6ph0mKFhkvtTg+vVBDVh4qpCxtdYY0554jEUb4QN6hHJnDJJ8/jgsjSOaNCUu
	 9S7P5gYXMoI+yc4y3rsyqwBNCt/BJp0bp6XtDPBrE9FJGj4gTWrL58c7TYwMaymwNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Q3BBVnuzX2JXI2qRHtNuvJ7F9AfPi1c4iOmS7r9DSg=;
	b=H4OZhMTq1h4us0dwmRBIx1xFYYpa07tzTtIqYOtZcjThcnvdNJUhCzdgS1z3IV+N3HoC
	 pbE95Nkke8yV3NuwmTLmCT2FRi1FT8TPS1Mkko/+F3sJu/kjA/GvTrl2QglM8e8MrMPC8
	 Czim5cibruHSRuMlR7EpZtq3VXo2OblBQpgypLYdIS1BWzjNU3OORp7fnGAtJ5TSUSEV0
	 pMz83KV1dZ2MwBcx+Isb8Zb4rC8eMIwgFjljsEwzRcvaHarng+OOtNhrNy+Y8gRJUy3sp
	 zyR97ZtYn+Ize+oUHzsZOINLSU+RSNArBI9WvP4cYYagBrlpaLWytjEp7ZTBiAFWQ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnLkk2f+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D89606A326;
	Wed, 16 Dec 2026 16:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnLkk2f+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDE0C1F00936;
	Wed, 16 Dec 2026 16:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439534;
	bh=+Q3BBVnuzX2JXI2qRHtNuvJ7F9AfPi1c4iOmS7r9DSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UnLkk2f+28nQ1Ks62+kLLRQ0tkVqH42HXOUDirUrNQZw393ScQaVxGAfOhT6jUHiH
	 v/kJSn13qigQ1pCFHHI48Ah3nOiFqUK/2Gq0O5dLVJtGFcoD/WQngkh05uwCVCIvoR
	 CrcW+t3ptFuw2C+7EBqltsTmyD6S/i93If3MkWA0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Howell <howels@allthatwemight.be>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 732/986] i2c: rtl9300: set sda_num before registering adapters
Date: Wed, 16 Dec 2026 15:49:51 +0100
Message-ID: <20261216145346.464042032@linuxfoundation.org>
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
@@ -381,6 +381,12 @@ static int rtl9300_i2c_probe(struct plat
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
@@ -457,7 +463,6 @@ static int rtl9300_i2c_probe(struct plat
 		if (ret)
 			return ret;
 	}
-	i2c->sda_num = 0xff;
 
 	/* only use standard read format */
 	ret = regmap_field_write(i2c->fields[F_RD_MODE], 0);


