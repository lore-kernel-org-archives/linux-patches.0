Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441652;
	b=pF8TN1bbKISzuaxjz1QDbNmI/tCqsOzxIJd9CD/DF9mQfhBAi8A6loCp6pEmgbfaYWeB
	 YScft6Cne+pFPbBDfBwwTvQQPr2NoSQHd42d49rcT6BQkBqN8Jhw9SRe8w8Mrerdu7u0B
	 vZQipKulyr5emafoY/L7gmfnzHv2R25pgQaxrRbYSWUm+9ncRPRZRCZ0CBs5374hopShy
	 5ofZaA1HqQosckgbC5l/x3fH5xBMZCF8IIHG+1RxlkKYhnheehMEI1H4ZKUg3F1Y0dJ5U
	 BS6LcyMmYNtWbZkowxPsWnHRfhMLGPCiNXapQAuUmF3S2FAvnaqUJUAQjW8NW1oA+qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sd0kZbDe4T7LArbcMP/Nva4cwSYKJ/9w//q4O8O6Df8=;
	b=VvnA7Zlqs3GYhTH/Ko5ehpMo7+6Z6H5TO6J3l+FSlL738bYFRDXaLyHNpDuueR9/VRQd
	 0BsFTTSH/EX+vmVvdAfSkh2BToAW4QHatEWHOxxt1Pe/2xiluQ7ULoycCXzPWz6Px+lFD
	 /ecKta3el2buL10QNlix4UlqyThSp0UPW5MUl3TVbtW2GeaR82niBC7CUNSfwHbL3WlL+
	 sZ6Y12RaSGf7Jl7rcSND+ofCrHsZCwAUMtqCDTauY0EP/EOJJuBG69kHg/bThDmRiLNg/
	 8/14MUapUmj07/K+OeCzGyuhGMdiGgMkTvk65M4kMIJvQ9QY5qVLdYeJp7gHSqtAtlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vPyIpvze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB26B606A31D;
	Wed, 16 Dec 2026 17:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vPyIpvze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F3D1F00936;
	Wed, 16 Dec 2026 17:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441651;
	bh=sd0kZbDe4T7LArbcMP/Nva4cwSYKJ/9w//q4O8O6Df8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vPyIpvze2lCabJsQrhjGXlaav4Bkf9dewhBgatvJKh48LgoNlZoIKMKzesO8nrEh6
	 4chvG1bLTaLCgsnrNEZvM0unKaGo+RIBi2Vj/D3gINyjpA6XOuxEPuIlb/BAgNlaeN
	 PR5AYd/FSJv+LsPSSB/ErnD7CeKk136j2I/C2MNY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 499/747] drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
Date: Wed, 16 Dec 2026 15:49:29 +0100
Message-ID: <20261216145319.411478825@linuxfoundation.org>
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

From: Perry Yuan <perry.yuan@amd.com>

commit 78d6ce3c0ddd98fb2c96f7319a21ac9cdd82be26 upstream.

copy_from_user() returns the number of bytes not copied, not an errno.
kfd_criu_restore_svm() stored that count in ret before overwriting it
with -EFAULT. Test the return value directly so ret only ever holds an
error code.

v2:
- split the original patch into two, one change per patch (Yifan)

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ac886aaae63ef5e57c71ffc0b4177e1b09dd2b43)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -4149,9 +4149,8 @@ int kfd_criu_restore_svm(struct kfd_proc
 		return -ENOMEM;
 	}
 
-	ret = copy_from_user(&criu_svm_md->data, user_priv_ptr + *priv_data_offset,
-			     svm_priv_data_size);
-	if (ret) {
+	if (copy_from_user(&criu_svm_md->data, user_priv_ptr + *priv_data_offset,
+			   svm_priv_data_size)) {
 		ret = -EFAULT;
 		goto exit;
 	}


