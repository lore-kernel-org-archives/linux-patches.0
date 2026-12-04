Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383857;
	b=OXVHBgB2ftWtJrwZyD4iNAdS0riTGD/laHMBTd6qGKKEvRao3BdhuEcg4Z57VUTmvRle
	 Sl3KUHKgHUxhcuH+MRLzillKai4qDVqhkbZZdBEjW3lSUekcG+++k9qEmrpMv0/exR2jO
	 W4SDWNx/JddD1xfMoHnX3ktSsptnoJvwDlgwJSJ5mL4foybMHx2+4ggn04yOVC2+gnhkD
	 pmK1hQrFw6Nry/6jkbDCZG3kY4N4wlZX3HBM+SMDEmp6D9LVd4H73qVeSjv/68bk6ukaP
	 zjAujb1OJdpFfn//8cBNMtLcwJ3C/s8qRzR0L9ZpOjjGzBHGrD3kSJig5QJ3AoApkxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LCLh0aDp5mYVsoWu6tl6snQF2zCnu9VuMKWcc++FDeQ=;
	b=rGIgYJOxzOVqAQ0FJekF55Cw8iAs53Fe8YFNOBUwNRi9f0xqgoK4pAi/ibSe0D0wxVJr
	 5ovX6A8oDRJ/T7KPpIWD+OfuE3ncCaZpUdMaksPO2hRJGNBjBezz+INJWOMSfUsC7cTVF
	 BYf77jcqoMq4Cih2hPr2alqJceoDHI1rYmUobLa2bmgXeqdBnrL0ON3jXQII8/kQB8gbA
	 tDAFhbqxikceMRsewNR76wyDsV8OayYeI+CPvA8nigiQZgoize+xYJrtUCAuhJdtaXoqk
	 ISmCEslL0ku+lu6FRqGL6SozU+HsGU9YAKU6w91Jv+2GTeutWiJhZEha0amErbP7tqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K+MauME5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51164606A322;
	Fri,  4 Dec 2026 11:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K+MauME5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33D41F000C2;
	Fri,  4 Dec 2026 11:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383857;
	bh=LCLh0aDp5mYVsoWu6tl6snQF2zCnu9VuMKWcc++FDeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+MauME5OtyxoZPBAE2J8KEfQQQXcwl2wu8274JU2tTjcBOSeVnpz/aYYIuOq8JyT
	 Ks8wOvnoYY9EjTOIbaYMqW7j/P1NNPSAjaRmOJvxoVe9Xju9QcAQslg7QZf33TwTlf
	 E9vWQ5qYmLazlLKvhwsAylakmKJOdH74xMz/scqY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 397/555] hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
Date: Fri,  4 Dec 2026 19:07:20 +0900
Message-ID: <20261204100624.765991362@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Ziheng Wei <zihengw03@163.com>

commit fb47eb0528d275362b01423ceb956e3ce1f9d715 upstream.

On big-endian architectures, accessing the temp1_max and temp1_max_hyst
sysfs attributes in the w83791d hardware monitoring driver uses a huge
out-of-bounds index, because show_temp1() and store_temp1() downcast the
attribute to the wrong struct.

The driver defines the temp1_* attributes with SENSOR_ATTR_2(), which
initializes them as struct sensor_device_attribute_2 (where the index is
an 8-bit u8). The temp1_input attribute has index 0, temp1_max has
index 1 and temp1_max_hyst has index 2. However, show_temp1() and
store_temp1() downcast the attribute to struct sensor_device_attribute
(where the index is a 32-bit int) and use it to index data->temp1[].

Because both structs start with struct device_attribute, container_of()
resolves to the same base address, but the field widths differ. On
big-endian architectures, reading the 32-bit int from the memory layout
of the two u8 fields yields index << 24: 0x01000000 for temp1_max and
0x02000000 for temp1_max_hyst, instead of 1 and 2. data->temp1[] has
only 3 elements, so the access runs off the end of the array by up to
32 MiB.

Fix the type casts in show_temp1() and store_temp1().

Confirmed on a big-endian s390x QEMU guest with the driver bound to an
emulated chip: temp1_max and temp1_max_hyst read 0 instead of the
register values. Not tested on real hardware.

Fixes: 9873964d6eb2 ("[PATCH] HWMON: w83791d: New hardware monitoring driver for the Winbond W83791D")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Link: https://patch.msgid.link/20261115080203.910033-3-zihengw03@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/w83791d.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/w83791d.c
+++ b/drivers/hwmon/w83791d.c
@@ -924,7 +924,7 @@ static struct sensor_device_attribute sd
 static ssize_t show_temp1(struct device *dev, struct device_attribute *devattr,
 				char *buf)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
+	struct sensor_device_attribute_2 *attr = to_sensor_dev_attr_2(devattr);
 	struct w83791d_data *data = w83791d_update_device(dev);
 	return sprintf(buf, "%d\n", TEMP1_FROM_REG(data->temp1[attr->index]));
 }
@@ -932,7 +932,7 @@ static ssize_t show_temp1(struct device
 static ssize_t store_temp1(struct device *dev, struct device_attribute *devattr,
 				const char *buf, size_t count)
 {
-	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
+	struct sensor_device_attribute_2 *attr = to_sensor_dev_attr_2(devattr);
 	struct i2c_client *client = to_i2c_client(dev);
 	struct w83791d_data *data = i2c_get_clientdata(client);
 	int nr = attr->index;


