Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439880;
	b=wH3P6r/63MnMkvAiuLGvdV2DFmYsaP0rhpsub+HfE3hHyft+Y0ORbfgTAbuFRLBDB6Gr
	 fa4ZXP4YDtOmUzqgPkI7mJvvBXy+uwcapACen/V0XJlKfGT3nsg636/zQoYpbcld/M600
	 WwF7TG3YZZ5YAHf3HClteeNCOrceDkX4UV3oPmKbG7rtBa9eQl05C7GtKcAAPS1GAdXjK
	 +kAxzpz3pm9fxXrIt4tr3JX42grj09oqrOMwFVbbZ66DtwMHgl7gQkiIWOhTUtOUUJUqj
	 sfcyJS9p+lmzATTEAtkGwXTCkvGOtgXLW3VVC4Qt5SqcXQzzl2H7Xojaj9PvtWa0F8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lgthGKqHN5lFBExp4avolK6GFFsR6imp4CXUrribiHE=;
	b=FzIQS1LxhTM5ApR9qd+b9+7+g5vWDoS3EJUiONnv1njov2nDxwjTsZjx3zsIh2IKSrTp
	 jweP3KbqElcLxvelkkmTWgqu1YToiwZMnFAo9Su5Spo+hJXjiBkjAuqN+0zgqHVeWy9H7
	 7nYfx7o6s85v0vT/DnGxvfRS0ojsLMCp4E2rYXWYyW8ObhfUM7S+G2HWhZAF9q5E7cKL4
	 3VSauDkI6oru0FRtmXZd2/W+8bIXdmYWPQFTlGqEGTRru92Z10QcHl56O410xIDBs7TZK
	 YgSD/b231EON0CNmIgwYnO2irhqk7VoN/yXkrW4W/+RJjiXohXeydQVTbAziEhr6ZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XH8yZAo3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C3E606A322;
	Wed, 16 Dec 2026 16:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XH8yZAo3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2F31F01562;
	Wed, 16 Dec 2026 16:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439880;
	bh=lgthGKqHN5lFBExp4avolK6GFFsR6imp4CXUrribiHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XH8yZAo3s/Tvbis/fL6UFvK6C2jAh5r893Ks/478YNiPhe2N2B75Bl4+WT4+cdi2q
	 I3M0HpOhWywvxaLZy4ngWZUQB8YfOplJT059QJ2tRjkXj4g+3FW6Gvy03v0RfRkvVJ
	 yFrYSRSLMkInf1O27S0ltNdwZFaaEP5QBw0iBGkQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 855/986] selinux: restore the context string on -ESTALE retry
Date: Wed, 16 Dec 2026 15:51:54 +0100
Message-ID: <20261216145349.421549360@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1611,6 +1611,8 @@ retry:
 			context.str = NULL;
 		}
 		context_destroy(&context);
+		/* string_to_context_struct() mutated scontext2, restore it */
+		memcpy(scontext2, scontext, scontext_len);
 		goto retry;
 	}
 	context_destroy(&context);


