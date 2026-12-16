Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438767;
	b=FTCvb8AP0Bo0eb5sdxYPEgehbuN4ygtp6/CYMMdw8BtHHA814VYE17OPPHLNn+GeQsPB
	 Dx+OqE7JIGEiyfEh3JjfWtXABHIgkyL+zqkwAyNm3p1JRNoQ1kOLzoFEP/Md8Rhdq+xbI
	 +a8EzbfILguw6UdIHJNNUQrXH0kaptVFHifOznjHRreFHUV3EDjviW/8SQafe0LbauKmB
	 Wu32C8TAXAggKWRkw6u1K942/NC5U7awkgsbZlxcl8SjSNBS8O4Av/9gWQ5rhcXusoFks
	 HXoLOCT8NgY4Gea6mHfYT3Bi49ecaCSN8F4+QPKjC201S/Y1hMcJgQEGexPYrN4mjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J6c2KmIHQWORETJzcYq/u2LIJGeWfhXtkjWapDT7qYo=;
	b=J9H4nSJQ9KHmzeqZEHOhg0kwXOtMT1JqYtahBQ/Jiz70mhXsq9wTz2ZLoNqOAWU5seof
	 nrE8YfWvXQIJLlrAC8epXaqyO33rhBhsUxn933sVA9YtFIokUvWelgJsUnNs1rGOvCepG
	 EJ6B/9b0u0HCA7P6IUbpQsLX/THNRx00/qfWZIqR9akdbEMPc2IFgKsQN6nqL8mvwfZxF
	 DgmkDwmKiOtj2xUjSbZSgThsFl/7SCyLbRQKDzaBMqsGDO42S1F6RhaU9gVa51U/G8a4w
	 KNZu7BRvLNYvwe+yZPg7J2GWYg+h4yv8c2dDXWRwqp5Dtj/M5nbw4E24rkw8ZXVIBog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cjYDsPiF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EA4606A31D;
	Wed, 16 Dec 2026 16:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cjYDsPiF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8951F00936;
	Wed, 16 Dec 2026 16:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438767;
	bh=J6c2KmIHQWORETJzcYq/u2LIJGeWfhXtkjWapDT7qYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cjYDsPiFiMSgA318DBcTPVU2MgdOqrarFoUVQ51s/F+g8BBGWXM64QHuCco7SKQki
	 ncWcm90oa4BSZ+ZTbZYXjhWQmB5vk098WCtMJZZlVQyI0707A495bqtMqOfhyFx1u1
	 hzDJx8yqWXUxXdFLZF160e8r0KsMp5AawETHHHvg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20 ?= <u.kleine-koenig@baylibre.com>,
	Vincent Mailhol <mailhol@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>
Subject: [PATCH 6.18 433/986] can: flexcan: Fix probing for m68k/coldfire
Date: Wed, 16 Dec 2026 15:44:52 +0100
Message-ID: <20261216145339.495103712@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>

commit 8691992932377570ec79cbeb2ce5f24748bfe698 upstream.

When determining the device details was reworked in commit 5e6c3454b405
("net: can: Use device_get_match_data()") there was no replacement for
the previous handling of non-of instantiated devices via the device's
id_entry which then results in a NULL pointer exception. The only
in-tree provider of such a device is arch/m68k/coldfire/device.c.

Given the id_table only contains a single entry just hardcode the result
of `platform_get_device_id(pdev)->driver_data` and drop the unused
assignment to .driver_data from the table.

While touching the id table, drop the unusual comma after the terminator
entry.

Fixes: 5e6c3454b405 ("net: can: Use device_get_match_data()")
Cc: stable@vger.kernel.org
Signed-off-by: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
Link: https://patch.msgid.link/20260618140147.142489-2-u.kleine-koenig@baylibre.com
Cc: Vincent Mailhol <mailhol@kernel.org>
Cc: Rob Herring <robh@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/flexcan/flexcan-core.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -2078,10 +2078,9 @@ MODULE_DEVICE_TABLE(of, flexcan_of_match
 static const struct platform_device_id flexcan_id_table[] = {
 	{
 		.name = "flexcan-mcf5441x",
-		.driver_data = (kernel_ulong_t)&fsl_mcf5441x_devtype_data,
 	}, {
 		/* sentinel */
-	},
+	}
 };
 MODULE_DEVICE_TABLE(platform, flexcan_id_table);
 
@@ -2149,6 +2148,15 @@ static int flexcan_probe(struct platform
 		return PTR_ERR(regs);
 
 	devtype_data = device_get_match_data(&pdev->dev);
+	if (!devtype_data)
+		/*
+		 * If the device was instantiated via the traditional platform
+		 * mechanisms (i.e. not by device tree), device_get_match_data()
+		 * returns NULL. The only remaining such device is mcf_flexcan0
+		 * (defined in arch/m68k/coldfire/device.c). Pick the right
+		 * device type for that.
+		 */
+		devtype_data = &fsl_mcf5441x_devtype_data;
 
 	if ((devtype_data->quirks & FLEXCAN_QUIRK_SUPPORT_FD) &&
 	    !((devtype_data->quirks &


