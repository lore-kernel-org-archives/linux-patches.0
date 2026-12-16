Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443377;
	b=VrO4ay4Wh8tc/+MucwXKpbEBwPq5KLc0YzISTnbNr6RJsd6N6ojfl4oPU925mmT5UtAN
	 HSP+EZf7Nk8LRxWGBHxGJj62vzH1vKHaNneo4SlwipqAHZF+6lFuI0/7gKFDbkOXEGcg4
	 NY+j1VIa/1o7KXKTSeWbFut1QnddmKAkebxB8ZkywoqJ8Ly+vBR+IguSgDYQphV4mbjdB
	 Du2khp7rJsgbfleAFweYaTmb425SI3uhL1Ndf8s6aL47H+io0Ki96IVwEqVwL8AF05p6i
	 6sCbgnc71r2IfOpf7ELIyoSQqUxZocg0dSqtaPq6s69EuYambgivvtylMBlGQqbv3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yejXWTV0o9Zi/W37Oe6J7zZKRpzdMm8kZbh5xs1q1jE=;
	b=QUcv9Fdawrg4frgyyTSc8bzgarhPmrHQpnpeOCScQtZ4/KU6ojw1kW+dxL2kbRwssd2y
	 /ALawMlvrkBH5h8yDgjVO5JbqcPe0ChXQQinFffV/4O5GZhXHLp2oUtUd47fYzfMg99a/
	 t6xNTYhFZkk8f58CKKYlmwl4GwIKyMRPVGyWjdDInG9UXUytcqhgSBzKJjyW03keFvoBV
	 OLGDG2aQr5MNmAd1nytzoIoS0+10fEAekV1zrNbSqTUSCA4Ps47B5Ck8hO8G94zodZwvz
	 HUaos8fCxKmIO7P6n4skAaASy6hhgfSHZKM+zrVDOw3QSeRSWQVuAOijJ3wLvlcLTGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yo6BZmRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6C8606A320;
	Wed, 16 Dec 2026 17:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yo6BZmRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A581F00936;
	Wed, 16 Dec 2026 17:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443377;
	bh=yejXWTV0o9Zi/W37Oe6J7zZKRpzdMm8kZbh5xs1q1jE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yo6BZmRxGDclUmiqaQ+Qoo6ZuzbRTP5FNvkbNqATgOEnAl1nQipvtqzXpL2kdDxsZ
	 1xR5H3dXR7xjyy8D/lniJZz37JhxV828oW+oMtpHL2FWZfHftRArV+CmWCzEdNcY5+
	 U0dMHZ5/A4YIXYbWEroYaA9JJo7bmKzMI073TBYk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 325/631] hwmon: (it87) Lock the device while reading the temperature sensor type
Date: Wed, 16 Dec 2026 15:48:21 +0100
Message-ID: <20261216145302.747732349@linuxfoundation.org>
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
@@ -1217,12 +1217,16 @@ static ssize_t show_temp_type(struct dev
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


