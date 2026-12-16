Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439409;
	b=iH/Wr4boY1uISXTDIcV6vyedxFVlSWW/2TpVDTJsNgagyrhlPJvPYWWI5WvjkqGSLfY2
	 c6+1RmDC7JkmagMB0nmv0bobnS6eYZ+tzy9Xqxc0nfUnIxS8NEbBXbgDsdfjBiSLO8wf/
	 HpWRZV4c38HOw3mRxuoLCc2aO+g45ISlV5QPQoIcxjqj/58dDaBhFy9gJl/wSAneh5oqt
	 ymgXdsP9jLTB7VammrHGgJ46qWgYMWkThCCy+JYzi4kWjfVLxSkBqTbTnJxlwjCp468eW
	 3Dwr+OZmIJhTL+y4kkWqCqUTXcOgENLmo57kpB0BYRsx9RloJwrRz1fiIIkJvfrIvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lPns+/y3ASiPxZSZYkxeE5akXKKlPvbo8wzlN0g9VVA=;
	b=2PFYezBBa3hONGgG1euDZmO6Azfdc+kA3U1MU+6KiPqUJlErEI6kT4MM/BaNp55bYQ5E
	 /5fiEM+vpK+DhtKhynuNWwrK2wARbFERm7eo7qyBi6sOTt7/FvIPAMoMoGPkFan3bp34e
	 Tk1nFoXmu6AXipWSUkXk2xhH+LBNM8f+36DFPavSO8SujdyS9BPNlkbHoFMJGw01j963f
	 upvwTnBDVR/N9QOEZdPHSX9PnoBHbzVG82Wq3JNFZCPkAir0frs0MyDNzVo1I8zaJDkFt
	 /Rkz/4S2WHPFvpbWMAVa/ERUZFDJ7+U6LV0YQ0P7UwOun2bNZzEIwLjm/VQDW31mQHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ov2/i0e5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA01606A31D;
	Wed, 16 Dec 2026 16:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ov2/i0e5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DABF01F01562;
	Wed, 16 Dec 2026 16:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439409;
	bh=lPns+/y3ASiPxZSZYkxeE5akXKKlPvbo8wzlN0g9VVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ov2/i0e5h61bPtPK2ra7hbnAaqIuMudGpxt8W1Ao+aGuIK0je1j08XQ3c3y3Xmf2G
	 hkZBOjov700frVEtNeqXgBCIdCRGUyK6f2mGBCf+NCBFknIJ8muwoyRbVw6Y67Y5ue
	 KdCXxN9qQBnrRDgfSBnnJM1mTPKWTI2ZU0kxhkS4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: [PATCH 6.18 688/986] power: supply: core: fix use-after-free of supplier names
Date: Wed, 16 Dec 2026 15:49:07 +0100
Message-ID: <20261216145345.399635571@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: André Draszik <andre.draszik@linaro.org>

commit ae66bd41b86fd8f69950054d5de8c721550161da upstream.

A consumer's psy->supplied_from[] array keeps pointing at the supplier's
desc->name after the supplier is unregistered. That pointer dangles once
the name is freed or when the name lives in the supplier's module
.rodata and the module is unloaded.

Every subsequent power_supply_changed() passes that freed pointer to
strcmp() in __power_supply_is_supplied_by(), triggering a
use-after-free. If the freed memory is poisoned or reused, consumers
also fail to match the supplier when it is bound again:

    BUG: KASAN: slab-use-after-free in strcmp+0x40/0x80
    Read of size 1 at addr ffff0008039e8840 by task kworker/4:2/173
    Workqueue: events power_supply_changed_work
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     strcmp+0x40/0x80
     __power_supply_is_supplied_by+0x98/0x160
     __power_supply_changed_work+0x2c/0x68
     psy_for_each_psy_cb+0x44/0x60
     class_for_each_device+0x178/0x1c0
     power_supply_changed_work+0x100/0x238
     process_one_work+0x4a0/0x960

    Allocated by task 60:
     devm_kmalloc+0x6c/0x180
     tcpm_register_port+0x840/0xd30 [tcpm]
     tcpci_register_port+0x2a8/0x400 [tcpci]
     max_tcpci_probe+0x224/0x430 [tcpci_maxim]
     i2c_device_probe+0x254/0x4c0

    Freed by task 238:
     kfree+0x228/0x5f0
     dr_node_free+0x18/0x38
     release_nodes+0xb4/0xe8
     devres_release_group+0x1ec/0x248
     i2c_device_remove+0x70/0x138
     device_remove+0x74/0xc0
     device_release_driver_internal+0x2b0/0x330
     driver_detach+0x78/0x100
     bus_remove_driver+0xa4/0x160
     driver_unregister+0x4c/0x88
     i2c_del_driver+0x5c/0xb0
     max_tcpci_i2c_driver_exit+0x18/0x5a8 [tcpci_maxim]

__power_supply_populate_supplied_from() stores epsy->desc->name directly
in psy->supplied_from[] without duplicating the string, so the consumer
borrows memory tied to the supplier's device or module lifetime.

Make psy->supplied_from const char ** (removing the now-redundant cast
in power_supply_check_supplies_by_name()), duplicate the supplier name
with devm_kstrdup_const() on the consumer device, and return -ENOMEM
(releasing the fwnode reference) on allocation failure.

Fixes: f6e0b081fb30 ("power_supply: Populate supplied_from hierarchy from the device tree")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: André Draszik <andre.draszik@linaro.org>
Link: https://patch.msgid.link/20261126-psy-core-supplier-fixes-v1-1-33de6aa53cd8@linaro.org
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/power/supply/power_supply_core.c |   12 +++++++++---
 include/linux/power_supply.h             |    2 +-
 2 files changed, 10 insertions(+), 4 deletions(-)

--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -209,8 +209,7 @@ static int power_supply_check_supplies_b
 		return -ENOMEM;
 
 	ret = device_property_read_string_array(parent, "supplied-from",
-						(const char **)psy->supplied_from,
-						nval);
+						psy->supplied_from, nval);
 	if (ret < 0)
 		return ret;
 
@@ -224,6 +223,7 @@ static int __power_supply_populate_suppl
 {
 	struct power_supply *psy = data;
 	struct fwnode_handle *np;
+	const char *name;
 	int i = 0;
 
 	do {
@@ -232,9 +232,15 @@ static int __power_supply_populate_suppl
 			break;
 
 		if (np == epsy->dev.fwnode) {
+			name = devm_kstrdup_const(&psy->dev, epsy->desc->name,
+						  GFP_KERNEL);
+			if (!name) {
+				fwnode_handle_put(np);
+				return -ENOMEM;
+			}
 			dev_dbg(&psy->dev, "%s: Found supply : %s\n",
 				psy->desc->name, epsy->desc->name);
-			psy->supplied_from[i-1] = (char *)epsy->desc->name;
+			psy->supplied_from[i - 1] = name;
 			psy->num_supplies++;
 			fwnode_handle_put(np);
 			break;
--- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -318,7 +318,7 @@ struct power_supply {
 	char **supplied_to;
 	size_t num_supplicants;
 
-	char **supplied_from;
+	const char **supplied_from;
 	size_t num_supplies;
 
 	/* Driver private data */


