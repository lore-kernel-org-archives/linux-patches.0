Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387972;
	b=IAkZmAS17rS9wp7YeC5l0GFGOaOFnOLOQqnUdRDn4Mi6721oI//2mgIcRDCjAeTM1FsP
	 j9TaBlRxG3sMHHmay4vP/jFBEdAv+DkBq4uJvFm3kqzfz0/wysQPLSsosCAVKMV5rw6tH
	 XhNbMwbAGDbgB/Y9d76Te9jhC7oJs/6F+HDrCYzIkvcwJmOAmXzfs3TS7YO7EK49wBmPS
	 EOqOplWkKqmvPks47roljGQW2Mu/5zQNilQAKr0LSaTzDe1IS4TJuNaBU74o6NyUJPZlg
	 ykirPNe4yi/0ZC7kcBbdRJgvt+OmuUCnoDVHijUcSKTlsygRjKpo3MFXG1kb8tMtgpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6II5O/Ig1tGXrs2z/w0qPjL6Ts9elwlRTbynU8qPMdQ=;
	b=QXBxBqyrpjiGtwZ17wNk7JJ/9E93Xm94l8uqRCyOBIkV93v+M0eAd71BBrNnmihbuqW4
	 UBcIZn8pIehummp7daehp+qf5i5wlj/72g9pB6u4k9T9889cdSeT8d4wND+fNEFC8EnFV
	 P9FFZjVt+ezZFngW1p+diFGb6phQ250Iw2ft1gSNpjESoe2EcC6WXkWTo8i/xHnsBh5fw
	 CJuU+/z+sgPD1YOusJ+scW6kZgp8tGMkKLW3x51BjnaWkYhv/Ca4Tf6/xvDizw6oqLXBh
	 +RAy90FrZSiSVQHmPMZFNZ8EFIk76ULB1GVFJTf4zJD84MQFBxSrsIsgMVvtRhXpb7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mKfp9h/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE97F606A322;
	Fri,  4 Dec 2026 12:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mKfp9h/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB531F00897;
	Fri,  4 Dec 2026 12:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387972;
	bh=6II5O/Ig1tGXrs2z/w0qPjL6Ts9elwlRTbynU8qPMdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mKfp9h/obAsCWGITzCefUkvIhm+RPGIGLxBGj7K1wUX8//w/wbwCNgKuq5Zjfjd8E
	 zq2fEnMGbgir0tQvrurBgJI71GJfL8/HWP1G8LZVTNDKqWlnnE4dV3fViA6jbP3m6M
	 HFMbf1ccKglWNgqTVaCeShiQupR4pSETs6nevd9g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0434/1059] ksmbd: disconnect on invalid encryption transform flags
Date: Fri,  4 Dec 2026 18:59:25 +0900
Message-ID: <20261204100655.561545105@linuxfoundation.org>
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 0882f124ae329eefb66b00e63b9043f24c006b0e ]

MS-SMB2 3.3.5.2.1.1 requires the Flags/EncryptionAlgorithm field in an
SMB2 transform header to be 0x0001. The server must disconnect the
connection when it has any other value.

smb3_decrypt_req() currently ignores this field. A client with the
session key can therefore send a correctly authenticated encrypted
request with invalid flags and have it processed. Check the field
before looking up the session key or decrypting the request. The caller
aborts the connection when this check fails.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: Added the transform-header flags check to smb3_decrypt_req() with context adjusted for older surrounding code, and without the upstream caller-side connection abort, which isn't present here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 8639ae4537761..a87f10c1e760b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9151,6 +9151,12 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 		return -ECONNABORTED;
 	}
 
+	if (tr_hdr->Flags != cpu_to_le16(TRANSFORM_FLAG_ENCRYPTED)) {
+		pr_err_ratelimited("Invalid transform flags 0x%04x\n",
+				   le16_to_cpu(tr_hdr->Flags));
+		return -ECONNABORTED;
+	}
+
 	if (buf_data_size < le32_to_cpu(tr_hdr->OriginalMessageSize)) {
 		pr_err("Transform message is broken\n");
 		return -ECONNABORTED;
-- 
2.53.0



