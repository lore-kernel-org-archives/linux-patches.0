Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386734;
	b=XInTlFM/Uq50rys4g2yvy3RR92LwYFY3X/AEoj8Uy6Mp35RO1DPxv83BKW5KrQ36hefc
	 AvL1fcD6oCAqJRvSWyqpr+FAk/1nvRvxn0cQ5pgarsrOSu/Rzse99ZI7knodKPtTAcuQQ
	 DbVNRPLJdZ55QkeS9qi15UWyLoYRHFylOKTnA/2kRRapZspLFUjZu7JEtm6BmH5DrBf4K
	 l201jbvP+pQh7lwz6ANNFv3smlmmt/vB0yNFV22xYviSz/wwIfGvrr6jPlIBUJ7F+MRVC
	 4xOaVVFeykKBxjPsJntnohEgct6EJJN47mtQ/tUtnkKex0WFG5G+BbijNDeS6LPmMYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FQEn0LMsEgycNQxZoYuMBgxNEQQ08tMcMG99QxLKPZk=;
	b=blvMywO9gjlIrOdbO4r+whCRtyu3UwYO9IljP0Aw+ueap59XIvyAQ9XmIEumPcZBIv3y
	 RHEahC7Pb09FFtIHi0EKZ88oeOpXH0CK6aSo1cyTYTLUn995x4cjZQZ+zHSGeQR1xpbhk
	 J3VQAA8Ka3HYp7WmKA2sZPr7L+32z3voYF0UE+iItpmcg7SzSdAaBLvyDOYTdW1/dkdRR
	 pwcWM/qiNEQO2EDsj2d8JwKTLbW2Zke7aO7v98L8T0ZckjAIYTgUp+aqj+4hGI7aYj5pQ
	 5cUs0ZWVO2ShTV2Z/6xGLZ0GZheDJBF2FW/q0qLHYdazwPPXyxY54hkPgb5Jm0qTM8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i2rdN+2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F015606A322;
	Fri,  4 Dec 2026 12:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i2rdN+2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23981F000C2;
	Fri,  4 Dec 2026 12:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386734;
	bh=FQEn0LMsEgycNQxZoYuMBgxNEQQ08tMcMG99QxLKPZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2rdN+2dx3bnM0yrDsLpKxd31TvLOsgsEUCG+5aoKIriAANMC+rlgMQLXg4bdLKIR
	 pQcNX+keCBJhXGWJ0o8PBGOQwH2Y9rZysv+sHw1b1aHk3Vp9kvMf/Q2tt9HlEV+eUM
	 a6YlRNyEvJehOLUeKfPZW2qkYuBEfG9bGm2f5LQg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.6 1091/1167] selinux: check MAP_SHARED_VALIDATE mappings as shared
Date: Fri,  4 Dec 2026 19:08:38 +0900
Message-ID: <20261204100730.608141824@linuxfoundation.org>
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
@@ -3991,8 +3991,11 @@ static int selinux_mmap_file(struct file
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
 


