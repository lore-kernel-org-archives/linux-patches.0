Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444969;
	b=AAyLO8QYY2Kwk/LSmf2pSlBn0IhtExFtFmnwPkrjuLiso6hR9ZDfurszRSTpeOAVy7pL
	 IO4ak5sta0zsYUeg7J9kG4rKepbIPkujT4te38lW7ikCTnDrXikp9rs06+8b8sjKfqznw
	 hr1BiH49WvLUzTLG/ZKEYFxJMxuBIbvYc09LFc640O0AIn2AYSXi9YxQnGO0a2766Mjrw
	 DTdtK+gYOnLpsGUzt8D62DAk+1FJqim6gcdbg3RTlMW2rARoIYWxRrpIvoUv/qCTv8Bts
	 FKB13pkKP3XnbMR/PtQ2LDTnnUKCnUqnrKyfPcijaaNXVz1dyGyRQSCdJaIt2GMWDgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7cSIbR+N7vCD5qu6XyPzSeEQ+qONTf3/BslHV9WdOQk=;
	b=1DymMIOgpifcL8E9LYcDZaG/BdXsbkP2S1afwqWQ4Yt+U6nixS7t1p4hVmGQ77PrvyXC
	 /E9UM9GG7RL4HdAotixDFo3xsRiuoOOoXGtK9BYEfwIL5yQLQy18a624F3Mqd68GvlnsG
	 x4ztyk0/CjnSOgJ2wuLodMMvqu0vV2BQ0zIkjllMc0GJAi8MFnhrwfGzPhRWxdxudRW5k
	 t+l3TRj3Z5CM2rI76fEm/dRcuxwH5GR7OHrdQWyOwKg1LAHSex+FBcUCb7IsmLSbvLIFf
	 e9Zwmj5r6YZywQ/PQZ7l8dCdJ5i0b1yUoUcJq3emsqsPL3ZyrezIUJOZpblR+QvzihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=evMjlYzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED8A606A322;
	Wed, 16 Dec 2026 18:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=evMjlYzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3520A1F01562;
	Wed, 16 Dec 2026 18:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444969;
	bh=7cSIbR+N7vCD5qu6XyPzSeEQ+qONTf3/BslHV9WdOQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=evMjlYzqmXBTM5OWUp40gI1/1U9r+Z8BAJwGxouZ1eBRv/3nbb5LfeepzijGa+G7b
	 9suKzppSga1ZrQYUfrPAd1X9QDBuKd3ggXJKiDmdFHf6VB/u9NMvpRyHx+lgJV3Qlu
	 U0LbAoo4mEjJRubJLJE7S5z+xMfYNDeZrXhXJNMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 293/540] hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
Date: Wed, 16 Dec 2026 15:49:10 +0100
Message-ID: <20261216145254.296799946@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -84,7 +84,7 @@ struct vexpress_hwmon_type {
 	const struct attribute_group **attr_groups;
 };
 
-#if !defined(CONFIG_REGULATOR_VEXPRESS)
+#if !IS_ENABLED(CONFIG_REGULATOR_VEXPRESS)
 static DEVICE_ATTR(in1_label, 0444, vexpress_hwmon_label_show, NULL);
 static SENSOR_DEVICE_ATTR_RO(in1_input, vexpress_hwmon_u32, 1000);
 static struct attribute *vexpress_hwmon_attrs_volt[] = {
@@ -182,7 +182,7 @@ static struct vexpress_hwmon_type vexpre
 };
 
 static const struct of_device_id vexpress_hwmon_of_match[] = {
-#if !defined(CONFIG_REGULATOR_VEXPRESS)
+#if !IS_ENABLED(CONFIG_REGULATOR_VEXPRESS)
 	{
 		.compatible = "arm,vexpress-volt",
 		.data = &vexpress_hwmon_volt,


