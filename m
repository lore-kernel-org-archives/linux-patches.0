Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383386;
	b=iPgvEbE0pMtFoayGrMdqC7h6cRS8oXA3tTrE/gvk/1G9N5YifgWq3z/YS7HP8nNYYXtU
	 A2HdA+WAwfHrv6SCawN2ynRG3Od3f8eoQawZvTr1VXaBNEdpUplKH6jaW/srwQN8DkCU2
	 0s2NLLE9U5yHFyEaUsSXq2Oal63BQ+hK5kE9W72OAv71iwG7FDsz+muihbaAAc1+/HZdC
	 2zlUsHsL4C5P0XY2RRvJz0TvjOxOBJMyXbAN0D7665mA/HXcDjghHPIYogh/m3+srlstE
	 DTXAI2rrqNbphALmKWKzI0KlCwYjqNKYs6VjmQPzOqff1ehRYbw/dwNLJIXVDuW1X/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=90qekRTBkUvvUs2p2LCMSjtOqR4Uv6dl5Nftu8B4OPY=;
	b=hMiy309I+GFUspnWJzrQ5pDKyKhPa7QIatsSF3F0Zl4VFC+3d0PYwVy33BK+yLGZXKDj
	 jUObiSlYUCkbIvHCbIAdLYgs5qP2O32vZI1Vv2n9aZ4kSypzCyf/SFm9YgUTm05v5xMNF
	 IzgLbtHiZA53wmQv0WaQJE4L+cEDMn6MwVSQ7DYZKZmKpnoevA+1FjI2qQUnhTHWvf3My
	 83BMWVU+Lad+il43H1cu4JXfhpuYEYSaK+pBemOfXB+pdAUz838lb8hJp1ZkSCB7OzRcD
	 mpsmFYyz2sNj7yYMS5BcmfOTWlYvlK/DDa0zD4nsYXcc+WTqAuoBz8m8ygj8ubIJn0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nMEwz7q3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A2E606A334;
	Fri,  4 Dec 2026 11:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nMEwz7q3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292E51F00933;
	Fri,  4 Dec 2026 11:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383386;
	bh=90qekRTBkUvvUs2p2LCMSjtOqR4Uv6dl5Nftu8B4OPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nMEwz7q375ni1/rM05ZnVftdMFvqRhPe/SgD2bvZeeMOi3Ifz0M3CbXmtYQjfqefn
	 iI2ZNVCN4ZJqaafl34WCO1PCKXzFmXlqkKijmY4sz9e4FT22yp3rAmS4s36filVitu
	 cFeKo8tbY4KK6DahUfkw1tZtD6qRbCXZqhLNG5rA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 178/555] s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
Date: Fri,  4 Dec 2026 19:03:41 +0900
Message-ID: <20261204100614.968694888@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit f992716c4c767a89b6be32e24ee6e4e41ad99da4 ]

create_cs_keyring() returns cs_keyring with a reference held. On the
success path fill_cs_keyring() never drops it, leaking the reference.
The keyring is kept alive by its link to the session keyring.

Drop the reference after add_certificates_to_keyring() returns.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 4b54e57ad5e42..f8e41c488eedd 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -716,6 +716,7 @@ static int fill_cs_keyring(void)
 	if (rc)
 		goto cleanup_cs_keyring;
 
+	key_put(cs_keyring);
 	goto out;
 
 cleanup_cs_keyring:
-- 
2.53.0



