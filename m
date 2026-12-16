Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438762;
	b=ogz2FOjqvv3dphEpCkiYsIimDE7xikkoJRecLUqlXoXHHzg/2w7OzWhnMQ9flrFPjk2Q
	 qtXFq0AXeJ0BIkxrId/Kf2kalo20fNA3bXsQghzEwX1XHMGVJCs7oUl508JanADDwia+B
	 O5WxJooc5raaXXNBBVltMmr9n0wXUEpp7cXCdk2K/onyEfMJcg0J8iw8xbPkPafCXgAn4
	 iLwj/iwR5HSfBveNljlZ8L3JnHh0L/uz27X3heeJ4Lg4GVcmoIuz0dXCKqP47eMR7wCkZ
	 Yeym2VIxSDIx/ea7E3C6/VtnwXDXSoSb/w3VwQVgJh2dhW8mfcmdU7QuIUa7zmHxEIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nRtr6Gtf5NNyR8yig7/+29u7tFWtmVfJnDOi6gXL248=;
	b=n0Ln1fy3gFN0oyzHmAHpg8V0iZ0VtS7VF0D4f4yWurH1Hy/NYXBGSdw1O40a1xBnGcrN
	 emVBZsqXpf/gkYc5zMkXKpO421K30BtivPApGEIILRi6FbaNPO+BTTEW3YnXjm3miq583
	 bfAnHyLsoymIvaD2YZBcsMTw4VX2jeNIUM81JtHIOUQUQMEo58ttr1dio86OQ+pL4+BOD
	 Q+8B3FMUtWdhJ/F6UHTw/xGnd9hCEw468faWFV6e1ZrYq+QO9ow/1vkdsu/aMR7nFNTv+
	 kaLjcM1H55TRnK+hw4h6izO6a5uFmngqw0/uGg7vDFS8s77WzpO6RUzMCcWTocHJBUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJFaKn7l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD6B606A320;
	Wed, 16 Dec 2026 16:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJFaKn7l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700CC1F01562;
	Wed, 16 Dec 2026 16:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438762;
	bh=nRtr6Gtf5NNyR8yig7/+29u7tFWtmVfJnDOi6gXL248=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YJFaKn7lCXFzuNkPxisKM/zXKI1rivaguGNNBRIg22jc84HzSkbZLJGZ5wEVngEkh
	 piz85ZTPY9kJuDKYuKlFXmREJj+34x1TjRqMoe5EiRwW+uFMs1OCYJoiwhByih955n
	 /NKRmXZ48ok7gT6LYV6YeEy4u6wVPrcpPl1elPBc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 458/986] hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
Date: Wed, 16 Dec 2026 15:45:17 +0100
Message-ID: <20261216145340.055101791@linuxfoundation.org>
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


