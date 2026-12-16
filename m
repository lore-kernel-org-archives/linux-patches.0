Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435079;
	b=Lj0qEKRijHddzpDUJaUOiuLDmjq9sCRZ4h8uI6gyWLN1jmYd4g8DPSr0NDWTVJqYBwTH
	 xgHrfIpQ258mfdOsBTJtE7IR3ByCoCdun2IC7di4GUM5xkqAfYci0TKI9pTkK6GHWf8yi
	 /f8xrquhVX5DFe4siNdp54anxUQCPkE678Cefdo0IMbtkPIhhJMZcAFBF634WVVdJRtJ2
	 vZSlHWLdyv1h7773c4T8kQ8d4V7yXoHjXf2VfJVc3iR356e13DD3hOqdw39YzupTVxhbH
	 vkBtPUrMPdMW9QPsLtdDdYfrgmfJY8kZFm+wUHYqGFZKNmCgAD1Mgh6/c55h3BgKz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8VWu38Bem+J7g1ZGOfXpTYuggIwAZrw9w8ZLDCIL5I=;
	b=sMP5NrcwgB4DDfLBOya8RUCcP75GKVx2si1Q5utwn7jJPPwFIFf91oVUfNY4lTX673Sr
	 +5nnC3Ij6v+JsKqLxdSZGT39vpydAiGEad9fZgdhyIprddGgDHBakUcvNqLlCWJIbs+Y1
	 sRbS6ixb+MnMshXNWyrKr+xlrTtb0qAzq3fGc/HWEx2W8IHhIZQdAUkw2wn0Ipqj5iH21
	 X8tDTpscTWDjP9spfp38qNyM6AJwR9AYrUw/L0Hc4IbuwWstR6hYj9n4vlXO7d+O7lDUS
	 Lbn1Xa7txDahm3vsxQYhP+SkIegllHUWYLPF6nfDbxggH7pGCyZq1BmFLjLNeXtogbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ayp+D1zH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40134606A31D;
	Wed, 16 Dec 2026 15:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ayp+D1zH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8461F00936;
	Wed, 16 Dec 2026 15:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435079;
	bh=x8VWu38Bem+J7g1ZGOfXpTYuggIwAZrw9w8ZLDCIL5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ayp+D1zH2m99GkEsnntpKy/2JynOg1rHSNxLR1LW2jg+z5hjVSEVxmsUB05TRTCbB
	 KqH+6KNzEA/iAeswj/W0ncuVGvC0atPDO5ZaZ5VTa5RahW2r/pZHAvW4GYjoFciTWe
	 TnEDi6SMLJsWa0RG4TLHsleb1qvgai7QuvD+5aX8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0535/1124] hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
Date: Wed, 16 Dec 2026 15:44:36 +0100
Message-ID: <20261216145355.902464013@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

commit 555a26ea851f1cc1d494e4f270d7622681bbd535 upstream.

Both the Versatile Express regulator and hwmon drivers match the voltage
node. The hwmon driver is intended to expose voltage only when the
regulator driver is not configured; its current guard still claims
voltage when the regulator is modular.

Use IS_ENABLED for the voltage attributes and match entry. The other
hwmon sensors remain available.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 48ed88772446 ("hwmon: Versatile Express hwmon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/179635096045.74470.14679551183623100373@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/vexpress-hwmon.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/vexpress-hwmon.c
+++ b/drivers/hwmon/vexpress-hwmon.c
@@ -83,7 +83,7 @@ struct vexpress_hwmon_type {
 	const struct attribute_group **attr_groups;
 };
 
-#if !defined(CONFIG_REGULATOR_VEXPRESS)
+#if !IS_ENABLED(CONFIG_REGULATOR_VEXPRESS)
 static DEVICE_ATTR(in1_label, 0444, vexpress_hwmon_label_show, NULL);
 static SENSOR_DEVICE_ATTR_RO(in1_input, vexpress_hwmon_u32, 1000);
 static struct attribute *vexpress_hwmon_attrs_volt[] = {
@@ -181,7 +181,7 @@ static struct vexpress_hwmon_type vexpre
 };
 
 static const struct of_device_id vexpress_hwmon_of_match[] = {
-#if !defined(CONFIG_REGULATOR_VEXPRESS)
+#if !IS_ENABLED(CONFIG_REGULATOR_VEXPRESS)
 	{
 		.compatible = "arm,vexpress-volt",
 		.data = &vexpress_hwmon_volt,


