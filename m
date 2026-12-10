Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910310;
	b=Hmv7+/vikp5NWJEOhbGb8M69G430wywJWUlH456xIM7y3kyExUl/5/c14RybaVok1ZZF
	 F0plAIsMRlYdQvFvkyRIglj+C5TnewQdX4iEvKPyzEpPqqY8upaZ/iVORb5aTCLvB2xh3
	 giBcWz8UUw58QJcEgaVCOsqFd+VLTU+sSgbqIFaXwDbDYhP0MyQMW4BBzPmbaAfQgpd5B
	 sBG3ae1YOvYIUPkJl1BYXb6mXuFwY7d+TYuXVOPQ0gaBToRVpB7lUmCRqDX8U3qgLoE62
	 dXYfyIJZH9OCl2CApLN5onr65yR+ImyoXxg7CiHQHUZ6IBMk2A33YS3mXiLyRpCnMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0peOmwoH4t9BwzHa0NDvdvojuj9v6rAKVN5jnqadx4=;
	b=R/a+Lu9SDXN57KyxbiqFdZoaMgMIjVVcUi546YckKcBf3jqmAzxm5KjRAjSsYQSh5Uuf
	 LjGm67AA0wQr6yxblkdtPyTdKc4lRt5eaA2+CoeY3zd7SLoUv6oH8V/KWivDu1VhLxfYo
	 f1IPlL9ABIPOotzNZN4SyjKwlwUTe1bUs7z4aheii4QeGUdpyuuNFJBZxw7tJcxsTlpNq
	 nomiKFwi7aHY2ZRT4r10mG3bUcaVqjkyXlosXMd8Td5f9/UN4357IZFtJ7Vx+TiOYxaq4
	 Vx82X4XUQnSnkaNtessxQg7WIX0iS6u/xqfE9qzW2d6W0iA2YFc9i2DwrXSNyiIJU7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0OwEpRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7C8606A325;
	Thu, 10 Dec 2026 13:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0OwEpRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D58CA1F0092B;
	Thu, 10 Dec 2026 13:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910310;
	bh=p0peOmwoH4t9BwzHa0NDvdvojuj9v6rAKVN5jnqadx4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h0OwEpREFSiFsBnGQlN95QBKNXC1DnEbrqpDyPmJ7jL7Q/NMAD7BDBy3G64I1JCrF
	 sDUtEYLm036M8R4L511rGGV0pdCSk7x/SozeCUKEITEFfgL/NvthTy1FqWwMQz81j0
	 3FDIyN7MpkZ2XlkeQMUBsXSkTjrDbY9Ok0I3PRVk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 066/509] nvmet: fix the CSTS state iteration in debugfs
Date: Thu, 10 Dec 2026 14:33:33 +0100
Message-ID: <20261210134025.082885536@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit ba1fef1c8d050bf4252dcf55ad830e9cfbccfa22 upstream.

nvmet_ctrl_state_show() uses the size of a sparse name array as a
bit count.  Its last index is NVME_CSTS_PP (BIT(5)), so the loop has
33 iterations and evaluates BIT(32).  This exceeds the width of an
unsigned long on 32-bit systems.  With GCC on x86 this can make a
normal ready status print "ready|ready".

Iterate over the 32 bits of csts instead.  Check the name array bounds
before indexing it and print unknown bits as unsigned values.  The
out-of-bounds lookup requires a reserved status bit; the current target
code does not set those bits.

Fixes: 107a23185d99 ("objtool, nvmet: Fix out-of-bounds stack access in nvmet_ctrl_state_show()")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/debugfs.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/drivers/nvme/target/debugfs.c
+++ b/drivers/nvme/target/debugfs.c
@@ -78,18 +78,19 @@ static int nvmet_ctrl_state_show(struct
 	bool sep = false;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(csts_state_names); i++) {
-		int state = BIT(i);
+	for (i = 0; i < BITS_PER_TYPE(u32); i++) {
+		u32 state = BIT(i);
 
 		if (!(ctrl->csts & state))
 			continue;
 		if (sep)
 			seq_puts(m, "|");
 		sep = true;
-		if (csts_state_names[state])
+		if (state < ARRAY_SIZE(csts_state_names) &&
+		    csts_state_names[state])
 			seq_puts(m, csts_state_names[state]);
 		else
-			seq_printf(m, "%d", state);
+			seq_printf(m, "%u", state);
 	}
 	if (sep)
 		seq_printf(m, "\n");


