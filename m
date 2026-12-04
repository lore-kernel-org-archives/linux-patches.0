Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382539;
	b=KrpbB5m3ermYhf+rk4CbiJ30ShZ5RABRjtC4VnGnmNoKYvi6dWoxyvq5BGfWgbrp6UEV
	 H2i6IiPbns1r3MoRnJWeAUdyr47T37NV9ucrXQ3rq6vI7WOYPgTICGDvLylGc26FG8VcK
	 MmldMY5nRutrtjQkXwlK03rQy4hgFXmVEuvfYLSu0iJGJzOjOTcVIylJCTBx91AXuIR/X
	 h9/6sBBDszHRdueMlPw6345GuHAjKOpF9ifbNYf5nLxuFb4J2550yvnjeV368IchNspKt
	 8uuOAMHNIW0PwwZSa2xai5ZD7FEr2Ke/BhzWrMyIJs9JcW0Hn/N5kDlooM2M0RmUCHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fo2rAaInZOCgaogfsk5GjBlbbMDNa1i/gVh4z1dITd0=;
	b=jWg8EBSGoS/FXx/E2Zx+saMzT1GIleQnOi6bFA5a4599/wK3f/e5ps+FBOV1mbUCcOQ8
	 mMs/fFLnifjmnLi+FFViBcYKqvIuG5KPFDvpP9X7pb6Tf9OO7dZ2C39vE5eRIrkgQSzoM
	 fmZZORsaMn9nL+g5MSiaZRGHnFOBwczXfE8l9lM+v1r40F1RnVSmuhLuwKPenaBQW6Pyd
	 5OxGPl8cUVRTjLWDWouhFV1lr7MoAVHT9OpZFaz3h2e+LSv5J20x2/3IgdYnWhdTXkehP
	 E3RZSomewQ4dXGJnkIN1WOflrmMuMd5p0moBIs2naNiISQELwAC4r/GblrNv4VATCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v0UPPciU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E2E606A32F;
	Fri,  4 Dec 2026 11:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v0UPPciU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11B401F00931;
	Fri,  4 Dec 2026 11:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382539;
	bh=fo2rAaInZOCgaogfsk5GjBlbbMDNa1i/gVh4z1dITd0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v0UPPciUCpdscJ9c4NwhWONTbGABSBeVj38k7gu46eoJYIr1jYNCRBoR9EuCD8K0G
	 F5o5Sfl4QZ+oSHTfVH/ESPnEJOApEufeAXOK1SaF/3Mx4A0rnodBalEikR0hYX0yNp
	 M2x33MyxTDjV29pKJjm3gU5NyNuH/bQsPtTRVjnc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 455/703] hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()
Date: Fri,  4 Dec 2026 19:05:54 +0900
Message-ID: <20261204100639.891298626@linuxfoundation.org>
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

commit d4f7d626cc1a966dca930a5ba07e8c4739adceb0 upstream.

On big-endian architectures, accessing the temp1_max and temp1_max_hyst
sysfs attributes in the w83792d hardware monitoring driver uses a huge
out-of-bounds index, because show_temp1() and store_temp1() downcast the
attribute to the wrong struct.

The driver defines the temp1_* attributes with SENSOR_DEVICE_ATTR_2(),
which initializes them as struct sensor_device_attribute_2 (where the
index is an 8-bit u8). The temp1_input attribute has index 0, temp1_max
has index 1 and temp1_max_hyst has index 2. However, show_temp1() and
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

Fixes: 1f8dae31fe8d ("[PATCH] hwmon: w83792d use arrays of attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Link: https://patch.msgid.link/20261115080203.910033-4-zihengw03@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/w83792d.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/w83792d.c
+++ b/drivers/hwmon/w83792d.c
@@ -487,7 +487,7 @@ store_fan_div(struct device *dev, struct
 static ssize_t show_temp1(struct device *dev, struct device_attribute *attr,
 				char *buf)
 {
-	struct sensor_device_attribute *sensor_attr = to_sensor_dev_attr(attr);
+	struct sensor_device_attribute_2 *sensor_attr = to_sensor_dev_attr_2(attr);
 	int nr = sensor_attr->index;
 	struct w83792d_data *data = w83792d_update_device(dev);
 	return sprintf(buf, "%d\n", TEMP1_FROM_REG(data->temp1[nr]));
@@ -496,7 +496,7 @@ static ssize_t show_temp1(struct device
 static ssize_t store_temp1(struct device *dev, struct device_attribute *attr,
 				const char *buf, size_t count)
 {
-	struct sensor_device_attribute *sensor_attr = to_sensor_dev_attr(attr);
+	struct sensor_device_attribute_2 *sensor_attr = to_sensor_dev_attr_2(attr);
 	int nr = sensor_attr->index;
 	struct i2c_client *client = to_i2c_client(dev);
 	struct w83792d_data *data = i2c_get_clientdata(client);


