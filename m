Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436340;
	b=oW8y5p2tqIipSs+IfcFCRGlub9KkwVL778cxlhJwomHPgYZ40OSM91pUQlhOgtwdF9ll
	 UJrqJ/qERWWW45FCORQxkSWE7DBf5VgUJNkO/8ePXVR5AGcwQqwKayFLeOcWzB/8cAOQ+
	 kNAI8hChnuPvU5VXBMyak15/S+J02Ct4pt5typu/+ghCtjC2kwDF9uuyPRzswteHvvNmm
	 eQDB1J1fQgWtmnTIUPnz7YZsVsCnbBirSvxWILhTgrjDYDXzGFg0uUN6OG1MiugnYKexw
	 6Ws2Ze9/kB2n7AwqCgDV/gK+k6tfdgw6cFwtLpnxG/Zapd+6qkGiJdVs36hCPYEPUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KA3MnKyBpssFlIEWHv3ItQwW9jU1Rkrboe4UPVwH2WU=;
	b=UBpUvVCdNHVY1lKaigAFv8gfceLFfbosXoF1G+d1IjPDakccmZMEhUb4BuhKr4T1pMCF
	 7WnshP3AqtTsFqJh6GSu4/dXNmvO/qNUMZv0h4QE2ACZq/KU8yM5z5dQMqy2WRBwCPT/c
	 RClKxEJe22wNN17h1zsGLbjGFLL0pHfFhebyv6GtJ+Uz/uoX09jsXHP6mM3jklaX4dVX4
	 ArlytPOHFQB67oENkoAGQ2X+a4f1yZYZiioIyFkuqaf70EkiHPKaVikqfp31Rclv2pHyf
	 ZOeLzMKRYwsIxIPLVRW6PI61WCRRb/YLlRqZevUjl+HZ2DYJM6bAy/ByOOiz0II0nbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v+Tnm5Ia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860CB606A31D;
	Wed, 16 Dec 2026 15:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v+Tnm5Ia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992D31F00936;
	Wed, 16 Dec 2026 15:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436340;
	bh=KA3MnKyBpssFlIEWHv3ItQwW9jU1Rkrboe4UPVwH2WU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v+Tnm5IaZ1VYVQPjbOdXTm+vSd2dSjO1m8VUVm5cJQmUwRCBwZdKdQ+Lr8UuZCMEe
	 Pc6LWEZ2v3o/QgOc4LQWvQJ0X1vtfYT3HLLQ5kNbf60tTpdrkwsumRUZOzC09mnwIB
	 ydgMcUy+CgpEArSHfOT3zTwdi0pmisSoJLr+w5j4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 1020/1124] selinux: zero-initialize permission name array in masked av dump
Date: Wed, 16 Dec 2026 15:52:41 +0100
Message-ID: <20261216145408.310912417@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Göttsche <cgzones@googlemail.com>

commit 6a471ad2f7da23c42dce84b44bf104ff9d1d2ecf upstream.

security_dump_masked_av() declares an on-stack array

	char *permission_names[SEL_VEC_MAX];

and only fills the entries that correspond to permissions actually
defined for the target class (and its common) via hashtab_map() and
dump_masked_av_helper().  It then walks the set bits of the masked
access vector and logs, for each bit, permission_names[index] or the
"????" fallback when the slot is NULL.

The array is never initialized, so any set bit whose index has no
defined permission for the class reads an uninitialized stack pointer,
which is then passed to audit_log_format("%s").

Zero-initialize the array so undefined slots are NULL and are reported
as "????", exactly as the existing fallback intends.  Rejecting such AV
rules at load time is deliberately not done here: it would break
policies that older toolchains legitimately produced.

Cc: stable@vger.kernel.org
Fixes: 44c2d9bdd702 ("Add audit messages on type boundary violations")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/ss/services.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -464,7 +464,7 @@ static void security_dump_masked_av(stru
 	const char *tclass_name;
 	char *scontext_name = NULL;
 	char *tcontext_name = NULL;
-	char *permission_names[SEL_VEC_MAX];
+	char *permission_names[SEL_VEC_MAX] = {};
 	int index;
 	u32 length;
 	bool need_comma = false;


