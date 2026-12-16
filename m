Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435273;
	b=OPelIHkT7W4fqUr7pHN/mUXIy9OWAltZT2SkPB9zPdU6PjjJIczZ7H4s2lTLfcYU68qY
	 +Z7o741DTIcqPqGfzDsRPcW1thY6aTIr8zELHh+hNs6KBnM+DcRZoq9OQJ61slLKN2N2J
	 x1Kt7pF5NHqV/1GdnJ/Ihor9zwicKH+d/LYJLcsaEGd6J4CmEOPVZTZpzTWCS50+cRvVY
	 QG/2bauvdwi69Smlhhk4xYNUJFsy/a4Em2bgKMGwYZHlqy2byHaTfCr7FBUz7ZWU9Xewi
	 5fZJ8A4mtB+W3AtRlkmlNL8+MmqUNI0A3mtiU+WlN4v0hlNcaP9wYj8f53S/BWV6slQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDk4My+XY1HajUqfnBZ3nZRIzfsl5hFptdKKAZphrlk=;
	b=xan8wC47es0YDky8Bt3SvMk8+M+tVSQC8IOuvJsxMYWFxreowwU2rGnkOK8DjlAkQI78
	 VaXFk1be+byW39z8WQJGEY9HJL8jm/a40nPvts90OxRFarqbzARaurpZ3BRjkYJXNig5I
	 F8XUlnFFsgDaltYcj9/T8tnunETiNmrgzKHay3j3AEPhO5MVcW3TwYlydlmB9prV6i+GO
	 0ux2/Ha1Fchf7CthFwGnMMsDebqiZqaFxdgMsMZ6xoK/gnFm0i/Tz3LjkEVIJ9Z2eBPHE
	 BbL0GXbpWG4JlvrGMCZpAvT2qWrg4V2dJ6er0S4+UEbNG3+CEWBnk3QESEp3nUlgGlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rzn9puds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73305606A31D;
	Wed, 16 Dec 2026 15:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rzn9puds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7B701F00936;
	Wed, 16 Dec 2026 15:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435273;
	bh=cDk4My+XY1HajUqfnBZ3nZRIzfsl5hFptdKKAZphrlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rzn9pudsKIm/Zk4I4u5iwfT5t2JGeBm4c94ARHWeqIozBLSA5RehJ2Wc0G3I3dvQ8
	 pbmKYv9EQTUwhUwoa5N55hPIFlVCekBib+K9D8bicfxn7wxmImSMNdjwzcXN4jzROX
	 QsgM96GMyM7ahJxAHs7FPTk6s9HJFarjx0Koftcs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Lejun Zhu <lejun.zhu@amd.com>
Subject: [PATCH 7.3 0641/1124] drm/amdgpu: skip PCI slot reset and resume if the device was not prepared
Date: Wed, 16 Dec 2026 15:46:22 +0100
Message-ID: <20261216145358.706159101@linuxfoundation.org>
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
@@ -582,6 +582,11 @@ struct amdgpu_pcie_reset_ctx {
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
@@ -6255,6 +6255,7 @@ pci_ers_result_t amdgpu_pci_error_detect
 		amdgpu_device_recovery_get_reset_lock(adev, &device_list);
 		amdgpu_device_halt_activities(adev, NULL, &reset_context, &device_list,
 					      hive, false);
+		adev->pcie_reset_ctx.reset_prepared = true;
 		if (hive)
 			mutex_unlock(&hive->hive_lock);
 		return PCI_ERS_RESULT_NEED_RESET;
@@ -6311,6 +6312,19 @@ pci_ers_result_t amdgpu_pci_slot_reset(s
 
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
@@ -6384,6 +6398,7 @@ out:
 				amdgpu_device_unset_mp1_state(tmp_adev);
 		}
 		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+		adev->pcie_reset_ctx.reset_prepared = false;
 	}
 
 	if (hive) {
@@ -6411,8 +6426,12 @@ void amdgpu_pci_resume(struct pci_dev *p
 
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
@@ -6431,6 +6450,7 @@ void amdgpu_pci_resume(struct pci_dev *p
 	amdgpu_device_sched_resume(&device_list, NULL, NULL);
 	amdgpu_device_gpu_resume(adev, &device_list, false);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+	adev->pcie_reset_ctx.reset_prepared = false;
 
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);


