Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868546;
	b=N8f+6dbmZ0eyN/GEO1lcVAlyvLl+yGnrrci00FPMSZOJHEWBvBdgNbCkgBsBaogwUBKr
	 4YgILQ7Bl1DFAP7T5UdWaVZengAqCJHAQFlJCztYSexFA0JUjuAN4sovpGlkxAkgWfZ4T
	 cy4RrdvPpcANOhknHXhSUbme9dfUEItIjxZAMZBUdogxZ8HY2DeNBHHdG79TcqWYUvEER
	 6zuLGlmIK0VDmNFD8SsmgMLzP+bnTBfRtyjBQDBcxWGndlnFp4GPDt+f/ykyF+yfdpmJ9
	 2aVezBqiH1tE6eOoNuviB6fDh8fTuMMvgUBmVTulQQn0r5ZhV+REahu5hppQZ6E8jOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ru/S/pekDBLSW619IpQbaYdO2z7sSlm6WvFWYiod6jE=;
	b=Ky2yxO4nSCxVM3Mz4bVi5tWUe5MC+WnvY+WGGYNggQXDUAc9K1Kt9lYu6nJWtfsdHu8I
	 g5yxd6GPJBaDRgCQ6hliYbaPhz7kml8LJDr9bJw/u+5fWlPhQa2OESP4vTA0FbW9R/bpJ
	 4so4WM7tmFbuGfgejo58HV9uha8ZIZ7H5JpRqmLeh5vXl9E1KXyNjOyGZb9OzXZlSLDyR
	 RhXz1bqVUawsvFedVwuqjWvsJB/Uk6NtPt2ie7NfbJu+9ZfTQ01dhtICFnOxUKPNbM3H6
	 RRe+pbuKv7Gq7kxObT/hv7I2EoRspJSroJ3BH7z5B+XNV58YVrQQHvl84pw4950LPdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SlubAc5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F78E606A31A;
	Mon, 21 Dec 2026 15:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SlubAc5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD01F1F000D9;
	Mon, 21 Dec 2026 15:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868546;
	bh=ru/S/pekDBLSW619IpQbaYdO2z7sSlm6WvFWYiod6jE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SlubAc5DxnUsqItSxofRnmhLNfx0OGSIpPlZpwPXeRa5fDXctDhCObdyzPPgFv0R7
	 Wi9gh6YPej21FjJFXUjlc0K54YBV7CeW+gMCVU6zggsHMv5rksWk22Pqt2kXwcvBYo
	 DnKTQFXgvxuooJK8J3MFOwptrx7RAiC15r5JI2R4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 041/359] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
Date: Mon, 21 Dec 2026 16:49:01 +0100
Message-ID: <20261221155106.968560204@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 9c028d8718fce795bfb9299bb040179a8b135af5 upstream.

IDIO_24_COS_ENABLE uses bits 0 through 3 for rising-edge IRQ enable
and bits 4 through 7 for falling-edge IRQ enable.  COS_ENABLE_RISING
was mistakenly defined as BIT(1) instead of BIT(0), shifting rising
masks onto bits 1 through 4 and colliding with bank 0's falling-edge
enable bit.

Define COS_ENABLE_RISING as BIT(0).

Fixes: 1a200a396617 ("gpio: pcie-idio-24: Migrate to the regmap API")
Closes: https://sashiko.dev/#/bug/linux-edc9fc3f-4844-4c16-94ba-28edaaa120c9
Cc: stable@vger.kernel.org
Acked-by: William Breathitt Gray <wbg@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-10-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-pcie-idio-24.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpio/gpio-pcie-idio-24.c
+++ b/drivers/gpio/gpio-pcie-idio-24.c
@@ -71,7 +71,7 @@
 
 #define CONTROL_REG_OUT_MODE BIT(1)
 
-#define COS_ENABLE_RISING BIT(1)
+#define COS_ENABLE_RISING BIT(0)
 #define COS_ENABLE_FALLING BIT(4)
 #define COS_ENABLE_BOTH (COS_ENABLE_RISING | COS_ENABLE_FALLING)
 


