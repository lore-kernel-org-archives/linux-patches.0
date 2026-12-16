Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438748;
	b=cDtvJL7Cv/Yn9rVrGqvEZow46DAw5wqMI28o85a8vof1LZIe84BnLoruGSnFTvWLx4xG
	 ZeGFoeGYSt8ByQEXzzduuHb/V07peW7QMg5G3exagNe9fyQ/mIeYRoAS9Z6zFzpyuYJWt
	 u0nG2IiUGBkacKbH381U3VFRWr3Tct9oBBRJJ3ccruosJ3LJd5K2Zxnot0EZsrNxFgbWA
	 M84GWpK35gPLY2VcPpcKRXE+aCSfM8a2gc9D4TljF3gzA02wLhFOQTEx6/abiUqeOn705
	 PoSoJ20bRLzw/jTdmBOBXF5JnUqHYGKBUHMSChlO+ZPC9sIhBfbJXNPB4uOPH/doRvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UPf8COaBQ1BO/yzjIsQprLMMEP99dWHjyHdJoJdwBzo=;
	b=3JfiH1M2GD/E8uVjOEIrYITIlZtJska6RppaJl3bdBliNiXmVfIfKoBn1IPU9GPCFYW5
	 1H1pWjRfRIIEI65uivLxiSHm5nzQLfIxMxxpDwIr07Q0FwffJEst0MtQXkwwugMVV9Pgu
	 cQGtP+eF5LJRzZmyY6ZkF9WZk82Svr0MaL/2tbM50AqeWAJW88OJI3nQgTV8IZ2MZMaIs
	 zBuMhuamOh1I+djPw3a7RWm3jV8l7Vkuh/orBT9OLajhSvc9csClAw8kflNGeLEa0yI/i
	 a70AsDPBuyUdxt8psYV6VtloJS28HJT/ZGUbXovbdt7ej+S53CTFrQ2dxEI/tO/vEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsoUgaN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27184606A320;
	Wed, 16 Dec 2026 16:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsoUgaN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79B4A1F00936;
	Wed, 16 Dec 2026 16:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438748;
	bh=UPf8COaBQ1BO/yzjIsQprLMMEP99dWHjyHdJoJdwBzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SsoUgaN82lnEHgoFPnLFX1IFTOSSJAlnDp2RBYiSolcVbJYZBQYzmReUI9vpS7S05
	 NzWd/f8tbPderuLqC3cUb4wj+yk9DJZmtO/K9nj7XNinZPqrs7ZIAM1QMnmSvqZb9O
	 IjWIW5mWHASS/7/8eoa8HNO0BEpVm9DN27xc1F5I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 453/986] hwmon: (it87) Lock the device while reading the temperature sensor type
Date: Wed, 16 Dec 2026 15:45:12 +0100
Message-ID: <20261216145339.947399389@linuxfoundation.org>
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

From: Praneeth Balasubramanian <praneethb2002@gmail.com>

commit ba608a1c473ef0b0704b9b4ac582217f9e2299b5 upstream.

show_temp_type() calls it87_update_device() and then get_temp_type().
it87_update_device() drops data->update_lock before it returns. Since
commit 6593eac89920 ("hwmon: (it87) Add support to detect sensor type
AMDTSI"), get_temp_type() no longer uses the cached register values but
reads IT87_REG_IFSEL, IT87_REG_TEMP_ENABLE and IT87_REG_TEMP_EXTRA from
the chip. These reads therefore run without update_lock and with SMBus
access enabled, while the comment above it87_read_value() requires both.

it87_read_value() and it87_write_value() go through one address/data
port pair. If a read of tempN_type races with a sysfs store that holds
the lock, for example set_temp_type(), the address write of one side can
land between the address and data accesses of the other. The store can
then write its value to a different register, or the read returns the
wrong register.

Take the lock with it87_lock() around get_temp_type(), as
set_temp_type() does. get_temp_type() uses none of the cached values, so
also replace it87_update_device() with dev_get_drvdata(), again as
set_temp_type() does. This avoids taking update_lock twice and an unused
refresh of the cached registers.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 6593eac89920 ("hwmon: (it87) Add support to detect sensor type AMDTSI")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
Link: https://patch.msgid.link/20261204205016.1788907-1-praneethb2002@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/it87.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -1218,12 +1218,16 @@ static ssize_t show_temp_type(struct dev
 			      char *buf)
 {
 	struct sensor_device_attribute *sensor_attr = to_sensor_dev_attr(attr);
-	struct it87_data *data = it87_update_device(dev);
+	struct it87_data *data = dev_get_drvdata(dev);
+	int type, err;
 
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	err = it87_lock(data);
+	if (err)
+		return err;
+	type = get_temp_type(data, sensor_attr->index);
+	it87_unlock(data);
 
-	return sprintf(buf, "%d\n", get_temp_type(data, sensor_attr->index));
+	return sprintf(buf, "%d\n", type);
 }
 
 static ssize_t set_temp_type(struct device *dev, struct device_attribute *attr,


