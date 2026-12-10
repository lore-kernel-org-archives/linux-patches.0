Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916925;
	b=m2fS6JthmrcaTeUAB2sR/ThL2hoBhtZmudrwLMrA6oLlQpgNmS8PwCnHogw+zQ5g64+p
	 F9ItWceybBJfIiaNkYY2navMP046dZnp+mRd+X6tLvpsO3nKAq4W/ONuhXYU5LHTWFh2E
	 hLH2wmwI6ADufqmySj6Onw7TXundEdO3LU6PRxaCGq9dNISgcshhFCCZ+diSDMBtaiSlp
	 2BfDQj9e34uQKk6ErXg64Hym7W/3taM+PDgsll+uUFGECEOku+dfYeGR21f16+cXmnbe+
	 tSD5fAadPGT53885MZAajTCixc2u0N0z0ft16v7YlVmRSvMUpapupiFpNIUkcJDv+3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xEN42jB5B4lJoe4wUjP/B159AB1KynN33m/9jCuE3SM=;
	b=mT0WVI491SPSfe4K9A33fFhDRDS/Z7A6ECYW0RAW5GFiLfV3F5g50ZKheBPtdam9dUdw
	 7SS4IPGnLX5v7EJx4LxhQDuQH0nlrYn6ksvmN9GgAo457QUKkcgAZOMCxZUiz+/ejzEju
	 sHW4L3MwP6HCXr1orZ/1m++BARm/XQPiYfG8f2iscSex2QNx/3BfO6fqZUFE3DSckDYSw
	 y6/OEVuuhERzfdj8BBao/D3pjjC5wiJkr4zfOTZLUa1beirqXM7Tp3uaUpqJRQufzq8as
	 idxMsbEOdBXsVABfNekJ+if62zl6EWfdglQYBDhGiUM1VlUPEAB2EDJj8TXEdoivG6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qFIudTn3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FAB606A329;
	Thu, 10 Dec 2026 15:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qFIudTn3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6A61F0092B;
	Thu, 10 Dec 2026 15:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916924;
	bh=xEN42jB5B4lJoe4wUjP/B159AB1KynN33m/9jCuE3SM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qFIudTn3l7pw0CsqAwDMbjpOv60kByFTPcMyKNK4qYLiAO+oV4VhOERIO1/kJjUv3
	 4IIGcYjnoM28l7YphS6CZAx9vVuAB5f0nB/3y/YQueTI/79UPulp9q2KDT62uBOIOQ
	 VPKhuwqIAlSwQpsIgbc5gEuPD6iQLYITUeWHYw0M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 047/443] selinux: check MAP_SHARED_VALIDATE mappings as shared
Date: Thu, 10 Dec 2026 14:34:10 +0100
Message-ID: <20261210134021.069258465@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stephen Smalley <stephen.smalley.work@gmail.com>

[ Upstream commit beb0ae6bcd7505e2e61babe5d98a8dd3b3f03c7f ]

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
[ sashal: Replaced the upstream selinux_mmap_file_common() edit with an inline change in selinux_mmap_file(), adding a map_type local and passing it to file_map_prot_check(), since the refactor is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/selinux/hooks.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 299d7721ca9f7..6775c8e1279ab 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -3810,6 +3810,7 @@ static int selinux_mmap_addr(unsigned long addr)
 static int selinux_mmap_file(struct file *file, unsigned long reqprot,
 			     unsigned long prot, unsigned long flags)
 {
+	const unsigned long map_type = (flags & MAP_TYPE);
 	struct common_audit_data ad;
 	int rc;
 
@@ -3826,7 +3827,8 @@ static int selinux_mmap_file(struct file *file, unsigned long reqprot,
 		prot = reqprot;
 
 	return file_map_prot_check(file, prot,
-				   (flags & MAP_TYPE) == MAP_SHARED);
+				   (map_type == MAP_SHARED ||
+				    map_type == MAP_SHARED_VALIDATE));
 }
 
 static int selinux_file_mprotect(struct vm_area_struct *vma,
-- 
2.53.0



