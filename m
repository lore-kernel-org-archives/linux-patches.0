Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435262;
	b=fnGPwuwUGEai3J90PH57815VueQ6KUVAc0q9W5RiXlM25D43HNyjvm7uSTyQbuH9Xs5S
	 xeXtuGVJx5OCxXW58sIq+/EAYQeysadhvr9VD7uZ+cXuSA+uQ1wwaX2B+/1Rqby+HNY7X
	 +jjFVW+XuVoGSD0R98Av/wLAgUde7ltsQym5cz+KaoNSlzfiqcOF7Z5xMYwzvMdmRORi4
	 WrFP1rOpb0Zj8G6SoaOm/9YeG1CQ+yZPzvjQz7ErMeP6vidjDa4Hb88VZ64QnBB0PFBOQ
	 CMPHVxPrpWoUc4wIKhBRg2Qay0BpG//TbVz3OFWdykwXwQ1Rt783GogMort/96uMjCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KhJgLfC6yu8BPmRgTXrvvaF5/Rz1lLdonOgYR10CEDU=;
	b=NCioloomwMg9CRTUUNRdLUNqBWDak+UBObdmwZKy1M/y79oAWe3VQfWnxVC2MbvQJNp3
	 fC5bECvcRvEiukYLa16YWEX/7jjmhtnYFL9ZondKZ4ySdnrf7ueTs3hqzq5riv1mUw7w+
	 gEP9HWDOOdCjXEkLqY0wKPMYtnW84VW7Yk2JTc4xcrI4c7OaRvOHFR8hKQUDaKWSl/RCt
	 3aOhfGnb41ZUPoA+msGaQ86I8jxhBE+QzCYBAFAvqLQpiRFFPTEpl83L7Cwd2YH/+x60G
	 ReIKbBYyuUWaSqdbr52PbbBGCFAwigH7v3Io4F0gPjwcdxOQZS4hsV/IhFFEmvNfuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pTzkOzx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788B6606A31D;
	Wed, 16 Dec 2026 15:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pTzkOzx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDF91F00936;
	Wed, 16 Dec 2026 15:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435262;
	bh=KhJgLfC6yu8BPmRgTXrvvaF5/Rz1lLdonOgYR10CEDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pTzkOzx0sY4Qh+FbBd8zcN7u3uHp39mzl+5l6xkvrrO6hjy+RYgekj2KjgkbF3hYx
	 7Aygv59BW07vLDSmI/pbq53QFguTOESIRp2+CfXtFSfCMR1T2kZMQbJqvRj0zfaxiP
	 abSul7qKbP8dQqKIc7Hte+1z88ThE3lPZ8wPQVZg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0637/1124] drm/amdgpu: move tmz init into early_init()
Date: Wed, 16 Dec 2026 15:46:18 +0100
Message-ID: <20261216145358.592663411@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alex Deucher <alexander.deucher@amd.com>

commit 825c746a7b35c3a900ccf64970cbfede7d42e386 upstream.

We will need the tmz status in early init for gfx11 in
the next patch.

Fixes: fec62b5e1425 ("drm/amdgpu/gfx11: enable gfx pipe1 hardware support")
Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ea17a494b1311c77a074e602a822340ee921636a)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -2104,6 +2104,9 @@ static int amdgpu_device_ip_early_init(s
 	if (adev->firmware.load_type == AMDGPU_FW_LOAD_PSP)
 		amdgpu_psp_init_fw_variant(adev);
 
+	/* Enable TMZ based on IP_VERSION */
+	amdgpu_gmc_tmz_set(adev);
+
 	total = true;
 	for (i = 0; i < adev->num_ip_blocks; i++) {
 		ip_block = &adev->ip_blocks[i];
@@ -3987,9 +3990,6 @@ int amdgpu_device_init(struct amdgpu_dev
 			return r;
 	}
 
-	/* Enable TMZ based on IP_VERSION */
-	amdgpu_gmc_tmz_set(adev);
-
 	if (amdgpu_sriov_vf(adev) &&
 	    amdgpu_ip_version(adev, GC_HWIP, 0) >= IP_VERSION(10, 3, 0))
 		/* VF MMIO access (except mailbox range) from CPU


