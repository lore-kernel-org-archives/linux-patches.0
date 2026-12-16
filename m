Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443924;
	b=sOB7Plv+2gCzuLeCrtljlABTu8mLbLc6YbTVUVt1vgdRKP5qQbhlyQ4bmULTGAt4THiT
	 EYa6MIMN3WSQVJBMsij9trNos3njVPG/UuuDZ3wMb89p9pnUYo6hUuvRnWKNRKJ5LGyAn
	 vcuhjV7Knej9ompKpmY7Cu1ejIQNoWGGlgtbltYG+KniNl0EqyQFcUMykLx6WckkQk0q+
	 hn6pcsLHylJkEqOTydl5WK5hMU3XuLtu5WHAqvilkN3O+QRC7YvePRrJldOo4uDW/SkFL
	 RFN4oPdb66JnMyY9cCDgVTmaHe+lDKTkiUNQ9SL1+ZE9+xrikvtjYyqUTpEoBkX6G9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LOv9PqYf/E5e5k9wTEwJ1UrF6zYDg8kpsdbnLH/QUZw=;
	b=PG/yzicfCYwHvw7hHizcq3iLrTQ0+6xT7dfHjKXxhM8EXGLPQLeMYgHvUBI2cLBZ7PKn
	 kDh53CWP/LRt0vh4Y7EzkmzuOCpimSLPkDpeI47t+Ee22g15e+guKMjrD9km4OmtAet8f
	 +zUThtZR1GdWexiUuCeARmxuPvNfHt0ParitUQhhGIabIvT5nAklZZGyC+k5J4vUC20XT
	 r0Lrs8s1WXrFjzob+B5+chA450olt5IYeJTyAW/rcwBwBJxmVBBgMkn2Dgo22e346otgt
	 /qsUNmr13UEpMOqhc+V3gjbw9/v+TJxKPjzhzwv0GfubVZEkIF91aP2Bqkw6Fip4UhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JIkNcChS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21412606A33B;
	Wed, 16 Dec 2026 17:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JIkNcChS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CBF51F00936;
	Wed, 16 Dec 2026 17:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443924;
	bh=LOv9PqYf/E5e5k9wTEwJ1UrF6zYDg8kpsdbnLH/QUZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JIkNcChSYtsLFB+xbn3Mhyd5teJkkIcfqwci+MasJaZVMYr7jMnhvNJuws1eCZbZr
	 qEjQLFz7TBqxt2yd5d4+eTFYoHNKj9neMUCo2NFtxN5WKm0UWyc6S7I1SettsQc7jT
	 cEKvxwzcySl8pqPzZl3CeXX/QmfI1HQ/+gk/8BaA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jann Horn <jannh@google.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 558/631] KEYS: Reject keyring creation with overridden credentials
Date: Wed, 16 Dec 2026 15:52:14 +0100
Message-ID: <20261216145309.035997000@linuxfoundation.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

commit fd7e96c6c90bb18c9b23f2bbfbbde4d89ac6d88a upstream.

Creating a thread, process, or session keyring in lookup_user_key()
installs new task credentials via commit_creds(), which triggers a
BUG_ON() when the task runs with overridden credentials.

Reject KEY_LOOKUP_CREATE with -EPERM when credentials are overridden.

Cc: stable@vger.kernel.org # v5.10+
Fixes: 3b11a1decef0 ("CRED: Differentiate objective and effective subjective credentials on a task")
Suggested-by: Jann Horn <jannh@google.com>
Closes: https://lore.kernel.org/keyrings/CAG48ez0XjVSR=M--UBauTm8sJuc+ZbhKzaPa3a6wrSVHyoKevw@mail.gmail.com/
Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
Link: https://lore.kernel.org/r/20261127121433.2400766-2-jarkko@kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/security/keys/core.rst |    3 ++-
 security/keys/process_keys.c         |    6 +++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -168,7 +168,8 @@ The key service provides a number of fea
      If a process attempts to access its session keyring when it doesn't have
      one, the default user session keyring for its current UID is returned
      without being installed into its credentials.  If creation is requested,
-     an anonymous session keyring is installed.
+     an anonymous session keyring is installed, failing with -EPERM if
+     credentials are overridden.
 
   *  Each user has two quotas against which the keys they own are tracked. One
      limits the total number of keys and keyrings, the other limits the total
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -577,7 +577,8 @@ bool lookup_user_key_possessed(const str
  * to a key or the best found key was a negative key; -EKEYREVOKED or
  * -EKEYEXPIRED if the best found key was revoked or expired; -EACCES if the
  * found key doesn't grant the requested permit or the LSM denied access to it;
- * or -ENOMEM if a special keyring couldn't be created.
+ * -ENOMEM if a special keyring couldn't be created; or -EPERM if KEY_LOOKUP_CREATE
+ * is requested while credentials are overridden.
  *
  * In the case of a successful return, the possession attribute is set on the
  * returned key reference.
@@ -596,6 +597,9 @@ key_ref_t lookup_user_key(key_serial_t i
 	key_ref_t key_ref, skey_ref;
 	int ret;
 
+	if ((lflags & KEY_LOOKUP_CREATE) && current_cred() != current_real_cred())
+		return ERR_PTR(-EPERM);
+
 try_again:
 	ctx.cred = get_current_cred();
 	key_ref = ERR_PTR(-ENOKEY);


