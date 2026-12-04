Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386636;
	b=PXtrFhVxRswRndMi7PyAf7byLWQsuCPX4622YzsWyNlwPR0kv9r0bNY5MV59fwh7vzAs
	 T837OamRxyBGcJVysq+Jn4Pl1QvPVChRWms66hoXt8DW8PC74vvdnKrVrKSt6SKg/81JL
	 uP9/a9yuxqNDtwvf9g4aE6c8b+Y+XlgBdTqPGpOUs1eD9sO+JWLiJhzYnEQ0NtLUAhdzr
	 CoApcx0UUUBSdIMKpltvuCA+ncJvNFjHSYSndMT4Vq6JzTcAOqORZrNS0A0JBgbjhVWgF
	 GGhu0sJJuSt2zmbBX4W7ap8XNxqE7osA1wir535P3wUEHvQf/87i4aGY9TQc31u2etA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZ6S2HMV0+CJga8YeG55KTWdugQbllbVelGQjhB7HmA=;
	b=1l70DjRgAZwFEvSJ3NptS2y/pfKblW0g86V9mKRayMSKuHoj7EmN/QjAPxsspkR2ILyz
	 GcPwyBzuKCEPoYZcH5igd56J5wcN1UXO3+qIsOSWRlA3FqNtoN1Gt2aB7K7C1TqZ2BskU
	 NZZveRxk7lCxr4VdcHXyDs/Wk8FFZ3dbfrSKWY6mXRAYGbApmehrYrDfFv5fgrcQ9Zi/P
	 QhbwOV/hWcL3Eho6EscMNboL47zyECOcrIs1xYLaT3gabO1bQz24bdyulpRqvrXxP2/Mj
	 vuyiwpqbN9kuWp0+PmNh9B7lczH6g71GmWcYer7/XLZHA7rYsmBS9w68NlLqrZP0ZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=torXXbww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ABE606A322;
	Fri,  4 Dec 2026 12:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=torXXbww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A961F00933;
	Fri,  4 Dec 2026 12:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386636;
	bh=fZ6S2HMV0+CJga8YeG55KTWdugQbllbVelGQjhB7HmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=torXXbwwNx3RNYqDxPHQjIgjN2/GuqdZdRKc4wzQa4SJFQPG6UXUb8+vRo5K6bBst
	 5rUxv1US+MO5N/5491uDf3dX4ye3gJk36KcKWU3AGSJrOHO7rBkpP9Wpj6pA8PbVRM
	 xOIacF8fgU7qMx2HuUjalB0DU2tTfGfMmEuPUSb8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 1048/1167] hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
Date: Fri,  4 Dec 2026 19:07:55 +0900
Message-ID: <20261204100729.497158054@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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


