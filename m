Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442080;
	b=rJrUiBHu7U7uuD5syFbZKl54WHt8VHmBd+rojfuJypURP8eDECujKdiOO6vxu4fu8dBA
	 uu0NfuDz+hau1Mcu/zneZfhcRfQaWevHhcKNFQddr1Ixkvo1X+NDZLNX+wdjr3S6SOsXH
	 lQs6ETwZKbYhND8UCJ4dVb9z6hTj2G2qO3AMS7638eoqdD9cffygHD6qs8a59cikcRT8x
	 FT25snynfSiM+dnK94PaouySsnlrEiOeSju/ft4eHWaGPnmVolvvNWq4ehT7So8LR6kJe
	 VlajJ3GEXJ26bQHwkJbrd3U2RzzeMb/j8XQnTrIXTAQ++FcbaZftHvquivCYleQYyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2mbSNCUpLXIeShTMNTfUOuiXZu7mOh2SEfDQFRf6qkg=;
	b=q0us9TbwhutpR7SZk+Gptf0DM8LvWvxG/aEEcw7bjtwjelK9MO9Eemt/Y4a7+AEtathJ
	 ic8MqoGlLgqseBVcBvUo0sOV/xkedwyx1Jssm6NyYxxw5EikRXLSGVrtGhCxZTPWDpZXc
	 SGd32FzaZiQzji4Ac4xeQEltYv0leq2rRhDXnuxMhZrVIlxe82fTL23CRvej9peDVETrI
	 swfCNldk6O+TgWYeMbwSGr/DdgK0lqH9k9KgJrXmMaHejhEjUzfZPReFEoFcVyfr6kslp
	 yVl7IImuIveqJbFeyURVx7OucXsBXy+djuCiZEMDDau1359T71+GakGyvPwPswArBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x8D5fzuY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73ED606A31D;
	Wed, 16 Dec 2026 17:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x8D5fzuY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FFAB1F00936;
	Wed, 16 Dec 2026 17:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442079;
	bh=2mbSNCUpLXIeShTMNTfUOuiXZu7mOh2SEfDQFRf6qkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x8D5fzuYfUZOsTyNJnD6uRwMpCIfnHebh5aPZvx0p/WgYBcbbW/VNH/2aKC0C9+1x
	 biwZ+V9Rb8ltYpiS/32mv+0zGY9oC9xQm+clrusmg5tjnEzlvPF9Cv2eRaLyQFSH+v
	 8gS2v6xyLdb0CrDwU+JBFRHudNdSmVcxMh3Ai/y0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jann Horn <jannh@google.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.12 653/747] KEYS: Return user session keyring on lookup
Date: Wed, 16 Dec 2026 15:52:03 +0100
Message-ID: <20261216145323.053807530@linuxfoundation.org>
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


