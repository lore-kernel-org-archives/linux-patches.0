Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444042;
	b=DfFz9eVC31uSEBRpqAI4qxaMHhn6cXWpKx5C2jkrQzuGp9CD7E+VqgSrvHCHVbnZFXLL
	 qLRunrqCyv4OmN6nNwxI4rbIkc8E5+C9WDfgSP5fTR0Epui6Rf9cvKxRhn0fYBdg6gJXS
	 Iy9ET8iu66myJBW2t8jhwxLFeN6yM/g5KEJvqLZdKuncEQBn4RKEf0QziyBQ8troFNFI1
	 Zmsy2G8oGIKq/iwgQfUD4WHGD8kM1241R4KtGPTtxDbFyjvFmjMHK1qPDcKIb/5sPBtou
	 ZHrhxDYQk0jGaZAYZs21xO84zKiiMH25wjHW/SDfMDpMsTQclgwTF2PIR8glV5lIj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6+Hn8HqX+vgAUXAs2H3XgTIufNPRqVet8ySRVSqNTvw=;
	b=1VTdJF1/Hg0HwPcwjCjeerxEu+kTSULLHB95+4tik0o9wyJn1Jq3xRgoE2WVH1rsS1eu
	 eOS6MfK/p35IamwuReHra9qGbec1d8RI7lQ7GTjFxxlFzC65/KsJVdOs5dXO90eINV4Qo
	 z+WrrJddTxuLyeYt+qBt58meR5qopPRrMV4HvcidBqgRWezAcCfDKVws3NRxS3RQGoeer
	 DOMCJOd+lfS8CDwyA36cMUYoxeVH14062Ik+XS0ksDvAqvbJBRjltw9QWWtuxTNFFbI7R
	 gcGUY1L7QQs/s3gW6/MD/2cd+9mnd+qoHebUOELbVeMBTGnYDOC7VwqMOhCQ9dixE8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuTNWTBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B59D606A33E;
	Wed, 16 Dec 2026 18:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuTNWTBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE68F1F01567;
	Wed, 16 Dec 2026 18:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444042;
	bh=6+Hn8HqX+vgAUXAs2H3XgTIufNPRqVet8ySRVSqNTvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cuTNWTBVLi5CPhm8wZaZ3ChuJU5V+kEp1opABnnff7azg8lggcbVyo9gA0VR1IqYG
	 jvwtpAPH9dPpVdZsG84Bscio9o1ULzHPBep3v6SlIEbFfpoZjUfuAK2tmrg4jekiXK
	 MuU8wtyfeo9xU9RozUZjK7K/F3WrYbORKJJFMyJs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vitor Soares <vitor.soares@toradex.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 600/631] wifi: brcmfmac: skip bus_reset cancel when the work was never initialized
Date: Wed, 16 Dec 2026 15:52:56 +0100
Message-ID: <20261216145310.187916443@linuxfoundation.org>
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
@@ -1181,7 +1181,7 @@ void brcmf_bus_cancel_reset_work(struct
 {
 	mutex_lock(&bus_if->bus_reset_lock);
 	bus_if->removing = true;
-	if (bus_if->drvr)
+	if (bus_if->drvr && bus_if->drvr->bus_reset.func)
 		cancel_work_sync(&bus_if->drvr->bus_reset);
 	mutex_unlock(&bus_if->bus_reset_lock);
 }


