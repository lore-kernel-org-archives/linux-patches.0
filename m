Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379484;
	b=RkpFF8VfeheS83wJ7iAhiJj5yhYidk6GDF/zwQbcONgtH7xNDjvP4Owq4rTOp17Kc1K1
	 nYJh13E3KdBhV2uTZZSYYOt/b1Sm18QtlpjwfcsN0VUTbpNeP0rc+Yj1RL5a08xFYYVOW
	 7uIeZtGhmtcRDIqiwDV6jd4kez4xY2nrYOjxNtsR1VZ6o5/Ay0a62ro5ilJZg9KKodJNJ
	 6X+tugXDvbCDTj+CLLMRijfog0eyFZuQXyobogMm0NeKWiuasCAU+aq1ykM/p57aTZKfr
	 hswMm6z0bB6ulAGFDdSrKGFDmIbs45cdiuYzgfalqBRPg4cpoDGE/DFCJyZCP0hSFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s+oKyVchwr22YZQyIxlhTzOAflSle6KjK2v2ZpVs6H4=;
	b=yY9Q442Q6f5FnuE7rPthwcubzdcEwMOJJmAKHxpRR1EG8rsxfL6D35gLKO6A6E/9YqYU
	 NVjKOCJBuXVT66LKa+wWsEssWXumVHqC/ojfnJqax7CMf1K1Ic8ypDp3B8IOuXOPoSy2d
	 20C5rF/YWedIugoZHyYbhX9W9bw9ju97geeque66O4ChgHE56FaeBO8GNoX1C9MmXvlZW
	 q09rPIKJD9e9Etf2koNAVFB0CFAyONM5ATKSiMvx7Z2YtLKqtIkSlOBiEZ5TYpILBqD+Y
	 A5zYeUd16eL/4cJ8lMBiuTIgXIpyYsHzuA637lnXAJ5PQClMzH8p8wUn17Ur4eTIe4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cxh+Zgle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34299606A322;
	Fri,  4 Dec 2026 10:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cxh+Zgle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77601F000C2;
	Fri,  4 Dec 2026 10:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379484;
	bh=s+oKyVchwr22YZQyIxlhTzOAflSle6KjK2v2ZpVs6H4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cxh+ZgleWaIfK9qY8lzyCGE9Y6oP6W63N0tWVxf9WZRAZa2oVNNLF+yGwBb4JPCeY
	 lzlcmwV1pSiwmE8HhbsNmm/IGTrF29zyPVRkilkPArA3DaAgQKUnACwGGIakcbXBMv
	 s/8UFWMVhGEacdBGQirUWf6pXbG9uKZj1foKHraM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bas Nieuwenhuizen <bas@basnieuwenhuizen.nl>,
	Faith Ekstrand <faith.ekstrand@collabora.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0004/1167] drm/amdgpu: Check cs flags.
Date: Fri,  4 Dec 2026 18:50:31 +0900
Message-ID: <20261204100702.165594932@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bas Nieuwenhuizen <bas@basnieuwenhuizen.nl>

[ Upstream commit f5ea64f9fcd921bc4e2307a262e19450b8a58524 ]

Had no validation before. libdrm_amdgpu memsets this, even
for the raw/raw2 functions.

We have a lot of functions touching the ioctl struct, no
strong opinion on where this is placed, but I thought
early would be good.

Signed-off-by: Bas Nieuwenhuizen <bas@basnieuwenhuizen.nl>
Reviewed-by: Faith Ekstrand <faith.ekstrand@collabora.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4d01e15e76358f60ef6734462d2b6d9972b9dfbc)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 6d42290d68fb3..f4e983d8e3fe2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -208,6 +208,9 @@ static int amdgpu_cs_pass1(struct amdgpu_cs_parser *p,
 	int ret;
 	int i;
 
+	if (cs->in.flags)
+		return -EINVAL;
+
 	chunk_array = memdup_array_user(u64_to_user_ptr(cs->in.chunks),
 					cs->in.num_chunks,
 					sizeof(uint64_t));
-- 
2.53.0



