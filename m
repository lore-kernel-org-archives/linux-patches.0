Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389565;
	b=MM1fhzDRLgZE0w7tEVKIcRLH08/bcTKejxX5eweXIiLw89qzfR9vtP2eaYQW1kLre4dj
	 DmyBtxQ47TROyx2E0LYk+1U8+DR+f+Ofb4Njim9pT0eJntTqyV9MiIG0UQ5hICqPrurpq
	 bxzTDmW6i39XAw+HWud+86BVL2akLIjRuvaDFo67br8ynoV3G1V/aPkMOaMAlndqmcfqp
	 VJ3MgF0tyWEy9wI2qijbkDmnvT8YZIDvAb9JXEiKdMn8SC9LWFpxhsgGKo65BY0JhroFl
	 3gpa2y+qtAXsteBravULXEn5WnGdo+a8u4lkX4oq1DJQq3BNcBS0AwXBIwPKHJEv2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=npmCG4ZvACp6wBCt5jjCTc2JbNhLYEdbWAzCrBgG3Zw=;
	b=V27ZgvZFZ4h8jGrJ1W3GfS73/dflku2nijB9nJAKJlc0ox6zWXBWPo1KH98rjp+3hz80
	 TZYY7huWcfq6vlvTm3+VLp6AlZSaJ/Y66cZAxv0KR7haVqhzaHdq8r8OuQt8M590wHddv
	 v7bxp5DY27ityEowo+ocY3YIRJzMDVZiVbcU9woOZCIiUJvySG/EWPeLJknclV9Y3HZQQ
	 ON7aGtUXdMsUNpCbwnU133ec8LDYhxioDw2MIRqxvO3urTVK9Q+rb6Gd9o9Y5TYR0UGd6
	 jmeZvMS189DiO5OOwswsBYRyJfr6rnnwSPcZIh2q3erK4I1bum07vdq0EUkhEDdsJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RFZA7g7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D420606A322;
	Fri,  4 Dec 2026 13:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RFZA7g7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B977D1F000C2;
	Fri,  4 Dec 2026 13:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389565;
	bh=npmCG4ZvACp6wBCt5jjCTc2JbNhLYEdbWAzCrBgG3Zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RFZA7g7qFpalr3ivnAhZn8fVTNnFR7mjMy88TFhxKcHBElFvvOTasdpEPPPeNiCIN
	 n6YkPCt9hjcS9PVIDMMlSBnt83bsiKrc+u4hzvGWBpo+Sniec/EGi3yXMfE9tr7Oyp
	 BFKpeX7QNg4HNzZKuf5+Ul7atKG1ZhN60E+bBuyc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sinan Turunc <enscrpt@pm.me>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.1 1042/1059] KEYS: serialise key instantiation against keyctl_chown_key()
Date: Fri,  4 Dec 2026 19:09:33 +0900
Message-ID: <20261204100710.951653625@linuxfoundation.org>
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

From: Sinan Turunc <enscrpt@pm.me>

commit 899af9ffd2671351e5402d572934dd59b5e91ae5 upstream.

keyctl_chown_key() looks up the target key by calling lookup_user_key()
with the KEY_LOOKUP_PARTIAL flag. That flag lets a caller with
CAP_SYS_ADMIN change the UID of an uninstantiated key during construction.
When the UID changes, keyctl_chown_key() replaces key->user under key->sem
and drops the old reference with key_user_put().

__key_instantiate_and_link() and key_reject_and_link() hold
key_construction_mutex during instantiation, but neither function takes
key->sem. Both functions increment key->user->nikeys, and
__key_instantiate_and_link() also calls key->type->instantiate() without
holding key->sem. When a key is in quota and its size changes,
key_payload_reserve() reads key->user seven times without key->sem. Those
reads include spin_lock_irqsave(&key->user->lock, flags) at the start and
spin_unlock_irqrestore(&key->user->lock, flags) at the end.

If keyctl_chown_key() swaps key->user between those two calls,
key_payload_reserve() unlocks the new owner's spinlock and leaves the old
spinlock held. By source inspection, key_user_put() can also kfree() the
old struct key_user while instantiation still dereferences it. That struct
key_user use-after-free was found by reading the code and did not trigger
during our KASAN runs.

  =====================================
  WARNING: bad unlock balance detected!
  7.4.0-rc2-g23c62304dde2 #3 Not tainted
  -------------------------------------
  request-key/163 is trying to release lock (&candidate->lock) at:
  [<ffffffff82698fff>] key_payload_reserve+0x29f/0x370
  but there are no more locks to release!

  other info that might help us debug this:
  locks held by request-key/163: 2, on CPU#3:
   #0: ffffffff871c10a0 (key_construction_mutex){+.+.}-{4:4}, at: __key_instantiate_and_link+0x38/0x370
   #1: ffff88800de4a8b8 (&candidate->lock){..-.}-{3:3}, at: key_payload_reserve+0x160/0x370

  Call Trace:
   lock_release+0x286/0x2e0
   _raw_spin_unlock_irqrestore+0x1a/0x50
   key_payload_reserve+0x29f/0x370
   generic_key_instantiate+0x42/0x230
   __key_instantiate_and_link+0xd7/0x370
   key_instantiate_and_link+0x40d/0x4b0
   keyctl_instantiate_key_common+0x2d2/0x450
   keyctl_instantiate_key+0x167/0x180
   __do_sys_keyctl+0x391/0x550

Take key->sem for write with down_write_nested(&key->sem, 2) inside
key_construction_mutex in __key_instantiate_and_link() and
key_reject_and_link().

Fixes: 5801649d8b83 ("[PATCH] keys: let keyctl_chown() change a key's owner")
Cc: stable@vger.kernel.org
Signed-off-by: Sinan Turunc <enscrpt@pm.me>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261121111246.3478-1-enscrpt@pm.me
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/key.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/security/keys/key.c
+++ b/security/keys/key.c
@@ -439,6 +439,7 @@ static int __key_instantiate_and_link(st
 	ret = -EBUSY;
 
 	mutex_lock(&key_construction_mutex);
+	down_write_nested(&key->sem, 2);
 
 	/* can't instantiate twice */
 	if (key->state == KEY_IS_UNINSTANTIATED) {
@@ -471,6 +472,7 @@ static int __key_instantiate_and_link(st
 		}
 	}
 
+	up_write(&key->sem);
 	mutex_unlock(&key_construction_mutex);
 
 	/* wake up anyone waiting for a key to be constructed */
@@ -607,6 +609,7 @@ int key_reject_and_link(struct key *key,
 	}
 
 	mutex_lock(&key_construction_mutex);
+	down_write_nested(&key->sem, 2);
 
 	/* can't instantiate twice */
 	if (key->state == KEY_IS_UNINSTANTIATED) {
@@ -630,6 +633,7 @@ int key_reject_and_link(struct key *key,
 			key_invalidate(authkey);
 	}
 
+	up_write(&key->sem);
 	mutex_unlock(&key_construction_mutex);
 
 	if (keyring && link_ret == 0)


