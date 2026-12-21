Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869832;
	b=3lE+56NuOHy9Z+uKEQnfdjDdJoOw/QlvLhvoptx8gl9bSOM0KYVFLRwHJEuZp0jXQILx
	 WNA7/TVa5b+ZUZEZia+V4i7h8Uh0+5/8CaC72zr4J/vYL2/QvCIlpu6nUZWXBZHjLfJ7T
	 EVj61w+MUTbxgT5eKVafx9JAxji3q1xcEEd9icqGEAGT7GgHGyS4WdeIcwNVT8itvoBAG
	 BVFg1M7PRQ6XiWKOvt7YHij7HMRcIj/TZM5wt1gKCECX0TjTjA4EcGKM13ON6LcoeyAtp
	 p3CjYrqqxtGJu6jjfHfDvTXp+67+2wJI5f99RD8kVmG6xy3uhDH4/q8wPRr6BEr3iUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r9SYNN7ilmto9rld8rqg3Sw5B8RJgltSpxUsUEvqPB0=;
	b=bVtH6GYkbk4VDUGI74ADs+FDuTWrAbwDah+tdZKRvr+0KC2LYLtaoL+d8TH1QJZcLeig
	 O9nhBbQQAQZIXt5IrTBfTSC2QKAErdRm6scGwUqHue7hTUY4/yEVon4/TIhd51QmFFzc7
	 HBcjDRZln3z6COSxKJpyN5ImCKIMak1e/LWJvy0ba+K9506PGRfp+q5pMnFaaWduF/+Sn
	 FVCzVuv1wFilzvLbLoinRB36wAYfjfywQ8HyqEYGx/IybTlCg1msRLdW8LltX9l5oSIr+
	 KPzj9T8WohJHUQhC0rZ0rkdHYObitVilL5ghih+7EKmqb6uXCx34PsNmyOnMAHAw18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="f7/lMCdX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74DB606A333;
	Mon, 21 Dec 2026 16:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f7/lMCdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15AEF1F000D9;
	Mon, 21 Dec 2026 16:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869832;
	bh=r9SYNN7ilmto9rld8rqg3Sw5B8RJgltSpxUsUEvqPB0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7/lMCdXRN66kM3vasSAtk4yIZo8Jz9vEvZ+iS6siwL56ZG4dYBbzbICfeYXTu89D
	 UOJ1JpZSO/gWqrugEYr5fWVvnImk9cjb411bfmeo0NmKN0MOCVXeYO1490BPP7Oihk
	 RfAUWnFeikX3muKMC+CajgjrVpv2sG3O5JNKMN9w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 194/336] drm/amdkfd: Report the full SDMA firmware version
Date: Mon, 21 Dec 2026 16:52:15 +0100
Message-ID: <20261221155107.878860070@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit 0241bc6db2207b2998b1d0b8a17e2f327dace167 upstream.

On Navi48, KFD topology truncates the SDMA firmware version from
0x00798e96 to 0x8e96. Store the full 32-bit value returned by
amdgpu_amdkfd_get_fw_version(). Use the same width for MEC and MEC2,
which KFD reads through the same getter.

v3: Also widen the MEC and MEC2 firmware version fields to 32 bits
v4: Print firmware versions as unsigned in the PCI atomics diagnostic.

Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9bf16f80de2226e6d797c6603fc9fc69e7fb1b05)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c |    2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   |    6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -748,7 +748,7 @@ bool kgd2kfd_device_init(struct kfd_dev
 	    (!kfd->device_info.no_atomic_fw_version ||
 	     kfd->mec_fw_version < kfd->device_info.no_atomic_fw_version)) {
 		dev_info(kfd_device,
-			 "skipped device %x:%x, PCI rejects atomics %d<%d\n",
+			 "skipped device %x:%x, PCI rejects atomics %u<%u\n",
 			 kfd->adev->pdev->vendor, kfd->adev->pdev->device,
 			 kfd->mec_fw_version,
 			 kfd->device_info.no_atomic_fw_version);
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -354,9 +354,9 @@ struct kfd_dev {
 	bool init_complete;
 
 	/* Firmware versions */
-	uint16_t mec_fw_version;
-	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t mec_fw_version;
+	uint32_t mec2_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* CWSR */
 	bool cwsr_enabled;


