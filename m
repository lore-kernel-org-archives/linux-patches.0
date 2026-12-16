Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399787;
	b=SzjWityrVRxZ+28YbN+kezOj69hG8gDo1ac6lOx1xqvydWgUdqHjAF52E1euA4Ch9+5O
	 nWk+Y/yk96Hi4E+6P5i8CgzSyw1MmlLVjyusfAgR6t3OHajqW9xJISoUlQgNjO/cv+8yu
	 vi1P+7JWZNdWQGqN7XVNViiLw0A4Dq4hY1Qa72v2fOQySFFC7HrT0sLfm5/FHDEQQzV7e
	 7vqr+LW3XvKzQ6kodDNXhbkNUT6BA7yZMULq35+8hLnEcZPL2uQRkZYyfeIsjMwg5AuK7
	 KvAyoH/Jwo7UxJe2DmcELPhwkeJKmFtAIfQRpncH6EJhftkaizPuylV9oc11NMauthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	b=a4VxtZuWJEiksfOZzNRLepPZDuJdIUlsJcrtkEuMR9MwG2yeki3k1Vg1rk4eZhu1j0mL
	 lS7i3xKTSvAIEX6ly/up95CGmsAPEFYxPoFckG8httJl37u3XMe+cTRAOs+zANLPZ0dBN
	 vxtxy7zAkmTaKoBNnwmHiThBhobIb4jMslFA3+YwfGqTwHdI+ZDaC2N6buTQk50pbZxuD
	 i4STs9LZ/AOVSmgLJyY1h8vmK0LRruv/hmIrCKLSf293J3xx4NgRqqPIG5eC4hflEhYUl
	 Y2FsqcSwyD1Idsn83uGP3ZW6Qr468LZBZiDiDmPy5foRjUMuxhXfu40jLknPz8iU90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArQLwxKE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34707606A32C;
	Wed, 16 Dec 2026 05:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArQLwxKE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD971F01568;
	Wed, 16 Dec 2026 05:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399786;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ArQLwxKEVy1NFTZrLorHKzLnG7D5Xzcr6uhu7DGs0eEh1rBBibtyhOcuduoJbJRh0
	 s5g13ILbXfvLfmrALIP7nqHlA0Cw6ZkE2d0mOYDItdaX0wX+MZv3GrW1thM+IH70cQ
	 p5gm/vBPBT7NNf0JS/jKmFetr+rWSfW7Bz+0AYSfvUqg3nIlfaRXdliIYSoaQ592hw
	 UtsYGJFz2h3HdpqvVy85tMUj3Q4fnLv9eoUMKW2Ct35+IUzR+X4f4lgtQTFGBlY1PL
	 Mqd6UaPwGd3Exmc/uvJ5Y5zsYcd+8p+2rVEINi6N8GIIsVOJxnPEmaHhwK4lTM1o7f
	 pdY4aWQJdL4Lw==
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
Subject: [PATCH v12 19/37] irqchip/gic-v3-its: Resolve the default NUMA node explicitly
Date: Wed, 16 Dec 2026 11:07:49 +0530
Message-ID: <20261216053807.127524-20-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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

