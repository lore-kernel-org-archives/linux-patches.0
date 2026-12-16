Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436029;
	b=w0sZaQ3/3TKUygETZL7pCuazCmU8lA51Xv1aVvPC7yzy7UVBKCl/OVBSNteRy9iCWORy
	 HyLbtu+2APVHv4eflfSbvUa6TA8ricDOV8ScCuzvkURFMt+tGtExbZnw7sVVeINXgPBqT
	 GOSw5txhcfe4JKkZUGCdlhs53X45p5NdV1fFVfGNoceRWBWyIKY+eLOHdb4gMIJLDdmeQ
	 I883KTiQC/hdnatUyMIvEtHjhknne2sxLiddVatiKIHN/msSQEUceYR4tuWVZrfgGNmWc
	 fkW8J+72Z3KcAmOZf0fGmdAbgchE++X7W+CiX9si+1rzlcX/wZEgt1zjMwUe7tIHv4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r4W/L5xJuHx/7PzglsWEbgr56W2B1aBmjeKxTobUT4E=;
	b=SQ6l5Mi7XMCX/MtWsGai46wQhQBfrQxBfaQR7qFW00NK38G+Jlc1ne9xv+IU+slJY3oK
	 oiKaESiSnwUDC1trmg3rg6/xaiuDull0iEWtHezEcJjqiDYlL7x+L+BKWTpP4Ks8AhEv2
	 gSFlmOmA1MortT1yq6hnix7Y7JPLp/nJtYH5RWfdy2imLSrbo0xQ18aP0+wWaojNajTSg
	 MjnAbverHtL5+mdu0CEr2NljIwVOjGpEyedRQAzULqwYBkQ03XBfPjDhRq3e1/CHtg3MQ
	 4UM4qzu+L+NNWsDk6VHXmXd/x9v+guS5S0BlezydQzNOM3itpQXPkAP/I0JFSHdryUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYjFNkF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142D0606A31D;
	Wed, 16 Dec 2026 15:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYjFNkF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695481F01568;
	Wed, 16 Dec 2026 15:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436028;
	bh=r4W/L5xJuHx/7PzglsWEbgr56W2B1aBmjeKxTobUT4E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oYjFNkF6wVh2QVJV6BNYaHZCmFlDDMSkGnw27XIjQ9BBFRlUsOipuQ+VSKvEmbt0m
	 Gg2bOrun0GcenqWlXJYV4Tha/jNdh/fPOEz55b5yIjBy1MrJM3enpLKjC02GVKNqyQ
	 CbcJDb6fhxIgZW1SiNgoKGyPECz7giMKJpjYRdeA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kees Cook <kees@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0911/1124] mmc: mmc_test: Set "cnt" to the allocated size explicitly
Date: Wed, 16 Dec 2026 15:50:52 +0100
Message-ID: <20261216145405.621739433@linuxfoundation.org>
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

From: Kees Cook <kees@kernel.org>

commit eb9a6467fa0ccbf40fd0d92c25b041e3dd821784 upstream.

Since commit c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling
after kzalloc_flex() conversion"), mmc_test_alloc_mem() bounds its fill
loop with mem->cnt, relying on kzalloc_flex() to have set it to
"max_segs". kzalloc_flex() only sets the __counted_by() counter when the
compiler supports __builtin_counted_by_ref(). Otherwise mem->cnt is still
zero after the first segment is stored.

Set mem->cnt after the allocation, as that commit's description intends.

Build tested ARCH=x86_64 defconfig with CONFIG_MMC_TEST=m and W=1, with
GCC 16.2.0.

Fixes: c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling after kzalloc_flex() conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Kees Cook <kees@kernel.org>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/mmc_test.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
index 4dc16649e61d..aa30df9d33d8 100644
--- a/drivers/mmc/core/mmc_test.c
+++ b/drivers/mmc/core/mmc_test.c
@@ -357,6 +357,7 @@ static struct mmc_test_mem *mmc_test_alloc_mem(unsigned long min_sz,
 	mem = kzalloc_flex(*mem, arr, max_segs);
 	if (!mem)
 		return NULL;
+	mem->cnt = max_segs;
 
 	while (max_page_cnt) {
 		struct page *page;
-- 
2.56.1



