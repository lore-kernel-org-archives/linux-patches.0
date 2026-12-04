Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389581;
	b=4yBGH8UCj7WlrYII6izIc3ZEo/8VXgpInG4vaIBf1CG0FUC/PG/NcQohV/vyoIe40kPq
	 Vv1bsl1r+sEpi11/FRB2BHuQTuWQGab6LPDgkNcbbzBoovvtOX0zBPY7p+KQLdH1r6vWY
	 6KXEd2cTyj5HpVQnlswiomz5djagK14qf1HgHic1RXmVfnFs+L2kIOsQsFLAEYTeuLroe
	 T5HiVw4jcC2ZIEu/7dES8XVd9E7VTZhM8QugdumVYIY2HY+1JpNruvf/95txfOfoToudV
	 kNN01h6veR1SwXqAxccNCtv+Lb7vZv4mgI0kQXOVHBI9+Kwkw3LTXOxiwsbzfNsbkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58/d6bI7TQLGd3BDvbvNbPxvLrQxp8184LfVEALc97c=;
	b=x4vjpp8Ay9dTOtrq1jOWIfMEjDp3QLfDX7taozRbONqh3ya8fKEIHh7bfcknfxZmVofr
	 e9lMqFhfwtGBOLlwGYFnfzFzg63kOIUoZN93byjPLEhfJURV/Yy0dLz7rm7TJ1BROUMsZ
	 jWHHfgxhCE4F0A7u5MD51rCDhpixNCl2GrBg3927mV5cQQLeU6l9BctYBIyzIzttEh3NM
	 FI1HSHZz1as2rUX3zay2JxpC1V81CIVhOJpj/GRBOqrw4L9G/UQULaZzKL3iq+DCXrt1g
	 Zr7CIfPpXuwDGGDjTEKRA0JdweiQBT1oxQ3Jyk0YaMpRZZtpq4Rl2196/WHlcUJjAjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D65rEGb9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A382B606A32F;
	Fri,  4 Dec 2026 13:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D65rEGb9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB341F000CE;
	Fri,  4 Dec 2026 13:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389581;
	bh=58/d6bI7TQLGd3BDvbvNbPxvLrQxp8184LfVEALc97c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D65rEGb9IDuurnzj6BJfe6ffRe4s2WepKgmG6ewEVzW7Fxw90rVtyqWxm3f5njDx4
	 lxZNjoPRbexF4AgEjuveH95byrBEP8HV0FRA2UFmGqLokCfkLz5AQJcRB8+KQvWD3K
	 T3FPWbb/QLM0IOwsZWjQwVw+TbaNoN+f9LhQRb1Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ada Smith <adasmithgt@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1047/1059] fscrypt: Initialize ->ci_master_key before publication
Date: Fri,  4 Dec 2026 19:09:38 +0900
Message-ID: <20261204100711.080771860@linuxfoundation.org>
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

From: Eric Biggers <ebiggers@kernel.org>

commit 2de253924266eeedb798fb662173726c90b0cf04 upstream.

fscrypt_prepare_setflags() assumes that if the key for an inode with a
v2 encryption policy has been set up, then ->ci_master_key is non-NULL.
This is a reasonable assumption, but it does not take into account the
very short gap in fscrypt_setup_encryption_info() between the inode's
fscrypt_inode_info being set and ->ci_master_key being initialized.
Thus, a NULL pointer dereference was possible.

Fix this by closing the gap: make fscrypt_setup_encryption_info()
initialize ->ci_master_key before publication.  If it loses the cmpxchg
race afterwards, set it back to NULL so that put_crypt_info() continues
to have the same behavior.

Fixes: b1c0ec3599f4 ("fscrypt: add FS_IOC_REMOVE_ENCRYPTION_KEY ioctl")
Cc: stable@vger.kernel.org
Reported-by: Ada Smith <adasmithgt@gmail.com>
Link: https://patch.msgid.link/20261110212011.35487-1-ebiggers@kernel.org
[ Backport-note: resolved trivial conflict due to a comment change. ]
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/crypto/keysetup.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/crypto/keysetup.c b/fs/crypto/keysetup.c
index 94ad0024c5298..183d913e57f22 100644
--- a/fs/crypto/keysetup.c
+++ b/fs/crypto/keysetup.c
@@ -551,6 +551,13 @@ fscrypt_setup_encryption_info(struct inode *inode,
 	if (res)
 		goto out;
 
+	/*
+	 * Preemptively initialize ->ci_master_key, even though we don't know
+	 * whether we'll win the race below yet, because if we do win the race
+	 * then other tasks can see it right away and need ->ci_master_key.
+	 */
+	crypt_info->ci_master_key = mk;
+
 	/*
 	 * For existing inodes, multiple tasks may race to set ->i_crypt_info.
 	 * So use cmpxchg_release().  This pairs with the smp_load_acquire() in
@@ -563,7 +570,6 @@ fscrypt_setup_encryption_info(struct inode *inode,
 		 * Now link it into the master key's inode list.
 		 */
 		if (mk) {
-			crypt_info->ci_master_key = mk;
 			refcount_inc(&mk->mk_active_refs);
 			spin_lock(&mk->mk_decrypted_inodes_lock);
 			list_add(&crypt_info->ci_master_key_link,
@@ -571,6 +577,12 @@ fscrypt_setup_encryption_info(struct inode *inode,
 			spin_unlock(&mk->mk_decrypted_inodes_lock);
 		}
 		crypt_info = NULL;
+	} else {
+		/*
+		 * Lost the race, so we won't be taking an active reference to
+		 * the master key.  Clear ->ci_master_key accordingly.
+		 */
+		crypt_info->ci_master_key = NULL;
 	}
 	res = 0;
 out:
-- 
2.53.0



