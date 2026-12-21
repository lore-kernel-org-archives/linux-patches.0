Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868951;
	b=h75xbZXIjHh2dJqOY9CDh2SGGaVLTcw9ZYojVPhrR3oOgNPQLwJdsl0R4x1lUFFqOxJB
	 t897p0VpywNBiqeUGYtGqpMsmxAmfvjXcyyoI1E3Gtch1D9Wsbm0jCNU7wUsTJhLQVZnQ
	 eQs6MeCVHG2z10U89PL0n5rdtGjH2KETetHbB6zPppjFvRtKuq7RlCP8R5QaUFWX6uM+0
	 YAqdMQ7QMH+KzCTs+Iv8stQiCZ6haSHs3JNxaYzMBWYR4JuTuzZ0b/s8vnJI7351tHxRh
	 9MrmpC87myf4B79jWedCtPjjqYs4xd237rJCU/zxYHmUYGwCfBK9bI0CZuhFhG4Q7fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=USLb2RCtDIwIAQIyDN79vGWyIQzCeRHw76+v0PtLjXA=;
	b=zeWzSCFuKweV83sMsxXOMu5LQmPizJfPD/ftwzxcdL0/ewrgEvPIKXoBOXCROBVRKxbe
	 ULHX6Pd+zdGQApvX2G1UjEO2i6vQBoUQWuVHImWtkvGqH+0pIM1H3XzXfZilY7JtkcKD7
	 2LN6xoylWsg6XqT4yWqK9pHgIJgMF22oCjb9GpkQwpqKldqL+kwiGWJIsUmENdMmKqfrw
	 V09UGZ4DsVZl75HBoLPkFJUBK+0nIQGe1gfKqLBBoyuiiiFE5EMw/lcLqhK5B+KxsgNuS
	 H2u0+5JE+TsTozH3p8nwRCD4yuXdfI+cRrUq7hL7RepMffmKKaEGGU2+GLAV7DdVWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDI2ptJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621DF606A333;
	Mon, 21 Dec 2026 16:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDI2ptJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9DF1F000D9;
	Mon, 21 Dec 2026 16:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868951;
	bh=USLb2RCtDIwIAQIyDN79vGWyIQzCeRHw76+v0PtLjXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDI2ptJqDZvIlKLfFGGA1ccxoBo4hS0tTqtVagynPuyOtea06tc5EKsk5fjUqZ/AO
	 HCnSSTs2rXuZ+rRd4VaCbfrbUDi7YI15OH91FPJN5vG9yZT9SXUTI2rjd3xfJduqe3
	 2sQBXWuXKgAPcyvyiTkJzu5fXxYvdzQrd5TuNxSs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 201/359] drm/amdkfd: Report the full SDMA firmware version
Date: Mon, 21 Dec 2026 16:51:41 +0100
Message-ID: <20261221155110.735818514@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -779,7 +779,7 @@ bool kgd2kfd_device_init(struct kfd_dev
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


