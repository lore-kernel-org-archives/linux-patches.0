Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383343;
	b=4Pzw5792mOCkeNRgxW4oChZDdFO1/iy0PzlImqpjfS2gScfSFiUdsbpfDTdCHETqA70k
	 PB270iuLnmuEU92W891z8k+LwnjNj2l/axujb78yBoKicCEPw9JhPk8Xp60HPgFw+yrZx
	 UmqgC6Jpih/ODmVvhPIfxX+FzYBEFFEoO3cBfcawdq5xxTfK1a+JoiQ37timZui6avxSh
	 zq+7223mqt6WZqJboNtKwvEi4r5Br+/XoyC9FDzWg12XagEDsDSmLW5ZZ4tAj8ryMwoGF
	 uKlhh+vItTyyFD650KaPRxdU3JxzygYDpzrLsUWsLH9etHvFh0+9+cdS9Qu5bAgv9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SMDiQzQNPATlgNPsF5efyXnLj/RI5wHsxnI7ihgj4x8=;
	b=GBk+A8lfzqpDl/7ZFjvc4gK3MFh29vPwXCyF9MpNiWaafIIUUS1BmO5TS8Md4kQIaGdj
	 zWZNS9CY+gwSrEIDKaZh6h+cZsINCamRcDyehlH8baFc+qPe0vx34GDPQHsfp5LaQUyLj
	 fIw5TIy/ABW+dgm6ks3anzOLfd7vdS46lcd3/0ZCDIDTeLk/lWy4TpBjgsuH2sIFzbzoU
	 DGmTDw+cZO0xWItQoN3QAhDSX9MJ+aSfATw3qmXhqtiIkiNDRh9jOXkYFxhuPuX5z7ytm
	 4dj7q7Ykk5Tl8Bp0hqZXQ8lu8hHVzT9ZRQp4QAMZFxA0C+J5YjB6o50TFr8gTd6URLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fIzknTHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EBF606A322;
	Fri,  4 Dec 2026 11:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fIzknTHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4140C1F000C2;
	Fri,  4 Dec 2026 11:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383343;
	bh=SMDiQzQNPATlgNPsF5efyXnLj/RI5wHsxnI7ihgj4x8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fIzknTHFnaHfN7FwPR71WPK3k5cFH+FbB8gfSGvcllSVDiPf+Ot5OZZ72QNmgzbCf
	 fDAjCDRcq3l27m9M9up8xxlcBGZ7Li+JOhuJFIlCl6wCQbPy9U4jNGVPtOtfv3n/K5
	 rMDwGeE4fUhm95lEpH9leY8pBqvBOpO8h714xqFQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 187/555] s390/cert_store: Initialize ism array in query_diag320_subcodes()
Date: Fri,  4 Dec 2026 19:03:50 +0900
Message-ID: <20261204100615.291644350@linuxfoundation.org>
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

[ Upstream commit 2c1f57bce05244165f406e45982bbcd036071d3b ]

The Installed Subcode Block returned by DIAG 320 subcode 0 may be smaller
than the ism array. Initialize it to avoid copying uninitialized data to
the debug area.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 1048428c15b1e..d91f1d21e3795 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -663,7 +663,7 @@ static int add_certificates_to_keyring(struct vcssb *vcssb, struct key *keyring)
  */
 static int query_diag320_subcodes(void)
 {
-	unsigned long ism[ISM_LEN_DWORDS];
+	unsigned long ism[ISM_LEN_DWORDS] = {};
 	int rc;
 
 	rc = diag320(0, ism);
-- 
2.53.0



