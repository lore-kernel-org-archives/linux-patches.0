Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379977;
	b=nfwhrB307jBVy2y0TdDRlDPjse7d/iygB3NVuc7mnxGoDqhVMob+C8mECj/SrKFkdDkb
	 kzH33w16B5bnNpq715OHCzapHGxRTTwEI+i4DNTfh0g28bIV4jBKv0XhsekN4Xh47aNcU
	 Iiio0IsT1XVEISzqxzXjeRKP1DxLIsDKhRsG/juIb9+i25cMqDLNXpyGZFr9eTRTyXVwh
	 Pq0ghE7TLANxFn+dIjmkatOqTP8FG+M0AbGF4PKT0knI1gGUjvJHerOfDLsCGcQS24qEr
	 4zicyK0LcTIS28vmaoPDo2ZLdIEpz8WNrQyJ4DydXr0AE7UghZMNuqfDYHYec1H9DCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FEiuwPHLNXnme38pFKIxITkVahI5/gsWcHj77uBw5Vw=;
	b=ZwAJPgO6hFLC6xvi0qPQAbBYLOBTjAaHs3dqkLDNhZpM2KeY5U639IPW92nIXdImG8ve
	 NvBQlO7dR+SMC99U6VPU+UMnKPIo/42rS1EL4UDd7vapmhZ7fsmn7OBok7zk5eaW6mnRG
	 BGCjZwBUnUFFEa/jxQrQvt28GphUfQS9B7/uM+PahVl4XBA+HRT5wS/qcOm3gZT+Ks5IS
	 UhOuPnYIIlwImV0YeMa2cDCV+BEAYBF/7So7ux0xKgFlVHD2mtKDjHlJp0w7KecV7EWmU
	 gdrgi9ATeHfidG+DDXHpbUrEVf0pphsjavQId3ylMg5gdNY4weFN2kR6Uoxk5F5zpkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iPqOo7Fk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558F1606A32C;
	Fri,  4 Dec 2026 10:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iPqOo7Fk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84281F000C2;
	Fri,  4 Dec 2026 10:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379977;
	bh=FEiuwPHLNXnme38pFKIxITkVahI5/gsWcHj77uBw5Vw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iPqOo7Fkquj/gaTwkh3Vp9nTS2dfHxmBD0lpwQlLnk6irEbnp4Nw0yelAHfFn3K2c
	 /IeO0MzX9GYAV+ziWTJgdhFjbT6zfRETGppWeBCPRHX4tLm7a4Ti9GZ3MNuB+vUD6o
	 MIodlwWJfWqDGb7gvitZnzDdwWhS54fOQv4yvVFA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 075/742] drm/msm/gem: Clear nr_ops in lookup_ops() failure path
Date: Fri,  4 Dec 2026 18:58:59 +0900
Message-ID: <20261204100637.075956376@linuxfoundation.org>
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

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit b22f5d783eadbebe90481db0c48cecf719e71dad ]

We've already dropped the references taken in the handle lookup loop, so
we don't want to drop them again in msm_vma_job_free().

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Patchwork: https://patchwork.freedesktop.org/patch/765324/
Message-ID: <20261102172001.508440-5-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index f8892d78f37d2..c92ae0bfb66e3 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1088,7 +1088,6 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 	}
 
 	if (ret) {
-		job->nr_ops = 0;
 		goto out;
 	}
 
@@ -1143,6 +1142,9 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 		}
 	}
 out:
+	if (ret)
+		job->nr_ops = 0;
+
 	return ret;
 }
 
-- 
2.53.0



