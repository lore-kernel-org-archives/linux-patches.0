Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434782;
	b=RgJr3EJ+5202f69DeWQ64WUV1TMWvrkM2Gimfcw8o4ijn4koxivcH1HRq2UUxzNXzqll
	 Asls/Ghm34EAmxJvrnAUOuAMEi99EGGcAh42Mpnfj6v7OfUgUlnql8RM8fHBIiuxWsDWD
	 9z6l/IKh5JmcZif+tGPpzOOipXF//CiTEXMfJeY6ukFVqtFdBlRCSH2tGI2j6XGI75kvc
	 8Ojk16+Dbl00wapfwoXgPLoJdDZIiBW9PxdJaKVUtR6KnS/P3yAY70e+z62rybdK8Ta9y
	 YPgvIKN/djjKur++wC/8lkpuQIJxKNNRrBRiQlLas8YFHWJPrZGnSBDYZ46YM2vYFYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MGWyBWzyKKMB2CEwLVztIMe82mOd1qTUqjrpvPhPxJQ=;
	b=Y628DMaqib7ia5RQQrRm8yZxGUeeh0H8hFG8WHgr7GvKw0/QOfXGMWICnR6QZmcxR01i
	 U0m/xfcOoIq/Tkx5omOVufzcwh6BST9Sbj0KnH6l2PgtXbYJx5TYdG4qe5pMr7wevGYp6
	 SgAIvnIhN6rMqBUvSDL/0f1nfQvJLIkQrl02V0IuqD+pxRSwefH7i+gVe5YG6VhB2n/pc
	 lDdgRNmRDiTNI2djUXqsutsW6lfT+cCmnJzKJh8qMDGOd3bmmwwY5fn6j76aYLfdMbQfq
	 +dfP8VZWfQ9T8UbgOb3tnYcroPKIjVmTFLGRf4nt6iesH6Gq5ZfYYuXSD0FvC5BZxmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JEBa8fo5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDA1606A31D;
	Wed, 16 Dec 2026 15:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JEBa8fo5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 138F31F00936;
	Wed, 16 Dec 2026 15:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434782;
	bh=MGWyBWzyKKMB2CEwLVztIMe82mOd1qTUqjrpvPhPxJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JEBa8fo5HC5sWqcxhMDtFKq3bQB3pMmKWAEZPKKavpQTRqpzOAltE2KMgR8JHz3/V
	 hlTmpM0C+NL5OcJwq3VCMrB4Y4+OFOR9tweXpdNArv7nQ/4OkneNBprlngVVR33wwH
	 1Q8/qYwSIDCDvmpti88yfI1ZcBzcCxL0Vh1ZljeU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Rafael Aquini <aquini@redhat.com>,
	Christopher Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>
Subject: [PATCH 7.3 0468/1124] mm/swapfile: really fix integer overflow in swap_show() and swapon()
Date: Wed, 16 Dec 2026 15:43:29 +0100
Message-ID: <20261216145354.186916536@linuxfoundation.org>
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

From: Oleksandr Natalenko <oleksandr@natalenko.name>

commit 190936e7a5da594ffcc3bee75eabb586a3866443 upstream.

One of the enterprise customers uses 6 TiB of swap, and the values
reported in /proc/swaps as well as in dmesg are still not correct.

Cast si->pages to long explicitly so that the bitshift in K() doesn't
truncate the value to 32 bits.

Also do the same in swapon() for the same reason.

Link: https://patch.msgid.link/20261118112610.122799-1-oleksandr@natalenko.name
Fixes: 642929a2ded0 ("mm/swapfile: fix an integer overflow in swap_show()")
Signed-off-by: Oleksandr Natalenko <oleksandr@natalenko.name>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Youngjun Park <youngjun.park@lge.com>
Cc: Rafael Aquini <aquini@redhat.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/swapfile.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
---
 mm/swapfile.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3372,7 +3372,7 @@ static int swap_show(struct seq_file *sw
 		return 0;
 	}
 
-	bytes = K(si->pages);
+	bytes = K((unsigned long)si->pages);
 	inuse = K(swap_usage_in_pages(si));
 
 	file = si->swap_file;
@@ -3885,8 +3885,8 @@ SYSCALL_DEFINE2(swapon, const char __use
 	/* Sets SWP_WRITEOK, resurrect the percpu ref, expose the swap device */
 	enable_swap_info(si);
 
-	pr_info("Adding %uk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
-		K(si->pages), name->name, si->prio, nr_extents,
+	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
+		K((unsigned long)si->pages), name->name, si->prio, nr_extents,
 		K((unsigned long long)span),
 		(si->flags & SWP_SOLIDSTATE) ? "SS" : "",
 		(si->flags & SWP_DISCARDABLE) ? "D" : "",


