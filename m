Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384842;
	b=4Etq867/4WiIE1cVbzfNBY0nrfUzKW8wuVL5+0fE1HAuRmG1N3KFCC9poWON9NluMDCr
	 Bw3OKR8wBMMhbOjsTeUMbuJri4AeKNqW7X65b5zDQBxbssdK6N+aQbW/Hu+abcJ/i9zMq
	 f1oEn/MO70fVJtHb1ieu87UEmNem41VUaDBcnCTflPRtENpzyL2qBMh3aa14dxGDomqhm
	 5vtC3i217mOzU66nctZPS+gUYzVFdEE4otCuiXbMownsQKUDpX7/Px9oPTN9i2OWhYcsa
	 0t/w14ZgHies4mfXpuclyC+z/DsxSWrterTKXt2G1qbheUiq5+OABXoJcnjW8l8jWsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VzRXcA5NeKW6JmGI5LUCqeL+lJ0oPcO82uxfmpldSNs=;
	b=x2y0bJzmCalxuypsRf5rtW27ga+MYsmSDgsubrEzCtmV6nhqz4A4C0ZhgnhM9J1jz5Ir
	 DHFJm7ig5XoGmT8PugkcTKk9YCo6cvUPPIPdBYkVFqLOXm48WB/tmFojtUTmIvSp1ObNJ
	 x3VFwogsb5Do0x1lHQ/loFPjHjUQpyWJbZaBJ2MyE2uh9RxyTuG1ZreV+mmyQCS50A9Tu
	 t1BR5xhEK9wqXebCDCOQZgf7kjbHVOb0CwIQRQIBExizb8SH74n0ilSDSu6Xr+iiARZTH
	 35QR5EvxNMsbkb8+YqADtfC/3cUD0PaoQ4DPx9QndbKKAvxcYq+UbSDQIrQCal0iO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bgDMoAPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBB8606A322;
	Fri,  4 Dec 2026 11:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bgDMoAPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226CE1F000CE;
	Fri,  4 Dec 2026 11:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384842;
	bh=VzRXcA5NeKW6JmGI5LUCqeL+lJ0oPcO82uxfmpldSNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bgDMoAPNBD8r3W9hWN5eFKF3Chq/NK83IiznLwA+UZR25kCdLfdwfAXDXAklaOThc
	 hh4CV+zQzOilqbcB8bT1gxhWqIMMOwpqS3XbacsBUEb1zRX2bE9jM4Ko2rBxz0Zi8K
	 EX6sINTS0AmIsV5rNaO51pdZ79q4vLgsd9V3DEVQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0316/1167] ACPI: glue: Reduce debug noise from acpi_device_notify()
Date: Fri,  4 Dec 2026 18:55:43 +0900
Message-ID: <20261204100710.244343020@linuxfoundation.org>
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

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

[ Upstream commit 5bc1e72f80da4c20ce8b57851be4fad67e855ebd ]

When debug is enabled in the ACPI glue code that handles binding
devices to ACPI companions, acpi_device_notify() produces a lot of
message noise related to devices that have no ACPI companions.

Reduce that noise by checking the most obvious case, ACPI device
objects, directly and returning from acpi_device_notify() in that
case without printing any debug messages.  Also avoid printing a
debug message when there is no matching ACPI bus type definition for
the given device, which is the case for the vast majority of devices.

Additionally, make the debug messages that get printed more informative.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/6325978.lOV4Wx5bFT@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: c94619c8a5b5 ("ACPI: glue: Carry out companion lookup under bus_type_sem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/glue.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/acpi/glue.c b/drivers/acpi/glue.c
index cc9ee8cb820fc..54cc709be3166 100644
--- a/drivers/acpi/glue.c
+++ b/drivers/acpi/glue.c
@@ -356,22 +356,27 @@ void acpi_device_notify(struct device *dev)
 	struct acpi_device *adev;
 	int ret;
 
+	/* ACPI devices have no ACPI companions. */
+	if (dev->bus == &acpi_bus_type)
+		return;
+
 	ret = acpi_bind_one(dev, NULL);
 	if (ret) {
 		struct acpi_bus_type *type = acpi_get_bus_type(dev);
 
 		if (!type)
-			goto err;
+			return;
 
 		adev = type->find_companion(dev);
 		if (!adev) {
 			dev_dbg(dev, "ACPI companion not found\n");
-			goto err;
+			return;
 		}
 		ret = acpi_bind_one(dev, adev);
-		if (ret)
-			goto err;
-
+		if (ret) {
+			dev_dbg(dev, "Binding to ACPI companion failed\n");
+			return;
+		}
 		if (type->setup) {
 			type->setup(dev);
 			goto done;
@@ -393,11 +398,6 @@ void acpi_device_notify(struct device *dev)
 done:
 	acpi_handle_debug(ACPI_HANDLE(dev), "Bound to device %s\n",
 			  dev_name(dev));
-
-	return;
-
-err:
-	dev_dbg(dev, "No ACPI support\n");
 }
 
 void acpi_device_notify_remove(struct device *dev)
-- 
2.53.0



