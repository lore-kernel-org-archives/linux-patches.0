Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380018;
	b=LF+Ga3blM1a0fELI6nGAcWS/YDw63pGvzUx664veBMJWJmcKjWdde/C0cQb4XkwzeN2V
	 ISQ1m6UCtF6Kt/hThhxplKe2r3HT5WYtnx+DCrSRnI/d94KSAETTExGSb9yH5CMinZJT7
	 GTCdq9d9nq5yYc63W++tJr3ypor39VeOt7nJlkOK/T7GMF4fPN0jrDenk2HgXQjFOlB02
	 /cPUS5qQ97iy5AUggsbdpAwfm9G7F1xkzdlra3//yQfAPIhVfpIyoiM6+/rbuuTQPzdKJ
	 /7ow59JiRt8KabNZGwmvaSjQifF8CFGXruQ2xLWce5rlLwQo2xOz/PAcfEQa16g1E0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u/4Inx+ACwYn+9gOsbUpnT9SGgp0TMgGQVIGjy6KdgI=;
	b=h/TIgJaXQui1X89nVlnthcmI9TBHFmfF3vhAj8EJsMamBytRvoEnAuWlOATQIW4UKtuV
	 gp/026/kNQFgP4hEOuaief3PjsYNBuxXPSWml74IVUfwm8TVlzabiLZTucsn2EPGmgv6B
	 G4RVz2B5kZHnq29F2sIlLBR1jCo3LNPnHPD+jFZvVidJseYgFv10sBOZa4efVvFHp2QBh
	 EW64SVgD5Hpn00m3+uDEsH7BpyPyUb8qr3hMvafnWFoTbRKByxIAlu4z671oHPlFEKlPh
	 Sso6rEEQfYw77rpqMMS+41s32bFEe4JPa68h8OiidW8CjiNUK76SQe6tlO+me8qBATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p826vnQm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ACF606A322;
	Fri,  4 Dec 2026 10:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p826vnQm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE571F00933;
	Fri,  4 Dec 2026 10:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380018;
	bh=u/4Inx+ACwYn+9gOsbUpnT9SGgp0TMgGQVIGjy6KdgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p826vnQmtTSVTTZ72t5RfanOA6hvFhDPL/vORW0WzcLU1ZgdLl4EbDULivxguS56t
	 jPjsiyioKWCLpIATytF1yXmXUNxtTayo9HooHv0+jlm0w0QGznnTC3g06fGj0vR1J5
	 y9gE3YEElCc/OBIHw3yhreUmastUQXbp8PG4C6oM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Connor Abbott <cwabbott0@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 061/742] drm/msm: Fix GMEM_BASE on a8xx
Date: Fri,  4 Dec 2026 18:58:45 +0900
Message-ID: <20261204100636.701354893@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Connor Abbott <cwabbott0@gmail.com>

[ Upstream commit 6036663be30a411b895d4ce9ba4625abbec5943b ]

This was missed during initial bringup because GMEM_BASE is not used
anymore for textures on a8xx. However other things such as mesh shading
still use the GMEM aperture. Fix it to match the value programmed into
the registers.

Fixes: 288a93200892 ("drm/msm/adreno: Introduce A8x GPU Support")
Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/764371/
Message-ID: <20261029-drm-msm-gmem-base-fix-v2-1-26b338471b46@gmail.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index dadfe4c694384..f7882bb8028d8 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -382,7 +382,9 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 		*value = adreno_gpu->gmem;
 		return 0;
 	case MSM_PARAM_GMEM_BASE:
-		if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
+		if (adreno_gpu->info->family >= ADRENO_8XX_GEN1)
+			*value = SZ_64M;
+		else if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
 			*value = 0;
 		else
 			*value = 0x100000;
-- 
2.53.0



