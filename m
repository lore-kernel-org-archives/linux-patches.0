Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444097;
	b=hjac7X9BFtDKgwUMmAT1c2nKckyedc/qtTUxBezRQD30+y/RYXsDHOMXMO2uYrlL+YmK
	 wuAIdWKKYfrZihAhOr85VDeM//cmyGiy0R3Kahu/KYSbZN9SAvLNzrnL8KHH3KJ1pAtl9
	 I1dNKA7ljE3PNbju/TmOYDbeJai6YIIDG/ixNCOSfAuTFmnmNUU4eNsbDvFGY/hc1CW3a
	 ndcNrsK6/0G0mi3tTc/1KOPIUb24uY69XPKhjj6lb0aHDATmQ57mPnSV061ekKQSUBQa/
	 pnlvoWIuQtYWKizKbL74MJgdn9/sy0RapHmWUSmAh9ZyonjuOeJEjHmiXzaIxql0WNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hQAKrYHIrio8W4ahurpdKnb0RwsWtOlllDXATeiFqkQ=;
	b=BrDvF6NvwAW1vU+y9Sah+paVQkR6NK4BFhtscfLfZt5Aw6XwsT/urTzZn/565csBCi59
	 r55CQynMdsmDNuDxKnfU8cDnc3zzfkcB8WDClXy0jAoVR7o6EMV02Iw+snMjgzuHjX6Hj
	 leDHFEbjrU+1UV8y/yPGNIxIeQDBLu+1YJ98RFRzEQTU4vBZ9LaO3GEHG6rUpzgTKWhfA
	 C9aiUutNF5V6yFC4gLljKteDdTnRJNWXo9V7KBZ9aDN2Eyfabx0iMbympS7AbQqRR1poq
	 cowm5sHjTNuREdgRtboG7FLHnvmeMJGjF//e76pHqHZuEhHmoGES2H1VOtWRGfm0utQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vMKPFBPD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D62606A320;
	Wed, 16 Dec 2026 18:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vMKPFBPD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98D5F1F01562;
	Wed, 16 Dec 2026 18:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444097;
	bh=hQAKrYHIrio8W4ahurpdKnb0RwsWtOlllDXATeiFqkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vMKPFBPDDP9uD0Dua9vNsyk++HvNvy3Mu/P6QEQn+cpImU50+Mxw8cKXlK4SRVkst
	 F/wfYvD4ewxsqjzzMFZSPUXCHly8o6NHesGzVjWahd/38qFZOCAnqpoKucBQz5Sxsx
	 Em47ohSd67qYBQwW2EaaF8JEd5qfyKBf8JhpjXe8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.6 621/631] selinux: restore the context string on -ESTALE retry
Date: Wed, 16 Dec 2026 15:53:17 +0100
Message-ID: <20261216145310.789707970@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1558,6 +1558,8 @@ retry:
 			context.str = NULL;
 		}
 		context_destroy(&context);
+		/* string_to_context_struct() mutated scontext2, restore it */
+		memcpy(scontext2, scontext, scontext_len);
 		goto retry;
 	}
 	context_destroy(&context);


