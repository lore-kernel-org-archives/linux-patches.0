Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380839;
	b=fbDZQ6MCkBDlQhTniToCdIKgQ08lcB6aywlUDBna4j42/7Gb26oHXUxcf/scivGTdKsR
	 3B2WF82i3Qv+5axzWQif17BRHOQ6ptF2bgS4UFfahrk7M68d5XmXPS5aMn7/Un817sH7K
	 95YR2g26ujNZCvJaZeJZIom95eZO+J9Rdrqi0HTQRerMD3HC0ciZzuhDlyHPRHVjS5gl8
	 Fshm8ja1M7ZTZ3Hq3b7vun6Iv27bfhFsbpx6VFt2zn861SOk+PkcR0KlaM/zf19gt1yFY
	 62xPl9r5zSbWcOfef1kuj7/RmDSNcWmePF7n3uekTN1oKcxE6PIiRXwq11e/Ysy84kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4z5VZZHfvcHd0jGOgWnPQ71ZCddJr4nEW3tW2pto/ME=;
	b=WmrRrd7wtNTluqsPf6fDS/8veFrY2j96KWbtAtwPYDRcj1Vw2oaJgvZhOt274iVYN/He
	 hO5LiehyTqM78bkDaIPw7Uj4/YGL1f5S1uNMb22htFdKJcNt/PZSoSlgjuAX30KncJhao
	 JReiTxGB6rYfLSCfH0hhNf91lUlN8jwSRaiNJLueuLBqHuoAlX4GDv6RUFn8LO3Nv5Ykl
	 2grubyAZ04jWENJwqNbFFSV3qUu8IoreTFDvi03yxRhIwcYrJHdkBdaVB9j6QPmyNg3Mc
	 XtjIXw+OuFDi0LzfaoCrmxE7vJBXAZDBN6uUXo1uzVPAAas4O8/IB6l9LpLCkccr3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hjQzhCqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DE8606A322;
	Fri,  4 Dec 2026 10:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hjQzhCqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96F41F000C2;
	Fri,  4 Dec 2026 10:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380839;
	bh=4z5VZZHfvcHd0jGOgWnPQ71ZCddJr4nEW3tW2pto/ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hjQzhCqrgQO3m/UilKvfvStj3+AOK1yibmo35rCGV9K9a3RnFV8CGxRa9L9fL8vkt
	 n8vsXCrtMzWgBYmX+xErUlh7yaajfLcPmT07Jl9E+EVJ++/24Mk1hP+h8aPCmwy47Q
	 lFSP0Gfr05QOtQOvVA1QKFDL2/8hNulNyoRxOSVE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 395/742] drm/amdkfd: dont check the HMM range when getting its pages failed
Date: Fri,  4 Dec 2026 19:04:19 +0900
Message-ID: <20261204100645.586341897@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit 264b67a79010cd3ffa85603d85e594867a45a01d upstream.

When allocating the PFN array fails, amdgpu_hmm_range_get_pages()
returns -ENOMEM before setting the notifier of the range, but
svm_range_validate_and_map() still checks the range, as it is not NULL,
before looking at the error. On navi48, setting SVM attributes with
failslab:

  KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057]
  RIP: 0010:amdgpu_hmm_range_valid+0x66/0xa0 [amdgpu]
   svm_range_validate_and_map+0xaef/0x4e40 [amdgpu]
   svm_range_set_attr+0x193e/0x4610 [amdgpu]
   kfd_ioctl_svm+0x137/0x320 [amdgpu]

Check the error first; it is only 0 when the pages were taken.

Fixes: c0de552910bb ("drm/amdkfd: clean up the code to free hmm_range")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit c7036242655cb2c6d14a0d04138536e1ddb5e42c)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1871,11 +1871,12 @@ static int svm_range_validate_and_map(st
 
 		svm_range_lock(prange);
 
-		/* Free backing memory of hmm_range if it was initialized
-		 * Override return value to TRY AGAIN only if prior returns
-		 * were successful
+		/*
+		 * Retry if the pages were invalidated after they were taken.
+		 * Only check that when taking them succeeded: a range can exist
+		 * without a notifier, e.g. when allocating its PFN array failed.
 		 */
-		if (range && !amdgpu_hmm_range_valid(range) && !r) {
+		if (!r && !amdgpu_hmm_range_valid(range)) {
 			pr_debug("hmm update the range, need validate again\n");
 			r = -EAGAIN;
 		}


