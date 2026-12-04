Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386881;
	b=kJ21OgbP8b+ivpsWLp7Vzm0x2atqtU7g+X0lJTx9J5xH0UEQ9EbPHKpjau18kB0/tPeV
	 k9R/OWFKiCoE6oiYELxlZ1qFZYp2wdD8a3LklSqsmR21UpckkLcuaqJhUNUrrOT7tGHN9
	 QxeSXn5Qg2sof1N3a774FCH5kEgsz8mBIzBPABM54m4PAf5cfOyyniP9XiiAIZC0OvaMe
	 lNWjInb/sDo1UkQ14reZalwmeIe1UQuEM+esVFFhQyaMogx1ij/vaSu5TAeCNAZHAjl9j
	 1hGtHUgKEDaE4/JLCpsSd6DrOlBihS40iGAACaiwjXvBMZMXTP52PXFutcjEcIc5xmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c5uxIRZ8mZCH1sCFvAW/FinnydLWir3IJ43LNvhmunQ=;
	b=nIm6wICwXvvpHhLG9+bTQrFvEw5N7otF96Zyxohingv1yp6OCPLzx4aZQC3aI/FkYxf7
	 TVCzQp0V62xczYw2nDB1Yn/wDN5tFjNh6xlO04ge9SrtHboe5FtBl5OspCnUag1TZuEE6
	 R/+kpcBNXx3IAlZMzfQJqvwl3YzBETqAmxDd7WEJLDII4qoJjy4JEs0OzVz0JI5iAsQad
	 0u51Lr+dVclqBfMnS1GxgQ6kv04ya6XGFq83rQ3a/XXdBXB4u8Eg5IZWnk0kM++wlkna2
	 Z2nU87lkBgiuTY1u+sV0OFQpS+MePUpEmU5yPZG6+ztmexuEXnrGnk4+vQFTRN+MndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=juIzUwrD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B07606A322;
	Fri,  4 Dec 2026 12:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=juIzUwrD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701281F000CE;
	Fri,  4 Dec 2026 12:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386880;
	bh=c5uxIRZ8mZCH1sCFvAW/FinnydLWir3IJ43LNvhmunQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=juIzUwrD++5Ai7uCCk2ocPZmXX4grlG57+pON30leObeUc7c5bcu0IBex4E0S+9Aw
	 cBAaA5sW+gADK4T3x1LWYFUcS9JuhBF/gx0NZl49141Gc1/Yw4KOSUAcyJbk7Q+9Ot
	 qaIfBa7c5vjlFUtPTAn/ocnUwOmJVHbqfQRRPVNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH 6.6 1151/1167] KEYS: Fix crash on big_key read
Date: Fri,  4 Dec 2026 19:09:38 +0900
Message-ID: <20261204100732.167315136@linuxfoundation.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

commit 1bcff832c48d83c5132662bec83bda37f566d8a2 upstream.

big_key_update() reserves quota with the raw payload length and then
destroys the old payload before instantiating the new one.  For a payload
of N < 16 bytes that reserve releases 16-N bytes, so the reserve of 16
done by generic_key_instantiate() charges them again and can fail with
-EDQUOT once the payload is already destroyed.  big_key_destroy() keeps
payload->length but clears path and data, so the key stays positive with
a stale length that KEYCTL_READ and KEYCTL_REVOKE then follow:

kernel BUG at fs/open.c:1145!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
RIP: 0010:dentry_open+0x7b/0x90
 big_key_read+0x141/0x280

Instantiate the new payload first and destroy the old one only on success;
a positive key's reservation is already 16 bytes, so it cannot fail.

This issue was discovered by Tencent CodeBuddy Security.

Cc: stable@vger.kernel.org
Fixes: b6f61c314649 ("keys: Implement update for the big_key type")
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
Link: https://lore.kernel.org/r/20261124025759.39344-1-bsdhenrymartin@gmail.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/big_key.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

--- a/security/keys/big_key.c
+++ b/security/keys/big_key.c
@@ -193,16 +193,24 @@ void big_key_destroy(struct key *key)
  */
 int big_key_update(struct key *key, struct key_preparsed_payload *prep)
 {
+	struct big_key_payload old = { };
+	bool positive = key_is_positive(key);
 	int ret;
 
-	ret = key_payload_reserve(key, prep->datalen);
+	if (positive)
+		old = *to_big_key_payload(key->payload);
+
+	ret = generic_key_instantiate(key, prep);
 	if (ret < 0)
 		return ret;
 
-	if (key_is_positive(key))
-		big_key_destroy(key);
+	if (positive) {
+		if (old.length > BIG_KEY_FILE_THRESHOLD)
+			path_put(&old.path);
+		kfree_sensitive(old.data);
+	}
 
-	return generic_key_instantiate(key, prep);
+	return 0;
 }
 
 /*


