Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441396;
	b=F3sQLL/9kfX4bwuK34pz01Ir8hTpwP0I8DSH4DpFKMMrZ1NcQhfyyedJGB8Z9U1j4aSv
	 dN7ebxGKeURB5dwMBuWL/M9+RhiHC2X2nwezxJKJ7b/B6afPxdBpQJekp9VBroyhFjPY0
	 oDfhpCq1PhsJplGJiBZbbd5tq5kaOtK7YD8se7vGll2ecJupweM15qE9YKVW2JyKYr7iA
	 tWy0uoQ+/aHWgsHwbyDg8nINic9IALJ8UvfxcgiXOUOxApSn97oAj921CSJPVknL0D5Sh
	 tvTiVgnEYiblxsgFu7s67GM1k8Gh6WGQPi1XSEuqUzn7clDun3O1bzvqro5qJNECLRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ISnBeOnKs0GaplEq0CLSH235Ut6k05UQ4s39pi8Tg6M=;
	b=h+bPRa3oxh1HatJV5Gxf5+LUDIcX38/Y7qembK5I1/Z6h54dL5U59p7JJ3pWlZHNThxD
	 M0fTtgJDdyMdnzVg43qkoEl8A3qp0pbhAsUJcyIDxdDFuIPS36I1VDX8DwDvQ54Yudqgt
	 ooS7NBsV/XEvpT3WpWH9YGaFJrmT72MYutAvc+zMWgaIc8cr6CNtjpznoYfYghVzRikM9
	 pPPdvAaA3x8QQM66wn6x9ObphALbbZ+qVeucwAvfUbIJwFxjyUBlPxSXWzTktUwvzCR8j
	 /1HKL3DrzvMQndlSHk1x8l/Q83nZ6sd40vCgzBnbzhSt5h02NjDR0HfrGbVDGgkcWEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gs1uX2NR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C51606A31D;
	Wed, 16 Dec 2026 17:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gs1uX2NR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6CA91F00936;
	Wed, 16 Dec 2026 17:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441396;
	bh=ISnBeOnKs0GaplEq0CLSH235Ut6k05UQ4s39pi8Tg6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gs1uX2NRbPnNAcY8x84egGS51Mx8ZJYUv6hNLNvmq4ek09Fcy1eoJ3zDqRduQdCUw
	 SEuYxkMWvUXWARrRBDs4f6Hp+vYwvuBqO8GnsA8Eo6AzA4xm7CeKwohgoR/5Y4C0Za
	 G2+WLOOJLnFovrBa6EG5HILaEy/EBuMaosaxDlB4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 409/747] hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
Date: Wed, 16 Dec 2026 15:47:59 +0100
Message-ID: <20261216145317.062333441@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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


