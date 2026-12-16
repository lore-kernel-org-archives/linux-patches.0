Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442310;
	b=XXaiLxEGQiWkxQGy0cSbb46ZIIo38e4HG8C7YMzqCSz01dCuz5QTQ6lvuRi6SFITl318
	 2BiTBs3khTPPWtxkougHxvEMKVaPCE4vF5urRiTToheun/ROtceWlG2BppLP8VyMDorQN
	 tHtUIhh9OnD3Oq6NdApp8DQQdJx61jOL60nBcf24bBJYI31IxgI0zOhfmCz+I7jiFGYRS
	 vvVh8v3DuEQNhOMFZEQmMQD2cROrCGfcXGEeKY15cCgVqovriYiQmd/DUzu7EGk/0TQ0L
	 QH4XSLjk+VJfkVu8CxvtDLwD/9oJC9LIzMAThRIj+w0AFUntomTfJQVE/fNqoswRPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gXn1lx3aIAY/pISuGKkZGW5iLzldIapzLbnr2CVpCtw=;
	b=i2CANS+r9WjbjlsTWWoqOS5agVSprAIES+4YfPpd5WQiefA+TzYMXk/y7xPjYBGLZ2Vx
	 3hcuE/dSJ8kab9p4qUZG/clT8V03TGO+Bz5AKUi/qb7QKRe4Gn470EUcRHFVTYH+Beqv/
	 wSXeZTNPFprH3ZQP1MMRmIrw3c4xlMeBVXX/cD3w3XspG+kTJp5HrxFjuFPGZpq4gRAtM
	 ueLpV7ah1Z1ZPPNnR/8dvhnfYPJNFw3ZzHQRMfedyEOV9yYLJhxq9IxQ8e4K1kuSd72jn
	 ZwqPZftZRWFlyVrsZUIkNeCF7hfyQtiTlGHyqPoDpzAUKhqYoh7l4IFPUIeKPY1AUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ZAddH/Nv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A08606A31D;
	Wed, 16 Dec 2026 17:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZAddH/Nv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D05A1F00936;
	Wed, 16 Dec 2026 17:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442309;
	bh=gXn1lx3aIAY/pISuGKkZGW5iLzldIapzLbnr2CVpCtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZAddH/NvoX4Ct5SclmfVX1xMWaOO5Vi9irEdoChC7U+d/YKIxAQyPPj7WNPeyIwti
	 j0YOGoefkgFjxonuJcvcwXHVh3dO5dOgye5WoPSIqHnNvAQDEfkdmXpZtqjp37YcnN
	 G0YSWzRe7tp6+DUKOXGWdyLZwnxnDR35+ic3POtE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 735/747] selinux: zero-initialize permission name array in masked av dump
Date: Wed, 16 Dec 2026 15:53:25 +0100
Message-ID: <20261216145324.976444333@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -463,7 +463,7 @@ static void security_dump_masked_av(stru
 	char *tclass_name;
 	char *scontext_name = NULL;
 	char *tcontext_name = NULL;
-	char *permission_names[SEL_VEC_MAX];
+	char *permission_names[SEL_VEC_MAX] = {};
 	int index;
 	u32 length;
 	bool need_comma = false;


