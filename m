Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384005;
	b=xdo5U0NjY+19UFAi8J1oD+FxksUd/YZw+J1idUsKkdbFkyWp/9Zmj1U3iJxOHtfa9XBJ
	 jsz3kCrhh9owuZQQ1qYI7eEVaAtHyiDGtp8S3c98V6tvXUNBeBr4/aUqz+q0lyF3RqisP
	 3dBOW/ZIhRNX+iP0yJYU0oAraN2Ma6mZO6zrGAsVqxLeJjUtDn1Dcku48MJf+ib2XY1fB
	 ScJQDo83O6IRKdubUkOXoCCh0UbBBOuoPSBbl+Hbe/bQ8K3n5sauC9qRwttY43EGlh8Yf
	 EqRjdgZjinvW4PhfzpBO07inCwXskXPCbR/PynE8TwU08DkeJs1mXtLokXwncypFyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DUVLlndADiKWAHRo+MRW+y2jDAl/zRlR+UYPDg82fHo=;
	b=HdSbGCYDtaMTakM/gmJxPQXPrGc1XnTgVPQEw8dqcBwfeowsbUZSdbD/h2Xxos6LWJA9
	 4YF4tV7Rvk4oP1vysHkO4JXMDy3cvOeEIzzuOj4NG+5ibYUZ2tmxHQm1NFD8eT4YUMvZr
	 OgvwhFfpwJ+ErwkoOvshnb89FT/+JAICQ3z6lBL8yBm22Zd7IipxjMI9EaggqeuqNoXgx
	 fK1k0FdkgV59Bm9Id4407S3kZSovuIfk3bbrwoqMJEV9aLt+Ohv1z6ZQxDBLFA+HlnWw2
	 Jejs8Vv4XFIOc7Wa3cR3Y+aNNrM0z2awjRd0ZPW8pRPgfKpcB7PgBtGXQxGtuJT1Qpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sPmDhVOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406DB606A322;
	Fri,  4 Dec 2026 11:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sPmDhVOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B396F1F000C2;
	Fri,  4 Dec 2026 11:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384005;
	bh=DUVLlndADiKWAHRo+MRW+y2jDAl/zRlR+UYPDg82fHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sPmDhVOsJpGrc2/QoNik4p3ipc+Ovb4PtswYAP+1TjUtA2k/Ufm+NLvx71PK9lvHr
	 wxG1sdhmBkxah+gxaN5N+1tzU6p5DhUIOi//UfGA7TEQVENx8A1X/sL4cR65LaH6pN
	 HORrfkjpU3T6rJFYEYkBb04mEDVxrm92ZVjMBGss=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 453/555] selinux: check MAP_SHARED_VALIDATE mappings as shared
Date: Fri,  4 Dec 2026 19:08:16 +0900
Message-ID: <20261204100626.681983998@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4006,8 +4006,11 @@ static int selinux_mmap_file(struct file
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
 


