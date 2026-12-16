Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438837;
	b=HPQV81viD8uPkoiZkv5OTXwmCUM3qY9GomqI7Qi+hBQNaHEYnnBLXeikQ2SG/k57OeY2
	 7zYNg3c2xi1AL7BJS6BlczBFAhbjEeaOTlwUdJ++9grbSmUejmKmRqNnvxNC7pbFoWLY0
	 crQaYq0Y8ALHfNQ1jUc22lzxGnF2iI0AzOQFZ8UXHRq4zQDg7J0CwLcUepKk+P7s5ZP/i
	 O416bzs5BhaVeH7db2XU52lEsIi1o3MDsbJIdjL3gECeFaJeeC/MSi3/o2s3gnwqE/jO3
	 455p/Wgye/sRrxQuJSgo0BTw4gQHEGaUubSz50WNTzxjvj4kcXHGKHf7c4JgeNGxCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ROpu1k7i07+H+V+OMkooGOKT+h5Ff2/KcyfOOhemfcM=;
	b=chMgvAgkS8q3hMZyV3NQPJOiaNgl5WgNnL7Nqa+6+qjfe9A8IbyVn9MQZOeAqHO7Kojn
	 LoT5Hjvc57m/DwSkf0Qfko4kpQ4oop30fLFlyqOUA3Qzrj5zhD7RVdqSa06XYukNOTS+o
	 EcizW7JMbHLQ4t84VuOcgCjFsk1JFh8JUT47r95KgypKHkPt3eVQOKjUGgcl/H+7xLkWu
	 Tp0ti/Z1NVyOxeSt71AubFn6AIAH1fZCHx+wvkjmRn2azUyMrzM7xaS4Mphok5LgGYrcm
	 21nXGMW3TFlfl3WlE2qsfFQE4TTlzkk+3OXpXN8Fi27bEz1xGFF2utLusMTj1SUrElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U6VIf4n1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0506606A31D;
	Wed, 16 Dec 2026 16:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U6VIf4n1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99B61F0156B;
	Wed, 16 Dec 2026 16:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438837;
	bh=ROpu1k7i07+H+V+OMkooGOKT+h5Ff2/KcyfOOhemfcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U6VIf4n1ziKOFx9zev69P+oSwmkaKWYlD1ARfONKrhLh7fJ+W3Mts6ixJrCezpY/Y
	 UUtcsqf+WEK9+PNIBU4K/QmUTX6wPeSQOW41WRPVfI/boM6jeel63Cyfl5iN21Z4aE
	 i8j7/uYxJGHfMTeP93l/sbJtCi4UiE103l43m5Ho=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jo Van Bulck <jo.vanbulck@cs.kuleuven.be>,
	Shukai Ni <shukai.ni@kuleuven.be>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Subject: [PATCH 6.18 486/986] tee: fix page count in register_shm_helper() error path
Date: Wed, 16 Dec 2026 15:45:45 +0100
Message-ID: <20261216145340.684518417@linuxfoundation.org>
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

From: Shukai Ni <shukai.ni@kuleuven.be>

commit 12f2ff98369b3b1072e8ceb98f3bdc13154304bd upstream.

iov_iter_extract_pages() returns the number of bytes extracted and sets off
to the offset into the first page. For the iterator, the number of pages
pinned is therefore DIV_ROUND_UP(len + off, PAGE_SIZE).

The partial-extraction error path instead records len / PAGE_SIZE. For an
unaligned buffer this can undercount by one, causing unpin_user_pages() to
leave a page pinned.

Fixes: d5cf5b37064b ("tee: fix register_shm_helper()")
Cc: stable@vger.kernel.org
Co-developed-by: Jo Van Bulck <jo.vanbulck@cs.kuleuven.be>
Signed-off-by: Jo Van Bulck <jo.vanbulck@cs.kuleuven.be>
Signed-off-by: Shukai Ni <shukai.ni@kuleuven.be>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tee/tee_shm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -458,7 +458,7 @@ register_shm_helper(struct tee_context *
 		 * If we only got a few pages, update to release the
 		 * correct amount below.
 		 */
-		shm->num_pages = len / PAGE_SIZE;
+		shm->num_pages = DIV_ROUND_UP(len + off, PAGE_SIZE);
 		ret = ERR_PTR(-ENOMEM);
 		goto err_put_shm_pages;
 	}


