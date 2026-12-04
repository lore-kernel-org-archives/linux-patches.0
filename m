Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386887;
	b=d3FLqwuA1la33m+pEqPGBGtXDF8xHAp04puhj+GC4Mf9+GSlrYCwUZvIPG7s61c40JH/
	 fJ3h1x2D/08aRBOIL0hbFGTMnHCyOBc5+BM2OmJUuO+nyToE2YurvzCj2r7FUgcggEDqM
	 r89+tcnUOdgJpTJLaL4M1YOS8dQMzhp5xjV0QEmD5wrr7rz7+gkjV1cgsJPnKgygLD05L
	 jmd7AWDgLPB8/yik/307MFHQJGrH0befhcE9vtq/3xzebNKNBF8WnfS4LR9301/L7yxyH
	 61eZiuNr439tn3EdCPFakToEQGaM3We/yd7sFMmRw7207YfS+81F2FBKQJr4GjiRZQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LaKwVmtVKY55kp3sT7in8oPDg7UOymZtLwhEyGtHKhg=;
	b=hBW8LUMsLo19gH5Sxy9uVPP0+NmrsvTJr4xcCAGBTmjweLrOQDwbZozAmgvx4mP7dtLz
	 E390fXwjyqxDFnYRyuKW2BHCtLrDeweIM6Zusd+vw0fYbneVUHLzePXAhBvNEm/KCqQij
	 60+TKco0mUDcKfQuL4DRiR/wDcenWhsKeAAxVLZB6WhgcVWU7IVMSs4/lCQ5+N+YQtK1C
	 gfDa+aYRrQKHgY2tRnpLWVv6BhPw9zTZTwzx0AhlGq2vAwSrvIqv2rzVdE+JZep0vuaUO
	 uqrPihimF3YX8pxtIwbki3azBaEuka5xoPUPna8La38jAsXbY9yAlOD5KzmB2rPqmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Q/6NXjxl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104E4606A33D;
	Fri,  4 Dec 2026 12:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q/6NXjxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1F11F00A08;
	Fri,  4 Dec 2026 12:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386886;
	bh=LaKwVmtVKY55kp3sT7in8oPDg7UOymZtLwhEyGtHKhg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q/6NXjxlJf+Qn3Dtu7TZIlFK8UuIWmyrdcFY6YPBLi0S4eOFZR67fJD60xXqwD0X/
	 bMoalhjRgpuhAhkbDFHSZUkivare5CUMYgk342A+hfEp4plznyFJDVBgSuPxGZBNh/
	 6dxgT1QIUwZ5n705nz+BHBr5T+fgL13bzSHgd2N8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sinan Turunc <enscrpt@pm.me>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 1153/1167] KEYS: serialise key instantiation against keyctl_chown_key()
Date: Fri,  4 Dec 2026 19:09:40 +0900
Message-ID: <20261204100732.220312243@linuxfoundation.org>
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


