Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439017;
	b=GApXfmGGwgxJuFV7WVbDhfCC21kXd3shwgYdxzrNyCv1aoCBKsBr5XeOepc9gvmXMoUE
	 lEwROugw7QNalFZS8HTVubTaLU2I5lQK9XAgStCSZDtXCeLaKgnnfMglKF/Tka3OU11rx
	 HbPZ3bpEDkiPRtmHCJ0/8U8GveF/xmnLMVWiEZ4b5mdfZVx+AJPD0sKfWSXYKoCMq7oXf
	 aOj+8WaPYBIci4IwFas0mclVB3m1DiErzdgPSAkIWCna1z1ImXZFnlgqPSiZzThXxgkkM
	 QE7vfsmsp2tVSVMbcL9CBEFddZ0aoLrQsQEBohLi00mYLHPB5s15e8NorqRuA9wODoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=v8YMipy6PmeoPGzVIW9ABkz9F3K7q5pSjntJMMFQAQA=;
	b=ENEjoffx0AS1t2C5GtYKB1PCBO7ctNjeKygmq5qHOcDZZJlCgb6TD2kgcsoAuj5orva6
	 elSTbfMsKfQ0ROxxEQSSXDgkjxWtw080hSJliAu5OPhRWihi6fSDqO9QEJ4XKLu6p5rvL
	 8PpDCSvV3BmLiqLW4HeKZl6f5sWUbl62NJNRmEgTTWXWrRxOfCmreO5eZYFitd82D2h7D
	 c2u1DGF+j8TALR10oC4rktFP3S84/gXOkV8XDXtTlVZ8jumzwCkwz8R6CcRR0M8p65KJG
	 MiZiLA/IdSXSBj/V8madE6gH/bLQt2k2l4DZpS2V6AZl8ngNB5Vo0XPcq5CB0px7kUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WvR+3QLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B6C606A31D;
	Wed, 16 Dec 2026 16:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WvR+3QLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E231F01568;
	Wed, 16 Dec 2026 16:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439016;
	bh=v8YMipy6PmeoPGzVIW9ABkz9F3K7q5pSjntJMMFQAQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WvR+3QLHwPcdmrzh809KF2fmQckwikymjscQ3zvyDvNU9zxG0NICfOXDnDhQeWG72
	 LCJV+2I8OcLBKQoS+Ev0WW7HmG0zPWAZz/4kPb4PaycFX4/6knODIqLaiu8OWRyaVN
	 KxJf+hMX12QExedPqOXLfbYXVYOLCK8L0k3dOykw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Prike Liang <Prike.Liang@amd.com>,
	=?UTF-8?q?Jakub=20Oko=C5=84ski?= <jakub@okonski.org>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 547/986] drm/amdgpu: allow dispatch tunneling on GFX12
Date: Wed, 16 Dec 2026 15:46:46 +0100
Message-ID: <20261216145342.061392890@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alex Deucher <alexander.deucher@amd.com>

commit 12ea70c744ec2a415dc1201ddfc2f92f34ba8905 upstream.

Was implemented for older gfx generations, but got missed
on gfx12.

Reviewed-by: Prike Liang <Prike.Liang@amd.com>
Suggested-by: Jakub Okoński <jakub@okonski.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 97415bca345d1eff5c683ed4fcbefb0bb8355d17)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3183,7 +3183,8 @@ static int gfx_v12_0_compute_mqd_init(st
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, RPTR_BLOCK_SIZE,
 			    (order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 1);
-	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH,
+			    prop->allow_tunneling);
 	if (prop->kernel_queue) {
 		tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 		tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);


