Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386214;
	b=wXKihmPFIDXXThVTLFnJUFTYZP3hrX691/cUa9QqwGcoAKMeezHgDmNVhCGvUX9S4Gb9
	 Ym5UVG8Qiz3qSeP9ZQtcmHzxMPJRFAan4630t9CfDsHG/iQxmYqn5mfrYa0Ag3xNO63CB
	 i30bBSUvm9J3mJhK5uuZHr5S8sgIh4qnUrLU+F8ATduhd6VmtzMqvlcQv8vqLPDYSw07F
	 FphGpldEAbp0a1lF69mUP9vrcXdEk5uFeCBhPcj9c5IMRNZq6YeiTV7hHSr3w8AMuiMnP
	 99hRlPvXKVlzMw3/RhfzEx0XiL+ecFBriqVvWdlTlQ7vnYiqNoQd6/SomJSnHqJEBWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tgS6iG03DSON/o6afKafMVP4cn9NPyFtuJwQICw1LCg=;
	b=GYZMjwdjoXSSXBD19M3BIYxNp4p+H/MHIZAsTUz0iousrTmedjQ748+Ic+h0zDxTkHG6
	 aoAs0aFuRT/FvHtavc/kA3lhddxlJQmLQA9Bufm8fdXkjL/Hxkh7ZEhKjbvNGLLSCRw6H
	 /5VS9/Ny/WrVVPIfFSoFdH1kWvpaCQpm5knf31eyYsCVUgWsIj/2xpX36O0GB/I+ckHI8
	 y2MMvS5f7XRGT0zi/iKNsSsnlLJ9XUsYgbLc+OTYMsderBqoFRjeKa8ogeuvP9McRlSSZ
	 6atRGyNxwHQk3Y6VJJFOysecSavSiRg6OZ6bp49uPkqWIqdmfnyFfvCRpDEM+uXvY3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z5jhlXF5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D473606A330;
	Fri,  4 Dec 2026 12:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z5jhlXF5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4C21F00897;
	Fri,  4 Dec 2026 12:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386213;
	bh=tgS6iG03DSON/o6afKafMVP4cn9NPyFtuJwQICw1LCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z5jhlXF5rdN/IZ72m9cc1nRZfvx6dBI7vzopNYhijMaMTcsQ3BvEdYwjR3vlaIf+G
	 lCbgpoH5iO9XRmjSz4HsFqQBZIDAAIMSfZd+ZhpEAcH0PuLRuwh/sNuBKovB8FezyM
	 uLmaWlku4MXb87A9ZcMmmsRrFNhCd9pzZBfr6hJA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0873/1167] s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
Date: Fri,  4 Dec 2026 19:05:00 +0900
Message-ID: <20261204100724.892301213@linuxfoundation.org>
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
index 096ba3706893e..ae5510780f9bf 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -715,6 +715,7 @@ static int fill_cs_keyring(void)
 	if (rc)
 		goto cleanup_cs_keyring;
 
+	key_put(cs_keyring);
 	goto out;
 
 cleanup_cs_keyring:
-- 
2.53.0



