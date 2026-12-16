Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443918;
	b=AZV0+2KyVfvfl7JeUajMdYzc05yhoVdnxBdES4XD6fRnFpCxqtAsoGh4Tu26EVNf6OIr
	 U0MFIuLRDn2cB86uA/H3w0oxkrwOCtH6nif/73nXtwFktTYhQf/mb2cN5cY5NFZqh5HJi
	 /xkCMUY9Jj7s1WvqLX/Q2EcDoj6N2lD4ZCJKTMAG3L6HAMzql3CgEk4cScI+RWyX3SdVf
	 OVRykz9OXEylp7vxBSsat0AWHoCVdwa0jVcR+ltD95wFxRjkSe+b63kvVglzDCue3OoAY
	 Inozd8rq4nLevppujm/dgLPDfDEbmTk7DzuAcaDQCRqu3GrxaOzw1TvFn9Gxz8I0mwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i6MSMnI05Ltggckk+wgYSNpK5JYtXlrLeSUTfdsEiMk=;
	b=r+4AC9XZBLoLxa/JEBnfk3B6o3LUWyDaKNrDfJWM2K/6IA0JRo3OtEklX0Sm+CnAF2JT
	 lbXcbR1e9mTj5Pp9cIFyMjb7PDyz6OXVFKkdtCNyRqDZRacoswszcAG0y9VBzBj6Q9uMK
	 ReBmEPFpdIixg0pW0/KehtPmunV+B8uJyvuR0N4sktvD8qy0fl0EKuAsWEAPWI26xtNYA
	 HgIotNh62Z/sDQ+CsIUx8lfVfaWHpYtQQRHqjjFnrhiEVY/JPTrLMG/PI4Iy0JuLr9bcK
	 BH/HomkTGC7LEyYEGPJV5KIwyTsPPsqalCfHIgk9N2qko6VKqnHlEs8LE236SBHJCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nzw17Ek/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75223606A33C;
	Wed, 16 Dec 2026 17:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nzw17Ek/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D691F01562;
	Wed, 16 Dec 2026 17:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443918;
	bh=i6MSMnI05Ltggckk+wgYSNpK5JYtXlrLeSUTfdsEiMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nzw17Ek/OheXBv5idDhrFaXEPzJLX64kHSEe5IQOUCR+uiqvnUm4uKxqTn2LwRGC7
	 7euRytnLex9+dPavJgmlS+SfUPHQk0GDXVfmAICPte05gxkvc8R/85GH0I3g/8gXXD
	 +irhW3qVovswG27WSJCHZ2t11ox+J0cnGlTIfM4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 556/631] KEYS: trusted: Wait for RCU callbacks before module unload
Date: Wed, 16 Dec 2026 15:52:12 +0100
Message-ID: <20261216145308.979007752@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit aa9e16503df947958b35b5d163d5ff28ac48c6ca upstream.

trusted_update() frees the old payload with call_rcu(), and the
callback, trusted_rcu_free(), is part of trusted.ko. cleanup_trusted()
calls the trust source's exit callback, which unregisters the key type,
but nothing waits for callbacks that are already queued, so the module
can be freed while a trusted_rcu_free() callback is still pending.

Add an rcu_barrier() after the exit callback. As for encrypted keys, no
new callback can be queued once unregister_key_type() has returned. If
no trust source was found, the key type was never registered and
trusted_key_exit is NULL; the barrier is then harmless.

Tested in QEMU (x86_64, TCG) without a trust source, so only the
trusted_key_exit == NULL case ran: trusted.ko loads and unloads cleanly
with this patch (5 runs). The trusted_update() path itself was not run,
because no TPM was available.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: d00a1c72f7f4 ("keys: add new trusted key-type")
Link: https://lore.kernel.org/all/20261126023538.4160950-1-zhenwenliang@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261126200103.2806716-2-zhenwenliang@google.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/trusted-keys/trusted_core.c |    1 +
 1 file changed, 1 insertion(+)

--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -391,6 +391,7 @@ static void __exit cleanup_trusted(void)
 {
 	if (trusted_key_exit)
 		(*trusted_key_exit)();
+	rcu_barrier();
 }
 
 late_initcall(init_trusted);


