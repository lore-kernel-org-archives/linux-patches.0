Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439306;
	b=b81ygGtpZDytdLmCFw/4rgi21rHGXg/arsCoLH3eQDQPPv8HUu47OTKYxFWJ0gySeF/I
	 Es2Wp7Y296wEMKND7b43fwTDEhWUwqR+J4XyNOsghfpmsoarilPAudzAJv9awpOwhqYOP
	 T73JJFLtrHz10cofobpTQ6R1e5QHbrYLT0TkQFeUDE1k5WmeGUnoD3dtJhOz38h58FtSE
	 j5Xqh5KnZwKmcHw14zkN5WQ8PjiofjgM9PUgPesxDhNkD+/DPywpLddNUDxfbrgTKeMhY
	 lIXTV5JaAjophdXq8xNTmmwZQbc84ZE4fy3jmPiFBGPRpCYYt7nS4lZikzYs+H0c5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VLGKJbCXYaHqIAQlD7xwHkQ1TYhCLRyFpCw2J/E6cqw=;
	b=isKGlgEQyQAbbXsS4xtVPg+q5tYrFTmLNi+WK2cFY8+DqzEJBgh42bmgSftfhWAaCq8F
	 zNHjogqO1YiwDglqoqZ0HpnAlQ44lqbiHNy79rsUYnu57uNMyDrSDhC5z8YpF0f4vp2tz
	 QrnuqohhLR43I2FWLHHWImDpFxO4bcS2NhVTxnkUYk3UKPXYUg+iJdMghpNsG9DBgYY0d
	 /CKedxJDwWMs7lXj/B2hiS3Z/rEACKg+WZinRK3BceYRY0QgeXoAt2qBEOuImlNIWcyPo
	 js7m1Ommh7gMFu5bzdBm0L0EBChRqYZT1nr5ZDZAZ3owAam6Z/3IoF0NWCQQ+adCKYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XQv4V2iM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88736606A31D;
	Wed, 16 Dec 2026 16:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XQv4V2iM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF951F00936;
	Wed, 16 Dec 2026 16:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439306;
	bh=VLGKJbCXYaHqIAQlD7xwHkQ1TYhCLRyFpCw2J/E6cqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XQv4V2iMkNeFYEeIydIGI3oDoS+C4eQ7KyWjF0+fyv8K6L8sFwnLnAf/GebnXkSvm
	 XbcvyleGRkEDM8I6k45YTncrIT0wGEgxHDg/BK/nQcfUURB3Vvh4QXzhn/iAwezes7
	 B8GiBpcp1IfSyLkCItJ5nQm+RHAOjqOCAzMRi/DI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.18 651/986] thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
Date: Wed, 16 Dec 2026 15:48:30 +0100
Message-ID: <20261216145344.502992543@linuxfoundation.org>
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
 


