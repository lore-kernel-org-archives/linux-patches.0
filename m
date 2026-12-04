Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387731;
	b=4XaW6YwQKd6+D00nKRr+q1kEzNt90R06AemWoLApT518LWsxHbDxPOmHNwXGiBvGX6pE
	 c7tDVa1U/0HuBmwB+iyWSLIUG7yafDn21eUW9o6qYxLOWTFJncRWizuWeTBgE1QFnOmZZ
	 AXrlhqkfpdR/QlEAg5Q39IjuDKI1MCvhrY3+1i/vX2XHO0/tvXhPrY6wMGxJmW6jmh3GV
	 mnCBBjZIkMnTg4B3YlKXjFJrPcVMcKzAzpY/zNQiLLjAebqsQtLDvJu2Zen5gFfrP6XlP
	 x2mecIQ0bs3wAbldIwnwuI6NS6cuedGLhg9SBx1qynJKJBnT3sE9kUcH/xkwvj252sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s2WW1VaqDywokps++q5T2Uso5WtnCZFylzQfLItFIJE=;
	b=Ibcc5Pw+kAs9EClD5zD6lQV3inYWSDXfCtpHlCibki7wUr05BuFOojb+55hb7IdWyDQO
	 Yd9tw7sMpQDfYouW7Z62Q5XTOdmxN0ulSuPnUImCVOBL1kHUlN9CGlzQqyg+/AVZY7Rr3
	 2lNNyBwqPtdz6re0oxsSYgCowCdUfL7bRnsY9lvOITISuHoWRcUyslZf7B3de/lWDn+Vp
	 1AxpZRKTcN1ZrhT6kZg+eSlPhxKF/dNy36kwJ6VnfQT5y/jLCgn8ImFIc5oWdcp8wJQ9/
	 1QrxdLbEfkOG8o3hgDQQmhkiOeMlA3Aakp6Uj00DkJPXZfPCJw4AEQ6fNQOaUL7s/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bbb0jq+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0911E606A322;
	Fri,  4 Dec 2026 12:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bbb0jq+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B10C1F000CE;
	Fri,  4 Dec 2026 12:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387730;
	bh=s2WW1VaqDywokps++q5T2Uso5WtnCZFylzQfLItFIJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bbb0jq+pwInTADdapzzcLCbzzZ6AF0DlSuYDZ8lHUWtnqqry93WKjuZsv3lkcJrGA
	 RzlQpuV+KlcizTK3D6PeIc2GU1z127yfSnSTLEnAXgqKK+bfRxiZ92mV6+Ec+2Kr3i
	 RACAPY8+1AmQIJQlzuiDUFlbaneHBB3gTzRsBYp8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolin Chen <nicolinc@nvidia.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Mostafa Saleh <smostafa@google.com>,
	Pranjal Shrivastava <praan@google.com>,
	Will Deacon <will@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0325/1059] iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs
Date: Fri,  4 Dec 2026 18:57:36 +0900
Message-ID: <20261204100652.686783379@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mostafa Saleh <smostafa@google.com>

[ Upstream commit 84366fb547ed987c4857311da0e5127d95bf97e6 ]

Commit 6fabce53f6b9 ("iommu/arm-smmu-v3: Add a missing dma_wmb() for hitless STE update")
adds a dma_wmb() to arm_smmu_write_entry() to make sure stream tables
and context descriptors are observed first.

However, STE L1 table descriptors are configured directly
via WRITE_ONCE(), where before that they were zeroed with memset()
inside dma_direct_alloc() then written to abort in via memset() also
in arm_smmu_init_initial_stes() without a barrier in both cases which
means that the SMMUv3 can observe the allocated table before the
written descriptors causing it to fetch random data.

Similarly in arm_smmu_write_cd_l1_desc() where the L1 CD is written
after dma_alloc_coherent() with no barriers.

Add dma_wmb() in both cases.

Fixes: 48ec83bcbcf5 ("iommu/arm-smmu: Add initial driver support for ARM SMMUv3 devices")
Reported-by: Sashiko <>
Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Tested-by: Nicolin Chen <nicolinc@nvidia.com>
Signed-off-by: Will Deacon <will@kernel.org>
[ sashal: adapted the two L1 descriptor write functions to this tree's older signatures and struct layout, adding the dma_wmb() calls before the WRITE_ONCE() stores. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 79d907c57b6b6..182179d62a51c 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -1033,6 +1033,9 @@ static void arm_smmu_write_cd_l1_desc(__le64 *dst,
 	u64 val = (l1_desc->l2ptr_dma & CTXDESC_L1_DESC_L2PTR_MASK) |
 		  CTXDESC_L1_DESC_V;
 
+	/* Ensure the zero-cleared L2 table is fully visible. */
+	dma_wmb();
+
 	/* See comment in arm_smmu_write_ctx_desc() */
 	WRITE_ONCE(*dst, cpu_to_le64(val));
 }
@@ -1248,6 +1251,9 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_smmu_strtab_l1_desc *desc)
 	val |= FIELD_PREP(STRTAB_L1_DESC_SPAN, desc->span);
 	val |= desc->l2ptr_dma & STRTAB_L1_DESC_L2PTR_MASK;
 
+	/* Ensure the new L2 table is fully visible. */
+	dma_wmb();
+
 	/* See comment in arm_smmu_write_ctx_desc() */
 	WRITE_ONCE(*dst, cpu_to_le64(val));
 }
-- 
2.53.0



