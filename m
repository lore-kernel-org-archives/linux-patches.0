Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388117;
	b=2UHknTIN+CBr+Nv83jeaXtEj6+Wb3x+CWNokRCFxQNu3R6KV1PJsVF/+QErDgcGxj5Ev
	 bbd4PiHXUgyxsiX6iP5xVC1rsebmbFDCaIDKkTwiTbQhJkbTPUXq71oJ/6XxjlpDBV5EE
	 h7kj2mNzkODyGdexQzqiUEEI6i69LcXxlvMOg5t6nLO7eaVqB5dWJ+KSY3upPRxPJsKw5
	 dKuqzO1ZZ8nAgaFepX8JIs6+kwAi9IS9BLBUNJsbv80mgjBLO6mDHBVYONuvdP0FLqHW9
	 r9ugOf48rFXPRnQvkhOjLxybeKK/waJvhm6PxRaMEtoJjqb6QU5t2zAR1ul5zRG/pBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNJM2lCfSDZDzGAWlsp0Ns+eJPl7msePht4FBXjqC4E=;
	b=POE5swfTBEtRftXcgVFt1mZm4FUDp+VbMxNy3remkYNcNQiX9WsY6GsPRBaJPoqCMndx
	 swXvPyJJtqhCceGNg/esFLZx727K0DywwH0dueZ/FVvZ3NigNTQYWpcHcThcdK8wIX9Nk
	 TdWZ17d5MOjIEwmqpOijXMUNQu4tg67rHy2synS+ijRRKrEpkIN8Ir19+FYWJrnSWlUYp
	 Sro7o4yAdyaFxK82o7iYcCnqb6Dy2YEzACg6QS0PmYmBFy6Zxo1Er5cqMJsc8BFevV4mt
	 bREBJdv2DcgBPlErVFpn7uLAc79gHfYMRMGA9K/8qWVS5r6koP81w6HsE+SaPYAkL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CJfFfQR7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8A0606A32F;
	Fri,  4 Dec 2026 12:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CJfFfQR7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D221F000C2;
	Fri,  4 Dec 2026 12:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388117;
	bh=uNJM2lCfSDZDzGAWlsp0Ns+eJPl7msePht4FBXjqC4E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CJfFfQR7BV3kI6CNuEvXiBf2qzmxKUw/stP2W+hc2CW0c/pi97ykoiErODp/YcGZl
	 P+9X+Aw19qG8AWTt1Ex/F4lALIanI2iDF0Hg9Owyqgcs4vy/EReyv8foMw6LqMXW7q
	 96tyTuB/MMejW9kea3f1pChaunHusBBmLzspSRdY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Kyle Zeng <kylebot@openai.com>,
	Allison Henderson <achender@kernel.org>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Subject: [PATCH 6.1 0488/1059] net/rds: Do not unpin a page after a failed atomic pin
Date: Fri,  4 Dec 2026 19:00:19 +0900
Message-ID: <20261204100656.880317648@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyle Zeng <kylebot@openai.com>

commit 8d5ce4751fad9499ea408163af7f410f18a85782 upstream.

rds_cmsg_atomic() assumes that a non-NULL output from rds_pin_pages()
represents a pin that it owns. However, pin_user_pages_fast() can roll
back a fast-GUP pin after racing fork() and then fail in the slow path,
for example after a concurrent mprotect(PROT_NONE). The output slot can
still contain the already-unpinned page.

The common error path calls unpin_user_page() on that stale pointer.
This can consume another subsystem's pin and allow the page to be freed
while it is still in use. A local unprivileged reproducer triggers a
KASAN use-after-free write through an io_uring registered buffer.

Clear page when rds_pin_pages() does not return one. The error path
continues to release the page on errors after a successful pin, and
successful requests retain their existing ownership and behavior. All
four RDS atomic ancillary operations share this path.

The issue was found by an LLM.

Fixes: 15133f6e67d8 ("RDS: Implement atomic operations")
Cc: stable@kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Reviewed-by: Allison Henderson <achender@kernel.org>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/rds/rdma.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/net/rds/rdma.c
+++ b/net/rds/rdma.c
@@ -960,8 +960,11 @@ int rds_cmsg_atomic(struct rds_sock *rs,
 	}
 
 	ret = rds_pin_pages(args->local_addr, 1, &page, 1);
-	if (ret != 1)
+	if (ret != 1) {
+		/* A failed pin can leave a stale page pointer. */
+		page = NULL;
 		goto err;
+	}
 	ret = 0;
 
 	sg_set_page(rm->atomic.op_sg, page, 8, offset_in_page(args->local_addr));


