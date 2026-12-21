Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868946;
	b=Pu87ShwesGbYgqNQiqdUkM8kV3KlZE9eRxj57TpyY93t5SE1uoFV+YF1eJ2RiEHBRFYw
	 eQ83oNTTTVJwe29d/QWSeCMHEId4gy+gt1DDra0yV4W0pckLigHsqQ3ekGnRtDMFWhYz3
	 +vZ0OlqpKbUalH2TQxeesQZh9EbND17vuTVrWkzXt4BXfz4LvxWfg2JDz1iP+8KoPhaon
	 aa21ZKfXCPp1iLviKfGSXraeAq6ogDtffIi0VuwwSTS9MZLP1tQeRmRwVzVW+/NWk9ikQ
	 PP6zY8M4kYE1lgkMlEHYpqSx+fEmBWsK6mCOx14G1nNlanDDCVKv2XNEkyXb6bgMhSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1T1wJKH48nSek3QHLmJd9Ons7px5xLssujgvBVZlybE=;
	b=388922HPo4EvgwxzqOBXMK9YliQffy2T+FmoVT8wsZ7KnR1bb6fx8dWolVL55IkBWLC3
	 4WGYLy4lTCScZYtbhwRhT3KrsMmCsySZUKbmg62tfvIIFDDwIw5fS2POLhg8RacTNSwiM
	 duvH0Y+LmxXwQ6ZVzsEtpgw9Iw892tb/KhGCNK23th6JQp7iCFKlEie5RilfXz17ZWCeL
	 g2XJhNA3isJiMa9NEp2mT14oGq5EB+ORxNP/74lBbsRErV0WiZAzWa8fKl75wbjo1CcqI
	 59SGLCk2yWqNCqdwlZ6j8ZRLLhbvIuLfdWNhBvvtP9c+y/90bt4apJJ91gQbWw2n9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jjFzMDJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5033E606A31A;
	Mon, 21 Dec 2026 16:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jjFzMDJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F411F000D9;
	Mon, 21 Dec 2026 16:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868946;
	bh=1T1wJKH48nSek3QHLmJd9Ons7px5xLssujgvBVZlybE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jjFzMDJ3rUKs0QG/UrW+5zlk9/yhcNqAKHoBNTXLBYC+w1ugqrzzff9vhzC/yb9Mr
	 RgIqiMEY4wSEAAxKcWIm15f8qeWGa961fEhXnem8BiWjou70sonY4/2x7oXBzwbFGx
	 mm52SozNUWQ09zAcqlQCGO1vtbA4DUknzNL1q0uM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Javier Martinez Canillas <javierm@redhat.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>
Subject: [PATCH 7.3 173/359] drm/bridge: ite-it66121: fix silent probe regression due to reset timing
Date: Mon, 21 Dec 2026 16:51:13 +0100
Message-ID: <20261221155110.090196530@linuxfoundation.org>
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

From: Luca Ceresoli <luca.ceresoli@bootlin.com>

commit 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135 upstream.

Commit e02b5262fd28 ("drm/bridge: it66121: acquire reset GPIO in probe")
rightfully added code to make the reset pin really work instead of being a
no-op, but that change introduced a regression making probe fail most of
the times, at least on some hardware.

On a BeagleBone Black rev.D the IT66122 silently fails probing >90% of the
times. This is because:

 1. the regmap_read() calls just after it66121_hw_reset() to read the ID
    registers fail
 2. there is no error checking for these regmap_read(), execution
    continues silently
 3. this results in not matching any of the IDs from it66xx_chip_info
 4. and this results in silently returning -ENODEV

Empirical tests showed a small delay after de-asserting reset fixes
probing. Likely the device needs some ramp-up time after reset. No such
requirement is mentioned in the docs I could find, so the amount of delay
was chosen by testing: 10 ms worked in 100% of 25 test runs, so setting a
20 ms delay should provide a safe margin.

Fixes: e02b5262fd28 ("drm/bridge: it66121: acquire reset GPIO in probe")
Cc: stable@vger.kernel.org
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Link: https://patch.msgid.link/20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/bridge/ite-it66121.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/bridge/ite-it66121.c
+++ b/drivers/gpu/drm/bridge/ite-it66121.c
@@ -356,6 +356,8 @@ static void it66121_hw_reset(struct it66
 	gpiod_set_value(ctx->gpio_reset, 1);
 	msleep(20);
 	gpiod_set_value(ctx->gpio_reset, 0);
+	/* Post-reset delay not specified, value found by testing */
+	msleep(20);
 }
 
 static inline int it66121_preamble_ddc(struct it66121_ctx *ctx)


