Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435195;
	b=Wn8kuSNsI8uIbIfR83xo4CPhoZtcwDplckxeRquZjlK+ujnqjlon01HBFusCRodUVVKn
	 vK4zyjZ3DMYqRj3lSRAlalWp6yy1VbWmHHkS/NxfSbAs3MOrHNAVkIFlxy4vQNxX3zv1B
	 uRDYj8TBS0jcUORdE/wvA76Qq6Tt87TTZJo2jyTUZcAiE0k/yz+8JLttUPgpRpDMmHadc
	 zc155wrUkFNMRlikNmNCSrFA1Eg1fP1wd2LPJsj2zhBCn6LkD+S04eWgtQ8vIhJd0ggZn
	 VXjIOynrviZyzFplEPwnUtiga4hLkMB+OYjQ3Q/cYrpuAyXgNrhH9zGH+X0ohKXbeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9WPMnkXJQwLg4ZrZaE7smFHgN57kYYjjMYdZBVLDJfg=;
	b=mRpgHgweoHxeWfs1klBSz20DDqNBipxnbHghRtH/B8H1lYtv6VgYBRQUg3Rde35bKhmp
	 NVyx/u+LUv8BlRaBO65NHhFt9dhG2NwySs6oeVy1PU0POSBlkHmUL7E0BUyoAbRe28QlM
	 gLWyEC1JzIg0prouJ1JKYz2OzPYEAUu8H26m0JWv7cjIEYGqjsIXOj0agszC0jxkmXeLQ
	 +C1azZ1wGhaNfrsduivDp636rA7OfArwOPGbUOXgSWGYazKqa3ii760fhK9t3oN9zSBJt
	 wMNEToc7yKm8Zx8vWYvn1o3qZxyjh9rkf3Hhuu6pIyjSN+tFUTFToSLZH/o6lN+Halg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0hBMK+d8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25BA606A321;
	Wed, 16 Dec 2026 15:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0hBMK+d8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA311F00936;
	Wed, 16 Dec 2026 15:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435195;
	bh=9WPMnkXJQwLg4ZrZaE7smFHgN57kYYjjMYdZBVLDJfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0hBMK+d8SqI4kMA9KugU5H2oWC08yMrcjl3z0ThboCm3Qcz45jJtt04ehd9nZx3Fm
	 SqHRlKrh7a1VRDJlDmjYTkwsqLbp1E7sotriX+3BESsBIq6U8FLOqkK3Nxx965H38s
	 KXlZwcmt8XpueI3XJhO/K0qi1NLOb9pzxFONPAQ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jo Van Bulck <jo.vanbulck@cs.kuleuven.be>,
	Shukai Ni <shukai.ni@kuleuven.be>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Subject: [PATCH 7.3 0576/1124] tee: fix page count in register_shm_helper() error path
Date: Wed, 16 Dec 2026 15:45:17 +0100
Message-ID: <20261216145356.986895639@linuxfoundation.org>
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
@@ -462,7 +462,7 @@ register_shm_helper(struct tee_context *
 		 * If we only got a few pages, update to release the
 		 * correct amount below.
 		 */
-		shm->num_pages = len / PAGE_SIZE;
+		shm->num_pages = DIV_ROUND_UP(len + off, PAGE_SIZE);
 		ret = ERR_PTR(-ENOMEM);
 		goto err_put_shm_pages;
 	}


