Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439031;
	b=BqnPZ1Uu2eV3V29Xlf47SAQ7EEG33Cz6i1Mv3YsH7w1XhzUmpo+5pcoDESyX8idVJSw/
	 fDn7wj/Ows0CYj8BT2YuTyRi2pwPGpcS2F5hblsayfGNK10Gyp22DCakzDmZuLtm+6W50
	 XKKqIJb/GIWM01mP6JLFODvtEOnasA+6UWb/i8SoN24hNkA2rGeeHDkhP5i+mCpdoEMRn
	 Sp6VLvYkET5E8dZhQAy0SwrR+NUqFenUA1/G+6NpoZybeOUot1q39UYsX5MPDrS5zTIep
	 GaSM9FIu5UcT92db7SZ+KZWR39xXDYmm/nIWZpsco/A+wpL5nTb649DktjAtV+mhY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mlNiFmrHNHRO03Nm59wqiKXrAKlqr+FDRu9eJHninE=;
	b=4juo2ceo4PJOc0RQDg+1QYmpZiI/AdmqXALknURP0vIFzYyTu0zZnAFuI0VmZINNPT6o
	 FOt5/Bxim9EE+y7TyDrHztaFIWgoceZCOOwEQBzjIJVpqaCRpNUr2/fXNpFNG+z+hpyNn
	 Kxhf/YaeTnOkxR6RJglWhtx6wT6knM1TB5nnuT3JGj1UIJbbf6lWyQa5aQME6N1jR5K3q
	 MAdFgpawQWEJhBDw+NDPlA3Gh0JU/8LWAgTlAbHOOcy3Js7rqPUJN6CSshBpub5Apj7Nc
	 6i33hzVDJ9EESA2OTajnf/9Wz7bihS7inIj6qZDC7iF88robLmTEtAI/R5JIaKYz+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=buGF8rRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA54606A31D;
	Wed, 16 Dec 2026 16:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=buGF8rRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C0B1F00936;
	Wed, 16 Dec 2026 16:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439031;
	bh=6mlNiFmrHNHRO03Nm59wqiKXrAKlqr+FDRu9eJHninE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=buGF8rRCVECgAO0ubz5HM7Pw1owcwR97rm1Lt1knCcMgyt5dgYwyzenH9djRKn7cG
	 qXzW4JLqFLbl1UNFK0yiDN88l8sibrSHrkR6n3oePiGck5pMtGobcjdgQM/vmDjt64
	 8JjU4E+2NOr0pFB664lvY0SG3EFhHuIEz2uUMZ50=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH 6.18 551/986] drm/amdgpu: run prepare-phase eviction for hibernation on APUs
Date: Wed, 16 Dec 2026 15:46:50 +0100
Message-ID: <20261216145342.149119562@linuxfoundation.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

commit 8e81983738d6f3a494e0a7c7b2687f0e3b7ab1cd upstream.

amdgpu_pmops_prepare() returns early when neither s0ix nor s3 is
active.  On an APU both helpers test pm_suspend_target_state, which is
only set by suspend_devices_and_enter() and so is PM_SUSPEND_ON
throughout hibernation_snapshot().  As a result amdgpu_device_prepare()
is skipped for hibernation on APUs, and with it the VRAM eviction and
ttm_device_prepare_hibernation() that the PM notifier sets in_s4 up for.

The eviction instead happens from amdgpu_pmops_freeze(), after
hibernate_preallocate_memory() has already sized the image and after
pm_restrict_gfp_mask() has made it impossible to swap anything out.
Everything evicted into shmem/TTM pools at that point lands in the
image unaccounted for, and under memory pressure snapshot creation
fails:

  PM: hibernation: Not enough free memory for image creation
  PM: hibernation: Error -12 creating image

Discrete GPUs are unaffected as amdgpu_acpi_is_s3_active() is
unconditionally true for them.

Don't take the early return when adev->in_s4 is set, so the eviction
runs in the prepare phase, before the image is preallocated.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4711
Fixes: 06f2dcc241e7 ("drm/amdgpu: fix pm notifier handling")
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Link: https://patch.msgid.link/20261204-amdgpu-apu-s4-prepare-v1-1-1658fb81d9c9@amd.com
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9d51c9ed1cd033a1aa7318dee554635ca4a6661e)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2597,9 +2597,11 @@ static int amdgpu_pmops_prepare(struct d
 		return 1;
 
 	/* if we will not support s3 or s2i for the device
-	 *  then skip suspend
+	 *  then skip suspend, but not for hibernation: resources need to be
+	 *  evicted here, before the hibernation image is sized.
 	 */
-	if (!amdgpu_acpi_is_s0ix_active(adev) &&
+	if (!adev->in_s4 &&
+	    !amdgpu_acpi_is_s0ix_active(adev) &&
 	    !amdgpu_acpi_is_s3_active(adev))
 		return 1;
 


