Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868916;
	b=bref1eaznEUaGPwU2uU+o/MjiamXnwqet03334r/un+KwLg8Bf/3D187TloMtXL6IRVu
	 EjhwVn7h8RL2A0YP+SXhQnxofJLeWv8nyl5pUKj+jhwo7x933StT1FpfXFG96WPxdaxx5
	 81vJYsX26by3Xj3DOzqQE1A+HdqtR0spzy7pdLbxaiB2LNcBKnMa2DMtH9jPO6jDTo6Rx
	 xIS4eJ2qceb1Mf9A1TfUzxAAdv+TruJDSDNbP1p2bSQ06/nBJarJMBxEiP2dDoBZN+xpm
	 V9P6EylDLQtJm//1rZUNmNOt19p6df+A9g+1WgwhhFWlSwpcU8MCTyB2l3iHFFZhIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0TJr7cvt/RuS5K8kpb4hFlttLkUJBZ1tCH9Frhkhtdg=;
	b=QChpbnxZNHiGEls4iNYwmEJ1bhtqdj8Wq6yDnN8T2FzmPWxDV5mTkiRVJkBMVozzGS/I
	 PJpgnD5GOak57RaARVGY0Lyf+OI6jrdxwRgwU3j3Jaxd66syN81CG7HWbZLa59uBg3z/r
	 dNEP0e4Lq7/sNAa3rTxJWrwwpgqDTjmRUIejkGR0gbTwFdJRBtR5ebNab1m6EHGhMd7Y9
	 IEj8n1nAvqmqUDasatJIQLvQcO+KwXs4f51EbAebqX4ZvihgUHUDmnfZK72RAyhn5ah8Z
	 IbGK+aRU4aG1eG4dfmSSLF1c15fqZ7h2NxFC8ZM7Ah/X+Tor1BJCqa6J+5fWojtELaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEargvqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD9F606A31A;
	Mon, 21 Dec 2026 16:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEargvqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F3A1F000D9;
	Mon, 21 Dec 2026 16:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868916;
	bh=0TJr7cvt/RuS5K8kpb4hFlttLkUJBZ1tCH9Frhkhtdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bEargvqAzLRNeQg79RBCD6I4VNQr79O4Z8k+1gUe9P3p86R57sGHF+CdBwLByjaGM
	 pHJ04pdpyVHV6twPRfwG3Q1X+eEQ2dKK1MKGl1CXbi41nxJ3bQO3HhzvOMU67lE7qT
	 /yHu4bsjbCQZEgy3hslzPbAm2VCTQ3+PodUNoLTw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 189/359] drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()
Date: Mon, 21 Dec 2026 16:51:29 +0100
Message-ID: <20261221155110.465105037@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

commit e46a0316bf401cc4258aa989876cbfc4df9d1e0d upstream.

Presence of a task is a better indicator whether something is a userptr
than the address of an userspace VMA.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Suggested-by: Christian König <christian.koenig@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1bcf9a681dc19bc41eab4cb36aa23fb802ac10f1)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1410,7 +1410,7 @@ bool amdgpu_ttm_tt_is_userptr(struct ttm
 {
 	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
 
-	if (gtt == NULL || !gtt->userptr)
+	if (gtt == NULL || !gtt->usertask)
 		return false;
 
 	return true;


