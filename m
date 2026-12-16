Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439601;
	b=LWpSizjIdQ6cNXO4RW8ByXY5UBVFwUl46Avg7bANeZB23058gRgbLQjHKfSYP+pRrAz9
	 t9ruAP+8HwGiSrDx0LsRD+VR7crJiAub+lValeN6uAQRKE0c4IHAGIXMl7KI6pOc+mYyA
	 rOV8HQSctemIJ0uZAJ3LDFjHQUUvQiiLgk0MlmDjgN/xyTRrKvmM5GfgfBFrXxYs+7e4c
	 kt5xER7CXy6o08dmuXltSNDIt5+HTuD/C5sytsqGWFwIDc2Rf0Ei4TbMfwy0HCDa9BcfG
	 rVBcrdMfXvP0+hPwDvcou34rea2ovLdoBki9Vjixqq2Dr4iFXh3IeMgwPPX0fhvW5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q/5kQY+RP/UZGUZn7WN8LH4WMb1eBV6NGuZmKtcovSQ=;
	b=HJmSsFjvRXOZs1rU4p0UKjvzbcxeArpl77SEWHJQuYVOetYLEoED7tW8sYcK7UlGJVgA
	 xqXBPeXgcSgN52ajT2hJ+TZYukmkUHs+aBdeTED7OHAvcEY4l47vi+LavK+MQHvrXr8Rn
	 mMW9XOANczDNZBMZAot+ETpEcMOgZiqs34P71F4O/+QwdRQ2sCGfRbUOXjnQQ0Qk0jmUU
	 YCvSSTDXtXQpUBqkwsUVfCVKxjr1TonYgWaC6M3R/OmsgcPs5f1RsYJaGHWmD31gpn03d
	 oo5cEO/gzwnZa30eggSgweAOwWeZg1omeq5/PAWRps2zv5GWKp6XOy2M6sXr6c9LmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LbWOhB0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB09606A326;
	Wed, 16 Dec 2026 16:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LbWOhB0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F231F00936;
	Wed, 16 Dec 2026 16:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439601;
	bh=Q/5kQY+RP/UZGUZn7WN8LH4WMb1eBV6NGuZmKtcovSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LbWOhB0exG6STDiDFE/os7KMc1tEulvXMK20TZpw8/VUceHrzeTXIJuRupirnnbuQ
	 bjJ8AX9rU64Pk37RIOvpk58HcrAAo681G4lpUGoFLlFp4ffNlDIGx8Hx8XP3L7m2X+
	 yIXX3MKHM90AjkMtb1uYWHMdvtaBJBgpS9H+JiAQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jann Horn <jannh@google.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.18 754/986] KEYS: Reject keyring creation with overridden credentials
Date: Wed, 16 Dec 2026 15:50:13 +0100
Message-ID: <20261216145346.992360918@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


