Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381306;
	b=ugtLrE/P/EXes7oVZe9xiNyls80L5pjTT5Pf8/cOvu26P6v7BiJrIcTcZ7rlJGQgMO9D
	 Ifr1b1DPB4poTviUtNm1wq9Fqfo3MU65VkTQLwbqB1HS7jQRgyXpCMoXfACvRDsc40G2H
	 HagNAgqyDJZOBKSiUg8Hh/cqeMTpxgNIGVmgp4PI24SMhpbXE8uR2t6PhF7V/5qZk89bo
	 xjdK+Om8wTBkuCXciv28yyuW8gRAfnFLmmM1RraCdVWCEpksAvvp7W9N7t4s3Wucpht+H
	 P9EB8CmaMnLDDdoJHz6VIEJj/teWAMF0Nx7rtroiwE9QtNJbRWVQm+7koQKShVL0m9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4RmcUBVMjy5VW+ZeOMSCvQSAwAnwq4JsqxDCLT1oAis=;
	b=1VPJbLXN2WhV9HO3xI5bOw+OvL0KupkoiL4uFpYBTAfHEiGv30rXCu18kc7wmOTMZFdI
	 aWbjNcuaBAq0MoY02iB2doUOKvmKpGc6X4Mc2DoX6afj4eTgWh/izAU9xYSlm/oVs1/Hu
	 0wNv3ivpywQEH+jk3lknA5/7ic3l4cZZR9K0upurQbqJ2nRw2t+XnhA62FPzi3vCieT5l
	 O9IKhFIa08msNUdoAn5r+GO6RsFvgR8rdGB1V//BFIGlx1m0LcdIgV9rSHXD+gZkX8eOJ
	 C6fJ0gyhZGEMuZo+bowPi9cH5gWaXZH4Sk6Z1Jew1Z8hevevMxQzIb2KHOgs7+AoZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MwRjLail;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963D5606A32D;
	Fri,  4 Dec 2026 10:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MwRjLail
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADD531F000CE;
	Fri,  4 Dec 2026 10:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381306;
	bh=4RmcUBVMjy5VW+ZeOMSCvQSAwAnwq4JsqxDCLT1oAis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MwRjLail1AXsKfDrE9lin1J1kyC3U1kpcYQQB/vqXqMCYrSQlpu/Vq3riz+2YQKWx
	 sqPrF2iqgvb3FFrRqicoYRRq4k5uj69FXVcSgd1iKzOTZOKMcB6hVR1UkR2i2yL+lh
	 sMZugcBMYkr7uzqUPQO95oEA494X/vEsNiKxsBcA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Guixin Liu <kanie@linux.alibaba.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 646/742] nvmet: use GFP_KERNEL for PR allocations
Date: Fri,  4 Dec 2026 19:08:30 +0900
Message-ID: <20261204100652.252213070@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 976311c5594a7a26047891f087ad59a804e02baa upstream.

nvmet_pr_update_reg_attr() and nvmet_pr_alloc_and_insert_pc_ref()
allocate with GFP_ATOMIC, but both run in sleepable context: the PR
command handlers execute from the transport workqueues and take the
pr_sem semaphore, and the pc_ref allocation is reached from the
connect and configfs paths. The latter function even passes
GFP_KERNEL to the percpu_ref_init() in the same scope, so the
GFP_ATOMIC only raises the failure rate for no reason.

Switch both allocations to GFP_KERNEL.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/pr.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -335,7 +335,7 @@ static u16 nvmet_pr_update_reg_attr(stru
 		return NVME_SC_SUCCESS;
 	}
 
-	new = kmalloc_obj(*new, GFP_ATOMIC);
+	new = kmalloc_obj(*new, GFP_KERNEL);
 	if (!new)
 		return NVME_SC_INTERNAL;
 
@@ -1040,7 +1040,7 @@ static int nvmet_pr_alloc_and_insert_pc_
 	struct nvmet_pr_per_ctrl_ref *pc_ref;
 	int ret;
 
-	pc_ref = kmalloc_obj(*pc_ref, GFP_ATOMIC);
+	pc_ref = kmalloc_obj(*pc_ref, GFP_KERNEL);
 	if (!pc_ref)
 		return  -ENOMEM;
 


