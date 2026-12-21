Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869815;
	b=l50xiiD9Ev4ljTaEJkN2fEF6TcTMWXtwjqGZQvRERb/2ZwQKZtIT70htD0pXt/1fDz+L
	 sn2Et6BiC0mvPSTMB39cxxBlhS6tSMtK1sIlLlqp7Ey1rqZofOa1SbGB4orWtk0QXaeV3
	 cE/aEqzCQeDnSQCTlpdIwBx5L/Ajh95QU9Or4ediBlvCfMbRcpbnNV9uVnDKHz+giVXmV
	 HySoDkGv1Z5ljlBs7Vimb9zodYq1b2CpIc0XnS5gLO8M3gLlDWY/rftuGxf8AxemIUYxX
	 jn4Szf8e6dil4zRXe/UihtjOB27zxg0bUvLkCHPOEM9k3jan3ThfoO8GCr15cxWobyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ds+YoAIzYRPAwyhoHBYx+VBUgThOXLJ4gXWvJpJlwMg=;
	b=UNMNbEpa2bQ5CaSv2/EhNzJpdVxZQdixwGru0uxOP5fC+yw5kSWP+4DPQx1sCdlIho2a
	 vfIRvhdDzMM64ykbhs2/M8bDnPPROEQkNU/CWpDseOHRQOo7CnIUcOZeNm32xINSuRt+c
	 ZNVSWRi0UgOvc6+JjXxtKukteXLCzCxEGyY5klXk7ugNoBvKeoVaGHrZSVIY0CKE82kxP
	 BXtlkwj6bzqVl56d1PIKuSPazpJi+TYsSeUeH2JPNUVWHbZiwkQfExSTuTEqyeinBUNIy
	 WQNutaUJ9mgX4MIptZdvKrtdcLRIjRjqEelO1qF/KTRYXWsL86yLx2HP89/BuBGFqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jkAWvnxZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2CF606A31A;
	Mon, 21 Dec 2026 16:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jkAWvnxZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7391F000D9;
	Mon, 21 Dec 2026 16:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869815;
	bh=Ds+YoAIzYRPAwyhoHBYx+VBUgThOXLJ4gXWvJpJlwMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jkAWvnxZb5kZbb9yLiFZ2jmz3ejZU4+G0A/cex2z59S85ams1mtRfIxbGJdCnLDSX
	 vI55uuEVm7GpsPsbp/1Kxz1eV4Tdf6wJmRWx2A22vg5appP4ckunDd5uZ+gmjsTYAL
	 CRd3ny5ceFk0D1JPaW5ZMTyoxTko0yTqjJW1gdnw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 188/336] drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()
Date: Mon, 21 Dec 2026 16:52:09 +0100
Message-ID: <20261221155107.705185634@linuxfoundation.org>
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
@@ -1361,7 +1361,7 @@ bool amdgpu_ttm_tt_is_userptr(struct ttm
 {
 	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
 
-	if (gtt == NULL || !gtt->userptr)
+	if (gtt == NULL || !gtt->usertask)
 		return false;
 
 	return true;


