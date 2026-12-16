Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438742;
	b=b44kxZ1GXxTyoT0MMsErC3IHVtSl+RJTNLS/glfcawKImgHozgLROr9TIRS6EzqSE8rw
	 rMMlMUYKa8AIod3YXl/w4uPz9SG44CgRk6VDPVeLeUOK+qqXpP7S8qgg5MyAxh4K3UFeh
	 tC19V3SwXLxo9HPsB2nlbDRww3tTn25EBzwK3wH5IBFCpMIfs/Sxu0XLf6VL3EPE+/83g
	 1Vhr/qd3zKV5IT6EdUNK57EkP0b0J00f9eiHSP0DGiUFrEo+zFylCPGLfjc+rJl8kqbq8
	 qYxUzpRLNuzc+xEOHKRcUzpIBACTbp0jp93U8LkojwRUxK8701rK9I2HY9sgdXI91rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g2IJ7/xHjPwWPR++I29rf+g/ApekWPD+UC6BLOCvjGA=;
	b=fKTxQ0u3u7qROfDwYsuxE6IUPCHe0K2+nNRVhbLFcjKrOiESOuMogNaWsTFo/6L094ES
	 jFezv49ftXI0e94rDVg4QVNmhSYi3ZbFxWjYnj93YpmTsHfmILlwNKtPIUy95LzI1B08/
	 WjaI7nZWiwMnIDzQqXKu2pnYiR09NdAnct13clnffp4gGzuh27aQYaEeGwCIxJwGrnG96
	 vJQLBazWihwcyXom2zWy/ScbcxTZ03ThEFygbEoi1WgTk5Qs94IvtwMpKZ+7Yunla8nvY
	 TnzCQJNmoJGNYSXqlMr2LAg4xEE+3vMl21RzqvL7s2UFnqtbrL5F+H2KsqT8+pmWcEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XLZaeuzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6958E606A31D;
	Wed, 16 Dec 2026 16:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XLZaeuzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE18F1F00936;
	Wed, 16 Dec 2026 16:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438742;
	bh=g2IJ7/xHjPwWPR++I29rf+g/ApekWPD+UC6BLOCvjGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XLZaeuzSM4sgTSE4N35txHe/j/gWrS/q6PAERF1wEApjHw6/zv26TjgQOaghBe90R
	 4mC0eG7xXKGVgAcZP2vFzMWbJVRxK2Ver2bv6D3szj1ila39uLS4mU0MEcOwc4gjpf
	 l4hXeUMFSupMfhP97aWnRcg0zwkau7GDTG6BMfNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Haberlander <markus.haberlander@rosenberger.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 451/986] hwmon: (cgbc-hwmon) Add module alias
Date: Wed, 16 Dec 2026 15:45:10 +0100
Message-ID: <20261216145339.904183004@linuxfoundation.org>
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

From: Markus Haberlander <markus.haberlander@rosenberger.com>

commit 9c0710316e503275ca4ceb67d1cbfe2d1924f1e8 upstream.

The board controller's core driver adds the hwmon cell as platform
device "cgbc-hwmon", but the driver declares no matching module alias.
Built as a module, it is therefore not loaded automatically, unlike the
GPIO, I2C and backlight drivers, and the sensors stay missing until it
is loaded by hand.

Tested on a conga-PA7: with the alias, the driver loads at boot.

The patch and this changelog were drafted with the help of Claude
Opus 5.5 and reviewed and tested by me.

Fixes: 08ebc9def79f ("hwmon: Add Congatec Board Controller monitoring driver")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
Link: https://patch.msgid.link/20261123-cgbc-hwmon-alias-v1-1-3054681f984a@rosenberger.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/cgbc-hwmon.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/hwmon/cgbc-hwmon.c
+++ b/drivers/hwmon/cgbc-hwmon.c
@@ -336,3 +336,4 @@ module_platform_driver(cgbc_hwmon_driver
 MODULE_AUTHOR("Thomas Richard <thomas.richard@bootlin.com>");
 MODULE_DESCRIPTION("Congatec Board Controller Hardware Monitoring Driver");
 MODULE_LICENSE("GPL");
+MODULE_ALIAS("platform:cgbc-hwmon");


