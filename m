Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869822;
	b=FugkepXZmZHubmgDxdHQs4016/vaMqnwvF4hPGtwtM8cMQbV0DcfasFNFOX6LWgWjdri
	 Co1tZACRDarXmp/UunLTZH/EXxde/O09HGP+AX5ahgNW0dHgic27JWLNKjxoUlBiGq1Cm
	 rDpVXoHtyLMmvM2cLKHRFMJKCJdbwtiT7CzkVfbISBn22sn/Xa8sSLMbOQ6sVlndMZWxL
	 eVi9becDHj7ir1uRDemgHdW0uzzoYomw2xmaoUXvhRVRr2Nv6u01zd5WpVKGKfeI4kMmJ
	 vRcd2Lyzlbatc1WMyo/hdoFryypHUoklXZdRjpjgZdQZULP89OaYK73AWfu77rtQwVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I61JlpLwzs/NqWNB2yCDN7tQnLG7qggj6KhiKJcNYUo=;
	b=Ve9PzC8e7PuQv37crTpGKBarF3EwImFnYoKs64EO10d01zG5uu57cHwAUC9hmmwYC2b7
	 pUn2oVVOElvV6hV2G6L8MT1THNdBI2zRUl0ns4U6kR1Z6YVKgU+G4d5l2jnoXyCe4HLHK
	 pKElntQkAkgUu8R24osWoBZG8cgS6z6qrPKO07YO60XLDw/Ao0qrD1jrlixLa+EFRQSZv
	 UWrgCl2r3Ph/bRjzttBMZLj0nJAS6Ft1/TY0J25aR4Uuzquu/LCujzprkxoZ/uVfuz72k
	 Xa0Wdo5vNlzEmsSWDakqt1HJgZDhHT0gSsZ0UoGUzmXScShB8tJ665Jptev6RWB+5Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nqoACIss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CCC606A31A;
	Mon, 21 Dec 2026 16:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nqoACIss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3D11F000D9;
	Mon, 21 Dec 2026 16:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869822;
	bh=I61JlpLwzs/NqWNB2yCDN7tQnLG7qggj6KhiKJcNYUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nqoACIssy/hYS9vJe5nL5B1jQ4TUuvtbXze9wPoYbvXY8OTY8zaHE5vrsGfPhZ3hL
	 JOntzD0DirDf/mSst1BhNsbOJyQ/hvVWAoJ24pqxMWjc+dgV/WlgEgUOD22Av0+NjA
	 SDEKTnWp7PrX0GTaU/+VREXUaNqC9YcfBU9DWxaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko-bot <sashiko-bot@kernel.org>,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 191/336] drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
Date: Mon, 21 Dec 2026 16:52:12 +0100
Message-ID: <20261221155107.775000023@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>

commit d7e6a3ceec26b4acc111947bb8f889096b14f597 upstream.

It's explicitly disabled above but never re-enabled, assuming
that amdgpu_device_load_pci_state would restore it. But if
pci_clear_master was called before entering amdgpu_device_mode1_reset
the saved state won't have the master status.

Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261029152000.22001-1-pierre-eric.pelloux-prayer@amd.com?part=4
Signed-off-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 51b21678741c2fde75f29b0ac6f349d5827bb2af)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5883,6 +5883,10 @@ int amdgpu_device_mode1_reset(struct amd
 	smp_mb();
 
 	amdgpu_device_load_pci_state(adev->pdev);
+
+	/* enable BM back */
+	pci_set_master(adev->pdev);
+
 	ret = amdgpu_psp_wait_for_bootloader(adev);
 	if (ret)
 		goto mode1_reset_failed;


