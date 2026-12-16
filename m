Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442071;
	b=ByyYeyQbaD/1PUF3bLmR05v+rN95G8wbAeVlOceEBHjopIhtVMY1DfMCs4EuTg6asVOP
	 kICWRXj/eXStaJWgP6S6QpddegoOFoqNZs6HaeR2LPuhitSfCBDsBxjIvTklnLW6z1PRf
	 OVZ1CMHjGnDFRj++/TjJtBGmGHt9ryNu1vxfBgTXjBFM5CL7BNaQ+tu9m/gR/Br68dCaQ
	 wxDz9QX+MAmoEo2oqvXkCFmpZCuEzMYhbdzOHWy42kzQeG981S7J2+XK+lnA8DfCp7rTE
	 CgJjJAaFr2x/58NMYJQ2tmFN7HKXYMKhySq2SxFqbkV3+J1y7WrkGfiw3nYvR/Bz5og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+u+n2C8SCN/eAOQZiISmLD5vLdFqCuDby0s3a9trpuw=;
	b=S/10M+DEzlN6P25O6uhcuYrT+wD1Hmv02gCA17VlyEmR4AYOS63RPYC/Jtsp6tSlsOjQ
	 QOvg8z2kLY4VwdDPF266rZfLTUKF0BWTIcv8dNrFrXeYSCHFR1LMbje+xs/CXIl/yyJsW
	 rbNoiK6zNgILMCM0whoVgjgkwNe37RpnbgAhCFKmRYwWkdEi/mlJ+aEfRRiEm/qoCcQlW
	 nOuJ8yf1b1iWmeIHdBYKiy/fBRkJZO/2ykoCBK/rKHZgWyzNFgYY7Y+WBLVkCz+0zCK0H
	 RRotsnv/PZj3boNqzafiD+iygfGTLq90Yqi+8w1fjOsIyhI5ZUKcVr8H77eaxsbZTyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qFJR5LiX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7464D606A321;
	Wed, 16 Dec 2026 17:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qFJR5LiX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61511F00936;
	Wed, 16 Dec 2026 17:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442071;
	bh=+u+n2C8SCN/eAOQZiISmLD5vLdFqCuDby0s3a9trpuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qFJR5LiX20P1beXLqrJXBJHjx4FSTJ7oMe3rVF2cx2FBll1xxNdwK+S7H39LHquO6
	 ygx68I58pzkKuPYthvwFx14H+Eqsa9dKxE+AxkxI+PkCJN0YmDMXw6DNGq43nvV1WM
	 ZMZxz/RAAwy8IfYLw4M16aa5JESpkoVpZQ5k5Eb0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.12 650/747] KEYS: Protect key instantiation and rejection against type removal
Date: Wed, 16 Dec 2026 15:52:00 +0100
Message-ID: <20261216145322.982004483@linuxfoundation.org>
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

From: Guicai Ma <maguicai@kylinos.cn>

commit 3ffdba7de62c7493b7ea33982bf316092301cabd upstream.

key_instantiate_and_link() and key_reject_and_link() access key->type
and link keys without synchronizing against unregister_key_type(). If
the type is removed during construction, key_instantiate_and_link() can
call key_type_dead.instantiate, which is NULL, and either function can
link a dead key into the keyring before GC pass 3 retypes it.

key->sem cannot be used here because it inverts lock order with
encrypted_instantiate() and uses a freed lockdep class after a modular
type unloads, while key_types_sem may be held and methods may sleep.
Guard both paths with key_type_srcu and a KEY_FLAG_DEAD check, waiting
with synchronize_srcu(&key_type_srcu) after GC pass 1; for a dead key in
key_reject_and_link(), just wake waiters and invalidate @authkey under
key_construction_mutex, leaving the key uninstantiated.

Fixes: 0c061b5707ab ("KEYS: Correctly destroy key payloads when their keytype is removed")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261126023920.1981107-1-maguicai@kylinos.cn
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/gc.c       |   13 +++
 security/keys/internal.h |    2 
 security/keys/key.c      |  168 +++++++++++++++++++++++++++++++++--------------
 3 files changed, 133 insertions(+), 50 deletions(-)

--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -35,6 +35,8 @@ static unsigned long key_gc_flags;
 #define KEY_GC_REAP_KEYTYPE	1	/* A keytype is being unregistered */
 #define KEY_GC_REAPING_KEYTYPE	2	/* Cleared when keytype reaped */
 
+DEFINE_SRCU(key_type_srcu);
+
 
 /*
  * Any key whose type gets unregistered will be re-typed to this if it can't be
@@ -286,6 +288,17 @@ maybe_resched:
 		key_schedule_gc(new_timer);
 	}
 
+	if (unlikely((gc_state & KEY_GC_REAPING_DEAD_1) &&
+		     (gc_state & KEY_GC_FOUND_DEAD_KEY))) {
+		/* Wait for any in-flight key_instantiate_and_link() or
+		 * key_reject_and_link() calls that did not observe
+		 * KEY_FLAG_DEAD before pass 2 unlinks dead keys from keyrings
+		 * and pass 3 retypes them to key_type_dead.
+		 */
+		kdebug("gc dead type sync");
+		synchronize_srcu(&key_type_srcu);
+	}
+
 	if (unlikely(gc_state & KEY_GC_REAPING_DEAD_2) ||
 	    !list_empty(&graveyard)) {
 		/* Make sure that all pending keyring payload destructions are
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -19,6 +19,7 @@
 #include <linux/compat.h>
 #include <linux/mm.h>
 #include <linux/vmalloc.h>
+#include <linux/srcu.h>
 
 struct iovec;
 
@@ -86,6 +87,7 @@ extern struct kmem_cache *key_jar;
 extern struct rb_root key_serial_tree;
 extern spinlock_t key_serial_lock;
 extern struct mutex key_construction_mutex;
+extern struct srcu_struct key_type_srcu;
 extern wait_queue_head_t request_key_conswq;
 
 extern void key_set_index_key(struct keyring_index_key *index_key);
--- a/security/keys/key.c
+++ b/security/keys/key.c
@@ -421,9 +421,10 @@ static void mark_key_instantiated(struct
 
 /*
  * Instantiate a key and link it into the target keyring atomically.  Must be
- * called with the target keyring's semaphore writelocked.  The target key's
- * semaphore need not be locked as instantiation is serialised by
- * key_construction_mutex.
+ * called with the target keyring's semaphore writelocked.  The caller must
+ * hold key_type_srcu (after checking !KEY_FLAG_DEAD) or key_types_sem for
+ * reading via key_type_lookup(), so the type cannot be retyped to
+ * key_type_dead or its module unloaded while its methods run.
  */
 static int __key_instantiate_and_link(struct key *key,
 				      struct key_preparsed_payload *prep,
@@ -497,7 +498,9 @@ static int __key_instantiate_and_link(st
  *
  * If successful, 0 is returned, the authorisation token is revoked and anyone
  * waiting for the key is woken up.  If the key was already instantiated,
- * -EBUSY will be returned.
+ * -EBUSY will be returned.  If the key's type has been removed, -EKEYREVOKED
+ * will be returned.  If the key type does not provide an instantiate method,
+ * -EOPNOTSUPP will be returned.
  */
 int key_instantiate_and_link(struct key *key,
 			     const void *data,
@@ -507,7 +510,25 @@ int key_instantiate_and_link(struct key
 {
 	struct key_preparsed_payload prep;
 	struct assoc_array_edit *edit = NULL;
-	int ret;
+	int ret, srcu_idx;
+
+	/*
+	 * Hold key_type_srcu across key->type accesses and linking into
+	 * @keyring.  Pass 1 of key_garbage_collector() sets KEY_FLAG_DEAD
+	 * and runs synchronize_srcu(&key_type_srcu) before pass 2 unlinks
+	 * dead keys and pass 3 retypes them to key_type_dead.
+	 */
+	srcu_idx = srcu_read_lock(&key_type_srcu);
+
+	if (test_bit(KEY_FLAG_DEAD, &key->flags)) {
+		ret = -EKEYREVOKED;
+		goto out;
+	}
+
+	if (!key->type->instantiate) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
 
 	memset(&prep, 0, sizeof(prep));
 	prep.orig_description = key->description;
@@ -518,17 +539,17 @@ int key_instantiate_and_link(struct key
 	if (key->type->preparse) {
 		ret = key->type->preparse(&prep);
 		if (ret < 0)
-			goto error;
+			goto out_free_preparse;
 	}
 
 	if (keyring) {
 		ret = __key_link_lock(keyring, &key->index_key);
 		if (ret < 0)
-			goto error;
+			goto out_free_preparse;
 
 		ret = __key_link_begin(keyring, &key->index_key, &edit);
 		if (ret < 0)
-			goto error_link_end;
+			goto out_link_end;
 
 		if (keyring->restrict_link && keyring->restrict_link->check) {
 			struct key_restriction *keyres = keyring->restrict_link;
@@ -536,19 +557,22 @@ int key_instantiate_and_link(struct key
 			ret = keyres->check(keyring, key->type, &prep.payload,
 					    keyres->key);
 			if (ret < 0)
-				goto error_link_end;
+				goto out_link_end;
 		}
 	}
 
 	ret = __key_instantiate_and_link(key, &prep, keyring, authkey, &edit);
 
-error_link_end:
+out_link_end:
 	if (keyring)
 		__key_link_end(keyring, &key->index_key, edit);
 
-error:
+out_free_preparse:
 	if (key->type->preparse)
 		key->type->free_preparse(&prep);
+
+out:
+	srcu_read_unlock(&key_type_srcu, srcu_idx);
 	return ret;
 }
 
@@ -573,7 +597,10 @@ EXPORT_SYMBOL(key_instantiate_and_link);
  *
  * If successful, 0 is returned, the authorisation token is revoked and anyone
  * waiting for the key is woken up.  If the key was already instantiated,
- * -EBUSY will be returned.
+ * -EBUSY will be returned.  If the key's type has been removed, the key is
+ * left uninstantiated, the authorisation token is revoked, anyone waiting
+ * for the key is woken up, and -EKEYREVOKED is returned if @keyring was
+ * given.
  */
 int key_reject_and_link(struct key *key,
 			unsigned timeout,
@@ -582,7 +609,8 @@ int key_reject_and_link(struct key *key,
 			struct key *authkey)
 {
 	struct assoc_array_edit *edit = NULL;
-	int ret, awaken, link_ret = 0;
+	int ret, awaken, link_ret = 0, srcu_idx;
+	bool dead;
 
 	key_check(key);
 	key_check(keyring);
@@ -590,51 +618,88 @@ int key_reject_and_link(struct key *key,
 	awaken = 0;
 	ret = -EBUSY;
 
+	/*
+	 * Hold key_type_srcu across linking into @keyring and
+	 * key_set_expiry() (which reads key->type->flags).  If the key is
+	 * already marked dead, skip linking, key->sem, and negative
+	 * instantiation so wait_for_key_construction() wakes up and returns
+	 * -EKEYREVOKED via key_validate().
+	 */
+	srcu_idx = srcu_read_lock(&key_type_srcu);
+	dead = test_bit(KEY_FLAG_DEAD, &key->flags);
+
 	if (keyring) {
-		link_ret = __key_link_lock(keyring, &key->index_key);
-		if (link_ret == 0) {
-			/*
-			 * Check the restriction under the keyring semaphore.
-			 * keyring_restrict() installs it while holding the
-			 * semaphore, so testing it beforehand races with a
-			 * concurrent restriction install.
-			 */
-			if (keyring->restrict_link) {
-				__key_link_end(keyring, &key->index_key, edit);
-				return -EPERM;
+		if (dead) {
+			link_ret = -EKEYREVOKED;
+		} else {
+			link_ret = __key_link_lock(keyring, &key->index_key);
+			if (link_ret == 0) {
+				/*
+				 * Check the restriction under the keyring
+				 * semaphore. keyring_restrict() installs it
+				 * while holding the semaphore, so testing it
+				 * beforehand races with a concurrent
+				 * restriction install.
+				 */
+				if (keyring->restrict_link) {
+					__key_link_end(keyring, &key->index_key,
+						       edit);
+					ret = -EPERM;
+					goto out;
+				}
+				link_ret = __key_link_begin(keyring,
+							    &key->index_key,
+							    &edit);
+				if (link_ret < 0)
+					__key_link_end(keyring, &key->index_key,
+						       edit);
 			}
-			link_ret = __key_link_begin(keyring, &key->index_key, &edit);
-			if (link_ret < 0)
-				__key_link_end(keyring, &key->index_key, edit);
 		}
 	}
 
 	mutex_lock(&key_construction_mutex);
-	down_write_nested(&key->sem, 2);
 
-	/* can't instantiate twice */
-	if (key->state == KEY_IS_UNINSTANTIATED) {
-		/* mark the key as being negatively instantiated */
-		atomic_inc(&key->user->nikeys);
-		mark_key_instantiated(key, -error);
-		notify_key(key, NOTIFY_KEY_INSTANTIATED, -error);
-		key_set_expiry(key, ktime_get_real_seconds() + timeout);
-
-		if (test_and_clear_bit(KEY_FLAG_USER_CONSTRUCT, &key->flags))
-			awaken = 1;
-
-		ret = 0;
-
-		/* and link it into the destination keyring */
-		if (keyring && link_ret == 0)
-			__key_link(keyring, key, &edit);
-
-		/* disable the authorisation key */
-		if (authkey)
-			key_invalidate(authkey);
+	if (dead) {
+		if (key->state == KEY_IS_UNINSTANTIATED) {
+			if (test_and_clear_bit(KEY_FLAG_USER_CONSTRUCT,
+					       &key->flags))
+				awaken = 1;
+
+			ret = 0;
+
+			/* disable the authorisation key */
+			if (authkey)
+				key_invalidate(authkey);
+		}
+	} else {
+		down_write_nested(&key->sem, 2);
+
+		/* can't instantiate twice */
+		if (key->state == KEY_IS_UNINSTANTIATED) {
+			/* mark the key as being negatively instantiated */
+			atomic_inc(&key->user->nikeys);
+			mark_key_instantiated(key, -error);
+			notify_key(key, NOTIFY_KEY_INSTANTIATED, -error);
+			key_set_expiry(key, ktime_get_real_seconds() + timeout);
+
+			if (test_and_clear_bit(KEY_FLAG_USER_CONSTRUCT,
+					       &key->flags))
+				awaken = 1;
+
+			ret = 0;
+
+			/* and link it into the destination keyring */
+			if (keyring && link_ret == 0)
+				__key_link(keyring, key, &edit);
+
+			/* disable the authorisation key */
+			if (authkey)
+				key_invalidate(authkey);
+		}
+
+		up_write(&key->sem);
 	}
 
-	up_write(&key->sem);
 	mutex_unlock(&key_construction_mutex);
 
 	if (keyring && link_ret == 0)
@@ -644,7 +709,10 @@ int key_reject_and_link(struct key *key,
 	if (awaken)
 		wake_up_bit(&key->flags, KEY_FLAG_USER_CONSTRUCT);
 
-	return ret == 0 ? link_ret : ret;
+	ret = ret == 0 ? link_ret : ret;
+out:
+	srcu_read_unlock(&key_type_srcu, srcu_idx);
+	return ret;
 }
 EXPORT_SYMBOL(key_reject_and_link);
 


