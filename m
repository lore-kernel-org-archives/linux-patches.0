Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435090;
	b=PfMPHeRXfMriTsQwE62/WloeAzyxBVmpw6F0bzRj0MMaC3AYE+vGOU6DE4g6aCICrCEP
	 3HeeKO6UArNPXgMffWi9PKIJVDQ5c6mfzZeqV4fjs+93vilHxOwhPnKutbgl4XhfB779P
	 A/ZE55Nm0Itd9z/OyAkgI2Vvr7u5ZOmud8cl3vZLt77vMM0dvh1u/ZfnKFR/zBagNgJT8
	 HPSqkBqA6hkoQZb8cRPcYIydCxr0mD+FI1kTUmv1+v6gulfTBef2o9aR556fcillD6MSR
	 3q3UmF/9wJdDOcML9O61sjSt9TqJZFMV+a3KWuy4vk9KmjCi7CxypZtgh7+aJ4Jz7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fsJQIa29Qz5SQDSPQoBeu/a4fug1sP+doSm+8SJE6tk=;
	b=t5PVaj/IqNMO7lr1sIkvCT9JsNAWxMaic4C1bXLGWnsYF5KBLYp5RPi18HMpgK/sWw4q
	 mNqGqxMBZ0KuzQOUno3UB6u3VApdWADyi2Otyl3u79wd64UO4wbMsWqS/ehoFOhioA+3m
	 6xYZvqzoQzwiYvVIaHJaDEnEErajYj5Zmzg7l4jhjyep6q5sK9RXwg4rjBLkeJTQhJe6o
	 gjy5rd/K8oiWAkbm8glCnkrGAHO7GMZdz6xUMHKN8ooVUdRe7JA2Mp0JbmEPndZ6O17wC
	 4KyxoNXSGkxlXWqERO+Hly7aWM5P4fdzGDjRXwGXfB+bBfJLT2vnU9XiKRTYS0kqJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YYSYrezK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FFC606A31D;
	Wed, 16 Dec 2026 15:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YYSYrezK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D53E1F00936;
	Wed, 16 Dec 2026 15:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435090;
	bh=fsJQIa29Qz5SQDSPQoBeu/a4fug1sP+doSm+8SJE6tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YYSYrezKjXakwzRPYPAQJOGZ/GnjgveBJMcAOCvBnJ2jsLonPqt2dczbxtCN/Qxss
	 WFWVRifs5Scvnyp5qVqJzchY70hf+QYocY5Q3rp4e54NgxiXDdw0YvgOo+plpGv1iz
	 xVtlY6mCImPZOf/ulG1IWf8GR8IL/BzUEvTu9S78=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Vasut <marek.vasut@mailbox.org>,
	James Buck <jbuck2005+linux@gmail.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0538/1124] hwmon: (scmi) Keep sensors the platform cannot configure
Date: Wed, 16 Dec 2026 15:44:39 +0100
Message-ID: <20261216145355.981818933@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: James Buck <jbuck2005+linux@gmail.com>

commit 61120e503f9e915d86b44bff59afe44f1583d5f8 upstream.

Since commit 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they
can be read") the driver enables every sensor with SENSOR_CONFIG_SET
and leaves out the ones where that fails. Since commit 68af85b730f9
("hwmon: (scmi) Configure sensors before exposing channels") that
covers the hwmon channels too, not only the thermal zones.

Platforms that do not implement SENSOR_CONFIG_SET fail the request for
every sensor, so they lose all of their hwmon channels and thermal
zones, although the sensors read fine. The CIX Sky1 firmware on my
Orange Pi 6 is one of them: every sensor logs "Error enabling sensor
... err=-2" and no scmi_sensors channel or thermal zone is left.

The SCMI sensor protocol now reports a missing SENSOR_CONFIG_SET as
-EOPNOTSUPP. Keep the sensor in that case: the agent cannot change its
state, so it stays as the platform set it up, as it did before the
driver started to enable sensors.

Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
Cc: Marek Vasut <marek.vasut@mailbox.org>
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Link: https://patch.msgid.link/20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/scmi-hwmon.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/scmi-hwmon.c
+++ b/drivers/hwmon/scmi-hwmon.c
@@ -327,8 +327,13 @@ static int scmi_hwmon_probe(struct scmi_
 		case ENERGY:
 			type = scmi_types[sensor->type];
 			idx = --nr_count[type];
+			/*
+			 * Without SENSOR_CONFIG_SET the agent cannot change
+			 * the state of a sensor: keep it as the platform set
+			 * it up.
+			 */
 			ret = sensor_ops->config_set(ph, sensor->id, sensor_config);
-			if (ret) {
+			if (ret && ret != -EOPNOTSUPP) {
 				dev_err(dev, "Error enabling sensor %s. err=%d\n",
 					sensor->name, ret);
 				continue;


