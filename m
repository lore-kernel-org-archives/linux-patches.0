Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442177;
	b=uL4ck9QuVVWaJXldn9sYp/ibBIjoyZs7iS9TLl3P5kkaEgUZwQchNn08Bi/mLkrRppQ5
	 4u4z4KeT2wUz7NsRu+oasZa4HQ4GfTxKNn/EtBVzsFf1mN4IMJrtPfABuAXgylA+2pPkD
	 GmsX78Dmwq/v8ywhmF6/Bqfxn/7gRND1jB01Uq9Fo5Vip/oxWCX4ikbVevSQ83dJf+UFS
	 Uy8bcBBCiLfr8AcEkAi3yh0XCnyR8T3gfpG26Cx+Ct0dsdgxYxo53ifMpLa7v2EF3uqP3
	 hfC5aujGwuzzfb9xaSH4cY1YQRP8SuV1QZvrGfLyr8kXG4fSwLsloBjADIp3dGvtY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mOgBy0YZbkgWOXLSb5w0H2KHa1PG2reMHkqDrrhK6Eo=;
	b=yzoCe0tX0T6848SbcL4QDQ3/asjx1eRqvo9P4aU1WqPY5FqM/9u1qwTo8MRiE5oFtjsW
	 7rlhY2owv6AUvLgG69Re1JvQVtEB+hipVBRSUAu7EYFPddhLlVzBxUUjpXO9qpeST/1Im
	 rtSvYQtGFag/M1jTztLgBHrGn8Non9ZjSiw9lqebAQWA2FjnWhGxENEv27yEJ/HY7bBZc
	 oku3sb15a6aw5dxQTqKIaB3Yc9LtNL9fX3sLib/VSWgz5a1h9ivghVXT4bY1/dbh/Wqz1
	 dYpuBXNq/MATEk+mcULeFGNmB+N7ahPHuOKlH1AlF3JicuaORHTUpLDGVbIU4Q+EJdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0Nb3ntW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64829606A320;
	Wed, 16 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0Nb3ntW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8A781F01562;
	Wed, 16 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442177;
	bh=mOgBy0YZbkgWOXLSb5w0H2KHa1PG2reMHkqDrrhK6Eo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A0Nb3ntWuuw/pPRz7Qex8v8d7O+Ig9t/2Eq9W4zqBmfsdvBycVuVdK/CJzRrs8ixz
	 Ldcg3X/X7xP9cYOOQFSWySuVkyKHek8DgxTxIJ9Lv3C8Q7SrT0HR4hfM+puZcy2S0b
	 m2VqcQiUfAa6FSC9a9GkkUvHBmaA/ZvED6rzGAkw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.12 689/747] nvmem: layouts: onie-tlv: check both field header and value bounds
Date: Wed, 16 Dec 2026 15:52:39 +0100
Message-ID: <20261216145323.892670941@linuxfoundation.org>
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


