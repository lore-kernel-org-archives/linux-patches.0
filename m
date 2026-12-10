Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915129;
	b=RLiHao8vB0FYOxEekupanVzaNuwOoWVtmehL2zFJSEAhedHLY7kyfpcE+MBMeKwmtJW/
	 Uq9K+o1CA6yhyp/YUv65hnGSYFCA7ylNwDrMZVscB9jmT0rxaRzyHHgWTxPM214HcPBAT
	 Z6hOvDlqH2X/ee55WxAiLkvmryKt7Bzk0cbaN/Od4U4PU25i+2vel7a+1DZSMRuW0hYfu
	 +L6DoXCGDWY2hmbZBBBBkN76p+uh4tXO4anlvkrI6vEw1z2Rhwrcat+CJT/Aic7xeOyLl
	 tEhjvsKcDvOPdrDiA3T7Tji/TUtOlHOoRWZ0Zoyh3HIjWctcWHEn/krleBoiPfNcoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UZ7i3fSGCS0v7HBFa4ZqWjErgDgOSp+9YsxV7jBuG9I=;
	b=fQWzKEIdC9iW4Hi15TH/mq1KsHp+0G6G6h9t+KFF1EhuFPBBkiN3OpxO3Zaa0eB4fAe6
	 tMMtJOTwCkDn25oOPyIo76AHDNPmGpaUZqcUERzd9TjmROnCex8dFVp/DsnLNzLpuJgJN
	 i4t8B4GspDL+z0IA1IsRKLig2TukwI4P3S/94J6uuWy3sCqX3xYjtk9Abrhb3mwUa+KN3
	 TTPX0NbHcgBU7i/cDHkV26SucCsCd9c+EgNyi3i7s+ImP++i19Wgl8eiDfAe+nsi0zo4N
	 IzUh6LkR6qO5DhEX/JhyAByy1kr/3GClcabAhmPsHiEFm9J/vYE+ECBuyR7Q5YCFvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JiUhrZxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E55606A31A;
	Thu, 10 Dec 2026 15:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JiUhrZxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956FC1F0092B;
	Thu, 10 Dec 2026 15:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915129;
	bh=UZ7i3fSGCS0v7HBFa4ZqWjErgDgOSp+9YsxV7jBuG9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JiUhrZxn7jHhPjPj/7j1WguEdXVpORFRvb3yo6Iie9OtPpfdjsA9dHN8c9WdBvBlB
	 pYd4AQU/NrQED5UHBlqECw+lsnmPdio9RjCsW2icuFvlDujplOUNXUE6O4NkfFrQV2
	 ok0d6m00rQCjfJFWj2BCxxDQx69gGM87C9PXhVoA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 511/592] Revert "ACPI: scan: Stop calling acpi_bus_init_power() early"
Date: Thu, 10 Dec 2026 14:39:42 +0100
Message-ID: <20261210134045.188755930@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

This reverts commit 4c20b872f666d0e9d75bc7130c4ac39d61d437b6.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/device_pm.c | 62 ++++++++--------------------------------
 drivers/acpi/scan.c      | 40 +++++++++-----------------
 2 files changed, 26 insertions(+), 76 deletions(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index fef0ec39b8bb8..86301f094e4b8 100644
--- a/drivers/acpi/device_pm.c
+++ b/drivers/acpi/device_pm.c
@@ -23,8 +23,6 @@
 #include "fan.h"
 #include "internal.h"
 
-#define ACPI_D_STATE_INVALID	ACPI_D_STATE_COUNT
-
 /**
  * acpi_power_state_string - String representation of ACPI device power state.
  * @state: ACPI device power state to return the string representation of.
@@ -295,28 +293,24 @@ int acpi_bus_set_power(acpi_handle handle, int state)
 }
 EXPORT_SYMBOL(acpi_bus_set_power);
 
-static int acpi_device_init_power(struct acpi_device *device)
+int acpi_bus_init_power(struct acpi_device *device)
 {
 	int state;
 	int result;
 
+	if (!device)
+		return -EINVAL;
+
+	device->power.state = ACPI_STATE_UNKNOWN;
+	if (!acpi_device_is_present(device)) {
+		device->flags.initialized = false;
+		return -ENXIO;
+	}
+
 	result = acpi_device_get_power(device, &state);
 	if (result)
 		return result;
 
-	/*
-	 * If the current power state of the device is D0 and it has a parent
-	 * whose power state is not ignored, and the parent's power state
-	 * initialization has failed, the parent's power state can be updated to
-	 * D0 for consistency.
-	 */
-	if (!device->power.flags.ignore_parent && state == ACPI_STATE_D0) {
-		struct acpi_device *parent = acpi_dev_parent(device);
-
-		if (parent && parent->power.state == ACPI_D_STATE_INVALID)
-			parent->power.state = ACPI_STATE_D0;
-	}
-
 	if (state < ACPI_STATE_D3_COLD && device->power.flags.power_resources) {
 		/* Reference count the power resources. */
 		result = acpi_power_on_resources(device, state);
@@ -346,36 +340,9 @@ static int acpi_device_init_power(struct acpi_device *device)
 		state = ACPI_STATE_D0;
 	}
 	device->power.state = state;
-
-	acpi_handle_debug(device->handle, "Initial power state: %s\n",
-			  acpi_power_state_string(state));
-
 	return 0;
 }
 
-int acpi_bus_init_power(struct acpi_device *device)
-{
-	int result;
-
-	if (device->power.state != ACPI_STATE_UNKNOWN)
-		return 0;
-
-	/*
-	 * The ACPI device power state can be only initialized once.  If this
-	 * fails, ACPI power management will not be used for the device going
-	 * forward.
-	 */
-	result = acpi_device_init_power(device);
-	if (result) {
-		device->flags.power_manageable = 0;
-		device->power.state = ACPI_D_STATE_INVALID;
-		acpi_handle_info(device->handle,
-				 "Initial power state undetermined, ACPI PM disabled\n");
-	}
-
-	return result;
-}
-
 /**
  * acpi_device_fix_up_power - Force device with missing _PSC into D0.
  * @device: Device object whose power state is to be fixed up.
@@ -497,13 +464,8 @@ static int acpi_power_up_if_adr_present(struct acpi_device *adev, void *not_used
 	if (!(adev->flags.power_manageable && adev->pnp.type.bus_address))
 		return 0;
 
-	/*
-	 * This is done during the PCI root initialization which occurs before
-	 * acpi_bus_attach() is called for the device, so the ACPI power state
-	 * of the device needs to be initialized here.
-	 */
-	if (acpi_bus_init_power(adev))
-		return 0;
+	acpi_handle_debug(adev->handle, "Power state: %s\n",
+			  acpi_power_state_string(adev->power.state));
 
 	if (adev->power.state == ACPI_STATE_D3_COLD)
 		return acpi_device_set_power(adev, ACPI_STATE_D0);
diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 477c988a7f330..2a3e3c7793bc1 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -18,7 +18,6 @@
 #include <linux/kthread.h>
 #include <linux/dmi.h>
 #include <linux/dma-map-ops.h>
-#include <linux/pci.h>
 #include <linux/platform_data/x86/apple.h>
 #include <linux/pgtable.h>
 #include <linux/crc32.h>
@@ -1226,7 +1225,8 @@ static void acpi_bus_get_power_flags(struct acpi_device *device)
 			device->power.states[ACPI_STATE_D3_COLD].flags.valid = 1;
 	}
 
-	device->power.state = ACPI_STATE_UNKNOWN;
+	if (acpi_bus_init_power(device))
+		device->flags.power_manageable = 0;
 }
 
 static void acpi_bus_get_flags(struct acpi_device *device)
@@ -2352,50 +2352,38 @@ static int acpi_scan_attach_handler(struct acpi_device *device)
 static int acpi_bus_attach(struct acpi_device *device, void *first_pass)
 {
 	bool skip = !first_pass && device->flags.visited;
-	struct pci_dev *pci;
 	acpi_handle ejd;
 	int ret;
 
 	if (skip)
 		goto ok;
 
-	device->flags.initialized = true;
-
 	if (ACPI_SUCCESS(acpi_bus_get_ejd(device->handle, &ejd)))
 		register_dock_dependent_device(device, ejd);
 
 	acpi_bus_get_status(device);
-	/*
-	 * If the given ACPI device object has been already associated with a
-	 * PCI device found on the bus, its status is effectively "present and
-	 * enabled", and dependencies are not tracked for PCI devices, so it is
-	 * not necessary or even useful to check the device's readiness in that
-	 * case.
-	 */
-	pci = acpi_dev_get_pci_dev(device);
-	if (pci) {
-		acpi_handle_debug(device->handle, "PCI companion %s found\n",
-				  pci_name(pci));
-
-		if (!acpi_device_is_present(device))
-			pci_info(pci, FW_BUG "ACPI status differs from reality\n");
-
-		pci_dev_put(pci);
-	} else if (!acpi_dev_ready_for_enumeration(device)) {
-		/* The device is not ready (e.g. not present), so skip it. */
+	/* Skip devices that are not ready for enumeration (e.g. not present) */
+	if (!acpi_dev_ready_for_enumeration(device)) {
+		device->flags.initialized = false;
 		acpi_device_clear_enumerated(device);
+		device->flags.power_manageable = 0;
 		return 0;
 	}
-
 	if (device->handler)
 		goto ok;
 
 	acpi_ec_register_opregions(device);
 
-	acpi_bus_init_power(device);
+	if (!device->flags.initialized) {
+		device->flags.power_manageable =
+			device->power.states[ACPI_STATE_D0].flags.valid;
+		if (acpi_bus_init_power(device))
+			device->flags.power_manageable = 0;
 
-	if (device->flags.visited)
+		device->flags.initialized = true;
+	} else if (device->flags.visited) {
 		goto ok;
+	}
 
 	ret = acpi_scan_attach_handler(device);
 	if (ret < 0)
-- 
2.53.0



