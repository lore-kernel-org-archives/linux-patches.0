Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440485;
	b=gaKUnD6vgSZtRBdq7ZxhhBEsWO1L4+4Ca/E13g4RYVheuia+P7l+946S3aHXdr4QCnef
	 uKP9aAra+ee0g0VO0BDhKMFSxCRAyTxh/H0EJTpC18ID/UgZcnspgK1f/Q9aDkvwhnHqe
	 Ky3CMG9jWMf7kN0iYUH8+WVzB/LWVVgdNeIczfdNVlV9ITKqZeBT2WfiFi4nOdT2NgdE9
	 v0vzQiVIc7wo3ijW7Jx2qJtR5tZNZfD91w6WPlvqH0I2KT3JlJMTIzYcRvA7P4ZBFRE85
	 KINHI/yWO61tq5l2MAuZksUMVogMzfakIu+lPAKeMwnc1DE7Tg9ZTlHhxpEubGAmHWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TvIofdWBWcCAMCrWCUCYHNsS5sOmCGSjYcaPYT0kSFw=;
	b=Pf/XYqjeASB2ZdiIc5aQ4Mx7rb9vTpO5ap4sxWEBg7iW/LpiFto92mxw6tAV3qFvnzrt
	 ZwfS+YxvVs6OiJkbvtuBt33g28cZ6h/uHya88HLAWTsPZnUqez1tByg/vxXfvSDpGek+w
	 1ujJ3ujcQg1EZvJ5d5DhoRiFUS7FzohQav32XHEp3QUAQ9cavn9HbVoh4IBtMhWVwtElb
	 yuTzy7+hYYnNyOTfhmxw/HZuo/PZbqUTe1aGJxCLjdBIv5lnLMR2f+wKaq4kX7zPQR4lB
	 15+On/I7os2iYI6Tr0PB+juyuuG0zLDhwJ5ceFTr0FbtRpX1L6+d12JGJUR5RDSnywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="TV/uhLkO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30443606A322;
	Wed, 16 Dec 2026 17:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TV/uhLkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82CBD1F01567;
	Wed, 16 Dec 2026 17:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440485;
	bh=TvIofdWBWcCAMCrWCUCYHNsS5sOmCGSjYcaPYT0kSFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TV/uhLkOwZZWuly+qtfW3pfMjA9SubFbQwI7zEwvBBN8fYruqaxMy0TXoBU2DVesV
	 a8RFtOxOc0lALSZG34Mq3DpZRbfLOzxfYZ/bj/r7Kxjm7ywKryMMYI+fNmOS4IXjwq
	 vVJDWsxgzw62dpHjOpyN8GBnMlP2xBsb7ozJBVpw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <stfrench@microsoft.com>,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.12 084/747] ksmbd: fix durable reconnect context parsing
Date: Wed, 16 Dec 2026 15:42:34 +0100
Message-ID: <20261216145307.935393533@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Namjae Jeon <linkinjeon@kernel.org>

commit 73cd6295d01d8d49abaa03472878ef133e43d26a upstream.

SMB2 create context DataLength describes only the create context data
payload. It does not include the create context header, name field, or
any local padding that exists in ksmbd's helper structures.

ksmbd validated durable reconnect contexts by comparing
DataOffset + DataLength against sizeof the whole helper structure. This
rejects a valid durable v2 reconnect context because the wire DH2C data
is 36 bytes while struct create_durable_handle_reconnect_v2 contains an
extra four byte pad.

Validate the durable context payload length against the corresponding
payload member instead. Also keep the reconnect context authoritative
when a later durable request context is present, matching the existing
durable v1 reconnect behavior.

This fixes smbtorture smb2.durable-v2-open.durable-v2-setinfo, where
the durable v2 reconnect after SET_INFO was rejected with
STATUS_INVALID_PARAMETER.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Steve French <stfrench@microsoft.com>
Fixes: 542027e123fc ("ksmbd: add bounds check for durable handle context")
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/server/smb2pdu.c |   15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2848,9 +2848,8 @@ static int parse_durable_handle_context(
 				goto out;
 			}
 
-			if (le16_to_cpu(context->DataOffset) +
-				le32_to_cpu(context->DataLength) <
-			    sizeof(struct create_durable_handle_reconnect_v2)) {
+			if (le32_to_cpu(context->DataLength) <
+			    sizeof(recon_v2->dcontext)) {
 				err = -EINVAL;
 				goto out;
 			}
@@ -2888,9 +2887,8 @@ static int parse_durable_handle_context(
 				goto out;
 			}
 
-			if (le16_to_cpu(context->DataOffset) +
-				le32_to_cpu(context->DataLength) <
-			    sizeof(create_durable_reconn_t)) {
+			if (le32_to_cpu(context->DataLength) <
+			    sizeof(recon->Data)) {
 				err = -EINVAL;
 				goto out;
 			}
@@ -2920,9 +2918,8 @@ static int parse_durable_handle_context(
 				goto out;
 			}
 
-			if (le16_to_cpu(context->DataOffset) +
-				le32_to_cpu(context->DataLength) <
-			    sizeof(struct create_durable_req_v2)) {
+			if (le32_to_cpu(context->DataLength) <
+			    sizeof(durable_v2_blob->dcontext)) {
 				err = -EINVAL;
 				goto out;
 			}


