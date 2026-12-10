Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915681;
	b=mmKrJ55+QECsLrg1u2FVha76BYe9knE0SqpzlXHp8ZvvPXMEji8r6rzx0pNVk17CIv4Z
	 WoLJU4bQxMuPHo99pnbzsTj3Tlm+b2O2jVGhFxrn9hmh1hLu4hzQSR8floFcpjYwUBvxq
	 +xFgpbBJzRR6KSlSgix+6QlHF7ja2gexPVRVMoLFCn7yRx/aD8Kh5ZY82k9OdhZkrzkn4
	 PDSKfQRbbYUDuvXjSCYwhG2wTEOfrLfzA7T8VY8+1UPH3Ii6RS/ec/7j2WLZbO78rDSdr
	 oEsmMgW+zb72Kag7beI0+imnxDctxVoUkKQVsEXQE2xylL39lYovebtS4cW/bZZbW3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hN1fw1cbiOmfwaGsHk6AXTsgz1F1ZVP+qTgo48Gsy7U=;
	b=YD7jRI5f1ydWmt6Rwj2uL4yvOuGjmcsp1pExS2zsaptYfWF60el9U8qfq4e3U/zG6ayz
	 QayeQNsZcEvQEMUw8QPgRkgh4eIHGD9I8HmJ6oIfNr9KMzLFuykslX3jwf3qu0ZSOsZVw
	 eHMZrscw5tKYnDWJHzOkZkVA0kxeMLSC+2jqOpAogh+4ggMf2GYKY/RjyCOnj8+Di047s
	 aYOOhCk6o+HCDUW/WMeMCDQIG2QYv52FoSX/mANZABBf6YOTG20arB9FyeDYaZLxbSBFY
	 pomSdb5WgDZtjblBKr7NZSBhRqXuB03zCtBquezRlyg1t3k0xTJoOCdOE7ugBZ6f23A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SgU2/UTq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDB2606A31A;
	Thu, 10 Dec 2026 15:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SgU2/UTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E197F1F0092B;
	Thu, 10 Dec 2026 15:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915681;
	bh=hN1fw1cbiOmfwaGsHk6AXTsgz1F1ZVP+qTgo48Gsy7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SgU2/UTqlzR+xLzhkyfi9oPZJiA8j62QtSYVIbbuNIEKDuwllEkcAKfwGQ3tcHV7J
	 AaPnCHV3/yDUU3+6lIaM+KZerMKORQQBkS2PIu3Ae5CBP40uc0dVXR1DejR7T0LUhC
	 qYDBgbdfTgV2ap9b+irsHfUWfAdQIaNnAbNJPF58=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 119/502] nvmet: validate the LBA format count of a passthrough namespace
Date: Thu, 10 Dec 2026 14:34:27 +0100
Message-ID: <20261210134026.362369844@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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


