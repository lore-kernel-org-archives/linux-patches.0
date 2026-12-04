Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380973;
	b=jjVXhxtJnqwwnfXoRfvSI/ebpIUJUMTyZm0r7XGgF6P5Qg9xLwxBoWIBYhKZ8pxV+QNW
	 fKWlRowIA0DSb2sz0QxINPO8qv10IhEnOBkvuPNXt73ex5aH3LgyVvzBn941eKhRbSvKc
	 /EPzM5Aj5ws4cEZGRZFd3b523NK6lIYzh2JAwntG83L0I+257IKn1oCr3pyAvgio+pa28
	 DxFRAcl+ZkWt+ToboA8ELa681I0Jjxf4Z2B9zFMo+sGuEBWpbj2P9i3IzWHrraHCIfJn9
	 wzkUJxJPp1C2AmFK8Kt9vqmaaxF6C1GZq+I8UqjC9DZEaAd2Y39pU85Imp76gTM+rcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4jyZwptyqt3xelmK7wt1ySrt2oUkvp+o+6QaM6g6HYY=;
	b=Q+tHHg7cdrbWil86BbuAuwDs/VPX3wJqOXbYWVIKq60GIxHTC3nnlBVLYInRmNZoglvI
	 xTrgdw08UP0ptDmBKM6c/UMtEo/VlUDwNIr1tk1IXMJ7w/qAFKVH8Wvyut/Uh9wXDTyaP
	 UCYhojxzj1MLEkJjA5RsYdiP/f2CFGUT0D/gMMz1xX4U0CgKOQ83LPePimmOUAGqDYGXu
	 h8mTVuLqtBD5AX75SFwPQumHdyCHObaDqCNWjyjwsWw+xEyQ5RliZ4bt+atRcokOR836w
	 lxyZkqR0FLUvV0UApw1laHNmi5Uw1vb/BwYRmqXKSQdUc1Yowb2e/qvIdVXKPps1Q3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y+Wekund;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87059606A32C;
	Fri,  4 Dec 2026 10:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y+Wekund
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5311F000CE;
	Fri,  4 Dec 2026 10:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380973;
	bh=4jyZwptyqt3xelmK7wt1ySrt2oUkvp+o+6QaM6g6HYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y+WekundVaCrFFpf1Hw4NZPO0W707hnBmLokHguXO9TCawzmtSQ0I01Y7UuVggrJ+
	 WockkhvA/xvVEJm48Do+Td/S18IP4TRYjKixG+pFhMYI/uX6XROjHbGqR4K7xjs0li
	 BkAvs8rEy6ZfyhTd4+zqn7u53LFvmgVZ6GuWGO1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 504/742] hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()
Date: Fri,  4 Dec 2026 19:06:08 +0900
Message-ID: <20261204100648.529050682@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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


