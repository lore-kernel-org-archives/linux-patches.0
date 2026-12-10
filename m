Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917055;
	b=WrHdEsDxaPAREbINx1z6xUcON1Dw3qVL2mfI4SvPJwz03klFKleWOGw94TJJmesndh89
	 RX3n5K3cqAPYyVcq2LwK4IOcNvemkkYIdHPVc3yH5PkAIqBSYk3Qyr3yNZCUz7BZwvt6Z
	 rR3HghUmtMbOzLGEBVLpJPQGOw93OYgkkpO4xSPwWvjwAORF3YS63lzleD1q1wwGWPgEs
	 N1RB0Th3HqtIQHW6IHck00LX7YCQEVC1ai8ppn1yhRI3QFQnGFJMUwWIUHoXsi4nt57UJ
	 m9dgaeGeD+F8SWsIcUnbu7eAzF23N9ehtfU9B+3kCfzhD5UbO3aSHAYDBv3rc0J3gAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XYR5sUsXy2rqf8l9wBySStdAzobDwhMVakMn9zvbLbU=;
	b=aTgzlyv9u92/YGMoUJKiSFBzhOL3JopNXnQXqE4r1sS9/T//yFJnqvGert6DzlFU/laq
	 R8+mC73RN+LcbXiGvfTKqRVkMcFPerSBetsRxB0DDb6XepniTt2e5W36s1QBXju7yHfsk
	 CMyOK5lIOfZuXYGgZn9O+2B2/SU5ZF9B/3fBE5Mn0d2yd1+AvYGcwBlGpnpa2piAy+EH3
	 yoYugZSH5432Ox71EkP6ScvGMHvSQYzVy4U9DE2ykwRlBe7YgpeRE+I+TJw6OFpE5jLdR
	 gDqg4/lwdIu7ySW5ipSiyJV96tJ1qI6DJItJUMvMy/vC5KCMtPXLaKcLe3W6xQnPv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cQJ0qbJb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9153606A327;
	Thu, 10 Dec 2026 15:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cQJ0qbJb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3381F00936;
	Thu, 10 Dec 2026 15:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917055;
	bh=XYR5sUsXy2rqf8l9wBySStdAzobDwhMVakMn9zvbLbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cQJ0qbJbkYaPAQ6wiT60pAm3/TjGUOvnysZdO459xMfsBXJ7J78btVM4KvIEjqLgR
	 tQsMLX0vbA+8x2hVcB9ZAEY3R7bDNHyvBWMi36K9ZVJkJsx9HCekvA4igXCnINJPN/
	 zR60unfgrr3an8EHXyN3to9YXUSJCZyNE/TLJtjY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 093/443] nvmet: validate the LBA format count of a passthrough namespace
Date: Thu, 10 Dec 2026 14:34:56 +0100
Message-ID: <20261210134022.447632576@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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


