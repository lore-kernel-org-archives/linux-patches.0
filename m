Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385565;
	b=A3ApnkpH++XMZSEqFk3HAd7RxonhLBIW3Lf+KrB/VpiKOuuT9aRUs0ZHoEnwr+oD7rJC
	 LMgJ4vag8fjlnifr9jqaVODdnyQFf+MYClhGdzdKLNafTjFmsWIuCD7+ZwDL9F7OwyAI4
	 T6ecq7WuTdJndT8C8sUglBy6kw9U30d77xbswaW1yNbILqJETd98S2RbxHhhxTK+/vh0P
	 JeYQLaKWJQBASh6xHR7kZXRT7/x4A6MoOdTzI0ubW7bvfeOxVJ371J+42dSOkqBcI09OE
	 nqb8MYAZY9cQnnSg2GWv9HPdLOeo1+/khg16Vuq3PsndP02NLgVBYy4QeyqlvWDbmgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RZVKUTp+yTPvyo/sDZdM+VgTWr8ny99qpA40H4oJRS0=;
	b=0IFqcpnQ6VopXnTuNu1DgTH7YSCLSmBMJu6UDHBrEKYja4PD7VCl1fFu8KvJk27j9FGu
	 55jnzdwmv9wXpXnX0tXt8rD7n8+g+B1LXD1CI1h19Pof84PV3K6OuJHfGPVUuEh9Aeu+q
	 TL5yj1FizhkhhJsIj0Ty3jBNKT8vXV7GbhooUU/Z9OMChyqJDsS3Mxieiefa32+KG9MU8
	 Oe6AJwaie78bl6e7rDvhmBC7BRr57xsNNkFj6stJi3Q0F147Zlih+J7svO1di/AJTaIpw
	 FQ83d0E5iWg9Vv5E4kdc5MzcnR1PfHehnyjVuTgvsrN3qBSsQOLWKbd9te4AprQaY4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5rVxHDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B83606A334;
	Fri,  4 Dec 2026 11:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5rVxHDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ADDD1F000C2;
	Fri,  4 Dec 2026 11:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385565;
	bh=RZVKUTp+yTPvyo/sDZdM+VgTWr8ny99qpA40H4oJRS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5rVxHDseKWGcrZwOIiTnBdHguj2PKBJCBwqalMKEiErmPOTShWpf2F0R8CEqkl0D
	 B4sCn9dIdaxzy8SUveBuZ/o431Ee/u+4edUbnXzszjOiABG4+0mr0EWGhuXbcCLKOx
	 WoHrzGeTBqNn1ZYUiDqs5ghGPzIOQTP1i/I/hs74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+4b232570d625662eaab4@syzkaller.appspotmail.com,
	Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0603/1167] dm crypt: fix use of uninitialized percpu_counter in ctr error path
Date: Fri,  4 Dec 2026 19:00:30 +0900
Message-ID: <20261204100717.763940690@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

commit 8ba1ade3e6b595b9091040feaa3341d7e45ba95d upstream.

If percpu_counter_init() fails in crypt_ctr() (e.g. when the
underlying percpu allocation fails under memory pressure or fault
injection), the error path jumps to "bad", which calls
crypt_dtr().  crypt_dtr() then evaluates
WARN_ON(percpu_counter_sum(&cc->n_allocated_pages) != 0) and calls
percpu_counter_destroy() on a counter that was never initialized,
because __percpu_counter_init_many() returns -ENOMEM before
calling raw_spin_lock_init() on fbc->lock.

With lockdep enabled this triggers "INFO: trying to register
non-static key" in __percpu_counter_sum(), as reported by syzbot.
The console additionally shows "crypt: Unknown error (-ENOMEM)"
because this failure path sets no ti->error.

Move percpu_counter_init() to right after the allocation of cc,
before ti->private is set and before any "goto bad" can happen.
On failure, set ti->error and free cc directly, so that
crypt_dtr() is only ever called with an initialized counter.

Reported-by: syzbot+4b232570d625662eaab4@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=4b232570d625662eaab4
Fixes: 5059353df86e ("dm crypt: limit the number of allocated pages")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-crypt.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -3253,6 +3253,14 @@ static int crypt_ctr(struct dm_target *t
 		ti->error = "Cannot allocate encryption context";
 		return -ENOMEM;
 	}
+
+	ret = percpu_counter_init(&cc->n_allocated_pages, 0, GFP_KERNEL);
+	if (ret < 0) {
+		ti->error = "Cannot initialize page counter";
+		kfree_sensitive(cc);
+		return ret;
+	}
+
 	cc->key_size = key_size;
 	cc->sector_size = (1 << SECTOR_SHIFT);
 	cc->sector_shift = 0;
@@ -3264,10 +3272,6 @@ static int crypt_ctr(struct dm_target *t
 	crypt_calculate_pages_per_client();
 	spin_unlock(&dm_crypt_clients_lock);
 
-	ret = percpu_counter_init(&cc->n_allocated_pages, 0, GFP_KERNEL);
-	if (ret < 0)
-		goto bad;
-
 	/* Optional parameters need to be read before cipher constructor */
 	if (argc > 5) {
 		ret = crypt_ctr_optional(ti, argc - 5, &argv[5]);


