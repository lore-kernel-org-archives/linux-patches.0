Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385183;
	b=XYYtDlwfEEAEfqoW3J2CCloPYQ35TIe2I67aLykujPc7BzTkcOswsNzTY1dCiQuqsLdi
	 61S8agva6Kmr28AtOTo3YJ1JFzLYDP1DwnuSrCyr1suuUAMWKNr0mmbJGBwuCdCCiObTK
	 aRoQvv+z4mD28IgwrDjkhV8COSHheyTHdGOMBnYwTcGymUcdOhmEIL3OOQjG+OSid3Sp7
	 Kp9uErZ0wrJy/z6c0hwIiy2RHUv38Vq0SNFUsUSgE7asYkDDo5MaaUDOf7bXuKTiM9bAW
	 +Ece0oYZWza+5DVqZIpbJC3d0sMo/fm1BbMo4JTtDdjSUEwjbm7Pyrky2cewvGyqCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jWGn5bORgcqXJ8yeeQ0xyfkpxH0G3GH9Y/eknBrGsuQ=;
	b=z3iX22SujzFVEkKsF/rOYitrpotBmBPABhL7W5j/WRBMpydkJvuy/l4fQ5+hAp5wOLeY
	 Qet9Y9xLX9Ic4j+eHSiQFuTHL1Rl0kwa+Wz8IqiTMqwZgDl5mhMC0j7ef6f1jF5KfGiKy
	 nGYWXNGXCNwU9bbWi5GMOZj0TQP/Q+Njs2kFSr4Ngoxi31fUHGFum3FSxVUSDSlYxO58s
	 E8Ccrp0e+FkFasu3tY17flsExyXY9ei/qp3zNRCBC1YNQJYyXFMTMJezDVs/uvu2f6gXP
	 lic61vpX/UsapTCXLDxhMS0VtvyHfQhT4ZVIpiNZS3jrd8GJPS+SPO6DgNohB7/28oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n0QWKUuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E26606A322;
	Fri,  4 Dec 2026 11:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n0QWKUuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5001F000CE;
	Fri,  4 Dec 2026 11:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385183;
	bh=jWGn5bORgcqXJ8yeeQ0xyfkpxH0G3GH9Y/eknBrGsuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n0QWKUufWqj68pAsLpS3g1PwCd9PMU4wGcC6kq77BO07zJm+kW4meBn0FyAP7PQ82
	 OgygUC3ikgUJa3JaFOJcG+H6EF+2JTw5QGT5vxWbVHrw0GaP/NJXM0yjmKDp+rG5jC
	 td6eREmSP3FoqSW1RguJ2l+CZ5O0hEdRi7X7Jyec=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0451/1167] ksmbd: disconnect on invalid encryption transform flags
Date: Fri,  4 Dec 2026 18:57:58 +0900
Message-ID: <20261204100713.761098077@linuxfoundation.org>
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
[ sashal: Inserted the new transform-flags check in smb3_decrypt_req() unchanged, but adapted context because this tree lacks the compression-header check and the original_msg_size local. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 16e7ff0b618a1..727b0bca9743f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9552,6 +9552,12 @@ int smb3_decrypt_req(struct ksmbd_work *work)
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



