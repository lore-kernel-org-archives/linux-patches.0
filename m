Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441561;
	b=VY5L0sQW0byAjXGKnI7xHKeViIZLUcLL42zkR4Si1Y1JLG7RaujnaAcrD2jAuWCHCJfa
	 6GVHn3P4b4y/qlDVrD90BTQtGZwcrGDdwRdGkJIrk7t2Z6v5mT3+3rhARQgenw6b0cw1N
	 QJjpYj2PJPj3Qo2fJAtaF8IJ/gm5jNWwh4j4TGmKdp+Lpv6DkIsDAMGLc8xzlzRYo+JmC
	 r+EZ8MEAzrQmCvKMo2zQFj5K2UFRW3IdTIOq7tc4eri9C4DaVQVBOwGU0RPKCao0yWhFM
	 +Gg6hOPug0Utl/DiB8Uy49fAi87sDcCcEOQMSLwk1PP18hENTEUcaaIiGwoppa2co7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7WSa90/arWSt1OVDL5t5aczCw0ahGc9TbKAYrIuRbfo=;
	b=xmq3TPUyIeZRZdTTnyxqp2LNWM3Pq235RrkaVaVEjpAEKxL3rOyzd+G3dNg1S5cvQc7R
	 FPJ+A44RF1h5kOGnp0OUyzaPhxw1rsc3FNrOlJZMB+TYpfceOUoolwTDs+691dMmllAi7
	 HZd89s1zUGxNUeMvoBGlC4fhMzMaQRgOjaQLWK/bSePHbKmYeKHxJQDuK5RrBbvNhC6Ek
	 tn7svDgl7IS3KeQAFwbbemVHS79xrw0eidaEC6b8hVN5qwyZ5z2mTSzzFTq5CaHG9U0M1
	 jI8uC3qT9nd24pMXgsXIpVKRxDBGeTtYgC1Ck4amcjvFnq+xNN0HzFwq4iRQHyP+y5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILEwMFYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE925606A31D;
	Wed, 16 Dec 2026 17:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILEwMFYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8601F00936;
	Wed, 16 Dec 2026 17:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441560;
	bh=7WSa90/arWSt1OVDL5t5aczCw0ahGc9TbKAYrIuRbfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ILEwMFYfjbNzahhcYqolFFeDrDO6Lr+XtlS8AulKrbZpMcKt87BTA5MxRnl2XKAFj
	 fbXXTxRBEV0Td5oVoX/9Q4rDzMdWUE1Pg1+Zq3rJL6DSIv3/NIQxcXeBWP+MI3H8wM
	 B9VqiIN+y9subaWKStBkYM7YJkW+Ye+kWEACRyBY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jo Van Bulck <jo.vanbulck@cs.kuleuven.be>,
	Shukai Ni <shukai.ni@kuleuven.be>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Subject: [PATCH 6.12 431/747] tee: fix page count in register_shm_helper() error path
Date: Wed, 16 Dec 2026 15:48:21 +0100
Message-ID: <20261216145317.698658877@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -330,7 +330,7 @@ register_shm_helper(struct tee_context *
 		 * If we only got a few pages, update to release the
 		 * correct amount below.
 		 */
-		shm->num_pages = len / PAGE_SIZE;
+		shm->num_pages = DIV_ROUND_UP(len + off, PAGE_SIZE);
 		ret = ERR_PTR(-ENOMEM);
 		goto err_put_shm_pages;
 	}


