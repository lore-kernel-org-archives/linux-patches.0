Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436176;
	b=2WgBfScmkPVwaiOvL8E0xpzIKQaQuaf/mvzQyHIXEGQlBCMZ1/62nvDi63QxM1KktqPD
	 vpExQqKL5b37ZMtlsgUcHRGkLOYIFznAyleCmrn9Cbi6/AT2vk8tOCoCtdUBj9c11Msut
	 CIvMnLSaj09PY7dUDIXkZGA138SuwQEwJfajkooKcYKfFlWJue5oTG0FmrFTX8RPIGUy5
	 JaOSOBdocLBL3TiALssUKvYb0050qzh5Z/W3Q+Yt7XwdTElvxboNSHr7/7+TnUQFJW3yW
	 JDHVI2/CtGuamVXEGvwnMhpIpkV/PfNG+7FwDucy7wICDLEl0a9Un0a4B+ef12w1dAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=og81WGlB2iVlny2tAJ4sYtMLJgqgPtV53fsaichIxik=;
	b=E04V048xaec8M+IZ2gpd2ZSnZjC/8gN3AbUw2rk5FyEI9W4S/NJgAhmEKlbmKmBmyiIH
	 AStxFD5VYcFZQ+aoZ3hjHnVvfoZGZpeeF+AbtIkFegCW0fBduj8xEs/k41/AIq4KuOeoI
	 AMpsaQ7qyde22C4txRAfIcSp4hPCJs5JKTEil38wzdFczUdLTXW+UdDkQs1XFBslGVowC
	 9mZ/4LGcqFkFqEeZBAqq8ix5iOqjG7vGDzQqPcTxCFMA8Z4p28pa99tIbdgMNn5IpK4rx
	 LULWJ450gKIUlUL118+bm0N48bBJk6NjDzZhITrjbJtFV5Nbfz/WlIqyBUtRVmtQVGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=igBJEESK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD71C606A32F;
	Wed, 16 Dec 2026 15:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=igBJEESK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02D1E1F01565;
	Wed, 16 Dec 2026 15:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436176;
	bh=og81WGlB2iVlny2tAJ4sYtMLJgqgPtV53fsaichIxik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=igBJEESKyqEjjqJ8d3zz4vZrH5HfmNKvic8bdd7PaqPr7vSeTSU9B5J0lIsI1FJEf
	 aeMufC9eBkBa/2DRscSn0Axw9AK20NGCut+EFb1fDHp0JZFClWyxYhGY9opr/ccca6
	 cjBMkXq5X6xjmgYd+Cvm72P8YURpGo16BKjKMI7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vitor Soares <vitor.soares@toradex.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0962/1124] wifi: brcmfmac: skip bus_reset cancel when the work was never initialized
Date: Wed, 16 Dec 2026 15:51:43 +0100
Message-ID: <20261216145406.913073960@linuxfoundation.org>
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

From: Vitor Soares <vitor.soares@toradex.com>

commit fadacc688ceb08e31535b4384b05a6ae9d3701aa upstream.

When the firmware request fails, brcmf_pcie_setup() releases its own
driver, which runs brcmf_pcie_remove() -> brcmf_bus_cancel_reset_work().
At that point brcmf_alloc() has set bus_if->drvr, but brcmf_attach() has
not run, so drvr->bus_reset was never INIT_WORK()ed. cancel_work_sync()
on the zeroed work then trips WARN_ON(!work->func) in __flush_work():

  brcmfmac 0000:01:00.0: Direct firmware load for brcm/brcmfmac43752-pcie.bin failed with error -2
  brcmfmac 0000:01:00.0: brcmf_pcie_setup: Dongle setup failed
  ieee80211 phy0: brcmf_fw_crashed: Firmware has halted or crashed
  WARNING: kernel/workqueue.c:4409 at __flush_work+0x318/0x338, CPU#0: kworker/0:1/10
  Workqueue: events request_firmware_work_func
  Call trace:
   __flush_work+0x318/0x338 (P)
   cancel_work_sync+0x6c/0x90
   brcmf_bus_cancel_reset_work+0x3c/0x54 [brcmfmac]
   brcmf_pcie_remove+0x5c/0x124 [brcmfmac]
   pci_device_remove+0x44/0xd8
   device_remove+0x4c/0x80
   device_release_driver_internal+0x1d0/0x22c
   device_release_driver+0x18/0x24
   brcmf_pcie_setup+0x58/0xc94 [brcmfmac]
   brcmf_fw_request_done+0x14c/0x198 [brcmfmac]
   request_firmware_work_func+0x5c/0xe8

brcmf_bus_schedule_reset() already gates on bus_reset.func for this
reason. Apply the same check on the cancel side.

Reproduced on a BCM43752 PCIe module with the firmware file absent.
With this change the same failure path completes without the warning.

Fixes: 43b25879f004 ("wifi: brcmfmac: drain bus_reset work on device removal")
Cc: stable@vger.kernel.org
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Link: https://patch.msgid.link/20261020203916.381637-2-ivitro@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
@@ -1186,7 +1186,7 @@ void brcmf_bus_cancel_reset_work(struct
 {
 	mutex_lock(&bus_if->bus_reset_lock);
 	bus_if->removing = true;
-	if (bus_if->drvr)
+	if (bus_if->drvr && bus_if->drvr->bus_reset.func)
 		cancel_work_sync(&bus_if->drvr->bus_reset);
 	mutex_unlock(&bus_if->bus_reset_lock);
 }


