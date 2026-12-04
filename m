Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385320;
	b=1FSWIMyl9zrHwfrPpToMmzMan+S2q8khtaTA4IenvxkMJGumPw8tDwKrirHo18H6UcyE
	 bucxitKzusKWKHT6avQtMZtigmX8pKf3MRUhY7xzBrNmAxkrqJw2ruorq3ECrlqpLxd43
	 TeUJarkX/JAPgwFl0wGV3PEb5gbk0QnHUeEAAy9OZe6YgemzMc3FlaT107SnT7CZlb425
	 0oBhEq1MQ/EJMNcJMTT2aNqsV2WE+KcMirVb+edLPN+ka1BiOV/VM0EOi1CN3azhn0QDe
	 oL0nSDAKp59VhA2tCW98bHr/H2fMtfG6ghMfsBVutaisNNZiVPn4t6MT2Xm4T3MIrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vRjimzIV7gAnW7pS8KXPq5TQguUcG4aOwIj97EtqqDk=;
	b=2NgXQUleulZZqdzp3JBEGnC/bgBjI2CJ4XWfMiqKSfK/tDHwTvTJrWfgdKNT2cbvOIFO
	 bIipYe8aOKeQWhdDKWJPTR+1tRWNWcCDxEaav6t7QcUD+MrNTaP40O3yqz+gUxyaTzf2p
	 Jz9iLHDF7b2t29/fiS6wbHsV8P/fdEAA/qNt4BVZUBHJgk0K7MwmUjUiSRstNfpnC+V1c
	 gRuckf/Y5PXLJWFUiHGZkpjrqnSry2x7TUs8DCJRAmjZPVoy5Hhmrol+w0OSkLNzz+VFY
	 ZBrVG77gnEMI6GPlE8OH9ZpP8mEDtsLSMqOoZs6XxD1UizH5wS3R4c23w7ccgWI8Ebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OgXnQV1u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A24606A322;
	Fri,  4 Dec 2026 11:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OgXnQV1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3EC1F000CE;
	Fri,  4 Dec 2026 11:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385319;
	bh=vRjimzIV7gAnW7pS8KXPq5TQguUcG4aOwIj97EtqqDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OgXnQV1uMY/mSIUENrjV/GeFLqCbPc0qybmWlsO4EZ9ZOdGOCaXsUQf374yvYSIM9
	 mWjlq1tIPRfLZPP31sglv0TT/Qd2RC//FgAsUuVKJ1rfGOzDNAhjA5hhToHr4J+e7s
	 QXY1qTXkmWK4HJHnq4hxWiuL52n0dIBxs8KVYXL0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Kyle Zeng <kylebot@openai.com>,
	Allison Henderson <achender@kernel.org>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Subject: [PATCH 6.6 0508/1167] net/rds: Do not unpin a page after a failed atomic pin
Date: Fri,  4 Dec 2026 18:58:55 +0900
Message-ID: <20261204100715.294716921@linuxfoundation.org>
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


