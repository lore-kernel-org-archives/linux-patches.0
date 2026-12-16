Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439771;
	b=Ll+YEv0Z63KnVc1MSJTKT1opwW4ZA5dLCEkiWuwE7UFZwS7+ckHbPzYG2ifhJH4ggVbh
	 hQY9mYY+vBzUFSHNtUoBRf73X19WRhTWOuN3TQv++suabiSjFBcRNWKLfYfYFTcswPaqO
	 mpX9l9ozYV4P+73/P/B42S1O6pehqsyy12UoRvsMWK/aUQAsWoWAn97x0pzHKk79p41b+
	 1aveAbxsz6EoJEk5ye00A31j8A3R/72OlvA61HtTAH3LstKQOmPL389ZmFtCoCpXZl58X
	 j+9HFX1VfdyODq+RUb+zrYcd+EiMvGvwY4YYrXlXVhA2nR3w4gO5LtZMfT4EV/g9XJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fsXL8MMVP8cIffZ4U6q9M0euujYBeYoyy+/GCBO2P8o=;
	b=zZ990AdR5rYt/TnA/aIM9V8PoYpBD96dkVXfJ5yzVudWPELNqs48jJ36jx3b26mDG5Jc
	 CtXRq6yk8KI1+XQlMkalUBNhDYpvQ+Z7qUDFs0yOMUbTN0a9Rj1H4gSU40FO34VaQEM3F
	 k46N2fAd7wAefxQx+gm34J2+oIU3ADDMeRnB3ELF1ju9mImBt25jIJkV0UX5hURc+mkUU
	 j/HIA5IY84vd0p+Ua/f91aTQJF6V7WtKzg+opTefrmR1WIcM6o7u0Yv/tzM7RGThOJGfg
	 Odi0841PHnD44trJUUtB9SGacSsjqAPCDihKEv+ML55I4JJTDuZvbIfWP1aVOJHhUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cx8q8yzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B471606A31D;
	Wed, 16 Dec 2026 16:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cx8q8yzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 864031F00936;
	Wed, 16 Dec 2026 16:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439771;
	bh=fsXL8MMVP8cIffZ4U6q9M0euujYBeYoyy+/GCBO2P8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cx8q8yzSPd8wAj+/feyAhFozh9U4+eqWiCRuYmCIs9fq/5vCkB0PO1hfDEbhZwokU
	 uRnuTHneoek3D02GW18dM5NM9O4RNXBFZlGP2Zz9d5QkJ0ejuvOCIg6QcvtJKQoeP6
	 FD1BC5qtyJVW6wdM1QXk/R7yp7Z1t+Es0PlB1lCI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vitor Soares <vitor.soares@toradex.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.18 816/986] wifi: brcmfmac: skip bus_reset cancel when the work was never initialized
Date: Wed, 16 Dec 2026 15:51:15 +0100
Message-ID: <20261216145348.481581973@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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


