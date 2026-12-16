Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439162;
	b=z10ieWh9sBIjTJVmcQXeePy7MC2aD6fkX8qI52ot7DCoPQ4n2Zqe4/vt+ChOU86t8tyt
	 JF02aglqbFl29SVrbY6qgHgaVeII5nV2XfBhPxR6yWL59cDXd5tO1Wsgl3tr3ZMar+L3L
	 9ACMiSJsfbF/4XdpEEWj5EQVWnwPV3lHNzmLGHIt6Rla4iMrR9lHzXPiArU1IN0xR1UIY
	 rMgDtL0a/YqdWIk5B8NlBwdS9+WS4q6LPrqophcNTubl9fuksfQJ7gsaty+JRwE2DHwQr
	 dhx2E9FCBwCf8+l6uPJUqaUeJGZhneKMcD4O6w2IpdeBE1f9sW3nVMvN2LeqLKFSOCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bAC9f4a0dYh/K/1NnSqxe0sI2rPdYGj1mj5qQfDdphI=;
	b=JR/nARZMg447dYdwBPmQ9dI2AzUHm5i9O2Li8/1EoCBlwmLG37buNEcwmuJiSAoP1Hal
	 8VNR16BF98d/pz/i1ZMRHNwieHoOF4hWS4ZmbseVtqaDATLV58rW0ES5gNHavgn/ug0lJ
	 FNgzvY3Zo77Q+SHh3m/ROZSvqqXOjfG7CqzVFGDcXbAa/ExZh5aDItDfpHBY7aCFEc9Pl
	 qlS12ecqyP0iGwBteB/rNZEOMs1+CCEaE+TlIpnM6w5c3Q4qTGPRTWW4HmII0QGrLg44P
	 1gOM4Tpt0Iti7+JKYArYqwnkrQMSz1WN3hrcIY5osQdRHIcXyKyR1VAp2nzsHMYxXCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p0i+w54u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA946606A31D;
	Wed, 16 Dec 2026 16:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p0i+w54u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033CD1F00936;
	Wed, 16 Dec 2026 16:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439162;
	bh=bAC9f4a0dYh/K/1NnSqxe0sI2rPdYGj1mj5qQfDdphI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p0i+w54ukvwxwbfmxLsE1f7Bd6ZOUCq3FYOP1rl+FOWT/1m4S/t9zdMB4z6jBaTs9
	 BIZnkttpaFT+aGv+8MMJTxlDtEzAj9G4Xu8HrvFy+b7k7mxkYqwYvBgG4TODIeN0JU
	 q8XqEdEWVOWDBiP6aeQuNAkSChtQCBAS02SuaAww=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Lejun Zhu <lejun.zhu@amd.com>
Subject: [PATCH 6.18 552/986] drm/amdgpu: skip PCI slot reset and resume if the device was not prepared
Date: Wed, 16 Dec 2026 15:46:51 +0100
Message-ID: <20261216145342.170658710@linuxfoundation.org>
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

From: Yifan Zhang <yifan1.zhang@amd.com>

commit b9d588a01e5d7a42c4a77bc3229718a609e16726 upstream.

amdgpu_pci_error_detected() takes the reset domain lock and halts the
device only when it votes PCI_ERS_RESULT_NEED_RESET. For a frozen error
on an XGMI hive member without link reset support it logs "No support
for XGMI hive yet..." and returns PCI_ERS_RESULT_DISCONNECT without doing
either.

The PCI core merges a DISCONNECT and a NEED_RESET vote into NEED_RESET
and then calls slot_reset() on every device below the port, including
the one that voted DISCONNECT:

  amdgpu 0000:90:00.0: amdgpu: PCI error: detected callback!!
  amdgpu 0000:90:00.0: amdgpu: pci_channel_io_frozen: state(2)!!
  amdgpu 0000:90:00.0: amdgpu: No support for XGMI hive yet...
  amdgpu 0000:90:00.0: amdgpu: PCI error: slot reset callback!!
  amdgpu 0000:90:00.0: amdgpu: PCIe error recovery failed, err:-62

amdgpu_pci_slot_reset() tries to recover the hive although nothing was
halted. When that fails it calls amdgpu_device_recovery_put_reset_lock(),
which is an up_write() on a reset domain rwsem that nobody holds. This
corrupts the rwsem count, and every later down_read() or down_write() on
the reset domain blocks forever. That affects GPU recovery after a job
timeout, AMDGPU_INFO_READ_MMR_REG, RAS EEPROM access and other users, on
all devices of the hive. amdgpu_pci_resume() releases the lock in the
same unconditional way.

Record in the PCIe reset context that error_detected() prepared the
device, which means the PCI error path holds the reset lock for it.
Without that, slot_reset() returns PCI_ERS_RESULT_DISCONNECT before it
touches the device or the lock, and resume() does nothing.

Devices which vote NEED_RESET take the lock as before, their flow is
unchanged.

Fixes: 785c536c31c0 ("drm/amdgpu: Release reset locks during failures")
Co-authored-by: Lejun Zhu <lejun.zhu@amd.com>
Reviewed-by: Perry Yuan <perry.yuan@amd.com>
Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 253a8315594e0fd11e80ac2104838d892a2c77e6)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |    5 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |   24 ++++++++++++++++++++++--
 2 files changed, 27 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -913,6 +913,11 @@ struct amdgpu_pcie_reset_ctx {
 	bool in_link_reset;
 	bool occurs_dpc;
 	bool audio_suspended;
+	/*
+	 * Set when error_detected() took the reset lock and halted the device,
+	 * cleared when slot_reset() or resume() release the lock again.
+	 */
+	bool reset_prepared;
 	struct pci_dev *swus;
 	struct pci_saved_state *swus_pcistate;
 	struct pci_saved_state *swds_pcistate;
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -7130,6 +7130,7 @@ pci_ers_result_t amdgpu_pci_error_detect
 		amdgpu_device_recovery_get_reset_lock(adev, &device_list);
 		amdgpu_device_halt_activities(adev, NULL, &reset_context, &device_list,
 					      hive, false);
+		adev->pcie_reset_ctx.reset_prepared = true;
 		if (hive)
 			mutex_unlock(&hive->hive_lock);
 		return PCI_ERS_RESULT_NEED_RESET;
@@ -7186,6 +7187,19 @@ pci_ers_result_t amdgpu_pci_slot_reset(s
 
 	dev_info(adev->dev, "PCI error: slot reset callback!!\n");
 
+	/*
+	 * The PCI core calls slot_reset() on every device below the port as
+	 * soon as one of them voted NEED_RESET, also on devices which did not
+	 * vote NEED_RESET in error_detected(). Such a device was not halted
+	 * and does not hold the reset lock, so do not try to recover it and
+	 * do not release the lock.
+	 */
+	if (!adev->pcie_reset_ctx.reset_prepared) {
+		dev_warn(adev->dev,
+			 "PCI error: device not prepared for reset, skip slot reset\n");
+		return PCI_ERS_RESULT_DISCONNECT;
+	}
+
 	memset(&reset_context, 0, sizeof(reset_context));
 	INIT_LIST_HEAD(&device_list);
 	hive = amdgpu_get_xgmi_hive(adev);
@@ -7258,6 +7272,7 @@ out:
 				amdgpu_device_unset_mp1_state(tmp_adev);
 		}
 		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+		adev->pcie_reset_ctx.reset_prepared = false;
 	}
 
 	if (hive) {
@@ -7285,8 +7300,12 @@ void amdgpu_pci_resume(struct pci_dev *p
 
 	dev_info(adev->dev, "PCI error: resume callback!!\n");
 
-	/* Only continue execution for the case of pci_channel_io_frozen */
-	if (adev->pci_channel_state != pci_channel_io_frozen)
+	/*
+	 * Only continue execution for the case of pci_channel_io_frozen, and
+	 * only if error_detected() prepared the device and took the reset lock
+	 */
+	if (adev->pci_channel_state != pci_channel_io_frozen ||
+	    !adev->pcie_reset_ctx.reset_prepared)
 		return;
 
 	INIT_LIST_HEAD(&device_list);
@@ -7304,6 +7323,7 @@ void amdgpu_pci_resume(struct pci_dev *p
 	amdgpu_device_sched_resume(&device_list, NULL, NULL);
 	amdgpu_device_gpu_resume(adev, &device_list, false);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+	adev->pcie_reset_ctx.reset_prepared = false;
 
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);


