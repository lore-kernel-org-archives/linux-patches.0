Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436532;
	b=2BBOPMiYC6hB3PjAfr2gLwQXweZMbL7oNYjc57F6wWEhJXfoFClWdO8xsUz9PTI3pFaW
	 WrKxfnPCaRCI/MOuLGzXkMC4RocLAZGCuX/eRcwdoJlm0ZJQjKl0d4QylMZi0FmLGbVfM
	 WwgT17siUzu6kwoYvVLh0iULdrmLjlb2YWF/VB3z5oPgeNE6ngT1C5lcxoR0Y45X2GuDe
	 v8Z103Ml3a6hBExZJWcaNODQlxgrOYB2XbNybpu4X5rkPflbx0wo/GwG7mFBkNTUENJvC
	 pIsiPFYlIibPjcQHNH9lsuHR0eR0kWOHhHxn/nDFYQIR9p1snYBkVSClzFaC7lpIRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TczLQHTAxsCwrOTE3+Dxtl+0gASDH6Ly+95ZNeuLhdA=;
	b=aY9kNglLqmEPK6EZOdUPVASt+BhkRYgyEDTxVurS1Cn6QYVosMy3ID1jwORUG45YZu/Q
	 k4jzn01pP7WKMqFaFoAH9mfg5cuf2tvfwnj4ULOW7rXfpOv7L9JHXY7UL6MkTZRI2siT7
	 3w5lJp5M+75+jUwXslA1aF0ZU6VGKehz/a4qCAB0F2nj2hQm+GqS2pU2PNmQ9+2b4LC4n
	 VmTqimxSGzEUWrquAJP2ZtSMygKJjpGax2h4u1UcoY4+AJcwiLOf7vj93Vnk1fVJlMNn7
	 3EqwckBd78cK7lKdcUht7BJdeqVcQOY3dOP3qbJk7Kdwm5zCPmdDvPvKz7RFBCZx4qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YsUHj643;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ABA606A338;
	Wed, 16 Dec 2026 15:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YsUHj643
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B23F1F00936;
	Wed, 16 Dec 2026 15:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436531;
	bh=TczLQHTAxsCwrOTE3+Dxtl+0gASDH6Ly+95ZNeuLhdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YsUHj643pwssvZ0HE13558fgeDuOs8yRyX4pWXf3iPHqUbzZwGdK/b7fZMV270Ii+
	 6GacKkWUAODCayKH9qwrronS0KGdJRJiRXl0/MCjIdhLcLVDSBFl+xO/N72TaPWkwe
	 s1pGfUosvspFQVHa/ZNG5cJCT+LYpgurg4BNaizo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Prike Liang <Prike.Liang@amd.com>,
	=?UTF-8?q?Jakub=20Oko=C5=84ski?= <jakub@okonski.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1089/1124] drm/amdgpu: allow dispatch tunneling on GFX12.1
Date: Wed, 16 Dec 2026 15:53:50 +0100
Message-ID: <20261216145410.104934163@linuxfoundation.org>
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

[ Upstream commit ac1e6e46944777ee58037b3be1dfe993318eba31 ]

Was implemented for older gfx generations, but got missed
on gfx12.1.

Reviewed-by: Prike Liang <Prike.Liang@amd.com>
Suggested-by: Jakub Okoński <jakub@okonski.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 88c07946435c6277416e6cf9e6dfa6d2902eac38)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2511,7 +2511,8 @@ static int gfx_v12_1_compute_mqd_init(st
 			    (order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 0);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, SCOPE, 3);
-	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH,
+			    prop->allow_tunneling);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);
 	mqd->cp_hqd_pq_control = tmp;


