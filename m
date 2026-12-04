Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387477;
	b=bKKydutKeB++reP6h9QoaBvCbd9PwFLUYaNLo5Lcn8gu1HUh3lFaZoSEy+/W5wXX7eTM
	 El1ML6V6wFedHXMWETpiGoqx0ALFinELnZX3DMKct1X5i+t652TbwzmTgmQG9Pzn4stsb
	 2Kq6kjeO/bGZAjx8k2UjNkxNupKaa95UYr/zRatPxv15uWlb7r68+ouf1LvWIir1tyleM
	 YSrVP+zY+9SvRxzeN/1iwO/vdfGrbyBcgnr7thfoOE23OttzMrTiCkm0O3o0B9qu6RkLk
	 6ZYyaNuxGsbCQvkd9RVA6lXx2rYPBHKI+ReofCNZJznRwB2wKuEmh4ReySfvjUyJohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jx/rzsUQ70c+6mDOcpFHjaRjuGwBEwHrnFVPY3ZeOD0=;
	b=TrU6NYEApQ4565yE7WNrEZq0TXAnmXS9DaCbHtMsAGZ88S6D8jibO+uuWTdJWuT29Qo+
	 2XgCc1qeYRas4XyS+F/9HHCsyB5KUf7OcxXCjThCEBxU0wYCnee5G1o6UDuVQJ+mN113d
	 O3JBevidAiUyMbrySCSOVfttnRS28flBw6AqYe8D0df35tjcmS9booDaFTCa0sJkcVFPZ
	 J+mMLLQpRZOpAOeZaDHQHb9TSpnHWxXTwk703aeqVbzNurIlMDScXN49gnCcYF7wMezQW
	 PXbdRP4gujES0hrVnjgM8pV/Dr2vH5xlQKTMb56ckRGgxpyqMVQ41cqFgzgftNObi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iee0LbHQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98DE606A32C;
	Fri,  4 Dec 2026 12:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iee0LbHQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642751F000C2;
	Fri,  4 Dec 2026 12:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387476;
	bh=jx/rzsUQ70c+6mDOcpFHjaRjuGwBEwHrnFVPY3ZeOD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iee0LbHQSXWQR1u4rcQEei5ZrWsp2iX75f2npxg8lPGcOIDnPhaE+/nXbRncoSucQ
	 dQ+rHTD96Ei6TMs3xoEzOB9aso/KDGX9ixxQzJURIfoUmGT5K++cCKf/NsfKyKCU+j
	 njZPdpbic1GL0b4kWdzNSZjK/6x0+xC8YS3+Ufjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guenter Roeck <linux@roeck-us.net>,
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0233/1059] hwmon: (coretemp) Return -ENODATA for invalid temperature readings
Date: Fri,  4 Dec 2026 18:56:04 +0900
Message-ID: <20261204100650.308201234@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>

[ Upstream commit f63aaa529cbc73146ff0d52235e5479042285cae ]

IA32_THERM_STATUS and IA32_PACKAGE_THERM_STATUS have a valid bit, bit 31.
The Intel SDM documents it only for the former, but the package register
implements it too: x86_pkg_temp_thermal has required it since commit
f1a18a105660 ("Thermal: CPU Package temperature thermal").

This driver checked the bit for both registers as well, until
commit bf6ea084ebb5 ("hwmon: (coretemp) Do not return -EAGAIN for low
temperatures") made it ignore the bit because some CPUs clear it while
the temperature is too low to be measured. Since then, temp%d_input
reports such a reading as a real temperature. Userspace cannot tell it
apart from a genuinely low one.

Fail the read with -ENODATA while the CPU reports the reading as invalid.
On a CPU that clears the bit, reading temp%d_input now fails where it
used to return a low value. sensors(1) shows N/A in its place.

Cc: stable@vger.kernel.org
Suggested-by: Guenter Roeck <linux@roeck-us.net>
Link: https://lore.kernel.org/all/46f9f319-de71-412f-a424-6cb801478456@roeck-us.net/
Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261006-coretemp-enodata-v2-1-64e788acc7dc@linux.intel.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: adapted show_temp() to the older rdmsr_on_cpu/sensor_device_attribute code, adding a separate temp_valid field since the existing valid flag means cache populated. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/hwmon/coretemp.rst |  3 +++
 drivers/hwmon/coretemp.c         | 20 +++++++++++++++-----
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/Documentation/hwmon/coretemp.rst b/Documentation/hwmon/coretemp.rst
index c609329e3bc45..6089bee1159f1 100644
--- a/Documentation/hwmon/coretemp.rst
+++ b/Documentation/hwmon/coretemp.rst
@@ -47,6 +47,9 @@ All Sysfs entries are named with their core_id (represented here by 'X').
 
 ================= ========================================================
 tempX_input	  Core temperature (in millidegrees Celsius).
+		  Reading fails with -ENODATA while the CPU reports the
+		  temperature as invalid. Some CPUs do this when the
+		  temperature is too low to be measured.
 tempX_max	  All cooling devices should be turned on (on Core2).
 tempX_crit	  Maximum junction temperature (in millidegrees Celsius).
 tempX_crit_alarm  Set when Out-of-spec bit is set, never clears.
diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index 371eb3fb8e933..23ad304fd0137 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -55,6 +55,8 @@ MODULE_PARM_DESC(tjmax, "TjMax value in degrees Celsius");
 
 /*
  * Per-Core Temperature Data
+ * @temp_valid: Whether the CPU reported @temp as valid. @temp is not
+ *		reported when this is false.
  * @last_updated: The time when the current temperature value was updated
  *		earlier (in jiffies).
  * @cpu_core_id: The CPU Core from which temperature values should be read
@@ -68,6 +70,7 @@ MODULE_PARM_DESC(tjmax, "TjMax value in degrees Celsius");
  */
 struct temp_data {
 	int temp;
+	bool temp_valid;
 	int ttarget;
 	int tjmax;
 	u64 last_updated;
@@ -153,6 +156,8 @@ static ssize_t show_temp(struct device *dev,
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct platform_data *pdata = dev_get_drvdata(dev);
 	struct temp_data *tdata = pdata->core_data[attr->index];
+	int temp;
+	bool temp_valid;
 
 	mutex_lock(&tdata->update_lock);
 
@@ -161,18 +166,23 @@ static ssize_t show_temp(struct device *dev,
 	    time_after64(get_jiffies_64(), tdata->last_updated + HZ)) {
 		rdmsr_on_cpu(tdata->cpu, tdata->status_reg, &eax, &edx);
 		/*
-		 * Ignore the valid bit. In all observed cases the register
-		 * value is either low or zero if the valid bit is 0.
-		 * Return it instead of reporting an error which doesn't
-		 * really help at all.
+		 * Bit 31 indicates whether the reading is valid. Some CPUs
+		 * clear it while the temperature is too low to be measured.
+		 * Such a reading is not a temperature. Do not report it.
 		 */
+		tdata->temp_valid = (eax >> 31) & 1;
 		tdata->temp = tdata->tjmax - ((eax >> 16) & 0x7f) * 1000;
 		tdata->valid = true;
 		tdata->last_updated = get_jiffies_64();
 	}
 
+	temp_valid = tdata->temp_valid;
+	temp = tdata->temp;
 	mutex_unlock(&tdata->update_lock);
-	return sprintf(buf, "%d\n", tdata->temp);
+
+	if (!temp_valid)
+		return -ENODATA;
+	return sprintf(buf, "%d\n", temp);
 }
 
 struct tjmax_pci {
-- 
2.53.0



