Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382537;
	b=YzmIH/48YcoZVUKZuaI6VKa4teiWFyTJcuhgRfecn41ZvFf134MVx2QfvBqZZYQUjR2H
	 tAgBZOVL8ZHL82NcRdAvh0mekK5keCdEEmiHGt9d1ajWnpHmTw3ED0AXdFPUpJNSdFjVK
	 H9epmwvB3c8JF1jDYiyHCQ7cVVeunDwffzJVOtmaNgH4TWlOHy6qWf6ikfAayz4HurcVP
	 q0MjyvicX7hcd87E1DYeL8ftH5NEqFGco8ZzktN0QA0CQCbtXkYE2b4kjjPChF4AT/szV
	 tjCZrlxBJfhBWNqlmxH7pGLwGmOGGoH7RGmaoi8fIBj3oDC47SFANrJrfyrj5PSYa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xUP+u8Dg84EO1BUSGBE5L8M5BuPo+FeLq6V8vAqSpqg=;
	b=ocxRvCkqLMXMOfDA0jrSkdij406pAPyvZDiMcpzYXfWgsqTSpejgRnD0SNg7z1bitEfk
	 s5ADowAtdn5eZEPQJFYJ5nlOUqhJDmkulLDweCxkH22szerGX/ShcR4hBnakApdaKWlic
	 W/98hpudPzO9ePKIR+mfuAOOW2l0EfUvhyvpA0Ix3duiNhwlUeAdBeuP9l+6xsxNM5sdX
	 AoUmy24AbHQ4f6hh7SA/QhG0W6FmRpS0WYFhr5Xmq1ABddA0AICsySeZ5RvaP/QxDf6lz
	 EanEkCbjcXtzzZIUvUImQJ4t4Tb5mJj1M1EjUzGIZmHWRGnSy1oZeKccpvPcN5lwy3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+55S72A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAF1606A332;
	Fri,  4 Dec 2026 11:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+55S72A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D581F000C2;
	Fri,  4 Dec 2026 11:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382537;
	bh=xUP+u8Dg84EO1BUSGBE5L8M5BuPo+FeLq6V8vAqSpqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1+55S72APVdPbiF/gcouBnaZbLu5JxlLvOSEpNBjFgSF/Jb5gyxC943qhw38nSBL9
	 E6u5C+Pn/AdFHWRzb3SdB3HQyPViQen5QULqE+LYhuCHGI3brtFeiNM9hZOaTEzXhx
	 4IeGV/7QNblhYqcvk9xVnUvI+PEqN7VFcDo9fWgs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 454/703] hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
Date: Fri,  4 Dec 2026 19:05:53 +0900
Message-ID: <20261204100639.863095331@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


