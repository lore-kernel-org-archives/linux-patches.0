Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389560;
	b=vSQEN/YhHnq2ANP3nzywTD/6CdY08rdASEevf58dPLBl1ZgXAkR/0m8O4ZcRRecIb2xk
	 Fin/VE7OkNZACiwkhCeiOEd1ZUuifw6ewjPVNU+WFfaFAOWqfIc8ecSC/wBtQQt+eR46M
	 a2W1Vhk8/HpvBEE+kYSfK9qkxv7vErJjynk/i4JedeRdHNoenCHwIe6pMEGk6lXoBd+nR
	 ejz3Mw5sPw1MqyBoM8Hr+mOsMvV+xCaKMgrblSgPahg5yqiWH0AdQ49ReZpJZrZdU7nHN
	 zJUBM4c4biH7NEqwRWNy9B+kyJccJ63hkL9tycTy/LAb7YHPZoVFIRQ0CnBzeIKVC7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bWT4E/4+aJrMvVkdor4YFgprs+Xe5M6PnV4Tl+kFF/k=;
	b=kpu86yU4Zpe6VreY1hrwfV4X1GuUJ8bmjm0AG8RTsQaINtq4rjRidgwLrTQ/+DF/v0Pa
	 MfIwug6EeQ5NioFcUQE+JcgMicnVuTh1M+qg8rTQRJmPvnigVKSKEZ6ntWaU5hO4vLZgq
	 7qpTEshlxYlrPbI3foi/3SD9bC5uqmdKyLURha3HYV75D7qxoMwsdYAMwOZucUa2weUdC
	 1tEIai/omIBc5Uxk1NbaOvhcU18TrNei1XlA1vaTw6mDNw3H7HftrYVKNSCSNZOq7z90U
	 2ojIvHRc6EuXMPgU2IXopDy+YIMuhaCGjiN0Wg6sxJZFhzI4xbHLymwgxOYE6eBNwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pz/Bzd3m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED58A606A322;
	Fri,  4 Dec 2026 13:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pz/Bzd3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AEE1F000CE;
	Fri,  4 Dec 2026 13:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389559;
	bh=bWT4E/4+aJrMvVkdor4YFgprs+Xe5M6PnV4Tl+kFF/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pz/Bzd3metIEbwqj34Uepv+cPNWClM1Vx6cGzaoVt1fCgclitw/rwBJ6qd/53VhpH
	 35forhu7a4MzbOx+u4OtBAPkIaCY6VJkF178iDkeVD2ADqiN7NnnVpR3A7QMfI1CF5
	 umBfAhY+tEEifKGTqfZu0gH2vMtXCMXcfBt2ocYo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH 6.1 1040/1059] KEYS: Fix crash on big_key read
Date: Fri,  4 Dec 2026 19:09:31 +0900
Message-ID: <20261204100710.902054977@linuxfoundation.org>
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


