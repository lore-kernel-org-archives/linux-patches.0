Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435270;
	b=3Q9vY/pjh5z6Cl3gDDwoQbLAVZZIS2QKE1T446M4FwmgXPlAouEUjswcWekh6EShAGLl
	 zQ3JuQG+zG8Wvlw1ym/eAYW7XYZsEceUPPDZecSG7Dr3/jJTQH+y+zyxGZmC8ZfooXBbg
	 lm/RgplMSTLQPe1B2aubw0yLIbrnLFut2wZpVCXmbII+Kf4DDeyXWSatx7PtVQMSbj+Sc
	 2Uui2UaWKeFMXNRaMTOHKD09TAQmcEWPnUN7grEzUzH6NojjKdldiTMlZW/N6LIcJzW6I
	 xuf06CSSvL6sF47j1P6oqL1lLSZj1FLih8n8NXKehmIV2PctIR5Onq7nrRiM6vTiwLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c9S/bWrF9XDyUSBis2x6VbUZSC2C/d5tywyYb1yXz4o=;
	b=SY8UcirhgBt0AG0lpAmq0j/aSgfqZBowAJHTYcz1UfsaBUPeRoukucAAMbPsai0mpRAa
	 ypCZmP8AlZg+MEpadniFKzlLGTmo7LMT7ZGASSKq3Uteexr62Wio78jhDje6YNgVrSJQT
	 shtQLfZoze7+NeW2MNC/wxFyUJJ7cLDEci9jFx96O6zF994km3KjKTIJXFisMeTURDuXq
	 6w+3N7IEF56Gbuj2DGvJWQtqFTu2MdVFislIFTOwS3KWBrsws6Urk6PNgADLlSlgXkEZl
	 x/ku2AP5+i4O+4DV0qSnLsqN2uhWBA9cia6y+SEEqqH5c52AK7JrdXm1eV7y8k9VHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KccTZDtr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC05F606A31D;
	Wed, 16 Dec 2026 15:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KccTZDtr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4EF1F01562;
	Wed, 16 Dec 2026 15:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435270;
	bh=c9S/bWrF9XDyUSBis2x6VbUZSC2C/d5tywyYb1yXz4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KccTZDtrMAM80/Dm98ZEh9ZrdknDzibX5RvlBI9h9FekT+8U8QpBlcKwiajTzd79g
	 9tUq7f0dhT7P/JFMGYJYkkJmsI9xd3djyn6EJysj/wVbgiJIlpFl752AgZmAO6Kuct
	 dDA/juuEZsYMQDRm1eVPqAx/4lB5JV/Y7TJKVaqM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH 7.3 0640/1124] drm/amdgpu: run prepare-phase eviction for hibernation on APUs
Date: Wed, 16 Dec 2026 15:46:21 +0100
Message-ID: <20261216145358.678109127@linuxfoundation.org>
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
@@ -2614,9 +2614,11 @@ static int amdgpu_pmops_prepare(struct d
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
 


