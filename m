Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435559;
	b=RJKbzl100s1U8GKUw5cJbKkM4jLKYJi0wBIrXLi9rbgDFIz1bUts6stqR86ed/LneyfC
	 dEO7rVmn6/jMnuxmlEKRzFqRlwBks84l5feBA7/IST0vG7yTAwzheCkL6EO5yoLD4szX0
	 4gS5KYq09lrWyhiouZo5xEGYheAbTIH3x3byHPDkALuFOukUyN5xyfN8yYeBg66qobeVy
	 XHpofqsmgE2M8jbnfD39HhuAlntZaIwp3eC91knKOd33FGW6teHejNXy4fMCJkkOeHUVM
	 9TGZTcJYFT0rKvA11KXXKaXQmj37Oysq24rVdlu7DLrfq2NWDA/WETjvPPLzR15BSEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qUr7zf/FaLEvH6sPm9RhtN33lXc618onuOL6+/CiySE=;
	b=WJXeWKc4cIWKBKtNaJb0ZRjGhN//rrkzB4q/CaBzGaO3Bxl28hAK4sik8d0uyDcp1G1d
	 /0e7AmfqdwtQ0/xXu2abjzDV21FQHJ8+khaQ+dHg1XRFyxrjcs+5fuJTJTOPXWnSObEuT
	 l9Rk2/HozLb7f6TPkupmlFXXAzYBFPWF2uV0MgCrF899A4l+IYZSPqUA/LZoxgMt5R/Aw
	 BJ5Dk+uJcekcdy6unRsrugBsbm6mAdW4y1MKtzjz2EBjn36TVGr3rjfGwfUM2WDQZ1+g6
	 b00zy9HpCIaQKlHEFRtPrDwocyjcDxsAGOdSKNh1ySpTbx4mIIQaT4ykOBMqTJVh29g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ie7P+oiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAEA606A31D;
	Wed, 16 Dec 2026 15:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ie7P+oiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A19B1F00936;
	Wed, 16 Dec 2026 15:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435559;
	bh=qUr7zf/FaLEvH6sPm9RhtN33lXc618onuOL6+/CiySE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ie7P+oiDs1Wh5SqlCJyvIVXQI+hdyZLlsfXw1/wCgjlz1lPbysRhvvaD1lPGQwR6q
	 5wsxDTr3as9D5OaAIhHSDzByFTKtwOzk3l/r7ITTxc5Ww8UPFdJbIgR3CZTSWPgZQO
	 ZIovqWHZYeNIN4ICRSej5g92vG7F/IhdhlM0kcJU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH 7.3 0695/1124] drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
Date: Wed, 16 Dec 2026 15:47:16 +0100
Message-ID: <20261216145400.163442419@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

commit 62279a76302ad4a16b277037b09be12eb6a1f867 upstream.

A userspace mapping of a BO can outlive the device, e.g. across unbind
or a PCI slot reset. After drm_dev_unplug() the fault handler only
installs a dummy page, but ptrace, /proc/<pid>/mem and
process_vm_readv() can't use get_user_pages() on these VM_PFNMAP vmas
and fall back to vm_ops->access(), i.e. xe_bo_vm_access().

xe_bo_vm_access() doesn't check whether the device is still there. For
a BO in VRAM, xe_ttm_access_memory() then either goes through the VRAM
iomap, which is unmapped on remove, or submits a migrate job after the
GT has been torn down. This applies to GEM mmaps and to the OA buffer
mmap of an OA stream that outlives the device.

Enter a drm_dev_enter() section in xe_bo_vm_access() and fail with
-ENODEV once the device is unplugged, like xe_bo_cpu_fault() does.

Fixes: f85dc3c5abdd ("drm/xe: Add xe_bo_vm_access")
Cc: stable@vger.kernel.org
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261124201150.405479-12-umesh.nerlige.ramappa@intel.com
(cherry picked from commit d9723dafc5897ccfbc8a91aafded34c06d151792)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_bo.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2294,9 +2294,20 @@ static int xe_bo_vm_access(struct vm_are
 	struct ttm_buffer_object *ttm_bo = vma->vm_private_data;
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = xe_bo_device(bo);
+	int idx, ret;
 
-	guard(xe_pm_runtime)(xe);
-	return ttm_bo_vm_access(vma, addr, buf, len, write);
+	/*
+	 * A mapping can outlive the device. Once it's unplugged, VRAM is unmapped and the
+	 * migrate engines are gone, so refuse access, like the fault handler does.
+	 */
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	scoped_guard(xe_pm_runtime, xe)
+		ret = ttm_bo_vm_access(vma, addr, buf, len, write);
+
+	drm_dev_exit(idx);
+	return ret;
 }
 
 /**


