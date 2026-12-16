Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443386;
	b=RlL0bVBXEBJNqaTXCHkZA3Dkm6VxdFL+JncUtD6M4jO/d4KA7C+JlQDZlFOg7J54iNON
	 ZrDYvPo5CrCnBEUHFvefKxznEwGw40yUlLkTQdAGWP9UO/nPA3Zl5+I0AF2FxFp5yB6Mk
	 DUjeHsuVCtUD5j4tTKgiaOevP7GqTgT6ukSSDGCj3rEwXM5fCfGzVdfyUQ1E7Zj1ULt4q
	 Z42WIu9srlJN7/PVxoe11ZObDmE4zVBQJSNAs5D3xvWm6ySSqJD9++BABuuT/E/3Idal6
	 gpdjbI+TdO2O0QW9LUJInkPh9lFfVZIu5FF7oiNgdte8oDcrZ5keRZjJdwuSiiNVS8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NtIm6crO7JPcrU5GnlihmvQewpsmZaOmpsTxPxBdCHA=;
	b=ZYUmgu6KlkdAwHJxRVrYhJcYw6dwqd8ybExLq4oWQpWp25qNMnqfPdRHFoOVqrJskPMi
	 6KBRXhaLOnYv+wPY3jDdMX8LiqTFNEA6QtW26d4plAd9nTtn/pBZLNW7ePkjTYtuQZBbu
	 +MbNoOPklzg0rptdOGJhuojuVkheu6wB2CCEODXg1Mg7JUO0Dl2lsMWD9/96NMnFa3lp0
	 mNituJfSkq4NQQyagmErYiDW3a4J05LszUerZDGJlW6qzG+lOsGkjtzA1jMBnteEM29cr
	 +MnzXTPi5GuPRYuez+Sye2uARL++rT7xlZiZ3ISvKRBJ8i3MBCEAT1pt0Xp5q4l9pDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hgSiid2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24824606A31D;
	Wed, 16 Dec 2026 17:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hgSiid2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7890D1F00936;
	Wed, 16 Dec 2026 17:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443386;
	bh=NtIm6crO7JPcrU5GnlihmvQewpsmZaOmpsTxPxBdCHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hgSiid2mda4gl+k+MoD5GvE/a7n5cUArWnejye/ShK4nuju0k3w9jRb/7qlxgxay9
	 zMUAZP5rVJmOgq0tfBIGbFRJTm9UFTC+0AwUpi6qM6+qgQSC0ypSWrqDIPrqf6ADHy
	 KwdsFB4BcXZfkqYXQsVLTnLkmz/9akMsJfCh/xUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 328/631] hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
Date: Wed, 16 Dec 2026 15:48:24 +0100
Message-ID: <20261216145302.824103872@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


