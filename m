Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443843;
	b=zkeP/xlPfwk2O14w0d9dkFQnwamosgVXaOFQ7JJ8snn2Fx8aY+W5nus/EmpnnVVj7QxW
	 oCKAeY1tjmLQW90fYMa4wZCAiwidXeWpCO3l0zpMHfwrIcPIpown1Gkt9aJquq3QIWM7x
	 1tB9q3bikYfrFmsHK8c7R6TvCTJ42cGFs0mwLkY0+WCjEx/N6cfBml+EPFQg1bIFKvGu+
	 RleC2BI4oIXSvIFaCo6w0qoGruxxbX09Q+LJx5jNF0rJ5AwNgo8g7x5rTgEqB72a72K2b
	 tqTyHpaJuvqUmZqQrKaoDmbbjCw6NyaZEm3TeOQtOWTVmvkHrPZRhi5OULd8OPIvrVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yjTZK2DMOualqF38NwN0wYWHOoduuEbpuOYCeHhrUG0=;
	b=zqMvhxSFkOyrVkumkYXg3bwMYJHarPNP6BfskMJlSUPNW3gUiOQcMCZfU0pC/6rXLKmV
	 N97jmK8NZurn7W9TkRM622X2UoXHXQTnvDWMTZNstf+OPROOL3gJx38FA7TEgMb0UADiR
	 8vPDxymBGJ/O4Ea3YXJiHHB2iMLbjx0goXBnP/UE8Imc5Aqz58CsLu5yyUKjlluN/9QwJ
	 amr7xj58AtXMzHSR9aLYXWDkzPKYFAWurLS4ee9soEPzgNEvRhzlraE2sxhF4WjbG67lQ
	 BpEII8MVftcxUo03wjGJ8r3ogHNZ68Glo/VVOjpd3GLkospNFKo/YS17x4nIyN980UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y9SIpBFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BFF606A6A2;
	Wed, 16 Dec 2026 17:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y9SIpBFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582AF1F00936;
	Wed, 16 Dec 2026 17:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443842;
	bh=yjTZK2DMOualqF38NwN0wYWHOoduuEbpuOYCeHhrUG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y9SIpBFxEvfGkaX2YbrPwWvoF8ZEfMnuCwLq6IfAVH5YWs05dIl2jEowcIZBahnqR
	 o95quqlcwd+EauyTn3Cj+k1B2l+E5RZiCAe4fT3YqD6uxh8ogHItBno5qw2P8ypOWC
	 kyaztzvIgZDfrXi4Khw1PT6QeCjQfkyIz229BgTk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.6 492/631] thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
Date: Wed, 16 Dec 2026 15:51:08 +0100
Message-ID: <20261216145307.176816735@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -485,7 +485,8 @@ unlock:
 	return;
 
 free_hw_table:
-	free_pages_exact(hfi_instance->hw_table, hfi_features.nr_table_pages);
+	free_pages_exact(hfi_instance->hw_table,
+			 hfi_features.nr_table_pages << PAGE_SHIFT);
 	goto unlock;
 }
 


