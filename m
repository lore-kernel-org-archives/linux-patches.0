Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380971;
	b=Mos5zzGGUIr6n0+vRLllNannF8Bq8222geZqyV/XqNPFGHKsfL05mJG/yWaNvC7SjHqk
	 bQvK+RuibixIxAPrsJx9PJLNxbrytL4Zgo73A6zh5klpgmXWmzQdqZcPzEzYBtegwnSTI
	 XS2CGT3oOcL5VsVtVpXC2xZKzP96BvQMoYehH4NZLisDghq6YzdsACMGjiHoPisn/LFJN
	 mJLvEaHfrAlG+CUgdXiFDGOPMk3KCqaa+Y4YANz2powE0NkAXtX59GRpe35k6iLszD5vl
	 HHQHnsd43wIaZVzWQEdHMAvL3ieQ7POKfnVaIJMN8UQWdiUI9DPXnkaDougnw3gj8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YSXmqX41leb50anDbqVAlFOntAWOPIRrLvv776aZQbE=;
	b=Ba3wPXJhYDCaOwSqCTGF0Icy/cznHxYKYGenttmSPiwgJmEDRPPwYrK0CXMcIJfMti6M
	 mPg130SQQYkmk8PVmB7mYI3ApTgcINPycrPKjIrYK2c3xtmby6/Wk2jmULdFRj50u1QwS
	 PuRcIx+plaG6nHynHt9H6rYpvI7fvpQWbEJzphvLaSuixK5wWZjQk0ncKyC2uf8DrWcSg
	 055pRGKpYUsW/ShY0IYkIDsFpksBYvnGmOvS/Zi+HSKqLCAfo3jNZvv+wvfSVtKO26+es
	 Rx1rW0E2IDc3NLbaKE6t+CpM+N3u9sVdPS3AcI/vszbicBy9/Js3R0Lnvzqo30t/6Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TBQxk5fU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D67E606A322;
	Fri,  4 Dec 2026 10:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TBQxk5fU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9736E1F00931;
	Fri,  4 Dec 2026 10:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380971;
	bh=YSXmqX41leb50anDbqVAlFOntAWOPIRrLvv776aZQbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TBQxk5fU3Y1KRWk6qY98/hbiVD9A4K+4J/zV6f/TEEGkuK5XUazW27vCEpO6SOQQr
	 ++iiMf+PqDnKjgxBjo6Z0SfuyWdnRET0dbfOzpRueHOlv47nrUdLwuGG6iTMOtZKua
	 iUABshGKlLn0O6vAYD4uwYjev+Ioh24lMtGT8BBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 503/742] hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
Date: Fri,  4 Dec 2026 19:06:07 +0900
Message-ID: <20261204100648.501744472@linuxfoundation.org>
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


