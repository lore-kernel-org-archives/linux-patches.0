Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442229;
	b=tqcgO2fQEr96S6zYIo9LI8VQ8kmFFH8JiDyXhsu55btsqSx+KAHKVWUQ/jE9RoHTZPYn
	 gALkRvEieUkKEmWzRD83JVxQg2hXvYjh9FOt23i2QgJhfUR9onmn4L3KmxL9stNyeOdNg
	 sU7tO62BrqBuRbPcfubhcJZFrC/I7wqwizZcg1B1nMyiFK7ghuIkwg5XljgabpPfQWiEm
	 cEgNUrEkEMbIWIpKaJPdCfS0EBxBZ4w/nJKk/4pvjjugqZWW6xcsCQfHiPuHysP77hVGI
	 k56ms9rY2kjcHFzUxlvC/B0IAjdBZtgBaAF6JJ1QEE1eRnkAhkLgsxD5p7qWLj69Lug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5lEcKnGiu4jL4DhbuRQiRcYiWqWmXi8rGnUeE8LyNkU=;
	b=4L76KDYWtGy4SaYZBvoTMHuejEhBV89dPSZA+lJFgtLKezl96PPt5SNaCUyaQjhyr5qF
	 3kmG16cqEywlvf4lNCtZReYIPxZy+WJK0GGe41pLfVFLPFu/4z4t6wLEeGDIk2aZ/TR61
	 lGDJ5jGOGVITmaqhOJXhXlaLJRfHdoMaqIrc9uyu89WpgP0QLC+nDdp1YLk4Yr4Mmaj8Y
	 hQhayIpCWHPYxZBWCCODO583hFkCwJwoY++nbIXyO7kZ0To5rmjYNaNvtBI+Hl5rLxYh4
	 4J7mR/1FL563eBoWR3z1i0VmUHtZd2B4MLN9Sl88SbvTO17ngtl98ZgqUVNtXHXC3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qNRjvDFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD035606A31D;
	Wed, 16 Dec 2026 17:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qNRjvDFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E251F00936;
	Wed, 16 Dec 2026 17:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442229;
	bh=5lEcKnGiu4jL4DhbuRQiRcYiWqWmXi8rGnUeE8LyNkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qNRjvDFSRixSxrScXgyClQhoBHAEDfO0kaGiDlEX8LNOugaugmCsRF9H76c6JxxQu
	 QJyS2G50LRy9WyQqPiEeLy8Ls7kunnYMRyRdEPoXHmoRVSl5VGOFutvZwV2qmvt8Gi
	 tyZ8vT2NKzpv0zcqhyJjsTrHg2Y9tAj74PuDNitw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vitor Soares <vitor.soares@toradex.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.12 705/747] wifi: brcmfmac: skip bus_reset cancel when the work was never initialized
Date: Wed, 16 Dec 2026 15:52:55 +0100
Message-ID: <20261216145324.267926627@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


