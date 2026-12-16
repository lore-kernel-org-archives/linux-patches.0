Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433667;
	b=MBBia1ObexrkZ2VczRKpUQdPMsOT55uApp2cH6evg2i1MDOX4B1Tn1f1Pk6e9HwskR2h
	 sPQ66gYGeKJzH3R2gqBwEkiyrM886B1/Xp5EyQPO9rNle6zznu6fZeXGw9rd1sc5BpAsQ
	 /BnGv+dNREGEgAM3u6/OR7bBDpH8UWUIIIC90hyXf52rWR+TMD2q5LzsIqDu0KxuYr+vF
	 Vgf+Xt3bPalWhuajYs23HiXl+pG436F9NH1iZkyRQx/Djv894Ll2c4Kn5/1/3V9CMYAp6
	 HdLLPnAYfjoCydvBgP23xXynXcY/C3Cw38bb3scobI2UgjJlp/r1ghCEuLMDGKoCFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L9FONwc08v4MHGkUoIrMyIpjpF8/OnNvinE7OvNU/4A=;
	b=c/rRxFpirnph2M0dG9zHOIEKmNAA7V3LAcpYdcdZLswX8ijlBquLAJ4BHAddyhhZFVg/
	 TYR4XnsXeyVRyv9Nc6z2RcYkDsmPFbzg0cBFtiQ6DVa22Zi8vDBf28PES0j+8WX+jlj0y
	 0hda3fBi4WXLddaLQV8wqiYgEwvp4yd/ORA+1r2JXc/4FylqfmvDFTaxNszaR5Dy0tBQG
	 PWddgrmr8SxfYj5QgKSNDlK6H3hU0wxa/eFNgmHUtsd8p1NASNx5I8jgCum7WmWuRM86H
	 oPvwJHdgGlskO8Lkebpt6lHoiqo+Ahx3279LY3TY/+ilGiybzfBpk0ZkKI9PK2dBVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGT36gTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09F160A2615;
	Wed, 16 Dec 2026 15:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGT36gTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06411F01565;
	Wed, 16 Dec 2026 15:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433667;
	bh=L9FONwc08v4MHGkUoIrMyIpjpF8/OnNvinE7OvNU/4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGT36gTXrK48nWL8Z60zvjMcGE6BiegbX09dK1nfpRt5dyOCAMaZ46Yy6S7U2IiKv
	 nWXjH4fhR20tUNgksx8+Z1dCgTLUrfdqr/JyqbBpI9X0z5I1OmRZxSUZ94H6f9PdqP
	 3CO3r4KmBYtK8G/WmkAHbrnj+OTyn7LJ6NMu7sn8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Shahid <mdshahid03@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0247/1124] powerpc/perf/vpa-dtl: use GFP_ATOMIC for DTL buffer allocation
Date: Wed, 16 Dec 2026 15:39:48 +0100
Message-ID: <20261216145348.670378815@linuxfoundation.org>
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

From: Mohammad Shahid <mdshahid03@gmail.com>

[ Upstream commit 9500416c8aa7c271b85be6a0d5856da62b60223a ]

The DTL buffer is allocated while holding dtl_global_lock, which
is spinlock.

GFP_KERNEL allow direct memory reclaim and may sleep. Combining
GFP_KERNEL with GFP_ATOMIC does not remove the direct reclaim.

Use GFP_ATOMIC alone to ensure the allocation does not sleep
while the spinlock is held.

The issue is reported by script coccinelle call_kern.cocci.

Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
Fixes: 4708fba19ade ("powerpc/vpa_dtl: Add interface to expose vpa dtl counters via perf")
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261102143719.165508-1-mdshahid03@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/powerpc/perf/vpa-dtl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/perf/vpa-dtl.c b/arch/powerpc/perf/vpa-dtl.c
index 3e3d65b6c796c..3d34417e6aaec 100644
--- a/arch/powerpc/perf/vpa-dtl.c
+++ b/arch/powerpc/perf/vpa-dtl.c
@@ -338,7 +338,7 @@ static int vpa_dtl_mem_alloc(int cpu)
 	if (!dtl_cache)
 		return -ENOMEM;
 
-	buf = kmem_cache_alloc_node(dtl_cache, GFP_KERNEL | GFP_ATOMIC, cpu_to_node(cpu));
+	buf = kmem_cache_alloc_node(dtl_cache, GFP_ATOMIC, cpu_to_node(cpu));
 	if (!buf) {
 		pr_warn("buffer allocation failed for cpu %d\n", cpu);
 		return -ENOMEM;
-- 
2.53.0



