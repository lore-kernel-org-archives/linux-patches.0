Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445686;
	b=GGxX9RxqkHg+F+HhuRm2GXTGetnMsbgwJXON/WHE97+8AoHl/Ka8AQIK2Er0cUMLMKDF
	 qA3732Oqqz/0Jn3gIzFhN5NwciEc/zUyEwL0QFC0k+vMSZvCxPOkgBVzkvVqofJm7vIF1
	 wpUEZU3uBwy+QKaCsDFCDXSUOYgdZSKXfjh/SdCJfNhahv1himF+vEhwWq7q5fUXCCol5
	 oElyqd0g4Cy6Nt+idUFJNQKlBFpqeoAp5zOmCDELP/sbtw8vZnkfGm6LQUDeLfcTEngOz
	 I3ZEbNKQuwNKbLfmO9KpwmttCn67lWW4J9uFLNQf+CaYcjdKlxQfknr3sRzvaWsVb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bEJLvdqaycyUw3BwnSkwCZ6DNnpsNxq7eDi6AR1kqvA=;
	b=u7yLR3JHpkz1vnUEFWuodeRD/ydLdnJ2S3WDZTnxMmc9JNbwkNabyRjN+bchfp9AaWgM
	 CI1il26IiMZk7j1c4rXpvFm+r7lwblL3YoqSmbFWMXfmG/IfLtIz/np7AB6zZWlDZMWMM
	 irh3LQ/mJOrOFD6ihuGvBA4v2cpGzVbgEJP8rFBcAvFWftbHZQOsxzZHrpGK2txSDf2Co
	 gJjbQI1YVKt2mJTs1596M7RtBXUXNj3o19i1T5eMyh9o8cAuWlXbbMAvUVMRjcO+fpDOi
	 9sDd+qKfPtd4WkuGKWXZda6i49IwqyPKVhyYQFrJUB0/K5CRFtrwEKzLQ+8g+q1Zg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bMnJUNGX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2738606A322;
	Wed, 16 Dec 2026 18:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bMnJUNGX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B3E1F00936;
	Wed, 16 Dec 2026 18:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445685;
	bh=bEJLvdqaycyUw3BwnSkwCZ6DNnpsNxq7eDi6AR1kqvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bMnJUNGX6OABNnFOCbXxQ8cbaSMpqCjTRtynVnxv7VPCZdvCpurdqB9ZQrCgVh35c
	 L0ZPh9a8j0Ikk4nPv7L6ROoqqCyQBD9QYAxB/Y4SVEbaXiNJPT7ws9hjZ8ISfqxr/g
	 0mYPYBycxla1uVwyE34EeQTn5zBsrb7TgL7poE3I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.1 533/540] selinux: restore the context string on -ESTALE retry
Date: Wed, 16 Dec 2026 15:53:10 +0100
Message-ID: <20261216145300.892854784@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Göttsche <cgzones@googlemail.com>

commit ba99bb497c067d195a385f8d42e2db981776ca23 upstream.

security_context_to_sid_core() retries the conversion when
sidtab_context_to_sid() returns -ESTALE because a policy reload froze
the sidtab in the meantime.  The retry passes scontext2 to
string_to_context_struct() again, but that function mutates its input:
it replaces the ':' separators with NUL bytes while parsing.  On the
second pass the user field is followed by a NUL instead of a ':', so the
parse fails with -EINVAL for any context, including a perfectly valid
one.

Without force this makes the caller see -EINVAL for a valid context.
With force the (pristine) saved copy gets stored as an uninterpreted,
unmapped context, so a valid context is treated as unlabeled until the
next policy reload.

Restore scontext2 from the caller's buffer before retrying, as
services_convert_context() already does for the same reason.  The
buffer was allocated by kmemdup_nul() with scontext_len + 1 bytes and
the parser never writes past the terminating NUL, so copying
scontext_len bytes restores it exactly.

Cc: stable@vger.kernel.org
Fixes: 9ad6e9cb39c6 ("selinux: fix race between old and new sidtab")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/ss/services.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -1580,6 +1580,8 @@ retry:
 			context.str = NULL;
 		}
 		context_destroy(&context);
+		/* string_to_context_struct() mutated scontext2, restore it */
+		memcpy(scontext2, scontext, scontext_len);
 		goto retry;
 	}
 	context_destroy(&context);


