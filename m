Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442307;
	b=gmE/72uagZqwJeB2XPx5dbsEutQsPPJ97p4PJoQug0v97O4Ki5OKokLJn+WKz4RNdUmF
	 9LhfIyZQA5GV87DJwau79Quh6NatIzX2FXJSBfnzR79CpRiu3Sblnj6XntLYpAKCrh+MU
	 50/p+zENEP9xDrmZCP8fbYMg049FZ7IqAUDp66y9y8GDUi9a9ce1RAknuA/v1QO/BQLOR
	 6Ga4d4jeqQtuubBxXbvEsSm82gLiTOGCpAmh6PAVB5y6xh19aFhQP5X6hE9hkFMK3CN1M
	 TeFizNBYAeOMgUmWFthq7Q3Ki+lVTOOiUmukJzYFqWCsl9T73oOTTGXtzILGG/qFTaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/MT27+hLAUHKLQ+tDG8s1zE80hsceiWQ4av3Rtu0JQY=;
	b=pIT52T6dvgrCzaxUPBc05f7JEWDtmyYvAEG8hGnAlOeHslZ2VzSpzYd0rqQWYYDiDCt+
	 i0ElE/WY5kVdHTNBEvkE8jj5y3LEdg96MR5jBlsnbnuSL3wDtqueaCx9r0eZ3UaIJTuG7
	 uu7+CYV36uTYR0X6BizFlepU86lkjk0r8nuYVoF4yA8L8loa83Pbhkm1TA82DXKHOMWHh
	 /JRB0sGFEGoU3hK7jD8znOt8gE/WzBYqsDpLemH7C/+cQyTEIAkK900BztL7xZRCDz0Ig
	 fBSqGBlyyglwXZ1LuS6kmaXKHUK62r4ofjUC0TQNYvdNlMsfiwUbEg+O8ElFF7OjXZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FbRNyvZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237BB606A31D;
	Wed, 16 Dec 2026 17:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FbRNyvZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE821F00936;
	Wed, 16 Dec 2026 17:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442307;
	bh=/MT27+hLAUHKLQ+tDG8s1zE80hsceiWQ4av3Rtu0JQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FbRNyvZnLFSxs7Tm9TxrgvrR18qTKImqDwPL9fBvthShTXtrpxZQqeCuwQ9YOr0qY
	 VaoRIqX3N8eOCryT+U5Frq1wNaFh1Lb0AJiUxX7WbXHrXSeqyImeC8VH42GS+n+VzA
	 W4xgac6g49fuboTrfmcAzmlmJAOsxPjj7xjVr758=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 734/747] selinux: restore the context string on -ESTALE retry
Date: Wed, 16 Dec 2026 15:53:24 +0100
Message-ID: <20261216145324.952392754@linuxfoundation.org>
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
@@ -1566,6 +1566,8 @@ retry:
 			context.str = NULL;
 		}
 		context_destroy(&context);
+		/* string_to_context_struct() mutated scontext2, restore it */
+		memcpy(scontext2, scontext, scontext_len);
 		goto retry;
 	}
 	context_destroy(&context);


