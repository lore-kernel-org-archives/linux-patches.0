Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386219;
	b=2oumuzLABmalwu6xdupGO425It6IMb2vruPNsT0S+96X/yxguDePMgtUXdc1M8oWsJiE
	 Rl1d2fV+FgaMINIgBI7J1o/oUzUDaN/LE1s0+fXgBfExISwohbgPvqehT647viIXCx5Mb
	 L+uTFC9cZmnuSOcWtyF1tZfn/Owa/QwVtZIIhz/ejGdcEfmIzXda5F/20rhnAZl0kivA2
	 PrXaXsbwRlBSrJAvbOvUIn2eaDpAPK3pZaz7hOMEHJHs+fgtE/P1IogXBdfCvB4hLJ4GW
	 Ahp68fbFA2bFX1JE0/FwztMSOrCZyte9juOQ/3KM0FpftuPIyuN/uR7q+A8X7Xkm9lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GGZ+EjXA9Ac2G+t5xcC1QjLteTjLigBC1wdTy53kVgo=;
	b=FSjdR5rbEoiQfs4X5k/lZWmMsHf3Nam4syZTMXGCvDdxsoXrr9iXq0xrVLjSfO1vGiT7
	 zAjSk0wd4Px2NixGRFlf8Ri8GsThRxc7X8KjbkfmSD4nmkYyFqCifeKBfPfxNOgepHFON
	 W27XMHFq4zwQiNCJgbofwe/ZkCsRCrvux0lyBrC/nlXrsiVqwm+xtu+vFENapv/DP203r
	 UKrC6JnhLWCNu9rcLUuk9NlWYEOpdDi7RbjkhabGcJaLrxi/AR0UpWQJqvsSZ8CsikQkn
	 viGdgOwwcGFPnhI4YJ7riHkuHm0ZJ3Jw+pkWgMAkB/JvZ4So6rkLDX3Lz1Ml+NK+L0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CKlPGtn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F672606A330;
	Fri,  4 Dec 2026 12:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CKlPGtn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53DE41F00933;
	Fri,  4 Dec 2026 12:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386219;
	bh=GGZ+EjXA9Ac2G+t5xcC1QjLteTjLigBC1wdTy53kVgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CKlPGtn6n/7kUL+SKrqPD1k3Jg/e1AmYg01hzMwoPW44VpRU+BbS0lgu9mEwrv5wu
	 Qn/CNs9zlDPk0mlMsNnwuTBMtnvSqbJrm5RTYxe7XDBDQGaMwWDq91g36yNrX+t2q8
	 5NzN140g48cyO++dvG66G1cAlBqXiVu+zI6KTx+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0875/1167] s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
Date: Fri,  4 Dec 2026 19:05:02 +0900
Message-ID: <20261204100724.950308759@linuxfoundation.org>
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

[ Upstream commit 1a58d930c82fcaf3a6a9e9daf21c7ae9ee088d7e ]

The local variable cs_keyring in create_cs_keyring() never reuses its
assigned value, therefore remove the static specifier. Callers are
serialized by cs_refresh_lock, so this does not fix a bug.

Even though this is not a bug fix, this contains a Fixes tag since other
commits require this as a prereq.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index bd8ca51bc478b..7271b18095a10 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -393,7 +393,7 @@ static void cleanup_cs_keys(void)
 
 static struct key *create_cs_keyring(void)
 {
-	static struct key *cs_keyring;
+	struct key *cs_keyring;
 
 	/* Cleanup previous cs_keyring and all associated keys if any. */
 	cleanup_cs_keys();
-- 
2.53.0



