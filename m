Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436759;
	b=4EI/drN9jsfMWqsgwTiw2V04ZYKZtFKjvxxCZq+KQ6v895HHdfkbSIIbKofXEx8DOtoS
	 NiwvSyYdMoJonw/VIVZNpYUF0MwduPGIuCte1hOClhGh+kgLXTPPbnoVvs4QGWhU4mTy5
	 pdJs44RriM0mEjWTlZFngtUHYV33rHzzfnjxCvH9aGcN6WTAiml5AOAnyaquoDcqiwzs9
	 vDcdEfpguvkC8+eNG+9YzpwzFL/zrzpmdjIuHYc5dYF0iyGLINKilE2tn+LZWBQD7pP23
	 nLxGXH/qaZbG1059btA3pWz7hk7xN1hGI2Z3C9DZ5l1BrxeBE+lM3RHujxUMe+HdESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rt2kZVn+cv4xAlPMtJh2DL+OUX96kpYYTjpWnwtqHJo=;
	b=FRkJrHcd6G9S0WjLlXK+6smimz7FKJqLeejC6QBXd+9d7UmnHEjdz8DZ0bJsDEc8MH0f
	 AfjyaxDZF1W8i0cMEhU+ytFZXvjzyHYPKL16k3WFkYLwKg6eYTG42MKREuxLrFWDtNU/J
	 jQ/6zxooxvgBJ9giURtM/2WnTr1XnwLuuo+cz8PeNfz2QnLU2uV0IfMUFwa/tQbByfCI2
	 PzgGwUJ0pRdbsK0VW2IBnlxrmO4R2qgmE8Twi9J7FTNgXHqYduxdBtAlLTLCEPRliGL9v
	 a9avX/nhZh9JZ3U1wDCGhNGkN1tJhNsTDSKalBwHVXoz5CEZopekdKb0qX8YHKK2LMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oef3IxJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04E2606A321;
	Wed, 16 Dec 2026 15:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oef3IxJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FE401F00936;
	Wed, 16 Dec 2026 15:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436759;
	bh=rt2kZVn+cv4xAlPMtJh2DL+OUX96kpYYTjpWnwtqHJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oef3IxJzCUHayaVOoZN9WLLt0b/UNJ1V0GHSyNFM7iAVlKtJV5yJSh7MesbG+HB3n
	 dl/n2mvyuLCrAN71fetHH48+VKiExDTsKowGwBsT3WDkICmwe3lOD9lM5DAH234nic
	 y9hGLUK+3DE6g6Av8gPqEAfYBdfjSwmlAuLYXVO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <stfrench@microsoft.com>,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.18 047/986] ksmbd: fix durable reconnect context parsing
Date: Wed, 16 Dec 2026 15:38:26 +0100
Message-ID: <20261216145330.691701917@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2841,9 +2841,8 @@ static int parse_durable_handle_context(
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
@@ -2881,9 +2880,8 @@ static int parse_durable_handle_context(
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
@@ -2913,9 +2911,8 @@ static int parse_durable_handle_context(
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


