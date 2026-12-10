Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911317;
	b=vts1OoWCBewu0Dw4BGCD1OQtNsWMNYEQPwk4LoUA4odRblPaEbgbEIGApiJcVLDOxzmU
	 lodezjVmHaEKOJb/dVWeq8zu0pERAFxejkgtogHz1uE32kItZ7uqgzYZLhnpyUiTNFcVN
	 YHzKag7wAVmzrFBhOmyQWgeI5S19FpJraLiwbPVg8jdff7kgG2Kd9JigiHduz4NdCDa7S
	 LcH5KsFNR2tZ/kFf8RaXQ6ZAecz+zndT2lOAt1cKnCXroBL2UC0bCItjxuGiOeZNjYY27
	 H8i89OtBTEVvamwkw4VKPAc0ZAhvmXOHZgROZBRiLmA1C4RZ1pRGGd6HXOJ32keWEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/WbBZD709nmI5eikqKMamoBgDSPk8bj2WfjWQ+H7jY=;
	b=TRr1ew7kNrQoDoKrpSSWRBX3DYdCkFVvUvlkHg35vm8+MS8nDh9mTK0rKwokIuWHVe8J
	 K4x7gnhhB5rpLvTRQZRUusKpc12sX/bUM6+X0hVAXPo2WhhRVYSqD0/LpRNZWOo9gCFyp
	 JG2x2SUvlYQ0lsadoC+TBcwnGv2HRmdErcgJP6wiwxQhGiSJ8mQ2JfMvGymV+DV/lR6l6
	 F1GtpaOeEowuJfY9KPzb7+muzBwFqcDGnj0Fyd/9gDqlijvO+79J09xykLjw85eYGbHEh
	 P02uHraCJ+WrjAY+H36bNbny4Ky+/39hFRcPWtNUGuKsTbLTaUxqsthXGQ34bBUasgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=is+plEL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50611606A31A;
	Thu, 10 Dec 2026 14:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=is+plEL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00E81F0092B;
	Thu, 10 Dec 2026 14:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911317;
	bh=t/WbBZD709nmI5eikqKMamoBgDSPk8bj2WfjWQ+H7jY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=is+plEL26BeJuM6Lwfer7VRQ/a0AvZRjY/wqEhTDFJudJ2ZTSO9i8j+nDweFOrPr8
	 e3qNrWjYvwr7rMVq1qj0TMvR5/LgDtW4aLA1nAucAMW3mjc3+nxZNty5lA7uieCxFb
	 uuulPI3hQONW3ybT19qELeZLaWO1Ra5gH6OS31wo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kamalesh Babulal <kamalesh.babulal@oracle.com>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 424/509] kho: docs: fix scratch_phys debugfs cross-reference
Date: Thu, 10 Dec 2026 14:39:31 +0100
Message-ID: <20261210134034.618161950@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Kamalesh Babulal <kamalesh.babulal@oracle.com>

[ Upstream commit dc645f2db7539352404525dd1b80236520fb39eb ]

The scratch_phys documentation incorrectly tells users to use it
together with scratch_phys. It should refer to scratch_len, which
provides the length of each scratch region.

Signed-off-by: Kamalesh Babulal <kamalesh.babulal@oracle.com>
Link: https://patch.msgid.link/20260909103001.2423403-1-kamalesh.babulal@oracle.com
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Stable-dep-of: 0e88c65680e2 ("kho: don't release incoming bootmem areas when kho_init() fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/admin-guide/mm/kho.rst |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -104,7 +104,7 @@ stabilized.
 
 ``/sys/kernel/debug/kho/out/scratch_phys``
     Physical locations of KHO scratch regions. Kexec user space tools
-    can use this file in conjunction to scratch_phys to determine where
+    can use this file in conjunction to scratch_len to determine where
     it should place its payload images.
 
 ``/sys/kernel/debug/kho/out/sub_fdts/``


