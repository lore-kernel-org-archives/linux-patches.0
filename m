Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445546;
	b=aVVkxFKcMRelYcAh1VuK5sKQqwjU5wLGYYJ0Vy3P9QrpjSeKd1vfKMwBytDeatKix1ZO
	 MHdstKou09A3gW+Gr+DyG8TJ6NLBynh3vippbG6zjMqrSHneXYJCkWpQGSqnN3uV8xX/a
	 pcZaXEqKJ/+Geu2MpcLZCP6GH8enGrzt/reCeyLFHuNf3/Uh5OBf15uPm6MMP1QFvBdkj
	 5mDM0/i9xWWq0RHw/PhqzLhYEsbXgcgklZYwAqw/7T+X9CMdIvrhXcXjDtEUZWLS2ffII
	 zUywBQs/n7hKkhOGSMBTmGWiMM+lAlbRvKuA/esBvgPIToAkj4/CinBuQKdkpHuTrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WfKvscaj3qT2y3v36AWQ0EOeqvBGY3lK5jHs1/DMCrE=;
	b=ESWFflR1/KR0qaDByz/vicmuQzdkH8+70Vxkxq473hE450lviMxxDjqFaDTKOWjifJ83
	 8ZLuWG8SBIhWTmg6I1ny1pq3hlst6ulB60j94pLLrF7RiOqKZHJyIji7Pm+wkOn+AaC4Y
	 8N2GMsfTD57mU1IRkAeGtO12Nzmxejr0181X0TcnAagLVlGxsMOZE4/ZoNn1tPpVU5yRl
	 uHAti44n1E9O84SWyXqYXDwfwsyQMUMaD70ty021VxLpO3sfxWXu56dom8mbYqcqIwSTa
	 BA5X7S2K3Z563wj7CIjwRCLx7XkJyrb7vNhR2j9vk3+CmWDzHmBjD67khCfo1yvaBEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aKthI5WT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D433606A31D;
	Wed, 16 Dec 2026 18:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aKthI5WT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F821F00936;
	Wed, 16 Dec 2026 18:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445546;
	bh=WfKvscaj3qT2y3v36AWQ0EOeqvBGY3lK5jHs1/DMCrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aKthI5WTXtFwq2AqmpsqqA0S9Rqett75KMayonep/+fpcsGw2RZbBD5zVDLg3eNXf
	 /4FRh9fSRlEmNuKsRB/uRodNSkaHv1uWQr/A6NerNaHSRiYhgOvi9kl7bjHUz6gMab
	 ciaHFHvTRIUh0LEpuBgklsh6YEDBZ1OtGBWOIgfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jann Horn <jannh@google.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.1 492/540] KEYS: Reject keyring creation with overridden credentials
Date: Wed, 16 Dec 2026 15:52:29 +0100
Message-ID: <20261216145259.812968572@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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


