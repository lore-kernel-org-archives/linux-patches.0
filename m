Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436529;
	b=z5+jpI2nfWXbeR/YhFikE/iKoXDiUlDSA2TFphafzSmrjCWjiSzfDH5rVCGSVmp/oFUX
	 6jcxl/wkTi1JQXVTjfvfUJEq3mbHzBdHQsoKyM7S5hfWUE4e7Zi+UT+lSLL9E300VBRhD
	 bEs9hVs9nZmCsHk7dApYzOAGWvzXso1iwcP9wbsN9xq8GUYD23wRDcIVblvk3t2sCGfjF
	 4K0CCZdNcsisj8/M3VSEpc6y3Qtxf0YRggLFZrraCKICetl2id152rIqPypMaxb5wMONq
	 jOElr1uzVuso5N32THCHeY9ZQ/g7DIiPlrG65UIGICl+U4ho68MG/LkYBIASSVcHPSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s891MQS3s1BDfYFWZD+wd9UOU+T4UJkerCUloHjiWz8=;
	b=bpg0sQtWqwZyZ3l3RZNVVCkMCzJ0xpJ4LyepnGedsEwIbN6aRqCNo4Oh56ya63NGWBiu
	 seSJJU5oq73d/y4NIerjZTnU+Onc4OTSP96K/wQgOCGSHkU8M/VX5Gnvnj3aejgihwQgu
	 MwXGU3MX87EweuUYxV9HHqOuVJFJZvpESwpBcgr9RuNqV5PDRSIOBktElVGeXz9mOB5lz
	 YUYehJY/I6bguQqVozagsE4AFKcCXvOzKcG9KYsghvf/veyJ6mBtECuGEpNcPH/sRU/5T
	 kryqlW+zQR2z318v0j3j+vkBih7sJ44dxSde3JizQjAuMPSIETBA+ufnpm5O/yzE0LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jz5jdmjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D46A606A336;
	Wed, 16 Dec 2026 15:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jz5jdmjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78AA91F00936;
	Wed, 16 Dec 2026 15:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436529;
	bh=s891MQS3s1BDfYFWZD+wd9UOU+T4UJkerCUloHjiWz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jz5jdmjHK2RiWd5H6R5QWOFBpXCZ56BPgpW8Ur4AK9/DHalE4NmF+5Iiv5wLT1Va7
	 CSgLaQUUsWCrrB6MCaev2Z6aGGgFuKP4vuTDrLoWX/ASmS+BKaM/ut10isD8nyNeYY
	 lmfbsqfFZbLY2qFzAlV4BWO0GdVQOQpGBXfIrBy0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1088/1124] drm/amd: set CP_HQD_PQ_CONTROL.SCOPE for PM4 and KCQs on GFX 12.1
Date: Wed, 16 Dec 2026 15:53:49 +0100
Message-ID: <20261216145410.078684614@linuxfoundation.org>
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

From: Mukul Joshi <mukul.joshi@amd.com>

[ Upstream commit 977b7437170ee6903db83a0c32decd028f98076b ]

The previous change set CP_HQD_PQ_CONTROL.SCOPE=3 (SYSTEM) only for KFD
AQL queues, but PM4 queues and the kernel-managed compute (KCQ) queues
can also use non-coherently cached ring buffers and hit the same
stale-packet problem.

Set the scope for both PM4 queues and KCQs as well.

Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: ac1e6e469447 ("drm/amdgpu: allow dispatch tunneling on GFX12.1")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |    1 +
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c |    1 +
 2 files changed, 2 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2510,6 +2510,7 @@ static int gfx_v12_1_compute_mqd_init(st
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, RPTR_BLOCK_SIZE,
 			    (order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 0);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, SCOPE, 3);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
@@ -248,6 +248,7 @@ static void update_mqd(struct mqd_manage
 	m->cp_hqd_pq_control |=
 			ffs(q->queue_size / sizeof(unsigned int)) - 1 - 1;
 	m->cp_hqd_pq_control |= CP_HQD_PQ_CONTROL__UNORD_DISPATCH_MASK;
+	m->cp_hqd_pq_control |= 3 << CP_HQD_PQ_CONTROL__SCOPE__SHIFT;
 	pr_debug("cp_hqd_pq_control 0x%x\n", m->cp_hqd_pq_control);
 
 	m->cp_hqd_pq_base_lo = lower_32_bits((uint64_t)q->queue_address >> 8);


