Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917874;
	b=vicYqvVYSVjj4sATzuwB/4PfWy/L4Ie/fVM3D7qvBWrK4iJRSyI1Vuq8rnCslJUC6Oga
	 zI+9k6uNvDjFnvRvOtK4LxAyLlp91WX8rsoQRQzf7vN574oEI+L5Te/uN8L9A69A4iQEX
	 opJzI10x1vLqsjyjBt2I/YmydlMCq6joCVRxxhT/8sLTXrJdyN9igRt2c2a0FlJ+kR4gS
	 cflsMNxLjj/x7cEXGxpJBVhoWbYDyIJjqcFBa0aakQ+bt735ubjJ/bHbMHdoEN5WsXcXC
	 odBx/ujT40vB2SVYtlNNYSyTTgH+59HMMvpE0Z2nTi3lZfp8VmHFAKO+/L3pk9Ccm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l8DTQLpnAlf9YXHqkf88KGa469uU3GhRTbc8sYoDVRY=;
	b=d97te4wH3hcAtvwXHa7/QbktJ8MzcuIFXN64klrRP/hEdH2zrBfMwp0Uh0RaKHk4idm5
	 EPK2Z30Z8Bwws38ZOZ7ufy3gJnC/gNh5G+KhS4ZvrCK/gdDC9ydkjD4AzLo2Rq/TULxUj
	 t1QuAWYtvZYsYoDgx31Q/LduTpK77A0tlIPHCtCTEOcE/ByDbcLAmIIgJA9aET+IMS/Ec
	 W2pip/qhSHT7IhnpvmQDeyUbo/TGqGf0q9Y1Aehl0lc3GBsS/V+8tA/Z2n06D4NYZoVCV
	 KlyJuyASuLhFXuoe9eUCXXNBLfOFdgoksi38KkbhS2I6Jumecwvuk1Ogk/WsbNZeJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R8cvysEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A69606A31D;
	Thu, 10 Dec 2026 15:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R8cvysEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92871F00936;
	Thu, 10 Dec 2026 15:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917874;
	bh=l8DTQLpnAlf9YXHqkf88KGa469uU3GhRTbc8sYoDVRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R8cvysEAAvGEZgA34FBrd/u7pSduspVgeiHzlqVronR4H9p4pnqtk9HuW/JTsnS0i
	 7YKsiRCWLXhY23SAxqGHnWyLHys0iLhEvfMqNpxXeIZD8jjJjha5zY/CoubkYNtrGe
	 bkezmQd3CZ0lZnSUtSu1a4rnSjx99Vx0CPryeh74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 383/443] Revert "ACPI: scan: Stop calling acpi_bus_init_power() early"
Date: Thu, 10 Dec 2026 14:39:46 +0100
Message-ID: <20261210134030.268303898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

This reverts commit 685b393e4a24831c2991822697998c10ea141d2c.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/device_pm.c | 62 ++++++++--------------------------------
 drivers/acpi/scan.c      | 40 +++++++++-----------------
 2 files changed, 26 insertions(+), 76 deletions(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index e02622bcc7c11..37ff39f1f7f6a 100644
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
@@ -484,13 +451,8 @@ static int acpi_power_up_if_adr_present(struct acpi_device *adev, void *not_used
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
index 328f128d1ecc9..04c694d46514c 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -17,7 +17,6 @@
 #include <linux/kthread.h>
 #include <linux/dmi.h>
 #include <linux/dma-map-ops.h>
-#include <linux/pci.h>
 #include <linux/platform_data/x86/apple.h>
 #include <linux/pgtable.h>
 #include <linux/crc32.h>
@@ -1150,7 +1149,8 @@ static void acpi_bus_get_power_flags(struct acpi_device *device)
 			device->power.states[ACPI_STATE_D3_COLD].flags.valid = 1;
 	}
 
-	device->power.state = ACPI_STATE_UNKNOWN;
+	if (acpi_bus_init_power(device))
+		device->flags.power_manageable = 0;
 }
 
 static void acpi_bus_get_flags(struct acpi_device *device)
@@ -2251,50 +2251,38 @@ static int acpi_scan_attach_handler(struct acpi_device *device)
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



