Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387658;
	b=K1NZ39lypcWbfWIyj40BOKGL0Ja5rmWmg+8yHqdeUwNpqotAX8udF7lsB9Fj+GvKvPIo
	 cC1Vdq7K1pF43sxLRYRmA7j5YY2cYJzDNwWCjHzXvFDHe4Y6Vxbiy/kLUZtCYJ/vKlEiB
	 KGBDlHkSeKAnpQM3c49L/J//hZn6OxbsGGcCAx1tsdniShH07eaO0ROd1zB2TWgsc16sy
	 IYCG+uF7grmrMIag3V6ROf+vMtLW33QPF8CJTOqLeg8CbvIdyTWm62l3+LndeTCpRAxFM
	 W/pxbSv6St4AUQVIF+RaMdFWQBu+OfuTvV56GrT55XEV41sFpUYzzfj/b50/BA+VuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=miepoXX+YnHj0Ke1ib8OjaolBq14NUqcFOIKkGarWTA=;
	b=GE7Yeh6e63WVxMOpUmPEcZPJPfHihNIOIPd+UXoQgRqWEeyFO++wiy0iJPMji8LaRkve
	 p54C0SfbAPiZp6r0qowSnajgDCifHrr0VrGV89JGZqYuxNvRzqtT0kBHJY92OVjU8Kzqy
	 VvDHtDktT1htLZlWZMyE/6l2ee1npdAgEuI+SXP+8UuoLOhIqQupu6yKdOMnxT3j4qfUS
	 y/OMO21ABiKzkOKlW8IYOoiYGFNRetA9e/QIAJSTq+llWuCoTbV9tdLJ/aIdEyhVKsL0Q
	 YfujplbMYCjNV+dg3VodcGTZ6U8veEWSrXKBC9zuiC1yM8rCtH2TvQFe9pjYsTWG4GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyH8VbZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5BA606A339;
	Fri,  4 Dec 2026 12:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyH8VbZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 121711F000C2;
	Fri,  4 Dec 2026 12:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387658;
	bh=miepoXX+YnHj0Ke1ib8OjaolBq14NUqcFOIKkGarWTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gyH8VbZlHuHiZVdc1r7KhUxwozGWrTeJ3uqqe1RD3lEw1Vfyo8ie+VXWaXWMpQCX1
	 PMQ+lvSjR+MCamUYHx1OXT6Lwb4ggFlHCB96JBzAXIFuEokTKKHH2ilkPccwYrSev2
	 XRgIt12pgzJqCfD5oV3R+flmtHDeiDhDiHF38Ta0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Abdifatah Suruur <suruurism@gmail.com>,
	Alex Williamson <alex@shazbot.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0319/1059] vfio/fsl-mc: prevent read-only region mappings from becoming writable
Date: Fri,  4 Dec 2026 18:57:30 +0900
Message-ID: <20261204100652.531366188@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Abdifatah Suruur <suruurism@gmail.com>

[ Upstream commit 25fd8b27ee8d4f59cc2ad99cf67aef4570b82096 ]

vfio_fsl_mc_mmap() rejects writable mappings of regions without the
WRITE flag, but leaves VM_MAYWRITE set.  Userspace can map such a region
read-only and then upgrade the mapping to writable with mprotect().

Clear VM_MAYWRITE for regions without the WRITE flag, as i915 does for
its read-only objects and as fixed in drm/vc4 (CVE-2026-68445),
drm/panthor (CVE-2024-53071) and commit a5edadbae57e ("ptp: vmclock:
prevent read-only mappings from becoming writable").

Note this is defensive hardening: the fsl-mc bus publishes all device
regions with the WRITE flag set, so no device can currently reach the
read-only path.  The guard costs nothing and keeps the mmap() interface
honest if a read-only region ever appears.

Fixes: 67247289688d4 ("vfio/fsl-mc: Allow userspace to MMAP fsl-mc device MMIO regions")
Reviewed-by: Ioana Ciornei <ioana.ciornei@nxp.com>
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
Link: https://lore.kernel.org/r/20260929094848.7439-3-suruurism@gmail.com
Signed-off-by: Alex Williamson <alex@shazbot.org>

[ sashal: Replaced the vm_flags_clear(vma, VM_MAYWRITE) call with the open-coded vma->vm_flags &= ~VM_MAYWRITE; because the helper doesn't exist in this tree. ]

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vfio/fsl-mc/vfio_fsl_mc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/vfio/fsl-mc/vfio_fsl_mc.c b/drivers/vfio/fsl-mc/vfio_fsl_mc.c
index b16874e913e4f..cc3de911adafc 100644
--- a/drivers/vfio/fsl-mc/vfio_fsl_mc.c
+++ b/drivers/vfio/fsl-mc/vfio_fsl_mc.c
@@ -409,9 +409,13 @@ static int vfio_fsl_mc_mmap(struct vfio_device *core_vdev,
 			&& (vma->vm_flags & VM_READ))
 		return -EINVAL;
 
-	if (!(vdev->regions[index].flags & VFIO_REGION_INFO_FLAG_WRITE)
-			&& (vma->vm_flags & VM_WRITE))
-		return -EINVAL;
+	/* Prevent read-only region mappings from being upgraded with mprotect() */
+	if (!(vdev->regions[index].flags & VFIO_REGION_INFO_FLAG_WRITE)) {
+		if (vma->vm_flags & VM_WRITE)
+			return -EINVAL;
+
+		vma->vm_flags &= ~VM_MAYWRITE;
+	}
 
 	vma->vm_private_data = mc_dev;
 
-- 
2.53.0



