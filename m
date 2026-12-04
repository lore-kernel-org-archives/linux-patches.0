Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388059;
	b=nxMiw3ZcWVHepQP4p+1YMVjpVGOXDksv6335HZT1YUXxhfCapCccSTecRI0lKAf4hvbV
	 Aaz72viVTj3lE5DDF7Ly0USF/IFSTqM9298zumxS1AQ01vjRAJS6rEcHrhIIyX0TFYGGw
	 8tHckt18y+uZYhljd2beX+rcf36SUiA9r+hJWbguOib5eRUeCDFJpYGpRruIDx0KZMe7E
	 Xjcr1SX2bybtdA4gi8UvYPJ4CgLWYevgh4HOj1XeH4anpRSj4GQPX2wej6D6eoOVQKhIW
	 T6hSGP50VHDLGiztBQmr9mwJyiH6FUW4EEOCbpJByKHIrU0CHCAl6GnXktXOhPKNEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/7k2CuJKPgZV7lXhudVywYwULJvCL9V/lW3f/7sysY=;
	b=nZWgLleUEXg+6c1D/O3mntFjU39OQ1PqldraP9rFhKYyz33vTv4gOisiMmRw4fTh/ONL
	 OzkOsYQT4Ic/+NJ0p7MnOoZ/2PpOZfJQPjD1k7ulv8XOF4cAzCf5+/F12xSUfExSoKlHa
	 +FOSWxFun9XhKKt/QvozG+bfwKepAJGRR01XrBRB9f845oD4V0IO41pH1FnMBL4ndRr5f
	 EcyUsDlH9RjyaRtkEejqGjob9tuKwgkrpMbcDHGhJv2U6ZqlhaVFewZlDQYZ4phLDL7Cd
	 +1Km4xb7D4myWqGgllvajx9lZl4Qd/leQUOWesy2Ci7F/r35PCVj2LKOwIBp7tie4VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KcK5b1jS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD87606A322;
	Fri,  4 Dec 2026 12:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KcK5b1jS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECF301F00931;
	Fri,  4 Dec 2026 12:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388058;
	bh=1/7k2CuJKPgZV7lXhudVywYwULJvCL9V/lW3f/7sysY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KcK5b1jSXHPFaZHdzn1OD+uflAU1sZ49zZo6b3ZIV4sG6rQh5I5kujtVyhwcFS8Dx
	 3c4r7/9iLOnIAgGeOPYVO9+CBf5WRaDYEnDISW8lNewLxwMj1AGGCK030BrgJy8iaO
	 BloPYGmb7TeyUzzcExotzVwnoojpQzigjR8uoCKY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.1 0468/1059] KEYS: Verify the key identity in __key_unlink_begin
Date: Fri,  4 Dec 2026 18:59:59 +0900
Message-ID: <20261204100656.382891666@linuxfoundation.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

commit 7a7f70ff7b26519c98b339a3e0cd9ee3c8d17f77 upstream.

When two keys have identical type and description, linking the second key
replaces the first in a keyring. However, attempting to unlink the first
key (no longer in the keyring) unlinks the second key.

This happens because __key_unlink_begin() calls assoc_array_delete() with
&key->index_key, matching only on type and description rather than the
key's identity.

Example:

  keyctl new_session >/dev/null
  keyctl newring ring_a @s
  keyctl newring ring_b @s
  A=$(keyctl add user A ss %:ring_a)
  B=$(keyctl add user A qq %:ring_b)
  keyctl newring R @s
  keyctl link $A %:R
  keyctl link $B %:R
  keyctl unlink $A %:R
  keyctl show

Verify the key identity before unlinking, and return -ENOENT on mismatch,
instead of unlinking the key with the wrong identity.

Cc: stable@vger.kernel.org
Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
Reviewed-by: David Howells <dhowells@redhat.com>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Link: https://lore.kernel.org/r/20261020174325.2229448-4-jarkko@kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/keyring.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1506,9 +1506,15 @@ static int __key_unlink_begin(struct key
 			      struct assoc_array_edit **_edit)
 {
 	struct assoc_array_edit *edit;
+	const void *object;
 
 	BUG_ON(*_edit != NULL);
 
+	object = assoc_array_find(&keyring->keys, &keyring_assoc_array_ops,
+				  &key->index_key);
+	if (!object || keyring_ptr_to_key(object) != key)
+		return -ENOENT;
+
 	edit = assoc_array_delete(&keyring->keys, &keyring_assoc_array_ops,
 				  &key->index_key);
 	if (IS_ERR(edit))


