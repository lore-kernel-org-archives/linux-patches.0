Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443910;
	b=lG8MB9y2N3/vRDFX4L4wENYNKf4E10tHCQ8R0j4/K0jEKxIqHMRIX4fui5fmT53sO426
	 upbhP7jj3FEOniUOTGMCJrba9+CW9SxrcJBgNGgKmwcfxAEEEQJ0H/8jrDHR3R1SQm96M
	 ebB7GzK8R3H+BdZoUDRwq3RgyAAGPy0s9QMnPTgWg0tQvHeGSfofVTMdTXFplf2NltVzG
	 n/WGzI2Jcja5Mk3pHzasqZD9RgFipnb+8Byux2qB0z3AG2XVSOW4ZjCD9ac6pHs2hPAdt
	 rJZzTSxzOIZufGbsEL9ot6THwLhwSF4mMTOXekSaWip/Ah6Rk8rhVevsJDxwlVG2zBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/Qm09n876HGnNk4r5ctHuC5SklaI5564Vt0sVxtQc4=;
	b=wOMSL+X4u2mWMp9Pz7lTeUxe8POkh4gdo5PuEthSjT3dDtMvbX8oU234y7QNUDOOp6fw
	 QVXorvLEpq0+2lFFq0X70Mlr3Ynd2LXTyalJQlNDT77IVB121zivlKmaUCzRlj+djzAnb
	 WVgTgX/GBzqs9Lp1aT+WVQm9Iq2S6luowZM7ui4jPEEX7qvd6VjTLZL27jcddh2BMx8Kv
	 r90AYnPHH90B9lBpF8wo71iHbKXbU9Dtn6nYxXvycZ4HGqX0vUS1/BPG+qIuQJYeHhiq8
	 /LAwDA7aRcy5P5pwE3o8HpnY0meOnKeb2b+ISOM5aF89XLXquso54QUrp4K8mnJoOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sEkJBLL6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAB2606A320;
	Wed, 16 Dec 2026 17:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sEkJBLL6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EAD41F00936;
	Wed, 16 Dec 2026 17:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443910;
	bh=d/Qm09n876HGnNk4r5ctHuC5SklaI5564Vt0sVxtQc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sEkJBLL68cVx1QKdrtlEyTquV/XZ/mNd+OEJYLwbDJlDLSlSBFfEtR1SDCRt8XD7W
	 /4SgCarQqVnFoop8tpsK+GS8OMdfTfwvDdfwssl8rjH/kX7z3hdBd7CiJJ4tPpq3R1
	 wMdm3rz0hLg6bpnUZTf+LpD+S8QpXwFcrVB/alvA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 554/631] KEYS: Protect key instantiation and rejection against type removal
Date: Wed, 16 Dec 2026 15:52:10 +0100
Message-ID: <20261216145308.923398567@linuxfoundation.org>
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
@@ -292,6 +294,17 @@ maybe_resched:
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
@@ -420,9 +420,10 @@ static void mark_key_instantiated(struct
 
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
@@ -496,7 +497,9 @@ static int __key_instantiate_and_link(st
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
@@ -506,7 +509,25 @@ int key_instantiate_and_link(struct key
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
@@ -517,17 +538,17 @@ int key_instantiate_and_link(struct key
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
@@ -535,19 +556,22 @@ int key_instantiate_and_link(struct key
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
 
@@ -572,7 +596,10 @@ EXPORT_SYMBOL(key_instantiate_and_link);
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
@@ -581,7 +608,8 @@ int key_reject_and_link(struct key *key,
 			struct key *authkey)
 {
 	struct assoc_array_edit *edit = NULL;
-	int ret, awaken, link_ret = 0;
+	int ret, awaken, link_ret = 0, srcu_idx;
+	bool dead;
 
 	key_check(key);
 	key_check(keyring);
@@ -589,51 +617,88 @@ int key_reject_and_link(struct key *key,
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
@@ -643,7 +708,10 @@ int key_reject_and_link(struct key *key,
 	if (awaken)
 		wake_up_bit(&key->flags, KEY_FLAG_USER_CONSTRUCT);
 
-	return ret == 0 ? link_ret : ret;
+	ret = ret == 0 ? link_ret : ret;
+out:
+	srcu_read_unlock(&key_type_srcu, srcu_idx);
+	return ret;
 }
 EXPORT_SYMBOL(key_reject_and_link);
 


