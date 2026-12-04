Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381696;
	b=FoEKuZ33LiLD0hTmNjV+pODdXGEdTTo0yxVes/6Yl1eHHGEUr8E+HCe5rw9sjKKh8u3E
	 eAo37nvFiZY3NuNcYGcNNceWhi2IgPIjKCqqoFvF7BecF5Epow9xjsZjDDIkMT4JEOrFY
	 qbf9EPpBlrwVeANrKQYJkWtKYEixq9N3G1coYiipmsRaMBEP/x94n1oBrp1h9H0iQr0C1
	 IgK27iKLIxllDQtYXdY5dS7Xv0+t1tU9HB2Rnifx/VPGvu9D9vKmHq7M5rx/VdLXsci/l
	 D/zEBoanAtf+iWAtM2TmQe6vHZOecaNm7PzUZwclgWTs9utq8TTPysukxrQyInha7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=acZXn37J/wZLsMmD6vaFB8Kp2FwO3+ztkePOYHciUn8=;
	b=lqPlWOuOdTCf++WQCK54iVLy1ahUXAVVUyKdHXi+1FVfuxNU3VoiCcWhrpJpI+f/T1nE
	 00GId1bGEfvxVOHFdNbO2s05a3+4uz3x8Sa1fwcVTMcvHa/GmkcjIEfa9FVl7tg0pRUvA
	 t4cGI+TqoiAOpdhmCmTrHkPQZjqKTKDMW3V3EkEFPkzINcbhQ9XRC/wLuYAqjEL9TEuwa
	 2mOcKIx5JXUZLCAgXMwLKoWNQhJnFJKFXVwR2EvdGQ0ZMWegHT7a+nuE98qdTq42Xd7oD
	 mx2JVOPKfQG05gjC6yyuBBQ5n8RJVCm1eWvw/51oxCA6fNO0WHc4gK6H4SC2UeoGOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xRL68v7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EA1606A32C;
	Fri,  4 Dec 2026 10:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xRL68v7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FDBD1F000CE;
	Fri,  4 Dec 2026 10:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381696;
	bh=acZXn37J/wZLsMmD6vaFB8Kp2FwO3+ztkePOYHciUn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xRL68v7BgHFoFdBH1k7hsSg1JN9SsIIK40OvU+8Q3RLRv1PnA3I4dRniK01qJOgfI
	 GWbdMoG0SB7aRPIvAA5A6RRsNt8hl2/bCXbnSPdxFk8OBRhT1OZmHIDvB4HLxUOVeh
	 oqfyhzHOkrgHtuvUylTY5soygADU6peomLpLN56U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 134/703] drm/msm/gem: Decrement loop idx if handle lookup fails
Date: Fri,  4 Dec 2026 19:00:33 +0900
Message-ID: <20261204100631.406827200@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit 31708945d3647ad29f91def9d40dafa149ac66f1 ]

In the out_unlock unlock loop, we should skip the op which still has the
gem handle instead of gem obj ptr.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/765328/
Message-ID: <20261102172001.508440-4-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index d00b4ffeb23f6..c4dc0ad036b66 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1091,6 +1091,7 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 		obj = idr_find(&file->object_idr, op->handle);
 		if (!obj) {
 			ret = UERR(EINVAL, dev, "invalid handle %u at index %u\n", op->handle, i);
+			i--;
 			goto out_unlock;
 		}
 
-- 
2.53.0



