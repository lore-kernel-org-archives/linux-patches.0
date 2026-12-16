Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436229;
	b=PCHOMuLOlfK/kc6ww6YOnzZUNReb4vUxp7bgCIHhAtqs1YaturBT72Y5Omr67xcQGlIx
	 aNaHAHAQ+K5e66xfOiZFXctfyO8d+NaeW14vyL7vOc40H2iVJouIrsG5iXJWNhvlJ61/S
	 e9W8hx3DF4OBVHMJYWNO3Hpu5SoJMOQdUXrtRFFNzZma9ftvRWFkdUUR/sbpp/5ZtZfoL
	 5W9Dm2vYfKfMx6pLgQYewo/RPTCDKUV7uZsV8qKSZDcOS8XURkNbVK9duFSJsLVnWkj2z
	 LoCh2RWAsWkOhCUei3OFZrqZgSwER7fvyMkukPu7Z3bz6d7eGBEZl5hjcHQeJOq+xQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PfQ1gMFedG035BbPBCcOeS08HgGg6KGFnuouh5Vnps=;
	b=g7+8rHLAgPXknD7b3gj1GkkUGWTn7whm2SKHyiGo0P05N3F1ztcgAx9lUT4G7vbFowUe
	 9L9neiq7IsqbShCTWQFfv2t1LCcCiTtxDzY575HUiukN+Pv0BqTVj5GgCUoYCwXr8/Lib
	 N2QswAjUbqY2509TrHXyVfsY9nxrAUvWgi4efO3uD3xwnlxKX+ICVnl1KtEcRSISAUuOb
	 GYqCd11Qkmi67m3lfp8ORYbHUZrgC2RPPCHZpCkPrWTzpo/iBC47TkLcYu+X3L8Sh+QdJ
	 ROUUMyIqY4ERz6bVZBSyQxwrUFXlD5ZdVBpP1LX1FYNqVc+hAD1jD1ZX0BUm7XJtGCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fneDyzzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8AB606A6A7;
	Wed, 16 Dec 2026 15:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fneDyzzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22251F00936;
	Wed, 16 Dec 2026 15:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436229;
	bh=2PfQ1gMFedG035BbPBCcOeS08HgGg6KGFnuouh5Vnps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fneDyzzx+tTrf/86KfXyc9sOiht8mAuI1tEOqJdfA/OQezF+WjBi38PZn5uLP/87C
	 Ee9Os4hsai7vlmHJYG/4tGrWA8zPet7SSXL0maoKQnHCoqeLmZbsyaVLsG3i38MLNY
	 00vstRk+PlsHb1MKAhZGFZhiFgF9T2KiBpWf4iOU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0944/1124] nvmem: layouts: onie-tlv: check both field header and value bounds
Date: Wed, 16 Dec 2026 15:51:25 +0100
Message-ID: <20261216145406.457274927@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

commit 9ebb9064ed8d9532e0f47d2799e6b89c7f2874d7 upstream.

The table CRC does not validate individual field lengths. The field
iterator can read a two-byte header when only one byte remains. Its
value length check also counts the header as available space and can
publish a cell extending beyond the table.

Check the remaining space before reading the header and exclude the
header from the space available for the value. Stop at the first
truncated field, keeping any complete cells already registered.

Fixes: d3c0d12f6474 ("nvmem: layouts: onie-tlv: Add new layout driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-219531@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvmem/layouts/onie-tlv.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/nvmem/layouts/onie-tlv.c
+++ b/drivers/nvmem/layouts/onie-tlv.c
@@ -110,8 +110,15 @@ static int onie_tlv_add_cells(struct dev
 		return -ENOENT;
 
 	while (offset < data_len) {
+		size_t remaining = data_len - offset;
+
+		if (remaining < sizeof(tlv)) {
+			dev_err(dev, "Truncated field header at 0x%x\n", hdr_len + offset);
+			break;
+		}
+
 		memcpy(&tlv, data + offset, sizeof(tlv));
-		if (offset + tlv.len >= data_len) {
+		if (tlv.len > remaining - sizeof(tlv)) {
 			dev_err(dev, "Out of bounds field (0x%x bytes at 0x%x)\n",
 				tlv.len, hdr_len + offset);
 			break;


