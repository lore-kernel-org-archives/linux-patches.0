Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386597;
	b=0PGsxYVe8XlliKlIdy9yBatWU/52VvlKBedh2jfO1OzqYihbWRo5QwCvPAcS5gpC+BUd
	 DMTKVIqMvrUcSDwFrRs9BfQ9jKrPGE1CfUD5OlppbpVDsqrgOgyW6Fs6aleP79rvy51Dr
	 wtVe7OOE4q6r61OLfntozOVXii6lnrTEDQFySFxkDIpBCWAX+MpKB8cyu3fEKMmPiTTYE
	 lhOaSaPUjI5l5Ieke+zQj73mS2XImKvOf7ydujpwSsRVWjxuvkmti6/D/AGNBUCv3auHh
	 bOvo9D6CZRjzzJqSWU0xhaS7BVAlGgmDsBYbHGf3Bc18bWg/iytaSB6ddj3BeTxNDKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWtDag5fwzDjXHMx6/HOYHdYdD2Td0ygQWCipb/gPJs=;
	b=LY4YsY40FwJP2XZFFlJ7uojQiSx87fWEgs3LwVPr2ctCIPcJdwPhZuUKOWAFIcsNH4mU
	 xyaReuJ/t+0++3iZC1dbUk31PXXRKvuSezY1cNHNCMfiLDaORbF+Axk1PwSyANXx5XxSF
	 GWbs5wCEHZET2kKRPN5KphI+SnH1x0QbWRRSp/cUqQ1TxoiPiVTpQaSy0KinjHHK8XQ10
	 VxNx+tkuo0zPwEEprw7UDRJYZnhLpx84J4x9Okri5qgWa+zXNvp4ekYUbBt5vTAwsfutQ
	 6Z7hKWfzu8UHSmSF8R+nFTEYzTxytcTAR1Twx1bgW49VCsNpgoaWtHHCHo0wGWDjYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mWw8XSCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E98606A32C;
	Fri,  4 Dec 2026 12:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mWw8XSCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284231F000C2;
	Fri,  4 Dec 2026 12:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386597;
	bh=dWtDag5fwzDjXHMx6/HOYHdYdD2Td0ygQWCipb/gPJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mWw8XSCvfsyOzZ29lcA6SMmEkKUoMzHygwuNqJcbbN0phndhBehwLmNaaEdHv+AAW
	 9vCQxi8Xt/Wsfd5mNCHg3dyIw1Ym/tA6Q1KYPqwNbJz+AFP0dTGXN7OO+PynJlrN6V
	 z6DVG7w6vgwzpJxKtoZlf92was1BIcvgbWKVimAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ada Smith <adasmithgt@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 6.6 1024/1167] fscrypt: Initialize ->ci_master_key before publication
Date: Fri,  4 Dec 2026 19:07:31 +0900
Message-ID: <20261204100728.876137216@linuxfoundation.org>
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
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/crypto/keysetup.c |   14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

--- a/fs/crypto/keysetup.c
+++ b/fs/crypto/keysetup.c
@@ -586,6 +586,13 @@ fscrypt_setup_encryption_info(struct ino
 		goto out;
 
 	/*
+	 * Preemptively initialize ->ci_master_key, even though we don't know
+	 * whether we'll win the race below yet, because if we do win the race
+	 * then other tasks can see it right away and need ->ci_master_key.
+	 */
+	crypt_info->ci_master_key = mk;
+
+	/*
 	 * For existing inodes, multiple tasks may race to set ->i_crypt_info.
 	 * So use cmpxchg_release().  This pairs with the smp_load_acquire() in
 	 * fscrypt_get_info().  I.e., here we publish ->i_crypt_info with a
@@ -597,7 +604,6 @@ fscrypt_setup_encryption_info(struct ino
 		 * Now link it into the master key's inode list.
 		 */
 		if (mk) {
-			crypt_info->ci_master_key = mk;
 			refcount_inc(&mk->mk_active_refs);
 			spin_lock(&mk->mk_decrypted_inodes_lock);
 			list_add(&crypt_info->ci_master_key_link,
@@ -605,6 +611,12 @@ fscrypt_setup_encryption_info(struct ino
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


