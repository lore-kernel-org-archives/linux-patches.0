Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379975;
	b=w4ouotJp9PcPbX4fD5IZTN8fZej1Cj8tDn42QuYIkSpd+EwjUVGt+ZqNK9RCxno0tOuF
	 ISkVReDmbm9qr5xLPFLKj3yR2loltD8L0eBky3CQ/nRRuEON7dAWXTYj4v4IXJG1j2W9M
	 2V2DE3L+e1u8iFRrOJceApYVxdkpEOTMgW7R5R3nLLT+86DcpSIXJX8OmWc0LaEb1wsZQ
	 JlOyGuQrCQf9fXRAXvBQmMXpubKWMHSXc6I/ENumtJnOTio3KCJuc94cj9TQKuAb0UWD7
	 Tqe8GsVpkLybYm4Z87YOmUUb23MOzxZDl7kiUps/kbq+7Z7l2uYrRnI5dCauyA3/65g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPIyVovzL21NQFY1ZDteWe4yxw16ydqel/vej/AnN1A=;
	b=ogcYHDPUDrRohN6sH7dbFED7hELmnvxnEFLBd7o6LcGFa5Bxc6T9UNKM+imo4W2Fw/3B
	 avnGzclNr5zejozwAjrR16Vus6x+vjmk7dfEKPd4yzNwSgmehW45BIiVVf7/8Ux5wvIQH
	 qUPP3VK3PFCKeTLQKhxVf24QpgUIPpBnWTY8q8qmqlC7Mgb5XSjwjIqs1lB05SommuS1m
	 T/K1R03fhqfeGDmgrZR0jde7N2Al9nKIjj2HAmFpVBhOC801rJm//CQelGonYslTAwxw8
	 Q+3cbGf0lBkqaaDCNBHuCjMam2dcN2bxLbxGxA5gxGiIhr0YozZ4R4AnR0P088EbxOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YjGpe5hI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D87606A322;
	Fri,  4 Dec 2026 10:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YjGpe5hI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592151F000C2;
	Fri,  4 Dec 2026 10:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379974;
	bh=KPIyVovzL21NQFY1ZDteWe4yxw16ydqel/vej/AnN1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YjGpe5hIsPmVV7JvQQvrQX0yC5IKZSFOk/DAbTHC4zXi5S1jZ6+9A6Obz5GECzRAC
	 u0rFtpufVwpfI0JqgVRE1qcSm7uI8MfB7+dV37FAk2SfAdZ6qbRtmbK7eY6bfsBvlX
	 0N3sNHmp/AnYGrhwVsw9CtPkor5w8iMW4lMQBkC4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 074/742] drm/msm/gem: Decrement loop idx if handle lookup fails
Date: Fri,  4 Dec 2026 18:58:58 +0900
Message-ID: <20261204100637.049879259@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit 31708945d3647ad29f91def9d40dafa149ac66f1 ]

In the out_unlock unlock loop, we should skip the op which still has the
gem handle instead of gem obj ptr.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/765328/
Message-ID: <20261102172001.508440-4-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 67de27c3ae550..f8892d78f37d2 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1110,6 +1110,7 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 		obj = idr_find(&file->object_idr, op->handle);
 		if (!obj) {
 			ret = UERR(EINVAL, dev, "invalid handle %u at index %u\n", op->handle, i);
+			i--;
 			goto out_unlock;
 		}
 
-- 
2.53.0



