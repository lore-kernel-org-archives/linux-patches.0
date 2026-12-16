Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442599;
	b=f1hxAotHXlb3zVchUpRUep3o0SNRzG7PmrJ2xpeD5Un6/AWgHL+03Y0rRj0BYbFMWVK0
	 k8vd+VD1zWT8CLs2QBg3cWM1YtV5FcI+Mp7/2N8d1Z7nZtncCL4KXpsCYb/c5Oi0ADNUA
	 FRShtAiSf960Xf9v0SHQubTGU/T6LtfRBbqM/KGyEUQvbvCUewn55OqbXfVquSqs9fJ5C
	 NvMfgB5Pv1eP/e83KLo5qJRxmSLDzCB7u1fWPr+35gm1kdYHoJ0SAGyQx4PEhkxBWoN/W
	 nQS7gJ9tuuVsxskpd+WRkmb5xNy/UPAOwnyIpTj9YO5R8xR4D/WeHPEg62pbO0oKw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9MvJbDwkC6YcEMOJ/AEISLF8ekQszLYiABBcB2wHElU=;
	b=1+Pys86Pz6aMn/8VFHxvdZgs1EBBtypDUPGvF5uaFqslKG8Xz2Qxp5r3HVv4jVArUT3f
	 OzY49vLkq0znZm5JBAXr1PEeYWoAZtt3U5nBdGuSWU7uwTmCRlQcwGWRSzfyUpOWheEx6
	 FRUtt3kjbSFuzKZq/mM78S/gnKYv4zIAaaT584rOsP2Ql6kG3dRNZpOo28OvAKoXc1cHt
	 Q1RryguYdooIsDoO1fqp0rtYHNvdkILT7EaElNStr3XZ5jyy8HzJzZUEBW69Eth2DmNoL
	 vzrfaLZIYDtgmCMaE+ESmI4HDaWXJ4+cy0uEIu4uedRmE8JOCWjALDKpQEiAFQZQEOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QOsZvjgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDE3606A32D;
	Wed, 16 Dec 2026 17:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QOsZvjgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2F01F01567;
	Wed, 16 Dec 2026 17:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442598;
	bh=9MvJbDwkC6YcEMOJ/AEISLF8ekQszLYiABBcB2wHElU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QOsZvjgSIgIUMsFrzcOqPoTuWJGKt+A69OmUsGVBd2EyknNe4Ahy4GCzanb8FzoZ3
	 aDTUY7Qs0IqYCLi8zFD5eECWBUya+8tg9vjKD9VCQSw1ERLGpcm3B0rsBo6bqyS4CF
	 muQ9EXSKFqBJsYjtitZZGK7o2CcreaHhm7Q8YpX0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <stfrench@microsoft.com>,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.6 076/631] ksmbd: fix durable reconnect context parsing
Date: Wed, 16 Dec 2026 15:44:12 +0100
Message-ID: <20261216145256.073965007@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -2820,9 +2820,8 @@ static int parse_durable_handle_context(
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
@@ -2860,9 +2859,8 @@ static int parse_durable_handle_context(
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
@@ -2892,9 +2890,8 @@ static int parse_durable_handle_context(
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


