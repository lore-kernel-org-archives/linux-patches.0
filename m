Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441629;
	b=DJCEUc8HPSWTPW4JqoNdX+715JEJiQMQhkupQxRFDyKVgYQ7VGyJW2y7y4d7ikswNMf9
	 eqOZp+H4Z91mfVXjmtVQnM8bER/8fWPEVc4CrPwt7bSRjlKnLcY8qsal8vslWjm7JlMN/
	 ji+AG5Rapy6QN6QswnnPAmWeEkbq4bU+hUGV4Ny+eJouElLG9kGXxUpjIUS+U9M1Dh+35
	 HGLoBc3HWuhQhegkRKwIpZiWJTqIdB4LsQBmtly1lY/gkpkTOZYEn4BqMtyrrM1upynDC
	 WL2+nlsfUjcHfEeokU0EZ3cA8AxdMMEB7vsDjO60kHWmb9uJdOabtrEfXkJaAvoq+HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UCqqnPwcTw+Lu+K+P+05kH6KRtr09gVZWwWhk9py/yU=;
	b=tV0rj84PNjM1Wt43yrLPs1sxp4TRr+sJIPfLgOeyvl9F0iEfIUOIHTAdm6UKbjtKagH4
	 Neyw96BADt4VZVWcsFdRRrnsuHvcOl8lGXoQ6gXsopTwXXRwINq3nSRIeOajBYeD2aqkh
	 nw3MB9HTAEs0vXVpZGHm6oztuO2LVZKziZuCZvIUa0DdUwFI+GKBTuVUIZzCbAefhlNiB
	 95/M5XYttTUFvXtwP3xqxwm1SrAnVLBnFKNqsR/k6U/zzTZyfYX3i0jlMa3oZKzcaYJLO
	 oFR/3AD02et+3H2Q/AbHA5AVyWz6dBSRTy6a0S/+zX4fUvpy86SUwwmB/KK/eMDhixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fLxpK4JS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8009C606A31D;
	Wed, 16 Dec 2026 17:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fLxpK4JS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31D81F00936;
	Wed, 16 Dec 2026 17:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441629;
	bh=UCqqnPwcTw+Lu+K+P+05kH6KRtr09gVZWwWhk9py/yU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLxpK4JS2tzJBBQ8f6UvCCDL7+1D/LC1ePYWJVgt30VVDI+Iz4LWb68fqa9b7zKR5
	 PoMR93yhziFyIs/G5UxrqdpnwrCiWD0rK5ZfAHdUsydaizSvXCSP7Cvbd7iHy0uqvP
	 /ogrtLBkFXO/YjTQDF7rktrp/AsV+1gg7VNmrwOI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	chong li <chongli2@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 492/747] drm/amdgpu: post the ASIC after the reset done at init time
Date: Wed, 16 Dec 2026 15:49:22 +0100
Message-ID: <20261216145319.251100080@linuxfoundation.org>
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
@@ -4494,6 +4494,9 @@ int amdgpu_device_init(struct amdgpu_dev
 				amdgpu_reset_method = AMD_RESET_METHOD_NONE;
 				r = amdgpu_asic_reset(adev);
 				amdgpu_reset_method = tmp;
+				/* Post again so that the PSP is ready before it is used */
+				if (!r)
+					adev->has_hw_reset = true;
 		}
 
 		if (r) {


