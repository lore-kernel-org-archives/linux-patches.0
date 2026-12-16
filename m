Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439512;
	b=xm805z3eDDWRVOJGxFe5q8hACBtqlto3kNlQXKDhuEbreH2cjBbnDiyL62gQAbOsZhYN
	 DiW52HpocgdU5gR9sKPBpv5qaYxCJoFHgSxRxBBQatD/cBLePzylk/MKaKAkkFTyL8bXS
	 wlrB1yDVs7XGugb27lVFrW3wVQboP2ZuE/QjjPv5VAX8P5GthvZR15w943CkAa4ON6GVC
	 oqSIFqNMe80QfGvKZY8zfNIKX7AHw/wQzOMu2cNb3qyT2qNK4RaOcXI0gUhxwWk3Goe1J
	 drEciQ7nJfvP//uttJ40YiL8hm1GOqP4FUXvUJ4T5TCX6dae1vo+shu1dX2q21mwAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UVUwmsUfxxUdGY1voQ1nl5FhgGeQa/C/i20TDnthl0A=;
	b=m+X/Va/RXwg3kBU3HuYhCeG2BOiQDVnTqW5eHNbCDZbHw+4tdEuFJLRecFMVRwwJHjeV
	 ftd8S03fdkV4OB3FPSr+WjEy7niwnOBAaP6DhYFXoawh591BYwa0gp+xlUso9hJ5IU6jb
	 s6Zdhn0SOJU51bF6KSnr+p0kF9MHUraPBq3IfIWIBueONgbov8hMZ44xXx4QqUUJO/0pZ
	 ThJ96mFQM4NSrBBdLhAksw7TyZ92C5VdSMY/bds9StYnQo+BrH3EYaaQD5ztM643Nj5nt
	 pT4vJwvCfla6CeYXiUJ0eqk9kENWBa4golR7C+PMBsm9ucfzMAtjOsTV6wfyzjb9ehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JbrnpnfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50649606A327;
	Wed, 16 Dec 2026 16:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JbrnpnfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2BCF1F00936;
	Wed, 16 Dec 2026 16:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439512;
	bh=UVUwmsUfxxUdGY1voQ1nl5FhgGeQa/C/i20TDnthl0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JbrnpnfEXUtok9tDYU6UspddtZ+AeHBDgEjj9A2vXzVhOUQ3+YcZMNjSZCnrV2x7m
	 tbGiL4Z3Un7gMndbBEr6KtgfLu7+r39VzdPzuw8HiTqa/EhwDD1WrbX9CAU70zz/H/
	 G4qqJKlajitpTdyNIrZ8UZhqhik3OBZuaQD12ikU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Imre Kaloz <kaloz@kernel.org>
Subject: [PATCH 6.18 716/986] firewire: ohci: retry page batch allocation in ar_context_init()
Date: Wed, 16 Dec 2026 15:49:35 +0100
Message-ID: <20261216145346.073358721@linuxfoundation.org>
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

From: Imre Kaloz <kaloz@kernel.org>

commit 82d9180bdd384e36dc77c1700ab2f1dd18782a9d upstream.

alloc_pages_bulk() may return fewer pages than requested, e.g. a single
page when the per-cpu page lists are not used on a CONFIG_SMP=n kernel
since commit a373f371166d ("mm/page_alloc: effectively disable pcp with
CONFIG_SMP=n"). ar_context_init() treats any short count as failure, so
the probe fails with -ENOMEM there.

Call alloc_pages_bulk() again until the array is filled, and fail only
when a call makes no progress.

Cc: stable@vger.kernel.org # v7.1
Fixes: f2ae92780ab9 ("firewire: ohci: split page allocation from dma mapping")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firewire/ohci.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -862,7 +862,15 @@ static int ar_context_init(struct ar_con
 	// Retrieve noncontiguous pages. The descriptors for 1394 OHCI AR DMA contexts have a set
 	// of address and length per each. The reason to use pages is to construct contiguous
 	// address range in kernel virtual address space.
-	unsigned long nr_populated = alloc_pages_bulk(GFP_KERNEL | GFP_DMA32, AR_BUFFERS, pages);
+	// A single call may return fewer pages than requested, e.g. when the per-cpu page lists
+	// are unavailable. Call again until the array is filled, or no progress is made.
+	unsigned long nr_populated = 0;
+	unsigned long last;
+
+	do {
+		last = nr_populated;
+		nr_populated = alloc_pages_bulk(GFP_KERNEL | GFP_DMA32, AR_BUFFERS, pages);
+	} while (nr_populated != AR_BUFFERS && nr_populated != last);
 
 	if (nr_populated != AR_BUFFERS) {
 		release_pages(pages, nr_populated);


