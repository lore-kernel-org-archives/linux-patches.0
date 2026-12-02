Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205482;
	b=O+EipMYUWNtk6AnE8jwNHO54MmYNFF4+CxGZzu/OYOmo0LnM/yEsHmObnlOuwIWnigMc
	 nxX4xXJ0h/KmQnCGNatVFJmj5mg1GVFuLYKjO8UhdDm1h+Qhgmr8JU6vezo8qtM3yRGuE
	 IsbEePmQh1rAOfJjVBOmDUgKhfkcwictDjWSNGL0O+5YzcKaYyX+x+DeAFvTTr1O9gIWN
	 JhcfdQEJxwovMo8tm7fkMCObU7NluFfcS4w30CagG80OvczFAS8Zh/GtRUQ2qxW8RFFNh
	 kMT+c4PtPsqnLADvkMoqpj7fR6sFjj0ed0RGCnwA/P9OvwuPmyLttsQE1YWL5Pmg1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	b=hdGywqzjG4DBjNbLxgMYt9WlnsHtiQW2DSh2NskztN6DKDFMyBg6CyWZm6sti3YqE7Zn
	 MtU8phv6um9UuZU5oAHAnkICNONBuNzcEV5WwHPZhXM6QZ07JZGwWAQsLHwWP09upn4LG
	 1JfpESTIDoHb0tlgU8ILdjHP2NigKHHpVI6IEyFXtKg6ipAZqYEmNYm0n/mUATv+xF5T9
	 fqmzVDOk7RzgglCrFlFoZQX+YkUwQAOvv4UMKqCWM9QmsnPCb5XlhATmajkrFZSVKbl7S
	 0wKhOkFInrgigIU5Sv9WQdkqPxfGmpcqkv5ZyCtCjTUmsp/NEYQrFyxZDD2WhuBXWVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG04rkhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153FB606A31A;
	Wed,  2 Dec 2026 09:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG04rkhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C65E1F00931;
	Wed,  2 Dec 2026 09:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205481;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QG04rkhXfnyCWpOFKRc7F4HXUCABK/sRn6O0JXBUQbUncZTioTsUgo+zJ3AQAR0qp
	 MtSo3KZuNNydTpcZDgd2UH0FRlsN7+OsZxhJ/6AVZO7QiNkqLCFWZNJmx1UgK+Ew+s
	 fBq6p83voeS9FvDXVefRXb7mE/t8pPMX6k2+70VOdP1F/7Vj2UhJIo4q6Y4gtemv3K
	 21pljAwFkH5CBZ5SAwN4d2ZarXob5/Wm0Di3yj9gnPj/hBIvoT1nhGj5QTfzsXUghi
	 Ua8UjodcC2S/Y02wGQX9i/CSH3slNzGVLoPAGwMmb9QJHgSoeKJXfGcvTieSWZN9em
	 korLGwXx/XLtQ==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v11 13/23] irqchip/gic-v3-its: Resolve the default NUMA node explicitly
Date: Wed,  2 Dec 2026 15:24:36 +0530
Message-ID: <20261202095446.2029567-14-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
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

alloc_pages_node() resolves NUMA_NO_NODE to numa_mem_id() internally. In
preparation for switching ITS allocations to the CoCo shared memory
allocator, resolve the default node explicitly in
its_alloc_pages_node().

The CoCo shared memory allocator interprets NUMA_NO_NODE as a request to
apply the current task's memory policy. Resolving it to numa_mem_id() in
the common ITS allocation helper preserves the existing
nearest-memory-node placement for all callers

This patch does not change the current allocation behavior.

Cc: Marc Zyngier <maz@kernel.org>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index c952c069f937..ada5c30af41e 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -32,6 +32,7 @@
 #include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/syscore_ops.h>
+#include <linux/topology.h>
 
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v3.h>
@@ -218,6 +219,9 @@ static struct page *its_alloc_pages_node(int node, gfp_t gfp,
 	struct page *page;
 	int ret = 0;
 
+	if (node == NUMA_NO_NODE)
+		node = numa_mem_id();
+
 	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
 
 	if (!page)
-- 
2.43.0

