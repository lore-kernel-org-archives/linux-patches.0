Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435296;
	b=sVVcaHKqQ3iyZ7g0B2FS81ZJsvRKamA2f49RglhsHecuuEct/HQp1geRL4kyr/UCMnGn
	 b8y7kK7lIE6pHaM+Lk7mCBfyx0FraOS0jvnvBNecQfbyabYGaEbm0+z0beqY9mqA6kAyX
	 xtHoctuiYsKauiFAn0Ta2UarUPXsGGpIk+tfXKibiNzqppK6yEXlz4LgBeejBEgkH8XF7
	 LKOEG3xLezKGmkfj4uWYoHhCgM+srIFcwv4kIR0S8ET79n1LIL0vC8JZLh3RpY2Y+laq9
	 Tk1tFQ+tkk/JY6b6iUyA3vd/0YTiAS+iQTaejAZ7sGdipMNpaarymEdffYqVpQa8qbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZNbmUh1/C2Fu5Pfm5NjdScg/yRLRtEPL4C0chVCp22w=;
	b=Eqrk1G5WgxZc6mr1eOCFLgfAVFP6oJIQAqXsN013tMDBr/46Nume7o7hvdRu1Y0TUBr8
	 b7fy02c4C6eEmulWCVlMa+Ts+Ao5AlhVPtN3SWcSvvLx9Lpj0L/zek1wnspFIY3uDFmJc
	 xFl1cf8gHizfhfEy1/0WFU3rXPrQjdGU+V/X3NcvmPJkO5ksyyuWtdb/epGxA4V7UqYEk
	 X08znDTrqMQXcn+AURyz3mv107CQ0E3+W3EJHVcVobEGk5/j6ZDVI9l+bySPJwz4o//jS
	 9QMfkQqCWBrPK+cv9BUlT0ZZWldcgYQIsMUk63PGP44y5ToeeYntpKYFVUKXyRU2NSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="GgZzxm8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DDF606A320;
	Wed, 16 Dec 2026 15:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GgZzxm8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 872281F01565;
	Wed, 16 Dec 2026 15:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435296;
	bh=ZNbmUh1/C2Fu5Pfm5NjdScg/yRLRtEPL4C0chVCp22w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GgZzxm8/Va//yuL/+fpPFHSJ2OxyP4dspG9YnpwX2vAY943Y8g1gm7HEvQcbp313F
	 S4cLjsnClgHMV5WRdr83z9Z38kxWayWzkEChVu0yV1TrFFrc6CV6zP6sKEkgq1Dxxp
	 udrFrjJo4wH3uPe9HXx1vPWio857ADfAgEf2n+xw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Zhu <James.Zhu@amd.com>,
	Vladimir Indic <vladimir.indic@amd.com>,
	Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
	Philip Yang <philip.yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0648/1124] drm/amdkfd: move TBA/TMA back to system memory
Date: Wed, 16 Dec 2026 15:46:29 +0100
Message-ID: <20261216145358.884966970@linuxfoundation.org>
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

From: Alex Deucher <alexander.deucher@amd.com>

commit c6250266746952fc8ee9f8eb109084f415a6b41a upstream.

For non-MI parts, move TBA/TMA back to system memory.
Results in GPU resets in some apps after suspend.

v2: add additional IP versions

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Cc: James Zhu <James.Zhu@amd.com>
Cc: Vladimir Indic <vladimir.indic@amd.com>
Cc: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Cc: Philip Yang <philip.yang@amd.com>
Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Reviewed-by: James Zhu <James.Zhu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ec2bd41d3c1f4c132752a99513e6c217044705bf)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1523,7 +1523,12 @@ static int kfd_process_device_init_cwsr_
 	if (!dev->kfd->cwsr_enabled || !iosys_map_is_null(&qpd->cwsr_map) || !qpd->cwsr_base)
 		return 0;
 
-	if (KFD_GC_VERSION(dev) >= IP_VERSION(9, 4, 2) && !dev->adev->apu_prefer_gtt)
+	if ((KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 2) ||
+	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 3) ||
+	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 4) ||
+	     KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0) ||
+	     KFD_GC_VERSION(dev) == IP_VERSION(12, 1, 0)) &&
+	    !dev->adev->apu_prefer_gtt)
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;


