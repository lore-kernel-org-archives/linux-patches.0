Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441857;
	b=rfkKdQZMWd3RQXLO489/Bev7+otubDE96uTRxcDuNyJuEkH1BLVKQe3t7Pvpz9mBOtGT
	 SAw7Vg9XJRwXdLdWhjaz08R+E/NgkdxTIMVtcG+6Ak1yj1BihNtAPadmkDolVIcTy7JX5
	 epfDcrL7QjJjPEW+lmvVGPITl7FI6no9ATGZywYFWkaZXmNQmikrwDNVVCdAZ3PhFdJVM
	 /Hq1H5BVKeA6sRHraV598OUTSsvZRwQueLIWkfWDckyRNGCzZYcFVXxw+7D0UhaZ++ZYL
	 s5CV1ly05aRWYgSN65s3GGMRc/R3oB9r6mQHqq2A8bPkihNeQIR0cA1MNMnwsErabwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1DSf6mTejJa7R6GLh4qHZ6ixtLLZrXDtUaF0rsthEUs=;
	b=vLbMmKT58x57YMbRbDKQlpA05EltTC6HHWeCqfrsho4cclUPLv+v8HFAWOdWwGT0PCDT
	 LhT/ceoZi2Aucjz7CabGlauuLGhWi+FLtNAeJr+XQE/K4nLsmJJwKPL7Vu+LLPsGZSX1p
	 ItBE28b14pnzPB8b1zk5wzNjdjsiJNufTqczBGYAtjQQsZgCHf/R5BsHYoWAoljOXlLC8
	 70UK/9NVzwjNzTGTXE2rjtxPWGOn7bTemX+uaI5cX2ISXcGD/DTWhYoFSdS6dT2RXP5fT
	 dTk/+DP7G9YS0MTNz++PAE6XWrYw+FU4LCq9SdrMhgAbh59lG/dV+yt2xhltyH/ew1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uLRI3ED1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44E0606A31D;
	Wed, 16 Dec 2026 17:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uLRI3ED1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C111F01562;
	Wed, 16 Dec 2026 17:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441857;
	bh=1DSf6mTejJa7R6GLh4qHZ6ixtLLZrXDtUaF0rsthEUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uLRI3ED1RcoG9rN7FYzGCyMsHdBS6f8cP2vWH8uJ7DeOMsEfHLHhsQRGn8ZDAdx+O
	 SONmVx1L5I0ShmO5PXDs6H1ZLFppl2mHzRrXvGDYW95LIpgNXbxnKdT+prH2URFO+1
	 nGHLkCpI1oIpXg7ULqq2XALNdnJwTajvVJQs680E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.12 574/747] thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
Date: Wed, 16 Dec 2026 15:50:44 +0100
Message-ID: <20261216145321.181949685@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lee Jones <lee@kernel.org>

commit e1b6fcb8ddf14115ead153671dc02e1e7027a64d upstream.

intel_hfi_online() passes hfi_features.nr_table_pages (a page count) to
alloc_pages_exact() and free_pages_exact() instead of the table size in
bytes.  When CPUID leaf 6 enumerates more than one HFI table page, only
a single page is allocated, allowing hardware writes via
MSR_IA32_HW_FEEDBACK_PTR to corrupt adjacent physical memory and
intel_hfi_process_event() to read out of bounds.

Convert the page count to bytes using hfi_features.nr_table_pages <<
PAGE_SHIFT, matching the local_table allocation.

Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
Closes: https://sashiko.dev/#/bug/linux-213cb649-d604-43fc-b43b-8cb453a252d6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203195529.3063246-2-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thermal/intel/intel_hfi.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -455,7 +455,7 @@ void intel_hfi_online(unsigned int cpu)
 	 * even after having been reprogrammed. Keep using the same pages. Do
 	 * not free them.
 	 */
-	hfi_instance->hw_table = alloc_pages_exact(hfi_features.nr_table_pages,
+	hfi_instance->hw_table = alloc_pages_exact(hfi_features.nr_table_pages << PAGE_SHIFT,
 						   GFP_KERNEL | __GFP_ZERO);
 	if (!hfi_instance->hw_table)
 		goto unlock;
@@ -492,7 +492,8 @@ unlock:
 	return;
 
 free_hw_table:
-	free_pages_exact(hfi_instance->hw_table, hfi_features.nr_table_pages);
+	free_pages_exact(hfi_instance->hw_table,
+			 hfi_features.nr_table_pages << PAGE_SHIFT);
 	goto unlock;
 }
 


