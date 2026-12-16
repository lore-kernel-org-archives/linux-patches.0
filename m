Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439113;
	b=wEKn9L0CJa++ZfEakMvP9+/gPBzq4eVDU9cvuUyXFcEj5rGm80NH4UIHObA59t1RZ1+e
	 O50W0kZK3wLJ92b68nRI+FbnO7MWyCrJRzB/erYpOcwBRbn3WXGSBCttWATcUV6GkzVL/
	 63Tmd4wZjdrH/4+XHMHjJTH/EVX6aIP+Gg6o9I502ivtH7GkMOGCtoCVlzHX8/gXQpuWt
	 nrdYzIDauqP8HK2MHqKl/gg7K9osCH0WixGBzGOODkHD7ge0SWFhTiw9FRYgJzOjkLSgh
	 pzGp81SsE6K3RRHSjA3PDe33QHixteaEL3pw/HpjIEl6HavrWkMa3fGWaL9r/SqVCLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6PasV78ub6AppI0VLorE2KpR7hnewmG7cuYruZw8IDY=;
	b=VZ00xm6TTNu+FcAlY722MMvF742nXkDdHjskqRPEf0Tg38wLHDg9pdD+7tJiFlTTMH9R
	 T1lHeXKeevAVi8xnHmKnegbwcw+DIH6qeMUfEU4JY0JHrYZIvS8k2Pa2oZP7j/vaQ79Cm
	 iNIj6iKChxxAniBRwhwaEAuhQMbFKlKREQ2xGbfAEt7+3yv9axvy6LGyEeue61jl1c325
	 pk4kUzqP6w5cLrcTqpdccwM3Evyq+cAYrgZqSpKONR8di2v/TZpDdyR2YX6S8oA4O4FwG
	 /6Pfqa+C4J6yHki5m0u3Acp+ZL7mPAU4mteikrCF0BB7sG3L5HD88zvvngYd5E0vT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J5Y8Q5Uf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A449606A31D;
	Wed, 16 Dec 2026 16:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J5Y8Q5Uf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7BD1F00936;
	Wed, 16 Dec 2026 16:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439113;
	bh=6PasV78ub6AppI0VLorE2KpR7hnewmG7cuYruZw8IDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J5Y8Q5UfCR4zIB3+kLcLyw4jYm1TfZjVK9/b3+2b/UO5/xDcdepW1Jd93FxZHR4pc
	 UqAAtz2sWauKUy7Ipp92MrhvnojmcKQf6hrCMSvT0HOrXY1FjeKZi0ukKi+A2/RVui
	 alTgVosOM2SssOIC9mizZQJLSsznsW/HNsDZ01+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 555/986] drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
Date: Wed, 16 Dec 2026 15:46:54 +0100
Message-ID: <20261216145342.235349572@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Perry Yuan <perry.yuan@amd.com>

commit 4731720b3dbc02990a08326afbb7beb0e1dde9f7 upstream.

In svm_range_validate_and_map(), start and end are byte addresses
while prange->start and prange->last are page numbers. Mixing them
makes e >= s false in practice, so a VMA without VM_READ is never
unmapped from the GPUs. The bounds also covered the whole request
instead of the current VMA.

Use the page numbers of the current VMA, [addr, next).

Fixes: 0ed704d058ce ("drm/amdkfd: Handle lack of READ permissions in SVM mapping")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit f9886bfab9d623012c962598865a0a7273f3eb85)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1770,8 +1770,8 @@ static int svm_range_validate_and_map(st
 				svm_range_lock(prange);
 				if (vma->vm_flags & VM_WRITE)
 					pr_debug("VM_WRITE without VM_READ is not supported");
-				s = max(start, prange->start);
-				e = min(end, prange->last);
+				s = max(addr >> PAGE_SHIFT, prange->start);
+				e = min((next >> PAGE_SHIFT) - 1, prange->last);
 				if (e >= s)
 					r = svm_range_unmap_from_gpus(prange, s, e,
 						       KFD_SVM_UNMAP_TRIGGER_UNMAP_FROM_CPU);


