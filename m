Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869443;
	b=h8DEwzV2gFI0UUZQJkuSv4yDwbULfwjwVxPLyvoDhl2kKmJBn1xxydK/G3UQK7qHGal1
	 /A3pHIzi6vptJxzlx6WWI44U7md57tD1NCnt+8xTkprF/Jf+B17hQXRGktY4OtyE1zCiA
	 /2lFli5eHeGPBNpTllKieTFIw9W3R0Uby5UdJa60VhnOgypqfQaUpn6qnbCPHHs5j36Rn
	 lkZt/saw19vUa3wWB9C2HXxSZByKYrhOOfU4uDdKXX1ZlbVw8UPMK60A4ftDryRLNlYBC
	 DomfeekwEjnzV5pcET+mWG9tNXkNrOHub1eE2/48DiY8bw5y6Zf8Tz9mH957kQwa3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yAJSGuVi4bDafSwtd6JUa7eXxvX/HsKTH/ml8OUGD1w=;
	b=l5U8uqAPdbOlpj0lLEcZBiYiKKczXYNtdDnN4t7ixZaWlYFKBtt18bjIH3qTngjScs7Y
	 GpM0eLG/c41hiMZc0fZvkXhW0JUz61Pn2lh11iS2IqeTx7pj8lScX4FsGRkkegHGU8ndi
	 0JhgSi57acXNtNS5c+KwVDU9v+hYOF6e1De+qTeiUwspAscF30H2RdrqV0xDD0R4PXuDa
	 gV6EiDP//4BeiGkGUJI0A9iv5QiYn8a+qF3eU/EV0TZLzbHePeq9+WuqiszUesNhEmq7a
	 qPjexFIyK6u9L7gUSn14HtmyIRkYvfL/3pnUZTZEpjvJchWOhnCt0N0oUsOYejOefIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFxCBAvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F103D606A334;
	Mon, 21 Dec 2026 16:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFxCBAvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7991F000DA;
	Mon, 21 Dec 2026 16:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869442;
	bh=yAJSGuVi4bDafSwtd6JUa7eXxvX/HsKTH/ml8OUGD1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YFxCBAvxSkPBiLhShiu1gdmdurQ4HDPOXNemkhcuUkE8XstLCVqLbPrXJd0aIwYcV
	 5HUoX/ZmRq2H5GU3cxQrAbeJu7+bEuoJCYGx91tYkrCiBLKj3b65Nqc01z9kjSCnTQ
	 tHdMyMLYxo5EOuRwCkYsiPlE03D//slMwmcVqGH4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Minase Ray <nemu1.2500.o.o@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 039/336] hwmon: (max6639) Fix NULL pointer dereference in suspend/resume
Date: Mon, 21 Dec 2026 16:49:40 +0100
Message-ID: <20261221155104.234611862@linuxfoundation.org>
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

From: Minase Ray <nemu1.2500.o.o@gmail.com>

commit 4ed2256743af12f2f2912ab38e633c01078889ac upstream.

The suspend and resume callbacks get their data from the driver data of
the I2C client, but the driver never sets it. Registering the hwmon
device only sets the driver data of the hwmon class device. Both
callbacks therefore dereference a NULL pointer.

Set the client data in probe.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.
The Sashiko AI review had reported the same problem before.

Fixes: 4e2271ea2751 ("hwmon: (max6639) Add regulator support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260905134840.424E51F00A3D@smtp.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
Link: https://patch.msgid.link/20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/max6639.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -726,6 +726,8 @@ static int max6639_probe(struct i2c_clie
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->regmap = devm_regmap_init_i2c(client, &max6639_regmap_config);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev,


