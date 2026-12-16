Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435630;
	b=I4yADloNsNhWjk3g00RE4shmbicQMv5dTzp971q62wvsHrkqa3yMtgOmQqB/S3itk0Qu
	 TQ0PWMQfszMrgF6XPvq/BF/WJvgvmCuxY7b/oF1RcAI61J3EG6ykV2XtsejTO8oxFOPdN
	 V2fM7corfyNlfUHXWmpBZzmqH18+xoGIBOQdeaXmp4NOR3vh8SCXZxuEI13ErcB59OY/s
	 YcFR8vjncufmV7qT/Im9gUvOHesJfCNSs9NruF8+Sf5dQuklD+vs8wjw2+POzp/NY2JMv
	 gWi13KiiRcARFwV0GJQ8rJ8dg/P1L78Svd9BEkc4awfksxGqtrc4kco0hYgLGl6Ea9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LfmWUHZMJHd32HTHLnMdPtPOpzC1+F4SwPXUj9/7qDI=;
	b=IYwACzv7MNLHzxZE2NtujaBH072KOckSFAdLMX/TiK35+p/7j+syQjRQp4LIgJ8QEfQT
	 wz0H5F28LDn4gQgtg61tJmp91Pudp0uLVcURThV+mdTjl2qD69nPUzuguw8CmiUOvPLEn
	 +AbjRv1qIQOOFSIg2XR5SFlrlkD1oXiiJnc3vXHdq888s3NonGEo0xCxCzpkoJBLFAiWr
	 152dbV1Gh45YntkGAlN7CFYfzVmWTVT8FibI+OUhiXskX0kZiN/cGctxpMIU1IE4DVi/j
	 EGkjLSmA1nocLsyvi2KFYzuKpy33jJXKI9w+KcOjYV6NG5JW4k04Tl21ofB4nZcT6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TaleLo0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8E9606A31D;
	Wed, 16 Dec 2026 15:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TaleLo0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FC871F00936;
	Wed, 16 Dec 2026 15:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435629;
	bh=LfmWUHZMJHd32HTHLnMdPtPOpzC1+F4SwPXUj9/7qDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TaleLo0k0AKxznXTicLKDRRTZc9To8NUpxK+T/VzXaUB03T85VUecImH3OdU35s92
	 VueqvrZOGC/Sw4WQmSWQ6iOvNBEr0FLcYOJwe6sFIEvRQMjv98d3gzMFXWXKvOcMnw
	 tMGuO0RZD3CvV1MiRl54smU6PXkeGaXDhG9M/ouo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 7.3 0767/1124] thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
Date: Wed, 16 Dec 2026 15:48:28 +0100
Message-ID: <20261216145402.015818427@linuxfoundation.org>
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
@@ -456,7 +456,7 @@ void intel_hfi_online(unsigned int cpu)
 	 * even after having been reprogrammed. Keep using the same pages. Do
 	 * not free them.
 	 */
-	hfi_instance->hw_table = alloc_pages_exact(hfi_features.nr_table_pages,
+	hfi_instance->hw_table = alloc_pages_exact(hfi_features.nr_table_pages << PAGE_SHIFT,
 						   GFP_KERNEL | __GFP_ZERO);
 	if (!hfi_instance->hw_table)
 		goto unlock;
@@ -493,7 +493,8 @@ unlock:
 	return;
 
 free_hw_table:
-	free_pages_exact(hfi_instance->hw_table, hfi_features.nr_table_pages);
+	free_pages_exact(hfi_instance->hw_table,
+			 hfi_features.nr_table_pages << PAGE_SHIFT);
 	goto unlock;
 }
 


