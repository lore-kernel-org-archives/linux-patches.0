Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445372;
	b=l8gk09vIucqXhjyZ28yqgMwsvPKyWfZLo/WvGEXIhuzXw3AUFFgI88ZLruw5Ngf/sLXK
	 JapDXGfl6HQ9vzJZrSolDE5P8bQmZHLwIejOn51yyxhCK4dC6eT+NykJiEvzc4YtfrNW8
	 iipiESa/gdbOxQVo6JD4fK5OTpKpAKO/lTg5zXW2vb4NzLkIh0Y6dZMDnrHJOdb5pEHua
	 RiqAJ2jKEjEoi9alE53iypo30ufG9XvsKZEvm9O3xoOAa5eKEcq0++KUCvWU14FQZdsmR
	 beHoe5Fwt6T8KibUa+Io8uIuJQdGtLapUN9yYSCsmUkN6MmnxlPCxv8IV6ZeoluGBYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IIg/L/Ipu8ncesDQ16qV2E36iF6zC3GNeeYF/V3uatM=;
	b=YL5PRGiJGU7sPDRDusAEU7DXJqDUBIMMCSmYp4KeuEJKutvEsCydAeJ0/KTUSFpvQpBv
	 THgK644Yq78QUJdWkW06gc0SOn+pzSd3zwQuKdh8P7dl1aqmBrWWfqdnt33b0H/ylSvo4
	 pG7hLfF9gAKHouMNF5jh98VZEZfVa6xIJRlVzFKtQr8Zxbv3tkWFfZnL/HefMpMgSUrfO
	 2OHJDQZhJSc8pR4PZ8/gDqUF4juWZH/MY2pgTErqQATjh1dTdLDSfZETwJbB3vt5Jge/7
	 vwCJL588uJ6iBnq3XmeE0qOEOajoFG6/8b7Qle024OpH4j+6AraE4C7O/YWlXXAG/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YlOkmI1F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D22606A326;
	Wed, 16 Dec 2026 18:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YlOkmI1F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A651F00936;
	Wed, 16 Dec 2026 18:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445372;
	bh=IIg/L/Ipu8ncesDQ16qV2E36iF6zC3GNeeYF/V3uatM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YlOkmI1FCJzFnRA4T16OIJ948Sn7x3FLaAjDHWROL8f53dwhvuUW+qq5VjIgFWj/r
	 mRiUcbIUmotYYqWOClE18xJNvej7a2iTSK2+8dhCWtvHeblq80D2cZtp74RKlCidi0
	 RAm+/fZ+YVgYPdsJGGuDXg1n56+ZRkAvoZ1tPJfY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.1 436/540] thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
Date: Wed, 16 Dec 2026 15:51:33 +0100
Message-ID: <20261216145258.338927640@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -446,7 +446,7 @@ void intel_hfi_online(unsigned int cpu)
 	 * even after having been reprogrammed. Keep using the same pages. Do
 	 * not free them.
 	 */
-	hfi_instance->hw_table = alloc_pages_exact(hfi_features.nr_table_pages,
+	hfi_instance->hw_table = alloc_pages_exact(hfi_features.nr_table_pages << PAGE_SHIFT,
 						   GFP_KERNEL | __GFP_ZERO);
 	if (!hfi_instance->hw_table)
 		goto unlock;
@@ -476,7 +476,8 @@ unlock:
 	return;
 
 free_hw_table:
-	free_pages_exact(hfi_instance->hw_table, hfi_features.nr_table_pages);
+	free_pages_exact(hfi_instance->hw_table,
+			 hfi_features.nr_table_pages << PAGE_SHIFT);
 	goto unlock;
 }
 


