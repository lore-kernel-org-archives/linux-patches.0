Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914190;
	b=pGgvFY9ZCXglaz0OcgbjoUH4fdYxA+AAMHe2hJE+Jgdaj+L0EwlWxb52dQxpmXipZMt1
	 oVslZW9U51QfSmS1I/gr5Ak2gA8fjX/n2VG5+J20iwVesD9jW3IUIOLizwWGGgTyoNvRg
	 eTGLFm7ueW6ob+8eGat8GYr5caeDGTxyD/9j7ERrAnSdfHIYxiCGqg0bMPVY3S1eNIDdK
	 OwbpzkVgKtLRIo0g9g5QNYt0D0JuSWhPGHtL1R9KZdPzDJ/QQiaFFNHH1Zh9+bSBIQ9qS
	 p/5hWP1HQCJtF+9+W5ny3feDxvco7eDVQyuJhBPLxfU0B4yssDpMjrZXO/F2otajuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkEhUOP55BhaGiBFo/d5Mfkb0aIEtmAgwfDQZPfnGKs=;
	b=LetEDwhilqE/3fYywd47Cfm0D0Aft9jHDgEYH4X7y/Ht0j2ieaFTGJfH5IvrTWhKjAV8
	 3UeH3Zfwzh7/0/aBoxnQxAQbYSmVeq6g7IyVq9Rj52RhxmgibAYhqHEJTQJUUnZGy+iik
	 +lN7g/NkEshDyxTsTqUJena3N6aAd8GJAQZqei7bPPIWXALfmK1MIqCEkIBvhoGtqdahl
	 dhgR1SwGm4YbjNMSgbgIsStw7LkA3ydVRI+gEcLjnS05VnP4TKYy4e5plYfP4y+VmOzMA
	 Jpv1R8YN9I5JcpovAtrKzl3mkBq9Sb1AZL2eUgPMQ40my7cgfiw55psZ4XW1zolxz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I7pgKXRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0C4606A327;
	Thu, 10 Dec 2026 14:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I7pgKXRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79F51F00936;
	Thu, 10 Dec 2026 14:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914190;
	bh=VkEhUOP55BhaGiBFo/d5Mfkb0aIEtmAgwfDQZPfnGKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7pgKXRV+VzLLRfXOO6BNVIMzLhxD2GDFrx4vKOzE2cCjfqM1xkrU2MeSCxJt2QSd
	 lbjvmPawBs92wnQF4terZdwCnT2nc9QAjJMPUBTqkqzow/rAqjw5ngurC7cr1puH6L
	 afK92oR59qlXTbHGBhYTwCsO5s8bsfWm4suoZkJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 142/592] nvmet: validate the LBA format count of a passthrough namespace
Date: Thu, 10 Dec 2026 14:33:33 +0100
Message-ID: <20261210134036.061999261@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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


