Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445617;
	b=QAyeAbwyK4WjI9i8VLSuld8wN0vRSvyOR3FuwG3F/H0t87PO9VFw67jOIaW3XTHcntcf
	 fSoI/3qDptDISs3d0BHRJU3F4DkJOWfxUPo6e7FZ45tYOv/fLn65yhm7rHMLcIxaqMxhP
	 1LZLkSEtpKnoNYoT97fOxpFwrCRhK8skZtP3vlptpeKQou7mppywX9tlN06L9lc/JhMs7
	 L4wYhql3buE5C35OCCmkScW6YB57UCBZZQbpfYwv50Io2cKMUo6X74c3IYhiccuDDV99H
	 rrRz2A4HZtwTfmfN1E7mR0ofZ9qKpr8kDx/F8QonWEHnXGIbqwb1dSszaaYWqNHwDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8FuEF186yz9higRZxDZTQos8NhyWT4DiZQii5tLsu0c=;
	b=iUZ8ow1Uzxs3yoGTSikwNno8YxEdmbYcmWCxkkUbRnwWT3GLJHjIPDuTmVt2tgNEsTpf
	 7XC0cre5aB+FbCBVVMoKT1MCEsz2A+UYgFVYs9fHUvUHJ9oO8ntUBZ6yQz0+Amtk0TR7x
	 FJrTMtncab7pNKjznLQau7dqOb0kjWn5POYS3huNMeIEJPSBYl4turNxkwPMZVOKoutBm
	 b8M7qK1Fk/6UeBUOpdmEjAos29fadU6/PBDesKf2uIMzR/2dd3fxBfANJDGeR4vMI4WT/
	 Xv2g8i/5/HuK7AEbsLA1Te6U7BR7lqKCtlqZ8L+A5iM3Ff/4lrWS8BeBQ7V3dxEWQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VRSsSDmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAB8606A320;
	Wed, 16 Dec 2026 18:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VRSsSDmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CAD1F00936;
	Wed, 16 Dec 2026 18:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445617;
	bh=8FuEF186yz9higRZxDZTQos8NhyWT4DiZQii5tLsu0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VRSsSDmgdsKwr1K9nLyTUHg2ZBK/hoaZGGGgNCLyEp9YWHbJpoV5a8D2yEoLmeyFV
	 sMtqmCoj2aKRcHauZsPFXjBtmCBqc16hQa9X4CipvJTOgNS+4+4yCdkdk3jjx08IpP
	 eDZLezwYMcV0UngbZ9TOd+KaKxwnQ2OPhqcow9yI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vitor Soares <vitor.soares@toradex.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.1 523/540] wifi: brcmfmac: skip bus_reset cancel when the work was never initialized
Date: Wed, 16 Dec 2026 15:53:00 +0100
Message-ID: <20261216145300.634577533@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -1179,7 +1179,7 @@ void brcmf_bus_cancel_reset_work(struct
 {
 	mutex_lock(&bus_if->bus_reset_lock);
 	bus_if->removing = true;
-	if (bus_if->drvr)
+	if (bus_if->drvr && bus_if->drvr->bus_reset.func)
 		cancel_work_sync(&bus_if->drvr->bus_reset);
 	mutex_unlock(&bus_if->bus_reset_lock);
 }


