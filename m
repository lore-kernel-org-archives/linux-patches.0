Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385271;
	b=lxSOUboLKyx0kQHp2SkKPHix+jNabg6lzevXslHnW7uUsoww/7WXEd+WIUAX2MKNEeMe
	 yB6ph6r3F4R9eaGRBKo9+sMgS+r8IAkbGcO8aoFiOwihl4qzApmaB10m+DS/UaXSje/Zk
	 +kbCgmtZwo3Sy/NJsuGeGHd9njJ8+6lRAcK+nk12QbhmmWEHASwDjc0nc61tmg/sK9h/x
	 u3yUbn3Wl/OrpLCroYbrR0lQ8j2jsiy88rDBIVnXG6GfbkBgzsyLEPdz7a4+ZoqmsmWzu
	 ckU5nr4txXNKF13VAlGp1LBVyFZllJoUZpc0wHId7ohZrIralwLB8ZtjtqXAqL25rMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JJp4PxhGBJCESyQlfirS/OYrOyl4010DAYOd+G2t1Fg=;
	b=OLHnR9EzVKdF8OHcZ8kMJAvGGSZehVLm1xWvz8iauvRG4N0Vvnx6uoEhmKFqClmaD0a+
	 9tt/TOKUDp4slVHv2SIJSDfoBwEaH0EtWLMZMdQbVNPUaHG5Hk2j/vut51zStqHRlWoHf
	 R9yivany+9bICkdWQ2RlAheT+FGRaeTNeArtEmOF/zNOqYsrxcVmHUvC+cegTzfVhSnBY
	 r5QNGE3+pkRDS6on8InG052Bf4xM+ilpPXHjYgSA/yMx0G4iDcTpvlqyFhscSYRW9LQkq
	 xWTSuX//4dmvrnqEwDTQ0iy2390wq61HFbyuHPrCAF2E8FLmt144BeQNFfX6arZFGKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MQ6wuFyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065ED606A322;
	Fri,  4 Dec 2026 11:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MQ6wuFyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532CF1F00897;
	Fri,  4 Dec 2026 11:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385270;
	bh=JJp4PxhGBJCESyQlfirS/OYrOyl4010DAYOd+G2t1Fg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MQ6wuFywZt7Cp6UOxHqoL6bullvc6osymkRPPiRpte2/H5pSkk5LC4rp9xf77kg1B
	 C+VzAYtzB7mql5zwp/xSUnrwG48UQlBbks6FnQ4W+5EH90JRIVAy8SyLrx4/ymM1BA
	 c0ZpGoPZ7tMY2IkDu4Bnl/FO6IgVvi7sbO8vBpp8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 0486/1167] KEYS: Verify the key identity in __key_unlink_begin
Date: Fri,  4 Dec 2026 18:58:33 +0900
Message-ID: <20261204100714.719128771@linuxfoundation.org>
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


