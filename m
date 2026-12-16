Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435976;
	b=oeDzd81rHlPt4xKIq855LDQtitawdLk5bOGMhGER1Bt/bdNGQZ0ms3GtAGuWFOK3qa9G
	 El1Bw9uyq1L+IMa0Gs6j+wMhDg+aXk+3sJ7zJg8QNebW9+egykbdxDy+Ceh+OQrm61w2Z
	 i8AbT49BvlHP3cNIucVimTt9EeiZ511YrN8QnNDDhJvnV7RfQMsSpH5hmHbwAAFnsaEeB
	 1eWCivX0UFdTM3vnsVV35fWn4aeOIJWQ8ZCaN7McgRbmUBDe/n2sNCgI/mFNPGai19eMT
	 dkMJGMVhNkrdukbbDTUiiCANkeJwj8ZkCCp0T+CdTqHrE1h9hPTJPd5vpO+0Y75swrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxKVZPxmjIhORmW0hCwDqXlqLR6BiZxUeUEJGoKq6Nc=;
	b=2wTGyXY/Y92E/WK4LOcsHY3FMNs8Ij1QxsLUViUsuI/JeKOTIfFXy0qaDtpsYvglVodI
	 SnaRX1t3Y2nOa/aKkU4Drt1MwcUPAjizVW8agmcElCz3ILZXjTRdS2wRNCJ8P42VihkZf
	 5Y6zjWWae3NHsqCfJ7ekvfFm3+fjhsYKThEGb7tMjvS9/jdhiSJX0efderlMUeaagOJua
	 XIr+A9iVvZbmpBHSCnCffsJ1L7WlU7hb9xXXqpFDxrmMEnPMQk+eoAz+ixLyf7MhCU1sG
	 SKMRoppQleA7FDdowHcV92KjXpwqSVvtnIpcoTxofYxWhpPoshla1BFpzPoumTXsfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="r/fWos+a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B29A606A320;
	Wed, 16 Dec 2026 15:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r/fWos+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8DB1F00936;
	Wed, 16 Dec 2026 15:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435976;
	bh=FxKVZPxmjIhORmW0hCwDqXlqLR6BiZxUeUEJGoKq6Nc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r/fWos+aw7Yjc0LtkHd+wwq4YTYLtAVEZVcwMS2eNBck50vkyeTQSrsQIGl95dJBg
	 FxicKotnuwlH0jJuSiiR/5SB2Cd7KpbmzfO0nyr6At01MGLVJ1pHdQsr6Y6nVCyZhd
	 H+iBL6wFDb60OEqGz/I31OqwyKl3+wL/PakwTSyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jann Horn <jannh@google.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 7.3 0890/1124] KEYS: Return user session keyring on lookup
Date: Wed, 16 Dec 2026 15:50:31 +0100
Message-ID: <20261216145405.087368131@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jarkko Sakkinen <jarkko@kernel.org>

commit 3ade1217e41d3006e87465174492b132bc044b77 upstream.

In lookup_user_key(), looking up KEY_SPEC_SESSION_KEYRING without
KEY_LOOKUP_CREATE installs the user session keyring into the task's
credentials when no session keyring is present.

Mutating credentials on a read-only lookup leaves credentials cached by
other subsystems, such as file->f_cred, out of sync with the task.

Return the user session keyring directly without installing it, and check
the resolved keyring in keyctl_session_to_parent().

Cc: stable@vger.kernel.org # v5.10+
Fixes: d84f4f992cbd ("CRED: Inaugurate COW credentials")
Suggested-by: Jann Horn <jannh@google.com>
Closes: https://lore.kernel.org/keyrings/CAG48ez0XjVSR=M--UBauTm8sJuc+ZbhKzaPa3a6wrSVHyoKevw@mail.gmail.com/
Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
Link: https://lore.kernel.org/r/20261127121433.2400766-1-jarkko@kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/security/keys/core.rst |    6 +++-
 security/keys/keyctl.c               |    5 +--
 security/keys/process_keys.c         |   44 +++++++----------------------------
 3 files changed, 16 insertions(+), 39 deletions(-)

--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -165,8 +165,10 @@ The key service provides a number of fea
      When a process changes its real UID, if it used to have no session key, it
      will be subscribed to the default session key for the new UID.
 
-     If a process attempts to access its session key when it doesn't have one,
-     it will be subscribed to the default for its current UID.
+     If a process attempts to access its session keyring when it doesn't have
+     one, the default user session keyring for its current UID is returned
+     without being installed into its credentials.  If creation is requested,
+     an anonymous session keyring is installed.
 
   *  Each user has two quotas against which the keys they own are tracked. One
      limits the total number of keys and keyrings, the other limits the total
--- a/security/keys/keyctl.c
+++ b/security/keys/keyctl.c
@@ -1682,8 +1682,7 @@ long keyctl_session_to_parent(void)
 	 * there's no point */
 	mycred = current_cred();
 	pcred = __task_cred(parent);
-	if (mycred == pcred ||
-	    mycred->session_keyring == pcred->session_keyring) {
+	if (cred->session_keyring == pcred->session_keyring) {
 		ret = 0;
 		goto unlock;
 	}
@@ -1701,7 +1700,7 @@ long keyctl_session_to_parent(void)
 	/* the keyrings must have the same UID */
 	if ((pcred->session_keyring &&
 	     !uid_eq(pcred->session_keyring->uid, mycred->euid)) ||
-	    !uid_eq(mycred->session_keyring->uid, mycred->euid))
+	    !uid_eq(cred->session_keyring->uid, mycred->euid))
 		goto unlock;
 
 	/* cancel an already pending keyring replacement */
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -347,31 +347,6 @@ int install_session_keyring_to_cred(stru
 }
 
 /*
- * Install the given keyring as the session keyring of the current task,
- * replacing the existing one if any.  If the given keyring is NULL, then
- * install a new anonymous session keyring.
- *
- * Return: 0 on success; -errno on failure.
- */
-static int install_session_keyring(struct key *keyring)
-{
-	struct cred *new;
-	int ret;
-
-	new = prepare_creds();
-	if (!new)
-		return -ENOMEM;
-
-	ret = install_session_keyring_to_cred(new, keyring);
-	if (ret < 0) {
-		abort_creds(new);
-		return ret;
-	}
-
-	return commit_creds(new);
-}
-
-/*
  * Handle the fsuid changing.
  */
 void key_fsuid_changed(struct cred *new_cred)
@@ -664,20 +639,21 @@ try_again:
 
 	case KEY_SPEC_SESSION_KEYRING:
 		if (!ctx.cred->session_keyring) {
-			/* always install a session keyring upon access if one
-			 * doesn't exist yet */
 			ret = look_up_user_keyrings(NULL, &user_session);
 			if (ret < 0)
 				goto error;
-			if (lflags & KEY_LOOKUP_CREATE)
+
+			if (lflags & KEY_LOOKUP_CREATE) {
+				key_put(user_session);
 				ret = join_session_keyring(NULL);
-			else
-				ret = install_session_keyring(user_session);
+				if (ret < 0)
+					goto error;
+				goto reget_creds;
+			}
 
-			key_put(user_session);
-			if (ret < 0)
-				goto error;
-			goto reget_creds;
+			key = user_session;
+			key_ref = make_key_ref(key, 1);
+			break;
 		} else if (test_bit(KEY_FLAG_UID_KEYRING,
 				    &ctx.cred->session_keyring->flags) &&
 			   lflags & KEY_LOOKUP_CREATE) {


