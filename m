Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386876;
	b=a+8cQ+4Qymy+5YMjeTT89petjpY94xU0HbRaq9BrqeTfXyIJfnzLSoQTbK4kVNRknosU
	 0RB5qHXmutRHVT2qVT7MjpQtoQK4yx09ub6Otcs91JEr8Rhjg52tdJwKV4jxP+VlCOxX7
	 81cGxpOjSKUHaCy56eIThBScqHQg0pS0T8VPrJE6lTUAOqs4PknWASnmp7cE9ol6q1NoB
	 mhMJu9d4jEUJG9R0KKVSgonZIMhN4obW2VptSRG7YHoaE7xiWT8gnnmR+Dzy53GEtzj+b
	 pZWDWXN+o9Pkhk1WCKYJEoZMcRp671T0vP9XVBEj/8G5JrDN8YXaj83PFGm01LiMTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AkyUbfKn4MsoyJVwOmCoUxIxXz0E+3YePlyX6dB0d70=;
	b=QfuxGyyjIDiplBbXoJiHU/WmxOBaDJOz5yaG1KBTVnu4jvSx7GEso+7DppILp0/4iUpy
	 +g0jGnrIBKzTXuPQjFCQHT82X6GIioP/bsUeahiYYnGe53RN6V9fJI0PROEYmvmrIOzUa
	 hpDSM3uu6QCGl7+oBm2+ko/zrSbK4/Qwt47gxvlysXnfCbFJxakdHEZOC/f6a36lqqphF
	 /C/cxs9SQbGYQ26g1wWBQV/uGlgqbtvC/jgkwgVvITcNDtpCkUq9DKlYUTukTL83vHZ2Q
	 n9exz08EMdRyTSTFutKCagYuXkq5tnesKz6vNJHZ+FdnFbiw1YemEk0OnucW6ZW6ZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2uuPOfO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EBC606A32D;
	Fri,  4 Dec 2026 12:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2uuPOfO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273331F00931;
	Fri,  4 Dec 2026 12:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386875;
	bh=AkyUbfKn4MsoyJVwOmCoUxIxXz0E+3YePlyX6dB0d70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2uuPOfOKreQ+vXwhzoePi1GcPFYW/1HCMH5VzKSb/kQc3hfcNAbVmtGJOEeVH+Hz
	 rlXair9bSey22et9/5rqtQJh1Q1q3XB13qca5tk8gYDPbbyAW+9/9aT0v4qxyFzldb
	 sVZq2zc5BVx/msdRsINfYeMFVUjHz+OaD2PoKT3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 1150/1167] KEYS: Fix asym key overflow in keyctl_pkey_verify()
Date: Fri,  4 Dec 2026 19:09:37 +0900
Message-ID: <20261204100732.139615033@linuxfoundation.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

commit 94cd215923495a0e1031b86dc7d246ef3c33cc73 upstream.

While verifying a variable-length signature shorter than info.max_sig_size,
memdup_user() reads past the end of the caller's _in2 and passes trailing
bytes to ->asym_verify_signature().

Set params->in2_len to uparams.in2_len in the KEYCTL_PKEY_VERIFY case.

Cc: stable@vger.kernel.org # v7.2+
Closes: https://sashiko.dev/#/bug/linux-dd9ad2ca-a846-4d0d-89d6-aa262ffd40f1
Fixes: cb481e59ea6c ("KEYS: fix overflow in keyctl_pkey_params_get_2()")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/keyctl_pkey.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/security/keys/keyctl_pkey.c
+++ b/security/keys/keyctl_pkey.c
@@ -175,7 +175,7 @@ static int keyctl_pkey_params_get_2(cons
 			goto out_up_key_sem;
 		}
 
-		params->out_len = info.max_sig_size;
+		params->in2_len = uparams.in2_len;
 		break;
 	default:
 		ret = -EOPNOTSUPP;


