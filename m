Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441449;
	b=Y9PXDycBRM+YrW9UHc8QfuF25hfaMTSVlTMwKvjfDIZ1mY84rAJp5OawpB8rgwi2lGdH
	 lnzSCjpEWRafo51q9LW3M1DkrhbfVapT5FNXT8VQpUMSoo/V0UbOnSkiU+lev/E2l+g1k
	 MndpmwuuzQTCllKwwhnVhYjO+O8IC/KGvf22XHR+kZhR9CoGomr0pBoD6rElCO70DrJmI
	 AzJ7YjZdXyy/8zelV4Pq2QJWAZfgc/d3xOhWrpLXRZSr/7U5yHbFHeaeguSJRNKu0HDBf
	 uQLQ32EBMHHgpWZBs+9tMQxjdI1XJqMdLmE1wHOxFTIYAZQPB0xiyLlqAJiD2/cdUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kdDcWCMSBWBRZiyfssF7lvHI8Me//dX9wxomdRHKr+s=;
	b=hlFJp4VYd52M1daKsuUybxIGGUITeos6myBALas9Nn0n3t7QkdTpmhQ2PICmIMfxvjN4
	 1ypw9o5urLxKAfEh4zhBm077dDGkt3ZSMHdcX+utXXDlNitGgz721m834dH1vmkZRJeY0
	 D8Ui2dORtyOZr/tLZNgIKezDj+kHCdIHiuHxW6az4N+mWDC8n6P1oQSxt4xAmWpWpXxtb
	 04w/Xp0Gqz1boeGUTdR40oR7aRDqoClfrdGIdoHqW84uanoLDLZ57W4zFuA5NEtAJcRFd
	 BdAkbaTMzpYZ07LUdN5AZP573/ICz0ri1StH2ZkDdY9DZ/GUSdwkek+8DEw8lsv1a6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X+hN4wtl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC5D606A31D;
	Wed, 16 Dec 2026 17:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X+hN4wtl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D413C1F01562;
	Wed, 16 Dec 2026 17:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441449;
	bh=kdDcWCMSBWBRZiyfssF7lvHI8Me//dX9wxomdRHKr+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X+hN4wtlnqLeFUuyeinFmYvGKs8cubC77BrQJoGoKFDNfeIyFhGsIEtpoBU0+uyHN
	 KuQG2zYieQTuCI+Uv21XvxTA0DVzPn0M1z4raKlaezLwhcfxw+VEPFiZ4GmbghfOfg
	 xELMl/FK1UgoGCQ05SkmUJ+w7IXpodx7HnEM2djk=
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
Subject: [PATCH 6.12 390/747] can: flexcan: Fix probing for m68k/coldfire
Date: Wed, 16 Dec 2026 15:47:40 +0100
Message-ID: <20261216145316.558068602@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2073,10 +2073,9 @@ MODULE_DEVICE_TABLE(of, flexcan_of_match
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
 
@@ -2138,6 +2137,15 @@ static int flexcan_probe(struct platform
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


