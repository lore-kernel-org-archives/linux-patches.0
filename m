Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381191;
	b=VnBsxIOWA7qtwjio4f/lCGHbLwuhHBlE5cA6k+VoSntiy/IZy4VnBf3LLHPDE44XkYtg
	 arl5MJr5zMlBJlQNo615QuakHCKiU9rkqiGQB8Arygs5ZKASFPL/JODmg+v3WBlsV005X
	 wnUqsQaJERfiGKGBFP/VRRRfcwiW0W2x4P5Ya5SdBbJcjNkzgPjOHqSpV9Hlp6sM1MQ0o
	 dwUSptpW5w1YVUXoH3q8M4MDxTIvEdprAyDYBAkcDMcqNb4iMmloIipOfwUtnhTUcvzrF
	 sQKGOxrGqW4+/8yQngyFtRTM3m0eOjk+NWXxKDeijN1OlAFjKaFjJHwZWb6aTMprKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j/3MEJCcNZ22QRHPTZKHHcBieIarr6KtpHSuH557pU8=;
	b=u4+Z0x/PNG3+Gkqz/X0It+bCZUmw/xGwhljfWBwgI30jtyHvqAjRSronMq+yzF44ihOr
	 vF/MU3Ge4WQt2ZBWo10iuY8ZDieGe1DU4oytg0UWQIdMxUaFiQhRGNCWzHgLFqlgdVm5O
	 89duzNgnnoj+/OOyKNAfXpqokF//e/bkU668LeCZkip+JKHgLQJC6PcmMOXKoL+bgIsEi
	 PzBZc9qvKEjhJh6hgKF4Fn02xxqidLR0YJwIEAd8nByhai4bjDv+zwZji5V+AhwnS9peh
	 zK2boUzuVl5+CTZiRAHpghNSVuwHgaiyp4uG2PFAosgRIkupDdSwIdaHJmBwVnqgJ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTqKblJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39E6606A32D;
	Fri,  4 Dec 2026 10:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTqKblJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30AB21F000CE;
	Fri,  4 Dec 2026 10:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381190;
	bh=j/3MEJCcNZ22QRHPTZKHHcBieIarr6KtpHSuH557pU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yTqKblJvPiDb2R3QwPICJH7onUzgLb+l12yZ/qlnWXnnljfqMTZ6EWzANrWmu8yA4
	 IK6Ck3jaEWdsDzF6akqViWSeITMKgO1+UpbZnp/MIdaFgWptbYSPnPubqb1xYRpVAI
	 50JVnezz91YqIcLl9PF/89dLsftuvPe9OrVqRPm0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 598/742] selinux: check MAP_SHARED_VALIDATE mappings as shared
Date: Fri,  4 Dec 2026 19:07:42 +0900
Message-ID: <20261204100651.006109899@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stephen Smalley <stephen.smalley.work@gmail.com>

commit beb0ae6bcd7505e2e61babe5d98a8dd3b3f03c7f upstream.

selinux_mmap_file() only recognizes MAP_SHARED as a shared mapping,
but MAP_SHARED_VALIDATE is also a shared mapping type. The mmap flags
reach this hook before the mm code processes the mapping type.

Consequently, a writable MAP_SHARED_VALIDATE mapping was failing to
check the file write permission at mmap time, and a writable
executable file mapping was wrongly checking process execmem
permission as if it were private.

Cc: stable@vger.kernel.org
Link: https://github.com/SELinuxProject/selinux-kernel/issues/78
Fixes: 1c9725974074 ("mm: introduce MAP_SHARED_VALIDATE, a mechanism to safely define new mmap flags")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -4173,8 +4173,11 @@ static int selinux_mmap_file(struct file
 			     unsigned long reqprot __always_unused,
 			     unsigned long prot, unsigned long flags)
 {
+	const unsigned long map_type = (flags & MAP_TYPE);
+
 	return selinux_mmap_file_common(file, prot,
-					(flags & MAP_TYPE) == MAP_SHARED,
+					(map_type == MAP_SHARED ||
+					 map_type == MAP_SHARED_VALIDATE),
 					false);
 }
 


