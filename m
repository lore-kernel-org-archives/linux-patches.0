Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434989;
	b=p/vFgAErD06CasLFXjEi945kriY8UCooYM4X7Hj9/bZ81c8EKGR8hf9OnfH3h8gvT+XJ
	 xXma1H2+bXfYz7l3jhzuERNZfdGVvsdyO3C48fsHDhWZrTr2pFpOS5jrqJfiWxf26tWq/
	 djgORgftVH0W3f9jjXR8VnxTGUocabBGkIuKRmkme06LrT91Wpyf1RZasMmiDR+FkapH9
	 +xxUN3KGPKIkZ5ANwMqpB/hhLFFlIBA8BcQvjYRh8uNjrPyeyuPy65tt/h4yfy1ejtsOj
	 WsScSI5XGdczCYOwC1+7nNJEqLt/JNHHYMwnKqqcXsBW/pvtf3v53GyjtAmZYb9R63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qwkWlpw61hh7cS5V5WQHa5CBHt3uyEvmU4K68msdmZo=;
	b=c0dMLPG8D2Die8S8g01T2SyDd0ycnPiz+2izTsMVxGlVla6wxeazjq99MkfBEu8ocQzg
	 PDF+S+vZMxaiaaH84H/bFZIZy6lYzzkrUsIQ1DJd8c3NpIMZ+Hvdjq/oe/p6LPSBdM9Ji
	 zLd+R6zTqz5EmbtbSdgy8u1xgy4tYZlUKKbPF0I594/nnGhPQX84Kkx/27egLymN4nro5
	 PTH0MO1CT4s6ZQP1B3piuTpcNchvn6zylQ7gHZmi0bQUHuOCYo5TuSpZiNRc5ngvxnMrf
	 NVbUirhLcZGyP1PppqGDl1b6KOZDPjNcitijKYQM2G6C1/oTOQKLoFzzUgL0xArPfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=trPlXaIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6BA606A320;
	Wed, 16 Dec 2026 15:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=trPlXaIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ED461F00936;
	Wed, 16 Dec 2026 15:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434989;
	bh=qwkWlpw61hh7cS5V5WQHa5CBHt3uyEvmU4K68msdmZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=trPlXaIcR/ryW2PQhYBbJfTzKK1MhJeipySdn9TK9DH8d2zspTxsL/JExdpo7qvSj
	 Q9bkvGrRpCshu9ZNxBX0D+6r+D0XFkBlQzuUTn33sZZv08w2CIP4ch6tE/RP01I50A
	 3rLzK9MT9WuLGX3oDEaGymq+06Y7Fv1nR+7fuATY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dom Rodriguez <shymega@shymega.org.uk>,
	Cryolitia PukNgae <cryolitia@uniontech.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0541/1124] hwmon: (gpd-fan) Allow forcing the Duo board quirk
Date: Wed, 16 Dec 2026 15:44:42 +0100
Message-ID: <20261216145356.062459469@linuxfoundation.org>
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

From: Cryolitia PukNgae <cryolitia@uniontech.com>

commit 9f86f7570d6ea8c493b01521cb75e509972eb3a3 upstream.

The GPD Duo board data is not listed in gpd_module_drvdata, so the
gpd_fan_board parameter cannot select its quirk explicitly.

Add the missing entry.

Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
Fixes: 0ab88e239439 ("hwmon: add GPD devices sensor driver")
Cc: stable@vger.kernel.org
Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>
Link: https://patch.msgid.link/20261210-gpd-v1-1-299f1027eeec@uniontech.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/gpd-fan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/gpd-fan.c
+++ b/drivers/hwmon/gpd-fan.c
@@ -244,7 +244,8 @@ static const struct dmi_system_id dmi_ta
 };
 
 static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
-	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata, &gpd_mpc2_drvdata, NULL
+	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
+	&gpd_mpc2_drvdata, &gpd_duo_drvdata, NULL
 };
 
 // Helper functions to handle EC read/write


