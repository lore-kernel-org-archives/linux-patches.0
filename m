Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436337;
	b=4OEYcfyOcPQpXftZTQ7/xDI8MqyNgKojxq87zJo4GFgwq3T0AVLkj2AzyQpmQFtUS8bd
	 qw8JOZ+6glpUmewLsUB4aVC+nBlep25tx9+yHNyRw0dhcz2Ou1VTr8q6xUTS9P+JaHG62
	 Q8bcn5vEi6M0tBKub8taEPTg5+8jC4wHcmB+EIdVAFWtfQV+2YGWlXnVri2Akn3suzyi8
	 0zdpVgG4dUBHDJpClWAGkPaRdn39xBal/9Z+b+x0dWE0Q3Ex3nfU5Yd4H65W6CQef0vzt
	 BMegFWuCla1N0tFYfQtlHu7FGHX/n9HcskeLCxEuzCobcu14u98+oepc3at6anroQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FGBO4mcIXsKa8QxDdHvGnSqhrCM/pQuTpe5JRgm3r9g=;
	b=JI4x8nraRDqfh7pheEv0OLO3kH/6NO411iZOKo0R4iY4KqEaUfgJg+k95WO2raHwf27Q
	 jDwe7wX9S0W0h0kr0RIdvkhgL5VRwm6/4elPNiRT17IGxvIDjatTCjCzjEV/wzFbN4SR4
	 Pww+lBL/2HhliZtPjFPiOfx20XA8PzrjClvr6IFRC193p24SIs4qgr/+zHtH7uA2cUpYi
	 cyynUI/hRfEhVKSxm1/NPMvivBnhKqIzFuqvW3m/9iJwxjjnY/souMsUx6jJakxxrPpDS
	 N70YYh1XehWxscYqpc0aVsA0G7tMMbx0SNzwlskLunGPJDecVJ53P9fufNgBSE1AMfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eQ6/pyI3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F202606A31D;
	Wed, 16 Dec 2026 15:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eQ6/pyI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28B61F00936;
	Wed, 16 Dec 2026 15:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436337;
	bh=FGBO4mcIXsKa8QxDdHvGnSqhrCM/pQuTpe5JRgm3r9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eQ6/pyI3OSrwRk2igezeKYTV7Ywua7UJNrSoVbI/E8CzDChtFrD0o4/2oO5dcVojV
	 DnK5QE2CWfNE7t0MZFxnr8LyQd7MUxszc8jKKYjqGkbmYb742BeH87UHEIv6u1hxXs
	 f3/uPlH6t/uIV1vm1HYDCI9Pdgi8/Dn3TzJvjq7M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 1019/1124] selinux: restore the context string on -ESTALE retry
Date: Wed, 16 Dec 2026 15:52:40 +0100
Message-ID: <20261216145408.285638871@linuxfoundation.org>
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
@@ -1614,6 +1614,8 @@ retry:
 			context.str = NULL;
 		}
 		context_destroy(&context);
+		/* string_to_context_struct() mutated scontext2, restore it */
+		memcpy(scontext2, scontext, scontext_len);
 		goto retry;
 	}
 	context_destroy(&context);


