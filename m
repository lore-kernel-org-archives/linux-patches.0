Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435163;
	b=YW8VZgn8WKyde/lqBEH4FJuFuxzKMBAS7SJPvM1gk3C6tJryQpuHJjnl4vGp1Hc8CWC8
	 PEaUeqmtSAhYkjKZ9wrR/+Ek9NglOkZw15plJxaMx2zr9vXPMsycWlHvAiFeZCwUVtarD
	 R+PRR+XtPEyEfke3YORga7WRuA8pajFEkyDsbgqqqeCJj8tHO8ohrzwFKQVULRNmgUYzj
	 wsdOdyABMBC1knx3pbO3SE0XIXNaqdeWhSrpaiRcAzyRN0zftaEvs2mSHuTwzJC5xk6xL
	 foQIbNjYfTgdgWHvq8hg6TxLZqgLwIiBZ5IVEuux7VDlasV+DxAV0FgpxU7ED1qg1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uP39vfsNI98vkTJMwSBg/3dM8DhKsXpjYGDTo5U5J+0=;
	b=mAlmd0+ISn0+nD06dmC4NyfvVqBZm7VAuwJj3i/9LaCZG1LxX9DoB35XOUia8onmYfTg
	 fDYp5C2C71qP0O9EGg273nv+YhGZII0dEUlQrEJH4hG1nLeBIyj8JQXm2FVeu5SYOBgIb
	 C4J0sZEf+6YUu3UUeZgYKUmmjVBZo1M/nZtCLeZ2bD4j2+yKdyR3onDeedE8NHNIenZXE
	 BW7JDfHhERKbNUmTad04FUjucgpVQYImpT6ANJk/ta080vDHBq72ogVFyC14nGZfLjvpr
	 PDcScMUfKaFRPJEEddXzxLInvXvumsMjxltAog2pYSevCzsfUD73kq3wF3KH4w11aew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m2KEAwnc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415D4606A320;
	Wed, 16 Dec 2026 15:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m2KEAwnc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467401F01562;
	Wed, 16 Dec 2026 15:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435162;
	bh=uP39vfsNI98vkTJMwSBg/3dM8DhKsXpjYGDTo5U5J+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m2KEAwnc/ciGvSm0XXluEbfwG7oIfoQvnJTUH+gjVUZLZ7beCJCZzRTVPUcL2nttH
	 YqEw+e2UbuEKt7z7s2Cd+G0VMaONfID0rycJt6Os9NB7fE8xWl8zHI0u1DtDeOyMqU
	 WU5HLwynx916RjwlQdx31UZg2lVR8EY6mUDkHVVk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lvc-project@linuxtesting.org,
	Georgiy Osokin <g.osokin@auroraos.dev>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Subject: [PATCH 7.3 0575/1124] tee: shm: dont warn on an oversized page array in register_shm_helper()
Date: Wed, 16 Dec 2026 15:45:16 +0100
Message-ID: <20261216145356.959359812@linuxfoundation.org>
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

From: Georgiy Osokin <g.osokin@auroraos.dev>

commit e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5 upstream.

register_shm_helper() sizes shm->pages from the length passed to
TEE_IOC_SHM_REGISTER and allocates it with kzalloc_objs(). A length above
2 GiB makes the array larger than the page allocator can serve in one
block (MAX_PAGE_ORDER), so it trips its order warning; on a panic_on_warn
kernel that is a panic.

The size comes from userspace and the request fails with -ENOMEM anyway,
so pass __GFP_NOWARN. kvzalloc_objs() would not help since kvmalloc
warns above INT_MAX as well.

Fixes: 033ddf12bcf5 ("tee: add register user memory")
Cc: stable@vger.kernel.org
Cc: lvc-project@linuxtesting.org
Signed-off-by: Georgiy Osokin <g.osokin@auroraos.dev>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tee/tee_shm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -445,7 +445,8 @@ register_shm_helper(struct tee_context *
 		goto err_free_shm;
 	}
 
-	shm->pages = kzalloc_objs(*shm->pages, num_pages);
+	shm->pages = kzalloc_objs(*shm->pages, num_pages,
+				  GFP_KERNEL | __GFP_NOWARN);
 	if (!shm->pages) {
 		ret = ERR_PTR(-ENOMEM);
 		goto err_free_shm;


