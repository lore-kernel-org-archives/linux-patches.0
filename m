Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443915;
	b=dSDq2LOg/C8fF3trsva0EGABp4d8PU52KzblWabrxfokVSHh1wlLoRTfTK2R0hDqTTRz
	 6kh+SimiKAkGMxwLhXB82UxM2OffCTdEhJmMuVfOnpVwo2r3+GWZyBd2qmWMTGLALhhdK
	 8O3XBYlKLWozd6biW4g5vsS6IgSZepJSluyHJz/qbVWKLS/QmJ02TBBmbjayJWIlT6JYB
	 4SIv5M6Z7lTgU9tdz1c9bNCQBd5GBAYgrkO3dRCxw10Cg1esRygITe6f5AkgUkdAoupYT
	 vpOpesFQfrl9H2BOv6bo9TitAX7vw10LK4HAjg7mewRCRKmVdIfKlhUn1Gq2KcMFbtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5vk3PiuscDU4iuSszeD+wE+wDkjBY3iQTG1DcJP+5zw=;
	b=VZlcOnZy4FcZTJdrbbtARHoY1Y3Qh3BS7h+6Xel14eSNeKnQZ1gRC0CtJcINLz3O3ZBp
	 SMFW15dH/uuYfMuPGIvYEGrK+U0Pu0nIlYBcSCWVngQZ8iRUNPIODbIhat2AOGTZ/TmsQ
	 o/eUV7Z/sQsHsWtMLRmur442ga5n+Q7SX35Zsd7W+TFFfBsI5NG1WYsjTtE50rMwwDpv+
	 2O5puIbTjLjHLGVn4JM1W6bd9YfOTyUND/RAWu9efoPTjiyCYLR2l4YIHrzmdNQmIwfJd
	 xg+htyj7C7dEFQ/L1eRmMlOt6tTvfwrgo5D2RfGrHTmAJUPfZVyr00GX4SrUS/EP6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oENMpKdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF48E606A332;
	Wed, 16 Dec 2026 17:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oENMpKdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C7D1F01565;
	Wed, 16 Dec 2026 17:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443915;
	bh=5vk3PiuscDU4iuSszeD+wE+wDkjBY3iQTG1DcJP+5zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oENMpKdgnVV2HBsD1HbGcIkpJEu25b2I/Sv2VczjZIH+03PwbCBVR2OkKNgvT9vE6
	 NuiTlFW92vJIfe86ctZ7gZa6Oh2DJVgUfjsBQkB3zy+dyi7J04EKtIMjc+s9BF9PgK
	 MJKordFuHD3IU7hWn6s9HyyqxaWNQ/Cl3udHdEx0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 555/631] KEYS: encrypted: Wait for RCU callbacks before module unload
Date: Wed, 16 Dec 2026 15:52:11 +0100
Message-ID: <20261216145308.950418645@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit 745776f37a149cbded01f22b0416d8e63e42302f upstream.

encrypted_update() frees the old payload with call_rcu(), and the
callback, encrypted_rcu_free(), is part of encrypted-keys.ko.
cleanup_encrypted() only calls unregister_key_type(), which does not
wait for callbacks that are already queued. If the module is removed
shortly after a KEYCTL_UPDATE, the RCU core later calls
encrypted_rcu_free() in freed module memory.

No new callback can be queued once unregister_key_type() has returned:
key_create_or_update() holds key_types_sem across __key_update(),
key_update() checks key->type->update with key->sem held, and the
garbage collector switches every remaining key of the type to
key_type_dead under key->sem before unregister_key_type() returns. An
rcu_barrier() at that point therefore waits for all pending
encrypted_rcu_free() callbacks, as Documentation/RCU/rcubarrier.rst
describes for modules that use call_rcu().

Tested in QEMU (x86_64, TCG) on mainline (7.4-rc4+) with KASAN,
ENCRYPTED_KEYS=m and CONFIG_RCU_LAZY=y, so that callbacks are deferred:
add an encrypted key, update it 20 times, then call delete_module()
right away. Without this patch, the rcuop kthread hit int3 at
encrypted_rcu_free+0x1 in the freed module text in 5 of 5 runs. With
it, 5 of 5 runs were clean, and the unload took about 30 ms longer.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
Link: https://lore.kernel.org/all/20261126023538.4160950-1-zhenwenliang@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261126200103.2806716-1-zhenwenliang@google.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/encrypted-keys/encrypted.c |    1 +
 1 file changed, 1 insertion(+)

--- a/security/keys/encrypted-keys/encrypted.c
+++ b/security/keys/encrypted-keys/encrypted.c
@@ -1043,6 +1043,7 @@ static void __exit cleanup_encrypted(voi
 {
 	crypto_free_shash(hash_tfm);
 	unregister_key_type(&key_type_encrypted);
+	rcu_barrier();
 }
 
 late_initcall(init_encrypted);


