Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439011;
	b=N1weNfxfzcdsmS+PZEBdpHwpqbliGFwJOa7mecU+lYdit52r+RaFDsZvF1IholMbaay2
	 S9TKPbhq7yeYitRUanBPFw58dU7cmb/PuIOTtX+Ly4LBETmL4FCCMm/r86LajpsxxFlWM
	 RFufjgxiznZexYAm+gulKI3j5JdBqeItDpFtRfIffxNyhSI4henQp2CUa86HBuX2iGixw
	 3JIRolOGszMw1rc3f/7eFEEZ13WNqXCw5VzeN1SENId9Ej/HugrK28/Aypco8B/Ki5aXJ
	 7id3YEkJ5rmxcuGYIbpo40v8Xn/qnBT0zxdP++YkOSHTxfKitvdbuo0c9+3DnnIN6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439011;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ciHGccCU25p4SLwLhR5crWRoJKW0cm4/6D+wHcj8nSQ=;
	b=ef7JGX+5q223U0zBpBYRoh3SpyTogoSF5xWCiio3zoZWOgg8aEsGVq1xjAo/jOhz027P
	 O+nDdoX4Ka5h2O9r4P7Byq/hgAvFxRB0tTs/HFF2WifWcjwleX0SRU6oUznjoMyG11D+9
	 IJTvYP3H5eZHpxFTR8pf7lcqnYH1YlGsMZKvzNqeLn6JTONr2QsnFtuE0EYIoksglA6Qg
	 jNQfnQHWxdlGGmP6Ba9VYehEuTSw++2nzWZ8QReLwu3B3MKFc1x5G1fDcFBFir5BnI+Ht
	 vCazRm7b34irIQCBBWagJali8PUneMBbHcstjPSk3QZrdco9WXEOzQZHQygYFg+H36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bYtV3gye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A779606A320;
	Wed, 16 Dec 2026 16:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bYtV3gye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD57C1F00936;
	Wed, 16 Dec 2026 16:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439011;
	bh=ciHGccCU25p4SLwLhR5crWRoJKW0cm4/6D+wHcj8nSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bYtV3gyed0q4rfauPUtvUqX9NKV5doVBQ3vKgRfkOJt/hsO+uPaLb/HofBKF0Wr3d
	 d2w1Qx7vmH3rFN7TQ4MhmBNKgOnPoakvIZipZgLVjqtIx6vfezxzIgiqWUItzXIzFf
	 1G2WySHKHaYgJAy2FHcBWC7KIVuuPw7iLKqwag0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	chong li <chongli2@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 545/986] drm/amdgpu: post the ASIC after the reset done at init time
Date: Wed, 16 Dec 2026 15:46:44 +0100
Message-ID: <20261216145342.016465879@linuxfoundation.org>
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

From: chong li <chongli2@amd.com>

commit 458fbc43a2631031219794deaf1e7b67669349b4 upstream.

When the driver is reloaded, amdgpu_device_init() resets the ASIC but
does not post it again, because BIOS scratch register 7 still reports
ATOM_S7_ASIC_INIT_COMPLETE after the reset.  psp_sw_init() can then
read the PSP runtime database before the PSP is ready.  SCPM is
detected as disabled and the PPTable upload fails with "Failed to
transfer pptable to SMC!".

how to fix:
Set has_hw_reset after a successful reset on init, so that
amdgpu_device_need_post() returns true and amdgpu_device_asic_init()
is called.  The ASIC init returns only after the PSP is ready, so the
PSP runtime database is valid when it is read.

Signed-off-by: chong li <chongli2@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 277773a29c7f24dfae124ec68de1bbcd8531d300)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4794,6 +4794,9 @@ int amdgpu_device_init(struct amdgpu_dev
 				amdgpu_reset_method = AMD_RESET_METHOD_NONE;
 				r = amdgpu_asic_reset(adev);
 				amdgpu_reset_method = tmp;
+				/* Post again so that the PSP is ready before it is used */
+				if (!r)
+					adev->has_hw_reset = true;
 		}
 
 		if (r) {


