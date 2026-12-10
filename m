Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910316;
	b=q/s8pXvqs/mZa9SZpOuzUqPmcgWlGHYO0UdEXMv7fItgMEOn4D9b76Q0xeFxzJzL8Gvt
	 m5Ct/c29Rqco87qll7qZeGem6A6GmAsQK/ozN3pQJp7sEL3agF1c1s4YwFxocoB+UG0yZ
	 2btmDSq/qTSvsEeFjwi9X3A5lCyW8681fSrdwVfQw9mTN/t13YSe+1iM1IDbRkBKcaFBJ
	 GsRX/5/7SNwa+wArWYqXLxKS1XfNgWuWhX9y9EndaMaOgh64x8VDaP7uHrWdaauXu7KYX
	 dFmD0T6zOVVYbqvxL7BH2RsvG+SoGP4cqp+jPuqUVlZozz1gfFSlIQnC/V5S6NHI3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Anm6VnCaMsnUNM/bjx8PXQGrm8OpEFQgl22fDtuNhPI=;
	b=gR6I/Y1t3jVb85H40BxN3tG5vqDnRt6Oo9Z0OocKp5740ShL7IszlFRxv7sDTsc0ci6v
	 +O96HwS5HV7/g02kga6JZqMj/+cwDv6pCgI+E88vq7etd1+6adQ8ckIElf407uyugL64M
	 RY8Zu6Thfy8+u5XBWPoY+7UoONB0JX2ALLJEfT0we5FNhWX2DaSUofkRlmqKi4Ug2tIlV
	 zARTvc783x6iEApBmBToscuuZtn9FM+WUAW3pnZXXf0MZUGUnuI3SUrYP6d6bMvql8K4M
	 SVaY+HASRHvMxza11QWwAUvlnnDYrPvoETxAyx3Upai6g59dDfUKEruA3HDseC6JDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsRgl1in;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B88C606A327;
	Thu, 10 Dec 2026 13:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsRgl1in
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888A71F0092B;
	Thu, 10 Dec 2026 13:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910316;
	bh=Anm6VnCaMsnUNM/bjx8PXQGrm8OpEFQgl22fDtuNhPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZsRgl1inUBSYwKZhb2m+lPVTlziEZnHfpLdgUftu7uRfZLs7ZeY+gQsm/CgS+UIZV
	 QAWnFqC9f6Usb35LcmShicR622kMu1beeu0QD0iKt0sVIFqrHBB8FLz6f6hR9Ujiod
	 zrk7tIxeCirc6Fwkpck7Wsu6pnwKzmT5LBiBAZ5s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 068/509] nvmet: validate the LBA format count of a passthrough namespace
Date: Thu, 10 Dec 2026 14:33:35 +0100
Message-ID: <20261210134025.135585402@linuxfoundation.org>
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

commit 063f5831d8c123d28967568768cf30255741e28c upstream.

nvmet_passthru_override_id_ns() clears the metadata size of every LBA
format reported by the backing controller:

	for (i = 0; i < (id->nlbaf + 1); i++)
		if (id->lbaf[i].ms)
			memset(&id->lbaf[i], 0, sizeof(id->lbaf[i]));

The Identify Namespace data comes from the backing controller and nlbaf
is a u8 in that structure, while the LBA format table has only 64
entries.  A broken or malicious backing controller can report nlbaf =
0xff, which makes the loop clear the vendor specific fields that follow
the LBA format table and return an inconsistent identify structure to
the host, e.g. a format count that does not match the table.

Reject such an identify data structure and return an internal error
instead of rewriting unrelated fields.

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/passthru.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -195,6 +195,11 @@ static u16 nvmet_passthru_override_id_ns
 	if (status)
 		goto out_free;
 
+	if (id->nlbaf >= ARRAY_SIZE(id->lbaf)) {
+		status = NVME_SC_INTERNAL;
+		goto out_free;
+	}
+
 	for (i = 0; i < (id->nlbaf + 1); i++)
 		if (id->lbaf[i].ms)
 			memset(&id->lbaf[i], 0, sizeof(id->lbaf[i]));


